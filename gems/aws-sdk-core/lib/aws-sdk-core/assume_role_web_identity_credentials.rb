# frozen_string_literal: true

require 'set'
require 'securerandom'
require 'base64'

module Aws
  # An auto-refreshing credential provider that assumes a role via
  # {Aws::STS::Client#assume_role_with_web_identity}.
  #
  #     role_credentials = Aws::AssumeRoleWebIdentityCredentials.new(
  #       client: Aws::STS::Client.new(sts_options),
  #       role_arn: "linked::account::arn",
  #       web_identity_token_file: "/path/to/token/file",
  #       role_session_name: "session-name"
  #       # ...
  #     )
  #     ec2 = Aws::EC2::Client.new(credentials: role_credentials)
  #
  # If you omit `:client` option, a new {Aws::STS::Client} object will be
  # constructed with additional options that were provided.
  #
  # @see Aws::STS::Client#assume_role_with_web_identity
  class AssumeRoleWebIdentityCredentials

    include CredentialProvider
    include ResilientRefreshingCredentials

    # @param [Hash] options
    # @option options [required, String] :role_arn the IAM role
    #   to be assumed
    #
    # @option options [required, String] :web_identity_token_file
    #   absolute path to the file on disk containing OIDC token
    #
    # @option options [String] :role_session_name the IAM session
    #   name used to distinguish session, when not provided, base64
    #   encoded UUID is generated as the session name
    #
    # @option options [STS::Client] :client
    #
    # @option options [Callable] before_refresh Proc called before
    #   credentials are refreshed. `before_refresh` is called
    #   with an instance of this object when
    #   AWS credentials are required and need to be refreshed.
    def initialize(options = {})
      client_opts = {}
      @assume_role_web_identity_params = {}
      @token_file = options.delete(:web_identity_token_file)
      options.each_pair do |key, value|
        if self.class.assume_role_web_identity_options.include?(key)
          @assume_role_web_identity_params[key] = value
        elsif !CLIENT_EXCLUDE_OPTIONS.include?(key)
          client_opts[key] = value
        end
      end

      unless @assume_role_web_identity_params[:role_session_name]
        # not provided, generate encoded UUID as session name
        @assume_role_web_identity_params[:role_session_name] = _session_name
      end
      @client = client_opts[:client] || STS::Client.new(client_opts.merge(credentials: nil))
      @metrics = ['CREDENTIALS_STS_ASSUME_ROLE_WEB_ID']
      super
    end

    # @return [STS::Client]
    attr_reader :client

    # STS error codes that indicate a misconfiguration (bad policy, rejected
    # or invalid token, disabled region, etc). Retrying will not resolve them,
    # so they are raised immediately rather than backed off.
    # @api private
    NON_RECOVERABLE_ERROR_CODES = %w[
      AccessDenied
      IDPRejectedClaim
      InvalidIdentityToken
      MalformedPolicyDocument
      PackedPolicyTooLarge
      RegionDisabled
      RegionDisabledException
    ].freeze

    MAX_PROVIDER_RETRIES = 3
    PROVIDER_RETRY_BASE_DELAY = 0.1 # seconds
    # OIDC token expired: both the token load and the STS call are repeated.
    PROVIDER_RETRY_ERROR_CODES = %w[ExpiredToken ExpiredTokenException].freeze
    private_constant :MAX_PROVIDER_RETRIES, :PROVIDER_RETRY_BASE_DELAY, :PROVIDER_RETRY_ERROR_CODES

    private

    def non_recoverable_error?(error)
      error.is_a?(Aws::Errors::ServiceError) &&
        NON_RECOVERABLE_ERROR_CODES.include?(error.code)
    end

    def refresh
      resp = with_provider_retries do
        # read from token file everytime it refreshes
        @assume_role_web_identity_params[:web_identity_token] = _token_from_file(@token_file)

        @client.assume_role_with_web_identity(@assume_role_web_identity_params)
      end
      creds = resp.credentials
      @credentials = Credentials.new(
        creds.access_key_id,
        creds.secret_access_key,
        creds.session_token,
        account_id: parse_account_id(resp)
      )
      @expiration = creds.expiration
    end

    # Retries the whole process when the token cannot be loaded or STS reports
    # an expired OIDC token, so the refresh counts as failed, and the refresh
    # backoff starts, only once these retries are spent.
    def with_provider_retries
      attempts = 0
      begin
        attempts += 1
        yield
      rescue StandardError => e
        raise if attempts > MAX_PROVIDER_RETRIES || !retryable_provider_error?(e)

        sleep(rand * PROVIDER_RETRY_BASE_DELAY * (2**attempts))
        retry
      end
    end

    def retryable_provider_error?(error)
      case error
      when Aws::Errors::MissingWebIdentityTokenFile, SystemCallError, IOError then true
      when Aws::Errors::ServiceError then PROVIDER_RETRY_ERROR_CODES.include?(error.code)
      else false
      end
    end

    def _token_from_file(path)
      unless path && File.exist?(path)
        raise Aws::Errors::MissingWebIdentityTokenFile.new
      end
      File.read(path)
    end

    def _session_name
      Base64.strict_encode64(SecureRandom.uuid)
    end

    def parse_account_id(resp)
      arn = resp.assumed_role_user&.arn
      ARNParser.parse(arn).account_id if ARNParser.arn?(arn)
    end

    class << self

      # @api private
      def assume_role_web_identity_options
        @arwio ||= begin
          input = Aws::STS::Client.api.operation(:assume_role_with_web_identity).input
          Set.new(input.shape.member_names)
        end
      end
    end
  end
end
