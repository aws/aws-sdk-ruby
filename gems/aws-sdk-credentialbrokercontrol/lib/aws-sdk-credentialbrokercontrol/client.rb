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

module Aws::CredentialBrokerControl
  # An API client for CredentialBrokerControl.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::CredentialBrokerControl::Client.new(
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

    @identifier = :credentialbrokercontrol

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
    add_plugin(Aws::CredentialBrokerControl::Plugins::Endpoints)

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
    #   @option options [Aws::CredentialBrokerControl::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::CredentialBrokerControl::EndpointParameters`.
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

    # Creates a CredentialProvider under a parent CredentialProviderPool.
    # The provider type is determined by which member of
    # `providerConfigurationInput` you set: `oauthConfiguration` creates an
    # `OAUTH` provider, `apiKeyConfiguration` an `API_KEY` provider. Set
    # exactly one. The operation always returns 202 Accepted.
    #
    # Creation is asynchronous. The provider is returned with a transitional
    # `status` and reaches `READY` or `FAILED` on its own; poll
    # `GetCredentialProvider` to observe the transition.
    #
    # Credentials this provider caches are encrypted under the parent
    # pool's encryption configuration unless the provider overrides it.
    # Within `oauthConfiguration`, set `providerEncryptionConfiguration` to
    # a customer managed key to use that key in place of the pool's, or to
    # `inheritFromPool` to follow the pool. A provider cannot select
    # service-managed encryption on its own, the only way to use the
    # service-owned key is to inherit it from a pool configured that way. An
    # OAuth provider's response reports which applies in
    # `encryptionSource`, as `INHERITED` or `PROVIDER_OVERRIDE`, alongside
    # the resolved `encryptionConfiguration`.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs these actions on your behalf, each
    # only when the request calls for it: `secretsmanager:GetSecretValue`
    # and `secretsmanager:DescribeSecret` when the provider references a
    # secret you own; `secretsmanager:CreateSecret` when you supply the
    # credential value instead, so that the service stores it in a secret it
    # creates; and `kms:CreateGrant`, `kms:DescribeKey`,
    # `kms:GenerateDataKeyWithoutPlaintext`, `kms:ReEncryptFrom`,
    # `kms:ReEncryptTo`, `kms:Encrypt`, and `kms:Decrypt` when a customer
    # managed KMS key is in use.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's ARN
    #   or its service-generated ID; both refer to the same pool.
    #
    # @option params [required, String] :name
    #   The name for the credential provider. Must be unique among the
    #   providers that currently exist in the same pool. You can change it
    #   later with UpdateCredentialProvider.
    #
    # @option params [String] :client_token
    #   SDK-populated idempotency token for safe retries.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Types::CredentialProviderConfigurationInput] :provider_configuration_input
    #   Type-specific input configuration. Exactly one member must be set.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #
    # @return [Types::CreateCredentialProviderResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCredentialProviderResponse#credential_provider_arn #credential_provider_arn} => String
    #   * {Types::CreateCredentialProviderResponse#credential_provider_id #credential_provider_id} => String
    #   * {Types::CreateCredentialProviderResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::CreateCredentialProviderResponse#name #name} => String
    #   * {Types::CreateCredentialProviderResponse#provider_type #provider_type} => String
    #   * {Types::CreateCredentialProviderResponse#status #status} => String
    #   * {Types::CreateCredentialProviderResponse#provider_configuration #provider_configuration} => Types::CredentialProviderConfigurationOutput
    #   * {Types::CreateCredentialProviderResponse#status_reason #status_reason} => String
    #   * {Types::CreateCredentialProviderResponse#created_at #created_at} => Time
    #   * {Types::CreateCredentialProviderResponse#updated_at #updated_at} => Time
    #   * {Types::CreateCredentialProviderResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_credential_provider({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #     name: "ProviderName", # required
    #     client_token: "ClientToken",
    #     provider_configuration_input: { # required
    #       oauth_configuration: {
    #         allowed_grant_types: ["CLIENT_CREDENTIALS"], # accepts CLIENT_CREDENTIALS, TOKEN_EXCHANGE, JWT_AUTHORIZATION_GRANT, AUTHORIZATION_CODE
    #         vendor_configuration_input: {
    #           github_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           google_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           cognito_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             user_pool_id: "UserPoolId", # required
    #             cognito_region: "CognitoRegion",
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           microsoft_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             tenant_id: "TenantId",
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           atlassian_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           okta_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             okta_domain: "OktaDomain", # required
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           slack_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           salesforce_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             instance_url: "InstanceUrl", # required
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           linkedin_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           custom_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             oauth_discovery: { # required
    #               discovery_url: "DiscoveryUrl",
    #               authorization_server_metadata: {
    #                 issuer: "AuthorizationServerUrl", # required
    #                 token_endpoint: "AuthorizationServerUrl", # required
    #                 authorization_endpoint: "AuthorizationServerUrl",
    #               },
    #             },
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #         },
    #         allowed_session_binding_urls: ["SessionBindingUrl"],
    #         provider_encryption_configuration: {
    #           customer_managed: {
    #             kms_key_identifier: "KmsKeyIdentifier", # required
    #           },
    #           inherit_from_pool: {
    #           },
    #         },
    #       },
    #       api_key_configuration: {
    #         api_key_secret_input: {
    #           api_key: "ApiKey",
    #           api_key_secret_reference: {
    #             secret_id: "SecretId", # required
    #             json_key: "SecretJsonKey", # required
    #           },
    #         },
    #       },
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_arn #=> String
    #   resp.credential_provider_id #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.name #=> String
    #   resp.provider_type #=> String, one of "OAUTH", "API_KEY"
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.provider_configuration.oauth_configuration.allowed_grant_types #=> Array
    #   resp.provider_configuration.oauth_configuration.allowed_grant_types[0] #=> String, one of "CLIENT_CREDENTIALS", "TOKEN_EXCHANGE", "JWT_AUTHORIZATION_GRANT", "AUTHORIZATION_CODE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.encryption_configuration.customer_managed.kms_key_identifier #=> String
    #   resp.provider_configuration.oauth_configuration.encryption_source #=> String, one of "INHERITED", "PROVIDER_OVERRIDE"
    #   resp.provider_configuration.oauth_configuration.identity_center_application_arn #=> String
    #   resp.provider_configuration.oauth_configuration.idc_instance_arn #=> String
    #   resp.provider_configuration.oauth_configuration.allowed_session_binding_urls #=> Array
    #   resp.provider_configuration.oauth_configuration.allowed_session_binding_urls[0] #=> String
    #   resp.provider_configuration.oauth_configuration.callback_urls #=> Array
    #   resp.provider_configuration.oauth_configuration.callback_urls[0] #=> String
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_arn #=> String
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_json_key #=> String
    #   resp.status_reason #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CreateCredentialProvider AWS API Documentation
    #
    # @overload create_credential_provider(params = {})
    # @param [Hash] params ({})
    def create_credential_provider(params = {}, options = {})
      req = build_request(:create_credential_provider, params)
      req.send_request(options)
    end

    # Creates a CredentialProviderPool. The customer provides the pool name;
    # the service generates the pool id and ARN.
    #
    # Creation is asynchronous. The operation returns the pool with a
    # transitional `status`, and the pool reaches `READY` or `FAILED` on its
    # own; poll `GetCredentialProviderPool` to observe the transition.
    #
    # The encryption configuration you set here governs every credential
    # provider in the pool: a provider encrypts the credentials it caches
    # under the pool's configuration unless it overrides that with a
    # customer managed key of its own. A provider that inherits follows the
    # pool, so setting or changing the pool's key later moves those
    # providers onto the new key, while a provider that set its own key is
    # unaffected.
    #
    # **Required permissions:** this operation needs additional permissions
    # depending on how you configure the pool. If you associate an IAM
    # Identity Center instance, you also need `sso:CreateApplication`,
    # `sso:PutApplicationAuthenticationMethod`, `sso:PutApplicationGrant`,
    # and `sso:PutApplicationAssignmentConfiguration`. If you encrypt with a
    # customer managed KMS key, you also need `kms:CreateGrant` and
    # `kms:DescribeKey` on that key.
    #
    # @option params [required, String] :name
    #   The name for the credential provider pool. Must be unique among the
    #   pools that currently exist in your account. You can change it later
    #   with UpdateCredentialProviderPool.
    #
    # @option params [String] :client_token
    #   SDK auto-populates; enables safe retries.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Types::EncryptionConfiguration] :encryption_configuration
    #   How cached tokens are encrypted at rest for the providers in this
    #   pool. Omit to encrypt with a service-owned key. Each provider in the
    #   pool uses this configuration unless it overrides it with a customer
    #   managed key of its own.
    #
    # @option params [Types::IdentityCenterConfiguration] :identity_center_configuration
    #   Links a credential provider pool to an IAM Identity Center instance,
    #   so that providers in the pool can issue credentials for the identity
    #   in the caller's Identity Center session. A pool can be associated
    #   with at most one instance. Associating an instance creates an Identity
    #   Center application that the pool owns; every provider in the pool
    #   reports that same application.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #
    # @return [Types::CreateCredentialProviderPoolResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCredentialProviderPoolResponse#credential_provider_pool_arn #credential_provider_pool_arn} => String
    #   * {Types::CreateCredentialProviderPoolResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::CreateCredentialProviderPoolResponse#name #name} => String
    #   * {Types::CreateCredentialProviderPoolResponse#status #status} => String
    #   * {Types::CreateCredentialProviderPoolResponse#encryption_configuration #encryption_configuration} => Types::EncryptionConfiguration
    #   * {Types::CreateCredentialProviderPoolResponse#identity_center_configuration #identity_center_configuration} => Types::IdentityCenterConfiguration
    #   * {Types::CreateCredentialProviderPoolResponse#identity_center_application_arn #identity_center_application_arn} => String
    #   * {Types::CreateCredentialProviderPoolResponse#created_at #created_at} => Time
    #   * {Types::CreateCredentialProviderPoolResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_credential_provider_pool({
    #     name: "PoolName", # required
    #     client_token: "ClientToken",
    #     encryption_configuration: {
    #       customer_managed: {
    #         kms_key_identifier: "KmsKeyIdentifier", # required
    #       },
    #       service_managed: {
    #       },
    #     },
    #     identity_center_configuration: {
    #       idc_instance_arn: "IdcInstanceArn", # required
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_pool_arn #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.name #=> String
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.encryption_configuration.customer_managed.kms_key_identifier #=> String
    #   resp.identity_center_configuration.idc_instance_arn #=> String
    #   resp.identity_center_application_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CreateCredentialProviderPool AWS API Documentation
    #
    # @overload create_credential_provider_pool(params = {})
    # @param [Hash] params ({})
    def create_credential_provider_pool(params = {}, options = {})
      req = build_request(:create_credential_provider_pool, params)
      req.send_request(options)
    end

    # Accepts an asynchronous request to delete a CredentialProvider of any
    # provider type.
    #
    # The operation is idempotent. Poll `GetCredentialProvider` until it
    # returns a resource-not-found error to observe that deletion has
    # finished.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs `secretsmanager:DeleteSecret` on your
    # behalf, but only when the provider's credential is held in a secret
    # the service created. A provider that references a secret you own
    # leaves that secret untouched.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's ARN
    #   or its service-generated ID; both refer to the same pool.
    #
    # @option params [required, String] :credential_provider_identifier
    #   Identifies a credential provider. Accepts either the provider's ARN
    #   or its service-generated ID; both refer to the same provider.
    #
    # @return [Types::DeleteCredentialProviderResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteCredentialProviderResponse#credential_provider_arn #credential_provider_arn} => String
    #   * {Types::DeleteCredentialProviderResponse#credential_provider_id #credential_provider_id} => String
    #   * {Types::DeleteCredentialProviderResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::DeleteCredentialProviderResponse#provider_type #provider_type} => String
    #   * {Types::DeleteCredentialProviderResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_credential_provider({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #     credential_provider_identifier: "CredentialProviderIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_arn #=> String
    #   resp.credential_provider_id #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.provider_type #=> String, one of "OAUTH", "API_KEY"
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/DeleteCredentialProvider AWS API Documentation
    #
    # @overload delete_credential_provider(params = {})
    # @param [Hash] params ({})
    def delete_credential_provider(params = {}, options = {})
      req = build_request(:delete_credential_provider, params)
      req.send_request(options)
    end

    # Deletes a CredentialProviderPool. Deletion is asynchronous; the pool
    # transitions to DELETING.
    #
    # The operation is idempotent. Poll `GetCredentialProviderPool` until it
    # returns a resource-not-found error to observe that deletion has
    # finished.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs `sso:DeleteApplication` on your
    # behalf, but only when the pool is associated with an IAM Identity
    # Center instance.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's ARN
    #   or its service-generated ID; both refer to the same pool.
    #
    # @return [Types::DeleteCredentialProviderPoolResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteCredentialProviderPoolResponse#credential_provider_pool_arn #credential_provider_pool_arn} => String
    #   * {Types::DeleteCredentialProviderPoolResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::DeleteCredentialProviderPoolResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_credential_provider_pool({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_pool_arn #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/DeleteCredentialProviderPool AWS API Documentation
    #
    # @overload delete_credential_provider_pool(params = {})
    # @param [Hash] params ({})
    def delete_credential_provider_pool(params = {}, options = {})
      req = build_request(:delete_credential_provider_pool, params)
      req.send_request(options)
    end

    # Retrieves a CredentialProvider of any provider type. Credential
    # material is never returned: the response reports the Amazon Resource
    # Name of the secret holding each credential, not its value. Nor does
    # the response include the provider's tags; call `ListTagsForResource`
    # for those.
    #
    # This is also the operation to poll while an asynchronous create,
    # update, or delete settles: `status` reports the transition. Once a
    # delete finishes the provider no longer exists, so this operation
    # returns `ResourceNotFoundException` rather than a deleted status.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's ARN
    #   or its service-generated ID; both refer to the same pool.
    #
    # @option params [required, String] :credential_provider_identifier
    #   Identifies a credential provider. Accepts either the provider's ARN
    #   or its service-generated ID; both refer to the same provider.
    #
    # @return [Types::GetCredentialProviderResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCredentialProviderResponse#credential_provider_arn #credential_provider_arn} => String
    #   * {Types::GetCredentialProviderResponse#credential_provider_id #credential_provider_id} => String
    #   * {Types::GetCredentialProviderResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::GetCredentialProviderResponse#name #name} => String
    #   * {Types::GetCredentialProviderResponse#provider_type #provider_type} => String
    #   * {Types::GetCredentialProviderResponse#status #status} => String
    #   * {Types::GetCredentialProviderResponse#provider_configuration #provider_configuration} => Types::CredentialProviderConfigurationOutput
    #   * {Types::GetCredentialProviderResponse#status_reason #status_reason} => String
    #   * {Types::GetCredentialProviderResponse#created_at #created_at} => Time
    #   * {Types::GetCredentialProviderResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_credential_provider({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #     credential_provider_identifier: "CredentialProviderIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_arn #=> String
    #   resp.credential_provider_id #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.name #=> String
    #   resp.provider_type #=> String, one of "OAUTH", "API_KEY"
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.provider_configuration.oauth_configuration.allowed_grant_types #=> Array
    #   resp.provider_configuration.oauth_configuration.allowed_grant_types[0] #=> String, one of "CLIENT_CREDENTIALS", "TOKEN_EXCHANGE", "JWT_AUTHORIZATION_GRANT", "AUTHORIZATION_CODE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.encryption_configuration.customer_managed.kms_key_identifier #=> String
    #   resp.provider_configuration.oauth_configuration.encryption_source #=> String, one of "INHERITED", "PROVIDER_OVERRIDE"
    #   resp.provider_configuration.oauth_configuration.identity_center_application_arn #=> String
    #   resp.provider_configuration.oauth_configuration.idc_instance_arn #=> String
    #   resp.provider_configuration.oauth_configuration.allowed_session_binding_urls #=> Array
    #   resp.provider_configuration.oauth_configuration.allowed_session_binding_urls[0] #=> String
    #   resp.provider_configuration.oauth_configuration.callback_urls #=> Array
    #   resp.provider_configuration.oauth_configuration.callback_urls[0] #=> String
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_arn #=> String
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_json_key #=> String
    #   resp.status_reason #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    #
    # The following waiters are defined for this operation (see {Client#wait_until} for detailed usage):
    #
    #   * credential_provider_deleted
    #   * credential_provider_ready
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GetCredentialProvider AWS API Documentation
    #
    # @overload get_credential_provider(params = {})
    # @param [Hash] params ({})
    def get_credential_provider(params = {}, options = {})
      req = build_request(:get_credential_provider, params)
      req.send_request(options)
    end

    # Retrieves a CredentialProviderPool by identifier. The response does
    # not include the pool's tags; call `ListTagsForResource` for those.
    #
    # This is also the operation to poll while an asynchronous create,
    # update, or delete settles: `status` reports the transition. Once a
    # delete finishes the pool no longer exists, so this operation returns
    # `ResourceNotFoundException` rather than a deleted status.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's ARN
    #   or its service-generated ID; both refer to the same pool.
    #
    # @return [Types::GetCredentialProviderPoolResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCredentialProviderPoolResponse#credential_provider_pool_arn #credential_provider_pool_arn} => String
    #   * {Types::GetCredentialProviderPoolResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::GetCredentialProviderPoolResponse#name #name} => String
    #   * {Types::GetCredentialProviderPoolResponse#status #status} => String
    #   * {Types::GetCredentialProviderPoolResponse#encryption_configuration #encryption_configuration} => Types::EncryptionConfiguration
    #   * {Types::GetCredentialProviderPoolResponse#identity_center_configuration #identity_center_configuration} => Types::IdentityCenterConfiguration
    #   * {Types::GetCredentialProviderPoolResponse#identity_center_application_arn #identity_center_application_arn} => String
    #   * {Types::GetCredentialProviderPoolResponse#status_reason #status_reason} => String
    #   * {Types::GetCredentialProviderPoolResponse#created_at #created_at} => Time
    #   * {Types::GetCredentialProviderPoolResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_credential_provider_pool({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_pool_arn #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.name #=> String
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.encryption_configuration.customer_managed.kms_key_identifier #=> String
    #   resp.identity_center_configuration.idc_instance_arn #=> String
    #   resp.identity_center_application_arn #=> String
    #   resp.status_reason #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    #
    # The following waiters are defined for this operation (see {Client#wait_until} for detailed usage):
    #
    #   * credential_provider_pool_deleted
    #   * credential_provider_pool_ready
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GetCredentialProviderPool AWS API Documentation
    #
    # @overload get_credential_provider_pool(params = {})
    # @param [Hash] params ({})
    def get_credential_provider_pool(params = {}, options = {})
      req = build_request(:get_credential_provider_pool, params)
      req.send_request(options)
    end

    # Lists the CredentialProviderPools in your account, optionally filtered
    # by name substring. Each entry is a summary that omits the pool's
    # encryption and IAM Identity Center configuration; call
    # `GetCredentialProviderPool` for a single pool's full detail.
    #
    # @option params [String] :name_contains
    #   Return only pools whose name contains this substring. Matching is
    #   case-sensitive. Omit to return pools of any name.
    #
    # @option params [String] :next_token
    #   Continues a previous `ListCredentialProviderPools` call. Set it to the
    #   `nextToken` the previous response returned, passed back unchanged.
    #   Valid only when you received a `nextToken`; there is no dedicated
    #   error for a token that is invalid or no longer current, so one is
    #   rejected as `ValidationException`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of pools to return in one page. The service might
    #   return fewer than the number you request even when more results are
    #   available, so check `nextToken` on every response rather than
    #   inferring from the number of items returned.
    #
    # @return [Types::ListCredentialProviderPoolsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCredentialProviderPoolsResponse#items #items} => Array&lt;Types::CredentialProviderPoolSummary&gt;
    #   * {Types::ListCredentialProviderPoolsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_credential_provider_pools({
    #     name_contains: "NameFilter",
    #     next_token: "PaginationToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].credential_provider_pool_arn #=> String
    #   resp.items[0].credential_provider_pool_id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListCredentialProviderPools AWS API Documentation
    #
    # @overload list_credential_provider_pools(params = {})
    # @param [Hash] params ({})
    def list_credential_provider_pools(params = {}, options = {})
      req = build_request(:list_credential_provider_pools, params)
      req.send_request(options)
    end

    # Lists the CredentialProviders in a pool, optionally filtered by name
    # substring and provider type. Each entry is a summary that omits the
    # provider's type-specific configuration; call `GetCredentialProvider`
    # for a single provider's full detail.
    #
    # Results are returned in no particular order, and the order may change
    # between calls. Do not rely on it.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Parent pool identifier. Accepts an ARN or service-generated ID.
    #
    # @option params [String] :name_contains
    #   Return only providers whose name contains this substring. Matching is
    #   case-sensitive. Omit to return providers of any name.
    #
    # @option params [Array<String>] :provider_types
    #   Provider types to include. When omitted, all provider types are
    #   returned.
    #
    # @option params [Integer] :max_results
    #   The maximum number of providers to return in one page. The service
    #   might return fewer than the number you request even when more results
    #   are available, so check `nextToken` on every response rather than
    #   inferring from the number of items returned.
    #
    # @option params [String] :next_token
    #   Continues a previous `ListCredentialProviders` call. Set it to the
    #   `nextToken` the previous response returned, passed back unchanged.
    #   Valid only when you received a `nextToken`; there is no dedicated
    #   error for a token that is invalid or no longer current, so one is
    #   rejected as `ValidationException`.
    #
    # @return [Types::ListCredentialProvidersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCredentialProvidersResponse#items #items} => Array&lt;Types::CredentialProviderSummary&gt;
    #   * {Types::ListCredentialProvidersResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_credential_providers({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #     name_contains: "NameFilter",
    #     provider_types: ["OAUTH"], # accepts OAUTH, API_KEY
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].credential_provider_arn #=> String
    #   resp.items[0].credential_provider_id #=> String
    #   resp.items[0].credential_provider_pool_id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].provider_type #=> String, one of "OAUTH", "API_KEY"
    #   resp.items[0].status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.items[0].status_reason #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListCredentialProviders AWS API Documentation
    #
    # @overload list_credential_providers(params = {})
    # @param [Hash] params ({})
    def list_credential_providers(params = {}, options = {})
      req = build_request(:list_credential_providers, params)
      req.send_request(options)
    end

    # Lists the tags attached to a credential provider pool or a credential
    # provider. Returns an empty map when the resource has no tags.
    #
    # @option params [required, String] :resource_arn
    #   Amazon Resource Name of a taggable resource, either a credential
    #   provider pool or a credential provider within a pool.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Adds or replaces tags on a credential provider pool or a credential
    # provider. A key that is already present on the resource has its value
    # overwritten; keys that are not named are left alone. Takes effect
    # immediately.
    #
    # The operation is idempotent.
    #
    # @option params [required, String] :resource_arn
    #   Amazon Resource Name of a taggable resource, either a credential
    #   provider pool or a credential provider within a pool.
    #
    # @option params [required, Hash<String,String>] :tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "ResourceArn", # required
    #     tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes tags from a credential provider pool or a credential provider.
    # Keys that are not present on the resource are ignored, so removing the
    # same keys twice succeeds. Takes effect immediately.
    #
    # The operation is idempotent.
    #
    # @option params [required, String] :resource_arn
    #   Amazon Resource Name of a taggable resource, either a credential
    #   provider pool or a credential provider within a pool.
    #
    # @option params [required, Array<String>] :tag_keys
    #   A list of tag keys. Keys that are not present on the resource are
    #   ignored.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "ResourceArn", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates a CredentialProvider asynchronously. Supply only the fields to
    # change; omitted fields are left unchanged (partial update). The
    # configuration member you set must match the provider's existing type
    # — an update cannot change the provider type.
    #
    # The operation is idempotent. It returns the provider with a
    # transitional `status`; poll `GetCredentialProvider` to observe the
    # transition.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs these actions on your behalf, each
    # only when the request calls for it: `secretsmanager:GetSecretValue`
    # and `secretsmanager:DescribeSecret` when the provider references a
    # secret you own; `secretsmanager:CreateSecret` and
    # `secretsmanager:PutSecretValue` when you supply the credential value
    # instead, so that the service stores it in a secret it creates or
    # updates; `secretsmanager:DeleteSecret` when an update leaves a
    # service-created secret no longer needed; and `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:GenerateDataKeyWithoutPlaintext`,
    # `kms:ReEncryptFrom`, `kms:ReEncryptTo`, `kms:Encrypt`, and
    # `kms:Decrypt` when a customer managed KMS key is in use.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's ARN
    #   or its service-generated ID; both refer to the same pool.
    #
    # @option params [required, String] :credential_provider_identifier
    #   Identifies a credential provider. Accepts either the provider's ARN
    #   or its service-generated ID; both refer to the same provider.
    #
    # @option params [String] :name
    #   Rename the provider. If provided, MUST be unique within the pool;
    #   omitting leaves the name unchanged.
    #
    # @option params [Types::CredentialProviderConfigurationInput] :provider_configuration_input
    #   Type-specific fields to update. Omit to change only the name; within
    #   that member, omit any field to leave it unchanged. The member must
    #   match the provider's existing type.
    #
    # @return [Types::UpdateCredentialProviderResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateCredentialProviderResponse#credential_provider_arn #credential_provider_arn} => String
    #   * {Types::UpdateCredentialProviderResponse#credential_provider_id #credential_provider_id} => String
    #   * {Types::UpdateCredentialProviderResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::UpdateCredentialProviderResponse#name #name} => String
    #   * {Types::UpdateCredentialProviderResponse#provider_type #provider_type} => String
    #   * {Types::UpdateCredentialProviderResponse#status #status} => String
    #   * {Types::UpdateCredentialProviderResponse#provider_configuration #provider_configuration} => Types::CredentialProviderConfigurationOutput
    #   * {Types::UpdateCredentialProviderResponse#status_reason #status_reason} => String
    #   * {Types::UpdateCredentialProviderResponse#created_at #created_at} => Time
    #   * {Types::UpdateCredentialProviderResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_credential_provider({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #     credential_provider_identifier: "CredentialProviderIdentifier", # required
    #     name: "ProviderName",
    #     provider_configuration_input: {
    #       oauth_configuration: {
    #         allowed_grant_types: ["CLIENT_CREDENTIALS"], # accepts CLIENT_CREDENTIALS, TOKEN_EXCHANGE, JWT_AUTHORIZATION_GRANT, AUTHORIZATION_CODE
    #         vendor_configuration_input: {
    #           github_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           google_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           cognito_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             user_pool_id: "UserPoolId", # required
    #             cognito_region: "CognitoRegion",
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           microsoft_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             tenant_id: "TenantId",
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           atlassian_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           okta_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             okta_domain: "OktaDomain", # required
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           slack_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           salesforce_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             instance_url: "InstanceUrl", # required
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #           linkedin_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #           },
    #           custom_configuration: {
    #             client_authentication_configuration: {
    #               client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #               client_id: "ClientId", # required
    #               client_secret: {
    #                 client_secret: "ClientSecret",
    #                 client_secret_reference: {
    #                   secret_id: "SecretId", # required
    #                   json_key: "SecretJsonKey", # required
    #                 },
    #               },
    #             },
    #             oauth_discovery: { # required
    #               discovery_url: "DiscoveryUrl",
    #               authorization_server_metadata: {
    #                 issuer: "AuthorizationServerUrl", # required
    #                 token_endpoint: "AuthorizationServerUrl", # required
    #                 authorization_endpoint: "AuthorizationServerUrl",
    #               },
    #             },
    #             on_behalf_of_token_exchange_configuration: {
    #               subject_token_source: { # required
    #                 iam_identity_center: {
    #                 },
    #                 credential_provider: "CredentialProviderArn",
    #                 credential_provider_self: {
    #                 },
    #               },
    #               token_exchange_actor_configuration: {
    #                 actor_token_content: "NONE", # required, accepts NONE, M2M
    #                 actor_token_scopes: ["ScopeType"],
    #               },
    #               token_exchange_requester_configuration: {
    #                 requester_client_authentication_configuration: {
    #                   client_authentication_method: "CLIENT_SECRET_BASIC", # accepts CLIENT_SECRET_BASIC, CLIENT_SECRET_POST, NONE
    #                   client_id: "ClientId", # required
    #                   client_secret: {
    #                     client_secret: "ClientSecret",
    #                     client_secret_reference: {
    #                       secret_id: "SecretId", # required
    #                       json_key: "SecretJsonKey", # required
    #                     },
    #                   },
    #                 },
    #                 no_client: {
    #                 },
    #               },
    #             },
    #           },
    #         },
    #         allowed_session_binding_urls: ["SessionBindingUrl"],
    #         provider_encryption_configuration: {
    #           customer_managed: {
    #             kms_key_identifier: "KmsKeyIdentifier", # required
    #           },
    #           inherit_from_pool: {
    #           },
    #         },
    #       },
    #       api_key_configuration: {
    #         api_key_secret_input: {
    #           api_key: "ApiKey",
    #           api_key_secret_reference: {
    #             secret_id: "SecretId", # required
    #             json_key: "SecretJsonKey", # required
    #           },
    #         },
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_arn #=> String
    #   resp.credential_provider_id #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.name #=> String
    #   resp.provider_type #=> String, one of "OAUTH", "API_KEY"
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.provider_configuration.oauth_configuration.allowed_grant_types #=> Array
    #   resp.provider_configuration.oauth_configuration.allowed_grant_types[0] #=> String, one of "CLIENT_CREDENTIALS", "TOKEN_EXCHANGE", "JWT_AUTHORIZATION_GRANT", "AUTHORIZATION_CODE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.github_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.google_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.cognito_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.microsoft_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.atlassian_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.okta_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.slack_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.salesforce_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.linkedin_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.discovery_url #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.issuer #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.token_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.oauth_discovery.authorization_server_metadata.authorization_endpoint #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.subject_token_source.credential_provider #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_content #=> String, one of "NONE", "M2M"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes #=> Array
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_actor_configuration.actor_token_scopes[0] #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_authentication_method #=> String, one of "CLIENT_SECRET_BASIC", "CLIENT_SECRET_POST", "NONE"
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_id #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_arn #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_json_key #=> String
    #   resp.provider_configuration.oauth_configuration.vendor_configuration_output.custom_configuration.on_behalf_of_token_exchange_configuration.token_exchange_requester_configuration.requester_client_authentication_configuration.client_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.oauth_configuration.encryption_configuration.customer_managed.kms_key_identifier #=> String
    #   resp.provider_configuration.oauth_configuration.encryption_source #=> String, one of "INHERITED", "PROVIDER_OVERRIDE"
    #   resp.provider_configuration.oauth_configuration.identity_center_application_arn #=> String
    #   resp.provider_configuration.oauth_configuration.idc_instance_arn #=> String
    #   resp.provider_configuration.oauth_configuration.allowed_session_binding_urls #=> Array
    #   resp.provider_configuration.oauth_configuration.allowed_session_binding_urls[0] #=> String
    #   resp.provider_configuration.oauth_configuration.callback_urls #=> Array
    #   resp.provider_configuration.oauth_configuration.callback_urls[0] #=> String
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_arn #=> String
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_source #=> String, one of "MANAGED", "EXTERNAL"
    #   resp.provider_configuration.api_key_configuration.api_key_secret_output.api_key_secret_json_key #=> String
    #   resp.status_reason #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UpdateCredentialProvider AWS API Documentation
    #
    # @overload update_credential_provider(params = {})
    # @param [Hash] params ({})
    def update_credential_provider(params = {}, options = {})
      req = build_request(:update_credential_provider, params)
      req.send_request(options)
    end

    # Updates a CredentialProviderPool. Partial update, only provided fields
    # are modified; omitted fields are left unchanged.
    #
    # The update is applied asynchronously and the operation is idempotent.
    # The operation returns the pool with a transitional `status`; poll
    # `GetCredentialProviderPool` to observe the transition.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs these actions on your behalf, each
    # only when the request calls for it: `sso:CreateApplication`,
    # `sso:PutApplicationAuthenticationMethod`, `sso:PutApplicationGrant`,
    # and `sso:PutApplicationAssignmentConfiguration` when the request
    # associates an IAM Identity Center instance; `sso:DeleteApplication`
    # when it disassociates one; and `kms:CreateGrant`, `kms:DescribeKey`,
    # `kms:GenerateDataKeyWithoutPlaintext`, `kms:ReEncryptFrom`,
    # `kms:ReEncryptTo`, `kms:Encrypt`, and `kms:Decrypt` when it sets or
    # changes a customer managed KMS key, which re-encrypts the pool's
    # stored credentials under that key.
    #
    # @option params [required, String] :credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's ARN
    #   or its service-generated ID; both refer to the same pool.
    #
    # @option params [String] :name
    #   Rename the pool. If provided, MUST be unique within the account;
    #   omitting leaves the name unchanged.
    #
    # @option params [Types::EncryptionConfiguration] :encryption_configuration
    #   Changes how cached tokens are encrypted at rest for the providers in
    #   this pool. Use it to move between a customer managed key and a
    #   service-owned key, or to point at a different customer managed key.
    #   Omit to leave the current configuration unchanged. Providers that
    #   override the pool with a key of their own are unaffected.
    #
    # @option params [Types::IdentityCenterUpdate] :identity_center_update
    #   Identity Center update action. Omit to preserve existing binding.
    #
    # @return [Types::UpdateCredentialProviderPoolResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateCredentialProviderPoolResponse#credential_provider_pool_arn #credential_provider_pool_arn} => String
    #   * {Types::UpdateCredentialProviderPoolResponse#credential_provider_pool_id #credential_provider_pool_id} => String
    #   * {Types::UpdateCredentialProviderPoolResponse#name #name} => String
    #   * {Types::UpdateCredentialProviderPoolResponse#status #status} => String
    #   * {Types::UpdateCredentialProviderPoolResponse#encryption_configuration #encryption_configuration} => Types::EncryptionConfiguration
    #   * {Types::UpdateCredentialProviderPoolResponse#identity_center_configuration #identity_center_configuration} => Types::IdentityCenterConfiguration
    #   * {Types::UpdateCredentialProviderPoolResponse#identity_center_application_arn #identity_center_application_arn} => String
    #   * {Types::UpdateCredentialProviderPoolResponse#created_at #created_at} => Time
    #   * {Types::UpdateCredentialProviderPoolResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_credential_provider_pool({
    #     credential_provider_pool_identifier: "CredentialProviderPoolIdentifier", # required
    #     name: "PoolName",
    #     encryption_configuration: {
    #       customer_managed: {
    #         kms_key_identifier: "KmsKeyIdentifier", # required
    #       },
    #       service_managed: {
    #       },
    #     },
    #     identity_center_update: {
    #       associate: {
    #         idc_instance_arn: "IdcInstanceArn", # required
    #       },
    #       disassociate: {
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.credential_provider_pool_arn #=> String
    #   resp.credential_provider_pool_id #=> String
    #   resp.name #=> String
    #   resp.status #=> String, one of "CREATING", "UPDATING", "DELETING", "READY", "FAILED"
    #   resp.encryption_configuration.customer_managed.kms_key_identifier #=> String
    #   resp.identity_center_configuration.idc_instance_arn #=> String
    #   resp.identity_center_application_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UpdateCredentialProviderPool AWS API Documentation
    #
    # @overload update_credential_provider_pool(params = {})
    # @param [Hash] params ({})
    def update_credential_provider_pool(params = {}, options = {})
      req = build_request(:update_credential_provider_pool, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::CredentialBrokerControl')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-credentialbrokercontrol'
      context[:gem_version] = '1.0.0'
      Seahorse::Client::Request.new(handlers, context)
    end

    # Polls an API operation until a resource enters a desired state.
    #
    # ## Basic Usage
    #
    # A waiter will call an API operation until:
    #
    # * It is successful
    # * It enters a terminal state
    # * It makes the maximum number of attempts
    #
    # In between attempts, the waiter will sleep.
    #
    #     # polls in a loop, sleeping between attempts
    #     client.wait_until(waiter_name, params)
    #
    # ## Configuration
    #
    # You can configure the maximum number of polling attempts, and the
    # delay (in seconds) between each polling attempt. You can pass
    # configuration as the final arguments hash.
    #
    #     # poll for ~25 seconds
    #     client.wait_until(waiter_name, params, {
    #       max_attempts: 5,
    #       delay: 5,
    #     })
    #
    # ## Callbacks
    #
    # You can be notified before each polling attempt and before each
    # delay. If you throw `:success` or `:failure` from these callbacks,
    # it will terminate the waiter.
    #
    #     started_at = Time.now
    #     client.wait_until(waiter_name, params, {
    #
    #       # disable max attempts
    #       max_attempts: nil,
    #
    #       # poll for 1 hour, instead of a number of attempts
    #       before_wait: -> (attempts, response) do
    #         throw :failure if Time.now - started_at > 3600
    #       end
    #     })
    #
    # ## Handling Errors
    #
    # When a waiter is unsuccessful, it will raise an error.
    # All of the failure errors extend from
    # {Aws::Waiters::Errors::WaiterFailed}.
    #
    #     begin
    #       client.wait_until(...)
    #     rescue Aws::Waiters::Errors::WaiterFailed
    #       # resource did not enter the desired state in time
    #     end
    #
    # ## Valid Waiters
    #
    # The following table lists the valid waiter names, the operations they call,
    # and the default `:delay` and `:max_attempts` values.
    #
    # | waiter_name                      | params                                | :delay   | :max_attempts |
    # | -------------------------------- | ------------------------------------- | -------- | ------------- |
    # | credential_provider_deleted      | {Client#get_credential_provider}      | 2        | 60            |
    # | credential_provider_pool_deleted | {Client#get_credential_provider_pool} | 2        | 60            |
    # | credential_provider_pool_ready   | {Client#get_credential_provider_pool} | 2        | 60            |
    # | credential_provider_ready        | {Client#get_credential_provider}      | 2        | 60            |
    #
    # @raise [Errors::FailureStateError] Raised when the waiter terminates
    #   because the waiter has entered a state that it will not transition
    #   out of, preventing success.
    #
    # @raise [Errors::TooManyAttemptsError] Raised when the configured
    #   maximum number of attempts have been made, and the waiter is not
    #   yet successful.
    #
    # @raise [Errors::UnexpectedError] Raised when an error is encounted
    #   while polling for a resource that is not expected.
    #
    # @raise [Errors::NoSuchWaiterError] Raised when you request to wait
    #   for an unknown state.
    #
    # @return [Boolean] Returns `true` if the waiter was successful.
    # @param [Symbol] waiter_name
    # @param [Hash] params ({})
    # @param [Hash] options ({})
    # @option options [Integer] :max_attempts
    # @option options [Integer] :delay
    # @option options [Proc] :before_attempt
    # @option options [Proc] :before_wait
    def wait_until(waiter_name, params = {}, options = {})
      w = waiter(waiter_name, options)
      yield(w.waiter) if block_given? # deprecated
      w.wait(params)
    end

    # @api private
    # @deprecated
    def waiter_names
      waiters.keys
    end

    private

    # @param [Symbol] waiter_name
    # @param [Hash] options ({})
    def waiter(waiter_name, options = {})
      waiter_class = waiters[waiter_name]
      if waiter_class
        waiter_class.new(options.merge(client: self))
      else
        raise Aws::Waiters::Errors::NoSuchWaiterError.new(waiter_name, waiters.keys)
      end
    end

    def waiters
      {
        credential_provider_deleted: Waiters::CredentialProviderDeleted,
        credential_provider_pool_deleted: Waiters::CredentialProviderPoolDeleted,
        credential_provider_pool_ready: Waiters::CredentialProviderPoolReady,
        credential_provider_ready: Waiters::CredentialProviderReady
      }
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
