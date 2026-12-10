# frozen_string_literal: true

module Aws
  # Implements the statically stable refresh lifecycle: caching,
  # an advisory and a mandatory refresh window, rate-limited backoff on
  # failure, static stability (continue using cached credentials when a
  # refresh fails), and short-lived caching of non-recoverable errors.
  #
  # Classes mixing in this module must implement `#refresh`, which fetches
  # from the source and assigns `@credentials` and `@expiration` on success,
  # or raises on failure. It must not partially update those on failure.
  #
  # Before calling `super`, classes may set `@static_stability` to false for
  # caching-only behavior. Classes may override `#non_recoverable_error?` to
  # classify provider errors that should be raised immediately rather than
  # retried.
  module ResilientRefreshingCredentials
    MANDATORY_REFRESH_WINDOW = 60 # 1 minute

    CLIENT_EXCLUDE_OPTIONS = Set.new(%i[before_refresh advisory_refresh_window]).freeze

    # @api private
    # Signals a credential source response whose Expiration is at or before
    # the current time.
    class StaleCredentialsError < RuntimeError
      def initialize(*_args)
        super('the credential source returned credentials that are already expired')
      end
    end

    # @api private
    # Signals a refresh that returned the access key id a target service
    # rejected, so the refresh made no progress.
    class RejectedCredentialsError < RuntimeError
      def initialize(*_args)
        super('the credential source returned the credentials that the service rejected')
      end
    end

    # @api private
    # Signals a refresh response without an expiration while the cached
    # credentials have one.
    class MissingExpirationError < RuntimeError
      def initialize(*_args)
        super('the credential source returned credentials without an expiration')
      end
    end

    # @param [Hash] options
    # @option options [Proc] :before_refresh A Proc called before credentials are refreshed.
    #   It accepts `self` as the only argument.
    def initialize(options = {})
      @mutex = Mutex.new
      if options.is_a?(Hash)
        @before_refresh = options.delete(:before_refresh)
        # @api private
        # Overrides the advisory refresh window computed from the credential
        # lifetime. Internal only; not a supported customer option.
        @configured_advisory_window = options.delete(:advisory_refresh_window)
      end
      if @configured_advisory_window && @configured_advisory_window < MANDATORY_REFRESH_WINDOW
        raise ArgumentError,
              "advisory_refresh_window (#{@configured_advisory_window}) must be at least " \
              "the mandatory refresh window (#{MANDATORY_REFRESH_WINDOW} seconds)"
      end
      @static_stability = true if @static_stability.nil?
      @next_refresh_allowed_at = nil
      @cached_error = nil
      @cached_error_expires_at = nil
      @advisory_window = nil
      @obtained_without_expiration = false
      @invalidated_access_key_ids = Set.new
      @invalidated_mutex = Mutex.new
      fetch_initial_credentials
    end

    # @api private
    attr_reader :advisory_window

    # @return [Credentials]
    def credentials
      get_credentials
      @credentials
    end

    # Force a synchronous refresh, raising on failure. Does not apply static
    # stability or backoff.
    # @return [void]
    def refresh!
      @mutex.synchronize do
        error = call_source
        raise error if error

        on_refresh_success
      end
    end

    # Mark cached credentials for refresh after a target service rejects them.
    # Never waits for the refresh lock. When a refresh holds it, the rejected
    # access key id is recorded and checked against that refresh's result.
    def invalidate(rejected_credentials)
      access_key_id = rejected_credentials.access_key_id
      unless @mutex.try_lock
        cached = @credentials
        record_rejected_access_key_id(access_key_id) unless cached && cached.access_key_id != access_key_id
        return
      end

      begin
        if @credentials && @credentials.access_key_id == access_key_id
          @expiration = Time.now
          record_rejected_access_key_id(access_key_id)
          if @next_refresh_allowed_at && @next_refresh_allowed_at > Time.now + 90
            @next_refresh_allowed_at = Time.now + refresh_backoff
          end
        end
      ensure
        @mutex.unlock
      end
    end

    # @api private
    def rate_limited?
      !@next_refresh_allowed_at.nil? && Time.now < @next_refresh_allowed_at
    end

    private

    def get_credentials
      return fetch_initial_credentials if @credentials.nil?
      return unless refresh_needed?
      return if rate_limited?

      if mandatory_refresh_needed?
        attempt_mandatory_refresh
      else
        attempt_advisory_refresh
      end
    end

    def fetch_initial_credentials
      @mutex.synchronize do
        return @credentials unless @credentials.nil?
        raise @cached_error if non_recoverable_error_cached?

        error = call_source
        if error.nil?
          on_refresh_success
          return @credentials
        end

        if non_recoverable_error?(error)
          cache_non_recoverable_error(error)
          raise error
        end

        return degraded_initial_credentials(error) if @credentials

        log_warning("Initial credential fetch failed: #{error.message}")
        raise Errors::MissingCredentialsError, error.message, cause: error
      end
    end

    # #refresh raised after already assigning a self-consistent,
    # not-yet-expired @credentials/@expiration pair (see #currently_valid?),
    # so that pair was left in place instead of being rolled back.
    def degraded_initial_credentials(error)
      @next_refresh_allowed_at = Time.now + refresh_backoff
      log_refresh_failure(error)
      @credentials
    end

    def attempt_advisory_refresh
      # Non-blocking: if another caller holds the lock it is already
      # refreshing, so return the cached credentials rather than waiting.
      return @credentials unless @mutex.try_lock

      begin
        perform_refresh(mandatory: false)
      ensure
        @mutex.unlock
      end
    end

    def attempt_mandatory_refresh
      @mutex.synchronize do
        perform_refresh(mandatory: true)
      end
    end

    def perform_refresh(mandatory:)
      return @credentials unless mandatory ? mandatory_refresh_needed? : refresh_needed?

      raise @cached_error if non_recoverable_error_cached?
      return @credentials if rate_limited?

      error = call_source
      if error.nil?
        on_refresh_success
        return @credentials
      end

      handle_failure(error)
    end

    # Calls the source via #refresh. Returns nil on success, or restores
    # prior credentials and returns error on failure so a failed or stale
    # refresh never discards usable cached credentials.
    def call_source
      prior = [@credentials, @expiration]
      @before_refresh&.call(self)
      refresh
      response_error(prior)
    rescue StandardError => e
      @credentials, @expiration = prior unless currently_valid?(prior)
      e
    end

    # Returns the error for a #refresh response that is not a success, after
    # restoring the prior credentials, or nil. On an initial fetch (no prior
    # credentials) every response is cached, even one whose Expiration is
    # already in the past. On a refresh, a response is a failure when it:
    # * is already expired,
    # * has no expiration while the cached credentials were obtained with one,
    #   which is decided from what the source returned, not from the expiration
    #   that invalidation sets, or
    # * has an access key id that a target service rejected.
    def response_error(prior)
      return nil if prior[0].nil?

      error = if @expiration.nil? && !@obtained_without_expiration
                MissingExpirationError.new
              elsif @expiration && @expiration <= Time.now
                StaleCredentialsError.new
              elsif rejected_access_key_id?(@credentials.access_key_id)
                RejectedCredentialsError.new
              end
      @credentials, @expiration = prior if error
      error
    end

    def currently_valid?(prior)
      !@credentials.nil? && !@expiration.nil? && @expiration > Time.now && @expiration != prior[1]
    end

    def handle_failure(error)
      if non_recoverable_error?(error)
        cache_non_recoverable_error(error)
        raise error
      end

      # Invalidation applies to credentials obtained without an expiration too.
      # A rejection recorded while this refresh held the lock could not set
      # their expiration, so set it now and use the standard failure handling.
      if @credentials && @expiration.nil? && rejected_access_key_id?(@credentials.access_key_id)
        @expiration = Time.now
      end

      return handle_failure_without_expiration(error) if @credentials && @expiration.nil?

      raise error if mandatory_refresh_needed? && !@static_stability

      # A rejection recorded while this refresh held the lock could not move
      # the expiration. Apply it now, so the backoff is the one for credentials
      # with no lifetime left.
      if @credentials && @expiration && @expiration > Time.now && rejected_access_key_id?(@credentials.access_key_id)
        @expiration = Time.now
      end
      @next_refresh_allowed_at = Time.now + refresh_backoff
      log_refresh_failure(error)
      @credentials
    end

    # Credentials without an expiration (IMDS, container, SSO and Cognito sources
    # can return them) cannot follow the refresh lifecycle as refresh windows and
    # backoff are computed from the expiration. They keep each provider's behavior
    # from before the lifecycle, which providers override. By default, a failed
    # refresh keeps the cached credentials and the next call resolves again.
    def handle_failure_without_expiration(_error)
      @credentials
    end

    def on_refresh_success
      @obtained_without_expiration = @expiration.nil?
      @next_refresh_allowed_at = nil
      @cached_error = nil
      @cached_error_expires_at = nil
      @invalidated_mutex.synchronize { @invalidated_access_key_ids.clear }
      @advisory_window = select_advisory_window
    end

    def record_rejected_access_key_id(access_key_id)
      @invalidated_mutex.synchronize { @invalidated_access_key_ids << access_key_id }
    end

    def rejected_access_key_id?(access_key_id)
      @invalidated_mutex.synchronize { @invalidated_access_key_ids.include?(access_key_id) }
    end

    def refresh_needed?
      within?(@advisory_window || select_advisory_window)
    end

    def mandatory_refresh_needed?
      within?(MANDATORY_REFRESH_WINDOW)
    end

    def within?(seconds)
      return true unless @expiration

      Time.now + seconds > @expiration
    end

    def select_advisory_window
      return @configured_advisory_window if @configured_advisory_window
      return 60 * 60 unless @expiration

      lifetime = @expiration - Time.now
      return 5 * 60 if lifetime <= 20 * 60
      return 15 * 60 if lifetime < 90 * 60

      60 * 60
    end

    def non_recoverable_error_cached?
      !@cached_error.nil? && Time.now < @cached_error_expires_at
    end

    def refresh_backoff
      remaining = @expiration ? [@expiration - Time.now, 0].max : 0
      upper = [90, [remaining / 2, 600].min].max
      rand(60..upper)
    end

    def cache_non_recoverable_error(error)
      @cached_error = error
      @cached_error_expires_at = Time.now + rand(1..5)
    end

    def non_recoverable_error?(_error)
      false
    end

    def log_refresh_failure(error)
      seconds = (@next_refresh_allowed_at - Time.now).round
      message = error.message.to_s.sub(/[.\s]+\z/, '')
      log_warning(
        "Credential refresh failed: #{message}. The SDK will continue " \
        'using cached credentials. A refresh of these credentials will be ' \
        "attempted again after #{seconds} seconds."
      )
    end

    # Routes through the provider client's configured logger when there is one.
    def log_warning(message)
      logger = respond_to?(:client) && client&.config&.logger
      logger ? logger.warn(message) : warn(message)
    end
  end
end
