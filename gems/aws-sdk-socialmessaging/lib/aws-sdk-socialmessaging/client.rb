# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

require 'seahorse/client/plugins/content_length'
require 'aws-sdk-core/plugins/credentials_configuration'
require 'aws-sdk-core/plugins/logging'
require 'aws-sdk-core/plugins/param_converter'
require 'aws-sdk-core/plugins/param_validator'
require 'aws-sdk-core/plugins/user_agent'
require 'aws-sdk-core/plugins/helpful_socket_errors'
require 'aws-sdk-core/plugins/retry_errors'
require 'aws-sdk-core/plugins/global_configuration'
require 'aws-sdk-core/plugins/regional_endpoint'
require 'aws-sdk-core/plugins/endpoint_discovery'
require 'aws-sdk-core/plugins/endpoint_pattern'
require 'aws-sdk-core/plugins/response_paging'
require 'aws-sdk-core/plugins/stub_responses'
require 'aws-sdk-core/plugins/idempotency_token'
require 'aws-sdk-core/plugins/invocation_id'
require 'aws-sdk-core/plugins/jsonvalue_converter'
require 'aws-sdk-core/plugins/client_metrics_plugin'
require 'aws-sdk-core/plugins/client_metrics_send_plugin'
require 'aws-sdk-core/plugins/transfer_encoding'
require 'aws-sdk-core/plugins/http_checksum'
require 'aws-sdk-core/plugins/checksum_algorithm'
require 'aws-sdk-core/plugins/request_compression'
require 'aws-sdk-core/plugins/defaults_mode'
require 'aws-sdk-core/plugins/recursion_detection'
require 'aws-sdk-core/plugins/telemetry'
require 'aws-sdk-core/plugins/sign'
require 'aws-sdk-core/plugins/protocols/rest_json'

module Aws::SocialMessaging
  # An API client for SocialMessaging.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::SocialMessaging::Client.new(
  #       region: region_name,
  #       credentials: credentials,
  #       # ...
  #     )
  #
  # For details on configuring region and credentials see
  # the [developer guide](/sdk-for-ruby/v3/developer-guide/setup-config.html).
  #
  # See {#initialize} for a full list of supported configuration options.
  class Client < Seahorse::Client::Base

    include Aws::ClientStubs

    @identifier = :socialmessaging

    set_api(ClientApi::API)

    add_plugin(Seahorse::Client::Plugins::ContentLength)
    add_plugin(Aws::Plugins::CredentialsConfiguration)
    add_plugin(Aws::Plugins::Logging)
    add_plugin(Aws::Plugins::ParamConverter)
    add_plugin(Aws::Plugins::ParamValidator)
    add_plugin(Aws::Plugins::UserAgent)
    add_plugin(Aws::Plugins::HelpfulSocketErrors)
    add_plugin(Aws::Plugins::RetryErrors)
    add_plugin(Aws::Plugins::GlobalConfiguration)
    add_plugin(Aws::Plugins::RegionalEndpoint)
    add_plugin(Aws::Plugins::EndpointDiscovery)
    add_plugin(Aws::Plugins::EndpointPattern)
    add_plugin(Aws::Plugins::ResponsePaging)
    add_plugin(Aws::Plugins::StubResponses)
    add_plugin(Aws::Plugins::IdempotencyToken)
    add_plugin(Aws::Plugins::InvocationId)
    add_plugin(Aws::Plugins::JsonvalueConverter)
    add_plugin(Aws::Plugins::ClientMetricsPlugin)
    add_plugin(Aws::Plugins::ClientMetricsSendPlugin)
    add_plugin(Aws::Plugins::TransferEncoding)
    add_plugin(Aws::Plugins::HttpChecksum)
    add_plugin(Aws::Plugins::ChecksumAlgorithm)
    add_plugin(Aws::Plugins::RequestCompression)
    add_plugin(Aws::Plugins::DefaultsMode)
    add_plugin(Aws::Plugins::RecursionDetection)
    add_plugin(Aws::Plugins::Telemetry)
    add_plugin(Aws::Plugins::Sign)
    add_plugin(Aws::Plugins::Protocols::RestJson)
    add_plugin(Aws::SocialMessaging::Plugins::Endpoints)

    # @overload initialize(options)
    #   @param [Hash] options
    #
    #   @option options [Array<Seahorse::Client::Plugin>] :plugins ([]])
    #     A list of plugins to apply to the client. Each plugin is either a
    #     class name or an instance of a plugin class.
    #
    #   @option options [required, Aws::CredentialProvider] :credentials
    #     Your AWS credentials used for authentication. This can be any class that includes and implements
    #     `Aws::CredentialProvider`, or instance of any one of the following classes:
    #
    #     * `Aws::Credentials` - Used for configuring static, non-refreshing
    #       credentials.
    #
    #     * `Aws::SharedCredentials` - Used for loading static credentials from a
    #       shared file, such as `~/.aws/config`.
    #
    #     * `Aws::AssumeRoleCredentials` - Used when you need to assume a role.
    #
    #     * `Aws::AssumeRoleWebIdentityCredentials` - Used when you need to
    #       assume a role after providing credentials via the web.
    #
    #     * `Aws::SSOCredentials` - Used for loading credentials from AWS SSO using an
    #       access token generated from `aws login`.
    #
    #     * `Aws::ProcessCredentials` - Used for loading credentials from a
    #       process that outputs to stdout.
    #
    #     * `Aws::InstanceProfileCredentials` - Used for loading credentials
    #       from an EC2 IMDS on an EC2 instance.
    #
    #     * `Aws::ECSCredentials` - Used for loading credentials from
    #       instances running in ECS.
    #
    #     * `Aws::CognitoIdentityCredentials` - Used for loading credentials
    #       from the Cognito Identity service.
    #
    #     When `:credentials` are not configured directly, the following locations will be searched for credentials:
    #
    #     * `Aws.config[:credentials]`
    #
    #     * The `:access_key_id`, `:secret_access_key`, `:session_token`, and
    #       `:account_id` options.
    #
    #     * `ENV['AWS_ACCESS_KEY_ID']`, `ENV['AWS_SECRET_ACCESS_KEY']`,
    #       `ENV['AWS_SESSION_TOKEN']`, and `ENV['AWS_ACCOUNT_ID']`.
    #
    #     * `~/.aws/credentials`
    #
    #     * `~/.aws/config`
    #
    #     * EC2/ECS IMDS instance profile - When used by default, the timeouts are very aggressive.
    #       Construct and pass an instance of `Aws::InstanceProfileCredentials` or `Aws::ECSCredentials` to
    #       enable retries and extended timeouts. Instance profile credential fetching can be disabled by
    #       setting `ENV['AWS_EC2_METADATA_DISABLED']` to `true`.
    #
    #   @option options [required, String] :region
    #     The AWS region to connect to.  The configured `:region` is
    #     used to determine the service `:endpoint`. When not passed,
    #     a default `:region` is searched for in the following locations:
    #
    #     * `Aws.config[:region]`
    #     * `ENV['AWS_REGION']`
    #     * `ENV['AMAZON_REGION']`
    #     * `ENV['AWS_DEFAULT_REGION']`
    #     * `~/.aws/credentials`
    #     * `~/.aws/config`
    #
    #   @option options [String] :access_key_id
    #
    #   @option options [String] :account_id
    #
    #   @option options [Boolean] :active_endpoint_cache (false)
    #     When set to `true`, a thread polling for endpoints will be running in
    #     the background every 60 secs (default). Defaults to `false`.
    #
    #   @option options [Boolean] :adaptive_retry_wait_to_fill (true)
    #     Used only in `adaptive` retry mode.  When true, the request will sleep
    #     until there is sufficent client side capacity to retry the request.
    #     When false, the request will raise a `RetryCapacityNotAvailableError` and will
    #     not retry instead of sleeping.
    #
    #   @option options [Array<String>] :auth_scheme_preference
    #     A list of preferred authentication schemes to use when making a request. Supported values are:
    #     `sigv4`, `sigv4a`, `httpBearerAuth`, and `noAuth`. When set using `ENV['AWS_AUTH_SCHEME_PREFERENCE']` or in
    #     shared config as `auth_scheme_preference`, the value should be a comma-separated list.
    #
    #   @option options [Boolean] :client_side_monitoring (false)
    #     When `true`, client-side metrics will be collected for all API requests from
    #     this client.
    #
    #   @option options [String] :client_side_monitoring_client_id ("")
    #     Allows you to provide an identifier for this client which will be attached to
    #     all generated client side metrics. Defaults to an empty string.
    #
    #   @option options [String] :client_side_monitoring_host ("127.0.0.1")
    #     Allows you to specify the DNS hostname or IPv4 or IPv6 address that the client
    #     side monitoring agent is running on, where client metrics will be published via UDP.
    #
    #   @option options [Integer] :client_side_monitoring_port (31000)
    #     Required for publishing client metrics. The port that the client side monitoring
    #     agent is running on, where client metrics will be published via UDP.
    #
    #   @option options [Aws::ClientSideMonitoring::Publisher] :client_side_monitoring_publisher (Aws::ClientSideMonitoring::Publisher)
    #     Allows you to provide a custom client-side monitoring publisher class. By default,
    #     will use the Client Side Monitoring Agent Publisher.
    #
    #   @option options [Boolean] :convert_params (true)
    #     When `true`, an attempt is made to coerce request parameters into
    #     the required types.
    #
    #   @option options [Boolean] :correct_clock_skew (true)
    #     Used only in `standard` and `adaptive` retry modes. Specifies whether
    #     to apply a clock skew correction and retry requests with skewed client
    #     clocks. Takes effect only when `disable_clock_skew_correction` is not set.
    #
    #   @option options [String] :defaults_mode ("legacy")
    #     See {Aws::DefaultsModeConfiguration} for a list of the
    #     accepted modes and the configuration defaults that are included.
    #
    #   @option options [Boolean] :disable_clock_skew_correction
    #     Used only in `standard` and `adaptive` retry modes. When `true`, the
    #     SDK does not apply a clock skew correction, does not update its stored
    #     skew from responses, and does not retry clock skew errors. Clock skew
    #     correction is enabled by default.
    #
    #   @option options [Boolean] :disable_host_prefix_injection (false)
    #     When `true`, the SDK will not prepend the modeled host prefix to the endpoint.
    #
    #   @option options [Boolean] :disable_request_compression (false)
    #     When set to 'true' the request body will not be compressed
    #     for supported operations.
    #
    #   @option options [String, URI::HTTPS, URI::HTTP] :endpoint
    #     Normally you should not configure the `:endpoint` option
    #     directly. This is normally constructed from the `:region`
    #     option. Configuring `:endpoint` is normally reserved for
    #     connecting to test or custom endpoints. The endpoint should
    #     be a URI formatted like:
    #
    #         'http://example.com'
    #         'https://example.com'
    #         'http://example.com:123'
    #
    #   @option options [Integer] :endpoint_cache_max_entries (1000)
    #     Used for the maximum size limit of the LRU cache storing endpoints data
    #     for endpoint discovery enabled operations. Defaults to 1000.
    #
    #   @option options [Integer] :endpoint_cache_max_threads (10)
    #     Used for the maximum threads in use for polling endpoints to be cached, defaults to 10.
    #
    #   @option options [Integer] :endpoint_cache_poll_interval (60)
    #     When :endpoint_discovery and :active_endpoint_cache is enabled,
    #     Use this option to config the time interval in seconds for making
    #     requests fetching endpoints information. Defaults to 60 sec.
    #
    #   @option options [Boolean] :endpoint_discovery (false)
    #     When set to `true`, endpoint discovery will be enabled for operations when available.
    #
    #   @option options [Boolean] :ignore_configured_endpoint_urls
    #     Setting to true disables use of endpoint URLs provided via environment
    #     variables and the shared configuration file.
    #
    #   @option options [Aws::Log::Formatter] :log_formatter (Aws::Log::Formatter.default)
    #     The log formatter.
    #
    #   @option options [Symbol] :log_level (:info)
    #     The log level to send messages to the `:logger` at.
    #
    #   @option options [Logger] :logger
    #     The Logger instance to send log messages to.  If this option
    #     is not set, logging will be disabled.
    #
    #   @option options [Integer] :max_attempts (3)
    #     An integer representing the maximum number attempts that will be made for
    #     a single request, including the initial attempt.  For example,
    #     setting this value to 5 will result in a request being retried up to
    #     4 times. Used in `standard` and `adaptive` retry modes. Defaults to 3,
    #     except for DynamoDB and DynamoDB Streams, which default to 4.
    #
    #   @option options [String] :profile ("default")
    #     Used when loading credentials from the shared credentials file at `HOME/.aws/credentials`.
    #     When not specified, 'default' is used.
    #
    #   @option options [String] :request_checksum_calculation ("when_supported")
    #     Determines when a checksum will be calculated for request payloads. Values are:
    #
    #     * `when_supported` - (default) When set, a checksum will be
    #       calculated for all request payloads of operations modeled with the
    #       `httpChecksum` trait where `requestChecksumRequired` is `true` and/or a
    #       `requestAlgorithmMember` is modeled.
    #     * `when_required` - When set, a checksum will only be calculated for
    #       request payloads of operations modeled with the  `httpChecksum` trait where
    #       `requestChecksumRequired` is `true` or where a `requestAlgorithmMember`
    #       is modeled and supplied.
    #
    #   @option options [Integer] :request_min_compression_size_bytes (10240)
    #     The minimum size in bytes that triggers compression for request
    #     bodies. The value must be non-negative integer value between 0
    #     and 10485780 bytes inclusive.
    #
    #   @option options [String] :response_checksum_validation ("when_supported")
    #     Determines when checksum validation will be performed on response payloads. Values are:
    #
    #     * `when_supported` - (default) When set, checksum validation is performed on all
    #       response payloads of operations modeled with the `httpChecksum` trait where
    #       `responseAlgorithms` is modeled, except when no modeled checksum algorithms
    #       are supported.
    #     * `when_required` - When set, checksum validation is not performed on
    #       response payloads of operations unless the checksum algorithm is supported and
    #       the `requestValidationModeMember` member is set to `ENABLED`.
    #
    #   @option options [Proc] :retry_backoff
    #     A proc or lambda used for backoff. Defaults to 2**retries * retry_base_delay.
    #     This option is only used in the `legacy` retry mode.
    #
    #   @option options [Float] :retry_base_delay (0.3)
    #     The base delay in seconds used by the default backoff function. This option
    #     is only used in the `legacy` retry mode.
    #
    #   @option options [Symbol] :retry_jitter (:none)
    #     A delay randomiser function used by the default backoff function.
    #     Some predefined functions can be referenced by name - :none, :equal, :full,
    #     otherwise a Proc that takes and returns a number. This option is only used
    #     in the `legacy` retry mode.
    #
    #     @see https://www.awsarchitectureblog.com/2015/03/backoff.html
    #
    #   @option options [Integer] :retry_limit (3)
    #     The maximum number of times to retry failed requests.  Only
    #     ~ 500 level server errors and certain ~ 400 level client errors
    #     are retried.  Generally, these are throttling errors, data
    #     checksum errors, networking errors, timeout errors, auth errors,
    #     endpoint discovery, and errors from expired credentials.
    #     This option is only used in the `legacy` retry mode.
    #
    #   @option options [Integer] :retry_max_delay (0)
    #     The maximum number of seconds to delay between retries (0 for no limit)
    #     used by the default backoff function. This option is only used in the
    #     `legacy` retry mode.
    #
    #   @option options [String] :retry_mode ("standard")
    #     Specifies which retry algorithm to use. Values are:
    #
    #     * `legacy` - The pre-existing retry behavior.
    #
    #     * `standard` - A standardized set of retry rules across the AWS SDKs.
    #       This includes support for retry quotas, which limit the number of
    #       unsuccessful retries a client can make. This is the default value
    #       if no retry mode is provided.
    #
    #     * `adaptive` - A retry mode that includes all the functionality of
    #       `standard` mode along with automatic client side throttling.
    #
    #   @option options [String] :sdk_ua_app_id
    #     A unique and opaque application ID that is appended to the
    #     User-Agent header as app/sdk_ua_app_id. It should have a
    #     maximum length of 50. This variable is sourced from environment
    #     variable AWS_SDK_UA_APP_ID or the shared config profile attribute sdk_ua_app_id.
    #
    #   @option options [String] :secret_access_key
    #
    #   @option options [String] :session_token
    #
    #   @option options [Array] :sigv4a_signing_region_set
    #     A list of regions that should be signed with SigV4a signing. When
    #     not passed, a default `:sigv4a_signing_region_set` is searched for
    #     in the following locations:
    #
    #     * `Aws.config[:sigv4a_signing_region_set]`
    #     * `ENV['AWS_SIGV4A_SIGNING_REGION_SET']`
    #     * `~/.aws/config`
    #
    #   @option options [Boolean] :stub_responses (false)
    #     Causes the client to return stubbed responses. By default
    #     fake responses are generated and returned. You can specify
    #     the response data to return or errors to raise by calling
    #     {ClientStubs#stub_responses}. See {ClientStubs} for more information.
    #
    #     ** Please note ** When response stubbing is enabled, no HTTP
    #     requests are made, and retries are disabled.
    #
    #   @option options [Aws::Telemetry::TelemetryProviderBase] :telemetry_provider (Aws::Telemetry::NoOpTelemetryProvider)
    #     Allows you to provide a telemetry provider, which is used to
    #     emit telemetry data. By default, uses `NoOpTelemetryProvider` which
    #     will not record or emit any telemetry data. The SDK supports the
    #     following telemetry providers:
    #
    #     * OpenTelemetry (OTel) - To use the OTel provider, install and require the
    #     `opentelemetry-sdk` gem and then, pass in an instance of a
    #     `Aws::Telemetry::OTelProvider` for telemetry provider.
    #
    #   @option options [Aws::TokenProvider] :token_provider
    #     Your Bearer token used for authentication. This can be any class that includes and implements
    #     `Aws::TokenProvider`, or instance of any one of the following classes:
    #
    #     * `Aws::StaticTokenProvider` - Used for configuring static, non-refreshing
    #       tokens.
    #
    #     * `Aws::SSOTokenProvider` - Used for loading tokens from AWS SSO using an
    #       access token generated from `aws login`.
    #
    #     When `:token_provider` is not configured directly, the `Aws::TokenProviderChain`
    #     will be used to search for tokens configured for your profile in shared configuration files.
    #
    #   @option options [Boolean] :use_dualstack_endpoint
    #     When set to `true`, dualstack enabled endpoints (with `.aws` TLD)
    #     will be used if available.
    #
    #   @option options [Boolean] :use_fips_endpoint
    #     When set to `true`, fips compatible endpoints will be used if available.
    #     When a `fips` region is used, the region is normalized and this config
    #     is set to `true`.
    #
    #   @option options [Boolean] :validate_params (true)
    #     When `true`, request parameters are validated before
    #     sending the request.
    #
    #   @option options [Aws::SocialMessaging::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::SocialMessaging::EndpointParameters`.
    #
    #   @option options [Float] :http_continue_timeout (1)
    #     The number of seconds to wait for a 100-continue response before sending the
    #     request body.  This option has no effect unless the request has "Expect"
    #     header set to "100-continue".  Defaults to `nil` which  disables this
    #     behaviour.  This value can safely be set per request on the session.
    #
    #   @option options [Float] :http_idle_timeout (5)
    #     The number of seconds a connection is allowed to sit idle before it
    #     is considered stale.  Stale connections are closed and removed from the
    #     pool before making a request.
    #
    #   @option options [Float] :http_open_timeout (15)
    #     The default number of seconds to wait for response data.
    #     This value can safely be set per-request on the session.
    #
    #   @option options [URI::HTTP,String] :http_proxy
    #     A proxy to send requests through.  Formatted like 'http://proxy.com:123'.
    #
    #   @option options [Float] :http_read_timeout (60)
    #     The default number of seconds to wait for response data.
    #     This value can safely be set per-request on the session.
    #
    #   @option options [Boolean] :http_wire_trace (false)
    #     When `true`,  HTTP debug output will be sent to the `:logger`.
    #
    #   @option options [Proc] :on_chunk_received
    #     When a Proc object is provided, it will be used as callback when each chunk
    #     of the response body is received. It provides three arguments: the chunk,
    #     the number of bytes received, and the total number of
    #     bytes in the response (or nil if the server did not send a `content-length`).
    #
    #   @option options [Proc] :on_chunk_sent
    #     When a Proc object is provided, it will be used as callback when each chunk
    #     of the request body is sent. It provides three arguments: the chunk,
    #     the number of bytes read from the body, and the total number of
    #     bytes in the body.
    #
    #   @option options [Boolean] :raise_response_errors (true)
    #     When `true`, response errors are raised.
    #
    #   @option options [String] :ssl_ca_bundle
    #     Full path to the SSL certificate authority bundle file that should be used when
    #     verifying peer certificates.  If you do not pass `:ssl_ca_bundle` or
    #     `:ssl_ca_directory` the the system default will be used if available.
    #
    #   @option options [String] :ssl_ca_directory
    #     Full path of the directory that contains the unbundled SSL certificate
    #     authority files for verifying peer certificates.  If you do
    #     not pass `:ssl_ca_bundle` or `:ssl_ca_directory` the the system
    #     default will be used if available.
    #
    #   @option options [String] :ssl_ca_store
    #     Sets the X509::Store to verify peer certificate.
    #
    #   @option options [OpenSSL::X509::Certificate] :ssl_cert
    #     Sets a client certificate when creating http connections.
    #
    #   @option options [OpenSSL::PKey] :ssl_key
    #     Sets a client key when creating http connections.
    #
    #   @option options [Float] :ssl_timeout
    #     Sets the SSL timeout in seconds
    #
    #   @option options [Boolean] :ssl_verify_peer (true)
    #     When `true`, SSL peer certificates are verified when establishing a connection.
    #
    def initialize(*args)
      super
    end

    # @!group API Operations

    # This is only used through the Amazon Web Services console during
    # sign-up to associate your WhatsApp Business Account to your Amazon Web
    # Services account.
    #
    # @option params [Types::WhatsAppSignupCallback] :signup_callback
    #   Contains the callback access token.
    #
    # @option params [Types::WhatsAppSetupFinalization] :setup_finalization
    #   A JSON object that contains the phone numbers and WhatsApp Business
    #   Account to link to your account.
    #
    # @return [Types::AssociateWhatsAppBusinessAccountOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateWhatsAppBusinessAccountOutput#signup_callback_result #signup_callback_result} => Types::WhatsAppSignupCallbackResult
    #   * {Types::AssociateWhatsAppBusinessAccountOutput#status_code #status_code} => Integer
    #   * {Types::AssociateWhatsAppBusinessAccountOutput#linked_whats_app_business_account_id #linked_whats_app_business_account_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_whats_app_business_account({
    #     signup_callback: {
    #       access_token: "WhatsAppSignupCallbackAccessTokenString", # required
    #       callback_url: "WhatsAppSignupCallbackCallbackUrlString",
    #     },
    #     setup_finalization: {
    #       associate_in_progress_token: "AssociateInProgressToken", # required
    #       phone_numbers: [ # required
    #         {
    #           id: "WhatsAppPhoneNumber", # required
    #           two_factor_pin: "TwoFactorPin", # required
    #           data_localization_region: "IsoCountryCode",
    #           tags: [
    #             {
    #               key: "TagKeyString", # required
    #               value: "TagValueString",
    #             },
    #           ],
    #         },
    #       ],
    #       phone_number_parent: "LinkedWhatsAppBusinessAccountId",
    #       waba: {
    #         id: "WhatsAppBusinessAccountId",
    #         event_destinations: [
    #           {
    #             event_destination_arn: "EventDestinationArn", # required
    #             role_arn: "RoleArn",
    #           },
    #         ],
    #         tags: [
    #           {
    #             key: "TagKeyString", # required
    #             value: "TagValueString",
    #           },
    #         ],
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.signup_callback_result.associate_in_progress_token #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup #=> Hash
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].account_name #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].registration_status #=> String, one of "COMPLETE", "INCOMPLETE"
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers #=> Array
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].arn #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].phone_number #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].phone_number_id #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].meta_phone_number_id #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].display_phone_number_name #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].display_phone_number #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].quality_rating #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].data_localization_region #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].username #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].unregistered_whats_app_phone_numbers[0].username_status #=> String
    #   resp.signup_callback_result.linked_accounts_with_incomplete_setup["WhatsAppBusinessAccountId"].waba_id #=> String
    #   resp.status_code #=> Integer
    #   resp.linked_whats_app_business_account_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/AssociateWhatsAppBusinessAccount AWS API Documentation
    #
    # @overload associate_whats_app_business_account(params = {})
    # @param [Hash] params ({})
    def associate_whats_app_business_account(params = {}, options = {})
      req = build_request(:associate_whats_app_business_account, params)
      req.send_request(options)
    end

    # Creates a Meta Conversions API dataset for a WhatsApp Business
    # Account.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account to create a dataset for,
    #   formatted as `waba-01234567890123456789012345678901`.
    #
    # @return [Types::CreateWhatsAppDatasetOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateWhatsAppDatasetOutput#dataset_id #dataset_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_whats_app_dataset({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.dataset_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/CreateWhatsAppDataset AWS API Documentation
    #
    # @overload create_whats_app_dataset(params = {})
    # @param [Hash] params ({})
    def create_whats_app_dataset(params = {}, options = {})
      req = build_request(:create_whats_app_dataset, params)
      req.send_request(options)
    end

    # Creates a new WhatsApp Flow. Flows enable businesses to create rich,
    # interactive forms and experiences that users can complete without
    # leaving WhatsApp. The Flow is created in DRAFT status. If `publish` is
    # set to `true` and a valid `flowJson` is provided, the Flow is
    # published immediately.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account to associate with this Flow.
    #
    # @option params [required, String] :flow_name
    #   The name of the Flow. Must be unique within the WhatsApp Business
    #   Account.
    #
    # @option params [required, Array<String>] :categories
    #   The categories that classify the business purpose of the Flow. At
    #   least one category is required.
    #
    # @option params [String, StringIO, File] :flow_json
    #   The Flow JSON definition that describes the screens, components, and
    #   logic of the Flow. Maximum size is 10 MB.
    #
    # @option params [Boolean] :publish
    #   Set to `true` to publish the Flow immediately after creation. Requires
    #   a valid `flowJson` that passes Meta's validation.
    #
    # @option params [String] :clone_flow_id
    #   The ID of an existing Flow within the same WhatsApp Business Account
    #   to clone.
    #
    # @option params [String] :endpoint_uri
    #   The HTTPS endpoint that Meta calls for a data exchange Flow.
    #
    # @return [Types::CreateWhatsAppFlowOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateWhatsAppFlowOutput#flow_id #flow_id} => String
    #   * {Types::CreateWhatsAppFlowOutput#validation_errors #validation_errors} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_whats_app_flow({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_name: "MetaFlowName", # required
    #     categories: ["SIGN_UP"], # required, accepts SIGN_UP, SIGN_IN, APPOINTMENT_BOOKING, LEAD_GENERATION, SHOPPING, CONTACT_US, CUSTOMER_SUPPORT, SURVEY, OTHER
    #     flow_json: "data",
    #     publish: false,
    #     clone_flow_id: "MetaFlowId",
    #     endpoint_uri: "MetaFlowEndpointUri",
    #   })
    #
    # @example Response structure
    #
    #   resp.flow_id #=> String
    #   resp.validation_errors #=> Array
    #   resp.validation_errors[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/CreateWhatsAppFlow AWS API Documentation
    #
    # @overload create_whats_app_flow(params = {})
    # @param [Hash] params ({})
    def create_whats_app_flow(params = {}, options = {})
      req = build_request(:create_whats_app_flow, params)
      req.send_request(options)
    end

    # Creates a new WhatsApp message template from a custom definition.
    #
    # <note markdown="1"> Amazon Web Services End User Messaging Social does not store any
    # WhatsApp message template content.
    #
    #  </note>
    #
    # @option params [required, String, StringIO, File] :template_definition
    #   The complete template definition as a JSON blob.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account to associate with this
    #   template.
    #
    # @return [Types::CreateWhatsAppMessageTemplateOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateWhatsAppMessageTemplateOutput#meta_template_id #meta_template_id} => String
    #   * {Types::CreateWhatsAppMessageTemplateOutput#template_status #template_status} => String
    #   * {Types::CreateWhatsAppMessageTemplateOutput#category #category} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_whats_app_message_template({
    #     template_definition: "data", # required
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.meta_template_id #=> String
    #   resp.template_status #=> String
    #   resp.category #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/CreateWhatsAppMessageTemplate AWS API Documentation
    #
    # @overload create_whats_app_message_template(params = {})
    # @param [Hash] params ({})
    def create_whats_app_message_template(params = {}, options = {})
      req = build_request(:create_whats_app_message_template, params)
      req.send_request(options)
    end

    # Creates a new WhatsApp message template using a template from Meta's
    # template library.
    #
    # @option params [required, Types::MetaLibraryTemplate] :meta_library_template
    #   The template configuration from Meta's library, including
    #   customizations for buttons and body text.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account to associate with this
    #   template.
    #
    # @return [Types::CreateWhatsAppMessageTemplateFromLibraryOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateWhatsAppMessageTemplateFromLibraryOutput#meta_template_id #meta_template_id} => String
    #   * {Types::CreateWhatsAppMessageTemplateFromLibraryOutput#template_status #template_status} => String
    #   * {Types::CreateWhatsAppMessageTemplateFromLibraryOutput#category #category} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_whats_app_message_template_from_library({
    #     meta_library_template: { # required
    #       template_name: "MetaTemplateName", # required
    #       library_template_name: "MetaTemplateName", # required
    #       template_category: "MetaTemplateCategory", # required
    #       template_language: "MetaTemplateLanguage", # required
    #       library_template_button_inputs: [
    #         {
    #           type: "ButtonType",
    #           phone_number: "PhoneNumber",
    #           url: {
    #             "MetaUrlWithSuffixExampleKeyString" => "MetaUrlWithSuffixExampleValueString",
    #           },
    #           otp_type: "OtpType",
    #           zero_tap_terms_accepted: false,
    #           supported_apps: [
    #             {
    #               "SupportedAppKeyString" => "SupportedAppValueString",
    #             },
    #           ],
    #         },
    #       ],
    #       library_template_body_inputs: {
    #         add_contact_number: false,
    #         add_learn_more_link: false,
    #         add_security_recommendation: false,
    #         add_track_package_link: false,
    #         code_expiration_minutes: 1,
    #       },
    #     },
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.meta_template_id #=> String
    #   resp.template_status #=> String
    #   resp.category #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/CreateWhatsAppMessageTemplateFromLibrary AWS API Documentation
    #
    # @overload create_whats_app_message_template_from_library(params = {})
    # @param [Hash] params ({})
    def create_whats_app_message_template_from_library(params = {}, options = {})
      req = build_request(:create_whats_app_message_template_from_library, params)
      req.send_request(options)
    end

    # Uploads media for use in a WhatsApp message template.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this media
    #   upload.
    #
    # @option params [Types::S3File] :source_s3_file
    #   Contains information for the S3 bucket that contains media files.
    #
    # @return [Types::CreateWhatsAppMessageTemplateMediaOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateWhatsAppMessageTemplateMediaOutput#meta_header_handle #meta_header_handle} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_whats_app_message_template_media({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     source_s3_file: {
    #       bucket_name: "S3FileBucketNameString", # required
    #       key: "S3FileKeyString", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.meta_header_handle #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/CreateWhatsAppMessageTemplateMedia AWS API Documentation
    #
    # @overload create_whats_app_message_template_media(params = {})
    # @param [Hash] params ({})
    def create_whats_app_message_template_media(params = {}, options = {})
      req = build_request(:create_whats_app_message_template_media, params)
      req.send_request(options)
    end

    # Deletes a WhatsApp Flow permanently. Only Flows in DRAFT status can be
    # deleted. Published or deprecated Flows cannot be deleted.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_whats_app_flow({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/DeleteWhatsAppFlow AWS API Documentation
    #
    # @overload delete_whats_app_flow(params = {})
    # @param [Hash] params ({})
    def delete_whats_app_flow(params = {}, options = {})
      req = build_request(:delete_whats_app_flow, params)
      req.send_request(options)
    end

    # Delete a media object from the WhatsApp service. If the object is
    # still in an Amazon S3 bucket you should delete it from there too.
    #
    # @option params [required, String] :media_id
    #   The unique identifier of the media file to delete. Use the `mediaId`
    #   returned from [PostWhatsAppMessageMedia][1].
    #
    #
    #
    #   [1]: https://console.aws.amazon.com/social-messaging/latest/APIReference/API_PostWhatsAppMessageMedia.html
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the originating phone number associated with
    #   the media. Phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   [GetLinkedWhatsAppBusinessAccount][1] to find a phone number's id.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html
    #
    # @return [Types::DeleteWhatsAppMessageMediaOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteWhatsAppMessageMediaOutput#success #success} => Boolean
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_whats_app_message_media({
    #     media_id: "WhatsAppMediaId", # required
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.success #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/DeleteWhatsAppMessageMedia AWS API Documentation
    #
    # @overload delete_whats_app_message_media(params = {})
    # @param [Hash] params ({})
    def delete_whats_app_message_media(params = {}, options = {})
      req = build_request(:delete_whats_app_message_media, params)
      req.send_request(options)
    end

    # Deletes a WhatsApp message template.
    #
    # @option params [String] :meta_template_id
    #   The numeric ID of the template assigned by Meta.
    #
    # @option params [Boolean] :delete_all_languages
    #   If true, deletes all language versions of the template.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this template.
    #
    # @option params [required, String] :template_name
    #   The name of the template to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_whats_app_message_template({
    #     meta_template_id: "MetaTemplateId",
    #     delete_all_languages: false,
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     template_name: "MetaTemplateName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/DeleteWhatsAppMessageTemplate AWS API Documentation
    #
    # @overload delete_whats_app_message_template(params = {})
    # @param [Hash] params ({})
    def delete_whats_app_message_template(params = {}, options = {})
      req = build_request(:delete_whats_app_message_template, params)
      req.send_request(options)
    end

    # Deletes the business username of a WhatsApp business phone number.
    # Other businesses can then claim the username.
    #
    # If your Amazon Web Services account hasn't accepted the WhatsApp
    # username agreement, this operation returns `AccessDeniedException`.
    # Accept the agreement, and then retry the request.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the phone number whose username to delete.
    #   The phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_whats_app_username({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/DeleteWhatsAppUsername AWS API Documentation
    #
    # @overload delete_whats_app_username(params = {})
    # @param [Hash] params ({})
    def delete_whats_app_username(params = {}, options = {})
      req = build_request(:delete_whats_app_username, params)
      req.send_request(options)
    end

    # Deprecates a published WhatsApp Flow, marking it as no longer
    # recommended for use. The Flow must be in PUBLISHED status. This is an
    # irreversible operation.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow to deprecate.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.deprecate_whats_app_flow({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/DeprecateWhatsAppFlow AWS API Documentation
    #
    # @overload deprecate_whats_app_flow(params = {})
    # @param [Hash] params ({})
    def deprecate_whats_app_flow(params = {}, options = {})
      req = build_request(:deprecate_whats_app_flow, params)
      req.send_request(options)
    end

    # Disassociate a WhatsApp Business Account (WABA) from your Amazon Web
    # Services account.
    #
    # @option params [required, String] :id
    #   The unique identifier of your WhatsApp Business Account. WABA
    #   identifiers are formatted as `waba-01234567890123456789012345678901`.
    #   Use [ListLinkedWhatsAppBusinessAccounts][1] to list all WABAs and
    #   their details.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_ListLinkedWhatsAppBusinessAccounts.html
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_whats_app_business_account({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/DisassociateWhatsAppBusinessAccount AWS API Documentation
    #
    # @overload disassociate_whats_app_business_account(params = {})
    # @param [Hash] params ({})
    def disassociate_whats_app_business_account(params = {}, options = {})
      req = build_request(:disassociate_whats_app_business_account, params)
      req.send_request(options)
    end

    # Get the details of your linked WhatsApp Business Account.
    #
    # @option params [required, String] :id
    #   The unique identifier, from Amazon Web Services, of the linked
    #   WhatsApp Business Account. WABA identifiers are formatted as
    #   `waba-01234567890123456789012345678901`. Use
    #   [ListLinkedWhatsAppBusinessAccounts][1] to list all WABAs and their
    #   details.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_ListLinkedWhatsAppBusinessAccounts.html
    #
    # @return [Types::GetLinkedWhatsAppBusinessAccountOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetLinkedWhatsAppBusinessAccountOutput#account #account} => Types::LinkedWhatsAppBusinessAccount
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_linked_whats_app_business_account({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.account.arn #=> String
    #   resp.account.id #=> String
    #   resp.account.waba_id #=> String
    #   resp.account.registration_status #=> String, one of "COMPLETE", "INCOMPLETE"
    #   resp.account.link_date #=> Time
    #   resp.account.waba_name #=> String
    #   resp.account.event_destinations #=> Array
    #   resp.account.event_destinations[0].event_destination_arn #=> String
    #   resp.account.event_destinations[0].role_arn #=> String
    #   resp.account.marketing_messages_onboarding_status #=> String
    #   resp.account.direct_send_enforcement_status #=> String
    #   resp.account.direct_send_enforcement_status_expires_at #=> Time
    #   resp.account.dataset_id #=> String
    #   resp.account.phone_numbers #=> Array
    #   resp.account.phone_numbers[0].arn #=> String
    #   resp.account.phone_numbers[0].phone_number #=> String
    #   resp.account.phone_numbers[0].phone_number_id #=> String
    #   resp.account.phone_numbers[0].meta_phone_number_id #=> String
    #   resp.account.phone_numbers[0].display_phone_number_name #=> String
    #   resp.account.phone_numbers[0].display_phone_number #=> String
    #   resp.account.phone_numbers[0].quality_rating #=> String
    #   resp.account.phone_numbers[0].data_localization_region #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetLinkedWhatsAppBusinessAccount AWS API Documentation
    #
    # @overload get_linked_whats_app_business_account(params = {})
    # @param [Hash] params ({})
    def get_linked_whats_app_business_account(params = {}, options = {})
      req = build_request(:get_linked_whats_app_business_account, params)
      req.send_request(options)
    end

    # Retrieve the WABA account id and phone number details of a WhatsApp
    # business account phone number.
    #
    # @option params [required, String] :id
    #   The unique identifier of the phone number. Phone number identifiers
    #   are formatted as `phone-number-id-01234567890123456789012345678901`.
    #   Use [GetLinkedWhatsAppBusinessAccount][1] to find a phone number's
    #   id.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html
    #
    # @return [Types::GetLinkedWhatsAppBusinessAccountPhoneNumberOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetLinkedWhatsAppBusinessAccountPhoneNumberOutput#phone_number #phone_number} => Types::WhatsAppPhoneNumberDetail
    #   * {Types::GetLinkedWhatsAppBusinessAccountPhoneNumberOutput#linked_whats_app_business_account_id #linked_whats_app_business_account_id} => String
    #   * {Types::GetLinkedWhatsAppBusinessAccountPhoneNumberOutput#call_settings #call_settings} => Types::WhatsAppCallSettings
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_linked_whats_app_business_account_phone_number({
    #     id: "WhatsAppPhoneNumberId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.phone_number.arn #=> String
    #   resp.phone_number.phone_number #=> String
    #   resp.phone_number.phone_number_id #=> String
    #   resp.phone_number.meta_phone_number_id #=> String
    #   resp.phone_number.display_phone_number_name #=> String
    #   resp.phone_number.display_phone_number #=> String
    #   resp.phone_number.quality_rating #=> String
    #   resp.phone_number.data_localization_region #=> String
    #   resp.phone_number.username #=> String
    #   resp.phone_number.username_status #=> String
    #   resp.linked_whats_app_business_account_id #=> String
    #   resp.call_settings.call_enabled #=> Boolean
    #   resp.call_settings.call_hours.enabled #=> Boolean
    #   resp.call_settings.call_hours.timezone #=> String
    #   resp.call_settings.call_hours.weekly_operating_hours #=> Array
    #   resp.call_settings.call_hours.weekly_operating_hours[0].day_of_week #=> String, one of "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"
    #   resp.call_settings.call_hours.weekly_operating_hours[0].open_time.hours #=> Integer
    #   resp.call_settings.call_hours.weekly_operating_hours[0].open_time.minutes #=> Integer
    #   resp.call_settings.call_hours.weekly_operating_hours[0].close_time.hours #=> Integer
    #   resp.call_settings.call_hours.weekly_operating_hours[0].close_time.minutes #=> Integer
    #   resp.call_settings.call_hours.holiday_schedule #=> Array
    #   resp.call_settings.call_hours.holiday_schedule[0].date #=> String
    #   resp.call_settings.call_hours.holiday_schedule[0].start_time.hours #=> Integer
    #   resp.call_settings.call_hours.holiday_schedule[0].start_time.minutes #=> Integer
    #   resp.call_settings.call_hours.holiday_schedule[0].end_time.hours #=> Integer
    #   resp.call_settings.call_hours.holiday_schedule[0].end_time.minutes #=> Integer
    #   resp.call_settings.call_icon_visibility #=> String
    #   resp.call_settings.callback_permission_status #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetLinkedWhatsAppBusinessAccountPhoneNumber AWS API Documentation
    #
    # @overload get_linked_whats_app_business_account_phone_number(params = {})
    # @param [Hash] params ({})
    def get_linked_whats_app_business_account_phone_number(params = {}, options = {})
      req = build_request(:get_linked_whats_app_business_account_phone_number, params)
      req.send_request(options)
    end

    # Retrieves the business public key for a phone number and its signature
    # status.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the phone number whose business public key to
    #   retrieve.
    #
    # @return [Types::GetWhatsAppBusinessPublicKeyOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetWhatsAppBusinessPublicKeyOutput#business_public_key #business_public_key} => String
    #   * {Types::GetWhatsAppBusinessPublicKeyOutput#business_public_key_signature_status #business_public_key_signature_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_whats_app_business_public_key({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.business_public_key #=> String
    #   resp.business_public_key_signature_status #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetWhatsAppBusinessPublicKey AWS API Documentation
    #
    # @overload get_whats_app_business_public_key(params = {})
    # @param [Hash] params ({})
    def get_whats_app_business_public_key(params = {}, options = {})
      req = build_request(:get_whats_app_business_public_key, params)
      req.send_request(options)
    end

    # Retrieves the current calling permission for a WhatsApp end user,
    # along with the calling actions the business is allowed to take with
    # that user. Provide the destination phone number or the business-scoped
    # user ID to identify the end user.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the business phone number for which to
    #   retrieve the calling permission. The phone number identifiers are
    #   formatted as `phone-number-id-01234567890123456789012345678901`.
    #
    # @option params [String] :destination_phone_number
    #   The end user's phone number, in E.164 format, for which to retrieve
    #   the calling permission.
    #
    # @option params [String] :end_user_bsuid
    #   The business-scoped user identifier (BSUID) of the end user for which
    #   to retrieve the calling permission.
    #
    # @return [Types::GetWhatsAppCallPermissionOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetWhatsAppCallPermissionOutput#permission #permission} => Types::WhatsAppCallPermission
    #   * {Types::GetWhatsAppCallPermissionOutput#actions #actions} => Array&lt;Types::WhatsAppCallPermissionAction&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_whats_app_call_permission({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #     destination_phone_number: "WhatsAppDestinationPhoneNumber",
    #     end_user_bsuid: "WhatsAppBusinessScopedUserId",
    #   })
    #
    # @example Response structure
    #
    #   resp.permission.status #=> String
    #   resp.permission.expiration_time #=> Time
    #   resp.actions #=> Array
    #   resp.actions[0].action_name #=> String
    #   resp.actions[0].can_perform_action #=> Boolean
    #   resp.actions[0].limits #=> Array
    #   resp.actions[0].limits[0].time_period #=> String
    #   resp.actions[0].limits[0].max_allowed #=> Integer
    #   resp.actions[0].limits[0].current_usage #=> Integer
    #   resp.actions[0].limits[0].limit_expiration_time #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetWhatsAppCallPermission AWS API Documentation
    #
    # @overload get_whats_app_call_permission(params = {})
    # @param [Hash] params ({})
    def get_whats_app_call_permission(params = {}, options = {})
      req = build_request(:get_whats_app_call_permission, params)
      req.send_request(options)
    end

    # Retrieves the metadata and status of a WhatsApp Flow, including
    # validation errors, preview information, and health status.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow to retrieve.
    #
    # @return [Types::GetWhatsAppFlowOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetWhatsAppFlowOutput#flow_id #flow_id} => String
    #   * {Types::GetWhatsAppFlowOutput#flow_name #flow_name} => String
    #   * {Types::GetWhatsAppFlowOutput#flow_status #flow_status} => String
    #   * {Types::GetWhatsAppFlowOutput#categories #categories} => Array&lt;String&gt;
    #   * {Types::GetWhatsAppFlowOutput#validation_errors #validation_errors} => Array&lt;String&gt;
    #   * {Types::GetWhatsAppFlowOutput#json_version #json_version} => String
    #   * {Types::GetWhatsAppFlowOutput#data_api_version #data_api_version} => String
    #   * {Types::GetWhatsAppFlowOutput#endpoint_uri #endpoint_uri} => String
    #   * {Types::GetWhatsAppFlowOutput#preview #preview} => Types::MetaFlowPreviewInfo
    #   * {Types::GetWhatsAppFlowOutput#whats_app_business_account #whats_app_business_account} => Types::MetaFlowWhatsAppBusinessAccountInfo
    #   * {Types::GetWhatsAppFlowOutput#application #application} => Types::MetaFlowApplicationInfo
    #   * {Types::GetWhatsAppFlowOutput#health_status #health_status} => Types::MetaFlowHealthStatus
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_whats_app_flow({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.flow_id #=> String
    #   resp.flow_name #=> String
    #   resp.flow_status #=> String
    #   resp.categories #=> Array
    #   resp.categories[0] #=> String, one of "SIGN_UP", "SIGN_IN", "APPOINTMENT_BOOKING", "LEAD_GENERATION", "SHOPPING", "CONTACT_US", "CUSTOMER_SUPPORT", "SURVEY", "OTHER"
    #   resp.validation_errors #=> Array
    #   resp.validation_errors[0] #=> String
    #   resp.json_version #=> String
    #   resp.data_api_version #=> String
    #   resp.endpoint_uri #=> String
    #   resp.preview.preview_url #=> String
    #   resp.preview.expires_at #=> String
    #   resp.whats_app_business_account.id #=> String
    #   resp.whats_app_business_account.name #=> String
    #   resp.whats_app_business_account.currency #=> String
    #   resp.whats_app_business_account.timezone_id #=> String
    #   resp.whats_app_business_account.message_template_namespace #=> String
    #   resp.application.link #=> String
    #   resp.application.name #=> String
    #   resp.application.id #=> String
    #   resp.health_status.can_send_message #=> String
    #   resp.health_status.entities #=> Array
    #   resp.health_status.entities[0].entity_type #=> String
    #   resp.health_status.entities[0].id #=> String
    #   resp.health_status.entities[0].can_send_message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetWhatsAppFlow AWS API Documentation
    #
    # @overload get_whats_app_flow(params = {})
    # @param [Hash] params ({})
    def get_whats_app_flow(params = {}, options = {})
      req = build_request(:get_whats_app_flow, params)
      req.send_request(options)
    end

    # Generates a web preview URL for testing a WhatsApp Flow before
    # publishing. Preview URLs expire in 30 days and can be shared with
    # stakeholders for review.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow to preview.
    #
    # @option params [Boolean] :invalidate
    #   Set to `true` to force generation of a new preview URL. Use this if
    #   the previous URL has been compromised or you want a fresh expiration
    #   period.
    #
    # @return [Types::GetWhatsAppFlowPreviewOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetWhatsAppFlowPreviewOutput#flow_id #flow_id} => String
    #   * {Types::GetWhatsAppFlowPreviewOutput#preview #preview} => Types::MetaFlowPreviewInfo
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_whats_app_flow_preview({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #     invalidate: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.flow_id #=> String
    #   resp.preview.preview_url #=> String
    #   resp.preview.expires_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetWhatsAppFlowPreview AWS API Documentation
    #
    # @overload get_whats_app_flow_preview(params = {})
    # @param [Hash] params ({})
    def get_whats_app_flow_preview(params = {}, options = {})
      req = build_request(:get_whats_app_flow_preview, params)
      req.send_request(options)
    end

    # Get a media file from the WhatsApp service. On successful completion
    # the media file is retrieved from Meta and stored in the specified
    # Amazon S3 bucket. Use either `destinationS3File` or
    # `destinationS3PresignedUrl` for the destination. If both are used then
    # an `InvalidParameterException` is returned.
    #
    # @option params [required, String] :media_id
    #   The unique identifier for the media file.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the originating phone number for the WhatsApp
    #   message media. The phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   [GetLinkedWhatsAppBusinessAccount][1] to find a phone number's id.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html
    #
    # @option params [Boolean] :metadata_only
    #   Set to `True` to get only the metadata for the file.
    #
    # @option params [Types::S3PresignedUrl] :destination_s3_presigned_url
    #   The presign url of the media file.
    #
    # @option params [Types::S3File] :destination_s3_file
    #   The `bucketName` and `key` of the S3 media file.
    #
    # @return [Types::GetWhatsAppMessageMediaOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetWhatsAppMessageMediaOutput#mime_type #mime_type} => String
    #   * {Types::GetWhatsAppMessageMediaOutput#file_size #file_size} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_whats_app_message_media({
    #     media_id: "WhatsAppMediaId", # required
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #     metadata_only: false,
    #     destination_s3_presigned_url: {
    #       url: "S3PresignedUrlUrlString", # required
    #       headers: { # required
    #         "String" => "String",
    #       },
    #     },
    #     destination_s3_file: {
    #       bucket_name: "S3FileBucketNameString", # required
    #       key: "S3FileKeyString", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.mime_type #=> String
    #   resp.file_size #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetWhatsAppMessageMedia AWS API Documentation
    #
    # @overload get_whats_app_message_media(params = {})
    # @param [Hash] params ({})
    def get_whats_app_message_media(params = {}, options = {})
      req = build_request(:get_whats_app_message_media, params)
      req.send_request(options)
    end

    # Retrieves a specific WhatsApp message template.
    #
    # @option params [String] :meta_template_id
    #   The numeric ID of the template assigned by Meta.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this template.
    #
    # @option params [String] :template_name
    #   The name of the message template. Use together with
    #   `templateLanguageCode` as an alternative to `metaTemplateId` to
    #   identify a template.
    #
    # @option params [String] :template_language_code
    #   The language code of the message template (for example, `en` or
    #   `en_US`). Use together with `templateName` as an alternative to
    #   `metaTemplateId` to identify a template.
    #
    # @return [Types::GetWhatsAppMessageTemplateOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetWhatsAppMessageTemplateOutput#template #template} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_whats_app_message_template({
    #     meta_template_id: "MetaTemplateId",
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     template_name: "MetaTemplateName",
    #     template_language_code: "MetaTemplateLanguage",
    #   })
    #
    # @example Response structure
    #
    #   resp.template #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/GetWhatsAppMessageTemplate AWS API Documentation
    #
    # @overload get_whats_app_message_template(params = {})
    # @param [Hash] params ({})
    def get_whats_app_message_template(params = {}, options = {})
      req = build_request(:get_whats_app_message_template, params)
      req.send_request(options)
    end

    # List all WhatsApp Business Accounts linked to your Amazon Web Services
    # account.
    #
    # @option params [String] :next_token
    #   The next token for pagination.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @return [Types::ListLinkedWhatsAppBusinessAccountsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListLinkedWhatsAppBusinessAccountsOutput#linked_accounts #linked_accounts} => Array&lt;Types::LinkedWhatsAppBusinessAccountSummary&gt;
    #   * {Types::ListLinkedWhatsAppBusinessAccountsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_linked_whats_app_business_accounts({
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.linked_accounts #=> Array
    #   resp.linked_accounts[0].arn #=> String
    #   resp.linked_accounts[0].id #=> String
    #   resp.linked_accounts[0].waba_id #=> String
    #   resp.linked_accounts[0].registration_status #=> String, one of "COMPLETE", "INCOMPLETE"
    #   resp.linked_accounts[0].link_date #=> Time
    #   resp.linked_accounts[0].waba_name #=> String
    #   resp.linked_accounts[0].event_destinations #=> Array
    #   resp.linked_accounts[0].event_destinations[0].event_destination_arn #=> String
    #   resp.linked_accounts[0].event_destinations[0].role_arn #=> String
    #   resp.linked_accounts[0].marketing_messages_onboarding_status #=> String
    #   resp.linked_accounts[0].direct_send_enforcement_status #=> String
    #   resp.linked_accounts[0].direct_send_enforcement_status_expires_at #=> Time
    #   resp.linked_accounts[0].dataset_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/ListLinkedWhatsAppBusinessAccounts AWS API Documentation
    #
    # @overload list_linked_whats_app_business_accounts(params = {})
    # @param [Hash] params ({})
    def list_linked_whats_app_business_accounts(params = {}, options = {})
      req = build_request(:list_linked_whats_app_business_accounts, params)
      req.send_request(options)
    end

    # List all tags associated with a resource, such as a phone number or
    # WABA.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to retrieve the tags
    #   from.
    #
    # @return [Types::ListTagsForResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceOutput#status_code #status_code} => Integer
    #   * {Types::ListTagsForResourceOutput#tags #tags} => Array&lt;Types::Tag&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "Arn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status_code #=> Integer
    #   resp.tags #=> Array
    #   resp.tags[0].key #=> String
    #   resp.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Lists the assets (Flow JSON definition) of a WhatsApp Flow with
    # presigned download URLs. Download URLs are generated by Meta and
    # expire after a short period.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow whose assets to list.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page.
    #
    # @return [Types::ListWhatsAppFlowAssetsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListWhatsAppFlowAssetsOutput#flow_assets #flow_assets} => Array&lt;Types::MetaFlowAsset&gt;
    #   * {Types::ListWhatsAppFlowAssetsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_whats_app_flow_assets({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.flow_assets #=> Array
    #   resp.flow_assets[0].name #=> String
    #   resp.flow_assets[0].asset_type #=> String
    #   resp.flow_assets[0].download_url #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/ListWhatsAppFlowAssets AWS API Documentation
    #
    # @overload list_whats_app_flow_assets(params = {})
    # @param [Hash] params ({})
    def list_whats_app_flow_assets(params = {}, options = {})
      req = build_request(:list_whats_app_flow_assets, params)
      req.send_request(options)
    end

    # Lists all WhatsApp Flows for a WhatsApp Business Account. Returns
    # summary information including Flow ID, name, status, and categories.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account to list Flows for.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page.
    #
    # @return [Types::ListWhatsAppFlowsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListWhatsAppFlowsOutput#flows #flows} => Array&lt;Types::MetaFlowSummary&gt;
    #   * {Types::ListWhatsAppFlowsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_whats_app_flows({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.flows #=> Array
    #   resp.flows[0].flow_id #=> String
    #   resp.flows[0].flow_name #=> String
    #   resp.flows[0].flow_status #=> String
    #   resp.flows[0].flow_categories #=> Array
    #   resp.flows[0].flow_categories[0] #=> String, one of "SIGN_UP", "SIGN_IN", "APPOINTMENT_BOOKING", "LEAD_GENERATION", "SHOPPING", "CONTACT_US", "CUSTOMER_SUPPORT", "SURVEY", "OTHER"
    #   resp.flows[0].validation_errors #=> Array
    #   resp.flows[0].validation_errors[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/ListWhatsAppFlows AWS API Documentation
    #
    # @overload list_whats_app_flows(params = {})
    # @param [Hash] params ({})
    def list_whats_app_flows(params = {}, options = {})
      req = build_request(:list_whats_app_flows, params)
      req.send_request(options)
    end

    # Lists WhatsApp message templates for a specific WhatsApp Business
    # Account.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account to list templates for.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page (1-100).
    #
    # @return [Types::ListWhatsAppMessageTemplatesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListWhatsAppMessageTemplatesOutput#templates #templates} => Array&lt;Types::TemplateSummary&gt;
    #   * {Types::ListWhatsAppMessageTemplatesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_whats_app_message_templates({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.templates #=> Array
    #   resp.templates[0].template_name #=> String
    #   resp.templates[0].meta_template_id #=> String
    #   resp.templates[0].template_status #=> String
    #   resp.templates[0].template_quality_score #=> String
    #   resp.templates[0].template_language #=> String
    #   resp.templates[0].template_category #=> String
    #   resp.templates[0].template_source #=> String
    #   resp.templates[0].correct_category #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/ListWhatsAppMessageTemplates AWS API Documentation
    #
    # @overload list_whats_app_message_templates(params = {})
    # @param [Hash] params ({})
    def list_whats_app_message_templates(params = {}, options = {})
      req = build_request(:list_whats_app_message_templates, params)
      req.send_request(options)
    end

    # Lists templates available in Meta's template library for WhatsApp
    # messaging.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page (1-100).
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account to list library templates for.
    #
    # @option params [Hash<String,String>] :filters
    #   Map of filters to apply (searchKey, topic, usecase, industry,
    #   language).
    #
    # @return [Types::ListWhatsAppTemplateLibraryOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListWhatsAppTemplateLibraryOutput#meta_library_templates #meta_library_templates} => Array&lt;Types::MetaLibraryTemplateDefinition&gt;
    #   * {Types::ListWhatsAppTemplateLibraryOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_whats_app_template_library({
    #     next_token: "NextToken",
    #     max_results: 1,
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     filters: {
    #       "FilterKeyString" => "FilterValueString",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.meta_library_templates #=> Array
    #   resp.meta_library_templates[0].template_name #=> String
    #   resp.meta_library_templates[0].template_language #=> String
    #   resp.meta_library_templates[0].template_category #=> String
    #   resp.meta_library_templates[0].template_topic #=> String
    #   resp.meta_library_templates[0].template_use_case #=> String
    #   resp.meta_library_templates[0].template_industry #=> Array
    #   resp.meta_library_templates[0].template_industry[0] #=> String
    #   resp.meta_library_templates[0].template_header #=> String
    #   resp.meta_library_templates[0].template_body #=> String
    #   resp.meta_library_templates[0].template_buttons #=> Array
    #   resp.meta_library_templates[0].template_buttons[0].type #=> String
    #   resp.meta_library_templates[0].template_buttons[0].text #=> String
    #   resp.meta_library_templates[0].template_buttons[0].phone_number #=> String
    #   resp.meta_library_templates[0].template_buttons[0].url #=> String
    #   resp.meta_library_templates[0].template_buttons[0].otp_type #=> String
    #   resp.meta_library_templates[0].template_buttons[0].zero_tap_terms_accepted #=> Boolean
    #   resp.meta_library_templates[0].template_buttons[0].supported_apps #=> Array
    #   resp.meta_library_templates[0].template_buttons[0].supported_apps[0] #=> Hash
    #   resp.meta_library_templates[0].template_buttons[0].supported_apps[0]["SupportedAppKeyString"] #=> String
    #   resp.meta_library_templates[0].template_id #=> String
    #   resp.meta_library_templates[0].template_body_example_params #=> Array
    #   resp.meta_library_templates[0].template_body_example_params[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/ListWhatsAppTemplateLibrary AWS API Documentation
    #
    # @overload list_whats_app_template_library(params = {})
    # @param [Hash] params ({})
    def list_whats_app_template_library(params = {}, options = {})
      req = build_request(:list_whats_app_template_library, params)
      req.send_request(options)
    end

    # Lists the usernames that Meta has reserved for the business portfolio
    # of a WhatsApp business phone number. A reserved username is more
    # likely to be approved. To adopt one, call `UpdateWhatsAppUsername`. If
    # a Facebook Page or Instagram account already uses a suggested
    # username, you must link your phone number to that account first.
    #
    # If your Amazon Web Services account hasn't accepted the WhatsApp
    # username agreement, this operation returns `AccessDeniedException`.
    # Accept the agreement, and then retry the request.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the phone number to list username suggestions
    #   for. The phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    #
    # @return [Types::ListWhatsAppUsernameSuggestionsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListWhatsAppUsernameSuggestionsOutput#meta_username_suggestions #meta_username_suggestions} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_whats_app_username_suggestions({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.meta_username_suggestions #=> Array
    #   resp.meta_username_suggestions[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/ListWhatsAppUsernameSuggestions AWS API Documentation
    #
    # @overload list_whats_app_username_suggestions(params = {})
    # @param [Hash] params ({})
    def list_whats_app_username_suggestions(params = {}, options = {})
      req = build_request(:list_whats_app_username_suggestions, params)
      req.send_request(options)
    end

    # Upload a media file to the WhatsApp service. Only the specified
    # `originationPhoneNumberId` has the permissions to send the media file
    # when using [SendWhatsAppMessage][1]. You must use either
    # `sourceS3File` or `sourceS3PresignedUrl` for the source. If both or
    # neither are specified then an `InvalidParameterException` is returned.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_SendWhatsAppMessage.html
    #
    # @option params [required, String] :origination_phone_number_id
    #   The ID of the phone number to associate with the WhatsApp media file.
    #   The phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   [GetLinkedWhatsAppBusinessAccount][1] to find a phone number's id.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html
    #
    # @option params [Types::S3PresignedUrl] :source_s3_presigned_url
    #   The source presign url of the media file.
    #
    # @option params [Types::S3File] :source_s3_file
    #   The source S3 url for the media file.
    #
    # @return [Types::PostWhatsAppMessageMediaOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PostWhatsAppMessageMediaOutput#media_id #media_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.post_whats_app_message_media({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #     source_s3_presigned_url: {
    #       url: "S3PresignedUrlUrlString", # required
    #       headers: { # required
    #         "String" => "String",
    #       },
    #     },
    #     source_s3_file: {
    #       bucket_name: "S3FileBucketNameString", # required
    #       key: "S3FileKeyString", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.media_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/PostWhatsAppMessageMedia AWS API Documentation
    #
    # @overload post_whats_app_message_media(params = {})
    # @param [Hash] params ({})
    def post_whats_app_message_media(params = {}, options = {})
      req = build_request(:post_whats_app_message_media, params)
      req.send_request(options)
    end

    # Publishes a WhatsApp Flow, making it available for use in template
    # messages. The Flow must be in DRAFT status with valid Flow JSON that
    # passes Meta's validation. This is an irreversible operation.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow to publish.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.publish_whats_app_flow({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/PublishWhatsAppFlow AWS API Documentation
    #
    # @overload publish_whats_app_flow(params = {})
    # @param [Hash] params ({})
    def publish_whats_app_flow(params = {}, options = {})
      req = build_request(:publish_whats_app_flow, params)
      req.send_request(options)
    end

    # Add an event destination to log event data from WhatsApp for a
    # WhatsApp Business Account (WABA). A WABA can only have one event
    # destination at a time. All resources associated with the WABA use the
    # same event destination.
    #
    # @option params [required, String] :id
    #   The unique identifier of your WhatsApp Business Account. WABA
    #   identifiers are formatted as `waba-01234567890123456789012345678901`.
    #   Use [ListLinkedWhatsAppBusinessAccounts][1] to list all WABAs and
    #   their details.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_ListLinkedWhatsAppBusinessAccounts.html
    #
    # @option params [required, Array<Types::WhatsAppBusinessAccountEventDestination>] :event_destinations
    #   An array of `WhatsAppBusinessAccountEventDestination` event
    #   destinations.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_whats_app_business_account_event_destinations({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     event_destinations: [ # required
    #       {
    #         event_destination_arn: "EventDestinationArn", # required
    #         role_arn: "RoleArn",
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/PutWhatsAppBusinessAccountEventDestinations AWS API Documentation
    #
    # @overload put_whats_app_business_account_event_destinations(params = {})
    # @param [Hash] params ({})
    def put_whats_app_business_account_event_destinations(params = {}, options = {})
      req = build_request(:put_whats_app_business_account_event_destinations, params)
      req.send_request(options)
    end

    # Sets the business public key used to encrypt the data exchanged with
    # the endpoint of a data exchange Flow.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the phone number to associate with the
    #   business public key.
    #
    # @option params [String] :business_public_key
    #   The PEM-encoded 2048-bit RSA public key to set. Mutually exclusive
    #   with `kmsKeyArn`.
    #
    # @option params [String] :kms_key_arn
    #   The ARN of a customer managed asymmetric RSA key in Amazon Web
    #   Services KMS. Mutually exclusive with `businessPublicKey`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_whats_app_business_public_key({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #     business_public_key: "BusinessPublicKeyPem",
    #     kms_key_arn: "KmsKeyArn",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/PutWhatsAppBusinessPublicKey AWS API Documentation
    #
    # @overload put_whats_app_business_public_key(params = {})
    # @param [Hash] params ({})
    def put_whats_app_business_public_key(params = {}, options = {})
      req = build_request(:put_whats_app_business_public_key, params)
      req.send_request(options)
    end

    # Sends a WhatsApp calling event, such as connecting or terminating a
    # call, for a business phone number. This operation passes the event
    # through to Meta. To use this operation, the origination phone number
    # must belong to a WhatsApp Business Account that is linked to your
    # Amazon Web Services account.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the origination phone number for the call.
    #   The phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    #
    # @option params [required, String] :meta_api_version
    #   The version of the Meta Graph API to use for the request.
    #
    # @option params [required, String, StringIO, File] :call_event
    #   The call event payload to send, as a JSON blob in the format defined
    #   by the Meta calling API.
    #
    # @return [Types::SendWhatsAppCallEventOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SendWhatsAppCallEventOutput#call_id #call_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.send_whats_app_call_event({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #     meta_api_version: "String", # required
    #     call_event: "data", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.call_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/SendWhatsAppCallEvent AWS API Documentation
    #
    # @overload send_whats_app_call_event(params = {})
    # @param [Hash] params ({})
    def send_whats_app_call_event(params = {}, options = {})
      req = build_request(:send_whats_app_call_event, params)
      req.send_request(options)
    end

    # Sends a conversion event to Meta's Conversions API for the specified
    # WhatsApp Business Account dataset.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with the dataset,
    #   formatted as `waba-01234567890123456789012345678901`.
    #
    # @option params [required, String] :dataset_id
    #   The Meta-generated dataset ID to send the event to.
    #
    # @option params [required, String, StringIO, File] :event_data
    #   The raw Meta Conversions API event payload as a JSON blob. See
    #   [Meta's server event parameters][1] for the supported format.
    #
    #
    #
    #   [1]: https://developers.facebook.com/docs/marketing-api/conversions-api/parameters/server-event
    #
    # @return [Types::SendWhatsAppConversionEventOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SendWhatsAppConversionEventOutput#request_id #request_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.send_whats_app_conversion_event({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     dataset_id: "WhatsAppDatasetId", # required
    #     event_data: "data", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.request_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/SendWhatsAppConversionEvent AWS API Documentation
    #
    # @overload send_whats_app_conversion_event(params = {})
    # @param [Hash] params ({})
    def send_whats_app_conversion_event(params = {}, options = {})
      req = build_request(:send_whats_app_conversion_event, params)
      req.send_request(options)
    end

    # Send a WhatsApp message. For examples of sending a message using the
    # Amazon Web Services CLI, see [Sending messages][1] in the <i>
    # <i>Amazon Web Services End User Messaging Social User Guide</i> </i>.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/social-messaging/latest/userguide/send-message.html
    #
    # @option params [required, String] :origination_phone_number_id
    #   The ID of the phone number used to send the WhatsApp message. If you
    #   are sending a media file only the `originationPhoneNumberId` used to
    #   upload the file can be used. Phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   [GetLinkedWhatsAppBusinessAccount][1] to find a phone number's id.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html
    #
    # @option params [required, String, StringIO, File] :message
    #   The message to send through WhatsApp. The length is in KB. The message
    #   field passes through a WhatsApp Message object, see [Messages][1] in
    #   the *WhatsApp Business Platform Cloud API Reference*.
    #
    #
    #
    #   [1]: https://developers.facebook.com/docs/whatsapp/cloud-api/reference/messages
    #
    # @option params [required, String] :meta_api_version
    #   The API version for the request formatted as `v{VersionNumber}`. For a
    #   list of supported API versions and Amazon Web Services Regions, see [
    #   *Amazon Web Services End User Messaging Social API* Service
    #   Endpoints][1] in the *Amazon Web Services General Reference*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/end-user-messaging.html
    #
    # @return [Types::SendWhatsAppMessageOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SendWhatsAppMessageOutput#message_id #message_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.send_whats_app_message({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #     message: "data", # required
    #     meta_api_version: "String", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.message_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/SendWhatsAppMessage AWS API Documentation
    #
    # @overload send_whats_app_message(params = {})
    # @param [Hash] params ({})
    def send_whats_app_message(params = {}, options = {})
      req = build_request(:send_whats_app_message, params)
      req.send_request(options)
    end

    # Adds or overwrites only the specified tags for the specified resource.
    # When you specify an existing tag key, the value is overwritten with
    # the new value.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to tag.
    #
    # @option params [required, Array<Types::Tag>] :tags
    #   The tags to add to the resource.
    #
    # @return [Types::TagResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::TagResourceOutput#status_code #status_code} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "Arn", # required
    #     tags: [ # required
    #       {
    #         key: "TagKeyString", # required
    #         value: "TagValueString",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.status_code #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes the specified tags from a resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to remove tags from.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to remove from the resource.
    #
    # @return [Types::UntagResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UntagResourceOutput#status_code #status_code} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "Arn", # required
    #     tag_keys: ["String"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status_code #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the calling settings for a linked WhatsApp business phone
    # number, such as whether calling is enabled and the hours during which
    # the business accepts calls.
    #
    # @option params [required, String] :id
    #   The unique identifier of the phone number to update. The phone number
    #   identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`.
    #
    # @option params [required, Types::WhatsAppCallSettings] :call_settings
    #   The calling settings to apply to the phone number.
    #
    # @return [Types::UpdateLinkedWhatsAppBusinessAccountPhoneNumberOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateLinkedWhatsAppBusinessAccountPhoneNumberOutput#phone_number_id #phone_number_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_linked_whats_app_business_account_phone_number({
    #     id: "WhatsAppPhoneNumberId", # required
    #     call_settings: { # required
    #       call_enabled: false, # required
    #       call_hours: {
    #         enabled: false, # required
    #         timezone: "IanaTimezone", # required
    #         weekly_operating_hours: [ # required
    #           {
    #             day_of_week: "MONDAY", # required, accepts MONDAY, TUESDAY, WEDNESDAY, THURSDAY, FRIDAY, SATURDAY, SUNDAY
    #             open_time: { # required
    #               hours: 1, # required
    #               minutes: 1, # required
    #             },
    #             close_time: { # required
    #               hours: 1, # required
    #               minutes: 1, # required
    #             },
    #           },
    #         ],
    #         holiday_schedule: [
    #           {
    #             date: "WhatsAppDate", # required
    #             start_time: { # required
    #               hours: 1, # required
    #               minutes: 1, # required
    #             },
    #             end_time: { # required
    #               hours: 1, # required
    #               minutes: 1, # required
    #             },
    #           },
    #         ],
    #       },
    #       call_icon_visibility: "WhatsAppCallIconVisibility",
    #       callback_permission_status: "WhatsAppCallbackPermissionStatus",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.phone_number_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/UpdateLinkedWhatsAppBusinessAccountPhoneNumber AWS API Documentation
    #
    # @overload update_linked_whats_app_business_account_phone_number(params = {})
    # @param [Hash] params ({})
    def update_linked_whats_app_business_account_phone_number(params = {}, options = {})
      req = build_request(:update_linked_whats_app_business_account_phone_number, params)
      req.send_request(options)
    end

    # Updates the metadata of a WhatsApp Flow, such as its name or
    # categories. This does not update the Flow JSON definition. Use
    # [UpdateWhatsAppFlowAssets][1] to update the Flow JSON.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_UpdateWhatsAppFlowAssets.html
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow to update.
    #
    # @option params [String] :flow_name
    #   The updated name for the Flow.
    #
    # @option params [Array<String>] :categories
    #   The updated categories for the Flow.
    #
    # @option params [String] :endpoint_uri
    #   The updated HTTPS endpoint for a data exchange Flow.
    #
    # @option params [String] :meta_app_id
    #   The ID of the Meta application to attach to the Flow.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_whats_app_flow({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #     flow_name: "MetaFlowName",
    #     categories: ["SIGN_UP"], # accepts SIGN_UP, SIGN_IN, APPOINTMENT_BOOKING, LEAD_GENERATION, SHOPPING, CONTACT_US, CUSTOMER_SUPPORT, SURVEY, OTHER
    #     endpoint_uri: "MetaFlowEndpointUri",
    #     meta_app_id: "MetaFlowApplicationId",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/UpdateWhatsAppFlow AWS API Documentation
    #
    # @overload update_whats_app_flow(params = {})
    # @param [Hash] params ({})
    def update_whats_app_flow(params = {}, options = {})
      req = build_request(:update_whats_app_flow, params)
      req.send_request(options)
    end

    # Updates the Flow JSON definition (assets) of a WhatsApp Flow. Updating
    # a published Flow's assets reverts it to DRAFT status, requiring
    # re-publishing.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this Flow.
    #
    # @option params [required, String] :flow_id
    #   The unique identifier of the Flow whose assets to update.
    #
    # @option params [required, String, StringIO, File] :flow_json
    #   The updated Flow JSON definition. Maximum size is 10 MB.
    #
    # @return [Types::UpdateWhatsAppFlowAssetsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateWhatsAppFlowAssetsOutput#validation_errors #validation_errors} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_whats_app_flow_assets({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     flow_id: "MetaFlowId", # required
    #     flow_json: "data", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.validation_errors #=> Array
    #   resp.validation_errors[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/UpdateWhatsAppFlowAssets AWS API Documentation
    #
    # @overload update_whats_app_flow_assets(params = {})
    # @param [Hash] params ({})
    def update_whats_app_flow_assets(params = {}, options = {})
      req = build_request(:update_whats_app_flow_assets, params)
      req.send_request(options)
    end

    # Updates an existing WhatsApp message template.
    #
    # @option params [required, String] :id
    #   The ID of the WhatsApp Business Account associated with this template.
    #
    # @option params [String] :meta_template_id
    #   The numeric ID of the template assigned by Meta.
    #
    # @option params [String] :template_name
    #   The name of the message template. Use together with
    #   `templateLanguageCode` as an alternative to `metaTemplateId` to
    #   identify a template.
    #
    # @option params [String] :template_language_code
    #   The language code of the message template (for example, `en` or
    #   `en_US`). Use together with `templateName` as an alternative to
    #   `metaTemplateId` to identify a template.
    #
    # @option params [String] :parameter_format
    #   The format specification for parameters in the template, this can be
    #   either 'named' or 'positional'.
    #
    # @option params [String] :template_category
    #   The new category for the template (for example, UTILITY or MARKETING).
    #
    # @option params [String, StringIO, File] :template_components
    #   The updated components of the template as a JSON blob (maximum 3000
    #   characters).
    #
    # @option params [Boolean] :cta_url_link_tracking_opted_out
    #   When true, disables click tracking for call-to-action URL buttons in
    #   the template.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_whats_app_message_template({
    #     id: "LinkedWhatsAppBusinessAccountId", # required
    #     meta_template_id: "MetaTemplateId",
    #     template_name: "MetaTemplateName",
    #     template_language_code: "MetaTemplateLanguage",
    #     parameter_format: "MetaParameterFormat",
    #     template_category: "MetaTemplateCategory",
    #     template_components: "data",
    #     cta_url_link_tracking_opted_out: false,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/UpdateWhatsAppMessageTemplate AWS API Documentation
    #
    # @overload update_whats_app_message_template(params = {})
    # @param [Hash] params ({})
    def update_whats_app_message_template(params = {}, options = {})
      req = build_request(:update_whats_app_message_template, params)
      req.send_request(options)
    end

    # Adopts or changes the business username of a WhatsApp business phone
    # number. A phone number can have only one username, and usernames are
    # unique across WhatsApp.
    #
    # If your Amazon Web Services account hasn't accepted the WhatsApp
    # username agreement, this operation returns `AccessDeniedException`.
    # Accept the agreement, and then retry the request.
    #
    # @option params [required, String] :origination_phone_number_id
    #   The unique identifier of the phone number to set the username for. The
    #   phone number identifiers are formatted as
    #   `phone-number-id-01234567890123456789012345678901`. Use
    #   `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    #
    # @option params [required, String] :username
    #   The username to adopt. A username is 3 to 35 characters long and can
    #   contain only lowercase letters (a-z), digits (0-9), periods (.), and
    #   underscores (\_). It must contain at least one letter, can't start or
    #   end with a period or contain two consecutive periods, can't start
    #   with `www`, and can't end with a domain suffix such as `.com`.
    #
    #   Usernames are compared without regard to case. Meta can reject a
    #   username that meets these rules. If a Facebook Page or Instagram
    #   account already uses the username, you must link your phone number to
    #   that account first.
    #
    # @option params [String] :transfer_action
    #   What to do when another phone number in the same business portfolio
    #   already uses the username. Valid values are `none` and
    #   `force_transfer`. With `none`, the default, the request fails. With
    #   `force_transfer`, the username moves from the other phone number to
    #   this one.
    #
    # @return [Types::UpdateWhatsAppUsernameOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateWhatsAppUsernameOutput#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_whats_app_username({
    #     origination_phone_number_id: "WhatsAppPhoneNumberId", # required
    #     username: "MetaWhatsAppUsername", # required
    #     transfer_action: "MetaWhatsAppUsernameTransferAction",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/socialmessaging-2024-01-01/UpdateWhatsAppUsername AWS API Documentation
    #
    # @overload update_whats_app_username(params = {})
    # @param [Hash] params ({})
    def update_whats_app_username(params = {}, options = {})
      req = build_request(:update_whats_app_username, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::SocialMessaging')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-socialmessaging'
      context[:gem_version] = '1.47.0'
      Seahorse::Client::Request.new(handlers, context)
    end

    # @api private
    # @deprecated
    def waiter_names
      []
    end

    class << self

      # @api private
      attr_reader :identifier

      # @api private
      def errors_module
        Errors
      end

    end
  end
end
