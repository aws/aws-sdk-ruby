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
require 'aws-sdk-core/plugins/protocols/json_rpc'

module Aws::KiroAdmin
  # An API client for KiroAdmin.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::KiroAdmin::Client.new(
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

    @identifier = :kiroadmin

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
    add_plugin(Aws::Plugins::Protocols::JsonRpc)
    add_plugin(Aws::KiroAdmin::Plugins::Endpoints)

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
    #   @option options [Boolean] :simple_json (false)
    #     Disables request parameter conversion, validation, and formatting.
    #     Also disables response data type conversions. The request parameters
    #     hash must be formatted exactly as the API expects.This option is useful
    #     when you want to ensure the highest level of performance by avoiding
    #     overhead of walking request parameters and response data structures.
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
    #   @option options [Aws::KiroAdmin::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::KiroAdmin::EndpointParameters`.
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

    # Returns details for up to 50 groups in the external identity provider
    # connected to your Kiro profile.
    #
    # @option params [required, String] :profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile.
    #
    # @option params [required, Array<String>] :group_ids
    #   The IDs of the groups to describe, up to 50.
    #
    # @return [Types::BatchDescribeGroupsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchDescribeGroupsResponse#groups #groups} => Array&lt;Types::Group&gt;
    #   * {Types::BatchDescribeGroupsResponse#errors #errors} => Array&lt;Types::BatchDescribeGroupsError&gt;
    #
    #
    # @example Example: Describe groups by ID
    #
    #   # Gets the details of groups in the external identity provider.
    #
    #   resp = client.batch_describe_groups({
    #     group_ids: [
    #       "b2c3d4e5-6789-01ab-cdef-444455556666", 
    #     ], 
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     errors: [
    #     ], 
    #     groups: [
    #       {
    #         name: "Engineering", 
    #         group_id: "b2c3d4e5-6789-01ab-cdef-444455556666", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_describe_groups({
    #     profile_arn: "ProfileArn", # required
    #     group_ids: ["ExternalId"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.groups #=> Array
    #   resp.groups[0].group_id #=> String
    #   resp.groups[0].name #=> String
    #   resp.errors #=> Array
    #   resp.errors[0].group_id #=> String
    #   resp.errors[0].code #=> String, one of "NOT_FOUND", "INTERNAL_FAILURE"
    #   resp.errors[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeGroups AWS API Documentation
    #
    # @overload batch_describe_groups(params = {})
    # @param [Hash] params ({})
    def batch_describe_groups(params = {}, options = {})
      req = build_request(:batch_describe_groups, params)
      req.send_request(options)
    end

    # Returns details for up to 50 users in the external identity provider
    # connected to your Kiro profile.
    #
    # @option params [required, String] :profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile.
    #
    # @option params [required, Array<String>] :user_ids
    #   The IDs of the users to describe, up to 50.
    #
    # @return [Types::BatchDescribeUsersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchDescribeUsersResponse#users #users} => Array&lt;Types::User&gt;
    #   * {Types::BatchDescribeUsersResponse#errors #errors} => Array&lt;Types::BatchDescribeUsersError&gt;
    #
    #
    # @example Example: Describe users by ID
    #
    #   # Gets the details of users in the external identity provider.
    #
    #   resp = client.batch_describe_users({
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #     user_ids: [
    #       "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     errors: [
    #     ], 
    #     users: [
    #       {
    #         name: "mmajor", 
    #         full_name: {
    #           family_name: "Major", 
    #           given_name: "Mary", 
    #         }, 
    #         user_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_describe_users({
    #     profile_arn: "ProfileArn", # required
    #     user_ids: ["ExternalId"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.users #=> Array
    #   resp.users[0].user_id #=> String
    #   resp.users[0].name #=> String
    #   resp.users[0].full_name.family_name #=> String
    #   resp.users[0].full_name.given_name #=> String
    #   resp.errors #=> Array
    #   resp.errors[0].user_id #=> String
    #   resp.errors[0].code #=> String, one of "NOT_FOUND", "INTERNAL_FAILURE"
    #   resp.errors[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeUsers AWS API Documentation
    #
    # @overload batch_describe_users(params = {})
    # @param [Hash] params ({})
    def batch_describe_users(params = {}, options = {})
      req = build_request(:batch_describe_users, params)
      req.send_request(options)
    end

    # Subscribes a user or group to a Kiro subscription tier, or adds a user
    # or group to your account's credit pool. To subscribe a user or group,
    # set `subscriptionType` to a Kiro tier. To add a user or group to the
    # credit pool, set `subscriptionType` to `CREDIT_POOL`. To create the
    # credit pool, set `assignmentType` to `CREATE_POOL` and
    # `subscriptionType` to `CREDIT_POOL`, and omit `principalId` and
    # `principalType`.
    #
    # @option params [String] :principal_id
    #   The ID of the user or group. Required unless `assignmentType` is
    #   `CREATE_POOL`.
    #
    # @option params [String] :principal_type
    #   Whether `principalId` is a user or a group. Required unless
    #   `assignmentType` is `CREATE_POOL`.
    #
    # @option params [String] :subscription_type
    #   The Kiro subscription tier to assign, or `CREDIT_POOL` to add the user
    #   or group to the credit pool.
    #
    # @option params [String] :assignment_type
    #   The type of request. The default is `ASSIGN_PRINCIPAL`.
    #
    #   * `ASSIGN_PRINCIPAL` - Subscribes a user or group, or adds them to the
    #     credit pool.
    #   * `CREATE_POOL` - Creates the credit pool. Use with `subscriptionType`
    #     set to `CREDIT_POOL`, and don't specify a user or group.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Subscribe a user to Kiro Pro
    #
    #   # Subscribes a user to the Kiro Pro tier.
    #
    #   resp = client.create_assignment({
    #     principal_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #     principal_type: "USER", 
    #     subscription_type: "KIRO_PRO", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_assignment({
    #     principal_id: "PrincipalId",
    #     principal_type: "USER", # accepts USER, GROUP
    #     subscription_type: "CREDIT_POOL", # accepts CREDIT_POOL, KIRO_PRO, KIRO_PRO_PLUS, KIRO_POWER, KIRO_PRO_MAX
    #     assignment_type: "ASSIGN_PRINCIPAL", # accepts ASSIGN_PRINCIPAL, CREATE_POOL
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreateAssignment AWS API Documentation
    #
    # @overload create_assignment(params = {})
    # @param [Hash] params ({})
    def create_assignment(params = {}, options = {})
      req = build_request(:create_assignment, params)
      req.send_request(options)
    end

    # Creates a Kiro profile, which you can then use to give the users and
    # groups of an identity source access to Kiro. Creation is asynchronous:
    # the profile status is `CREATING` until it is `ACTIVE` or
    # `CREATE_FAILED`. An account can have one profile.
    #
    # @option params [required, Types::IdentitySource] :identity_source
    #   The identity source whose users and groups can use Kiro through this
    #   profile.
    #
    # @option params [required, String] :profile_name
    #   The name of the profile.
    #
    # @option params [String] :description
    #   A description of the profile.
    #
    # @option params [required, Types::ReferenceTrackerConfiguration] :reference_tracker_configuration
    #   The configuration for code suggestions that match publicly available
    #   code.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry a request with the same
    #   client token within 8 hours, Kiro returns the profile that the first
    #   request created. If you reuse the token with a different identity
    #   source, profile name, or reference tracker configuration, the request
    #   fails with a `ConflictException`. If you don't specify a client
    #   token, the AWS SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :kms_key_arn
    #   The Amazon Resource Name (ARN) of a customer managed AWS KMS key that
    #   Kiro uses to encrypt the profile's data. Specify a key ARN, not a key
    #   ID, alias name, or alias ARN. If you don't specify a key, Kiro uses
    #   an AWS owned key.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to attach to the profile. Each tag is a key-value pair.
    #
    # @return [Types::CreateProfileResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateProfileResponse#profile_arn #profile_arn} => String
    #
    #
    # @example Example: Create a profile that uses IAM Identity Center
    #
    #   # Creates a Kiro profile that uses an IAM Identity Center instance as its identity source.
    #
    #   resp = client.create_profile({
    #     description: "Kiro profile for the engineering organization", 
    #     identity_source: {
    #       sso_identity_source: {
    #         instance_arn: "arn:aws:sso:::instance/ssoins-1234567890abcdef", 
    #         sso_region: "us-east-1", 
    #       }, 
    #     }, 
    #     profile_name: "ExampleProfile", 
    #     reference_tracker_configuration: {
    #       recommendations_with_references: "ALLOW", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_profile({
    #     identity_source: { # required
    #       sso_identity_source: {
    #         instance_arn: "SSOInstanceArn", # required
    #         sso_region: "SSORegion",
    #       },
    #       external_identity_source: {
    #         issuer_url: "IssuerUrl", # required
    #         client_id: "ClientId", # required
    #         subscription_start_type: "ADMIN", # accepts ADMIN, JUST_IN_TIME
    #         jit_subscription_role_arn: "RoleArn",
    #         oidc_claim_keys: {
    #           token_id_claim_key: "ClaimKey", # required
    #           user_id_claim_key: "ClaimKey", # required
    #           app_claim_key: "ClaimKey", # required
    #         },
    #       },
    #     },
    #     profile_name: "ProfileName", # required
    #     description: "ProfileDescription",
    #     reference_tracker_configuration: { # required
    #       recommendations_with_references: "BLOCK", # required, accepts BLOCK, ALLOW
    #     },
    #     client_token: "IdempotencyToken",
    #     kms_key_arn: "ResourceArn",
    #     tags: [
    #       {
    #         key: "TagKey", # required
    #         value: "TagValue", # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.profile_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreateProfile AWS API Documentation
    #
    # @overload create_profile(params = {})
    # @param [Hash] params ({})
    def create_profile(params = {}, options = {})
      req = build_request(:create_profile, params)
      req.send_request(options)
    end

    # Unsubscribes a user or group from Kiro, or removes them from the
    # credit pool when `subscriptionType` is `CREDIT_POOL`. Use
    # `deletionMode` to choose whether access ends now or at the end of the
    # billing period.
    #
    # @option params [String] :principal_id
    #   The ID of the user or group. Required unless `deletionScope` is
    #   `RECONCILE_STALE`.
    #
    # @option params [String] :principal_type
    #   Whether `principalId` is a user or a group. Required unless
    #   `deletionScope` is `RECONCILE_STALE`.
    #
    # @option params [String] :deletion_mode
    #   When access ends.
    #
    #   * `IMMEDIATE` - Access ends now. Billing continues to the end of the
    #     billing period.
    #   * `END_OF_PERIOD` - Access and billing both end at the end of the
    #     billing period.
    #
    # @option params [String] :subscription_type
    #   The subscription type of the assignment to delete. Use `CREDIT_POOL`
    #   to remove the user or group from the credit pool.
    #
    # @option params [String] :deletion_scope
    #   The scope of the request. The default is `PRINCIPAL`.
    #
    #   * `PRINCIPAL` - Deletes the assignment for `principalId`.
    #   * `RECONCILE_STALE` - Removes the IAM Identity Center application
    #     assignments of users and groups in the profile that no longer have a
    #     Kiro subscription. Don't specify `principalId` or `principalType`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Unsubscribe a user
    #
    #   # Removes the subscription of a user at the end of the current billing period.
    #
    #   resp = client.delete_assignment({
    #     deletion_mode: "END_OF_PERIOD", 
    #     principal_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #     principal_type: "USER", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_assignment({
    #     principal_id: "PrincipalId",
    #     principal_type: "USER", # accepts USER, GROUP
    #     deletion_mode: "IMMEDIATE", # accepts IMMEDIATE, END_OF_PERIOD
    #     subscription_type: "CREDIT_POOL", # accepts CREDIT_POOL, KIRO_PRO, KIRO_PRO_PLUS, KIRO_POWER, KIRO_PRO_MAX
    #     deletion_scope: "PRINCIPAL", # accepts PRINCIPAL, RECONCILE_STALE
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/DeleteAssignment AWS API Documentation
    #
    # @overload delete_assignment(params = {})
    # @param [Hash] params ({})
    def delete_assignment(params = {}, options = {})
      req = build_request(:delete_assignment, params)
      req.send_request(options)
    end

    # Deletes a Kiro profile, its subscriptions and credit pool, and, for a
    # profile that uses IAM Identity Center, the application that Kiro
    # created for it. Deletion is asynchronous: the profile status is
    # `DELETING` until the profile is removed or `DELETE_FAILED`.
    #
    # @option params [required, String] :profile_arn
    #   The Amazon Resource Name (ARN) of the profile to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a profile
    #
    #   # Deletes a Kiro profile.
    #
    #   resp = client.delete_profile({
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_profile({
    #     profile_arn: "ProfileArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/DeleteProfile AWS API Documentation
    #
    # @overload delete_profile(params = {})
    # @param [Hash] params ({})
    def delete_profile(params = {}, options = {})
      req = build_request(:delete_profile, params)
      req.send_request(options)
    end

    # Returns whether your account uses, or would use, a prepaid or postpaid
    # credit pool. Also returns whether another account pays for your
    # account (for example, a member account in consolidated billing),
    # whether credit pooling is available for your account's seller of
    # record, and whether your account can add individual Kiro
    # subscriptions.
    #
    # The result always applies to the account that makes the request.
    #
    # @return [Types::GetPaymentModelEligibilityResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPaymentModelEligibilityResponse#payment_model #payment_model} => String
    #   * {Types::GetPaymentModelEligibilityResponse#is_member_account #is_member_account} => Boolean
    #   * {Types::GetPaymentModelEligibilityResponse#is_sor_supported #is_sor_supported} => Boolean
    #   * {Types::GetPaymentModelEligibilityResponse#is_individual_subscription_allowed #is_individual_subscription_allowed} => Boolean
    #
    #
    # @example Example: Check the payment model
    #
    #   # Checks which payment model your account can use for a credit pool.
    #
    #   resp = client.get_payment_model_eligibility({
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     is_individual_subscription_allowed: true, 
    #     is_member_account: false, 
    #     payment_model: "POSTPAID", 
    #   }
    #
    # @example Response structure
    #
    #   resp.payment_model #=> String, one of "POSTPAID", "PREPAID"
    #   resp.is_member_account #=> Boolean
    #   resp.is_sor_supported #=> Boolean
    #   resp.is_individual_subscription_allowed #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/GetPaymentModelEligibility AWS API Documentation
    #
    # @overload get_payment_model_eligibility(params = {})
    # @param [Hash] params ({})
    def get_payment_model_eligibility(params = {}, options = {})
      req = build_request(:get_payment_model_eligibility, params)
      req.send_request(options)
    end

    # Lists the users and groups subscribed to a Kiro tier, or the users and
    # groups in your account's credit pool.
    #
    # Set `assignmentCategory` to `SUBSCRIPTION` to list subscribed users
    # and groups across all Kiro tiers. Set it to `CREDIT_POOL` to list the
    # users and groups in the credit pool. The results are the assignments
    # you created with CreateAssignment. A group is listed once, not
    # expanded into its members.
    #
    # @option params [required, String] :assignment_category
    #   Which assignments to list: subscriptions to a Kiro tier, or credit
    #   pool assignments.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one response. The response
    #   can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response. Use the same filter values as the request that
    #   returned the token.
    #
    # @return [Types::ListAssignmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssignmentsResponse#assignments #assignments} => Array&lt;Types::AssignmentSummary&gt;
    #   * {Types::ListAssignmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List subscriptions
    #
    #   # Lists the users and groups that have a Kiro subscription.
    #
    #   resp = client.list_assignments({
    #     assignment_category: "SUBSCRIPTION", 
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assignments: [
    #       {
    #         created_at: Time.parse(1767225600), 
    #         principal_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #         principal_type: "USER", 
    #         subscription_type: "KIRO_PRO", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_assignments({
    #     assignment_category: "SUBSCRIPTION", # required, accepts SUBSCRIPTION, CREDIT_POOL
    #     max_results: 1,
    #     next_token: "Base64EncodedPaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.assignments #=> Array
    #   resp.assignments[0].principal_id #=> String
    #   resp.assignments[0].principal_type #=> String, one of "USER", "GROUP"
    #   resp.assignments[0].subscription_type #=> String, one of "CREDIT_POOL", "KIRO_PRO", "KIRO_PRO_PLUS", "KIRO_POWER", "KIRO_PRO_MAX"
    #   resp.assignments[0].created_at #=> Time
    #   resp.assignments[0].expires_at #=> Time
    #   resp.assignments[0].scheduled_subscription_type #=> String, one of "CREDIT_POOL", "KIRO_PRO", "KIRO_PRO_PLUS", "KIRO_POWER", "KIRO_PRO_MAX"
    #   resp.assignments[0].scheduled_change_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListAssignments AWS API Documentation
    #
    # @overload list_assignments(params = {})
    # @param [Hash] params ({})
    def list_assignments(params = {}, options = {})
      req = build_request(:list_assignments, params)
      req.send_request(options)
    end

    # Lists the credit purchases for the credit pool.
    #
    # @option params [String] :status
    #   Return only purchases with this status.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one response. The response
    #   can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response. Use the same filter values as the request that
    #   returned the token.
    #
    # @return [Types::ListCreditPurchasesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCreditPurchasesResponse#credit_purchases #credit_purchases} => Array&lt;Types::CreditPurchase&gt;
    #   * {Types::ListCreditPurchasesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List active credit purchases
    #
    #   # Lists the credit purchases that are still active.
    #
    #   resp = client.list_credit_purchases({
    #     max_results: 10, 
    #     status: "ACTIVE", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     credit_purchases: [
    #       {
    #         created_at: Time.parse(1767225600), 
    #         entitlement_id: "0a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d", 
    #         expires_at: Time.parse(1798761600), 
    #         quantity: 1000, 
    #         source: "MANUAL", 
    #         status: "ACTIVE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_credit_purchases({
    #     status: "ACTIVE", # accepts ACTIVE, CANCELLED
    #     max_results: 1,
    #     next_token: "Base64EncodedPaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.credit_purchases #=> Array
    #   resp.credit_purchases[0].entitlement_id #=> String
    #   resp.credit_purchases[0].quantity #=> Integer
    #   resp.credit_purchases[0].status #=> String, one of "ACTIVE", "CANCELLED"
    #   resp.credit_purchases[0].source #=> String, one of "MANUAL"
    #   resp.credit_purchases[0].created_at #=> Time
    #   resp.credit_purchases[0].expires_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListCreditPurchases AWS API Documentation
    #
    # @overload list_credit_purchases(params = {})
    # @param [Hash] params ({})
    def list_credit_purchases(params = {}, options = {})
      req = build_request(:list_credit_purchases, params)
      req.send_request(options)
    end

    # Lists the groups in the external identity provider connected to your
    # Kiro profile. Pass the ARN of your credit pool instead of the profile
    # ARN to list only the groups in the credit pool. For profiles that use
    # IAM Identity Center, use the Identity Store ListGroups operation
    # instead.
    #
    # @option params [required, String] :profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile, or of its credit
    #   pool.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one response. The response
    #   can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response.
    #
    # @return [Types::ListGroupsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListGroupsResponse#groups #groups} => Array&lt;Types::Group&gt;
    #   * {Types::ListGroupsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the groups in your identity provider
    #
    #   # Lists the groups in the external identity provider connected to a Kiro profile.
    #
    #   resp = client.list_groups({
    #     max_results: 10, 
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     groups: [
    #       {
    #         name: "Engineering", 
    #         group_id: "b2c3d4e5-6789-01ab-cdef-444455556666", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_groups({
    #     profile_arn: "ProfileOrCreditPoolArn", # required
    #     max_results: 1,
    #     next_token: "Base64EncodedPaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.groups #=> Array
    #   resp.groups[0].group_id #=> String
    #   resp.groups[0].name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListGroups AWS API Documentation
    #
    # @overload list_groups(params = {})
    # @param [Hash] params ({})
    def list_groups(params = {}, options = {})
      req = build_request(:list_groups, params)
      req.send_request(options)
    end

    # Lists one or more Kiro profiles that you have created.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one response.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from the previous response.
    #
    # @return [Types::ListProfilesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListProfilesResponse#profiles #profiles} => Array&lt;Types::Profile&gt;
    #   * {Types::ListProfilesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the profiles in your account
    #
    #   # Lists the Kiro profiles in your account.
    #
    #   resp = client.list_profiles({
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     profiles: [
    #       {
    #         arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #         credit_pools: [
    #           {
    #             arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/0a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d", 
    #           }, 
    #         ], 
    #         description: "Kiro profile for the engineering organization", 
    #         identity_details: {
    #           external_identity_details: {
    #             client_id: "example-client-id", 
    #             issuer_url: "https://idp.example.com", 
    #             scim_endpoint: "https://scim.example.com/scim/v2", 
    #             subscription_start_type: "ADMIN", 
    #           }, 
    #         }, 
    #         profile_name: "ExampleProfile", 
    #         status: "ACTIVE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_profiles({
    #     max_results: 1,
    #     next_token: "Base64EncodedPaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.profiles #=> Array
    #   resp.profiles[0].arn #=> String
    #   resp.profiles[0].identity_details.sso_identity_details.instance_arn #=> String
    #   resp.profiles[0].identity_details.sso_identity_details.sso_region #=> String
    #   resp.profiles[0].identity_details.external_identity_details.issuer_url #=> String
    #   resp.profiles[0].identity_details.external_identity_details.client_id #=> String
    #   resp.profiles[0].identity_details.external_identity_details.scim_endpoint #=> String
    #   resp.profiles[0].identity_details.external_identity_details.subscription_start_type #=> String, one of "ADMIN", "JUST_IN_TIME"
    #   resp.profiles[0].identity_details.external_identity_details.jit_subscription_role_arn #=> String
    #   resp.profiles[0].profile_name #=> String
    #   resp.profiles[0].description #=> String
    #   resp.profiles[0].status #=> String, one of "ACTIVE", "CREATING", "CREATE_FAILED", "UPDATING", "UPDATE_FAILED", "DELETING", "DELETE_FAILED"
    #   resp.profiles[0].credit_pools #=> Array
    #   resp.profiles[0].credit_pools[0].arn #=> String
    #   resp.next_token #=> String
    #
    #
    # The following waiters are defined for this operation (see {Client#wait_until} for detailed usage):
    #
    #   * profile_active
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListProfiles AWS API Documentation
    #
    # @overload list_profiles(params = {})
    # @param [Hash] params ({})
    def list_profiles(params = {}, options = {})
      req = build_request(:list_profiles, params)
      req.send_request(options)
    end

    # Lists the credit usage limits set for the credit pool, its groups, and
    # its users. Each limit is the one currently in effect for its scope.
    #
    # @option params [String] :scope
    #   Return only limits set at this scope. If you don't specify a scope,
    #   the response includes limits at every scope.
    #
    # @option params [String] :scope_id
    #   Return only the limit for this ID: your AWS account ID for `POOL`, the
    #   group ID for `GROUP`, or the user ID for `USER`. Use with `scope`.
    #
    # @option params [String] :resource_type
    #   Return only limits on this resource. If you don't specify a resource
    #   type, the response includes limits on every resource.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one response. The response
    #   can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response. Use the same filter values as the request that
    #   returned the token.
    #
    # @return [Types::ListUsageLimitsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListUsageLimitsResponse#usage_limits #usage_limits} => Array&lt;Types::UsageLimitSummary&gt;
    #   * {Types::ListUsageLimitsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the usage limits of the credit pool
    #
    #   # Lists the credit usage limits that apply to the credit pool.
    #
    #   resp = client.list_usage_limits({
    #     max_results: 10, 
    #     scope: "POOL", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     usage_limits: [
    #       {
    #         effective_from: Time.parse(1767225600), 
    #         resource_type: "CREDIT", 
    #         scope: "POOL", 
    #         scope_id: "111122223333", 
    #         usage_limit: 10000.0, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_usage_limits({
    #     scope: "POOL", # accepts POOL, GROUP, USER
    #     scope_id: "ListUsageLimitsRequestScopeIdString",
    #     resource_type: "CREDIT", # accepts CREDIT
    #     max_results: 1,
    #     next_token: "Base64EncodedPaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.usage_limits #=> Array
    #   resp.usage_limits[0].scope #=> String, one of "POOL", "GROUP", "USER"
    #   resp.usage_limits[0].scope_id #=> String
    #   resp.usage_limits[0].resource_type #=> String, one of "CREDIT"
    #   resp.usage_limits[0].usage_limit #=> Float
    #   resp.usage_limits[0].effective_from #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListUsageLimits AWS API Documentation
    #
    # @overload list_usage_limits(params = {})
    # @param [Hash] params ({})
    def list_usage_limits(params = {}, options = {})
      req = build_request(:list_usage_limits, params)
      req.send_request(options)
    end

    # Lists the users in the external identity provider connected to your
    # Kiro profile. For profiles that use IAM Identity Center, use the
    # Identity Store ListUsers operation instead.
    #
    # @option params [required, String] :profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one response. The response
    #   can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response.
    #
    # @return [Types::ListUsersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListUsersResponse#users #users} => Array&lt;Types::User&gt;
    #   * {Types::ListUsersResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the users in your identity provider
    #
    #   # Lists the users in the external identity provider connected to a Kiro profile.
    #
    #   resp = client.list_users({
    #     max_results: 10, 
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     next_token: "QUJDREVGR0g=", 
    #     users: [
    #       {
    #         name: "mmajor", 
    #         full_name: {
    #           family_name: "Major", 
    #           given_name: "Mary", 
    #         }, 
    #         user_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_users({
    #     profile_arn: "ProfileArn", # required
    #     max_results: 1,
    #     next_token: "Base64EncodedPaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.users #=> Array
    #   resp.users[0].user_id #=> String
    #   resp.users[0].name #=> String
    #   resp.users[0].full_name.family_name #=> String
    #   resp.users[0].full_name.given_name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListUsers AWS API Documentation
    #
    # @overload list_users(params = {})
    # @param [Hash] params ({})
    def list_users(params = {}, options = {})
      req = build_request(:list_users, params)
      req.send_request(options)
    end

    # Sets or removes a credit usage limit for the credit pool, a group, or
    # a user.
    #
    # @option params [required, String] :scope
    #   What the limit applies to.
    #
    # @option params [required, String] :scope_id
    #   The ID of what the limit applies to: your AWS account ID for `POOL`,
    #   the group ID for `GROUP`, or the user ID for `USER`.
    #
    # @option params [required, String] :resource_type
    #   The resource to limit. Use `CREDIT`.
    #
    # @option params [Float] :usage_limit
    #   The limit, in credits. If you don't specify a limit, Kiro removes the
    #   existing limit for this scope.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you don't specify one, the AWS SDK
    #   generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::SetUsageLimitResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SetUsageLimitResponse#scope #scope} => String
    #   * {Types::SetUsageLimitResponse#scope_id #scope_id} => String
    #   * {Types::SetUsageLimitResponse#resource_type #resource_type} => String
    #   * {Types::SetUsageLimitResponse#usage_limit #usage_limit} => Float
    #   * {Types::SetUsageLimitResponse#effective_from #effective_from} => Time
    #
    #
    # @example Example: Limit the credits of a user
    #
    #   # Sets a limit of 500 credits for a user.
    #
    #   resp = client.set_usage_limit({
    #     resource_type: "CREDIT", 
    #     scope: "USER", 
    #     scope_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #     usage_limit: 500.0, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     effective_from: Time.parse(1767225600), 
    #     resource_type: "CREDIT", 
    #     scope: "USER", 
    #     scope_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #     usage_limit: 500.0, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.set_usage_limit({
    #     scope: "POOL", # required, accepts POOL, GROUP, USER
    #     scope_id: "SetUsageLimitRequestScopeIdString", # required
    #     resource_type: "CREDIT", # required, accepts CREDIT
    #     usage_limit: 1.0,
    #     client_token: "IdempotencyToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.scope #=> String, one of "POOL", "GROUP", "USER"
    #   resp.scope_id #=> String
    #   resp.resource_type #=> String, one of "CREDIT"
    #   resp.usage_limit #=> Float
    #   resp.effective_from #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/SetUsageLimit AWS API Documentation
    #
    # @overload set_usage_limit(params = {})
    # @param [Hash] params ({})
    def set_usage_limit(params = {}, options = {})
      req = build_request(:set_usage_limit, params)
      req.send_request(options)
    end

    # Changes the Kiro subscription tier of a user or group that already has
    # a Kiro subscription.
    #
    # @option params [required, String] :principal_id
    #   The ID of the user or group.
    #
    # @option params [required, String] :principal_type
    #   Whether `principalId` is a user or a group.
    #
    # @option params [String] :subscription_type
    #   The new Kiro subscription tier.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Change the tier of a user
    #
    #   # Moves a subscribed user to the Kiro Pro+ tier.
    #
    #   resp = client.update_assignment({
    #     principal_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #     principal_type: "USER", 
    #     subscription_type: "KIRO_PRO_PLUS", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_assignment({
    #     principal_id: "PrincipalId", # required
    #     principal_type: "USER", # required, accepts USER, GROUP
    #     subscription_type: "CREDIT_POOL", # accepts CREDIT_POOL, KIRO_PRO, KIRO_PRO_PLUS, KIRO_POWER, KIRO_PRO_MAX
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/UpdateAssignment AWS API Documentation
    #
    # @overload update_assignment(params = {})
    # @param [Hash] params ({})
    def update_assignment(params = {}, options = {})
      req = build_request(:update_assignment, params)
      req.send_request(options)
    end

    # Updates the name, description, code reference configuration, or
    # encryption key of a Kiro profile. The update is asynchronous: the
    # profile status is `UPDATING` until the update finishes, and then
    # `ACTIVE`.
    #
    # @option params [required, String] :profile_arn
    #   The Amazon Resource Name (ARN) of the profile to update.
    #
    # @option params [String] :profile_name
    #   The new name of the profile. If you don't specify a name, the profile
    #   keeps its current name.
    #
    # @option params [String] :description
    #   The new description of the profile. If you don't specify a
    #   description, the profile keeps its current description.
    #
    # @option params [Types::ReferenceTrackerConfiguration] :reference_tracker_configuration
    #   The new configuration for code suggestions that match publicly
    #   available code. If you don't specify it, the profile keeps its
    #   current configuration.
    #
    # @option params [String] :kms_key_arn
    #   The Amazon Resource Name (ARN) of a customer managed AWS KMS key that
    #   Kiro uses to encrypt the profile's data. Specify a key ARN, not a key
    #   ID, alias name, or alias ARN. If you don't specify a key, Kiro uses
    #   an AWS owned key, even if the profile currently uses a customer
    #   managed key. To keep using a customer managed key, specify its ARN in
    #   every UpdateProfile request.
    #
    # @return [Types::UpdateProfileResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateProfileResponse#profile_arn #profile_arn} => String
    #
    #
    # @example Example: Rename a profile
    #
    #   # Changes the name and description of a Kiro profile.
    #
    #   resp = client.update_profile({
    #     description: "Kiro profile for all engineering teams", 
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #     profile_name: "RenamedProfile", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     profile_arn: "arn:aws:codewhisperer:us-east-1:111122223333:profile/EXAMPLE12345", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_profile({
    #     profile_arn: "ProfileArn", # required
    #     profile_name: "ProfileName",
    #     description: "ProfileDescription",
    #     reference_tracker_configuration: {
    #       recommendations_with_references: "BLOCK", # required, accepts BLOCK, ALLOW
    #     },
    #     kms_key_arn: "ResourceArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.profile_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/UpdateProfile AWS API Documentation
    #
    # @overload update_profile(params = {})
    # @param [Hash] params ({})
    def update_profile(params = {}, options = {})
      req = build_request(:update_profile, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::KiroAdmin')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-kiroadmin'
      context[:gem_version] = '1.1.0'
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
    # | waiter_name    | params                 | :delay   | :max_attempts |
    # | -------------- | ---------------------- | -------- | ------------- |
    # | profile_active | {Client#list_profiles} | 2        | 60            |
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
        profile_active: Waiters::ProfileActive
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
