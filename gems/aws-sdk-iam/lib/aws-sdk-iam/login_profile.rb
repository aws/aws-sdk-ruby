# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::IAM

  class LoginProfile

    extend Aws::Deprecations

    # @overload def initialize(user_name, options = {})
    #   @param [String] user_name
    #   @option options [Client] :client
    # @overload def initialize(options = {})
    #   @option options [required, String] :user_name
    #   @option options [Client] :client
    def initialize(*args)
      options = Hash === args.last ? args.pop.dup : {}
      @user_name = extract_user_name(args, options)
      @data = options.delete(:data)
      @client = options.delete(:client) || Client.new(options)
      @waiter_block_warned = false
    end

    # @!group Read-Only Attributes

    # @return [String]
    def user_name
      @user_name
    end

    # The date when the password for the user was created.
    # @return [Time]
    def create_date
      data[:create_date]
    end

    # Specifies whether the user is required to set a new password on next
    # sign-in.
    # @return [Boolean]
    def password_reset_required
      data[:password_reset_required]
    end

    # The maximum duration (in seconds) of an Amazon Web Services Sign-In
    # session that uses this login profile (the user name and password).
    #
    # This setting applies only to sessions created through OAuth-based
    # flows (`signin:CreateOAuth2Token`). It does not affect Amazon Web
    # Services Management Console browser sessions or traditional STS
    # sessions.
    #
    # If no value is configured, the existing sign-in session behavior
    # applies.
    # @return [Integer]
    def max_signin_session_duration
      data[:max_signin_session_duration]
    end

    # @!endgroup

    # @return [Client]
    def client
      @client
    end

    # Loads, or reloads {#data} for the current {LoginProfile}.
    # Returns `self` making it possible to chain methods.
    #
    #     login_profile.reload.data
    #
    # @return [self]
    def load
      resp = Aws::Plugins::UserAgent.metric('RESOURCE_MODEL') do
        @client.get_login_profile(user_name: @user_name)
      end
      @data = resp.login_profile
      self
    end
    alias :reload :load

    # @return [Types::LoginProfile]
    #   Returns the data for this {LoginProfile}. Calls
    #   {Client#get_login_profile} if {#data_loaded?} is `false`.
    def data
      load unless @data
      @data
    end

    # @return [Boolean]
    #   Returns `true` if this resource is loaded.  Accessing attributes or
    #   {#data} on an unloaded resource will trigger a call to {#load}.
    def data_loaded?
      !!@data
    end

    # @deprecated Use [Aws::IAM::Client] #wait_until instead
    #
    # Waiter polls an API operation until a resource enters a desired
    # state.
    #
    # @note The waiting operation is performed on a copy. The original resource
    #   remains unchanged.
    #
    # ## Basic Usage
    #
    # Waiter will polls until it is successful, it fails by
    # entering a terminal state, or until a maximum number of attempts
    # are made.
    #
    #     # polls in a loop until condition is true
    #     resource.wait_until(options) {|resource| condition}
    #
    # ## Example
    #
    #     instance.wait_until(max_attempts:10, delay:5) do |instance|
    #       instance.state.name == 'running'
    #     end
    #
    # ## Configuration
    #
    # You can configure the maximum number of polling attempts, and the
    # delay (in seconds) between each polling attempt. The waiting condition is
    # set by passing a block to {#wait_until}:
    #
    #     # poll for ~25 seconds
    #     resource.wait_until(max_attempts:5,delay:5) {|resource|...}
    #
    # ## Callbacks
    #
    # You can be notified before each polling attempt and before each
    # delay. If you throw `:success` or `:failure` from these callbacks,
    # it will terminate the waiter.
    #
    #     started_at = Time.now
    #     # poll for 1 hour, instead of a number of attempts
    #     proc = Proc.new do |attempts, response|
    #       throw :failure if Time.now - started_at > 3600
    #     end
    #
    #       # disable max attempts
    #     instance.wait_until(before_wait:proc, max_attempts:nil) {...}
    #
    # ## Handling Errors
    #
    # When a waiter is successful, it returns the Resource. When a waiter
    # fails, it raises an error.
    #
    #     begin
    #       resource.wait_until(...)
    #     rescue Aws::Waiters::Errors::WaiterFailed
    #       # resource did not enter the desired state in time
    #     end
    #
    # @yieldparam [Resource] resource to be used in the waiting condition.
    #
    # @raise [Aws::Waiters::Errors::FailureStateError] Raised when the waiter
    #   terminates because the waiter has entered a state that it will not
    #   transition out of, preventing success.
    #
    #   yet successful.
    #
    # @raise [Aws::Waiters::Errors::UnexpectedError] Raised when an error is
    #   encountered while polling for a resource that is not expected.
    #
    # @raise [NotImplementedError] Raised when the resource does not
    #
    # @option options [Integer] :max_attempts (10) Maximum number of
    # attempts
    # @option options [Integer] :delay (10) Delay between each
    # attempt in seconds
    # @option options [Proc] :before_attempt (nil) Callback
    # invoked before each attempt
    # @option options [Proc] :before_wait (nil) Callback
    # invoked before each wait
    # @return [Resource] if the waiter was successful
    def wait_until(options = {}, &block)
      self_copy = self.dup
      attempts = 0
      options[:max_attempts] = 10 unless options.key?(:max_attempts)
      options[:delay] ||= 10
      options[:poller] = Proc.new do
        attempts += 1
        if block.call(self_copy)
          [:success, self_copy]
        else
          self_copy.reload unless attempts == options[:max_attempts]
          :retry
        end
      end
      Aws::Plugins::UserAgent.metric('RESOURCE_MODEL') do
        Aws::Waiters::Waiter.new(options).wait({})
      end
    end

    # @!group Actions

    # @example Request syntax with placeholder values
    #
    #   loginprofile = login_profile.create({
    #     password: "passwordType",
    #     password_reset_required: false,
    #     max_signin_session_duration: 1,
    #   })
    # @param [Hash] options ({})
    # @option options [String] :password
    #   The new password for the user.
    #
    #   This parameter must be omitted when you make the request with an
    #   [AssumeRoot][1] session. It is required in all other cases.
    #
    #   The [regex pattern][2] that is used to validate this parameter is a
    #   string of characters. That string can include almost any printable
    #   ASCII character from the space (`\u0020`) through the end of the ASCII
    #   character range (`\u00FF`). You can also include the tab (`\u0009`),
    #   line feed (`\u000A`), and carriage return (`\u000D`) characters. Any
    #   of these characters are valid in a password. However, many tools, such
    #   as the Amazon Web Services Management Console, might restrict the
    #   ability to type certain characters because they have special meaning
    #   within that tool.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRoot.html
    #   [2]: http://wikipedia.org/wiki/regex
    # @option options [Boolean] :password_reset_required
    #   Specifies whether the user is required to set a new password on next
    #   sign-in.
    # @option options [Integer] :max_signin_session_duration
    #   The maximum duration (in seconds) of an Amazon Web Services Sign-In
    #   session that uses this login profile, which is the IAM user's user
    #   name and password. This setting can have a value from 1 hour (3600
    #   seconds) to 90 days (7776000 seconds), inclusive. If you do not
    #   specify a value, the setting remains unset and the existing sign-in
    #   session behavior applies.
    #
    #   This setting applies only to sessions created through OAuth-based
    #   flows (`signin:CreateOAuth2Token`). It does not affect Amazon Web
    #   Services Management Console browser sessions or traditional STS
    #   sessions.
    #
    #   <note markdown="1"> This setting is not supported for the root user.
    #
    #    </note>
    # @return [LoginProfile]
    def create(options = {})
      options = options.merge(user_name: @user_name)
      resp = Aws::Plugins::UserAgent.metric('RESOURCE_MODEL') do
        @client.create_login_profile(options)
      end
      LoginProfile.new(
        user_name: resp.data.login_profile.user_name,
        data: resp.data.login_profile,
        client: @client
      )
    end

    # @example Request syntax with placeholder values
    #
    #   login_profile.delete()
    # @param [Hash] options ({})
    # @return [EmptyStructure]
    def delete(options = {})
      options = options.merge(user_name: @user_name)
      resp = Aws::Plugins::UserAgent.metric('RESOURCE_MODEL') do
        @client.delete_login_profile(options)
      end
      resp.data
    end

    # @example Request syntax with placeholder values
    #
    #   login_profile.update({
    #     password: "passwordType",
    #     password_reset_required: false,
    #     max_signin_session_duration: 1,
    #     reset_max_signin_session_duration: false,
    #   })
    # @param [Hash] options ({})
    # @option options [String] :password
    #   The new password for the specified IAM user.
    #
    #   The [regex pattern][1] used to validate this parameter is a string of
    #   characters consisting of the following:
    #
    #   * Any printable ASCII character ranging from the space character
    #     (`\u0020`) through the end of the ASCII character range
    #
    #   * The printable characters in the Basic Latin and Latin-1 Supplement
    #     character set (through `\u00FF`)
    #
    #   * The special characters tab (`\u0009`), line feed (`\u000A`), and
    #     carriage return (`\u000D`)
    #
    #   However, the format can be further restricted by the account
    #   administrator by setting a password policy on the Amazon Web Services
    #   account. For more information, see [UpdateAccountPasswordPolicy][2].
    #
    #
    #
    #   [1]: http://wikipedia.org/wiki/regex
    #   [2]: https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateAccountPasswordPolicy.html
    # @option options [Boolean] :password_reset_required
    #   Allows this new password to be used only once by requiring the
    #   specified IAM user to set a new password on next sign-in.
    # @option options [Integer] :max_signin_session_duration
    #   The maximum duration (in seconds) of an Amazon Web Services Sign-In
    #   session that uses the specified IAM user's login profile (user name
    #   and password). This setting can have a value from 1 hour (3600
    #   seconds) to 90 days (7776000 seconds), inclusive.
    #
    #   This setting applies only to sessions created through OAuth-based
    #   flows (`signin:CreateOAuth2Token`). It does not affect Amazon Web
    #   Services Management Console browser sessions or traditional STS
    #   sessions.
    #
    #   If you omit both this parameter and `ResetMaxSigninSessionDuration`,
    #   the current setting is unchanged. You cannot specify this parameter
    #   and set `ResetMaxSigninSessionDuration` to `true` in the same request.
    #   If you update only the sign-in session duration, the user's password
    #   and `PasswordResetRequired` setting do not change.
    #
    #   Changes to this setting apply to new sign-in sessions. Sessions that
    #   are already established are not affected.
    #
    #   <note markdown="1"> This setting is not supported for the root user.
    #
    #    </note>
    # @option options [Boolean] :reset_max_signin_session_duration
    #   Specifies whether to clear the maximum sign-in session duration on the
    #   specified IAM user's login profile. Set this value to `true` to
    #   return the setting to its unset state, so that the existing sign-in
    #   session behavior applies.
    #
    #   If you set this value to `false` or omit it, the current setting is
    #   not cleared. You cannot set this value to `true` and specify
    #   `MaxSigninSessionDuration` in the same request. Clearing a setting
    #   that is already unset has no effect.
    # @return [EmptyStructure]
    def update(options = {})
      options = options.merge(user_name: @user_name)
      resp = Aws::Plugins::UserAgent.metric('RESOURCE_MODEL') do
        @client.update_login_profile(options)
      end
      resp.data
    end

    # @!group Associations

    # @return [User]
    def user
      User.new(
        name: @user_name,
        client: @client
      )
    end

    # @deprecated
    # @api private
    def identifiers
      { user_name: @user_name }
    end
    deprecated(:identifiers)

    private

    def extract_user_name(args, options)
      value = args[0] || options.delete(:user_name)
      case value
      when String then value
      when nil then raise ArgumentError, "missing required option :user_name"
      else
        msg = "expected :user_name to be a String, got #{value.class}"
        raise ArgumentError, msg
      end
    end

    class Collection < Aws::Resources::Collection; end
  end
end
