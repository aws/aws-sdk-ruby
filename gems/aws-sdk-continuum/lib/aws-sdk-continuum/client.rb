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

module Aws::Continuum
  # An API client for Continuum.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::Continuum::Client.new(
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

    @identifier = :continuum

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
    add_plugin(Aws::Continuum::Plugins::Endpoints)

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
    #   @option options [Aws::Continuum::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::Continuum::EndpointParameters`.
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

    # Associates one Collector with this Environment and configures the
    # customer role Continuum uses to authorize access to associated
    # Collector data. The caller must have permission on the Environment and
    # permission to pass the role. Continuum assumes the supplied role and
    # calls GetCollectorDataAccessAuthorization on the requested Collector;
    # only a successful authorization response permits the association. The
    # caller does not need Collector data-access permission. The Environment
    # retains its other Collector associations. Calling again with an
    # existing association is safe and does not create a duplicate.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #
    # @option params [required, String] :collector_data_access_role_arn
    #   The Amazon Resource Name (ARN) of the collector Data Access Role.
    #
    # @return [Types::AssociateCollectorOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateCollectorOutput#environment_id #environment_id} => String
    #   * {Types::AssociateCollectorOutput#environment_arn #environment_arn} => String
    #   * {Types::AssociateCollectorOutput#associated_collector #associated_collector} => Types::AssociatedCollector
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_collector({
    #     environment_id: "EnvironmentId", # required
    #     client_token: "AssociationClientToken",
    #     collector_arn: "AssociationCollectorArn", # required
    #     collector_data_access_role_arn: "EnvironmentSourceRoleArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_id #=> String
    #   resp.environment_arn #=> String
    #   resp.associated_collector.collector_id #=> String
    #   resp.associated_collector.collector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/AssociateCollector AWS API Documentation
    #
    # @overload associate_collector(params = {})
    # @param [Hash] params ({})
    def associate_collector(params = {}, options = {})
      req = build_request(:associate_collector, params)
      req.send_request(options)
    end

    # Deletes multiple penetration tests in a single request.
    #
    # @option params [required, Array<String>] :pentest_ids
    #   List of pentest IDs to delete.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @return [Types::BatchDeletePentestsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchDeletePentestsOutput#deleted #deleted} => Array&lt;Types::Pentest&gt;
    #   * {Types::BatchDeletePentestsOutput#failed #failed} => Array&lt;Types::DeletePentestFailure&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_delete_pentests({
    #     pentest_ids: ["String"], # required
    #     environment_id: "BatchDeletePentestsInputEnvironmentIdString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.deleted #=> Array
    #   resp.deleted[0].pentest_id #=> String
    #   resp.deleted[0].title #=> String
    #   resp.deleted[0].created_at #=> Time
    #   resp.deleted[0].updated_at #=> Time
    #   resp.deleted[0].assets.endpoints #=> Array
    #   resp.deleted[0].assets.endpoints[0].uri #=> String
    #   resp.deleted[0].assets.actors #=> Array
    #   resp.deleted[0].assets.actors[0].identifier #=> String
    #   resp.deleted[0].assets.actors[0].uris #=> Array
    #   resp.deleted[0].assets.actors[0].uris[0] #=> String
    #   resp.deleted[0].assets.actors[0].authentication.provider_type #=> String, one of "SECRETS_MANAGER", "AWS_LAMBDA", "AWS_IAM_ROLE"
    #   resp.deleted[0].assets.actors[0].authentication.value #=> String
    #   resp.deleted[0].assets.actors[0].description #=> String
    #   resp.deleted[0].assets.actors[0].enable_email_mfa #=> Boolean
    #   resp.deleted[0].assets.actors[0].mfa_forwarding_address #=> String
    #   resp.deleted[0].assets.documents #=> Array
    #   resp.deleted[0].assets.documents[0].s3_location #=> String
    #   resp.deleted[0].assets.source_code #=> Array
    #   resp.deleted[0].assets.source_code[0].s3_location #=> String
    #   resp.deleted[0].assets.integrated_repositories #=> Array
    #   resp.deleted[0].assets.integrated_repositories[0].integration_id #=> String
    #   resp.deleted[0].assets.integrated_repositories[0].provider_resource_id #=> String
    #   resp.deleted[0].assets.integrated_repositories[0].branch #=> String
    #   resp.deleted[0].assets.trusted_ca_certificates #=> Array
    #   resp.deleted[0].assets.trusted_ca_certificates[0].source.inline_pem #=> String
    #   resp.deleted[0].assets.trusted_ca_certificates[0].source.s3_location #=> String
    #   resp.deleted[0].assets.client_certificates #=> Array
    #   resp.deleted[0].assets.client_certificates[0].name #=> String
    #   resp.deleted[0].assets.client_certificates[0].secret_arn #=> String
    #   resp.deleted[0].assets.client_certificates[0].origins #=> Array
    #   resp.deleted[0].assets.client_certificates[0].origins[0] #=> String
    #   resp.deleted[0].exclude_risk_types #=> Array
    #   resp.deleted[0].exclude_risk_types[0] #=> String, one of "CROSS_SITE_SCRIPTING", "DEFAULT_CREDENTIALS", "INSECURE_DIRECT_OBJECT_REFERENCE", "PRIVILEGE_ESCALATION", "SERVER_SIDE_TEMPLATE_INJECTION", "COMMAND_INJECTION", "CODE_INJECTION", "SQL_INJECTION", "ARBITRARY_FILE_UPLOAD", "INSECURE_DESERIALIZATION", "LOCAL_FILE_INCLUSION", "INFORMATION_DISCLOSURE", "PATH_TRAVERSAL", "SERVER_SIDE_REQUEST_FORGERY", "JSON_WEB_TOKEN_VULNERABILITIES", "XML_EXTERNAL_ENTITY", "FILE_DELETION", "OTHER", "GRAPHQL_VULNERABILITIES", "BUSINESS_LOGIC_VULNERABILITIES", "CRYPTOGRAPHIC_VULNERABILITIES", "DENIAL_OF_SERVICE", "FILE_ACCESS", "FILE_CREATION", "DATABASE_MODIFICATION", "DATABASE_ACCESS", "OUTBOUND_SERVICE_REQUEST", "UNKNOWN"
    #   resp.deleted[0].service_role #=> String
    #   resp.deleted[0].log_config.log_group #=> String
    #   resp.deleted[0].log_config.log_stream #=> String
    #   resp.deleted[0].vpc_config.vpc_arn #=> String
    #   resp.deleted[0].vpc_config.security_group_arns #=> Array
    #   resp.deleted[0].vpc_config.security_group_arns[0] #=> String
    #   resp.deleted[0].vpc_config.subnet_arns #=> Array
    #   resp.deleted[0].vpc_config.subnet_arns[0] #=> String
    #   resp.deleted[0].environment_id #=> String
    #   resp.deleted[0].network_traffic_config.rules #=> Array
    #   resp.deleted[0].network_traffic_config.rules[0].effect #=> String, one of "ALLOW", "DENY"
    #   resp.deleted[0].network_traffic_config.rules[0].pattern #=> String
    #   resp.deleted[0].network_traffic_config.rules[0].network_traffic_rule_type #=> String, one of "URL"
    #   resp.deleted[0].network_traffic_config.custom_headers #=> Array
    #   resp.deleted[0].network_traffic_config.custom_headers[0].name #=> String
    #   resp.deleted[0].network_traffic_config.custom_headers[0].value #=> String
    #   resp.deleted[0].code_remediation_strategy #=> String, one of "AUTOMATIC", "DISABLED"
    #   resp.deleted[0].threat_modeling_strategy #=> String, one of "DISABLED", "ONCE", "EVERY_RUN"
    #   resp.deleted[0].clean_up_strategy #=> String, one of "BEST_EFFORT_DELETE", "RETAIN_ALL"
    #   resp.deleted[0].disable_managed_skills #=> Array
    #   resp.deleted[0].disable_managed_skills[0] #=> String, one of "FINDING_PERSONALIZATION", "LOGIN_OPTIMIZATION"
    #   resp.deleted[0].max_task_hours #=> Float
    #   resp.failed #=> Array
    #   resp.failed[0].pentest_id #=> String
    #   resp.failed[0].reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchDeletePentests AWS API Documentation
    #
    # @overload batch_delete_pentests(params = {})
    # @param [Hash] params ({})
    def batch_delete_pentests(params = {}, options = {})
      req = build_request(:batch_delete_pentests, params)
      req.send_request(options)
    end

    # Retrieves multiple security testing findings in a single request.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, Array<String>] :finding_ids
    #   List of finding IDs to retrieve.
    #
    # @return [Types::BatchGetPentestFindingsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetPentestFindingsOutput#findings #findings} => Array&lt;Types::PentestFinding&gt;
    #   * {Types::BatchGetPentestFindingsOutput#not_found #not_found} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_pentest_findings({
    #     environment_id: "BatchGetPentestFindingsInputEnvironmentIdString", # required
    #     finding_ids: ["String"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.findings #=> Array
    #   resp.findings[0].environment_id #=> String
    #   resp.findings[0].finding_id #=> String
    #   resp.findings[0].pentest_id #=> String
    #   resp.findings[0].pentest_job_id #=> String
    #   resp.findings[0].task_id #=> String
    #   resp.findings[0].name #=> String
    #   resp.findings[0].description #=> String
    #   resp.findings[0].status #=> String, one of "ACTIVE", "RESOLVED", "ACCEPTED", "FALSE_POSITIVE"
    #   resp.findings[0].risk_type #=> String
    #   resp.findings[0].risk_level #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL", "INFORMATIONAL", "UNKNOWN"
    #   resp.findings[0].risk_score #=> String
    #   resp.findings[0].reasoning #=> String
    #   resp.findings[0].confidence #=> String, one of "LOW", "MEDIUM", "HIGH", "UNCONFIRMED", "FALSE_POSITIVE"
    #   resp.findings[0].attack_script #=> String
    #   resp.findings[0].code_remediation_task.status #=> String, one of "IN_PROGRESS", "COMPLETED", "FAILED"
    #   resp.findings[0].code_remediation_task.status_reason #=> String
    #   resp.findings[0].code_remediation_task.task_details #=> Array
    #   resp.findings[0].code_remediation_task.task_details[0].repo_name #=> String
    #   resp.findings[0].code_remediation_task.task_details[0].code_diff_link #=> String
    #   resp.findings[0].code_remediation_task.task_details[0].pull_request_link #=> String
    #   resp.findings[0].code_remediation_task.task_details[0].status #=> String, one of "IN_PROGRESS", "COMPLETED", "FAILED", "NO_CHANGE_REQUIRED", "UNKNOWN"
    #   resp.findings[0].code_remediation_task.task_details[0].status_code #=> String
    #   resp.findings[0].code_remediation_task.task_details[0].status_reason #=> String
    #   resp.findings[0].last_updated_by #=> String
    #   resp.findings[0].created_at #=> Time
    #   resp.findings[0].updated_at #=> Time
    #   resp.findings[0].remediation_code #=> String
    #   resp.findings[0].customer_note #=> String
    #   resp.findings[0].verification_script.script_type #=> String
    #   resp.findings[0].verification_script.script_url #=> String
    #   resp.findings[0].verification_script.instructions #=> String
    #   resp.findings[0].verification_script.env_vars #=> Array
    #   resp.findings[0].verification_script.env_vars[0].name #=> String
    #   resp.findings[0].verification_script.env_vars[0].value #=> String
    #   resp.findings[0].validation_status #=> String, one of "CONFIRMED", "NOT_REPRODUCED", "VALIDATION_FAILED", "VALIDATING", "NOT_VALIDATED"
    #   resp.findings[0].alignment_rationale #=> String
    #   resp.findings[0].original_finding_id #=> String
    #   resp.findings[0].revalidation_job_ids #=> Array
    #   resp.findings[0].revalidation_job_ids[0] #=> String
    #   resp.not_found #=> Array
    #   resp.not_found[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestFindings AWS API Documentation
    #
    # @overload batch_get_pentest_findings(params = {})
    # @param [Hash] params ({})
    def batch_get_pentest_findings(params = {}, options = {})
      req = build_request(:batch_get_pentest_findings, params)
      req.send_request(options)
    end

    # Retrieves multiple security testing tasks for a pentest job in a
    # single request.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, Array<String>] :task_ids
    #   List of task IDs to retrieve.
    #
    # @return [Types::BatchGetPentestJobTasksOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetPentestJobTasksOutput#tasks #tasks} => Array&lt;Types::PentestTask&gt;
    #   * {Types::BatchGetPentestJobTasksOutput#not_found #not_found} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_pentest_job_tasks({
    #     environment_id: "BatchGetPentestJobTasksInputEnvironmentIdString", # required
    #     task_ids: ["String"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tasks #=> Array
    #   resp.tasks[0].categories #=> Array
    #   resp.tasks[0].categories[0].name #=> String
    #   resp.tasks[0].categories[0].is_primary #=> Boolean
    #   resp.tasks[0].task_id #=> String
    #   resp.tasks[0].environment_id #=> String
    #   resp.tasks[0].pentest_id #=> String
    #   resp.tasks[0].pentest_job_id #=> String
    #   resp.tasks[0].title #=> String
    #   resp.tasks[0].description #=> String
    #   resp.tasks[0].risk_type #=> String, one of "CROSS_SITE_SCRIPTING", "DEFAULT_CREDENTIALS", "INSECURE_DIRECT_OBJECT_REFERENCE", "PRIVILEGE_ESCALATION", "SERVER_SIDE_TEMPLATE_INJECTION", "COMMAND_INJECTION", "CODE_INJECTION", "SQL_INJECTION", "ARBITRARY_FILE_UPLOAD", "INSECURE_DESERIALIZATION", "LOCAL_FILE_INCLUSION", "INFORMATION_DISCLOSURE", "PATH_TRAVERSAL", "SERVER_SIDE_REQUEST_FORGERY", "JSON_WEB_TOKEN_VULNERABILITIES", "XML_EXTERNAL_ENTITY", "FILE_DELETION", "OTHER", "GRAPHQL_VULNERABILITIES", "BUSINESS_LOGIC_VULNERABILITIES", "CRYPTOGRAPHIC_VULNERABILITIES", "DENIAL_OF_SERVICE", "FILE_ACCESS", "FILE_CREATION", "DATABASE_MODIFICATION", "DATABASE_ACCESS", "OUTBOUND_SERVICE_REQUEST", "UNKNOWN"
    #   resp.tasks[0].created_at #=> Time
    #   resp.tasks[0].updated_at #=> Time
    #   resp.tasks[0].execution_status #=> String, one of "IN_PROGRESS", "ABORTED", "COMPLETED", "INTERNAL_ERROR", "FAILED"
    #   resp.tasks[0].logs_location.log_type #=> String, one of "CLOUDWATCH"
    #   resp.tasks[0].logs_location.cloud_watch_log.log_group #=> String
    #   resp.tasks[0].logs_location.cloud_watch_log.log_stream #=> String
    #   resp.tasks[0].task_hours #=> Float
    #   resp.not_found #=> Array
    #   resp.not_found[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestJobTasks AWS API Documentation
    #
    # @overload batch_get_pentest_job_tasks(params = {})
    # @param [Hash] params ({})
    def batch_get_pentest_job_tasks(params = {}, options = {})
      req = build_request(:batch_get_pentest_job_tasks, params)
      req.send_request(options)
    end

    # Retrieves multiple security testing jobs in a single request.
    #
    # @option params [required, Array<String>] :pentest_job_ids
    #   List of pentest job IDs to retrieve.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @return [Types::BatchGetPentestJobsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetPentestJobsOutput#pentest_jobs #pentest_jobs} => Array&lt;Types::PentestJob&gt;
    #   * {Types::BatchGetPentestJobsOutput#not_found #not_found} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_pentest_jobs({
    #     pentest_job_ids: ["String"], # required
    #     environment_id: "BatchGetPentestJobsInputEnvironmentIdString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_jobs #=> Array
    #   resp.pentest_jobs[0].endpoints #=> Array
    #   resp.pentest_jobs[0].endpoints[0].uri #=> String
    #   resp.pentest_jobs[0].actors #=> Array
    #   resp.pentest_jobs[0].actors[0].identifier #=> String
    #   resp.pentest_jobs[0].actors[0].uris #=> Array
    #   resp.pentest_jobs[0].actors[0].uris[0] #=> String
    #   resp.pentest_jobs[0].actors[0].authentication.provider_type #=> String, one of "SECRETS_MANAGER", "AWS_LAMBDA", "AWS_IAM_ROLE"
    #   resp.pentest_jobs[0].actors[0].authentication.value #=> String
    #   resp.pentest_jobs[0].actors[0].description #=> String
    #   resp.pentest_jobs[0].actors[0].enable_email_mfa #=> Boolean
    #   resp.pentest_jobs[0].actors[0].mfa_forwarding_address #=> String
    #   resp.pentest_jobs[0].documents #=> Array
    #   resp.pentest_jobs[0].documents[0].s3_location #=> String
    #   resp.pentest_jobs[0].source_code #=> Array
    #   resp.pentest_jobs[0].source_code[0].s3_location #=> String
    #   resp.pentest_jobs[0].execution_context #=> Array
    #   resp.pentest_jobs[0].execution_context[0].context_type #=> String, one of "ERROR", "CLIENT_ERROR", "WARNING", "INFO"
    #   resp.pentest_jobs[0].execution_context[0].context #=> String
    #   resp.pentest_jobs[0].execution_context[0].timestamp #=> Time
    #   resp.pentest_jobs[0].trusted_ca_certificates #=> Array
    #   resp.pentest_jobs[0].trusted_ca_certificates[0].source.inline_pem #=> String
    #   resp.pentest_jobs[0].trusted_ca_certificates[0].source.s3_location #=> String
    #   resp.pentest_jobs[0].client_certificates #=> Array
    #   resp.pentest_jobs[0].client_certificates[0].name #=> String
    #   resp.pentest_jobs[0].client_certificates[0].secret_arn #=> String
    #   resp.pentest_jobs[0].client_certificates[0].origins #=> Array
    #   resp.pentest_jobs[0].client_certificates[0].origins[0] #=> String
    #   resp.pentest_jobs[0].steps #=> Array
    #   resp.pentest_jobs[0].steps[0].name #=> String, one of "PREFLIGHT", "STATIC_ANALYSIS", "PENTEST", "FINALIZING"
    #   resp.pentest_jobs[0].steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED", "FAILED", "STOPPED"
    #   resp.pentest_jobs[0].steps[0].created_at #=> Time
    #   resp.pentest_jobs[0].steps[0].updated_at #=> Time
    #   resp.pentest_jobs[0].pentest_job_id #=> String
    #   resp.pentest_jobs[0].pentest_id #=> String
    #   resp.pentest_jobs[0].status #=> String, one of "IN_PROGRESS", "STOPPING", "STOPPED", "FAILED", "COMPLETED"
    #   resp.pentest_jobs[0].created_at #=> Time
    #   resp.pentest_jobs[0].updated_at #=> Time
    #   resp.pentest_jobs[0].title #=> String
    #   resp.pentest_jobs[0].exclude_risk_types #=> Array
    #   resp.pentest_jobs[0].exclude_risk_types[0] #=> String, one of "CROSS_SITE_SCRIPTING", "DEFAULT_CREDENTIALS", "INSECURE_DIRECT_OBJECT_REFERENCE", "PRIVILEGE_ESCALATION", "SERVER_SIDE_TEMPLATE_INJECTION", "COMMAND_INJECTION", "CODE_INJECTION", "SQL_INJECTION", "ARBITRARY_FILE_UPLOAD", "INSECURE_DESERIALIZATION", "LOCAL_FILE_INCLUSION", "INFORMATION_DISCLOSURE", "PATH_TRAVERSAL", "SERVER_SIDE_REQUEST_FORGERY", "JSON_WEB_TOKEN_VULNERABILITIES", "XML_EXTERNAL_ENTITY", "FILE_DELETION", "OTHER", "GRAPHQL_VULNERABILITIES", "BUSINESS_LOGIC_VULNERABILITIES", "CRYPTOGRAPHIC_VULNERABILITIES", "DENIAL_OF_SERVICE", "FILE_ACCESS", "FILE_CREATION", "DATABASE_MODIFICATION", "DATABASE_ACCESS", "OUTBOUND_SERVICE_REQUEST", "UNKNOWN"
    #   resp.pentest_jobs[0].service_role #=> String
    #   resp.pentest_jobs[0].log_config.log_group #=> String
    #   resp.pentest_jobs[0].log_config.log_stream #=> String
    #   resp.pentest_jobs[0].vpc_config.vpc_arn #=> String
    #   resp.pentest_jobs[0].vpc_config.security_group_arns #=> Array
    #   resp.pentest_jobs[0].vpc_config.security_group_arns[0] #=> String
    #   resp.pentest_jobs[0].vpc_config.subnet_arns #=> Array
    #   resp.pentest_jobs[0].vpc_config.subnet_arns[0] #=> String
    #   resp.pentest_jobs[0].network_traffic_config.rules #=> Array
    #   resp.pentest_jobs[0].network_traffic_config.rules[0].effect #=> String, one of "ALLOW", "DENY"
    #   resp.pentest_jobs[0].network_traffic_config.rules[0].pattern #=> String
    #   resp.pentest_jobs[0].network_traffic_config.rules[0].network_traffic_rule_type #=> String, one of "URL"
    #   resp.pentest_jobs[0].network_traffic_config.custom_headers #=> Array
    #   resp.pentest_jobs[0].network_traffic_config.custom_headers[0].name #=> String
    #   resp.pentest_jobs[0].network_traffic_config.custom_headers[0].value #=> String
    #   resp.pentest_jobs[0].overview #=> String
    #   resp.pentest_jobs[0].error_information.code #=> String, one of "CLIENT_ERROR", "INTERNAL_ERROR", "STOPPED_BY_USER"
    #   resp.pentest_jobs[0].error_information.message #=> String
    #   resp.pentest_jobs[0].integrated_repositories #=> Array
    #   resp.pentest_jobs[0].integrated_repositories[0].integration_id #=> String
    #   resp.pentest_jobs[0].integrated_repositories[0].provider_resource_id #=> String
    #   resp.pentest_jobs[0].integrated_repositories[0].branch #=> String
    #   resp.pentest_jobs[0].code_remediation_strategy #=> String, one of "AUTOMATIC", "DISABLED"
    #   resp.pentest_jobs[0].clean_up_strategy #=> String, one of "BEST_EFFORT_DELETE", "RETAIN_ALL"
    #   resp.pentest_jobs[0].max_task_hours #=> Float
    #   resp.pentest_jobs[0].disable_managed_skills #=> Array
    #   resp.pentest_jobs[0].disable_managed_skills[0] #=> String, one of "FINDING_PERSONALIZATION", "LOGIN_OPTIMIZATION"
    #   resp.pentest_jobs[0].job_type #=> String, one of "FULL", "REVALIDATION"
    #   resp.pentest_jobs[0].selected_finding_ids #=> Array
    #   resp.pentest_jobs[0].selected_finding_ids[0] #=> String
    #   resp.pentest_jobs[0].pentest_threat_model_run_id #=> String
    #   resp.not_found #=> Array
    #   resp.not_found[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestJobs AWS API Documentation
    #
    # @overload batch_get_pentest_jobs(params = {})
    # @param [Hash] params ({})
    def batch_get_pentest_jobs(params = {}, options = {})
      req = build_request(:batch_get_pentest_jobs, params)
      req.send_request(options)
    end

    # Retrieves details for one or more pentest threat model runs.
    #
    # @option params [required, Array<String>] :pentest_threat_model_run_ids
    #   The list of pentest threat model run identifiers to retrieve.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @return [Types::BatchGetPentestThreatModelRunsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetPentestThreatModelRunsOutput#pentest_threat_model_runs #pentest_threat_model_runs} => Array&lt;Types::PentestThreatModelRun&gt;
    #   * {Types::BatchGetPentestThreatModelRunsOutput#not_found #not_found} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_pentest_threat_model_runs({
    #     pentest_threat_model_run_ids: ["String"], # required
    #     environment_id: "BatchGetPentestThreatModelRunsInputEnvironmentIdString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_threat_model_runs #=> Array
    #   resp.pentest_threat_model_runs[0].pentest_threat_model_run_id #=> String
    #   resp.pentest_threat_model_runs[0].pentest_id #=> String
    #   resp.pentest_threat_model_runs[0].environment_id #=> String
    #   resp.pentest_threat_model_runs[0].title #=> String
    #   resp.pentest_threat_model_runs[0].status #=> String, one of "IN_PROGRESS", "STOPPING", "STOPPED", "FAILED", "COMPLETED"
    #   resp.pentest_threat_model_runs[0].created_at #=> Time
    #   resp.pentest_threat_model_runs[0].updated_at #=> Time
    #   resp.pentest_threat_model_runs[0].execution_start_time #=> Time
    #   resp.pentest_threat_model_runs[0].execution_end_time #=> Time
    #   resp.pentest_threat_model_runs[0].source_code #=> Array
    #   resp.pentest_threat_model_runs[0].source_code[0].s3_location #=> String
    #   resp.pentest_threat_model_runs[0].integrated_repositories #=> Array
    #   resp.pentest_threat_model_runs[0].integrated_repositories[0].integration_id #=> String
    #   resp.pentest_threat_model_runs[0].integrated_repositories[0].provider_resource_id #=> String
    #   resp.pentest_threat_model_runs[0].integrated_repositories[0].branch #=> String
    #   resp.pentest_threat_model_runs[0].documents #=> Array
    #   resp.pentest_threat_model_runs[0].documents[0].s3_location #=> String
    #   resp.pentest_threat_model_runs[0].error_information.code #=> String, one of "CLIENT_ERROR", "INTERNAL_ERROR", "STOPPED_BY_USER"
    #   resp.pentest_threat_model_runs[0].error_information.message #=> String
    #   resp.pentest_threat_model_runs[0].system_overview #=> String
    #   resp.not_found #=> Array
    #   resp.not_found[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestThreatModelRuns AWS API Documentation
    #
    # @overload batch_get_pentest_threat_model_runs(params = {})
    # @param [Hash] params ({})
    def batch_get_pentest_threat_model_runs(params = {}, options = {})
      req = build_request(:batch_get_pentest_threat_model_runs, params)
      req.send_request(options)
    end

    # Retrieves details for one or more threats.
    #
    # @option params [required, Array<String>] :threat_ids
    #   List of threat IDs to retrieve.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @return [Types::BatchGetPentestThreatsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetPentestThreatsOutput#threats #threats} => Array&lt;Types::PentestThreat&gt;
    #   * {Types::BatchGetPentestThreatsOutput#not_found #not_found} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_pentest_threats({
    #     threat_ids: ["String"], # required
    #     environment_id: "BatchGetPentestThreatsInputEnvironmentIdString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.threats #=> Array
    #   resp.threats[0].threat_id #=> String
    #   resp.threats[0].pentest_threat_model_run_id #=> String
    #   resp.threats[0].title #=> String
    #   resp.threats[0].statement #=> String
    #   resp.threats[0].severity #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "INFO"
    #   resp.threats[0].status #=> String, one of "OPEN", "RESOLVED", "DISMISSED"
    #   resp.threats[0].threat_source #=> String
    #   resp.threats[0].prerequisites #=> String
    #   resp.threats[0].threat_action #=> String
    #   resp.threats[0].threat_impact #=> String
    #   resp.threats[0].impacted_assets #=> Array
    #   resp.threats[0].impacted_assets[0] #=> String
    #   resp.threats[0].anchor.kind #=> String
    #   resp.threats[0].anchor.id #=> String
    #   resp.threats[0].evidence #=> Array
    #   resp.threats[0].evidence[0].package_id #=> String
    #   resp.threats[0].evidence[0].path #=> String
    #   resp.threats[0].stride #=> Array
    #   resp.threats[0].stride[0] #=> String, one of "SPOOFING", "TAMPERING", "REPUDIATION", "INFORMATION_DISCLOSURE", "DENIAL_OF_SERVICE", "ELEVATION_OF_PRIVILEGE"
    #   resp.threats[0].recommendation #=> String
    #   resp.threats[0].created_by #=> String, one of "CUSTOMER", "AGENT"
    #   resp.threats[0].created_at #=> Time
    #   resp.threats[0].updated_at #=> Time
    #   resp.not_found #=> Array
    #   resp.not_found[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestThreats AWS API Documentation
    #
    # @overload batch_get_pentest_threats(params = {})
    # @param [Hash] params ({})
    def batch_get_pentest_threats(params = {}, options = {})
      req = build_request(:batch_get_pentest_threats, params)
      req.send_request(options)
    end

    # Retrieves multiple penetration tests in a single request.
    #
    # @option params [required, Array<String>] :pentest_ids
    #   List of pentest IDs to retrieve.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @return [Types::BatchGetPentestsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetPentestsOutput#pentests #pentests} => Array&lt;Types::Pentest&gt;
    #   * {Types::BatchGetPentestsOutput#not_found #not_found} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_pentests({
    #     pentest_ids: ["String"], # required
    #     environment_id: "BatchGetPentestsInputEnvironmentIdString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.pentests #=> Array
    #   resp.pentests[0].pentest_id #=> String
    #   resp.pentests[0].title #=> String
    #   resp.pentests[0].created_at #=> Time
    #   resp.pentests[0].updated_at #=> Time
    #   resp.pentests[0].assets.endpoints #=> Array
    #   resp.pentests[0].assets.endpoints[0].uri #=> String
    #   resp.pentests[0].assets.actors #=> Array
    #   resp.pentests[0].assets.actors[0].identifier #=> String
    #   resp.pentests[0].assets.actors[0].uris #=> Array
    #   resp.pentests[0].assets.actors[0].uris[0] #=> String
    #   resp.pentests[0].assets.actors[0].authentication.provider_type #=> String, one of "SECRETS_MANAGER", "AWS_LAMBDA", "AWS_IAM_ROLE"
    #   resp.pentests[0].assets.actors[0].authentication.value #=> String
    #   resp.pentests[0].assets.actors[0].description #=> String
    #   resp.pentests[0].assets.actors[0].enable_email_mfa #=> Boolean
    #   resp.pentests[0].assets.actors[0].mfa_forwarding_address #=> String
    #   resp.pentests[0].assets.documents #=> Array
    #   resp.pentests[0].assets.documents[0].s3_location #=> String
    #   resp.pentests[0].assets.source_code #=> Array
    #   resp.pentests[0].assets.source_code[0].s3_location #=> String
    #   resp.pentests[0].assets.integrated_repositories #=> Array
    #   resp.pentests[0].assets.integrated_repositories[0].integration_id #=> String
    #   resp.pentests[0].assets.integrated_repositories[0].provider_resource_id #=> String
    #   resp.pentests[0].assets.integrated_repositories[0].branch #=> String
    #   resp.pentests[0].assets.trusted_ca_certificates #=> Array
    #   resp.pentests[0].assets.trusted_ca_certificates[0].source.inline_pem #=> String
    #   resp.pentests[0].assets.trusted_ca_certificates[0].source.s3_location #=> String
    #   resp.pentests[0].assets.client_certificates #=> Array
    #   resp.pentests[0].assets.client_certificates[0].name #=> String
    #   resp.pentests[0].assets.client_certificates[0].secret_arn #=> String
    #   resp.pentests[0].assets.client_certificates[0].origins #=> Array
    #   resp.pentests[0].assets.client_certificates[0].origins[0] #=> String
    #   resp.pentests[0].exclude_risk_types #=> Array
    #   resp.pentests[0].exclude_risk_types[0] #=> String, one of "CROSS_SITE_SCRIPTING", "DEFAULT_CREDENTIALS", "INSECURE_DIRECT_OBJECT_REFERENCE", "PRIVILEGE_ESCALATION", "SERVER_SIDE_TEMPLATE_INJECTION", "COMMAND_INJECTION", "CODE_INJECTION", "SQL_INJECTION", "ARBITRARY_FILE_UPLOAD", "INSECURE_DESERIALIZATION", "LOCAL_FILE_INCLUSION", "INFORMATION_DISCLOSURE", "PATH_TRAVERSAL", "SERVER_SIDE_REQUEST_FORGERY", "JSON_WEB_TOKEN_VULNERABILITIES", "XML_EXTERNAL_ENTITY", "FILE_DELETION", "OTHER", "GRAPHQL_VULNERABILITIES", "BUSINESS_LOGIC_VULNERABILITIES", "CRYPTOGRAPHIC_VULNERABILITIES", "DENIAL_OF_SERVICE", "FILE_ACCESS", "FILE_CREATION", "DATABASE_MODIFICATION", "DATABASE_ACCESS", "OUTBOUND_SERVICE_REQUEST", "UNKNOWN"
    #   resp.pentests[0].service_role #=> String
    #   resp.pentests[0].log_config.log_group #=> String
    #   resp.pentests[0].log_config.log_stream #=> String
    #   resp.pentests[0].vpc_config.vpc_arn #=> String
    #   resp.pentests[0].vpc_config.security_group_arns #=> Array
    #   resp.pentests[0].vpc_config.security_group_arns[0] #=> String
    #   resp.pentests[0].vpc_config.subnet_arns #=> Array
    #   resp.pentests[0].vpc_config.subnet_arns[0] #=> String
    #   resp.pentests[0].environment_id #=> String
    #   resp.pentests[0].network_traffic_config.rules #=> Array
    #   resp.pentests[0].network_traffic_config.rules[0].effect #=> String, one of "ALLOW", "DENY"
    #   resp.pentests[0].network_traffic_config.rules[0].pattern #=> String
    #   resp.pentests[0].network_traffic_config.rules[0].network_traffic_rule_type #=> String, one of "URL"
    #   resp.pentests[0].network_traffic_config.custom_headers #=> Array
    #   resp.pentests[0].network_traffic_config.custom_headers[0].name #=> String
    #   resp.pentests[0].network_traffic_config.custom_headers[0].value #=> String
    #   resp.pentests[0].code_remediation_strategy #=> String, one of "AUTOMATIC", "DISABLED"
    #   resp.pentests[0].threat_modeling_strategy #=> String, one of "DISABLED", "ONCE", "EVERY_RUN"
    #   resp.pentests[0].clean_up_strategy #=> String, one of "BEST_EFFORT_DELETE", "RETAIN_ALL"
    #   resp.pentests[0].disable_managed_skills #=> Array
    #   resp.pentests[0].disable_managed_skills[0] #=> String, one of "FINDING_PERSONALIZATION", "LOGIN_OPTIMIZATION"
    #   resp.pentests[0].max_task_hours #=> Float
    #   resp.not_found #=> Array
    #   resp.not_found[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentests AWS API Documentation
    #
    # @overload batch_get_pentests(params = {})
    # @param [Hash] params ({})
    def batch_get_pentests(params = {}, options = {})
      req = build_request(:batch_get_pentests, params)
      req.send_request(options)
    end

    # Retrieves multiple target domains in a single request.
    #
    # @option params [required, Array<String>] :target_domain_ids
    #   List of target domain IDs to retrieve.
    #
    # @return [Types::BatchGetTargetDomainsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetTargetDomainsOutput#target_domains #target_domains} => Array&lt;Types::TargetDomain&gt;
    #   * {Types::BatchGetTargetDomainsOutput#not_found #not_found} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_target_domains({
    #     target_domain_ids: ["String"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.target_domains #=> Array
    #   resp.target_domains[0].target_domain_id #=> String
    #   resp.target_domains[0].domain_name #=> String
    #   resp.target_domains[0].created_at #=> Time
    #   resp.target_domains[0].verified_at #=> Time
    #   resp.target_domains[0].verification_status #=> String, one of "PENDING", "VERIFIED", "FAILED", "UNREACHABLE"
    #   resp.target_domains[0].verification_status_reason #=> String
    #   resp.target_domains[0].verification_details.method #=> String, one of "DNS_TXT", "HTTP_ROUTE", "PRIVATE_VPC"
    #   resp.target_domains[0].verification_details.dns_txt.token #=> String
    #   resp.target_domains[0].verification_details.dns_txt.dns_record_name #=> String
    #   resp.target_domains[0].verification_details.dns_txt.dns_record_type #=> String, one of "TXT"
    #   resp.target_domains[0].verification_details.http_route.token #=> String
    #   resp.target_domains[0].verification_details.http_route.route_path #=> String
    #   resp.not_found #=> Array
    #   resp.not_found[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetTargetDomains AWS API Documentation
    #
    # @overload batch_get_target_domains(params = {})
    # @param [Hash] params ({})
    def batch_get_target_domains(params = {}, options = {})
      req = build_request(:batch_get_target_domains, params)
      req.send_request(options)
    end

    # Ingests a customer-supplied security finding into an environment.
    # Continuum validates the document synchronously against the required
    # overlay fields for the declared format; invalid documents are rejected
    # with a ValidationException. The maximum accepted document size is 256
    # KB. The environment must have a source configured, and the finding
    # must identify a code location so Continuum can tie it to a repository
    # in the environment's build. Continuum assigns a findingId and stores
    # the verbatim document. When no successful build yet contains the
    # finding's repository, the finding stays SUBMITTED until the next
    # successful build; if that build does not contain it either, the
    # finding is DISCARDED with discardReason SOURCE\_REPO\_NOT\_FOUND.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [required, Hash,Array,String,Numeric,Boolean] :ocsf_document
    #   The ocsf Document.
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateCodeFindingOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCodeFindingOutput#finding_id #finding_id} => String
    #   * {Types::CreateCodeFindingOutput#finding_arn #finding_arn} => String
    #   * {Types::CreateCodeFindingOutput#title #title} => String
    #   * {Types::CreateCodeFindingOutput#status #status} => String
    #   * {Types::CreateCodeFindingOutput#created_at #created_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_code_finding({
    #     environment_id: "EnvironmentId", # required
    #     ocsf_document: { # required
    #     },
    #     client_token: "FindingClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.finding_id #=> String
    #   resp.finding_arn #=> String
    #   resp.title #=> String
    #   resp.status #=> String, one of "SUBMITTED", "VALIDATING", "CONFIRMED", "DISCARDED", "NOT_PURSUED"
    #   resp.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCodeFinding AWS API Documentation
    #
    # @overload create_code_finding(params = {})
    # @param [Hash] params ({})
    def create_code_finding(params = {}, options = {})
      req = build_request(:create_code_finding, params)
      req.send_request(options)
    end

    # Creates an explicit scan request for one environment. CP creates
    # durable work before any queue delivery occurs.
    #
    # Retrying a request that succeeded, with the same clientToken on the
    # same environment, returns the original scan instead of starting
    # another one. Token handling is not yet atomic: requests with the same
    # token that run at the same time, or a retry after a request that
    # failed partway through, can leave an additional scan, which may end in
    # the FAILED state with a message that it was superseded. Deleting the
    # environment makes its tokens unusable; a later request with one of
    # them returns ResourceNotFoundException.
    #
    # Each environment can have a limited number of scans in progress at the
    # same time. Once that limit is enforced, a request that would exceed it
    # returns ServiceQuotaExceededException; wait for a scan to finish
    # (ListCodeScans shows each scan's status), then retry.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateCodeScanOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCodeScanOutput#scan #scan} => Types::CodeScanSummary
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_code_scan({
    #     environment_id: "EnvironmentId", # required
    #     client_token: "ScanClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.scan.scan_run_id #=> String
    #   resp.scan.status #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING", "SUCCEEDED", "FAILED"
    #   resp.scan.origin #=> String, one of "MANUAL", "SCHEDULED"
    #   resp.scan.created_at #=> Time
    #   resp.scan.completed_at #=> Time
    #   resp.scan.failure_message #=> String
    #   resp.scan.failure_stage #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCodeScan AWS API Documentation
    #
    # @overload create_code_scan(params = {})
    # @param [Hash] params ({})
    def create_code_scan(params = {}, options = {})
      req = build_request(:create_code_scan, params)
      req.send_request(options)
    end

    # Creates the Collector for the caller's account. Provisions an AWS
    # Config service-linked recorder using the caller's federated access
    # session and begins recording infrastructure changes.
    #
    # @option params [String] :type
    #   The type.
    #
    # @option params [Types::KubernetesClusterRoleConfiguration] :kubernetes_cluster_role
    #   The kubernetes Cluster Role.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the Collector when it is created.
    #
    # @return [Types::CreateCollectorOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCollectorOutput#collector_id #collector_id} => String
    #   * {Types::CreateCollectorOutput#collector_arn #collector_arn} => String
    #   * {Types::CreateCollectorOutput#type #type} => String
    #   * {Types::CreateCollectorOutput#status #status} => String
    #   * {Types::CreateCollectorOutput#created_at #created_at} => Time
    #   * {Types::CreateCollectorOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_collector({
    #     type: "AWS_COLLECTOR", # accepts AWS_COLLECTOR
    #     kubernetes_cluster_role: {
    #       role_arn: "KubernetesClusterRoleArn", # required
    #       external_id: "KubernetesClusterExternalId",
    #     },
    #     client_token: "CollectorClientToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.collector_id #=> String
    #   resp.collector_arn #=> String
    #   resp.type #=> String, one of "AWS_COLLECTOR"
    #   resp.status #=> String, one of "ACTIVE", "PENDING_DELETION"
    #   resp.created_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCollector AWS API Documentation
    #
    # @overload create_collector(params = {})
    # @param [Hash] params ({})
    def create_collector(params = {}, options = {})
      req = build_request(:create_collector, params)
      req.send_request(options)
    end

    # Creates an environment and starts its validation and any requested
    # provisioning. Storage provisioning and dependency checks may continue
    # after the initial 201 response; use GetEnvironment to observe
    # completion.
    #
    # @option params [required, String] :name
    #   The name of the resource.
    #
    # @option params [Types::CreateEnvironmentConfiguration] :configuration
    #   The configuration.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the environment when it is created.
    #
    # @return [Types::CreateEnvironmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateEnvironmentOutput#environment_id #environment_id} => String
    #   * {Types::CreateEnvironmentOutput#environment_arn #environment_arn} => String
    #   * {Types::CreateEnvironmentOutput#status #status} => String
    #   * {Types::CreateEnvironmentOutput#created_at #created_at} => Time
    #   * {Types::CreateEnvironmentOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_environment({
    #     name: "EnvironmentName", # required
    #     configuration: {
    #       code_configuration: {
    #         source_configuration: {
    #           s3_sources: [
    #             {
    #               integration_id: "IntegrationId", # required
    #               code_prefix: "EnvironmentSourcePrefix",
    #               context_prefix: "EnvironmentSourcePrefix",
    #             },
    #           ],
    #           repository_sources: [
    #             {
    #               integration_id: "IntegrationId", # required
    #               repository: "RepositoryName", # required
    #               default_branch: "RepositoryBranch",
    #             },
    #           ],
    #         },
    #         environment_configuration: {
    #           network: {
    #             allowed_domains: ["DomainName"],
    #           },
    #           scan_frequency: "ScanFrequency",
    #           patch_creation_policy: "ENABLED", # accepts ENABLED, DISABLED
    #           focus_mode: "COMPREHENSIVE", # accepts COMPREHENSIVE, FOCUSED
    #           issue_budget: {
    #             max_issues_per_scan: 1, # required
    #           },
    #         },
    #       },
    #       pentest_configuration: {
    #         aws_resources: {
    #           vpcs: [
    #             {
    #               vpc_arn: "PentestVpcArn", # required
    #               security_group_arns: ["PentestSecurityGroupArn"], # required
    #               subnet_arns: ["PentestSubnetArn"], # required
    #             },
    #           ],
    #           log_groups: ["PentestLogGroupArn"],
    #           s3_buckets: ["PentestS3BucketArn"],
    #           secret_arns: ["PentestSecretArn"],
    #           lambda_function_arns: ["PentestLambdaFunctionArn"],
    #           iam_roles: ["PentestIamRoleArn"],
    #         },
    #         target_domain_ids: ["PentestTargetDomainId"],
    #       },
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_id #=> String
    #   resp.environment_arn #=> String
    #   resp.status #=> String, one of "ACTIVE"
    #   resp.created_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateEnvironment AWS API Documentation
    #
    # @overload create_environment(params = {})
    # @param [Hash] params ({})
    def create_environment(params = {}, options = {})
      req = build_request(:create_environment, params)
      req.send_request(options)
    end

    # Creates a new integration with an external source provider. Repeating
    # an identical request with the same clientToken returns the original
    # integrationId, integrationArn, and createdAt. Token records are
    # retained for eight hours after success or terminal failure, including
    # after the integration is deleted; replaying a deleted integration's
    # token does not recreate it. An identical request with a retained
    # terminal failure returns the recorded error.
    #
    # Reusing a token with different parameters returns ValidationException.
    # A fresh token starts a new create attempt; if the name is already
    # owned by another integration, ConflictException includes that
    # integration's identifier. An attempt still in progress may return
    # ThrottlingException with retryAfterSeconds set to 1; retry with the
    # same token and identical parameters.
    #
    # GitHub authorization codes are single use. Retry an unresolved attempt
    # with its original token and unchanged parameters first. If the service
    # reports a terminal failure, an expired attempt, or a successful token
    # exchange whose integration could not be saved, restart GitHub
    # authorization with a fresh token and authorization code. The service
    # does not checkpoint provider results for recovery by another request.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the resource.
    #
    # @option params [required, Types::ProviderConfiguration] :provider_configuration
    #   Provider-specific configuration. Exactly one union member is set.
    #
    # @option params [String] :kms_key_id
    #   Identifies a customer managed KMS key. On create, accepts a key ID,
    #   key ARN, alias name, or alias ARN. On read, the service returns the
    #   resolved key ARN.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags on a resource, as a map of tag keys to tag values. A resource
    #   carries at most 50 tags of your own, plus up to 3
    #   `aws:cloudformation:` tags when a CloudFormation stack creates it.
    #
    # @return [Types::CreateIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateIntegrationOutput#integration_id #integration_id} => String
    #   * {Types::CreateIntegrationOutput#integration_arn #integration_arn} => String
    #   * {Types::CreateIntegrationOutput#created_at #created_at} => Time
    #   * {Types::CreateIntegrationOutput#kms_key_id #kms_key_id} => String
    #   * {Types::CreateIntegrationOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_integration({
    #     client_token: "IntegrationClientToken",
    #     name: "IntegrationName", # required
    #     provider_configuration: { # required
    #       github: {
    #         authorization: {
    #           authorization_code: "AuthorizationCode", # required
    #           state: "OAuthState", # required
    #           redirect_url: "RedirectUrl",
    #         },
    #         organization_name: "GitHubOrganizationName",
    #         access_token: "GitHubAccessToken",
    #       },
    #       gitlab: {
    #         instance_url: "GitLabInstanceUrl", # required
    #         target_type: "GROUP", # required, accepts GROUP, PROJECT
    #         target_path: "GitLabTargetPath", # required
    #         access_token: "GitLabAccessToken", # required
    #       },
    #       s3: {
    #         bucket: "IntegrationS3BucketName", # required
    #         role_arn: "IntegrationS3RoleArn", # required
    #         external_id: "IntegrationS3ExternalId", # required
    #       },
    #     },
    #     kms_key_id: "KmsKeyId",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_id #=> String
    #   resp.integration_arn #=> String
    #   resp.created_at #=> Time
    #   resp.kms_key_id #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateIntegration AWS API Documentation
    #
    # @overload create_integration(params = {})
    # @param [Hash] params ({})
    def create_integration(params = {}, options = {})
      req = build_request(:create_integration, params)
      req.send_request(options)
    end

    # Evaluates one package against the service-managed malicious-package
    # baseline and the calling account's policies, and records an immutable
    # decision. Call it before installing a package to learn whether to
    # allow or deny it.
    #
    # @option params [required, String] :purl
    #   The package URL (purl) of the package version to evaluate, such as
    #   `pkg:npm/lodash@4.17.21`.
    #
    # @option params [String] :client_token
    #   Idempotency token. Generated SDKs fill it automatically. Within one
    #   hour, the same token with the same parameters returns the original
    #   decision, and the same token with different parameters returns
    #   ValidationException. Requests without a token are rejected with
    #   ValidationException.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreatePackageDecisionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePackageDecisionResponse#decision_id #decision_id} => String
    #   * {Types::CreatePackageDecisionResponse#canonical_purl #canonical_purl} => String
    #   * {Types::CreatePackageDecisionResponse#evaluated_action #evaluated_action} => String
    #   * {Types::CreatePackageDecisionResponse#enforcement_action #enforcement_action} => String
    #   * {Types::CreatePackageDecisionResponse#enforcement_mode #enforcement_mode} => String
    #   * {Types::CreatePackageDecisionResponse#reason #reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_package_decision({
    #     purl: "PackageUrl", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.decision_id #=> String
    #   resp.canonical_purl #=> String
    #   resp.evaluated_action #=> String, one of "ALLOW", "DENY"
    #   resp.enforcement_action #=> String, one of "ALLOW", "DENY"
    #   resp.enforcement_mode #=> String, one of "NONE", "AUDIT", "ENFORCE"
    #   resp.reason #=> String, one of "NO_DENY_MATCH", "MALICIOUS_PACKAGE", "POLICY_RULE_MATCHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreatePackageDecision AWS API Documentation
    #
    # @overload create_package_decision(params = {})
    # @param [Hash] params ({})
    def create_package_decision(params = {}, options = {})
      req = build_request(:create_package_decision, params)
      req.send_request(options)
    end

    # Creates a new penetration test configuration.
    #
    # @option params [required, String] :title
    #   Title of the penetration test.
    #
    # @option params [Types::PentestAssets] :assets
    #   Assets to be tested during the penetration test.
    #
    # @option params [Array<String>] :exclude_risk_types
    #   A list of risk types excluded from the pentest execution.
    #
    # @option params [String] :service_role
    #   Service role ARN for accessing customer resources.
    #
    # @option params [Types::PentestCloudWatchLog] :log_config
    #   CloudWatch log group and stream prefix where pentest execution logs
    #   are stored.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [Types::PentestNetworkTrafficConfig] :network_traffic_config
    #   Configuration for network traffic filtering.
    #
    # @option params [String] :code_remediation_strategy
    #   Strategy for code remediation on findings.
    #
    # @option params [String] :threat_modeling_strategy
    #   Strategy for threat modeling when the pentest runs.
    #
    # @option params [String] :clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #
    # @option params [Array<String>] :disable_managed_skills
    #   List of managed skills to disable for this pentest.
    #
    # @option params [Types::PentestVpcConfig] :vpc_config
    #   VPC configuration that the security testing environment accesses.
    #
    # @option params [Float] :max_task_hours
    #   Max billable agent-hours for jobs created from this pentest.
    #
    # @return [Types::CreatePentestOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePentestOutput#pentest_id #pentest_id} => String
    #   * {Types::CreatePentestOutput#title #title} => String
    #   * {Types::CreatePentestOutput#created_at #created_at} => Time
    #   * {Types::CreatePentestOutput#updated_at #updated_at} => Time
    #   * {Types::CreatePentestOutput#assets #assets} => Types::PentestAssets
    #   * {Types::CreatePentestOutput#exclude_risk_types #exclude_risk_types} => Array&lt;String&gt;
    #   * {Types::CreatePentestOutput#log_config #log_config} => Types::PentestCloudWatchLog
    #   * {Types::CreatePentestOutput#service_role #service_role} => String
    #   * {Types::CreatePentestOutput#environment_id #environment_id} => String
    #   * {Types::CreatePentestOutput#clean_up_strategy #clean_up_strategy} => String
    #   * {Types::CreatePentestOutput#max_task_hours #max_task_hours} => Float
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_pentest({
    #     title: "String", # required
    #     assets: {
    #       endpoints: [
    #         {
    #           uri: "String",
    #         },
    #       ],
    #       actors: [
    #         {
    #           identifier: "String",
    #           uris: ["String"],
    #           authentication: {
    #             provider_type: "SECRETS_MANAGER", # accepts SECRETS_MANAGER, AWS_LAMBDA, AWS_IAM_ROLE
    #             value: "SensitiveAuthenticationValue",
    #           },
    #           description: "String",
    #           enable_email_mfa: false,
    #           mfa_forwarding_address: "SensitiveEmailAddress",
    #         },
    #       ],
    #       documents: [
    #         {
    #           s3_location: "String",
    #         },
    #       ],
    #       source_code: [
    #         {
    #           s3_location: "String",
    #         },
    #       ],
    #       integrated_repositories: [
    #         {
    #           integration_id: "String", # required
    #           provider_resource_id: "PentestProviderResourceId", # required
    #           branch: "String",
    #         },
    #       ],
    #       trusted_ca_certificates: [
    #         {
    #           source: { # required
    #             inline_pem: "PentestCaCertificatePem",
    #             s3_location: "String",
    #           },
    #         },
    #       ],
    #       client_certificates: [
    #         {
    #           name: "PentestClientCertificateName", # required
    #           secret_arn: "String", # required
    #           origins: ["String"], # required
    #         },
    #       ],
    #     },
    #     exclude_risk_types: ["CROSS_SITE_SCRIPTING"], # accepts CROSS_SITE_SCRIPTING, DEFAULT_CREDENTIALS, INSECURE_DIRECT_OBJECT_REFERENCE, PRIVILEGE_ESCALATION, SERVER_SIDE_TEMPLATE_INJECTION, COMMAND_INJECTION, CODE_INJECTION, SQL_INJECTION, ARBITRARY_FILE_UPLOAD, INSECURE_DESERIALIZATION, LOCAL_FILE_INCLUSION, INFORMATION_DISCLOSURE, PATH_TRAVERSAL, SERVER_SIDE_REQUEST_FORGERY, JSON_WEB_TOKEN_VULNERABILITIES, XML_EXTERNAL_ENTITY, FILE_DELETION, OTHER, GRAPHQL_VULNERABILITIES, BUSINESS_LOGIC_VULNERABILITIES, CRYPTOGRAPHIC_VULNERABILITIES, DENIAL_OF_SERVICE, FILE_ACCESS, FILE_CREATION, DATABASE_MODIFICATION, DATABASE_ACCESS, OUTBOUND_SERVICE_REQUEST, UNKNOWN
    #     service_role: "PentestServiceRole",
    #     log_config: {
    #       log_group: "String",
    #       log_stream: "String",
    #     },
    #     environment_id: "CreatePentestInputEnvironmentIdString", # required
    #     network_traffic_config: {
    #       rules: [
    #         {
    #           effect: "ALLOW", # accepts ALLOW, DENY
    #           pattern: "String",
    #           network_traffic_rule_type: "URL", # accepts URL
    #         },
    #       ],
    #       custom_headers: [
    #         {
    #           name: "String",
    #           value: "SensitiveHeaderValue",
    #         },
    #       ],
    #     },
    #     code_remediation_strategy: "AUTOMATIC", # accepts AUTOMATIC, DISABLED
    #     threat_modeling_strategy: "DISABLED", # accepts DISABLED, ONCE, EVERY_RUN
    #     clean_up_strategy: "BEST_EFFORT_DELETE", # accepts BEST_EFFORT_DELETE, RETAIN_ALL
    #     disable_managed_skills: ["FINDING_PERSONALIZATION"], # accepts FINDING_PERSONALIZATION, LOGIN_OPTIMIZATION
    #     vpc_config: {
    #       vpc_arn: "PentestVpcConfigVpcArn",
    #       security_group_arns: ["PentestVpcConfigSecurityGroupArn"],
    #       subnet_arns: ["PentestVpcConfigSubnetArn"],
    #     },
    #     max_task_hours: 1.0,
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_id #=> String
    #   resp.title #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.assets.endpoints #=> Array
    #   resp.assets.endpoints[0].uri #=> String
    #   resp.assets.actors #=> Array
    #   resp.assets.actors[0].identifier #=> String
    #   resp.assets.actors[0].uris #=> Array
    #   resp.assets.actors[0].uris[0] #=> String
    #   resp.assets.actors[0].authentication.provider_type #=> String, one of "SECRETS_MANAGER", "AWS_LAMBDA", "AWS_IAM_ROLE"
    #   resp.assets.actors[0].authentication.value #=> String
    #   resp.assets.actors[0].description #=> String
    #   resp.assets.actors[0].enable_email_mfa #=> Boolean
    #   resp.assets.actors[0].mfa_forwarding_address #=> String
    #   resp.assets.documents #=> Array
    #   resp.assets.documents[0].s3_location #=> String
    #   resp.assets.source_code #=> Array
    #   resp.assets.source_code[0].s3_location #=> String
    #   resp.assets.integrated_repositories #=> Array
    #   resp.assets.integrated_repositories[0].integration_id #=> String
    #   resp.assets.integrated_repositories[0].provider_resource_id #=> String
    #   resp.assets.integrated_repositories[0].branch #=> String
    #   resp.assets.trusted_ca_certificates #=> Array
    #   resp.assets.trusted_ca_certificates[0].source.inline_pem #=> String
    #   resp.assets.trusted_ca_certificates[0].source.s3_location #=> String
    #   resp.assets.client_certificates #=> Array
    #   resp.assets.client_certificates[0].name #=> String
    #   resp.assets.client_certificates[0].secret_arn #=> String
    #   resp.assets.client_certificates[0].origins #=> Array
    #   resp.assets.client_certificates[0].origins[0] #=> String
    #   resp.exclude_risk_types #=> Array
    #   resp.exclude_risk_types[0] #=> String, one of "CROSS_SITE_SCRIPTING", "DEFAULT_CREDENTIALS", "INSECURE_DIRECT_OBJECT_REFERENCE", "PRIVILEGE_ESCALATION", "SERVER_SIDE_TEMPLATE_INJECTION", "COMMAND_INJECTION", "CODE_INJECTION", "SQL_INJECTION", "ARBITRARY_FILE_UPLOAD", "INSECURE_DESERIALIZATION", "LOCAL_FILE_INCLUSION", "INFORMATION_DISCLOSURE", "PATH_TRAVERSAL", "SERVER_SIDE_REQUEST_FORGERY", "JSON_WEB_TOKEN_VULNERABILITIES", "XML_EXTERNAL_ENTITY", "FILE_DELETION", "OTHER", "GRAPHQL_VULNERABILITIES", "BUSINESS_LOGIC_VULNERABILITIES", "CRYPTOGRAPHIC_VULNERABILITIES", "DENIAL_OF_SERVICE", "FILE_ACCESS", "FILE_CREATION", "DATABASE_MODIFICATION", "DATABASE_ACCESS", "OUTBOUND_SERVICE_REQUEST", "UNKNOWN"
    #   resp.log_config.log_group #=> String
    #   resp.log_config.log_stream #=> String
    #   resp.service_role #=> String
    #   resp.environment_id #=> String
    #   resp.clean_up_strategy #=> String, one of "BEST_EFFORT_DELETE", "RETAIN_ALL"
    #   resp.max_task_hours #=> Float
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreatePentest AWS API Documentation
    #
    # @overload create_pentest(params = {})
    # @param [Hash] params ({})
    def create_pentest(params = {}, options = {})
      req = build_request(:create_pentest, params)
      req.send_request(options)
    end

    # Creates a Supply Chain policy in the calling account and Region. A
    # policy holds up to five deny rules, which CreatePackageDecision
    # evaluates for every package.
    #
    # @option params [required, Types::SupplyChainPolicy] :policy
    #   The policy to create: its name, description, and rules.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the policy when it's created.
    #
    # @option params [String] :client_token
    #   Idempotency token. Generated SDKs fill it automatically. Within one
    #   hour, the same token with the same policy returns the policy it
    #   created. The same token with a different policy, or after that policy
    #   was deleted, returns ConflictException. Tags are not compared, and a
    #   repeated create leaves the policy's tags unchanged.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateSupplyChainPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSupplyChainPolicyResponse#id #id} => String
    #   * {Types::CreateSupplyChainPolicyResponse#arn #arn} => String
    #   * {Types::CreateSupplyChainPolicyResponse#policy #policy} => Types::SupplyChainPolicy
    #   * {Types::CreateSupplyChainPolicyResponse#created_at #created_at} => Time
    #   * {Types::CreateSupplyChainPolicyResponse#updated_at #updated_at} => Time
    #   * {Types::CreateSupplyChainPolicyResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_supply_chain_policy({
    #     policy: { # required
    #       name: "PolicyName", # required
    #       description: "PolicyDescription",
    #       rules: [ # required
    #         {
    #           rule_id: "RuleId", # required
    #           enforcement_mode: "AUDIT", # required, accepts AUDIT, ENFORCE
    #           deny_when: { # required
    #             all_of: [ # required
    #               {
    #                 signal: "PACKAGE_IDENTITY", # required, accepts PACKAGE_IDENTITY, INSPECTOR_SEVERITY, KEV, MALICIOUS
    #                 operator: "MATCHES", # required, accepts MATCHES, AT_LEAST, EQUALS, NOT_EQUALS, IN, PRESENT
    #                 value: {
    #                   package_identity: {
    #                     ecosystem: "Ecosystem", # required
    #                     name: "PackageName", # required
    #                     version: "PackageVersion",
    #                     version_range: "PackageVersionRange",
    #                   },
    #                   severity: "LOW", # accepts LOW, MEDIUM, HIGH, CRITICAL, UNTRIAGED
    #                   string_value: "ConditionScalar",
    #                   string_set: ["ConditionScalar"],
    #                 },
    #               },
    #             ],
    #           },
    #         },
    #       ],
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.policy.name #=> String
    #   resp.policy.description #=> String
    #   resp.policy.rules #=> Array
    #   resp.policy.rules[0].rule_id #=> String
    #   resp.policy.rules[0].enforcement_mode #=> String, one of "AUDIT", "ENFORCE"
    #   resp.policy.rules[0].deny_when.all_of #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].signal #=> String, one of "PACKAGE_IDENTITY", "INSPECTOR_SEVERITY", "KEV", "MALICIOUS"
    #   resp.policy.rules[0].deny_when.all_of[0].operator #=> String, one of "MATCHES", "AT_LEAST", "EQUALS", "NOT_EQUALS", "IN", "PRESENT"
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.ecosystem #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.name #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version_range #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.severity #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL", "UNTRIAGED"
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_value #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set[0] #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateSupplyChainPolicy AWS API Documentation
    #
    # @overload create_supply_chain_policy(params = {})
    # @param [Hash] params ({})
    def create_supply_chain_policy(params = {}, options = {})
      req = build_request(:create_supply_chain_policy, params)
      req.send_request(options)
    end

    # Creates a policy exception that suppresses specific rules of one
    # policy, customer-managed or service-managed, for packages that match a
    # package identity, until the exception expires. An exception never
    # produces an allow decision on its own.
    #
    # @option params [required, Types::SupplyChainPolicyException] :exception
    #   The exception to create: the policy and rules it suppresses, the
    #   package it applies to, a justification, and an expiry time.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the policy exception when it's created.
    #
    # @option params [String] :client_token
    #   Idempotency token. Generated SDKs fill it automatically. Within one
    #   hour, the same token with the same exception returns the exception it
    #   created. The same token with a different exception, or after that
    #   exception was deleted, returns ConflictException. Tags are not
    #   compared, and a repeated create leaves the exception's tags
    #   unchanged.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateSupplyChainPolicyExceptionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSupplyChainPolicyExceptionResponse#id #id} => String
    #   * {Types::CreateSupplyChainPolicyExceptionResponse#arn #arn} => String
    #   * {Types::CreateSupplyChainPolicyExceptionResponse#exception #exception} => Types::SupplyChainPolicyException
    #   * {Types::CreateSupplyChainPolicyExceptionResponse#status #status} => String
    #   * {Types::CreateSupplyChainPolicyExceptionResponse#created_at #created_at} => Time
    #   * {Types::CreateSupplyChainPolicyExceptionResponse#updated_at #updated_at} => Time
    #   * {Types::CreateSupplyChainPolicyExceptionResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_supply_chain_policy_exception({
    #     exception: { # required
    #       name: "ExceptionName", # required
    #       policy_arn: "PolicyReferenceArn", # required
    #       rule_ids: ["RuleId"], # required
    #       package: { # required
    #         ecosystem: "Ecosystem", # required
    #         name: "PackageName", # required
    #         version: "PackageVersion",
    #         version_range: "PackageVersionRange",
    #       },
    #       justification: "Justification", # required
    #       expires_at: Time.now, # required
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.exception.name #=> String
    #   resp.exception.policy_arn #=> String
    #   resp.exception.rule_ids #=> Array
    #   resp.exception.rule_ids[0] #=> String
    #   resp.exception.package.ecosystem #=> String
    #   resp.exception.package.name #=> String
    #   resp.exception.package.version #=> String
    #   resp.exception.package.version_range #=> String
    #   resp.exception.justification #=> String
    #   resp.exception.expires_at #=> Time
    #   resp.status #=> String, one of "ACTIVE", "EXPIRED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateSupplyChainPolicyException AWS API Documentation
    #
    # @overload create_supply_chain_policy_exception(params = {})
    # @param [Hash] params ({})
    def create_supply_chain_policy_exception(params = {}, options = {})
      req = build_request(:create_supply_chain_policy_exception, params)
      req.send_request(options)
    end

    # Creates a target domain.
    #
    # @option params [required, String] :target_domain_name
    #   Domain name of the target domain.
    #
    # @option params [required, String] :verification_method
    #   Verification method for the target domain.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the target domain when it's created.
    #
    # @return [Types::CreateTargetDomainOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTargetDomainOutput#target_domain_id #target_domain_id} => String
    #   * {Types::CreateTargetDomainOutput#domain_name #domain_name} => String
    #   * {Types::CreateTargetDomainOutput#verification_status #verification_status} => String
    #   * {Types::CreateTargetDomainOutput#verification_status_reason #verification_status_reason} => String
    #   * {Types::CreateTargetDomainOutput#verification_details #verification_details} => Types::TargetDomainVerificationDetails
    #   * {Types::CreateTargetDomainOutput#created_at #created_at} => Time
    #   * {Types::CreateTargetDomainOutput#verified_at #verified_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_target_domain({
    #     target_domain_name: "String", # required
    #     verification_method: "DNS_TXT", # required, accepts DNS_TXT, HTTP_ROUTE, PRIVATE_VPC
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.target_domain_id #=> String
    #   resp.domain_name #=> String
    #   resp.verification_status #=> String, one of "PENDING", "VERIFIED", "FAILED", "UNREACHABLE"
    #   resp.verification_status_reason #=> String
    #   resp.verification_details.method #=> String, one of "DNS_TXT", "HTTP_ROUTE", "PRIVATE_VPC"
    #   resp.verification_details.dns_txt.token #=> String
    #   resp.verification_details.dns_txt.dns_record_name #=> String
    #   resp.verification_details.dns_txt.dns_record_type #=> String, one of "TXT"
    #   resp.verification_details.http_route.token #=> String
    #   resp.verification_details.http_route.route_path #=> String
    #   resp.created_at #=> Time
    #   resp.verified_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateTargetDomain AWS API Documentation
    #
    # @overload create_target_domain(params = {})
    # @param [Hash] params ({})
    def create_target_domain(params = {}, options = {})
      req = build_request(:create_target_domain, params)
      req.send_request(options)
    end

    # Deletes the Collector for the caller's account. The Collector first
    # enters PENDING\_DELETION, then the service removes its schedule, AWS
    # Config service-linked recorder, versioned S3 bucket, KMS key, and
    # persisted record.
    #
    # @option params [required, String] :collector_id
    #   The identifier of the collector.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_collector({
    #     collector_id: "CollectorId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteCollector AWS API Documentation
    #
    # @overload delete_collector(params = {})
    # @param [Hash] params ({})
    def delete_collector(params = {}, options = {})
      req = build_request(:delete_collector, params)
      req.send_request(options)
    end

    # Deletes an environment and its associated resources.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_environment({
    #     environment_id: "EnvironmentId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteEnvironment AWS API Documentation
    #
    # @overload delete_environment(params = {})
    # @param [Hash] params ({})
    def delete_environment(params = {}, options = {})
      req = build_request(:delete_environment, params)
      req.send_request(options)
    end

    # Deletes an integration and releases its name and account quota. Its
    # retained CreateIntegration token receipt can still replay the original
    # result without recreating the integration. Shared provider
    # registrations are retained: deleting one integration does not remove
    # provider access used by another integration. A fresh GitHub
    # CreateIntegration attempt requires a fresh OAuth authorization code
    # and a new clientToken.
    #
    # @option params [required, String] :integration_id
    #   The identifier of the integration.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_integration({
    #     integration_id: "IntegrationId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteIntegration AWS API Documentation
    #
    # @overload delete_integration(params = {})
    # @param [Hash] params ({})
    def delete_integration(params = {}, options = {})
      req = build_request(:delete_integration, params)
      req.send_request(options)
    end

    # Deletes a policy and every policy exception that references it.
    #
    # @option params [required, String] :id
    #   The ID of the policy to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_supply_chain_policy({
    #     id: "PolicyId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteSupplyChainPolicy AWS API Documentation
    #
    # @overload delete_supply_chain_policy(params = {})
    # @param [Hash] params ({})
    def delete_supply_chain_policy(params = {}, options = {})
      req = build_request(:delete_supply_chain_policy, params)
      req.send_request(options)
    end

    # Deletes a policy exception. Subsequent decisions no longer consider
    # this exception.
    #
    # @option params [required, String] :id
    #   The ID of the policy exception to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_supply_chain_policy_exception({
    #     id: "PolicyExceptionId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteSupplyChainPolicyException AWS API Documentation
    #
    # @overload delete_supply_chain_policy_exception(params = {})
    # @param [Hash] params ({})
    def delete_supply_chain_policy_exception(params = {}, options = {})
      req = build_request(:delete_supply_chain_policy_exception, params)
      req.send_request(options)
    end

    # Deletes a target domain record.
    #
    # @option params [required, String] :target_domain_id
    #   Unique identifier of the target domain to delete.
    #
    # @return [Types::DeleteTargetDomainOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteTargetDomainOutput#target_domain_id #target_domain_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_target_domain({
    #     target_domain_id: "TargetDomainId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.target_domain_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteTargetDomain AWS API Documentation
    #
    # @overload delete_target_domain(params = {})
    # @param [Hash] params ({})
    def delete_target_domain(params = {}, options = {})
      req = build_request(:delete_target_domain, params)
      req.send_request(options)
    end

    # Removes one Collector association from this Environment, preserving
    # its other associations. The stored Collector data-access role is
    # cleared when no Collector associations remain. The Environment owner
    # must have permission to disassociate. A current Collector access grant
    # is not required, and the Collector does not need to remain active or
    # present, so stale or revoked associations can be cleaned up.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [required, String] :collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_collector({
    #     environment_id: "EnvironmentId", # required
    #     collector_arn: "AssociationCollectorArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DisassociateCollector AWS API Documentation
    #
    # @overload disassociate_collector(params = {})
    # @param [Hash] params ({})
    def disassociate_collector(params = {}, options = {})
      req = build_request(:disassociate_collector, params)
      req.send_request(options)
    end

    # Retrieves the current state and details of a finding.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [required, String] :finding_id
    #   The identifier of the finding.
    #
    # @return [Types::GetCodeFindingOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCodeFindingOutput#type #type} => String
    #   * {Types::GetCodeFindingOutput#title #title} => String
    #   * {Types::GetCodeFindingOutput#severity #severity} => String
    #   * {Types::GetCodeFindingOutput#summary #summary} => String
    #   * {Types::GetCodeFindingOutput#detailed_description #detailed_description} => String
    #   * {Types::GetCodeFindingOutput#category #category} => String
    #   * {Types::GetCodeFindingOutput#sub_category #sub_category} => String
    #   * {Types::GetCodeFindingOutput#cwe_ids #cwe_ids} => Array&lt;String&gt;
    #   * {Types::GetCodeFindingOutput#owasp_category #owasp_category} => String
    #   * {Types::GetCodeFindingOutput#mitigation #mitigation} => String
    #   * {Types::GetCodeFindingOutput#file_path #file_path} => String
    #   * {Types::GetCodeFindingOutput#line_number #line_number} => Integer
    #   * {Types::GetCodeFindingOutput#cve_id #cve_id} => String
    #   * {Types::GetCodeFindingOutput#cvss_base_score #cvss_base_score} => Float
    #   * {Types::GetCodeFindingOutput#affected_packages #affected_packages} => Array&lt;Types::AffectedPackage&gt;
    #   * {Types::GetCodeFindingOutput#vulnerable_code #vulnerable_code} => String
    #   * {Types::GetCodeFindingOutput#relevant_inputs #relevant_inputs} => Array&lt;String&gt;
    #   * {Types::GetCodeFindingOutput#steps_to_reproduce #steps_to_reproduce} => Array&lt;String&gt;
    #   * {Types::GetCodeFindingOutput#validation #validation} => Types::FindingValidation
    #   * {Types::GetCodeFindingOutput#end_line #end_line} => Integer
    #   * {Types::GetCodeFindingOutput#mitre_techniques #mitre_techniques} => Array&lt;String&gt;
    #   * {Types::GetCodeFindingOutput#remediation_references #remediation_references} => Array&lt;String&gt;
    #   * {Types::GetCodeFindingOutput#ocsf_class #ocsf_class} => String
    #   * {Types::GetCodeFindingOutput#ocsf_schema_version #ocsf_schema_version} => String
    #   * {Types::GetCodeFindingOutput#product_name #product_name} => String
    #   * {Types::GetCodeFindingOutput#product_vendor_name #product_vendor_name} => String
    #   * {Types::GetCodeFindingOutput#product_version #product_version} => String
    #   * {Types::GetCodeFindingOutput#source_status #source_status} => String
    #   * {Types::GetCodeFindingOutput#source_status_id #source_status_id} => Integer
    #   * {Types::GetCodeFindingOutput#first_seen_at #first_seen_at} => Time
    #   * {Types::GetCodeFindingOutput#finding_types #finding_types} => Array&lt;String&gt;
    #   * {Types::GetCodeFindingOutput#vulnerabilities #vulnerabilities} => Array&lt;Types::FindingVulnerability&gt;
    #   * {Types::GetCodeFindingOutput#resources #resources} => Array&lt;Types::FindingResource&gt;
    #   * {Types::GetCodeFindingOutput#posture #posture} => Types::FindingPosture
    #   * {Types::GetCodeFindingOutput#finding_id #finding_id} => String
    #   * {Types::GetCodeFindingOutput#finding_arn #finding_arn} => String
    #   * {Types::GetCodeFindingOutput#environment_id #environment_id} => String
    #   * {Types::GetCodeFindingOutput#source #source} => String
    #   * {Types::GetCodeFindingOutput#source_finding_id #source_finding_id} => String
    #   * {Types::GetCodeFindingOutput#reported_at #reported_at} => Time
    #   * {Types::GetCodeFindingOutput#status #status} => String
    #   * {Types::GetCodeFindingOutput#status_updated_at #status_updated_at} => Time
    #   * {Types::GetCodeFindingOutput#created_at #created_at} => Time
    #   * {Types::GetCodeFindingOutput#scan_run_id #scan_run_id} => String
    #   * {Types::GetCodeFindingOutput#status_message #status_message} => String
    #   * {Types::GetCodeFindingOutput#discard_reason #discard_reason} => String
    #   * {Types::GetCodeFindingOutput#discard_reasoning #discard_reasoning} => String
    #   * {Types::GetCodeFindingOutput#duplicate_of_issue_id #duplicate_of_issue_id} => String
    #   * {Types::GetCodeFindingOutput#created_issue_id #created_issue_id} => String
    #   * {Types::GetCodeFindingOutput#completed_at #completed_at} => Time
    #   * {Types::GetCodeFindingOutput#source_repository #source_repository} => Types::CodeSourceRepository
    #   * {Types::GetCodeFindingOutput#not_pursued_reason #not_pursued_reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_code_finding({
    #     environment_id: "EnvironmentId", # required
    #     finding_id: "FindingId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.type #=> String, one of "CONTINUUM_CODE_VULN", "CUSTOMER_CODE_VULN"
    #   resp.title #=> String
    #   resp.severity #=> String, one of "UNKNOWN", "INFORMATIONAL", "LOW", "MEDIUM", "HIGH", "CRITICAL", "FATAL", "OTHER"
    #   resp.summary #=> String
    #   resp.detailed_description #=> String
    #   resp.category #=> String
    #   resp.sub_category #=> String
    #   resp.cwe_ids #=> Array
    #   resp.cwe_ids[0] #=> String
    #   resp.owasp_category #=> String
    #   resp.mitigation #=> String
    #   resp.file_path #=> String
    #   resp.line_number #=> Integer
    #   resp.cve_id #=> String
    #   resp.cvss_base_score #=> Float
    #   resp.affected_packages #=> Array
    #   resp.affected_packages[0].name #=> String
    #   resp.affected_packages[0].version #=> String
    #   resp.affected_packages[0].fixed_in_version #=> String
    #   resp.affected_packages[0].package_manager #=> String
    #   resp.vulnerable_code #=> String
    #   resp.relevant_inputs #=> Array
    #   resp.relevant_inputs[0] #=> String
    #   resp.steps_to_reproduce #=> Array
    #   resp.steps_to_reproduce[0] #=> String
    #   resp.validation.verdict #=> String, one of "TRUE_POSITIVE", "FALSE_POSITIVE", "BENIGN_TRUE_POSITIVE", "NEEDS_REVIEW"
    #   resp.validation.blocking_reason #=> String, one of "UNREACHABLE", "PROTECTED", "MISCLASSIFIED", "EXCLUDED", "NOT_FEASIBLE", "RISK_MITIGATED", "NONE"
    #   resp.validation.confidence #=> Float
    #   resp.validation.rationale #=> String
    #   resp.validation.severity_adjustment #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "INFORMATIONAL", "UNCHANGED"
    #   resp.validation.mitigating_controls #=> Array
    #   resp.validation.mitigating_controls[0] #=> String
    #   resp.validation.preconditions #=> Array
    #   resp.validation.preconditions[0] #=> String
    #   resp.validation.evidence #=> Array
    #   resp.validation.evidence[0].file #=> String
    #   resp.validation.evidence[0].line #=> Integer
    #   resp.validation.evidence[0].snippet #=> String
    #   resp.end_line #=> Integer
    #   resp.mitre_techniques #=> Array
    #   resp.mitre_techniques[0] #=> String
    #   resp.remediation_references #=> Array
    #   resp.remediation_references[0] #=> String
    #   resp.ocsf_class #=> String, one of "VULNERABILITY_FINDING", "APPLICATION_SECURITY_POSTURE_FINDING"
    #   resp.ocsf_schema_version #=> String
    #   resp.product_name #=> String
    #   resp.product_vendor_name #=> String
    #   resp.product_version #=> String
    #   resp.source_status #=> String
    #   resp.source_status_id #=> Integer
    #   resp.first_seen_at #=> Time
    #   resp.finding_types #=> Array
    #   resp.finding_types[0] #=> String
    #   resp.vulnerabilities #=> Array
    #   resp.vulnerabilities[0].title #=> String
    #   resp.vulnerabilities[0].description #=> String
    #   resp.vulnerabilities[0].cwe_id #=> String
    #   resp.vulnerabilities[0].cwe_caption #=> String
    #   resp.vulnerabilities[0].additional_cwe_ids #=> Array
    #   resp.vulnerabilities[0].additional_cwe_ids[0] #=> String
    #   resp.vulnerabilities[0].cve_id #=> String
    #   resp.vulnerabilities[0].cvss_base_score #=> Float
    #   resp.vulnerabilities[0].fix_coverage #=> String
    #   resp.vulnerabilities[0].fix_coverage_id #=> Integer
    #   resp.vulnerabilities[0].locations #=> Array
    #   resp.vulnerabilities[0].locations[0].file_path #=> String
    #   resp.vulnerabilities[0].locations[0].start_line #=> Integer
    #   resp.vulnerabilities[0].locations[0].end_line #=> Integer
    #   resp.vulnerabilities[0].remediation #=> String
    #   resp.vulnerabilities[0].remediation_references #=> Array
    #   resp.vulnerabilities[0].remediation_references[0] #=> String
    #   resp.vulnerabilities[0].code #=> String
    #   resp.vulnerabilities[0].details #=> String
    #   resp.vulnerabilities[0].affected_packages #=> Array
    #   resp.vulnerabilities[0].affected_packages[0].name #=> String
    #   resp.vulnerabilities[0].affected_packages[0].version #=> String
    #   resp.vulnerabilities[0].affected_packages[0].fixed_in_version #=> String
    #   resp.vulnerabilities[0].affected_packages[0].package_manager #=> String
    #   resp.resources #=> Array
    #   resp.resources[0].uid #=> String
    #   resp.resources[0].name #=> String
    #   resp.resources[0].type #=> String
    #   resp.resources[0].region #=> String
    #   resp.posture.application #=> String
    #   resp.posture.application_uid #=> String
    #   resp.posture.application_version #=> String
    #   resp.posture.control #=> String
    #   resp.posture.description #=> String
    #   resp.posture.standards #=> Array
    #   resp.posture.standards[0] #=> String
    #   resp.posture.requirements #=> Array
    #   resp.posture.requirements[0] #=> String
    #   resp.posture.checks #=> Array
    #   resp.posture.checks[0].uid #=> String
    #   resp.posture.checks[0].name #=> String
    #   resp.posture.checks[0].description #=> String
    #   resp.posture.status #=> String
    #   resp.posture.status_id #=> Integer
    #   resp.posture.remediation #=> String
    #   resp.posture.remediation_references #=> Array
    #   resp.posture.remediation_references[0] #=> String
    #   resp.finding_id #=> String
    #   resp.finding_arn #=> String
    #   resp.environment_id #=> String
    #   resp.source #=> String
    #   resp.source_finding_id #=> String
    #   resp.reported_at #=> Time
    #   resp.status #=> String, one of "SUBMITTED", "VALIDATING", "CONFIRMED", "DISCARDED", "NOT_PURSUED"
    #   resp.status_updated_at #=> Time
    #   resp.created_at #=> Time
    #   resp.scan_run_id #=> String
    #   resp.status_message #=> String
    #   resp.discard_reason #=> String, one of "SCANNER_VALIDATED_FALSE_POSITIVE", "SCANNER_NEEDS_REVIEW", "FALSE_POSITIVE_VALIDATED_AGAINST_CONTEXT", "DUPLICATE_OF_OPEN_ISSUE", "DUPLICATE_OF_CLOSED_ISSUE", "COMPENSATING_CONTROL_PRESENT", "OUT_OF_SCOPE", "INSUFFICIENT_EVIDENCE", "PROCESSING_FAILED", "SOURCE_REPO_NOT_FOUND"
    #   resp.discard_reasoning #=> String
    #   resp.duplicate_of_issue_id #=> String
    #   resp.created_issue_id #=> String
    #   resp.completed_at #=> Time
    #   resp.source_repository.integration_id #=> String
    #   resp.source_repository.provider #=> String, one of "GITHUB", "GITLAB", "S3"
    #   resp.source_repository.repository #=> String
    #   resp.source_repository.workspace_name #=> String
    #   resp.source_repository.commit_sha #=> String
    #   resp.source_repository.branch #=> String
    #   resp.not_pursued_reason #=> String, one of "FOCUS_MODE", "ISSUE_BUDGET"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeFinding AWS API Documentation
    #
    # @overload get_code_finding(params = {})
    # @param [Hash] params ({})
    def get_code_finding(params = {}, options = {})
      req = build_request(:get_code_finding, params)
      req.send_request(options)
    end

    # Retrieves the current state and details of an issue.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [required, String] :issue_id
    #   The identifier of the issue.
    #
    # @return [Types::GetCodeIssueOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCodeIssueOutput#source_repository #source_repository} => Types::CodeSourceRepository
    #   * {Types::GetCodeIssueOutput#issue_id #issue_id} => String
    #   * {Types::GetCodeIssueOutput#issue_arn #issue_arn} => String
    #   * {Types::GetCodeIssueOutput#name #name} => String
    #   * {Types::GetCodeIssueOutput#synopsis #synopsis} => String
    #   * {Types::GetCodeIssueOutput#severity #severity} => String
    #   * {Types::GetCodeIssueOutput#confidence #confidence} => Integer
    #   * {Types::GetCodeIssueOutput#severity_reasoning #severity_reasoning} => String
    #   * {Types::GetCodeIssueOutput#summary #summary} => String
    #   * {Types::GetCodeIssueOutput#finding_ids #finding_ids} => Array&lt;String&gt;
    #   * {Types::GetCodeIssueOutput#status #status} => String
    #   * {Types::GetCodeIssueOutput#phase #phase} => String
    #   * {Types::GetCodeIssueOutput#status_reason #status_reason} => String
    #   * {Types::GetCodeIssueOutput#status_message #status_message} => String
    #   * {Types::GetCodeIssueOutput#status_updated_at #status_updated_at} => Time
    #   * {Types::GetCodeIssueOutput#created_at #created_at} => Time
    #   * {Types::GetCodeIssueOutput#updated_at #updated_at} => Time
    #   * {Types::GetCodeIssueOutput#evidence_availability #evidence_availability} => String
    #   * {Types::GetCodeIssueOutput#patch_delivery #patch_delivery} => Types::IssuePatchDelivery
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_code_issue({
    #     environment_id: "EnvironmentId", # required
    #     issue_id: "IssueId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_repository.integration_id #=> String
    #   resp.source_repository.provider #=> String, one of "GITHUB", "GITLAB", "S3"
    #   resp.source_repository.repository #=> String
    #   resp.source_repository.workspace_name #=> String
    #   resp.source_repository.commit_sha #=> String
    #   resp.source_repository.branch #=> String
    #   resp.issue_id #=> String
    #   resp.issue_arn #=> String
    #   resp.name #=> String
    #   resp.synopsis #=> String
    #   resp.severity #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL"
    #   resp.confidence #=> Integer
    #   resp.severity_reasoning #=> String
    #   resp.summary #=> String
    #   resp.finding_ids #=> Array
    #   resp.finding_ids[0] #=> String
    #   resp.status #=> String, one of "CREATED", "IN_PROGRESS", "COMPLETED", "FAILED"
    #   resp.phase #=> String, one of "VALIDATION", "PRIORITIZATION", "REMEDIATION"
    #   resp.status_reason #=> String, one of "INTERNAL_ERROR", "REMEDIATION_FAILED"
    #   resp.status_message #=> String
    #   resp.status_updated_at #=> Time
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.evidence_availability #=> String, one of "NONE", "AVAILABLE"
    #   resp.patch_delivery.status #=> String, one of "PENDING", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.patch_delivery.patch_count #=> Integer
    #   resp.patch_delivery.succeeded_count #=> Integer
    #   resp.patch_delivery.failed_count #=> Integer
    #   resp.patch_delivery.failure_reasons #=> Array
    #   resp.patch_delivery.failure_reasons[0] #=> String, one of "ARTIFACT_READ_FAILED", "ARTIFACT_SOURCE_MISMATCH", "ARTIFACT_SOURCE_MISSING", "BUILD_NOT_FOUND", "BUILD_READ_FAILED", "BUILD_RESULT_SCOPE_MISMATCH", "DELIVERY_NOT_CONFIGURED", "DELIVERY_SOURCE_KIND_CHANGED", "DUPLICATE_LOGICAL_REPOSITORY", "DUPLICATE_OR_INVALID_REPOSITORY", "ENVIRONMENT_DELETED", "ENVIRONMENT_NOT_ACTIVE", "ENVIRONMENT_NOT_FOUND", "ENVIRONMENT_READ_FAILED", "S3_ACCESS_DENIED", "S3_SOURCE_PREFIX_OVERLAP", "SOURCE_INTEGRATION_UNRESOLVED", "SOURCE_INTEGRATION_READ_FAILED", "SOURCE_INTEGRATION_INVALID", "SOURCE_INTEGRATION_CHANGED", "EXPORT_CREDENTIALS_MISSING", "EXPORT_CREDENTIAL_EXPIRY_INVALID", "EXPORT_DESTINATION_INVALID", "EXPORT_EXISTING_OBJECT_MISMATCH", "EXPORT_PUT_FAILED", "EXPORT_RECONCILIATION_READ_FAILED", "EXPORT_ROLE_ASSUMPTION_FAILED", "GITHUB_ACCESS_DENIED", "GITHUB_BASE_NOT_FOUND", "GITHUB_BRANCH_CONFLICT", "GITHUB_NOT_FOUND", "GITHUB_RATE_LIMITED", "GITHUB_REPOSITORY_CHANGED", "GITHUB_REPOSITORY_NOT_FOUND", "GITHUB_REQUEST_FAILED", "GITHUB_REQUEST_REJECTED", "GITHUB_RESPONSE_INVALID", "GREEN_ATTEMPT_NOT_SUCCESSFUL", "GREEN_COMPLETION_NOT_OBSERVED", "PATCH_NOT_SELECTED", "INCOMPLETE_SOURCE_REFERENCE", "INVALID_ARCHIVE_DIGEST", "INVALID_ARTIFACT_SOURCE", "INVALID_COMPLETED_MANIFEST", "INVALID_EXPORT_RECEIPT", "INVALID_GITHUB_PROVENANCE", "INVALID_S3_DESTINATION", "INVALID_SERVICE_RECEIPT", "INVALID_SOURCE_INVENTORY", "INVALID_SOURCE_MANIFEST", "INVALID_SOURCE_REFERENCE", "ISSUE_INTEGRITY_FAILURE", "ISSUE_NOT_FOUND", "MANIFEST_INVENTORY_MISMATCH", "MANIFEST_PROVENANCE_CHANGED", "MANIFEST_REPOSITORY_SET_MISMATCH", "MANIFEST_SCOPE_OR_VERSION_MISMATCH", "MISSING_BUILD_RESULT", "MISSING_COMPLETED_MANIFEST", "MISSING_RESULT_DIGEST", "MISSING_SOURCE_MANIFEST", "MISSING_SOURCE_TARGET", "PATCH_NOT_APPLICABLE", "PATCH_STORAGE_IDENTITY_MISSING", "PATCH_UNSUPPORTED", "PUBLICATION_OUTCOME_UNKNOWN_AFTER_RETRY_LIMIT", "PUBLISHER_DEADLINE_EXCEEDED", "RESULT_COMPLETED_MANIFEST_MISMATCH", "RESULT_SOURCE_BINDING_MISMATCH", "SERVICE_COPY_DIGEST_MISMATCH", "SERVICE_OBJECT_READ_FAILED", "SERVICE_OBJECT_TOO_LARGE", "SERVICE_RECEIPT_OUTSIDE_ISSUE", "SOURCE_OBJECT_DIGEST_MISMATCH", "SOURCE_REFERENCE_OUTSIDE_BUILD", "SOURCE_TARGET_BUILD_MISMATCH", "UNKNOWN_REPOSITORY", "UNKNOWN_SOURCE_PROVIDER", "UNSUPPORTED_ENVIRONMENT_SCHEMA", "github_destination_not_enabled", "patch_creation_policy_disabled", "GITHUB_ACCESS_LOST", "GITHUB_INSTALLATION_NOT_FOUND", "GITLAB_ACCESS_DENIED", "GITLAB_BASE_NOT_FOUND", "GITLAB_BRANCH_CONFLICT", "GITLAB_BRANCH_PROTECTED", "GITLAB_NOT_FOUND", "GITLAB_PROJECT_CHANGED", "GITLAB_PROJECT_NOT_FOUND", "GITLAB_RATE_LIMITED", "GITLAB_REQUEST_FAILED", "GITLAB_REQUEST_REJECTED", "GITLAB_RESPONSE_INVALID", "INVALID_GITLAB_PROVENANCE", "gitlab_destination_not_enabled", "GITHUB_BRANCH_CREATION_REFUSED"
    #   resp.patch_delivery.skipped_reasons #=> Array
    #   resp.patch_delivery.skipped_reasons[0] #=> String, one of "ARTIFACT_READ_FAILED", "ARTIFACT_SOURCE_MISMATCH", "ARTIFACT_SOURCE_MISSING", "BUILD_NOT_FOUND", "BUILD_READ_FAILED", "BUILD_RESULT_SCOPE_MISMATCH", "DELIVERY_NOT_CONFIGURED", "DELIVERY_SOURCE_KIND_CHANGED", "DUPLICATE_LOGICAL_REPOSITORY", "DUPLICATE_OR_INVALID_REPOSITORY", "ENVIRONMENT_DELETED", "ENVIRONMENT_NOT_ACTIVE", "ENVIRONMENT_NOT_FOUND", "ENVIRONMENT_READ_FAILED", "S3_ACCESS_DENIED", "S3_SOURCE_PREFIX_OVERLAP", "SOURCE_INTEGRATION_UNRESOLVED", "SOURCE_INTEGRATION_READ_FAILED", "SOURCE_INTEGRATION_INVALID", "SOURCE_INTEGRATION_CHANGED", "EXPORT_CREDENTIALS_MISSING", "EXPORT_CREDENTIAL_EXPIRY_INVALID", "EXPORT_DESTINATION_INVALID", "EXPORT_EXISTING_OBJECT_MISMATCH", "EXPORT_PUT_FAILED", "EXPORT_RECONCILIATION_READ_FAILED", "EXPORT_ROLE_ASSUMPTION_FAILED", "GITHUB_ACCESS_DENIED", "GITHUB_BASE_NOT_FOUND", "GITHUB_BRANCH_CONFLICT", "GITHUB_NOT_FOUND", "GITHUB_RATE_LIMITED", "GITHUB_REPOSITORY_CHANGED", "GITHUB_REPOSITORY_NOT_FOUND", "GITHUB_REQUEST_FAILED", "GITHUB_REQUEST_REJECTED", "GITHUB_RESPONSE_INVALID", "GREEN_ATTEMPT_NOT_SUCCESSFUL", "GREEN_COMPLETION_NOT_OBSERVED", "PATCH_NOT_SELECTED", "INCOMPLETE_SOURCE_REFERENCE", "INVALID_ARCHIVE_DIGEST", "INVALID_ARTIFACT_SOURCE", "INVALID_COMPLETED_MANIFEST", "INVALID_EXPORT_RECEIPT", "INVALID_GITHUB_PROVENANCE", "INVALID_S3_DESTINATION", "INVALID_SERVICE_RECEIPT", "INVALID_SOURCE_INVENTORY", "INVALID_SOURCE_MANIFEST", "INVALID_SOURCE_REFERENCE", "ISSUE_INTEGRITY_FAILURE", "ISSUE_NOT_FOUND", "MANIFEST_INVENTORY_MISMATCH", "MANIFEST_PROVENANCE_CHANGED", "MANIFEST_REPOSITORY_SET_MISMATCH", "MANIFEST_SCOPE_OR_VERSION_MISMATCH", "MISSING_BUILD_RESULT", "MISSING_COMPLETED_MANIFEST", "MISSING_RESULT_DIGEST", "MISSING_SOURCE_MANIFEST", "MISSING_SOURCE_TARGET", "PATCH_NOT_APPLICABLE", "PATCH_STORAGE_IDENTITY_MISSING", "PATCH_UNSUPPORTED", "PUBLICATION_OUTCOME_UNKNOWN_AFTER_RETRY_LIMIT", "PUBLISHER_DEADLINE_EXCEEDED", "RESULT_COMPLETED_MANIFEST_MISMATCH", "RESULT_SOURCE_BINDING_MISMATCH", "SERVICE_COPY_DIGEST_MISMATCH", "SERVICE_OBJECT_READ_FAILED", "SERVICE_OBJECT_TOO_LARGE", "SERVICE_RECEIPT_OUTSIDE_ISSUE", "SOURCE_OBJECT_DIGEST_MISMATCH", "SOURCE_REFERENCE_OUTSIDE_BUILD", "SOURCE_TARGET_BUILD_MISMATCH", "UNKNOWN_REPOSITORY", "UNKNOWN_SOURCE_PROVIDER", "UNSUPPORTED_ENVIRONMENT_SCHEMA", "github_destination_not_enabled", "patch_creation_policy_disabled", "GITHUB_ACCESS_LOST", "GITHUB_INSTALLATION_NOT_FOUND", "GITLAB_ACCESS_DENIED", "GITLAB_BASE_NOT_FOUND", "GITLAB_BRANCH_CONFLICT", "GITLAB_BRANCH_PROTECTED", "GITLAB_NOT_FOUND", "GITLAB_PROJECT_CHANGED", "GITLAB_PROJECT_NOT_FOUND", "GITLAB_RATE_LIMITED", "GITLAB_REQUEST_FAILED", "GITLAB_REQUEST_REJECTED", "GITLAB_RESPONSE_INVALID", "INVALID_GITLAB_PROVENANCE", "gitlab_destination_not_enabled", "GITHUB_BRANCH_CREATION_REFUSED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeIssue AWS API Documentation
    #
    # @overload get_code_issue(params = {})
    # @param [Hash] params ({})
    def get_code_issue(params = {}, options = {})
      req = build_request(:get_code_issue, params)
      req.send_request(options)
    end

    # Retrieves one immutable artifact attached to an issue, including its
    # content.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [required, String] :issue_id
    #   The identifier of the issue.
    #
    # @option params [required, String] :artifact_id
    #   The identifier of the artifact.
    #
    # @return [Types::GetCodeIssueArtifactOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCodeIssueArtifactOutput#artifact_id #artifact_id} => String
    #   * {Types::GetCodeIssueArtifactOutput#artifact_type #artifact_type} => String
    #   * {Types::GetCodeIssueArtifactOutput#media_type #media_type} => String
    #   * {Types::GetCodeIssueArtifactOutput#body #body} => Types::IssueArtifactBody
    #   * {Types::GetCodeIssueArtifactOutput#metadata #metadata} => Hash,Array,String,Numeric,Boolean
    #   * {Types::GetCodeIssueArtifactOutput#producer #producer} => Types::IssueArtifactProducerSummary
    #   * {Types::GetCodeIssueArtifactOutput#created_at #created_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_code_issue_artifact({
    #     environment_id: "EnvironmentId", # required
    #     issue_id: "IssueId", # required
    #     artifact_id: "IssueArtifactId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.artifact_id #=> String
    #   resp.artifact_type #=> String, one of "EVIDENCE", "AGENT_COMMUNICATION", "VALIDATION_EVIDENCE", "REMEDIATION_PROPOSAL", "DECISION", "PATCH"
    #   resp.media_type #=> String
    #   resp.body.validation_evidence.exploitable #=> String, one of "EXPLOITABLE", "NOT_EXPLOITABLE", "UNCERTAIN"
    #   resp.body.validation_evidence.terminal_status #=> String, one of "COMPLETED", "FAILED", "NO_SOURCE_AVAILABLE", "PARTIAL"
    #   resp.body.validation_evidence.flow_verdicts #=> Array
    #   resp.body.validation_evidence.flow_verdicts[0].flow_id #=> String
    #   resp.body.validation_evidence.flow_verdicts[0].verdict #=> String, one of "CONFIRMED", "DENIED", "INCONCLUSIVE"
    #   resp.body.validation_evidence.flow_verdicts[0].confidence #=> Float
    #   resp.body.validation_evidence.flow_verdicts[0].evidence #=> Array
    #   resp.body.validation_evidence.flow_verdicts[0].evidence[0] #=> String
    #   resp.body.validation_evidence.attack_flows_confirmed #=> Array
    #   resp.body.validation_evidence.attack_flows_confirmed[0] #=> String
    #   resp.body.validation_evidence.exploit_artifact.payload #=> String
    #   resp.body.validation_evidence.exploit_artifact.target_url #=> String
    #   resp.body.validation_evidence.exploit_artifact.http_method #=> String, one of "GET", "HEAD", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"
    #   resp.body.validation_evidence.exploit_artifact.headers #=> Hash
    #   resp.body.validation_evidence.exploit_artifact.headers["ArtifactCitation"] #=> String
    #   resp.body.validation_evidence.exploit_artifact.response_status #=> Integer
    #   resp.body.validation_evidence.exploit_artifact.response_snippet #=> String
    #   resp.body.validation_evidence.exploit_artifact.effect #=> String, one of "DATA_LEAKED", "ERROR_REVEALED", "BEHAVIOR_CHANGED", "NO_EFFECT"
    #   resp.body.validation_evidence.executed_proof.code.proof_code #=> Array
    #   resp.body.validation_evidence.executed_proof.code.proof_code[0].content #=> String
    #   resp.body.validation_evidence.executed_proof.code.proof_code[0].path #=> String
    #   resp.body.validation_evidence.executed_proof.code.command #=> String
    #   resp.body.validation_evidence.executed_proof.code.working_directory #=> String
    #   resp.body.validation_evidence.executed_proof.output.console_output #=> String
    #   resp.body.validation_evidence.executed_proof.observed_effect #=> String, one of "DATA_LEAKED", "ERROR_REVEALED", "BEHAVIOR_CHANGED", "NO_EFFECT"
    #   resp.body.validation_evidence.executed_proof.setting.test_boundary #=> String
    #   resp.body.validation_evidence.executed_proof.setting.conditions #=> Array
    #   resp.body.validation_evidence.executed_proof.setting.conditions[0] #=> String
    #   resp.body.validation_evidence.executed_proof.setting.substitutions #=> Array
    #   resp.body.validation_evidence.executed_proof.setting.substitutions[0] #=> String
    #   resp.body.validation_evidence.executed_proof.result_materials #=> Array
    #   resp.body.validation_evidence.executed_proof.result_materials[0].path #=> String
    #   resp.body.validation_evidence.executed_proof.result_materials[0].change #=> String, one of "CREATED", "MODIFIED", "DELETED", "UNCHANGED"
    #   resp.body.validation_evidence.executed_proof.result_materials[0].before #=> String
    #   resp.body.validation_evidence.executed_proof.result_materials[0].after #=> String
    #   resp.body.validation_evidence.source_analysis.summary #=> String
    #   resp.body.validation_evidence.source_analysis.inferred_effect #=> String, one of "DATA_LEAKED", "ERROR_REVEALED", "BEHAVIOR_CHANGED", "NO_EFFECT"
    #   resp.body.validation_evidence.source_analysis.diagram #=> String
    #   resp.body.validation_evidence.source_analysis.references #=> Array
    #   resp.body.validation_evidence.source_analysis.references[0].node_id #=> String
    #   resp.body.validation_evidence.source_analysis.references[0].path #=> String
    #   resp.body.validation_evidence.source_analysis.references[0].start_line #=> Integer
    #   resp.body.validation_evidence.source_analysis.references[0].end_line #=> Integer
    #   resp.body.validation_evidence.source_analysis.references[0].excerpt #=> String
    #   resp.body.validation_evidence.per_finding_results #=> Array
    #   resp.body.validation_evidence.per_finding_results[0].finding_id #=> String
    #   resp.body.validation_evidence.per_finding_results[0].exploitable #=> String, one of "EXPLOITABLE", "NOT_EXPLOITABLE", "UNCERTAIN"
    #   resp.body.validation_evidence.per_finding_results[0].confidence #=> Float
    #   resp.body.validation_evidence.per_finding_results[0].flow_verdicts #=> Array
    #   resp.body.validation_evidence.per_finding_results[0].flow_verdicts[0].flow_id #=> String
    #   resp.body.validation_evidence.per_finding_results[0].flow_verdicts[0].verdict #=> String, one of "CONFIRMED", "DENIED", "INCONCLUSIVE"
    #   resp.body.validation_evidence.per_finding_results[0].flow_verdicts[0].confidence #=> Float
    #   resp.body.validation_evidence.per_finding_results[0].flow_verdicts[0].evidence #=> Array
    #   resp.body.validation_evidence.per_finding_results[0].flow_verdicts[0].evidence[0] #=> String
    #   resp.body.validation_evidence.per_finding_results[0].reasoning_chain #=> Array
    #   resp.body.validation_evidence.per_finding_results[0].reasoning_chain[0].step #=> Integer
    #   resp.body.validation_evidence.per_finding_results[0].reasoning_chain[0].claim #=> String
    #   resp.body.validation_evidence.per_finding_results[0].reasoning_chain[0].source #=> String
    #   resp.body.validation_evidence.per_finding_results[0].reasoning_chain[0].confidence #=> Float
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.payload #=> String
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.target_url #=> String
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.http_method #=> String, one of "GET", "HEAD", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.headers #=> Hash
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.headers["ArtifactCitation"] #=> String
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.response_status #=> Integer
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.response_snippet #=> String
    #   resp.body.validation_evidence.per_finding_results[0].exploit_artifact.effect #=> String, one of "DATA_LEAKED", "ERROR_REVEALED", "BEHAVIOR_CHANGED", "NO_EFFECT"
    #   resp.body.prevalidation_signals.produced_by #=> String
    #   resp.body.prevalidation_signals.signals #=> Array
    #   resp.body.prevalidation_signals.signals[0].subject_ref #=> String
    #   resp.body.prevalidation_signals.signals[0].dimension #=> String, one of "EXPLOITABILITY", "BLAST_RADIUS", "NETWORK_EXPOSURE", "PRECONDITION", "CODE_CONTEXT", "LIKELIHOOD_ASSESSMENT", "IMPACT_ASSESSMENT"
    #   resp.body.prevalidation_signals.signals[0].signal_strength #=> String, one of "NONE", "WEAK", "MODERATE", "STRONG"
    #   resp.body.prevalidation_signals.signals[0].conclusion #=> String
    #   resp.body.prevalidation_signals.signals[0].producer_id #=> String
    #   resp.body.prevalidation_signals.signals[0].producer_version #=> String
    #   resp.body.prevalidation_signals.signals[0].confidence #=> Float
    #   resp.body.prevalidation_signals.signals[0].confidence_reasoning.summary #=> String
    #   resp.body.prevalidation_signals.signals[0].confidence_reasoning.factors #=> Array
    #   resp.body.prevalidation_signals.signals[0].confidence_reasoning.factors[0] #=> String
    #   resp.body.prevalidation_signals.signals[0].computed.likelihood_band #=> String, one of "VERY_LOW", "LOW", "MODERATE", "HIGH"
    #   resp.body.prevalidation_signals.signals[0].computed.impact_band #=> String, one of "VERY_LOW", "LOW", "MODERATE", "HIGH"
    #   resp.body.prevalidation_signals.signals[0].computed.barriers #=> Integer
    #   resp.body.prevalidation_signals.signals[0].preconditions.reachable_from_attacker.value #=> Boolean
    #   resp.body.prevalidation_signals.signals[0].preconditions.reachable_from_attacker.basis #=> String, one of "CODE", "GRAPH", "FINDING", "INFERRED", "NO_EVIDENCE_DEFAULT"
    #   resp.body.prevalidation_signals.signals[0].preconditions.reachable_from_attacker.reason #=> String
    #   resp.body.prevalidation_signals.signals[0].preconditions.reachable_from_attacker.missing_info #=> String
    #   resp.body.prevalidation_signals.signals[0].preconditions.configuration_needed.value #=> Boolean
    #   resp.body.prevalidation_signals.signals[0].preconditions.configuration_needed.basis #=> String, one of "CODE", "GRAPH", "FINDING", "INFERRED", "NO_EVIDENCE_DEFAULT"
    #   resp.body.prevalidation_signals.signals[0].preconditions.configuration_needed.reason #=> String
    #   resp.body.prevalidation_signals.signals[0].preconditions.configuration_needed.missing_info #=> String
    #   resp.body.prevalidation_signals.signals[0].preconditions.access_level.value #=> String, one of "NONE", "ANY_AUTHENTICATED", "PRIVILEGED"
    #   resp.body.prevalidation_signals.signals[0].preconditions.access_level.basis #=> String, one of "CODE", "GRAPH", "FINDING", "INFERRED", "NO_EVIDENCE_DEFAULT"
    #   resp.body.prevalidation_signals.signals[0].preconditions.access_level.reason #=> String
    #   resp.body.prevalidation_signals.signals[0].preconditions.access_level.missing_info #=> String
    #   resp.body.prevalidation_signals.signals[0].preconditions.user_interaction_required.value #=> Boolean
    #   resp.body.prevalidation_signals.signals[0].preconditions.user_interaction_required.basis #=> String, one of "CODE", "GRAPH", "FINDING", "INFERRED", "NO_EVIDENCE_DEFAULT"
    #   resp.body.prevalidation_signals.signals[0].preconditions.user_interaction_required.reason #=> String
    #   resp.body.prevalidation_signals.signals[0].preconditions.user_interaction_required.missing_info #=> String
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.attacker_gains.value #=> String, one of "EXECUTE", "MODIFY_PRIVILEGED", "MODIFY_DATA", "MODIFY_COSMETIC", "READ", "NEITHER"
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.attacker_gains.basis #=> String, one of "CODE", "GRAPH", "FINDING", "INFERRED", "NO_EVIDENCE_DEFAULT"
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.attacker_gains.reason #=> String
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.attacker_gains.missing_info #=> String
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.blast_radius.value #=> String, one of "CROSS_TENANT", "OTHER_USERS_IN_TENANT", "OWN_SCOPE"
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.blast_radius.basis #=> String, one of "CODE", "GRAPH", "FINDING", "INFERRED", "NO_EVIDENCE_DEFAULT"
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.blast_radius.reason #=> String
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.blast_radius.missing_info #=> String
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.target_value.value #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.target_value.basis #=> String, one of "CODE", "GRAPH", "FINDING", "INFERRED", "NO_EVIDENCE_DEFAULT"
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.target_value.reason #=> String
    #   resp.body.prevalidation_signals.signals[0].impact_dimensions.target_value.missing_info #=> String
    #   resp.body.prevalidation_signals.signals[0].exploitability.verdict #=> String, one of "EXPLOITABLE", "NOT_EXPLOITABLE", "UNCERTAIN"
    #   resp.body.prevalidation_signals.signals[0].exploitability.reached_crown_jewels #=> Boolean
    #   resp.body.prevalidation_signals.signals[0].exploitability.highest_layer_reached #=> Integer
    #   resp.body.prevalidation_signals.signals[0].exploitability.confidence_tier #=> String, one of "SOURCE_READ", "STATIC_PROVEN", "BUILD_PROVEN", "RUNTIME_PROVEN"
    #   resp.body.prevalidation_signals.signals[0].exploitability.scriptable #=> Boolean
    #   resp.body.prevalidation_signals.signals[0].exploitability.source_validation_artifact_id #=> String
    #   resp.body.remediation_proposal.patch #=> String
    #   resp.body.remediation_proposal.format #=> String, one of "GIT_MAILBOX_PATCH", "GIT_BINARY_DIFF", "GIT_DIFF"
    #   resp.body.remediation_proposal.filename #=> String
    #   resp.body.remediation_proposal.patch_sha_256 #=> String
    #   resp.body.patch.patch #=> String
    #   resp.body.patch.format #=> String, one of "GIT_MAILBOX_PATCH", "GIT_BINARY_DIFF", "GIT_DIFF"
    #   resp.body.patch.repository_name #=> String
    #   resp.body.patch.patch_sha_256 #=> String
    #   resp.body.patch.size_bytes #=> Integer
    #   resp.body.patch.delivery.status #=> String, one of "PENDING", "SUCCEEDED", "FAILED", "SKIPPED", "ABANDONED"
    #   resp.body.patch.delivery.target.s3.bucket #=> String
    #   resp.body.patch.delivery.target.s3.key #=> String
    #   resp.body.patch.delivery.target.s3.version #=> String
    #   resp.body.patch.delivery.target.github.owner #=> String
    #   resp.body.patch.delivery.target.github.repository #=> String
    #   resp.body.patch.delivery.target.github.pull_request_number #=> Integer
    #   resp.body.patch.delivery.target.github.head_sha #=> String
    #   resp.body.patch.delivery.target.gitlab.project_path #=> String
    #   resp.body.patch.delivery.target.gitlab.merge_request_number #=> Integer
    #   resp.body.patch.delivery.target.gitlab.merge_request_uri #=> String
    #   resp.body.patch.delivery.target.gitlab.head_sha #=> String
    #   resp.body.patch.delivery.updated_at #=> Time
    #   resp.body.patch.delivery.change_request.state #=> String, one of "OPEN", "MERGED", "CLOSED"
    #   resp.body.patch.delivery.change_request.merged_at #=> Time
    #   resp.body.patch.delivery.change_request.closed_at #=> Time
    #   resp.body.patch.delivery.change_request.checked_at #=> Time
    #   resp.body.raw #=> String
    #   resp.producer.agent #=> String
    #   resp.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeIssueArtifact AWS API Documentation
    #
    # @overload get_code_issue_artifact(params = {})
    # @param [Hash] params ({})
    def get_code_issue_artifact(params = {}, options = {})
      req = build_request(:get_code_issue_artifact, params)
      req.send_request(options)
    end

    # Retrieves one customer-visible environment scan.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [required, String] :scan_run_id
    #   The identifier of the scan Run.
    #
    # @return [Types::GetCodeScanOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCodeScanOutput#scan #scan} => Types::CodeScanData
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_code_scan({
    #     environment_id: "EnvironmentId", # required
    #     scan_run_id: "ScanRunId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.scan.scan_run_id #=> String
    #   resp.scan.status #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING", "SUCCEEDED", "FAILED"
    #   resp.scan.origin #=> String, one of "MANUAL", "SCHEDULED"
    #   resp.scan.created_at #=> Time
    #   resp.scan.completed_at #=> Time
    #   resp.scan.failure_message #=> String
    #   resp.scan.failure_stage #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING"
    #
    #
    # The following waiters are defined for this operation (see {Client#wait_until} for detailed usage):
    #
    #   * code_scan_succeeded
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeScan AWS API Documentation
    #
    # @overload get_code_scan(params = {})
    # @param [Hash] params ({})
    def get_code_scan(params = {}, options = {})
      req = build_request(:get_code_scan, params)
      req.send_request(options)
    end

    # Retrieves the current state of the Collector for the caller's
    # account.
    #
    # @option params [required, String] :collector_id
    #   The identifier of the collector.
    #
    # @return [Types::GetCollectorOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCollectorOutput#collector_id #collector_id} => String
    #   * {Types::GetCollectorOutput#collector_arn #collector_arn} => String
    #   * {Types::GetCollectorOutput#type #type} => String
    #   * {Types::GetCollectorOutput#status #status} => String
    #   * {Types::GetCollectorOutput#config_recorder_arn #config_recorder_arn} => String
    #   * {Types::GetCollectorOutput#kubernetes_cluster_role_arn #kubernetes_cluster_role_arn} => String
    #   * {Types::GetCollectorOutput#created_at #created_at} => Time
    #   * {Types::GetCollectorOutput#updated_at #updated_at} => Time
    #   * {Types::GetCollectorOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_collector({
    #     collector_id: "CollectorId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.collector_id #=> String
    #   resp.collector_arn #=> String
    #   resp.type #=> String, one of "AWS_COLLECTOR"
    #   resp.status #=> String, one of "ACTIVE", "PENDING_DELETION"
    #   resp.config_recorder_arn #=> String
    #   resp.kubernetes_cluster_role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCollector AWS API Documentation
    #
    # @overload get_collector(params = {})
    # @param [Hash] params ({})
    def get_collector(params = {}, options = {})
      req = build_request(:get_collector, params)
      req.send_request(options)
    end

    # Authorizes an Environment's access to a Collector's data. Continuum
    # calls this operation with the Environment's Collector data-access
    # role before it reads the Collector's inventory, so grant
    # continuum:GetCollectorDataAccessAuthorization to that role and, for a
    # Collector in another account, in the Collector's resource policy. The
    # operation evaluates the action against the exact Collector ARN and the
    # Collector's current resource policy using IAM and the caller's
    # authenticated request context, with environmentArn as the
    # continuum:EnvironmentArn condition key. A successful request returns
    # HTTP 200 with no response members. If access is not granted, the
    # operation returns AccessDeniedException without disclosing Collector
    # existence, ownership, or the policy layer that denied access. The
    # service does not reinterpret the policy using only an account ID.
    #
    # @option params [required, String] :account_id
    #   The identifier of the account.
    #
    # @option params [required, String] :collector_id
    #   The identifier of the collector.
    #
    # @option params [String] :environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_collector_data_access_authorization({
    #     account_id: "AwsAccountId", # required
    #     collector_id: "CollectorId", # required
    #     environment_arn: "EnvironmentArn",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCollectorDataAccessAuthorization AWS API Documentation
    #
    # @overload get_collector_data_access_authorization(params = {})
    # @param [Hash] params ({})
    def get_collector_data_access_authorization(params = {}, options = {})
      req = build_request(:get_collector_data_access_authorization, params)
      req.send_request(options)
    end

    # Retrieves the current state and configuration of an environment.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @return [Types::GetEnvironmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEnvironmentOutput#environment_id #environment_id} => String
    #   * {Types::GetEnvironmentOutput#environment_arn #environment_arn} => String
    #   * {Types::GetEnvironmentOutput#name #name} => String
    #   * {Types::GetEnvironmentOutput#status #status} => String
    #   * {Types::GetEnvironmentOutput#status_message #status_message} => String
    #   * {Types::GetEnvironmentOutput#status_updated_at #status_updated_at} => Time
    #   * {Types::GetEnvironmentOutput#created_at #created_at} => Time
    #   * {Types::GetEnvironmentOutput#updated_at #updated_at} => Time
    #   * {Types::GetEnvironmentOutput#configuration #configuration} => Types::EnvironmentConfigurationDetails
    #   * {Types::GetEnvironmentOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_environment({
    #     environment_id: "EnvironmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_id #=> String
    #   resp.environment_arn #=> String
    #   resp.name #=> String
    #   resp.status #=> String, one of "ACTIVE"
    #   resp.status_message #=> String
    #   resp.status_updated_at #=> Time
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.configuration.code_configuration.collector_details.collector_data_access_role_arn #=> String
    #   resp.configuration.code_configuration.source_configuration.s3_sources #=> Array
    #   resp.configuration.code_configuration.source_configuration.s3_sources[0].integration_id #=> String
    #   resp.configuration.code_configuration.source_configuration.s3_sources[0].code_prefix #=> String
    #   resp.configuration.code_configuration.source_configuration.s3_sources[0].context_prefix #=> String
    #   resp.configuration.code_configuration.source_configuration.repository_sources #=> Array
    #   resp.configuration.code_configuration.source_configuration.repository_sources[0].integration_id #=> String
    #   resp.configuration.code_configuration.source_configuration.repository_sources[0].repository #=> String
    #   resp.configuration.code_configuration.source_configuration.repository_sources[0].default_branch #=> String
    #   resp.configuration.code_configuration.environment_configuration.network.allowed_domains #=> Array
    #   resp.configuration.code_configuration.environment_configuration.network.allowed_domains[0] #=> String
    #   resp.configuration.code_configuration.environment_configuration.scan_frequency #=> String
    #   resp.configuration.code_configuration.environment_configuration.patch_creation_policy #=> String, one of "ENABLED", "DISABLED"
    #   resp.configuration.code_configuration.environment_configuration.focus_mode #=> String, one of "COMPREHENSIVE", "FOCUSED"
    #   resp.configuration.code_configuration.environment_configuration.issue_budget.max_issues_per_scan #=> Integer
    #   resp.configuration.code_configuration.latest_scan.scan_run_id #=> String
    #   resp.configuration.code_configuration.latest_scan.status #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING", "SUCCEEDED", "FAILED"
    #   resp.configuration.code_configuration.latest_scan.origin #=> String, one of "MANUAL", "SCHEDULED"
    #   resp.configuration.code_configuration.latest_scan.created_at #=> Time
    #   resp.configuration.code_configuration.latest_scan.completed_at #=> Time
    #   resp.configuration.code_configuration.latest_scan.failure_message #=> String
    #   resp.configuration.code_configuration.latest_scan.failure_stage #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING"
    #   resp.configuration.pentest_configuration.aws_resources.vpcs #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].vpc_arn #=> String
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].security_group_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].security_group_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].subnet_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].subnet_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.log_groups #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.log_groups[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.s3_buckets #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.s3_buckets[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.secret_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.secret_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.lambda_function_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.lambda_function_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.iam_roles #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.iam_roles[0] #=> String
    #   resp.configuration.pentest_configuration.target_domain_ids #=> Array
    #   resp.configuration.pentest_configuration.target_domain_ids[0] #=> String
    #   resp.configuration.pentest_configuration.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetEnvironment AWS API Documentation
    #
    # @overload get_environment(params = {})
    # @param [Hash] params ({})
    def get_environment(params = {}, options = {})
      req = build_request(:get_environment, params)
      req.send_request(options)
    end

    # Retrieves information about an integration.
    #
    # @option params [required, String] :integration_id
    #   The identifier of the integration.
    #
    # @return [Types::GetIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetIntegrationOutput#integration_id #integration_id} => String
    #   * {Types::GetIntegrationOutput#integration_arn #integration_arn} => String
    #   * {Types::GetIntegrationOutput#name #name} => String
    #   * {Types::GetIntegrationOutput#integration_type #integration_type} => String
    #   * {Types::GetIntegrationOutput#provider_details #provider_details} => Types::ProviderDetails
    #   * {Types::GetIntegrationOutput#created_at #created_at} => Time
    #   * {Types::GetIntegrationOutput#updated_at #updated_at} => Time
    #   * {Types::GetIntegrationOutput#kms_key_id #kms_key_id} => String
    #   * {Types::GetIntegrationOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_integration({
    #     integration_id: "IntegrationId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_id #=> String
    #   resp.integration_arn #=> String
    #   resp.name #=> String
    #   resp.integration_type #=> String, one of "GITHUB", "GITLAB", "S3"
    #   resp.provider_details.github.organization_name #=> String
    #   resp.provider_details.gitlab.instance_url #=> String
    #   resp.provider_details.gitlab.target_type #=> String, one of "GROUP", "PROJECT"
    #   resp.provider_details.gitlab.target_path #=> String
    #   resp.provider_details.gitlab.token_rotation #=> String, one of "AUTOMATIC", "NONE"
    #   resp.provider_details.gitlab.expires_at #=> Time
    #   resp.provider_details.s3.bucket #=> String
    #   resp.provider_details.s3.role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.kms_key_id #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetIntegration AWS API Documentation
    #
    # @overload get_integration(params = {})
    # @param [Hash] params ({})
    def get_integration(params = {}, options = {})
      req = build_request(:get_integration, params)
      req.send_request(options)
    end

    # Returns one package decision owned by the calling account. Never
    # re-evaluates. Use ListDecisionEvidence to read the evidence recorded
    # for the decision.
    #
    # @option params [required, String] :decision_id
    #   The ID of the decision, as returned by CreatePackageDecision.
    #
    # @return [Types::GetPackageDecisionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPackageDecisionResponse#decision_id #decision_id} => String
    #   * {Types::GetPackageDecisionResponse#evaluated_at #evaluated_at} => Time
    #   * {Types::GetPackageDecisionResponse#completed_at #completed_at} => Time
    #   * {Types::GetPackageDecisionResponse#canonical_purl #canonical_purl} => String
    #   * {Types::GetPackageDecisionResponse#evaluated_action #evaluated_action} => String
    #   * {Types::GetPackageDecisionResponse#enforcement_action #enforcement_action} => String
    #   * {Types::GetPackageDecisionResponse#enforcement_mode #enforcement_mode} => String
    #   * {Types::GetPackageDecisionResponse#reason #reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_package_decision({
    #     decision_id: "DecisionId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.decision_id #=> String
    #   resp.evaluated_at #=> Time
    #   resp.completed_at #=> Time
    #   resp.canonical_purl #=> String
    #   resp.evaluated_action #=> String, one of "ALLOW", "DENY"
    #   resp.enforcement_action #=> String, one of "ALLOW", "DENY"
    #   resp.enforcement_mode #=> String, one of "NONE", "AUDIT", "ENFORCE"
    #   resp.reason #=> String, one of "NO_DENY_MATCH", "MALICIOUS_PACKAGE", "POLICY_RULE_MATCHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetPackageDecision AWS API Documentation
    #
    # @overload get_package_decision(params = {})
    # @param [Hash] params ({})
    def get_package_decision(params = {}, options = {})
      req = build_request(:get_package_decision, params)
      req.send_request(options)
    end

    # Retrieves the resource policy attached to a Continuum resource.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @return [Types::GetResourcePolicyOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetResourcePolicyOutput#arn #arn} => String
    #   * {Types::GetResourcePolicyOutput#policy #policy} => String
    #   * {Types::GetResourcePolicyOutput#revision_id #revision_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_resource_policy({
    #     arn: "ResourcePolicyTargetArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.policy #=> String
    #   resp.revision_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetResourcePolicy AWS API Documentation
    #
    # @overload get_resource_policy(params = {})
    # @param [Hash] params ({})
    def get_resource_policy(params = {}, options = {})
      req = build_request(:get_resource_policy, params)
      req.send_request(options)
    end

    # Returns one read-only policy created and managed by an AWS service,
    # such as the malicious-package baseline. You can read a service-managed
    # policy and create policy exceptions for it, but you can't change or
    # delete it.
    #
    # @option params [required, String] :id
    #   The ID of the service-managed policy. ListSupplyChainPolicies returns
    #   the IDs.
    #
    # @return [Types::GetSupplyChainManagedPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSupplyChainManagedPolicyResponse#id #id} => String
    #   * {Types::GetSupplyChainManagedPolicyResponse#arn #arn} => String
    #   * {Types::GetSupplyChainManagedPolicyResponse#managed_by #managed_by} => String
    #   * {Types::GetSupplyChainManagedPolicyResponse#policy #policy} => Types::SupplyChainPolicy
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_supply_chain_managed_policy({
    #     id: "ManagedPolicyId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.managed_by #=> String
    #   resp.policy.name #=> String
    #   resp.policy.description #=> String
    #   resp.policy.rules #=> Array
    #   resp.policy.rules[0].rule_id #=> String
    #   resp.policy.rules[0].enforcement_mode #=> String, one of "AUDIT", "ENFORCE"
    #   resp.policy.rules[0].deny_when.all_of #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].signal #=> String, one of "PACKAGE_IDENTITY", "INSPECTOR_SEVERITY", "KEV", "MALICIOUS"
    #   resp.policy.rules[0].deny_when.all_of[0].operator #=> String, one of "MATCHES", "AT_LEAST", "EQUALS", "NOT_EQUALS", "IN", "PRESENT"
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.ecosystem #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.name #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version_range #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.severity #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL", "UNTRIAGED"
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_value #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainManagedPolicy AWS API Documentation
    #
    # @overload get_supply_chain_managed_policy(params = {})
    # @param [Hash] params ({})
    def get_supply_chain_managed_policy(params = {}, options = {})
      req = build_request(:get_supply_chain_managed_policy, params)
      req.send_request(options)
    end

    # Returns one policy owned by the calling account. The path identifier
    # is the opaque ID returned by CreateSupplyChainPolicy.
    #
    # @option params [required, String] :id
    #   The ID of the policy.
    #
    # @return [Types::GetSupplyChainPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSupplyChainPolicyResponse#id #id} => String
    #   * {Types::GetSupplyChainPolicyResponse#arn #arn} => String
    #   * {Types::GetSupplyChainPolicyResponse#policy #policy} => Types::SupplyChainPolicy
    #   * {Types::GetSupplyChainPolicyResponse#created_at #created_at} => Time
    #   * {Types::GetSupplyChainPolicyResponse#updated_at #updated_at} => Time
    #   * {Types::GetSupplyChainPolicyResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_supply_chain_policy({
    #     id: "PolicyId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.policy.name #=> String
    #   resp.policy.description #=> String
    #   resp.policy.rules #=> Array
    #   resp.policy.rules[0].rule_id #=> String
    #   resp.policy.rules[0].enforcement_mode #=> String, one of "AUDIT", "ENFORCE"
    #   resp.policy.rules[0].deny_when.all_of #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].signal #=> String, one of "PACKAGE_IDENTITY", "INSPECTOR_SEVERITY", "KEV", "MALICIOUS"
    #   resp.policy.rules[0].deny_when.all_of[0].operator #=> String, one of "MATCHES", "AT_LEAST", "EQUALS", "NOT_EQUALS", "IN", "PRESENT"
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.ecosystem #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.name #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version_range #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.severity #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL", "UNTRIAGED"
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_value #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set[0] #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainPolicy AWS API Documentation
    #
    # @overload get_supply_chain_policy(params = {})
    # @param [Hash] params ({})
    def get_supply_chain_policy(params = {}, options = {})
      req = build_request(:get_supply_chain_policy, params)
      req.send_request(options)
    end

    # Returns one policy exception owned by the calling account, with its
    # status computed from expiresAt. The path identifier is the opaque ID
    # returned by CreateSupplyChainPolicyException.
    #
    # @option params [required, String] :id
    #   The ID of the policy exception.
    #
    # @return [Types::GetSupplyChainPolicyExceptionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSupplyChainPolicyExceptionResponse#id #id} => String
    #   * {Types::GetSupplyChainPolicyExceptionResponse#arn #arn} => String
    #   * {Types::GetSupplyChainPolicyExceptionResponse#exception #exception} => Types::SupplyChainPolicyException
    #   * {Types::GetSupplyChainPolicyExceptionResponse#status #status} => String
    #   * {Types::GetSupplyChainPolicyExceptionResponse#created_at #created_at} => Time
    #   * {Types::GetSupplyChainPolicyExceptionResponse#updated_at #updated_at} => Time
    #   * {Types::GetSupplyChainPolicyExceptionResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_supply_chain_policy_exception({
    #     id: "PolicyExceptionId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.exception.name #=> String
    #   resp.exception.policy_arn #=> String
    #   resp.exception.rule_ids #=> Array
    #   resp.exception.rule_ids[0] #=> String
    #   resp.exception.package.ecosystem #=> String
    #   resp.exception.package.name #=> String
    #   resp.exception.package.version #=> String
    #   resp.exception.package.version_range #=> String
    #   resp.exception.justification #=> String
    #   resp.exception.expires_at #=> Time
    #   resp.status #=> String, one of "ACTIVE", "EXPIRED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainPolicyException AWS API Documentation
    #
    # @overload get_supply_chain_policy_exception(params = {})
    # @param [Hash] params ({})
    def get_supply_chain_policy_exception(params = {}, options = {})
      req = build_request(:get_supply_chain_policy_exception, params)
      req.send_request(options)
    end

    # Returns metadata for one vulnerability ID, such as an ID from
    # MandatoryBaselineEvidence.vulnerabilityIds.
    #
    # @option params [required, String] :vulnerability_id
    #   The vulnerability ID, such as CVE-2024-1234 or an ID from
    #   MandatoryBaselineEvidence.vulnerabilityIds.
    #
    # @return [Types::GetVulnerabilityResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetVulnerabilityResponse#id #id} => String
    #   * {Types::GetVulnerabilityResponse#malicious #malicious} => Boolean
    #   * {Types::GetVulnerabilityResponse#severity #severity} => String
    #   * {Types::GetVulnerabilityResponse#analysis_state #analysis_state} => String
    #   * {Types::GetVulnerabilityResponse#description #description} => String
    #   * {Types::GetVulnerabilityResponse#cwes #cwes} => Array&lt;Integer&gt;
    #   * {Types::GetVulnerabilityResponse#advisory_urls #advisory_urls} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_vulnerability({
    #     vulnerability_id: "VulnerabilityId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.malicious #=> Boolean
    #   resp.severity #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "INFO", "NONE", "UNKNOWN"
    #   resp.analysis_state #=> String, one of "RESOLVED", "RESOLVED_WITH_PEDIGREE", "EXPLOITABLE", "IN_TRIAGE", "FALSE_POSITIVE", "NOT_AFFECTED"
    #   resp.description #=> String
    #   resp.cwes #=> Array
    #   resp.cwes[0] #=> Integer
    #   resp.advisory_urls #=> Array
    #   resp.advisory_urls[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetVulnerability AWS API Documentation
    #
    # @overload get_vulnerability(params = {})
    # @param [Hash] params ({})
    def get_vulnerability(params = {}, options = {})
      req = build_request(:get_vulnerability, params)
      req.send_request(options)
    end

    # Lists the Collectors currently associated with one Environment in
    # ascending collectorId order. Each entry carries the Collector ARN, so
    # a listed association can be passed straight to DisassociateCollector,
    # including when the Collector belongs to another account. An
    # association recorded before Continuum persisted the ARN is omitted
    # from the response, because without the ARN it cannot be acted on.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [Integer] :max_results
    #   Maximum number of associated Collectors to return.
    #
    # @option params [String] :next_token
    #   Pagination token returned by a prior request.
    #
    # @return [Types::ListAssociatedCollectorsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssociatedCollectorsOutput#associated_collectors #associated_collectors} => Array&lt;Types::AssociatedCollector&gt;
    #   * {Types::ListAssociatedCollectorsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_associated_collectors({
    #     environment_id: "EnvironmentId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.associated_collectors #=> Array
    #   resp.associated_collectors[0].collector_id #=> String
    #   resp.associated_collectors[0].collector_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListAssociatedCollectors AWS API Documentation
    #
    # @overload list_associated_collectors(params = {})
    # @param [Hash] params ({})
    def list_associated_collectors(params = {}, options = {})
      req = build_request(:list_associated_collectors, params)
      req.send_request(options)
    end

    # Lists the Environments currently associated with one Collector in
    # lexicographically ascending environmentArn order. The ARN identifies
    # each Environment across accounts within the Collector's Region.
    #
    # @option params [required, String] :collector_id
    #   The identifier of the collector.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Environment associations to return.
    #
    # @option params [String] :next_token
    #   Pagination token returned by a prior request.
    #
    # @return [Types::ListAssociatedEnvironmentsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssociatedEnvironmentsOutput#associated_environments #associated_environments} => Array&lt;Types::AssociatedEnvironment&gt;
    #   * {Types::ListAssociatedEnvironmentsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_associated_environments({
    #     collector_id: "CollectorId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.associated_environments #=> Array
    #   resp.associated_environments[0].environment_id #=> String
    #   resp.associated_environments[0].environment_arn #=> String
    #   resp.associated_environments[0].name #=> String
    #   resp.associated_environments[0].status #=> String, one of "ACTIVE"
    #   resp.associated_environments[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListAssociatedEnvironments AWS API Documentation
    #
    # @overload list_associated_environments(params = {})
    # @param [Hash] params ({})
    def list_associated_environments(params = {}, options = {})
      req = build_request(:list_associated_environments, params)
      req.send_request(options)
    end

    # Lists the findings in an environment in descending findingId order.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #
    # @return [Types::ListCodeFindingsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCodeFindingsOutput#items #items} => Array&lt;Types::FindingSummary&gt;
    #   * {Types::ListCodeFindingsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_code_findings({
    #     environment_id: "EnvironmentId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].finding_id #=> String
    #   resp.items[0].finding_arn #=> String
    #   resp.items[0].environment_id #=> String
    #   resp.items[0].source #=> String
    #   resp.items[0].source_finding_id #=> String
    #   resp.items[0].reported_at #=> Time
    #   resp.items[0].status #=> String, one of "SUBMITTED", "VALIDATING", "CONFIRMED", "DISCARDED", "NOT_PURSUED"
    #   resp.items[0].status_updated_at #=> Time
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].scan_run_id #=> String
    #   resp.items[0].status_message #=> String
    #   resp.items[0].discard_reason #=> String, one of "SCANNER_VALIDATED_FALSE_POSITIVE", "SCANNER_NEEDS_REVIEW", "FALSE_POSITIVE_VALIDATED_AGAINST_CONTEXT", "DUPLICATE_OF_OPEN_ISSUE", "DUPLICATE_OF_CLOSED_ISSUE", "COMPENSATING_CONTROL_PRESENT", "OUT_OF_SCOPE", "INSUFFICIENT_EVIDENCE", "PROCESSING_FAILED", "SOURCE_REPO_NOT_FOUND"
    #   resp.items[0].discard_reasoning #=> String
    #   resp.items[0].duplicate_of_issue_id #=> String
    #   resp.items[0].created_issue_id #=> String
    #   resp.items[0].completed_at #=> Time
    #   resp.items[0].source_repository.integration_id #=> String
    #   resp.items[0].source_repository.provider #=> String, one of "GITHUB", "GITLAB", "S3"
    #   resp.items[0].source_repository.repository #=> String
    #   resp.items[0].source_repository.workspace_name #=> String
    #   resp.items[0].source_repository.commit_sha #=> String
    #   resp.items[0].source_repository.branch #=> String
    #   resp.items[0].type #=> String, one of "CONTINUUM_CODE_VULN", "CUSTOMER_CODE_VULN"
    #   resp.items[0].title #=> String
    #   resp.items[0].severity #=> String, one of "UNKNOWN", "INFORMATIONAL", "LOW", "MEDIUM", "HIGH", "CRITICAL", "FATAL", "OTHER"
    #   resp.items[0].category #=> String
    #   resp.items[0].file_path #=> String
    #   resp.items[0].not_pursued_reason #=> String, one of "FOCUS_MODE", "ISSUE_BUDGET"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeFindings AWS API Documentation
    #
    # @overload list_code_findings(params = {})
    # @param [Hash] params ({})
    def list_code_findings(params = {}, options = {})
      req = build_request(:list_code_findings, params)
      req.send_request(options)
    end

    # Lists the artifacts attached to an issue in descending artifactId
    # order. Content is returned by GetCodeIssueArtifact.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [required, String] :issue_id
    #   The identifier of the issue.
    #
    # @option params [String] :artifact_type
    #   The artifact Type.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #
    # @return [Types::ListCodeIssueArtifactsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCodeIssueArtifactsOutput#items #items} => Array&lt;Types::IssueArtifactItem&gt;
    #   * {Types::ListCodeIssueArtifactsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_code_issue_artifacts({
    #     environment_id: "EnvironmentId", # required
    #     issue_id: "IssueId", # required
    #     artifact_type: "EVIDENCE", # accepts EVIDENCE, AGENT_COMMUNICATION, VALIDATION_EVIDENCE, REMEDIATION_PROPOSAL, DECISION, PATCH
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].artifact_id #=> String
    #   resp.items[0].artifact_type #=> String, one of "EVIDENCE", "AGENT_COMMUNICATION", "VALIDATION_EVIDENCE", "REMEDIATION_PROPOSAL", "DECISION", "PATCH"
    #   resp.items[0].media_type #=> String
    #   resp.items[0].producer.agent #=> String
    #   resp.items[0].content_size_bytes #=> Integer
    #   resp.items[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeIssueArtifacts AWS API Documentation
    #
    # @overload list_code_issue_artifacts(params = {})
    # @param [Hash] params ({})
    def list_code_issue_artifacts(params = {}, options = {})
      req = build_request(:list_code_issue_artifacts, params)
      req.send_request(options)
    end

    # Lists the issues in an environment in descending issueId order.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #
    # @return [Types::ListCodeIssuesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCodeIssuesOutput#items #items} => Array&lt;Types::IssueSummary&gt;
    #   * {Types::ListCodeIssuesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_code_issues({
    #     environment_id: "EnvironmentId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].source_repository.integration_id #=> String
    #   resp.items[0].source_repository.provider #=> String, one of "GITHUB", "GITLAB", "S3"
    #   resp.items[0].source_repository.repository #=> String
    #   resp.items[0].source_repository.workspace_name #=> String
    #   resp.items[0].source_repository.commit_sha #=> String
    #   resp.items[0].source_repository.branch #=> String
    #   resp.items[0].issue_id #=> String
    #   resp.items[0].issue_arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].severity #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL"
    #   resp.items[0].confidence #=> Integer
    #   resp.items[0].status #=> String, one of "CREATED", "IN_PROGRESS", "COMPLETED", "FAILED"
    #   resp.items[0].phase #=> String, one of "VALIDATION", "PRIORITIZATION", "REMEDIATION"
    #   resp.items[0].status_reason #=> String, one of "INTERNAL_ERROR", "REMEDIATION_FAILED"
    #   resp.items[0].status_message #=> String
    #   resp.items[0].status_updated_at #=> Time
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeIssues AWS API Documentation
    #
    # @overload list_code_issues(params = {})
    # @param [Hash] params ({})
    def list_code_issues(params = {}, options = {})
      req = build_request(:list_code_issues, params)
      req.send_request(options)
    end

    # Lists customer-visible scans for one environment in descending
    # scanRunId order.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [Integer] :max_results
    #   Maximum number of scans to return.
    #
    # @option params [String] :next_token
    #   Pagination token returned by a prior request.
    #
    # @return [Types::ListCodeScansOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCodeScansOutput#scans #scans} => Array&lt;Types::CodeScanSummary&gt;
    #   * {Types::ListCodeScansOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_code_scans({
    #     environment_id: "EnvironmentId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.scans #=> Array
    #   resp.scans[0].scan_run_id #=> String
    #   resp.scans[0].status #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING", "SUCCEEDED", "FAILED"
    #   resp.scans[0].origin #=> String, one of "MANUAL", "SCHEDULED"
    #   resp.scans[0].created_at #=> Time
    #   resp.scans[0].completed_at #=> Time
    #   resp.scans[0].failure_message #=> String
    #   resp.scans[0].failure_stage #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeScans AWS API Documentation
    #
    # @overload list_code_scans(params = {})
    # @param [Hash] params ({})
    def list_code_scans(params = {}, options = {})
      req = build_request(:list_code_scans, params)
      req.send_request(options)
    end

    # Lists the Collectors owned by the authenticated caller's account,
    # including a Collector whose deletion is in progress. A Collector that
    # is still being created is omitted. The account-scoped Collector quota
    # currently permits at most one result, so no result ordering applies.
    #
    # @return [Types::ListCollectorsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCollectorsOutput#items #items} => Array&lt;Types::CollectorSummary&gt;
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].collector_id #=> String
    #   resp.items[0].collector_arn #=> String
    #   resp.items[0].type #=> String, one of "AWS_COLLECTOR"
    #   resp.items[0].status #=> String, one of "ACTIVE", "PENDING_DELETION"
    #   resp.items[0].created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCollectors AWS API Documentation
    #
    # @overload list_collectors(params = {})
    # @param [Hash] params ({})
    def list_collectors(params = {}, options = {})
      req = build_request(:list_collectors, params)
      req.send_request(options)
    end

    # Returns the immutable evidence recorded for one decision: which
    # baseline, rules, and policy exceptions applied to the package. Never
    # re-evaluates.
    #
    # @option params [required, String] :decision_id
    #   The ID of the decision, as returned by CreatePackageDecision.
    #
    # @option params [Integer] :max_results
    #   The maximum number of evidence items to return, from 1 to 100.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call, to get the next page of
    #   evidence.
    #
    # @return [Types::ListDecisionEvidenceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDecisionEvidenceResponse#evidence #evidence} => Array&lt;Types::DecisionEvidence&gt;
    #   * {Types::ListDecisionEvidenceResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_decision_evidence({
    #     decision_id: "DecisionId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.evidence #=> Array
    #   resp.evidence[0].mandatory_baseline.baseline_arn #=> String
    #   resp.evidence[0].mandatory_baseline.vulnerability_ids #=> Array
    #   resp.evidence[0].mandatory_baseline.vulnerability_ids[0] #=> String
    #   resp.evidence[0].policy_rule_match.policy_arn #=> String
    #   resp.evidence[0].policy_rule_match.rule_id #=> String
    #   resp.evidence[0].policy_rule_match.enforcement_mode #=> String, one of "NONE", "AUDIT", "ENFORCE"
    #   resp.evidence[0].policy_exception.exception_arn #=> String
    #   resp.evidence[0].policy_exception.policy_arn #=> String
    #   resp.evidence[0].policy_exception.rule_ids #=> Array
    #   resp.evidence[0].policy_exception.rule_ids[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListDecisionEvidence AWS API Documentation
    #
    # @overload list_decision_evidence(params = {})
    # @param [Hash] params ({})
    def list_decision_evidence(params = {}, options = {})
      req = build_request(:list_decision_evidence, params)
      req.send_request(options)
    end

    # Lists all environments in your account in descending environmentId
    # order.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #
    # @return [Types::ListEnvironmentsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEnvironmentsOutput#items #items} => Array&lt;Types::EnvironmentListEntry&gt;
    #   * {Types::ListEnvironmentsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_environments({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].environment_id #=> String
    #   resp.items[0].environment_arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].status #=> String, one of "ACTIVE"
    #   resp.items[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListEnvironments AWS API Documentation
    #
    # @overload list_environments(params = {})
    # @param [Hash] params ({})
    def list_environments(params = {}, options = {})
      req = build_request(:list_environments, params)
      req.send_request(options)
    end

    # Lists the integrations in your account in descending integrationId
    # order.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call. Must be
    #   between 1 and 100.
    #
    # @option params [String] :next_token
    #   A pagination token returned by a previous call, used to retrieve the
    #   next page of results.
    #
    # @return [Types::ListIntegrationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListIntegrationsOutput#items #items} => Array&lt;Types::IntegrationSummary&gt;
    #   * {Types::ListIntegrationsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_integrations({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].integration_id #=> String
    #   resp.items[0].integration_arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].integration_type #=> String, one of "GITHUB", "GITLAB", "S3"
    #   resp.items[0].provider_details.github.organization_name #=> String
    #   resp.items[0].provider_details.gitlab.instance_url #=> String
    #   resp.items[0].provider_details.gitlab.target_type #=> String, one of "GROUP", "PROJECT"
    #   resp.items[0].provider_details.gitlab.target_path #=> String
    #   resp.items[0].provider_details.gitlab.token_rotation #=> String, one of "AUTOMATIC", "NONE"
    #   resp.items[0].provider_details.gitlab.expires_at #=> Time
    #   resp.items[0].provider_details.s3.bucket #=> String
    #   resp.items[0].provider_details.s3.role_arn #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].kms_key_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListIntegrations AWS API Documentation
    #
    # @overload list_integrations(params = {})
    # @param [Hash] params ({})
    def list_integrations(params = {}, options = {})
      req = build_request(:list_integrations, params)
      req.send_request(options)
    end

    # Lists the package decisions made for the calling account, newest first
    # by completedAt. Decisions are retained for 45 days.
    #
    # @option params [Time,DateTime,Date,Integer,String] :completed_after
    #   Only return decisions completed at or after this time.
    #
    # @option params [Time,DateTime,Date,Integer,String] :completed_before
    #   Only return decisions completed before this time.
    #
    # @option params [Integer] :max_results
    #   The maximum number of decisions to return, from 1 to 100.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call, to get the next page of
    #   decisions.
    #
    # @return [Types::ListPackageDecisionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPackageDecisionsResponse#decisions #decisions} => Array&lt;Types::PackageDecisionSummary&gt;
    #   * {Types::ListPackageDecisionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_package_decisions({
    #     completed_after: Time.now,
    #     completed_before: Time.now,
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.decisions #=> Array
    #   resp.decisions[0].decision_id #=> String
    #   resp.decisions[0].evaluated_at #=> Time
    #   resp.decisions[0].completed_at #=> Time
    #   resp.decisions[0].canonical_purl #=> String
    #   resp.decisions[0].evaluated_action #=> String, one of "ALLOW", "DENY"
    #   resp.decisions[0].enforcement_action #=> String, one of "ALLOW", "DENY"
    #   resp.decisions[0].enforcement_mode #=> String, one of "NONE", "AUDIT", "ENFORCE"
    #   resp.decisions[0].reason #=> String, one of "NO_DENY_MATCH", "MALICIOUS_PACKAGE", "POLICY_RULE_MATCHED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPackageDecisions AWS API Documentation
    #
    # @overload list_package_decisions(params = {})
    # @param [Hash] params ({})
    def list_package_decisions(params = {}, options = {})
      req = build_request(:list_package_decisions, params)
      req.send_request(options)
    end

    # Lists the MFA messages received for an actor at its server-generated
    # address.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, String] :pentest_id
    #   ID of the pentest the actor belongs to.
    #
    # @option params [required, String] :actor_identifier
    #   Identifier of the actor whose messages to list (case-insensitive).
    #
    # @option params [Integer] :max_results
    #   Maximum number of messages to return in a single request.
    #
    # @option params [String] :next_token
    #   Token for pagination.
    #
    # @return [Types::ListPentestActorMessagesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestActorMessagesOutput#messages #messages} => Array&lt;Types::PentestActorMessage&gt;
    #   * {Types::ListPentestActorMessagesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_actor_messages({
    #     environment_id: "ListPentestActorMessagesInputEnvironmentIdString", # required
    #     pentest_id: "String", # required
    #     actor_identifier: "String", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.messages #=> Array
    #   resp.messages[0].sender #=> String
    #   resp.messages[0].subject #=> String
    #   resp.messages[0].body #=> String
    #   resp.messages[0].received_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestActorMessages AWS API Documentation
    #
    # @overload list_pentest_actor_messages(params = {})
    # @param [Hash] params ({})
    def list_pentest_actor_messages(params = {}, options = {})
      req = build_request(:list_pentest_actor_messages, params)
      req.send_request(options)
    end

    # Lists discovered endpoints associated with a pentest job with optional
    # URI prefix filtering.
    #
    # @option params [Integer] :max_results
    #   Maximum number of discovered endpoints to return in a single request
    #   (default: 50).
    #
    # @option params [required, String] :pentest_job_id
    #   Identifier of the pentest job ID for which to retrieve discovered
    #   endpoints.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [String] :prefix
    #   Optional URI prefix filter to narrow down results.
    #
    # @option params [String] :next_token
    #   Token for pagination.
    #
    # @return [Types::ListPentestDiscoveredEndpointsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestDiscoveredEndpointsOutput#discovered_endpoints #discovered_endpoints} => Array&lt;Types::PentestDiscoveredEndpoint&gt;
    #   * {Types::ListPentestDiscoveredEndpointsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_discovered_endpoints({
    #     max_results: 1,
    #     pentest_job_id: "String", # required
    #     environment_id: "ListPentestDiscoveredEndpointsInputEnvironmentIdString", # required
    #     prefix: "String",
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.discovered_endpoints #=> Array
    #   resp.discovered_endpoints[0].uri #=> String
    #   resp.discovered_endpoints[0].pentest_job_id #=> String
    #   resp.discovered_endpoints[0].task_id #=> String
    #   resp.discovered_endpoints[0].environment_id #=> String
    #   resp.discovered_endpoints[0].evidence #=> String
    #   resp.discovered_endpoints[0].operation #=> String
    #   resp.discovered_endpoints[0].description #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestDiscoveredEndpoints AWS API Documentation
    #
    # @overload list_pentest_discovered_endpoints(params = {})
    # @param [Hash] params ({})
    def list_pentest_discovered_endpoints(params = {}, options = {})
      req = build_request(:list_pentest_discovered_endpoints, params)
      req.send_request(options)
    end

    # Lists findings with filtering and pagination support. When filters are
    # applied, the actual number of results returned may be less than the
    # specified limit.
    #
    # @option params [Integer] :max_results
    #   Maximum number of findings to return in a single request (default:
    #   50).
    #
    # @option params [String] :pentest_job_id
    #   Identifier of the pentest job to list findings for.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [String] :next_token
    #   Token for pagination.
    #
    # @option params [String] :risk_level
    #   Filter findings by risk level.
    #
    # @option params [String] :status
    #   Filter findings by status.
    #
    # @option params [String] :confidence
    #   Filter findings by confidence level.
    #
    # @option params [String] :name
    #   Filter findings by name (case-insensitive substring search).
    #
    # @option params [String] :risk_type
    #   Filter findings by risk type.
    #
    # @return [Types::ListPentestFindingsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestFindingsOutput#findings_summaries #findings_summaries} => Array&lt;Types::PentestFindingSummary&gt;
    #   * {Types::ListPentestFindingsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_findings({
    #     max_results: 1,
    #     pentest_job_id: "String",
    #     environment_id: "ListPentestFindingsInputEnvironmentIdString", # required
    #     next_token: "NextToken",
    #     risk_level: "LOW", # accepts LOW, MEDIUM, HIGH, CRITICAL, INFORMATIONAL, UNKNOWN
    #     status: "ACTIVE", # accepts ACTIVE, RESOLVED, ACCEPTED, FALSE_POSITIVE
    #     confidence: "LOW", # accepts LOW, MEDIUM, HIGH, UNCONFIRMED, FALSE_POSITIVE
    #     name: "String",
    #     risk_type: "String",
    #   })
    #
    # @example Response structure
    #
    #   resp.findings_summaries #=> Array
    #   resp.findings_summaries[0].finding_id #=> String
    #   resp.findings_summaries[0].environment_id #=> String
    #   resp.findings_summaries[0].pentest_id #=> String
    #   resp.findings_summaries[0].pentest_job_id #=> String
    #   resp.findings_summaries[0].name #=> String
    #   resp.findings_summaries[0].status #=> String, one of "ACTIVE", "RESOLVED", "ACCEPTED", "FALSE_POSITIVE"
    #   resp.findings_summaries[0].risk_type #=> String
    #   resp.findings_summaries[0].risk_level #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL", "INFORMATIONAL", "UNKNOWN"
    #   resp.findings_summaries[0].confidence #=> String, one of "LOW", "MEDIUM", "HIGH", "UNCONFIRMED", "FALSE_POSITIVE"
    #   resp.findings_summaries[0].created_at #=> Time
    #   resp.findings_summaries[0].updated_at #=> Time
    #   resp.findings_summaries[0].validation_status #=> String, one of "CONFIRMED", "NOT_REPRODUCED", "VALIDATION_FAILED", "VALIDATING", "NOT_VALIDATED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestFindings AWS API Documentation
    #
    # @overload list_pentest_findings(params = {})
    # @param [Hash] params ({})
    def list_pentest_findings(params = {}, options = {})
      req = build_request(:list_pentest_findings, params)
      req.send_request(options)
    end

    # Lists the integrated resources for an Environment.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [String] :integration_id
    #   Filter integrated resources by a specific integration.
    #
    # @option params [String] :resource_type
    #   Filter integrated resources by resource type.
    #
    # @option params [String] :next_token
    #   A token to use for paginating results that are returned in the
    #   response. Set the value of this parameter to null for the first
    #   request. For subsequent calls, use the nextToken value returned from
    #   the previous request.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @return [Types::ListPentestIntegratedResourcesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestIntegratedResourcesOutput#integrated_resource_summaries #integrated_resource_summaries} => Array&lt;Types::PentestIntegratedResourceSummary&gt;
    #   * {Types::ListPentestIntegratedResourcesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_integrated_resources({
    #     environment_id: "ListPentestIntegratedResourcesInputEnvironmentIdString", # required
    #     integration_id: "PentestIntegrationId",
    #     resource_type: "CODE_REPOSITORY", # accepts CODE_REPOSITORY
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.integrated_resource_summaries #=> Array
    #   resp.integrated_resource_summaries[0].integration_id #=> String
    #   resp.integrated_resource_summaries[0].resource.github_repository.name #=> String
    #   resp.integrated_resource_summaries[0].resource.github_repository.provider_resource_id #=> String
    #   resp.integrated_resource_summaries[0].resource.github_repository.owner #=> String
    #   resp.integrated_resource_summaries[0].resource.github_repository.reference #=> String
    #   resp.integrated_resource_summaries[0].resource.github_repository.instance_url #=> String
    #   resp.integrated_resource_summaries[0].resource.github_repository.access_type #=> String, one of "PRIVATE", "PUBLIC"
    #   resp.integrated_resource_summaries[0].resource.gitlab_repository.name #=> String
    #   resp.integrated_resource_summaries[0].resource.gitlab_repository.provider_resource_id #=> String
    #   resp.integrated_resource_summaries[0].resource.gitlab_repository.namespace #=> String
    #   resp.integrated_resource_summaries[0].resource.gitlab_repository.reference #=> String
    #   resp.integrated_resource_summaries[0].resource.gitlab_repository.instance_url #=> String
    #   resp.integrated_resource_summaries[0].resource.gitlab_repository.access_type #=> String, one of "PRIVATE", "PUBLIC"
    #   resp.integrated_resource_summaries[0].capabilities.github.remediate_code #=> Boolean
    #   resp.integrated_resource_summaries[0].capabilities.gitlab.remediate_code #=> Boolean
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestIntegratedResources AWS API Documentation
    #
    # @overload list_pentest_integrated_resources(params = {})
    # @param [Hash] params ({})
    def list_pentest_integrated_resources(params = {}, options = {})
      req = build_request(:list_pentest_integrated_resources, params)
      req.send_request(options)
    end

    # Lists tasks associated with a specific pentest job.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [Integer] :max_results
    #   Maximum number of tasks to return in a single request.
    #
    # @option params [required, String] :pentest_job_id
    #   Identifier of the pentest job whose tasks to list.
    #
    # @option params [String] :step_name
    #   Filter tasks by step name.
    #
    # @option params [String] :category_name
    #   Filter tasks by category name.
    #
    # @option params [String] :next_token
    #   Token for pagination to retrieve the next set of results.
    #
    # @return [Types::ListPentestJobTasksOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestJobTasksOutput#task_summaries #task_summaries} => Array&lt;Types::PentestTaskSummary&gt;
    #   * {Types::ListPentestJobTasksOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_job_tasks({
    #     environment_id: "ListPentestJobTasksInputEnvironmentIdString", # required
    #     max_results: 1,
    #     pentest_job_id: "String", # required
    #     step_name: "PREFLIGHT", # accepts PREFLIGHT, STATIC_ANALYSIS, PENTEST, FINALIZING
    #     category_name: "String",
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.task_summaries #=> Array
    #   resp.task_summaries[0].task_id #=> String
    #   resp.task_summaries[0].pentest_id #=> String
    #   resp.task_summaries[0].pentest_job_id #=> String
    #   resp.task_summaries[0].environment_id #=> String
    #   resp.task_summaries[0].title #=> String
    #   resp.task_summaries[0].risk_type #=> String, one of "CROSS_SITE_SCRIPTING", "DEFAULT_CREDENTIALS", "INSECURE_DIRECT_OBJECT_REFERENCE", "PRIVILEGE_ESCALATION", "SERVER_SIDE_TEMPLATE_INJECTION", "COMMAND_INJECTION", "CODE_INJECTION", "SQL_INJECTION", "ARBITRARY_FILE_UPLOAD", "INSECURE_DESERIALIZATION", "LOCAL_FILE_INCLUSION", "INFORMATION_DISCLOSURE", "PATH_TRAVERSAL", "SERVER_SIDE_REQUEST_FORGERY", "JSON_WEB_TOKEN_VULNERABILITIES", "XML_EXTERNAL_ENTITY", "FILE_DELETION", "OTHER", "GRAPHQL_VULNERABILITIES", "BUSINESS_LOGIC_VULNERABILITIES", "CRYPTOGRAPHIC_VULNERABILITIES", "DENIAL_OF_SERVICE", "FILE_ACCESS", "FILE_CREATION", "DATABASE_MODIFICATION", "DATABASE_ACCESS", "OUTBOUND_SERVICE_REQUEST", "UNKNOWN"
    #   resp.task_summaries[0].execution_status #=> String, one of "IN_PROGRESS", "ABORTED", "COMPLETED", "INTERNAL_ERROR", "FAILED"
    #   resp.task_summaries[0].created_at #=> Time
    #   resp.task_summaries[0].updated_at #=> Time
    #   resp.task_summaries[0].task_hours #=> Float
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestJobTasks AWS API Documentation
    #
    # @overload list_pentest_job_tasks(params = {})
    # @param [Hash] params ({})
    def list_pentest_job_tasks(params = {}, options = {})
      req = build_request(:list_pentest_job_tasks, params)
      req.send_request(options)
    end

    # Lists penetration test jobs associated with a penetration test.
    #
    # @option params [Integer] :max_results
    #   Maximum number of pentest jobs to return in a single request.
    #
    # @option params [required, String] :pentest_id
    #   Identifier of the pentest for which to retrieve associated jobs.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [String] :next_token
    #   Token for pagination.
    #
    # @option params [String] :job_type
    #   Optional filter that returns only pentest jobs of the given type.
    #
    # @return [Types::ListPentestJobsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestJobsOutput#pentest_job_summaries #pentest_job_summaries} => Array&lt;Types::PentestJobSummary&gt;
    #   * {Types::ListPentestJobsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_jobs({
    #     max_results: 1,
    #     pentest_id: "String", # required
    #     environment_id: "ListPentestJobsInputEnvironmentIdString", # required
    #     next_token: "NextToken",
    #     job_type: "FULL", # accepts FULL, REVALIDATION
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_job_summaries #=> Array
    #   resp.pentest_job_summaries[0].pentest_job_id #=> String
    #   resp.pentest_job_summaries[0].pentest_id #=> String
    #   resp.pentest_job_summaries[0].title #=> String
    #   resp.pentest_job_summaries[0].status #=> String, one of "IN_PROGRESS", "STOPPING", "STOPPED", "FAILED", "COMPLETED"
    #   resp.pentest_job_summaries[0].created_at #=> Time
    #   resp.pentest_job_summaries[0].updated_at #=> Time
    #   resp.pentest_job_summaries[0].job_type #=> String, one of "FULL", "REVALIDATION"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestJobs AWS API Documentation
    #
    # @overload list_pentest_jobs(params = {})
    # @param [Hash] params ({})
    def list_pentest_jobs(params = {}, options = {})
      req = build_request(:list_pentest_jobs, params)
      req.send_request(options)
    end

    # Lists pentest threat model runs for a pentest.
    #
    # @option params [required, String] :pentest_id
    #   Identifier of the parent pentest whose threat model runs to list.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   A token to use for paginating results that are returned in the
    #   response. Set the value of this parameter to null for the first
    #   request. For subsequent calls, use the nextToken value returned from
    #   the previous request.
    #
    # @return [Types::ListPentestThreatModelRunsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestThreatModelRunsOutput#pentest_threat_model_run_summaries #pentest_threat_model_run_summaries} => Array&lt;Types::PentestThreatModelRunSummary&gt;
    #   * {Types::ListPentestThreatModelRunsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_threat_model_runs({
    #     pentest_id: "String", # required
    #     environment_id: "ListPentestThreatModelRunsInputEnvironmentIdString", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_threat_model_run_summaries #=> Array
    #   resp.pentest_threat_model_run_summaries[0].pentest_threat_model_run_id #=> String
    #   resp.pentest_threat_model_run_summaries[0].pentest_id #=> String
    #   resp.pentest_threat_model_run_summaries[0].environment_id #=> String
    #   resp.pentest_threat_model_run_summaries[0].title #=> String
    #   resp.pentest_threat_model_run_summaries[0].status #=> String, one of "IN_PROGRESS", "STOPPING", "STOPPED", "FAILED", "COMPLETED"
    #   resp.pentest_threat_model_run_summaries[0].created_at #=> Time
    #   resp.pentest_threat_model_run_summaries[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestThreatModelRuns AWS API Documentation
    #
    # @overload list_pentest_threat_model_runs(params = {})
    # @param [Hash] params ({})
    def list_pentest_threat_model_runs(params = {}, options = {})
      req = build_request(:list_pentest_threat_model_runs, params)
      req.send_request(options)
    end

    # Lists the threats from a pentest threat model run.
    #
    # @option params [required, String] :pentest_threat_model_run_id
    #   Identifier of the pentest threat model run.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [String] :next_token
    #   Pagination token.
    #
    # @option params [Integer] :max_results
    #   Maximum number of threats to return.
    #
    # @return [Types::ListPentestThreatsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestThreatsOutput#threats #threats} => Array&lt;Types::PentestThreatSummary&gt;
    #   * {Types::ListPentestThreatsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentest_threats({
    #     pentest_threat_model_run_id: "String", # required
    #     environment_id: "ListPentestThreatsInputEnvironmentIdString", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.threats #=> Array
    #   resp.threats[0].threat_id #=> String
    #   resp.threats[0].pentest_threat_model_run_id #=> String
    #   resp.threats[0].title #=> String
    #   resp.threats[0].statement #=> String
    #   resp.threats[0].severity #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "INFO"
    #   resp.threats[0].status #=> String, one of "OPEN", "RESOLVED", "DISMISSED"
    #   resp.threats[0].stride #=> Array
    #   resp.threats[0].stride[0] #=> String, one of "SPOOFING", "TAMPERING", "REPUDIATION", "INFORMATION_DISCLOSURE", "DENIAL_OF_SERVICE", "ELEVATION_OF_PRIVILEGE"
    #   resp.threats[0].created_by #=> String, one of "CUSTOMER", "AGENT"
    #   resp.threats[0].created_at #=> Time
    #   resp.threats[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestThreats AWS API Documentation
    #
    # @overload list_pentest_threats(params = {})
    # @param [Hash] params ({})
    def list_pentest_threats(params = {}, options = {})
      req = build_request(:list_pentest_threats, params)
      req.send_request(options)
    end

    # Lists penetration tests in an Environment.
    #
    # @option params [Integer] :max_results
    #   Maximum number of pentests to return in a single request.
    #
    # @option params [String] :next_token
    #   Token for pagination.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @return [Types::ListPentestsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPentestsOutput#pentest_summaries #pentest_summaries} => Array&lt;Types::PentestSummary&gt;
    #   * {Types::ListPentestsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pentests({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     environment_id: "ListPentestsInputEnvironmentIdString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_summaries #=> Array
    #   resp.pentest_summaries[0].pentest_id #=> String
    #   resp.pentest_summaries[0].environment_id #=> String
    #   resp.pentest_summaries[0].title #=> String
    #   resp.pentest_summaries[0].created_at #=> Time
    #   resp.pentest_summaries[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentests AWS API Documentation
    #
    # @overload list_pentests(params = {})
    # @param [Hash] params ({})
    def list_pentests(params = {}, options = {})
      req = build_request(:list_pentests, params)
      req.send_request(options)
    end

    # Lists customer-managed and service-managed policies visible to the
    # calling account in the current Region.
    #
    # @option params [String] :policy_type
    #   Filters the response by policy ownership. When omitted, both
    #   customer-managed and service-managed policies are returned.
    #
    # @option params [Integer] :max_results
    #   The maximum number of policies to return, from 1 to 100.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call, to get the next page of
    #   policies.
    #
    # @return [Types::ListSupplyChainPoliciesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSupplyChainPoliciesResponse#policies #policies} => Array&lt;Types::PolicyListEntry&gt;
    #   * {Types::ListSupplyChainPoliciesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_supply_chain_policies({
    #     policy_type: "CUSTOMER_MANAGED", # accepts CUSTOMER_MANAGED, SERVICE_MANAGED
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.policies #=> Array
    #   resp.policies[0].policy.id #=> String
    #   resp.policies[0].policy.policy_type #=> String, one of "CUSTOMER_MANAGED", "SERVICE_MANAGED"
    #   resp.policies[0].policy.arn #=> String
    #   resp.policies[0].policy.name #=> String
    #   resp.policies[0].policy.created_at #=> Time
    #   resp.policies[0].policy.updated_at #=> Time
    #   resp.policies[0].managed_policy.id #=> String
    #   resp.policies[0].managed_policy.policy_type #=> String, one of "CUSTOMER_MANAGED", "SERVICE_MANAGED"
    #   resp.policies[0].managed_policy.arn #=> String
    #   resp.policies[0].managed_policy.managed_by #=> String
    #   resp.policies[0].managed_policy.name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListSupplyChainPolicies AWS API Documentation
    #
    # @overload list_supply_chain_policies(params = {})
    # @param [Hash] params ({})
    def list_supply_chain_policies(params = {}, options = {})
      req = build_request(:list_supply_chain_policies, params)
      req.send_request(options)
    end

    # Lists policy exceptions owned by the calling account in the current
    # Region.
    #
    # @option params [Integer] :max_results
    #   The maximum number of policy exceptions to return, from 1 to 100.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call, to get the next page of policy
    #   exceptions.
    #
    # @return [Types::ListSupplyChainPolicyExceptionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSupplyChainPolicyExceptionsResponse#exceptions #exceptions} => Array&lt;Types::PolicyExceptionSummary&gt;
    #   * {Types::ListSupplyChainPolicyExceptionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_supply_chain_policy_exceptions({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.exceptions #=> Array
    #   resp.exceptions[0].id #=> String
    #   resp.exceptions[0].arn #=> String
    #   resp.exceptions[0].name #=> String
    #   resp.exceptions[0].policy_arn #=> String
    #   resp.exceptions[0].rule_ids #=> Array
    #   resp.exceptions[0].rule_ids[0] #=> String
    #   resp.exceptions[0].status #=> String, one of "ACTIVE", "EXPIRED"
    #   resp.exceptions[0].expires_at #=> Time
    #   resp.exceptions[0].created_at #=> Time
    #   resp.exceptions[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListSupplyChainPolicyExceptions AWS API Documentation
    #
    # @overload list_supply_chain_policy_exceptions(params = {})
    # @param [Hash] params ({})
    def list_supply_chain_policy_exceptions(params = {}, options = {})
      req = build_request(:list_supply_chain_policy_exceptions, params)
      req.send_request(options)
    end

    # Returns the tags on a Continuum resource.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource whose tags to return.
    #
    # @return [Types::ListTagsForResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "TaggableResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Lists target domains.
    #
    # @option params [String] :next_token
    #   Token for pagination.
    #
    # @option params [Integer] :max_results
    #   Maximum number of target domains to return.
    #
    # @return [Types::ListTargetDomainsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTargetDomainsOutput#target_domain_summaries #target_domain_summaries} => Array&lt;Types::TargetDomainSummary&gt;
    #   * {Types::ListTargetDomainsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_target_domains({
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.target_domain_summaries #=> Array
    #   resp.target_domain_summaries[0].target_domain_id #=> String
    #   resp.target_domain_summaries[0].domain_name #=> String
    #   resp.target_domain_summaries[0].verification_status #=> String, one of "PENDING", "VERIFIED", "FAILED", "UNREACHABLE"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListTargetDomains AWS API Documentation
    #
    # @overload list_target_domains(params = {})
    # @param [Hash] params ({})
    def list_target_domains(params = {}, options = {})
      req = build_request(:list_target_domains, params)
      req.send_request(options)
    end

    # Creates or replaces the resource policy attached to a Continuum
    # resource.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [String] :policy
    #   The resource policy document to attach.
    #
    #   The following example policy allows the specified AWS account (the
    #   environment account) to call
    #   `continuum:GetCollectorDataAccessAuthorization` on the collector
    #   identified by the resource ARN. This authorizes cross-account
    #   collector data access.
    #
    # @option params [String] :expected_revision_id
    #   The identifier of the expected Revision.
    #
    # @return [Types::PutResourcePolicyOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutResourcePolicyOutput#arn #arn} => String
    #   * {Types::PutResourcePolicyOutput#policy #policy} => String
    #   * {Types::PutResourcePolicyOutput#revision_id #revision_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_resource_policy({
    #     arn: "ResourcePolicyTargetArn", # required
    #     policy: "ResourcePolicyInputDocument",
    #     expected_revision_id: "ResourcePolicyRevisionId",
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.policy #=> String
    #   resp.revision_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PutResourcePolicy AWS API Documentation
    #
    # @overload put_resource_policy(params = {})
    # @param [Hash] params ({})
    def put_resource_policy(params = {}, options = {})
      req = build_request(:put_resource_policy, params)
      req.send_request(options)
    end

    # Starts an OAuth authorization for a new integration and returns the
    # values the caller sends to the provider's authorization endpoint. The
    # authorization belongs to the calling AWS account, can be redeemed once
    # by CreateIntegration from that same account, and expires after ten
    # minutes.
    #
    # @option params [required, String] :provider_type
    #   Provider to authorize.
    #
    # @option params [String] :name
    #   The name of the resource.
    #
    # @return [Types::StartIntegrationAuthorizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartIntegrationAuthorizationOutput#state #state} => String
    #   * {Types::StartIntegrationAuthorizationOutput#code_challenge #code_challenge} => String
    #   * {Types::StartIntegrationAuthorizationOutput#code_challenge_method #code_challenge_method} => String
    #   * {Types::StartIntegrationAuthorizationOutput#expires_at #expires_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_integration_authorization({
    #     provider_type: "GITHUB", # required, accepts GITHUB
    #     name: "IntegrationName",
    #   })
    #
    # @example Response structure
    #
    #   resp.state #=> String
    #   resp.code_challenge #=> String
    #   resp.code_challenge_method #=> String, one of "S256"
    #   resp.expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartIntegrationAuthorization AWS API Documentation
    #
    # @overload start_integration_authorization(params = {})
    # @param [Hash] params ({})
    def start_integration_authorization(params = {}, options = {})
      req = build_request(:start_integration_authorization, params)
      req.send_request(options)
    end

    # Start code remediation for the findings.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, String] :pentest_job_id
    #   Identifier of the pentest job to start code remediation for.
    #
    # @option params [required, Array<String>] :finding_ids
    #   Identifiers of the findings to start code remediation for.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_pentest_code_remediation({
    #     environment_id: "StartPentestCodeRemediationInputEnvironmentIdString", # required
    #     pentest_job_id: "String", # required
    #     finding_ids: ["String"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestCodeRemediation AWS API Documentation
    #
    # @overload start_pentest_code_remediation(params = {})
    # @param [Hash] params ({})
    def start_pentest_code_remediation(params = {}, options = {})
      req = build_request(:start_pentest_code_remediation, params)
      req.send_request(options)
    end

    # Initiates the execution of a penetration test.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, String] :pentest_id
    #   Identifier of the pentest to execute.
    #
    # @option params [String] :job_type
    #   Type of job execution. Defaults to FULL if not specified.
    #
    # @option params [Array<String>] :selected_finding_ids
    #   List of finding IDs to revalidate. Required when jobType is
    #   REVALIDATION.
    #
    # @return [Types::StartPentestJobOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartPentestJobOutput#title #title} => String
    #   * {Types::StartPentestJobOutput#status #status} => String
    #   * {Types::StartPentestJobOutput#created_at #created_at} => Time
    #   * {Types::StartPentestJobOutput#updated_at #updated_at} => Time
    #   * {Types::StartPentestJobOutput#pentest_id #pentest_id} => String
    #   * {Types::StartPentestJobOutput#pentest_job_id #pentest_job_id} => String
    #   * {Types::StartPentestJobOutput#environment_id #environment_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_pentest_job({
    #     environment_id: "StartPentestJobInputEnvironmentIdString", # required
    #     pentest_id: "String", # required
    #     job_type: "FULL", # accepts FULL, REVALIDATION
    #     selected_finding_ids: ["String"],
    #   })
    #
    # @example Response structure
    #
    #   resp.title #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "STOPPING", "STOPPED", "FAILED", "COMPLETED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.pentest_id #=> String
    #   resp.pentest_job_id #=> String
    #   resp.environment_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestJob AWS API Documentation
    #
    # @overload start_pentest_job(params = {})
    # @param [Hash] params ({})
    def start_pentest_job(params = {}, options = {})
      req = build_request(:start_pentest_job, params)
      req.send_request(options)
    end

    # Starts a threat model run for a pentest.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, String] :pentest_id
    #   Identifier of the pentest to generate a threat model run for.
    #
    # @return [Types::StartPentestThreatModelRunOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartPentestThreatModelRunOutput#pentest_threat_model_run_id #pentest_threat_model_run_id} => String
    #   * {Types::StartPentestThreatModelRunOutput#pentest_id #pentest_id} => String
    #   * {Types::StartPentestThreatModelRunOutput#environment_id #environment_id} => String
    #   * {Types::StartPentestThreatModelRunOutput#title #title} => String
    #   * {Types::StartPentestThreatModelRunOutput#status #status} => String
    #   * {Types::StartPentestThreatModelRunOutput#created_at #created_at} => Time
    #   * {Types::StartPentestThreatModelRunOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_pentest_threat_model_run({
    #     environment_id: "StartPentestThreatModelRunInputEnvironmentIdString", # required
    #     pentest_id: "String", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_threat_model_run_id #=> String
    #   resp.pentest_id #=> String
    #   resp.environment_id #=> String
    #   resp.title #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "STOPPING", "STOPPED", "FAILED", "COMPLETED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestThreatModelRun AWS API Documentation
    #
    # @overload start_pentest_threat_model_run(params = {})
    # @param [Hash] params ({})
    def start_pentest_threat_model_run(params = {}, options = {})
      req = build_request(:start_pentest_threat_model_run, params)
      req.send_request(options)
    end

    # Stops the execution of a running penetration test.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, String] :pentest_job_id
    #   Identifier of the pentest job to stop.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_pentest_job({
    #     environment_id: "StopPentestJobInputEnvironmentIdString", # required
    #     pentest_job_id: "String", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StopPentestJob AWS API Documentation
    #
    # @overload stop_pentest_job(params = {})
    # @param [Hash] params ({})
    def stop_pentest_job(params = {}, options = {})
      req = build_request(:stop_pentest_job, params)
      req.send_request(options)
    end

    # Stops a running pentest threat model run.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, String] :pentest_threat_model_run_id
    #   Unique identifier of the pentest threat model run to stop.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_pentest_threat_model_run({
    #     environment_id: "StopPentestThreatModelRunInputEnvironmentIdString", # required
    #     pentest_threat_model_run_id: "String", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StopPentestThreatModelRun AWS API Documentation
    #
    # @overload stop_pentest_threat_model_run(params = {})
    # @param [Hash] params ({})
    def stop_pentest_threat_model_run(params = {}, options = {})
      req = build_request(:stop_pentest_threat_model_run, params)
      req.send_request(options)
    end

    # Adds tags to a Continuum resource, or changes the values of tags that
    # it already has. Tags that the request doesn't name stay as they are.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to tag.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The tags to add, as a map of tag keys to tag values.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "TaggableResourceArn", # required
    #     tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes tags from a Continuum resource. A key that the resource
    # doesn't have is ignored.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to untag.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to remove.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "TaggableResourceArn", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the customer-controlled mutable properties of a Collector.
    # Only the name and Kubernetes cluster IAM role can be changed.
    #
    # @option params [required, String] :collector_id
    #   The identifier of the collector.
    #
    # @option params [String] :name
    #   The name of the resource.
    #
    # @option params [Types::KubernetesClusterRoleUpdate] :kubernetes_cluster_role
    #   The kubernetes Cluster Role.
    #
    # @return [Types::UpdateCollectorOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateCollectorOutput#collector_id #collector_id} => String
    #   * {Types::UpdateCollectorOutput#collector_arn #collector_arn} => String
    #   * {Types::UpdateCollectorOutput#type #type} => String
    #   * {Types::UpdateCollectorOutput#status #status} => String
    #   * {Types::UpdateCollectorOutput#config_recorder_arn #config_recorder_arn} => String
    #   * {Types::UpdateCollectorOutput#kubernetes_cluster_role_arn #kubernetes_cluster_role_arn} => String
    #   * {Types::UpdateCollectorOutput#created_at #created_at} => Time
    #   * {Types::UpdateCollectorOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_collector({
    #     collector_id: "CollectorId", # required
    #     name: "CollectorName",
    #     kubernetes_cluster_role: {
    #       set: {
    #         role_arn: "KubernetesClusterRoleArn", # required
    #         external_id: "KubernetesClusterExternalId",
    #       },
    #       remove: {
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.collector_id #=> String
    #   resp.collector_arn #=> String
    #   resp.type #=> String, one of "AWS_COLLECTOR"
    #   resp.status #=> String, one of "ACTIVE", "PENDING_DELETION"
    #   resp.config_recorder_arn #=> String
    #   resp.kubernetes_cluster_role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateCollector AWS API Documentation
    #
    # @overload update_collector(params = {})
    # @param [Hash] params ({})
    def update_collector(params = {}, options = {})
      req = build_request(:update_collector, params)
      req.send_request(options)
    end

    # Updates the customer-controlled mutable properties of an environment.
    # Only the name, the environment's S3 integration source and repository
    # selections, its scan frequency, its network policy, and its patch
    # creation policy can be changed.
    #
    # @option params [required, String] :environment_id
    #   The identifier of the environment.
    #
    # @option params [String] :name
    #   The name of the resource.
    #
    # @option params [Types::UpdateEnvironmentConfiguration] :configuration
    #   The configuration.
    #
    # @return [Types::UpdateEnvironmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateEnvironmentOutput#environment_id #environment_id} => String
    #   * {Types::UpdateEnvironmentOutput#environment_arn #environment_arn} => String
    #   * {Types::UpdateEnvironmentOutput#name #name} => String
    #   * {Types::UpdateEnvironmentOutput#status #status} => String
    #   * {Types::UpdateEnvironmentOutput#status_message #status_message} => String
    #   * {Types::UpdateEnvironmentOutput#status_updated_at #status_updated_at} => Time
    #   * {Types::UpdateEnvironmentOutput#created_at #created_at} => Time
    #   * {Types::UpdateEnvironmentOutput#configuration #configuration} => Types::EnvironmentConfigurationDetails
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_environment({
    #     environment_id: "EnvironmentId", # required
    #     name: "EnvironmentName",
    #     configuration: {
    #       code_configuration: {
    #         source_configuration: {
    #           s3_sources: [
    #             {
    #               integration_id: "IntegrationId", # required
    #               code_prefix: "EnvironmentSourcePrefix",
    #               context_prefix: "EnvironmentSourcePrefix",
    #             },
    #           ],
    #           repository_sources: [
    #             {
    #               integration_id: "IntegrationId", # required
    #               repository: "RepositoryName", # required
    #               default_branch: "RepositoryBranch",
    #             },
    #           ],
    #         },
    #         environment_configuration: {
    #           network: {
    #             allowed_domains: ["DomainName"],
    #           },
    #           scan_frequency: "ScanFrequency",
    #           patch_creation_policy: "ENABLED", # accepts ENABLED, DISABLED
    #           focus_mode: "COMPREHENSIVE", # accepts COMPREHENSIVE, FOCUSED
    #           issue_budget: {
    #             max_issues_per_scan: 1, # required
    #           },
    #         },
    #       },
    #       pentest_configuration: {
    #         aws_resources: {
    #           vpcs: [
    #             {
    #               vpc_arn: "PentestVpcArn", # required
    #               security_group_arns: ["PentestSecurityGroupArn"], # required
    #               subnet_arns: ["PentestSubnetArn"], # required
    #             },
    #           ],
    #           log_groups: ["PentestLogGroupArn"],
    #           s3_buckets: ["PentestS3BucketArn"],
    #           secret_arns: ["PentestSecretArn"],
    #           lambda_function_arns: ["PentestLambdaFunctionArn"],
    #           iam_roles: ["PentestIamRoleArn"],
    #         },
    #         target_domain_ids: ["PentestTargetDomainId"],
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_id #=> String
    #   resp.environment_arn #=> String
    #   resp.name #=> String
    #   resp.status #=> String, one of "ACTIVE"
    #   resp.status_message #=> String
    #   resp.status_updated_at #=> Time
    #   resp.created_at #=> Time
    #   resp.configuration.code_configuration.collector_details.collector_data_access_role_arn #=> String
    #   resp.configuration.code_configuration.source_configuration.s3_sources #=> Array
    #   resp.configuration.code_configuration.source_configuration.s3_sources[0].integration_id #=> String
    #   resp.configuration.code_configuration.source_configuration.s3_sources[0].code_prefix #=> String
    #   resp.configuration.code_configuration.source_configuration.s3_sources[0].context_prefix #=> String
    #   resp.configuration.code_configuration.source_configuration.repository_sources #=> Array
    #   resp.configuration.code_configuration.source_configuration.repository_sources[0].integration_id #=> String
    #   resp.configuration.code_configuration.source_configuration.repository_sources[0].repository #=> String
    #   resp.configuration.code_configuration.source_configuration.repository_sources[0].default_branch #=> String
    #   resp.configuration.code_configuration.environment_configuration.network.allowed_domains #=> Array
    #   resp.configuration.code_configuration.environment_configuration.network.allowed_domains[0] #=> String
    #   resp.configuration.code_configuration.environment_configuration.scan_frequency #=> String
    #   resp.configuration.code_configuration.environment_configuration.patch_creation_policy #=> String, one of "ENABLED", "DISABLED"
    #   resp.configuration.code_configuration.environment_configuration.focus_mode #=> String, one of "COMPREHENSIVE", "FOCUSED"
    #   resp.configuration.code_configuration.environment_configuration.issue_budget.max_issues_per_scan #=> Integer
    #   resp.configuration.code_configuration.latest_scan.scan_run_id #=> String
    #   resp.configuration.code_configuration.latest_scan.status #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING", "SUCCEEDED", "FAILED"
    #   resp.configuration.code_configuration.latest_scan.origin #=> String, one of "MANUAL", "SCHEDULED"
    #   resp.configuration.code_configuration.latest_scan.created_at #=> Time
    #   resp.configuration.code_configuration.latest_scan.completed_at #=> Time
    #   resp.configuration.code_configuration.latest_scan.failure_message #=> String
    #   resp.configuration.code_configuration.latest_scan.failure_stage #=> String, one of "SUBMITTED", "WAITING_FOR_BUILD", "BUILDING", "WAITING_FOR_SCAN", "SCANNING"
    #   resp.configuration.pentest_configuration.aws_resources.vpcs #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].vpc_arn #=> String
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].security_group_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].security_group_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].subnet_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.vpcs[0].subnet_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.log_groups #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.log_groups[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.s3_buckets #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.s3_buckets[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.secret_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.secret_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.lambda_function_arns #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.lambda_function_arns[0] #=> String
    #   resp.configuration.pentest_configuration.aws_resources.iam_roles #=> Array
    #   resp.configuration.pentest_configuration.aws_resources.iam_roles[0] #=> String
    #   resp.configuration.pentest_configuration.target_domain_ids #=> Array
    #   resp.configuration.pentest_configuration.target_domain_ids[0] #=> String
    #   resp.configuration.pentest_configuration.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateEnvironment AWS API Documentation
    #
    # @overload update_environment(params = {})
    # @param [Hash] params ({})
    def update_environment(params = {}, options = {})
      req = build_request(:update_environment, params)
      req.send_request(options)
    end

    # Rotates the credentials used by an Amazon S3 integration. Only S3
    # integrations can be updated; GitHub integrations cannot be modified.
    # The integration's name, provider type, and bucket remain fixed.
    #
    # The caller must have iam:PassRole permission for the supplied role,
    # including when only the external ID changes. Continuum verifies that
    # the role can be assumed with the requested external ID and can access
    # the existing bucket before saving both credentials atomically.
    # Omitting externalId preserves its current value. Repeating both
    # current credentials leaves updatedAt unchanged, but still requires
    # authorization and access validation.
    #
    # @option params [required, String] :integration_id
    #   The identifier of the integration.
    #
    # @option params [required, Types::UpdateProviderConfiguration] :provider_configuration
    #   Provider-specific changes to apply. The union member must match the
    #   integration's provider type, and only S3 integrations can be updated.
    #
    # @return [Types::UpdateIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateIntegrationOutput#integration_id #integration_id} => String
    #   * {Types::UpdateIntegrationOutput#integration_arn #integration_arn} => String
    #   * {Types::UpdateIntegrationOutput#name #name} => String
    #   * {Types::UpdateIntegrationOutput#integration_type #integration_type} => String
    #   * {Types::UpdateIntegrationOutput#provider_details #provider_details} => Types::ProviderDetails
    #   * {Types::UpdateIntegrationOutput#created_at #created_at} => Time
    #   * {Types::UpdateIntegrationOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_integration({
    #     integration_id: "IntegrationId", # required
    #     provider_configuration: { # required
    #       s3: {
    #         role_arn: "IntegrationS3RoleArn", # required
    #         external_id: "IntegrationS3ExternalId",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_id #=> String
    #   resp.integration_arn #=> String
    #   resp.name #=> String
    #   resp.integration_type #=> String, one of "GITHUB", "GITLAB", "S3"
    #   resp.provider_details.github.organization_name #=> String
    #   resp.provider_details.gitlab.instance_url #=> String
    #   resp.provider_details.gitlab.target_type #=> String, one of "GROUP", "PROJECT"
    #   resp.provider_details.gitlab.target_path #=> String
    #   resp.provider_details.gitlab.token_rotation #=> String, one of "AUTOMATIC", "NONE"
    #   resp.provider_details.gitlab.expires_at #=> Time
    #   resp.provider_details.s3.bucket #=> String
    #   resp.provider_details.s3.role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateIntegration AWS API Documentation
    #
    # @overload update_integration(params = {})
    # @param [Hash] params ({})
    def update_integration(params = {}, options = {})
      req = build_request(:update_integration, params)
      req.send_request(options)
    end

    # Updates an existing penetration test with new configuration or
    # settings.
    #
    # @option params [required, String] :pentest_id
    #   Identifier of the pentest to update.
    #
    # @option params [String] :title
    #   New title for the pentest.
    #
    # @option params [Types::PentestAssets] :assets
    #   Updated assets to be tested.
    #
    # @option params [Array<String>] :exclude_risk_types
    #   A list of risk types excluded from the pentest execution.
    #
    # @option params [String] :service_role
    #   Updated service role ARN for accessing customer resources.
    #
    # @option params [Types::PentestCloudWatchLog] :log_config
    #   CloudWatch log group and stream prefix where pentest execution logs
    #   are stored.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [Types::PentestNetworkTrafficConfig] :network_traffic_config
    #   Configuration for network traffic filtering.
    #
    # @option params [String] :code_remediation_strategy
    #   Strategy for code remediation on findings.
    #
    # @option params [String] :threat_modeling_strategy
    #   Strategy for threat modeling when the pentest runs.
    #
    # @option params [String] :clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #
    # @option params [Array<String>] :disable_managed_skills
    #   List of managed skills to disable for this pentest.
    #
    # @option params [Types::PentestVpcConfig] :vpc_config
    #   VPC configuration that the security testing environment accesses.
    #
    # @option params [Float] :max_task_hours
    #   Max billable agent-hours for jobs created from this pentest.
    #
    # @return [Types::UpdatePentestOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdatePentestOutput#pentest_id #pentest_id} => String
    #   * {Types::UpdatePentestOutput#title #title} => String
    #   * {Types::UpdatePentestOutput#created_at #created_at} => Time
    #   * {Types::UpdatePentestOutput#updated_at #updated_at} => Time
    #   * {Types::UpdatePentestOutput#assets #assets} => Types::PentestAssets
    #   * {Types::UpdatePentestOutput#exclude_risk_types #exclude_risk_types} => Array&lt;String&gt;
    #   * {Types::UpdatePentestOutput#log_config #log_config} => Types::PentestCloudWatchLog
    #   * {Types::UpdatePentestOutput#environment_id #environment_id} => String
    #   * {Types::UpdatePentestOutput#service_role #service_role} => String
    #   * {Types::UpdatePentestOutput#clean_up_strategy #clean_up_strategy} => String
    #   * {Types::UpdatePentestOutput#max_task_hours #max_task_hours} => Float
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_pentest({
    #     pentest_id: "String", # required
    #     title: "String",
    #     assets: {
    #       endpoints: [
    #         {
    #           uri: "String",
    #         },
    #       ],
    #       actors: [
    #         {
    #           identifier: "String",
    #           uris: ["String"],
    #           authentication: {
    #             provider_type: "SECRETS_MANAGER", # accepts SECRETS_MANAGER, AWS_LAMBDA, AWS_IAM_ROLE
    #             value: "SensitiveAuthenticationValue",
    #           },
    #           description: "String",
    #           enable_email_mfa: false,
    #           mfa_forwarding_address: "SensitiveEmailAddress",
    #         },
    #       ],
    #       documents: [
    #         {
    #           s3_location: "String",
    #         },
    #       ],
    #       source_code: [
    #         {
    #           s3_location: "String",
    #         },
    #       ],
    #       integrated_repositories: [
    #         {
    #           integration_id: "String", # required
    #           provider_resource_id: "PentestProviderResourceId", # required
    #           branch: "String",
    #         },
    #       ],
    #       trusted_ca_certificates: [
    #         {
    #           source: { # required
    #             inline_pem: "PentestCaCertificatePem",
    #             s3_location: "String",
    #           },
    #         },
    #       ],
    #       client_certificates: [
    #         {
    #           name: "PentestClientCertificateName", # required
    #           secret_arn: "String", # required
    #           origins: ["String"], # required
    #         },
    #       ],
    #     },
    #     exclude_risk_types: ["CROSS_SITE_SCRIPTING"], # accepts CROSS_SITE_SCRIPTING, DEFAULT_CREDENTIALS, INSECURE_DIRECT_OBJECT_REFERENCE, PRIVILEGE_ESCALATION, SERVER_SIDE_TEMPLATE_INJECTION, COMMAND_INJECTION, CODE_INJECTION, SQL_INJECTION, ARBITRARY_FILE_UPLOAD, INSECURE_DESERIALIZATION, LOCAL_FILE_INCLUSION, INFORMATION_DISCLOSURE, PATH_TRAVERSAL, SERVER_SIDE_REQUEST_FORGERY, JSON_WEB_TOKEN_VULNERABILITIES, XML_EXTERNAL_ENTITY, FILE_DELETION, OTHER, GRAPHQL_VULNERABILITIES, BUSINESS_LOGIC_VULNERABILITIES, CRYPTOGRAPHIC_VULNERABILITIES, DENIAL_OF_SERVICE, FILE_ACCESS, FILE_CREATION, DATABASE_MODIFICATION, DATABASE_ACCESS, OUTBOUND_SERVICE_REQUEST, UNKNOWN
    #     service_role: "PentestServiceRole",
    #     log_config: {
    #       log_group: "String",
    #       log_stream: "String",
    #     },
    #     environment_id: "UpdatePentestInputEnvironmentIdString", # required
    #     network_traffic_config: {
    #       rules: [
    #         {
    #           effect: "ALLOW", # accepts ALLOW, DENY
    #           pattern: "String",
    #           network_traffic_rule_type: "URL", # accepts URL
    #         },
    #       ],
    #       custom_headers: [
    #         {
    #           name: "String",
    #           value: "SensitiveHeaderValue",
    #         },
    #       ],
    #     },
    #     code_remediation_strategy: "AUTOMATIC", # accepts AUTOMATIC, DISABLED
    #     threat_modeling_strategy: "DISABLED", # accepts DISABLED, ONCE, EVERY_RUN
    #     clean_up_strategy: "BEST_EFFORT_DELETE", # accepts BEST_EFFORT_DELETE, RETAIN_ALL
    #     disable_managed_skills: ["FINDING_PERSONALIZATION"], # accepts FINDING_PERSONALIZATION, LOGIN_OPTIMIZATION
    #     vpc_config: {
    #       vpc_arn: "PentestVpcConfigVpcArn",
    #       security_group_arns: ["PentestVpcConfigSecurityGroupArn"],
    #       subnet_arns: ["PentestVpcConfigSubnetArn"],
    #     },
    #     max_task_hours: 1.0,
    #   })
    #
    # @example Response structure
    #
    #   resp.pentest_id #=> String
    #   resp.title #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.assets.endpoints #=> Array
    #   resp.assets.endpoints[0].uri #=> String
    #   resp.assets.actors #=> Array
    #   resp.assets.actors[0].identifier #=> String
    #   resp.assets.actors[0].uris #=> Array
    #   resp.assets.actors[0].uris[0] #=> String
    #   resp.assets.actors[0].authentication.provider_type #=> String, one of "SECRETS_MANAGER", "AWS_LAMBDA", "AWS_IAM_ROLE"
    #   resp.assets.actors[0].authentication.value #=> String
    #   resp.assets.actors[0].description #=> String
    #   resp.assets.actors[0].enable_email_mfa #=> Boolean
    #   resp.assets.actors[0].mfa_forwarding_address #=> String
    #   resp.assets.documents #=> Array
    #   resp.assets.documents[0].s3_location #=> String
    #   resp.assets.source_code #=> Array
    #   resp.assets.source_code[0].s3_location #=> String
    #   resp.assets.integrated_repositories #=> Array
    #   resp.assets.integrated_repositories[0].integration_id #=> String
    #   resp.assets.integrated_repositories[0].provider_resource_id #=> String
    #   resp.assets.integrated_repositories[0].branch #=> String
    #   resp.assets.trusted_ca_certificates #=> Array
    #   resp.assets.trusted_ca_certificates[0].source.inline_pem #=> String
    #   resp.assets.trusted_ca_certificates[0].source.s3_location #=> String
    #   resp.assets.client_certificates #=> Array
    #   resp.assets.client_certificates[0].name #=> String
    #   resp.assets.client_certificates[0].secret_arn #=> String
    #   resp.assets.client_certificates[0].origins #=> Array
    #   resp.assets.client_certificates[0].origins[0] #=> String
    #   resp.exclude_risk_types #=> Array
    #   resp.exclude_risk_types[0] #=> String, one of "CROSS_SITE_SCRIPTING", "DEFAULT_CREDENTIALS", "INSECURE_DIRECT_OBJECT_REFERENCE", "PRIVILEGE_ESCALATION", "SERVER_SIDE_TEMPLATE_INJECTION", "COMMAND_INJECTION", "CODE_INJECTION", "SQL_INJECTION", "ARBITRARY_FILE_UPLOAD", "INSECURE_DESERIALIZATION", "LOCAL_FILE_INCLUSION", "INFORMATION_DISCLOSURE", "PATH_TRAVERSAL", "SERVER_SIDE_REQUEST_FORGERY", "JSON_WEB_TOKEN_VULNERABILITIES", "XML_EXTERNAL_ENTITY", "FILE_DELETION", "OTHER", "GRAPHQL_VULNERABILITIES", "BUSINESS_LOGIC_VULNERABILITIES", "CRYPTOGRAPHIC_VULNERABILITIES", "DENIAL_OF_SERVICE", "FILE_ACCESS", "FILE_CREATION", "DATABASE_MODIFICATION", "DATABASE_ACCESS", "OUTBOUND_SERVICE_REQUEST", "UNKNOWN"
    #   resp.log_config.log_group #=> String
    #   resp.log_config.log_stream #=> String
    #   resp.environment_id #=> String
    #   resp.service_role #=> String
    #   resp.clean_up_strategy #=> String, one of "BEST_EFFORT_DELETE", "RETAIN_ALL"
    #   resp.max_task_hours #=> Float
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentest AWS API Documentation
    #
    # @overload update_pentest(params = {})
    # @param [Hash] params ({})
    def update_pentest(params = {}, options = {})
      req = build_request(:update_pentest, params)
      req.send_request(options)
    end

    # Updates an existing security finding with new details or status.
    #
    # @option params [required, String] :finding_id
    #   Identifier of the finding to update.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [String] :risk_level
    #   Updated severity level of the identified risk.
    #
    # @option params [String] :status
    #   Updated status of the finding.
    #
    # @option params [String] :customer_note
    #   Optional customer note for the finding.
    #
    # @option params [String] :name
    #   Updated name or title of the finding.
    #
    # @option params [String] :description
    #   Updated description of the security vulnerability.
    #
    # @option params [String] :risk_type
    #   Updated type of security risk identified.
    #
    # @option params [String] :risk_score
    #   Updated risk score associated with the finding.
    #
    # @option params [String] :attack_script
    #   Updated proof-of-concept code demonstrating the vulnerability.
    #
    # @option params [String] :reasoning
    #   Updated justification or evidence for the assigned risk score.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_pentest_finding({
    #     finding_id: "String", # required
    #     environment_id: "UpdatePentestFindingInputEnvironmentIdString", # required
    #     risk_level: "LOW", # accepts LOW, MEDIUM, HIGH, CRITICAL, INFORMATIONAL, UNKNOWN
    #     status: "ACTIVE", # accepts ACTIVE, RESOLVED, ACCEPTED, FALSE_POSITIVE
    #     customer_note: "SensitiveCustomerNote",
    #     name: "String",
    #     description: "SensitiveVulnerabilityDescription",
    #     risk_type: "String",
    #     risk_score: "String",
    #     attack_script: "SensitiveExploitCode",
    #     reasoning: "SensitiveFindingReasoning",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestFinding AWS API Documentation
    #
    # @overload update_pentest_finding(params = {})
    # @param [Hash] params ({})
    def update_pentest_finding(params = {}, options = {})
      req = build_request(:update_pentest_finding, params)
      req.send_request(options)
    end

    # Updates the integrated resources for an Environment.
    #
    # @option params [required, String] :environment_id
    #   ID of the Continuum Environment.
    #
    # @option params [required, String] :integration_id
    #   ID of the integration.
    #
    # @option params [required, Array<Types::PentestIntegratedResourceInputItem>] :items
    #   List of integrated resources.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_pentest_integrated_resources({
    #     environment_id: "UpdatePentestIntegratedResourcesInputEnvironmentIdString", # required
    #     integration_id: "PentestIntegrationId", # required
    #     items: [ # required
    #       {
    #         resource: { # required
    #           github_repository: {
    #             name: "ProviderResourceName", # required
    #             provider_resource_id: "PentestProviderResourceId",
    #             owner: "PentestGitHubOwner", # required
    #           },
    #           gitlab_repository: {
    #             name: "ProviderResourceName", # required
    #             provider_resource_id: "PentestProviderResourceId",
    #             namespace: "PentestGitLabNamespace", # required
    #           },
    #         },
    #         capabilities: {
    #           github: {
    #             remediate_code: false,
    #           },
    #           gitlab: {
    #             remediate_code: false,
    #           },
    #         },
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestIntegratedResources AWS API Documentation
    #
    # @overload update_pentest_integrated_resources(params = {})
    # @param [Hash] params ({})
    def update_pentest_integrated_resources(params = {}, options = {})
      req = build_request(:update_pentest_integrated_resources, params)
      req.send_request(options)
    end

    # Updates an existing policy. You can change the description, add rules,
    # and change rules that have no active policy exception. The name can't
    # be changed, existing rules can't be removed, and rules with an active
    # policy exception can't be changed until the exception expires or is
    # deleted. The policy's ID, ARN, and tags don't change.
    #
    # @option params [required, String] :id
    #   The ID of the policy to update.
    #
    # @option params [required, Types::SupplyChainPolicy] :policy
    #   The updated policy. The name must match the existing name, and the
    #   rules must include every existing rule ID.
    #
    # @return [Types::UpdateSupplyChainPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateSupplyChainPolicyResponse#id #id} => String
    #   * {Types::UpdateSupplyChainPolicyResponse#arn #arn} => String
    #   * {Types::UpdateSupplyChainPolicyResponse#policy #policy} => Types::SupplyChainPolicy
    #   * {Types::UpdateSupplyChainPolicyResponse#created_at #created_at} => Time
    #   * {Types::UpdateSupplyChainPolicyResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_supply_chain_policy({
    #     id: "PolicyId", # required
    #     policy: { # required
    #       name: "PolicyName", # required
    #       description: "PolicyDescription",
    #       rules: [ # required
    #         {
    #           rule_id: "RuleId", # required
    #           enforcement_mode: "AUDIT", # required, accepts AUDIT, ENFORCE
    #           deny_when: { # required
    #             all_of: [ # required
    #               {
    #                 signal: "PACKAGE_IDENTITY", # required, accepts PACKAGE_IDENTITY, INSPECTOR_SEVERITY, KEV, MALICIOUS
    #                 operator: "MATCHES", # required, accepts MATCHES, AT_LEAST, EQUALS, NOT_EQUALS, IN, PRESENT
    #                 value: {
    #                   package_identity: {
    #                     ecosystem: "Ecosystem", # required
    #                     name: "PackageName", # required
    #                     version: "PackageVersion",
    #                     version_range: "PackageVersionRange",
    #                   },
    #                   severity: "LOW", # accepts LOW, MEDIUM, HIGH, CRITICAL, UNTRIAGED
    #                   string_value: "ConditionScalar",
    #                   string_set: ["ConditionScalar"],
    #                 },
    #               },
    #             ],
    #           },
    #         },
    #       ],
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.policy.name #=> String
    #   resp.policy.description #=> String
    #   resp.policy.rules #=> Array
    #   resp.policy.rules[0].rule_id #=> String
    #   resp.policy.rules[0].enforcement_mode #=> String, one of "AUDIT", "ENFORCE"
    #   resp.policy.rules[0].deny_when.all_of #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].signal #=> String, one of "PACKAGE_IDENTITY", "INSPECTOR_SEVERITY", "KEV", "MALICIOUS"
    #   resp.policy.rules[0].deny_when.all_of[0].operator #=> String, one of "MATCHES", "AT_LEAST", "EQUALS", "NOT_EQUALS", "IN", "PRESENT"
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.ecosystem #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.name #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.package_identity.version_range #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.severity #=> String, one of "LOW", "MEDIUM", "HIGH", "CRITICAL", "UNTRIAGED"
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_value #=> String
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set #=> Array
    #   resp.policy.rules[0].deny_when.all_of[0].value.string_set[0] #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateSupplyChainPolicy AWS API Documentation
    #
    # @overload update_supply_chain_policy(params = {})
    # @param [Hash] params ({})
    def update_supply_chain_policy(params = {}, options = {})
      req = build_request(:update_supply_chain_policy, params)
      req.send_request(options)
    end

    # Replaces the mutable fields of an active policy exception: the rules
    # it suppresses, the package it applies to, the justification, and the
    # expiry time. The name and the referenced policy can't be changed, and
    # an expired exception can't be updated. The exception's ID, ARN, and
    # tags don't change.
    #
    # @option params [required, String] :id
    #   The ID of the policy exception to update.
    #
    # @option params [required, Types::SupplyChainPolicyException] :exception
    #   The updated policy exception. The name and policyArn must match the
    #   existing exception.
    #
    # @return [Types::UpdateSupplyChainPolicyExceptionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateSupplyChainPolicyExceptionResponse#id #id} => String
    #   * {Types::UpdateSupplyChainPolicyExceptionResponse#arn #arn} => String
    #   * {Types::UpdateSupplyChainPolicyExceptionResponse#exception #exception} => Types::SupplyChainPolicyException
    #   * {Types::UpdateSupplyChainPolicyExceptionResponse#status #status} => String
    #   * {Types::UpdateSupplyChainPolicyExceptionResponse#created_at #created_at} => Time
    #   * {Types::UpdateSupplyChainPolicyExceptionResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_supply_chain_policy_exception({
    #     id: "PolicyExceptionId", # required
    #     exception: { # required
    #       name: "ExceptionName", # required
    #       policy_arn: "PolicyReferenceArn", # required
    #       rule_ids: ["RuleId"], # required
    #       package: { # required
    #         ecosystem: "Ecosystem", # required
    #         name: "PackageName", # required
    #         version: "PackageVersion",
    #         version_range: "PackageVersionRange",
    #       },
    #       justification: "Justification", # required
    #       expires_at: Time.now, # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.exception.name #=> String
    #   resp.exception.policy_arn #=> String
    #   resp.exception.rule_ids #=> Array
    #   resp.exception.rule_ids[0] #=> String
    #   resp.exception.package.ecosystem #=> String
    #   resp.exception.package.name #=> String
    #   resp.exception.package.version #=> String
    #   resp.exception.package.version_range #=> String
    #   resp.exception.justification #=> String
    #   resp.exception.expires_at #=> Time
    #   resp.status #=> String, one of "ACTIVE", "EXPIRED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateSupplyChainPolicyException AWS API Documentation
    #
    # @overload update_supply_chain_policy_exception(params = {})
    # @param [Hash] params ({})
    def update_supply_chain_policy_exception(params = {}, options = {})
      req = build_request(:update_supply_chain_policy_exception, params)
      req.send_request(options)
    end

    # Updates a target domain record.
    #
    # @option params [required, String] :target_domain_id
    #   Unique identifier of the created target domain.
    #
    # @option params [required, String] :verification_method
    #   Verification method for the target domain.
    #
    # @return [Types::UpdateTargetDomainOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateTargetDomainOutput#target_domain_id #target_domain_id} => String
    #   * {Types::UpdateTargetDomainOutput#domain_name #domain_name} => String
    #   * {Types::UpdateTargetDomainOutput#verification_status #verification_status} => String
    #   * {Types::UpdateTargetDomainOutput#verification_status_reason #verification_status_reason} => String
    #   * {Types::UpdateTargetDomainOutput#verification_details #verification_details} => Types::TargetDomainVerificationDetails
    #   * {Types::UpdateTargetDomainOutput#created_at #created_at} => Time
    #   * {Types::UpdateTargetDomainOutput#verified_at #verified_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_target_domain({
    #     target_domain_id: "TargetDomainId", # required
    #     verification_method: "DNS_TXT", # required, accepts DNS_TXT, HTTP_ROUTE, PRIVATE_VPC
    #   })
    #
    # @example Response structure
    #
    #   resp.target_domain_id #=> String
    #   resp.domain_name #=> String
    #   resp.verification_status #=> String, one of "PENDING", "VERIFIED", "FAILED", "UNREACHABLE"
    #   resp.verification_status_reason #=> String
    #   resp.verification_details.method #=> String, one of "DNS_TXT", "HTTP_ROUTE", "PRIVATE_VPC"
    #   resp.verification_details.dns_txt.token #=> String
    #   resp.verification_details.dns_txt.dns_record_name #=> String
    #   resp.verification_details.dns_txt.dns_record_type #=> String, one of "TXT"
    #   resp.verification_details.http_route.token #=> String
    #   resp.verification_details.http_route.route_path #=> String
    #   resp.created_at #=> Time
    #   resp.verified_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateTargetDomain AWS API Documentation
    #
    # @overload update_target_domain(params = {})
    # @param [Hash] params ({})
    def update_target_domain(params = {}, options = {})
      req = build_request(:update_target_domain, params)
      req.send_request(options)
    end

    # Verify ownership for a registered target domain.
    #
    # @option params [required, String] :target_domain_id
    #   Unique identifier of the target domain.
    #
    # @return [Types::VerifyTargetDomainOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::VerifyTargetDomainOutput#target_domain_id #target_domain_id} => String
    #   * {Types::VerifyTargetDomainOutput#domain_name #domain_name} => String
    #   * {Types::VerifyTargetDomainOutput#created_at #created_at} => Time
    #   * {Types::VerifyTargetDomainOutput#updated_at #updated_at} => Time
    #   * {Types::VerifyTargetDomainOutput#verified_at #verified_at} => Time
    #   * {Types::VerifyTargetDomainOutput#status #status} => String
    #   * {Types::VerifyTargetDomainOutput#verification_status_reason #verification_status_reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.verify_target_domain({
    #     target_domain_id: "TargetDomainId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.target_domain_id #=> String
    #   resp.domain_name #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.verified_at #=> Time
    #   resp.status #=> String, one of "PENDING", "VERIFIED", "FAILED", "UNREACHABLE"
    #   resp.verification_status_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/VerifyTargetDomain AWS API Documentation
    #
    # @overload verify_target_domain(params = {})
    # @param [Hash] params ({})
    def verify_target_domain(params = {}, options = {})
      req = build_request(:verify_target_domain, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::Continuum')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-continuum'
      context[:gem_version] = '1.14.0'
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
    # | waiter_name         | params                 | :delay   | :max_attempts |
    # | ------------------- | ---------------------- | -------- | ------------- |
    # | code_scan_succeeded | {Client#get_code_scan} | 60       | 480           |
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
        code_scan_succeeded: Waiters::CodeScanSucceeded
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
