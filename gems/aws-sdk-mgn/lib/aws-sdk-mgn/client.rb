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

module Aws::Mgn
  # An API client for Mgn.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::Mgn::Client.new(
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

    @identifier = :mgn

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
    add_plugin(Aws::Mgn::Plugins::Endpoints)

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
    #   @option options [Aws::Mgn::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::Mgn::EndpointParameters`.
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

    # Archive application.
    #
    # @option params [required, String] :application_id
    #   Application ID.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Application] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Application#application_id #application_id} => String
    #   * {Types::Application#arn #arn} => String
    #   * {Types::Application#name #name} => String
    #   * {Types::Application#description #description} => String
    #   * {Types::Application#is_archived #is_archived} => Boolean
    #   * {Types::Application#application_aggregated_status #application_aggregated_status} => Types::ApplicationAggregatedStatus
    #   * {Types::Application#creation_date_time #creation_date_time} => String
    #   * {Types::Application#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Application#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::Application#wave_id #wave_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.archive_application({
    #     application_id: "ApplicationID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.application_aggregated_status.last_update_date_time #=> String
    #   resp.application_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.application_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.application_aggregated_status.total_source_servers #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.wave_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ArchiveApplication AWS API Documentation
    #
    # @overload archive_application(params = {})
    # @param [Hash] params ({})
    def archive_application(params = {}, options = {})
      req = build_request(:archive_application, params)
      req.send_request(options)
    end

    # Archive wave.
    #
    # @option params [required, String] :wave_id
    #   Wave ID.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Wave] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Wave#wave_id #wave_id} => String
    #   * {Types::Wave#arn #arn} => String
    #   * {Types::Wave#name #name} => String
    #   * {Types::Wave#description #description} => String
    #   * {Types::Wave#is_archived #is_archived} => Boolean
    #   * {Types::Wave#wave_aggregated_status #wave_aggregated_status} => Types::WaveAggregatedStatus
    #   * {Types::Wave#creation_date_time #creation_date_time} => String
    #   * {Types::Wave#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Wave#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.archive_wave({
    #     wave_id: "WaveID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.wave_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.wave_aggregated_status.last_update_date_time #=> String
    #   resp.wave_aggregated_status.replication_started_date_time #=> String
    #   resp.wave_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.wave_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.wave_aggregated_status.total_applications #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ArchiveWave AWS API Documentation
    #
    # @overload archive_wave(params = {})
    # @param [Hash] params ({})
    def archive_wave(params = {}, options = {})
      req = build_request(:archive_wave, params)
      req.send_request(options)
    end

    # Associate applications to wave.
    #
    # @option params [required, String] :wave_id
    #   Wave ID.
    #
    # @option params [required, Array<String>] :application_i_ds
    #   Application IDs list.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_applications({
    #     wave_id: "WaveID", # required
    #     application_i_ds: ["ApplicationID"], # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/AssociateApplications AWS API Documentation
    #
    # @overload associate_applications(params = {})
    # @param [Hash] params ({})
    def associate_applications(params = {}, options = {})
      req = build_request(:associate_applications, params)
      req.send_request(options)
    end

    # Associate source servers to application.
    #
    # @option params [required, String] :application_id
    #   Application ID.
    #
    # @option params [required, Array<String>] :source_server_i_ds
    #   Source server IDs list.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_source_servers({
    #     application_id: "ApplicationID", # required
    #     source_server_i_ds: ["SourceServerID"], # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/AssociateSourceServers AWS API Documentation
    #
    # @overload associate_source_servers(params = {})
    # @param [Hash] params ({})
    def associate_source_servers(params = {}, options = {})
      req = build_request(:associate_source_servers, params)
      req.send_request(options)
    end

    # Allows the user to set the SourceServer.LifeCycle.state property for
    # specific Source Server IDs to one of the following: READY\_FOR\_TEST
    # or READY\_FOR\_CUTOVER. This command only works if the Source Server
    # is already launchable (dataReplicationInfo.lagDuration is not null.)
    #
    # @option params [required, String] :source_server_id
    #   The request to change the source server migration lifecycle state by
    #   source server ID.
    #
    # @option params [required, Types::ChangeServerLifeCycleStateSourceServerLifecycle] :life_cycle
    #   The request to change the source server migration lifecycle state.
    #
    # @option params [String] :account_id
    #   The request to change the source server migration account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.change_server_life_cycle_state({
    #     source_server_id: "SourceServerID", # required
    #     life_cycle: { # required
    #       state: "READY_FOR_TEST", # required, accepts READY_FOR_TEST, READY_FOR_CUTOVER, CUTOVER
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ChangeServerLifeCycleState AWS API Documentation
    #
    # @overload change_server_life_cycle_state(params = {})
    # @param [Hash] params ({})
    def change_server_life_cycle_state(params = {}, options = {})
      req = build_request(:change_server_life_cycle_state, params)
      req.send_request(options)
    end

    # Create application.
    #
    # @option params [required, String] :name
    #   Application name.
    #
    # @option params [String] :description
    #   Application description.
    #
    # @option params [Hash<String,String>] :tags
    #   Application tags.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Application] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Application#application_id #application_id} => String
    #   * {Types::Application#arn #arn} => String
    #   * {Types::Application#name #name} => String
    #   * {Types::Application#description #description} => String
    #   * {Types::Application#is_archived #is_archived} => Boolean
    #   * {Types::Application#application_aggregated_status #application_aggregated_status} => Types::ApplicationAggregatedStatus
    #   * {Types::Application#creation_date_time #creation_date_time} => String
    #   * {Types::Application#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Application#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::Application#wave_id #wave_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_application({
    #     name: "ApplicationName", # required
    #     description: "ApplicationDescription",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.application_aggregated_status.last_update_date_time #=> String
    #   resp.application_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.application_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.application_aggregated_status.total_source_servers #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.wave_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateApplication AWS API Documentation
    #
    # @overload create_application(params = {})
    # @param [Hash] params ({})
    def create_application(params = {}, options = {})
      req = build_request(:create_application, params)
      req.send_request(options)
    end

    # Create Connector.
    #
    # @option params [required, String] :name
    #   Create Connector request name.
    #
    # @option params [required, String] :ssm_instance_id
    #   Create Connector request SSM instance ID.
    #
    # @option params [Hash<String,String>] :tags
    #   Create Connector request tags.
    #
    # @option params [Types::ConnectorSsmCommandConfig] :ssm_command_config
    #   Create Connector request SSM command config.
    #
    # @return [Types::Connector] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Connector#connector_id #connector_id} => String
    #   * {Types::Connector#name #name} => String
    #   * {Types::Connector#ssm_instance_id #ssm_instance_id} => String
    #   * {Types::Connector#arn #arn} => String
    #   * {Types::Connector#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::Connector#ssm_command_config #ssm_command_config} => Types::ConnectorSsmCommandConfig
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_connector({
    #     name: "ConnectorName", # required
    #     ssm_instance_id: "SsmInstanceID", # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     ssm_command_config: {
    #       s3_output_enabled: false, # required
    #       output_s3_bucket_name: "S3BucketName",
    #       cloud_watch_output_enabled: false, # required
    #       cloud_watch_log_group_name: "CloudWatchLogGroupName",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.connector_id #=> String
    #   resp.name #=> String
    #   resp.ssm_instance_id #=> String
    #   resp.arn #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.ssm_command_config.s3_output_enabled #=> Boolean
    #   resp.ssm_command_config.output_s3_bucket_name #=> String
    #   resp.ssm_command_config.cloud_watch_output_enabled #=> Boolean
    #   resp.ssm_command_config.cloud_watch_log_group_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateConnector AWS API Documentation
    #
    # @overload create_connector(params = {})
    # @param [Hash] params ({})
    def create_connector(params = {}, options = {})
      req = build_request(:create_connector, params)
      req.send_request(options)
    end

    # Creates a new Launch Configuration Template.
    #
    # @option params [Types::PostLaunchActions] :post_launch_actions
    #   Launch configuration template post launch actions.
    #
    # @option params [Boolean] :enable_map_auto_tagging
    #   Enable map auto tagging.
    #
    # @option params [String] :map_auto_tagging_mpe_id
    #   Launch configuration template map auto tagging MPE ID.
    #
    # @option params [String] :map_auto_tagging_key
    #   Launch configuration template map auto tagging key.
    #
    # @option params [Hash<String,String>] :tags
    #   Request to associate tags during creation of a Launch Configuration
    #   Template.
    #
    # @option params [String] :launch_disposition
    #   Launch disposition.
    #
    # @option params [String] :target_instance_type_right_sizing_method
    #   Target instance type right-sizing method.
    #
    # @option params [Boolean] :copy_private_ip
    #   Copy private Ip.
    #
    # @option params [Boolean] :associate_public_ip_address
    #   Associate public Ip address.
    #
    # @option params [Boolean] :copy_tags
    #   Copy tags.
    #
    # @option params [Types::Licensing] :licensing
    #   Configure Licensing.
    #
    # @option params [String] :boot_mode
    #   Launch configuration template boot mode.
    #
    # @option params [Integer] :small_volume_max_size
    #   Small volume maximum size.
    #
    # @option params [Types::LaunchTemplateDiskConf] :small_volume_conf
    #   Small volume config.
    #
    # @option params [Types::LaunchTemplateDiskConf] :large_volume_conf
    #   Large volume config.
    #
    # @option params [Boolean] :enable_parameters_encryption
    #   Enable parameters encryption.
    #
    # @option params [String] :parameters_encryption_key
    #   Parameters encryption key.
    #
    # @return [Types::LaunchConfigurationTemplate] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::LaunchConfigurationTemplate#launch_configuration_template_id #launch_configuration_template_id} => String
    #   * {Types::LaunchConfigurationTemplate#arn #arn} => String
    #   * {Types::LaunchConfigurationTemplate#post_launch_actions #post_launch_actions} => Types::PostLaunchActions
    #   * {Types::LaunchConfigurationTemplate#enable_map_auto_tagging #enable_map_auto_tagging} => Boolean
    #   * {Types::LaunchConfigurationTemplate#map_auto_tagging_mpe_id #map_auto_tagging_mpe_id} => String
    #   * {Types::LaunchConfigurationTemplate#map_auto_tagging_key #map_auto_tagging_key} => String
    #   * {Types::LaunchConfigurationTemplate#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::LaunchConfigurationTemplate#ec2_launch_template_id #ec2_launch_template_id} => String
    #   * {Types::LaunchConfigurationTemplate#launch_disposition #launch_disposition} => String
    #   * {Types::LaunchConfigurationTemplate#target_instance_type_right_sizing_method #target_instance_type_right_sizing_method} => String
    #   * {Types::LaunchConfigurationTemplate#copy_private_ip #copy_private_ip} => Boolean
    #   * {Types::LaunchConfigurationTemplate#associate_public_ip_address #associate_public_ip_address} => Boolean
    #   * {Types::LaunchConfigurationTemplate#copy_tags #copy_tags} => Boolean
    #   * {Types::LaunchConfigurationTemplate#licensing #licensing} => Types::Licensing
    #   * {Types::LaunchConfigurationTemplate#boot_mode #boot_mode} => String
    #   * {Types::LaunchConfigurationTemplate#small_volume_max_size #small_volume_max_size} => Integer
    #   * {Types::LaunchConfigurationTemplate#small_volume_conf #small_volume_conf} => Types::LaunchTemplateDiskConf
    #   * {Types::LaunchConfigurationTemplate#large_volume_conf #large_volume_conf} => Types::LaunchTemplateDiskConf
    #   * {Types::LaunchConfigurationTemplate#enable_parameters_encryption #enable_parameters_encryption} => Boolean
    #   * {Types::LaunchConfigurationTemplate#parameters_encryption_key #parameters_encryption_key} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_launch_configuration_template({
    #     post_launch_actions: {
    #       deployment: "TEST_AND_CUTOVER", # accepts TEST_AND_CUTOVER, CUTOVER_ONLY, TEST_ONLY
    #       s3_log_bucket: "S3LogBucketName",
    #       s3_output_key_prefix: "BoundedString",
    #       cloud_watch_log_group_name: "CloudWatchLogGroupName",
    #       ssm_documents: [
    #         {
    #           action_name: "BoundedString", # required
    #           ssm_document_name: "SsmDocumentName", # required
    #           timeout_seconds: 1,
    #           must_succeed_for_cutover: false,
    #           parameters: {
    #             "SsmDocumentParameterName" => [
    #               {
    #                 parameter_type: "STRING", # required, accepts STRING, SECURE_STRING
    #                 parameter_name: "SsmParameterStoreParameterName", # required
    #               },
    #             ],
    #           },
    #           external_parameters: {
    #             "SsmDocumentParameterName" => {
    #               dynamic_path: "JmesPathString",
    #             },
    #           },
    #         },
    #       ],
    #     },
    #     enable_map_auto_tagging: false,
    #     map_auto_tagging_mpe_id: "TagValue",
    #     map_auto_tagging_key: "TagKey",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     launch_disposition: "STOPPED", # accepts STOPPED, STARTED
    #     target_instance_type_right_sizing_method: "NONE", # accepts NONE, BASIC
    #     copy_private_ip: false,
    #     associate_public_ip_address: false,
    #     copy_tags: false,
    #     licensing: {
    #       os_byol: false,
    #     },
    #     boot_mode: "LEGACY_BIOS", # accepts LEGACY_BIOS, UEFI, USE_SOURCE
    #     small_volume_max_size: 1,
    #     small_volume_conf: {
    #       volume_type: "io1", # accepts io1, io2, gp3, gp2, st1, sc1, standard, gp3a, io2a
    #       iops: 1,
    #       throughput: 1,
    #       volume_initialization_rate: 1,
    #       delete_on_termination: false,
    #     },
    #     large_volume_conf: {
    #       volume_type: "io1", # accepts io1, io2, gp3, gp2, st1, sc1, standard, gp3a, io2a
    #       iops: 1,
    #       throughput: 1,
    #       volume_initialization_rate: 1,
    #       delete_on_termination: false,
    #     },
    #     enable_parameters_encryption: false,
    #     parameters_encryption_key: "KmsKeyArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.launch_configuration_template_id #=> String
    #   resp.arn #=> String
    #   resp.post_launch_actions.deployment #=> String, one of "TEST_AND_CUTOVER", "CUTOVER_ONLY", "TEST_ONLY"
    #   resp.post_launch_actions.s3_log_bucket #=> String
    #   resp.post_launch_actions.s3_output_key_prefix #=> String
    #   resp.post_launch_actions.cloud_watch_log_group_name #=> String
    #   resp.post_launch_actions.ssm_documents #=> Array
    #   resp.post_launch_actions.ssm_documents[0].action_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].ssm_document_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].timeout_seconds #=> Integer
    #   resp.post_launch_actions.ssm_documents[0].must_succeed_for_cutover #=> Boolean
    #   resp.post_launch_actions.ssm_documents[0].parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"] #=> Array
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].external_parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.enable_map_auto_tagging #=> Boolean
    #   resp.map_auto_tagging_mpe_id #=> String
    #   resp.map_auto_tagging_key #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.ec2_launch_template_id #=> String
    #   resp.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC"
    #   resp.copy_private_ip #=> Boolean
    #   resp.associate_public_ip_address #=> Boolean
    #   resp.copy_tags #=> Boolean
    #   resp.licensing.os_byol #=> Boolean
    #   resp.boot_mode #=> String, one of "LEGACY_BIOS", "UEFI", "USE_SOURCE"
    #   resp.small_volume_max_size #=> Integer
    #   resp.small_volume_conf.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.small_volume_conf.iops #=> Integer
    #   resp.small_volume_conf.throughput #=> Integer
    #   resp.small_volume_conf.volume_initialization_rate #=> Integer
    #   resp.small_volume_conf.delete_on_termination #=> Boolean
    #   resp.large_volume_conf.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.large_volume_conf.iops #=> Integer
    #   resp.large_volume_conf.throughput #=> Integer
    #   resp.large_volume_conf.volume_initialization_rate #=> Integer
    #   resp.large_volume_conf.delete_on_termination #=> Boolean
    #   resp.enable_parameters_encryption #=> Boolean
    #   resp.parameters_encryption_key #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateLaunchConfigurationTemplate AWS API Documentation
    #
    # @overload create_launch_configuration_template(params = {})
    # @param [Hash] params ({})
    def create_launch_configuration_template(params = {}, options = {})
      req = build_request(:create_launch_configuration_template, params)
      req.send_request(options)
    end

    # Creates a new network migration definition that specifies the source
    # and target network configuration for a migration.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the network migration definition.
    #
    # @option params [String] :description
    #   A description of the network migration definition.
    #
    # @option params [Array<Types::SourceConfiguration>] :source_configurations
    #   A list of source configurations for the network migration.
    #
    # @option params [String] :definition_type
    #   Specifies the type of the definition. `MIGRATION` migrates an existing
    #   network. `NEW_NETWORK` designs a new network. If you omit this value,
    #   the definition type is `MIGRATION`.
    #
    # @option params [required, Types::TargetS3Configuration] :target_s3_configuration
    #   The S3 configuration for storing the target network artifacts.
    #
    # @option params [required, Types::TargetNetwork] :target_network
    #   The target network configuration including topology and CIDR ranges.
    #
    # @option params [String] :target_deployment
    #   The target deployment configuration for the migrated network.
    #
    # @option params [String] :vpc_provisioning_strategy
    #   Specifies whether to create new target VPCs or use existing ones. Set
    #   to `CREATE_NEW` to provision new target VPCs as part of the migration,
    #   or `USE_EXISTING` to migrate into existing VPCs in the target account.
    #
    # @option params [Array<Types::CidrMapping>] :cidr_mappings
    #   A list of CIDR mappings that map original source CIDR ranges to
    #   updated target CIDR ranges. CIDR mappings can be provided only when
    #   `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to assign to the network migration definition.
    #
    # @option params [Hash<String,String>] :scope_tags
    #   Scope tags for the network migration definition to control access and
    #   organization.
    #
    # @return [Types::NetworkMigrationDefinition] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::NetworkMigrationDefinition#arn #arn} => String
    #   * {Types::NetworkMigrationDefinition#network_migration_definition_id #network_migration_definition_id} => String
    #   * {Types::NetworkMigrationDefinition#name #name} => String
    #   * {Types::NetworkMigrationDefinition#description #description} => String
    #   * {Types::NetworkMigrationDefinition#source_configurations #source_configurations} => Array&lt;Types::SourceConfiguration&gt;
    #   * {Types::NetworkMigrationDefinition#definition_type #definition_type} => String
    #   * {Types::NetworkMigrationDefinition#target_s3_configuration #target_s3_configuration} => Types::TargetS3Configuration
    #   * {Types::NetworkMigrationDefinition#target_network #target_network} => Types::TargetNetwork
    #   * {Types::NetworkMigrationDefinition#target_deployment #target_deployment} => String
    #   * {Types::NetworkMigrationDefinition#vpc_provisioning_strategy #vpc_provisioning_strategy} => String
    #   * {Types::NetworkMigrationDefinition#cidr_mappings #cidr_mappings} => Array&lt;Types::CidrMapping&gt;
    #   * {Types::NetworkMigrationDefinition#created_at #created_at} => Time
    #   * {Types::NetworkMigrationDefinition#updated_at #updated_at} => Time
    #   * {Types::NetworkMigrationDefinition#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::NetworkMigrationDefinition#scope_tags #scope_tags} => Hash&lt;String,String&gt;
    #
    #
    # @example Example: Sample CreateNetworkMigrationDefinition call
    #
    #   resp = client.create_network_migration_definition({
    #     name: "network1", 
    #     description: "network 1 description", 
    #     source_configurations: [
    #       {
    #         source_environment: "NSX", 
    #         source_s3_configuration: {
    #           s3_bucket: "source_bucket", 
    #           s3_bucket_owner: "012345678901", 
    #           s3_key: "source_key", 
    #         }, 
    #       }, 
    #     ], 
    #     target_deployment: "SINGLE_ACCOUNT", 
    #     target_network: {
    #       inbound_cidr: "192.168.1.0/24", 
    #       topology: "ISOLATED_VPC", 
    #     }, 
    #     target_s3_configuration: {
    #       s3_bucket: "target_bucket", 
    #       s3_bucket_owner: "012345678901", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "network1", 
    #     created_at: Time.parse(1735334198), 
    #     description: "network 1 description", 
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     source_configurations: [
    #       {
    #         source_environment: "NSX", 
    #         source_s3_configuration: {
    #           s3_bucket: "source_bucket", 
    #           s3_bucket_owner: "012345678901", 
    #           s3_key: "source_key", 
    #         }, 
    #       }, 
    #     ], 
    #     tags: {
    #     }, 
    #     target_network: {
    #       inbound_cidr: "192.168.1.0/24", 
    #       topology: "ISOLATED_VPC", 
    #     }, 
    #     target_s3_configuration: {
    #       s3_bucket: "target_bucket", 
    #       s3_bucket_owner: "012345678901", 
    #     }, 
    #     updated_at: Time.parse(1735334198), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_network_migration_definition({
    #     client_token: "ClientIdempotencyToken",
    #     name: "NetworkMigrationDefinitionName", # required
    #     description: "NetworkMigrationDefinitionDescription",
    #     source_configurations: [
    #       {
    #         source_environment: "NSX", # required, accepts NSX, VSPHERE, FORTIGATE_FIREWALL, PALO_ALTO_FIREWALL, CISCO_ACI, LOGICAL_MODEL, MODELIZE_IT, AWS_DISCOVERY_COLLECTOR, MIGRATION_PLANNING_ARTIFACTS, F5_BIGIP
    #         source_s3_configuration: { # required
    #           s3_bucket: "S3BucketName", # required
    #           s3_bucket_owner: "AccountID", # required
    #           s3_key: "S3KeyName", # required
    #         },
    #       },
    #     ],
    #     definition_type: "MIGRATION", # accepts MIGRATION, NEW_NETWORK
    #     target_s3_configuration: { # required
    #       s3_bucket: "S3BucketName", # required
    #       s3_bucket_owner: "AccountID", # required
    #     },
    #     target_network: { # required
    #       topology: "ISOLATED_VPC", # required, accepts ISOLATED_VPC, HUB_AND_SPOKE
    #       inbound_cidr: "Cidr",
    #       outbound_cidr: "Cidr",
    #       inspection_cidr: "Cidr",
    #     },
    #     target_deployment: "SINGLE_ACCOUNT", # accepts SINGLE_ACCOUNT, MULTI_ACCOUNT
    #     vpc_provisioning_strategy: "CREATE_NEW", # accepts CREATE_NEW, USE_EXISTING
    #     cidr_mappings: [
    #       {
    #         original_cidr: "Cidr", # required
    #         updated_cidr: "Cidr", # required
    #       },
    #     ],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     scope_tags: {
    #       "ScopeTagKey" => "ScopeTagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.network_migration_definition_id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.source_configurations #=> Array
    #   resp.source_configurations[0].source_environment #=> String, one of "NSX", "VSPHERE", "FORTIGATE_FIREWALL", "PALO_ALTO_FIREWALL", "CISCO_ACI", "LOGICAL_MODEL", "MODELIZE_IT", "AWS_DISCOVERY_COLLECTOR", "MIGRATION_PLANNING_ARTIFACTS", "F5_BIGIP"
    #   resp.source_configurations[0].source_s3_configuration.s3_bucket #=> String
    #   resp.source_configurations[0].source_s3_configuration.s3_bucket_owner #=> String
    #   resp.source_configurations[0].source_s3_configuration.s3_key #=> String
    #   resp.definition_type #=> String, one of "MIGRATION", "NEW_NETWORK"
    #   resp.target_s3_configuration.s3_bucket #=> String
    #   resp.target_s3_configuration.s3_bucket_owner #=> String
    #   resp.target_network.topology #=> String, one of "ISOLATED_VPC", "HUB_AND_SPOKE"
    #   resp.target_network.inbound_cidr #=> String
    #   resp.target_network.outbound_cidr #=> String
    #   resp.target_network.inspection_cidr #=> String
    #   resp.target_deployment #=> String, one of "SINGLE_ACCOUNT", "MULTI_ACCOUNT"
    #   resp.vpc_provisioning_strategy #=> String, one of "CREATE_NEW", "USE_EXISTING"
    #   resp.cidr_mappings #=> Array
    #   resp.cidr_mappings[0].original_cidr #=> String
    #   resp.cidr_mappings[0].updated_cidr #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.scope_tags #=> Hash
    #   resp.scope_tags["ScopeTagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateNetworkMigrationDefinition AWS API Documentation
    #
    # @overload create_network_migration_definition(params = {})
    # @param [Hash] params ({})
    def create_network_migration_definition(params = {}, options = {})
      req = build_request(:create_network_migration_definition, params)
      req.send_request(options)
    end

    # Creates a source action, which references a script in AWS Systems
    # Manager Parameter Store that Application Migration Service runs on
    # source environment.
    #
    # @option params [required, String] :name
    #   The name of the source action.
    #
    # @option params [String] :description
    #   A description of the source action.
    #
    # @option params [required, String] :ssm_parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #
    # @option params [Integer] :timeout_seconds
    #   The maximum time, in seconds, that the script can run on each source
    #   server.
    #
    # @option params [String] :operating_system
    #   The operating system of the source servers that the script runs on.
    #   Set to `linux` or `windows` to run the script only on source servers
    #   with that operating system, or `all` to run it on both.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to assign to the source action.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::CreateRemoteSourceActionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateRemoteSourceActionResponse#remote_source_action_id #remote_source_action_id} => String
    #   * {Types::CreateRemoteSourceActionResponse#arn #arn} => String
    #   * {Types::CreateRemoteSourceActionResponse#name #name} => String
    #   * {Types::CreateRemoteSourceActionResponse#description #description} => String
    #   * {Types::CreateRemoteSourceActionResponse#ssm_parameter_name #ssm_parameter_name} => String
    #   * {Types::CreateRemoteSourceActionResponse#timeout_seconds #timeout_seconds} => Integer
    #   * {Types::CreateRemoteSourceActionResponse#operating_system #operating_system} => String
    #   * {Types::CreateRemoteSourceActionResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_remote_source_action({
    #     name: "RemoteSourceActionName", # required
    #     description: "RemoteSourceActionDescription",
    #     ssm_parameter_name: "SsmParameterStoreParameterName", # required
    #     timeout_seconds: 1,
    #     operating_system: "RemoteSourceActionOperatingSystem",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.remote_source_action_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.ssm_parameter_name #=> String
    #   resp.timeout_seconds #=> Integer
    #   resp.operating_system #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateRemoteSourceAction AWS API Documentation
    #
    # @overload create_remote_source_action(params = {})
    # @param [Hash] params ({})
    def create_remote_source_action(params = {}, options = {})
      req = build_request(:create_remote_source_action, params)
      req.send_request(options)
    end

    # Creates a new ReplicationConfigurationTemplate.
    #
    # @option params [required, String] :staging_area_subnet_id
    #   Request to configure the Staging Area subnet ID during Replication
    #   Settings template creation.
    #
    # @option params [required, Boolean] :associate_default_security_group
    #   Request to associate the default Application Migration Service
    #   Security group with the Replication Settings template.
    #
    # @option params [required, Array<String>] :replication_servers_security_groups_i_ds
    #   Request to configure the Replication Server Security group ID during
    #   Replication Settings template creation.
    #
    # @option params [required, String] :replication_server_instance_type
    #   Request to configure the Replication Server instance type during
    #   Replication Settings template creation.
    #
    # @option params [required, Boolean] :use_dedicated_replication_server
    #   Request to use Dedicated Replication Servers during Replication
    #   Settings template creation.
    #
    # @option params [required, String] :default_large_staging_disk_type
    #   Request to configure the default large staging disk EBS volume type
    #   during Replication Settings template creation.
    #
    # @option params [required, String] :ebs_encryption
    #   Request to configure EBS encryption during Replication Settings
    #   template creation.
    #
    # @option params [String] :ebs_encryption_key_arn
    #   Request to configure an EBS encryption key during Replication Settings
    #   template creation.
    #
    # @option params [required, Integer] :bandwidth_throttling
    #   Request to configure bandwidth throttling during Replication Settings
    #   template creation.
    #
    # @option params [required, String] :data_plane_routing
    #   Request to configure data plane routing during Replication Settings
    #   template creation.
    #
    # @option params [required, Boolean] :create_public_ip
    #   Request to create Public IP during Replication Settings template
    #   creation.
    #
    # @option params [required, Hash<String,String>] :staging_area_tags
    #   Request to configure Staging Area tags during Replication Settings
    #   template creation.
    #
    # @option params [Boolean] :use_fips_endpoint
    #   Request to use Fips Endpoint during Replication Settings template
    #   creation.
    #
    # @option params [Hash<String,String>] :tags
    #   Request to configure tags during Replication Settings template
    #   creation.
    #
    # @option params [String] :internet_protocol
    #   Request to configure the internet protocol to IPv4 or IPv6.
    #
    # @option params [Boolean] :store_snapshot_on_local_zone
    #   Request to store snapshot on local zone during Replication Settings
    #   template creation.
    #
    # @option params [String] :outpost_snapshot_location
    #   Request to set the location of replication snapshots when the staging
    #   area subnet is on an AWS Outpost during Replication Settings template
    #   creation. Set to `OUTPOST` to keep replication snapshots on the
    #   Outpost, or `REGION` to store them in the AWS Region. Required when
    #   the staging area subnet is on an Outpost, and not allowed otherwise.
    #
    # @option params [Types::StorageConfiguration] :storage_configuration
    #   Request to configure storage during Replication Settings template
    #   creation.
    #
    # @return [Types::ReplicationConfigurationTemplate] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ReplicationConfigurationTemplate#replication_configuration_template_id #replication_configuration_template_id} => String
    #   * {Types::ReplicationConfigurationTemplate#arn #arn} => String
    #   * {Types::ReplicationConfigurationTemplate#staging_area_subnet_id #staging_area_subnet_id} => String
    #   * {Types::ReplicationConfigurationTemplate#associate_default_security_group #associate_default_security_group} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#replication_servers_security_groups_i_ds #replication_servers_security_groups_i_ds} => Array&lt;String&gt;
    #   * {Types::ReplicationConfigurationTemplate#replication_server_instance_type #replication_server_instance_type} => String
    #   * {Types::ReplicationConfigurationTemplate#use_dedicated_replication_server #use_dedicated_replication_server} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#default_large_staging_disk_type #default_large_staging_disk_type} => String
    #   * {Types::ReplicationConfigurationTemplate#ebs_encryption #ebs_encryption} => String
    #   * {Types::ReplicationConfigurationTemplate#ebs_encryption_key_arn #ebs_encryption_key_arn} => String
    #   * {Types::ReplicationConfigurationTemplate#bandwidth_throttling #bandwidth_throttling} => Integer
    #   * {Types::ReplicationConfigurationTemplate#data_plane_routing #data_plane_routing} => String
    #   * {Types::ReplicationConfigurationTemplate#create_public_ip #create_public_ip} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#staging_area_tags #staging_area_tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfigurationTemplate#use_fips_endpoint #use_fips_endpoint} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfigurationTemplate#internet_protocol #internet_protocol} => String
    #   * {Types::ReplicationConfigurationTemplate#store_snapshot_on_local_zone #store_snapshot_on_local_zone} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#outpost_snapshot_location #outpost_snapshot_location} => String
    #   * {Types::ReplicationConfigurationTemplate#storage_configuration #storage_configuration} => Types::StorageConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_replication_configuration_template({
    #     staging_area_subnet_id: "SubnetID", # required
    #     associate_default_security_group: false, # required
    #     replication_servers_security_groups_i_ds: ["SecurityGroupID"], # required
    #     replication_server_instance_type: "EC2InstanceType", # required
    #     use_dedicated_replication_server: false, # required
    #     default_large_staging_disk_type: "GP2", # required, accepts GP2, ST1, GP3
    #     ebs_encryption: "DEFAULT", # required, accepts DEFAULT, CUSTOM
    #     ebs_encryption_key_arn: "ARN",
    #     bandwidth_throttling: 1, # required
    #     data_plane_routing: "PRIVATE_IP", # required, accepts PRIVATE_IP, PUBLIC_IP
    #     create_public_ip: false, # required
    #     staging_area_tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #     use_fips_endpoint: false,
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     internet_protocol: "IPV4", # accepts IPV4, IPV6
    #     store_snapshot_on_local_zone: false,
    #     outpost_snapshot_location: "OUTPOST", # accepts OUTPOST, REGION
    #     storage_configuration: {
    #       storage_type: "EBS", # required, accepts EBS, FSX_ONTAP
    #       fsx_ontap_configuration: {
    #         storage_virtual_machine_id: "StorageVirtualMachineId", # required
    #         credentials_secret_arn: "SecretArn", # required
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.replication_configuration_template_id #=> String
    #   resp.arn #=> String
    #   resp.staging_area_subnet_id #=> String
    #   resp.associate_default_security_group #=> Boolean
    #   resp.replication_servers_security_groups_i_ds #=> Array
    #   resp.replication_servers_security_groups_i_ds[0] #=> String
    #   resp.replication_server_instance_type #=> String
    #   resp.use_dedicated_replication_server #=> Boolean
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "ST1", "GP3"
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.use_fips_endpoint #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #   resp.store_snapshot_on_local_zone #=> Boolean
    #   resp.outpost_snapshot_location #=> String, one of "OUTPOST", "REGION"
    #   resp.storage_configuration.storage_type #=> String, one of "EBS", "FSX_ONTAP"
    #   resp.storage_configuration.fsx_ontap_configuration.storage_virtual_machine_id #=> String
    #   resp.storage_configuration.fsx_ontap_configuration.credentials_secret_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateReplicationConfigurationTemplate AWS API Documentation
    #
    # @overload create_replication_configuration_template(params = {})
    # @param [Hash] params ({})
    def create_replication_configuration_template(params = {}, options = {})
      req = build_request(:create_replication_configuration_template, params)
      req.send_request(options)
    end

    # Create wave.
    #
    # @option params [required, String] :name
    #   Wave name.
    #
    # @option params [String] :description
    #   Wave description.
    #
    # @option params [Hash<String,String>] :tags
    #   Wave tags.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Wave] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Wave#wave_id #wave_id} => String
    #   * {Types::Wave#arn #arn} => String
    #   * {Types::Wave#name #name} => String
    #   * {Types::Wave#description #description} => String
    #   * {Types::Wave#is_archived #is_archived} => Boolean
    #   * {Types::Wave#wave_aggregated_status #wave_aggregated_status} => Types::WaveAggregatedStatus
    #   * {Types::Wave#creation_date_time #creation_date_time} => String
    #   * {Types::Wave#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Wave#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_wave({
    #     name: "WaveName", # required
    #     description: "WaveDescription",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.wave_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.wave_aggregated_status.last_update_date_time #=> String
    #   resp.wave_aggregated_status.replication_started_date_time #=> String
    #   resp.wave_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.wave_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.wave_aggregated_status.total_applications #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateWave AWS API Documentation
    #
    # @overload create_wave(params = {})
    # @param [Hash] params ({})
    def create_wave(params = {}, options = {})
      req = build_request(:create_wave, params)
      req.send_request(options)
    end

    # Delete application.
    #
    # @option params [required, String] :application_id
    #   Application ID.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_application({
    #     application_id: "ApplicationID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteApplication AWS API Documentation
    #
    # @overload delete_application(params = {})
    # @param [Hash] params ({})
    def delete_application(params = {}, options = {})
      req = build_request(:delete_application, params)
      req.send_request(options)
    end

    # Delete Connector.
    #
    # @option params [required, String] :connector_id
    #   Delete Connector request connector ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_connector({
    #     connector_id: "ConnectorID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteConnector AWS API Documentation
    #
    # @overload delete_connector(params = {})
    # @param [Hash] params ({})
    def delete_connector(params = {}, options = {})
      req = build_request(:delete_connector, params)
      req.send_request(options)
    end

    # Deletes a single Job by ID.
    #
    # @option params [required, String] :job_id
    #   Request to delete Job from service by Job ID.
    #
    # @option params [String] :account_id
    #   Request to delete Job from service by Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_job({
    #     job_id: "JobID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteJob AWS API Documentation
    #
    # @overload delete_job(params = {})
    # @param [Hash] params ({})
    def delete_job(params = {}, options = {})
      req = build_request(:delete_job, params)
      req.send_request(options)
    end

    # Deletes a single Launch Configuration Template by ID.
    #
    # @option params [required, String] :launch_configuration_template_id
    #   ID of resource to be deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_launch_configuration_template({
    #     launch_configuration_template_id: "LaunchConfigurationTemplateID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteLaunchConfigurationTemplate AWS API Documentation
    #
    # @overload delete_launch_configuration_template(params = {})
    # @param [Hash] params ({})
    def delete_launch_configuration_template(params = {}, options = {})
      req = build_request(:delete_launch_configuration_template, params)
      req.send_request(options)
    end

    # Deletes a network migration definition. This operation removes the
    # migration definition and all associated metadata.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Sample DeleteNetworkMigrationDefinition call
    #
    #   resp = client.delete_network_migration_definition({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_network_migration_definition({
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteNetworkMigrationDefinition AWS API Documentation
    #
    # @overload delete_network_migration_definition(params = {})
    # @param [Hash] params ({})
    def delete_network_migration_definition(params = {}, options = {})
      req = build_request(:delete_network_migration_definition, params)
      req.send_request(options)
    end

    # Deletes a source action. This operation also deletes the invocation
    # results of the source action.
    #
    # @option params [required, String] :remote_source_action_id
    #   The unique identifier of the source action to delete.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_remote_source_action({
    #     remote_source_action_id: "RemoteSourceActionID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteRemoteSourceAction AWS API Documentation
    #
    # @overload delete_remote_source_action(params = {})
    # @param [Hash] params ({})
    def delete_remote_source_action(params = {}, options = {})
      req = build_request(:delete_remote_source_action, params)
      req.send_request(options)
    end

    # Deletes a single Replication Configuration Template by ID
    #
    # @option params [required, String] :replication_configuration_template_id
    #   Request to delete Replication Configuration Template from service by
    #   Replication Configuration Template ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_replication_configuration_template({
    #     replication_configuration_template_id: "ReplicationConfigurationTemplateID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteReplicationConfigurationTemplate AWS API Documentation
    #
    # @overload delete_replication_configuration_template(params = {})
    # @param [Hash] params ({})
    def delete_replication_configuration_template(params = {}, options = {})
      req = build_request(:delete_replication_configuration_template, params)
      req.send_request(options)
    end

    # Deletes a single source server by ID.
    #
    # @option params [required, String] :source_server_id
    #   Request to delete Source Server from service by Server ID.
    #
    # @option params [String] :account_id
    #   Request to delete Source Server from service by Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_source_server({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteSourceServer AWS API Documentation
    #
    # @overload delete_source_server(params = {})
    # @param [Hash] params ({})
    def delete_source_server(params = {}, options = {})
      req = build_request(:delete_source_server, params)
      req.send_request(options)
    end

    # Deletes a given vCenter client by ID.
    #
    # @option params [required, String] :vcenter_client_id
    #   ID of resource to be deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_vcenter_client({
    #     vcenter_client_id: "VcenterClientID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteVcenterClient AWS API Documentation
    #
    # @overload delete_vcenter_client(params = {})
    # @param [Hash] params ({})
    def delete_vcenter_client(params = {}, options = {})
      req = build_request(:delete_vcenter_client, params)
      req.send_request(options)
    end

    # Delete wave.
    #
    # @option params [required, String] :wave_id
    #   Wave ID.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_wave({
    #     wave_id: "WaveID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteWave AWS API Documentation
    #
    # @overload delete_wave(params = {})
    # @param [Hash] params ({})
    def delete_wave(params = {}, options = {})
      req = build_request(:delete_wave, params)
      req.send_request(options)
    end

    # Retrieves detailed job log items with paging.
    #
    # @option params [required, String] :job_id
    #   Request to describe Job log job ID.
    #
    # @option params [Integer] :max_results
    #   Request to describe Job log item maximum results.
    #
    # @option params [String] :next_token
    #   Request to describe Job log next token.
    #
    # @option params [String] :account_id
    #   Request to describe Job log Account ID.
    #
    # @return [Types::DescribeJobLogItemsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeJobLogItemsResponse#items #items} => Array&lt;Types::JobLog&gt;
    #   * {Types::DescribeJobLogItemsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_job_log_items({
    #     job_id: "JobID", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].log_date_time #=> String
    #   resp.items[0].event #=> String, one of "JOB_START", "SERVER_SKIPPED", "CLEANUP_START", "CLEANUP_END", "CLEANUP_FAIL", "SNAPSHOT_START", "SNAPSHOT_END", "SNAPSHOT_FAIL", "USING_PREVIOUS_SNAPSHOT", "CONVERSION_START", "CONVERSION_END", "CONVERSION_FAIL", "LAUNCH_START", "LAUNCH_FAILED", "JOB_CANCEL", "JOB_END"
    #   resp.items[0].event_data.source_server_id #=> String
    #   resp.items[0].event_data.conversion_server_id #=> String
    #   resp.items[0].event_data.target_instance_id #=> String
    #   resp.items[0].event_data.raw_error #=> String
    #   resp.items[0].event_data.attempt_count #=> Integer
    #   resp.items[0].event_data.max_attempts_count #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeJobLogItems AWS API Documentation
    #
    # @overload describe_job_log_items(params = {})
    # @param [Hash] params ({})
    def describe_job_log_items(params = {}, options = {})
      req = build_request(:describe_job_log_items, params)
      req.send_request(options)
    end

    # Returns a list of Jobs. Use the jobIDs and fromDate and toDate filters
    # to limit which jobs are returned. The response is sorted by
    # creationDateTime - latest date first. Jobs are normally created by the
    # StartTest, StartCutover, and TerminateTargetInstances APIs. Jobs are
    # also created by DiagnosticLaunch and TerminateDiagnosticInstances,
    # which are APIs available only to *Support* and only used in response
    # to relevant support tickets.
    #
    # @option params [Types::DescribeJobsRequestFilters] :filters
    #   Request to describe Job log filters.
    #
    # @option params [Integer] :max_results
    #   Request to describe job log items by max results.
    #
    # @option params [String] :next_token
    #   Request to describe job log items by next token.
    #
    # @option params [String] :account_id
    #   Request to describe job log items by Account ID.
    #
    # @return [Types::DescribeJobsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeJobsResponse#items #items} => Array&lt;Types::Job&gt;
    #   * {Types::DescribeJobsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_jobs({
    #     filters: {
    #       job_i_ds: ["JobID"],
    #       from_date: "ISO8601DatetimeString",
    #       to_date: "ISO8601DatetimeString",
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].type #=> String, one of "LAUNCH", "TERMINATE"
    #   resp.items[0].initiated_by #=> String, one of "START_TEST", "START_CUTOVER", "DIAGNOSTIC", "TERMINATE"
    #   resp.items[0].creation_date_time #=> String
    #   resp.items[0].end_date_time #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.items[0].participating_servers #=> Array
    #   resp.items[0].participating_servers[0].source_server_id #=> String
    #   resp.items[0].participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.items[0].participating_servers[0].launched_ec2_instance_id #=> String
    #   resp.items[0].participating_servers[0].post_launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list #=> Array
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.action_name #=> String
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.ssm_document_name #=> String
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.timeout_seconds #=> Integer
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.must_succeed_for_cutover #=> Boolean
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters #=> Hash
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"] #=> Array
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters #=> Hash
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document_type #=> String, one of "AUTOMATION", "COMMAND"
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_id #=> String
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_status #=> String, one of "IN_PROGRESS", "SUCCESS", "FAILED"
    #   resp.items[0].participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].failure_reason #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeJobs AWS API Documentation
    #
    # @overload describe_jobs(params = {})
    # @param [Hash] params ({})
    def describe_jobs(params = {}, options = {})
      req = build_request(:describe_jobs, params)
      req.send_request(options)
    end

    # Lists all Launch Configuration Templates, filtered by Launch
    # Configuration Template IDs
    #
    # @option params [Array<String>] :launch_configuration_template_i_ds
    #   Request to filter Launch Configuration Templates list by Launch
    #   Configuration Template ID.
    #
    # @option params [Integer] :max_results
    #   Maximum results to be returned in
    #   DescribeLaunchConfigurationTemplates.
    #
    # @option params [String] :next_token
    #   Next pagination token returned from
    #   DescribeLaunchConfigurationTemplates.
    #
    # @return [Types::DescribeLaunchConfigurationTemplatesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeLaunchConfigurationTemplatesResponse#items #items} => Array&lt;Types::LaunchConfigurationTemplate&gt;
    #   * {Types::DescribeLaunchConfigurationTemplatesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_launch_configuration_templates({
    #     launch_configuration_template_i_ds: ["LaunchConfigurationTemplateID"],
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].launch_configuration_template_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].post_launch_actions.deployment #=> String, one of "TEST_AND_CUTOVER", "CUTOVER_ONLY", "TEST_ONLY"
    #   resp.items[0].post_launch_actions.s3_log_bucket #=> String
    #   resp.items[0].post_launch_actions.s3_output_key_prefix #=> String
    #   resp.items[0].post_launch_actions.cloud_watch_log_group_name #=> String
    #   resp.items[0].post_launch_actions.ssm_documents #=> Array
    #   resp.items[0].post_launch_actions.ssm_documents[0].action_name #=> String
    #   resp.items[0].post_launch_actions.ssm_documents[0].ssm_document_name #=> String
    #   resp.items[0].post_launch_actions.ssm_documents[0].timeout_seconds #=> Integer
    #   resp.items[0].post_launch_actions.ssm_documents[0].must_succeed_for_cutover #=> Boolean
    #   resp.items[0].post_launch_actions.ssm_documents[0].parameters #=> Hash
    #   resp.items[0].post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"] #=> Array
    #   resp.items[0].post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.items[0].post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.items[0].post_launch_actions.ssm_documents[0].external_parameters #=> Hash
    #   resp.items[0].post_launch_actions.ssm_documents[0].external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.items[0].enable_map_auto_tagging #=> Boolean
    #   resp.items[0].map_auto_tagging_mpe_id #=> String
    #   resp.items[0].map_auto_tagging_key #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].ec2_launch_template_id #=> String
    #   resp.items[0].launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.items[0].target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC"
    #   resp.items[0].copy_private_ip #=> Boolean
    #   resp.items[0].associate_public_ip_address #=> Boolean
    #   resp.items[0].copy_tags #=> Boolean
    #   resp.items[0].licensing.os_byol #=> Boolean
    #   resp.items[0].boot_mode #=> String, one of "LEGACY_BIOS", "UEFI", "USE_SOURCE"
    #   resp.items[0].small_volume_max_size #=> Integer
    #   resp.items[0].small_volume_conf.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.items[0].small_volume_conf.iops #=> Integer
    #   resp.items[0].small_volume_conf.throughput #=> Integer
    #   resp.items[0].small_volume_conf.volume_initialization_rate #=> Integer
    #   resp.items[0].small_volume_conf.delete_on_termination #=> Boolean
    #   resp.items[0].large_volume_conf.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.items[0].large_volume_conf.iops #=> Integer
    #   resp.items[0].large_volume_conf.throughput #=> Integer
    #   resp.items[0].large_volume_conf.volume_initialization_rate #=> Integer
    #   resp.items[0].large_volume_conf.delete_on_termination #=> Boolean
    #   resp.items[0].enable_parameters_encryption #=> Boolean
    #   resp.items[0].parameters_encryption_key #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeLaunchConfigurationTemplates AWS API Documentation
    #
    # @overload describe_launch_configuration_templates(params = {})
    # @param [Hash] params ({})
    def describe_launch_configuration_templates(params = {}, options = {})
      req = build_request(:describe_launch_configuration_templates, params)
      req.send_request(options)
    end

    # Lists all ReplicationConfigurationTemplates, filtered by replication
    # configuration template IDs.
    #
    # @option params [Array<String>] :replication_configuration_template_i_ds
    #   Request to describe Replication Configuration template by template
    #   IDs.
    #
    # @option params [Integer] :max_results
    #   Request to describe Replication Configuration template by max results.
    #
    # @option params [String] :next_token
    #   Request to describe Replication Configuration template by next token.
    #
    # @return [Types::DescribeReplicationConfigurationTemplatesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeReplicationConfigurationTemplatesResponse#items #items} => Array&lt;Types::ReplicationConfigurationTemplate&gt;
    #   * {Types::DescribeReplicationConfigurationTemplatesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_replication_configuration_templates({
    #     replication_configuration_template_i_ds: ["ReplicationConfigurationTemplateID"],
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].replication_configuration_template_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].staging_area_subnet_id #=> String
    #   resp.items[0].associate_default_security_group #=> Boolean
    #   resp.items[0].replication_servers_security_groups_i_ds #=> Array
    #   resp.items[0].replication_servers_security_groups_i_ds[0] #=> String
    #   resp.items[0].replication_server_instance_type #=> String
    #   resp.items[0].use_dedicated_replication_server #=> Boolean
    #   resp.items[0].default_large_staging_disk_type #=> String, one of "GP2", "ST1", "GP3"
    #   resp.items[0].ebs_encryption #=> String, one of "DEFAULT", "CUSTOM"
    #   resp.items[0].ebs_encryption_key_arn #=> String
    #   resp.items[0].bandwidth_throttling #=> Integer
    #   resp.items[0].data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.items[0].create_public_ip #=> Boolean
    #   resp.items[0].staging_area_tags #=> Hash
    #   resp.items[0].staging_area_tags["TagKey"] #=> String
    #   resp.items[0].use_fips_endpoint #=> Boolean
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].internet_protocol #=> String, one of "IPV4", "IPV6"
    #   resp.items[0].store_snapshot_on_local_zone #=> Boolean
    #   resp.items[0].outpost_snapshot_location #=> String, one of "OUTPOST", "REGION"
    #   resp.items[0].storage_configuration.storage_type #=> String, one of "EBS", "FSX_ONTAP"
    #   resp.items[0].storage_configuration.fsx_ontap_configuration.storage_virtual_machine_id #=> String
    #   resp.items[0].storage_configuration.fsx_ontap_configuration.credentials_secret_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeReplicationConfigurationTemplates AWS API Documentation
    #
    # @overload describe_replication_configuration_templates(params = {})
    # @param [Hash] params ({})
    def describe_replication_configuration_templates(params = {}, options = {})
      req = build_request(:describe_replication_configuration_templates, params)
      req.send_request(options)
    end

    # Retrieves all SourceServers or multiple SourceServers by ID.
    #
    # @option params [Types::DescribeSourceServersRequestFilters] :filters
    #   Request to filter Source Servers list.
    #
    # @option params [Integer] :max_results
    #   Request to filter Source Servers list by maximum results.
    #
    # @option params [String] :next_token
    #   Request to filter Source Servers list by next token.
    #
    # @option params [String] :account_id
    #   Request to filter Source Servers list by Account ID.
    #
    # @return [Types::DescribeSourceServersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeSourceServersResponse#items #items} => Array&lt;Types::SourceServer&gt;
    #   * {Types::DescribeSourceServersResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_source_servers({
    #     filters: {
    #       source_server_i_ds: ["SourceServerID"],
    #       is_archived: false,
    #       replication_types: ["AGENT_BASED"], # accepts AGENT_BASED, SNAPSHOT_SHIPPING
    #       life_cycle_states: ["STOPPED"], # accepts STOPPED, NOT_READY, READY_FOR_TEST, TESTING, READY_FOR_CUTOVER, CUTTING_OVER, CUTOVER, DISCONNECTED, DISCOVERED, PENDING_INSTALLATION
    #       application_i_ds: ["ApplicationID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].source_server_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].is_archived #=> Boolean
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].launched_instance.ec2_instance_id #=> String
    #   resp.items[0].launched_instance.job_id #=> String
    #   resp.items[0].launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.items[0].launched_instance.last_known_checks #=> Array
    #   resp.items[0].launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.items[0].launched_instance.last_known_checks[0].name #=> String
    #   resp.items[0].launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.items[0].launched_instance.last_known_checks[0].error #=> String
    #   resp.items[0].launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.items[0].launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.items[0].data_replication_info.lag_duration #=> String
    #   resp.items[0].data_replication_info.eta_date_time #=> String
    #   resp.items[0].data_replication_info.replicated_disks #=> Array
    #   resp.items[0].data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.items[0].data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.items[0].data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.items[0].data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.items[0].data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.items[0].data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.items[0].data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.items[0].data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.items[0].data_replication_info.data_replication_error.raw_error #=> String
    #   resp.items[0].data_replication_info.last_snapshot_date_time #=> String
    #   resp.items[0].data_replication_info.replicator_id #=> String
    #   resp.items[0].data_replication_info.staging_outpost_arn #=> String
    #   resp.items[0].life_cycle.added_to_service_date_time #=> String
    #   resp.items[0].life_cycle.first_byte_date_time #=> String
    #   resp.items[0].life_cycle.elapsed_replication_duration #=> String
    #   resp.items[0].life_cycle.last_seen_by_service_date_time #=> String
    #   resp.items[0].life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.items[0].life_cycle.last_test.initiated.job_id #=> String
    #   resp.items[0].life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.items[0].life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.items[0].life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.items[0].life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.items[0].life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.items[0].life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.items[0].life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.items[0].source_properties.last_updated_date_time #=> String
    #   resp.items[0].source_properties.recommended_instance_type #=> String
    #   resp.items[0].source_properties.identification_hints.fqdn #=> String
    #   resp.items[0].source_properties.identification_hints.hostname #=> String
    #   resp.items[0].source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.items[0].source_properties.identification_hints.aws_instance_id #=> String
    #   resp.items[0].source_properties.identification_hints.vm_path #=> String
    #   resp.items[0].source_properties.network_interfaces #=> Array
    #   resp.items[0].source_properties.network_interfaces[0].mac_address #=> String
    #   resp.items[0].source_properties.network_interfaces[0].ips #=> Array
    #   resp.items[0].source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.items[0].source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.items[0].source_properties.disks #=> Array
    #   resp.items[0].source_properties.disks[0].device_name #=> String
    #   resp.items[0].source_properties.disks[0].bytes #=> Integer
    #   resp.items[0].source_properties.cpus #=> Array
    #   resp.items[0].source_properties.cpus[0].cores #=> Integer
    #   resp.items[0].source_properties.cpus[0].model_name #=> String
    #   resp.items[0].source_properties.ram_bytes #=> Integer
    #   resp.items[0].source_properties.os.full_string #=> String
    #   resp.items[0].replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.items[0].vcenter_client_id #=> String
    #   resp.items[0].application_id #=> String
    #   resp.items[0].user_provided_id #=> String
    #   resp.items[0].fqdn_for_action_framework #=> String
    #   resp.items[0].connector_action.credentials_secret_arn #=> String
    #   resp.items[0].connector_action.connector_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeSourceServers AWS API Documentation
    #
    # @overload describe_source_servers(params = {})
    # @param [Hash] params ({})
    def describe_source_servers(params = {}, options = {})
      req = build_request(:describe_source_servers, params)
      req.send_request(options)
    end

    # Returns a list of the installed vCenter clients.
    #
    # @option params [Integer] :max_results
    #   Maximum results to be returned in DescribeVcenterClients.
    #
    # @option params [String] :next_token
    #   Next pagination token to be provided for DescribeVcenterClients.
    #
    # @return [Types::DescribeVcenterClientsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeVcenterClientsResponse#items #items} => Array&lt;Types::VcenterClient&gt;
    #   * {Types::DescribeVcenterClientsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_vcenter_clients({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].vcenter_client_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].hostname #=> String
    #   resp.items[0].vcenter_uuid #=> String
    #   resp.items[0].datacenter_name #=> String
    #   resp.items[0].last_seen_datetime #=> String
    #   resp.items[0].source_server_tags #=> Hash
    #   resp.items[0].source_server_tags["TagKey"] #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeVcenterClients AWS API Documentation
    #
    # @overload describe_vcenter_clients(params = {})
    # @param [Hash] params ({})
    def describe_vcenter_clients(params = {}, options = {})
      req = build_request(:describe_vcenter_clients, params)
      req.send_request(options)
    end

    # Disassociate applications from wave.
    #
    # @option params [required, String] :wave_id
    #   Wave ID.
    #
    # @option params [required, Array<String>] :application_i_ds
    #   Application IDs list.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_applications({
    #     wave_id: "WaveID", # required
    #     application_i_ds: ["ApplicationID"], # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisassociateApplications AWS API Documentation
    #
    # @overload disassociate_applications(params = {})
    # @param [Hash] params ({})
    def disassociate_applications(params = {}, options = {})
      req = build_request(:disassociate_applications, params)
      req.send_request(options)
    end

    # Disassociate source servers from application.
    #
    # @option params [required, String] :application_id
    #   Application ID.
    #
    # @option params [required, Array<String>] :source_server_i_ds
    #   Source server IDs list.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_source_servers({
    #     application_id: "ApplicationID", # required
    #     source_server_i_ds: ["SourceServerID"], # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisassociateSourceServers AWS API Documentation
    #
    # @overload disassociate_source_servers(params = {})
    # @param [Hash] params ({})
    def disassociate_source_servers(params = {}, options = {})
      req = build_request(:disassociate_source_servers, params)
      req.send_request(options)
    end

    # Disconnects specific Source Servers from Application Migration
    # Service. Data replication is stopped immediately. All AWS resources
    # created by Application Migration Service for enabling the replication
    # of these source servers will be terminated / deleted within 90
    # minutes. Launched Test or Cutover instances will NOT be terminated. If
    # the agent on the source server has not been prevented from
    # communicating with Application Migration Service, then it will receive
    # a command to uninstall itself (within approximately 10 minutes). The
    # following properties of the SourceServer will be changed immediately:
    # dataReplicationInfo.dataReplicationState will be set to DISCONNECTED;
    # The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.etaDateTime
    # will be nullified.
    #
    # @option params [required, String] :source_server_id
    #   Request to disconnect Source Server from service by Server ID.
    #
    # @option params [String] :account_id
    #   Request to disconnect Source Server from service by Account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disconnect_from_service({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisconnectFromService AWS API Documentation
    #
    # @overload disconnect_from_service(params = {})
    # @param [Hash] params ({})
    def disconnect_from_service(params = {}, options = {})
      req = build_request(:disconnect_from_service, params)
      req.send_request(options)
    end

    # Finalizes the cutover immediately for specific Source Servers. All AWS
    # resources created by Application Migration Service for enabling the
    # replication of these source servers will be terminated / deleted
    # within 90 minutes. Launched Test or Cutover instances will NOT be
    # terminated. The AWS Replication Agent will receive a command to
    # uninstall itself (within 10 minutes). The following properties of the
    # SourceServer will be changed immediately:
    # dataReplicationInfo.dataReplicationState will be changed to
    # DISCONNECTED; The SourceServer.lifeCycle.state will be changed to
    # CUTOVER; The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.etaDateTime
    # will be nullified.
    #
    # @option params [required, String] :source_server_id
    #   Request to finalize Cutover by Source Server ID.
    #
    # @option params [String] :account_id
    #   Request to finalize Cutover by Source Account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.finalize_cutover({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/FinalizeCutover AWS API Documentation
    #
    # @overload finalize_cutover(params = {})
    # @param [Hash] params ({})
    def finalize_cutover(params = {}, options = {})
      req = build_request(:finalize_cutover, params)
      req.send_request(options)
    end

    # Lists all LaunchConfigurations available, filtered by Source Server
    # IDs.
    #
    # @option params [required, String] :source_server_id
    #   Request to get Launch Configuration information by Source Server ID.
    #
    # @option params [String] :account_id
    #   Request to get Launch Configuration information by Account ID.
    #
    # @return [Types::LaunchConfiguration] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::LaunchConfiguration#source_server_id #source_server_id} => String
    #   * {Types::LaunchConfiguration#name #name} => String
    #   * {Types::LaunchConfiguration#ec2_launch_template_id #ec2_launch_template_id} => String
    #   * {Types::LaunchConfiguration#launch_disposition #launch_disposition} => String
    #   * {Types::LaunchConfiguration#target_instance_type_right_sizing_method #target_instance_type_right_sizing_method} => String
    #   * {Types::LaunchConfiguration#copy_private_ip #copy_private_ip} => Boolean
    #   * {Types::LaunchConfiguration#copy_tags #copy_tags} => Boolean
    #   * {Types::LaunchConfiguration#licensing #licensing} => Types::Licensing
    #   * {Types::LaunchConfiguration#boot_mode #boot_mode} => String
    #   * {Types::LaunchConfiguration#post_launch_actions #post_launch_actions} => Types::PostLaunchActions
    #   * {Types::LaunchConfiguration#enable_map_auto_tagging #enable_map_auto_tagging} => Boolean
    #   * {Types::LaunchConfiguration#map_auto_tagging_mpe_id #map_auto_tagging_mpe_id} => String
    #   * {Types::LaunchConfiguration#map_auto_tagging_key #map_auto_tagging_key} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_launch_configuration({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.name #=> String
    #   resp.ec2_launch_template_id #=> String
    #   resp.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC"
    #   resp.copy_private_ip #=> Boolean
    #   resp.copy_tags #=> Boolean
    #   resp.licensing.os_byol #=> Boolean
    #   resp.boot_mode #=> String, one of "LEGACY_BIOS", "UEFI", "USE_SOURCE"
    #   resp.post_launch_actions.deployment #=> String, one of "TEST_AND_CUTOVER", "CUTOVER_ONLY", "TEST_ONLY"
    #   resp.post_launch_actions.s3_log_bucket #=> String
    #   resp.post_launch_actions.s3_output_key_prefix #=> String
    #   resp.post_launch_actions.cloud_watch_log_group_name #=> String
    #   resp.post_launch_actions.ssm_documents #=> Array
    #   resp.post_launch_actions.ssm_documents[0].action_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].ssm_document_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].timeout_seconds #=> Integer
    #   resp.post_launch_actions.ssm_documents[0].must_succeed_for_cutover #=> Boolean
    #   resp.post_launch_actions.ssm_documents[0].parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"] #=> Array
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].external_parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.enable_map_auto_tagging #=> Boolean
    #   resp.map_auto_tagging_mpe_id #=> String
    #   resp.map_auto_tagging_key #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetLaunchConfiguration AWS API Documentation
    #
    # @overload get_launch_configuration(params = {})
    # @param [Hash] params ({})
    def get_launch_configuration(params = {}, options = {})
      req = build_request(:get_launch_configuration, params)
      req.send_request(options)
    end

    # Gets the launch configuration defaults of a source server: the Amazon
    # Elastic Block Store (Amazon EBS) volume configuration used for the
    # disk mappings created later in the source server's Amazon Elastic
    # Compute Cloud (Amazon EC2) launch template.
    #
    # @option params [required, String] :source_server_id
    #   Request to get the launch configuration defaults by Source Server ID.
    #
    # @option params [String] :account_id
    #   Request to get the launch configuration defaults by Account ID.
    #
    # @return [Types::GetLaunchConfigurationDefaultsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetLaunchConfigurationDefaultsResponse#source_server_id #source_server_id} => String
    #   * {Types::GetLaunchConfigurationDefaultsResponse#small_volume_max_size #small_volume_max_size} => Integer
    #   * {Types::GetLaunchConfigurationDefaultsResponse#small_volume_configuration #small_volume_configuration} => Types::SourceServerVolumeConfiguration
    #   * {Types::GetLaunchConfigurationDefaultsResponse#large_volume_configuration #large_volume_configuration} => Types::SourceServerVolumeConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_launch_configuration_defaults({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.small_volume_max_size #=> Integer
    #   resp.small_volume_configuration.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.small_volume_configuration.iops #=> Integer
    #   resp.small_volume_configuration.throughput #=> Integer
    #   resp.small_volume_configuration.volume_initialization_rate #=> Integer
    #   resp.small_volume_configuration.delete_on_termination #=> String, one of "ENABLED", "DISABLED"
    #   resp.large_volume_configuration.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.large_volume_configuration.iops #=> Integer
    #   resp.large_volume_configuration.throughput #=> Integer
    #   resp.large_volume_configuration.volume_initialization_rate #=> Integer
    #   resp.large_volume_configuration.delete_on_termination #=> String, one of "ENABLED", "DISABLED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetLaunchConfigurationDefaults AWS API Documentation
    #
    # @overload get_launch_configuration_defaults(params = {})
    # @param [Hash] params ({})
    def get_launch_configuration_defaults(params = {}, options = {})
      req = build_request(:get_launch_configuration_defaults, params)
      req.send_request(options)
    end

    # Retrieves the details of a network migration definition including
    # source and target configurations.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition to retrieve.
    #
    # @return [Types::NetworkMigrationDefinition] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::NetworkMigrationDefinition#arn #arn} => String
    #   * {Types::NetworkMigrationDefinition#network_migration_definition_id #network_migration_definition_id} => String
    #   * {Types::NetworkMigrationDefinition#name #name} => String
    #   * {Types::NetworkMigrationDefinition#description #description} => String
    #   * {Types::NetworkMigrationDefinition#source_configurations #source_configurations} => Array&lt;Types::SourceConfiguration&gt;
    #   * {Types::NetworkMigrationDefinition#definition_type #definition_type} => String
    #   * {Types::NetworkMigrationDefinition#target_s3_configuration #target_s3_configuration} => Types::TargetS3Configuration
    #   * {Types::NetworkMigrationDefinition#target_network #target_network} => Types::TargetNetwork
    #   * {Types::NetworkMigrationDefinition#target_deployment #target_deployment} => String
    #   * {Types::NetworkMigrationDefinition#vpc_provisioning_strategy #vpc_provisioning_strategy} => String
    #   * {Types::NetworkMigrationDefinition#cidr_mappings #cidr_mappings} => Array&lt;Types::CidrMapping&gt;
    #   * {Types::NetworkMigrationDefinition#created_at #created_at} => Time
    #   * {Types::NetworkMigrationDefinition#updated_at #updated_at} => Time
    #   * {Types::NetworkMigrationDefinition#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::NetworkMigrationDefinition#scope_tags #scope_tags} => Hash&lt;String,String&gt;
    #
    #
    # @example Example: Sample GetNetworkMigrationDefinition call
    #
    #   resp = client.get_network_migration_definition({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "network1", 
    #     created_at: Time.parse(1735334198), 
    #     description: "network 1 description", 
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     source_configurations: [
    #       {
    #         source_environment: "NSX", 
    #         source_s3_configuration: {
    #           s3_bucket: "source_bucket", 
    #           s3_bucket_owner: "012345678901", 
    #           s3_key: "source_key", 
    #         }, 
    #       }, 
    #     ], 
    #     tags: {
    #     }, 
    #     target_network: {
    #       inbound_cidr: "192.168.1.0/24", 
    #       topology: "ISOLATED_VPC", 
    #     }, 
    #     target_s3_configuration: {
    #       s3_bucket: "target_bucket", 
    #       s3_bucket_owner: "012345678901", 
    #     }, 
    #     updated_at: Time.parse(1735334198), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_migration_definition({
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.network_migration_definition_id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.source_configurations #=> Array
    #   resp.source_configurations[0].source_environment #=> String, one of "NSX", "VSPHERE", "FORTIGATE_FIREWALL", "PALO_ALTO_FIREWALL", "CISCO_ACI", "LOGICAL_MODEL", "MODELIZE_IT", "AWS_DISCOVERY_COLLECTOR", "MIGRATION_PLANNING_ARTIFACTS", "F5_BIGIP"
    #   resp.source_configurations[0].source_s3_configuration.s3_bucket #=> String
    #   resp.source_configurations[0].source_s3_configuration.s3_bucket_owner #=> String
    #   resp.source_configurations[0].source_s3_configuration.s3_key #=> String
    #   resp.definition_type #=> String, one of "MIGRATION", "NEW_NETWORK"
    #   resp.target_s3_configuration.s3_bucket #=> String
    #   resp.target_s3_configuration.s3_bucket_owner #=> String
    #   resp.target_network.topology #=> String, one of "ISOLATED_VPC", "HUB_AND_SPOKE"
    #   resp.target_network.inbound_cidr #=> String
    #   resp.target_network.outbound_cidr #=> String
    #   resp.target_network.inspection_cidr #=> String
    #   resp.target_deployment #=> String, one of "SINGLE_ACCOUNT", "MULTI_ACCOUNT"
    #   resp.vpc_provisioning_strategy #=> String, one of "CREATE_NEW", "USE_EXISTING"
    #   resp.cidr_mappings #=> Array
    #   resp.cidr_mappings[0].original_cidr #=> String
    #   resp.cidr_mappings[0].updated_cidr #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.scope_tags #=> Hash
    #   resp.scope_tags["ScopeTagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetNetworkMigrationDefinition AWS API Documentation
    #
    # @overload get_network_migration_definition(params = {})
    # @param [Hash] params ({})
    def get_network_migration_definition(params = {}, options = {})
      req = build_request(:get_network_migration_definition, params)
      req.send_request(options)
    end

    # Retrieves detailed information about a specific construct within a
    # mapper segment, including its properties and configuration data.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :segment_id
    #   The unique identifier of the mapper segment.
    #
    # @option params [required, String] :construct_id
    #   The unique identifier of the construct within the segment.
    #
    # @return [Types::GetNetworkMigrationMapperSegmentConstructResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkMigrationMapperSegmentConstructResponse#construct #construct} => Types::NetworkMigrationMapperSegmentConstruct
    #
    #
    # @example Example: Sample GetNetworkMigrationMapperSegmentConstruct call
    #
    #   resp = client.get_network_migration_mapper_segment_construct({
    #     construct_id: "abc45678-abcd-abcd-efab-012345678abc", 
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #     segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     construct: {
    #       name: "SegmentConstructName", 
    #       construct_id: "abc45678-abcd-abcd-efab-012345678abc", 
    #       construct_type: "AWS::EC2::VPC", 
    #       created_at: Time.parse(1735334198), 
    #       description: "Segment construct description", 
    #       logical_id: "logical-id1", 
    #       properties: {
    #         "CidrBlock" => "192.168.101.0/24", 
    #         "MapPublicIpOnLaunch" => "False", 
    #         "Tags" => "[{'Key': 'Name', 'Value': '/infra/tier-1s/cgw/segments/Lab1-veeam-test-192.168.101.0/24'}]", 
    #       }, 
    #       updated_at: Time.parse(1735334198), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_migration_mapper_segment_construct({
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     segment_id: "SegmentID", # required
    #     construct_id: "ConstructID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.construct.construct_id #=> String
    #   resp.construct.construct_type #=> String
    #   resp.construct.name #=> String
    #   resp.construct.description #=> String
    #   resp.construct.logical_id #=> String
    #   resp.construct.excluded #=> Boolean
    #   resp.construct.created_at #=> Time
    #   resp.construct.updated_at #=> Time
    #   resp.construct.properties #=> Hash
    #   resp.construct.properties["ConstructPropertyKey"] #=> String
    #   resp.construct.enriched_properties #=> Hash
    #   resp.construct.configuration.security_group.associations.cidrs #=> Array
    #   resp.construct.configuration.security_group.associations.cidrs[0] #=> String
    #   resp.construct.configuration.security_group.associations.vm_uui_ds #=> Array
    #   resp.construct.configuration.security_group.associations.vm_uui_ds[0] #=> String
    #   resp.construct.configuration.security_group.associations.user_provided_i_ds #=> Array
    #   resp.construct.configuration.security_group.associations.user_provided_i_ds[0] #=> String
    #   resp.construct.configuration.security_group_rule.enable_referencing #=> Boolean
    #   resp.construct.resource_configuration.subnet.availability_zone_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetNetworkMigrationMapperSegmentConstruct AWS API Documentation
    #
    # @overload get_network_migration_mapper_segment_construct(params = {})
    # @param [Hash] params ({})
    def get_network_migration_mapper_segment_construct(params = {}, options = {})
      req = build_request(:get_network_migration_mapper_segment_construct, params)
      req.send_request(options)
    end

    # Lists all ReplicationConfigurations, filtered by Source Server ID.
    #
    # @option params [required, String] :source_server_id
    #   Request to get Replication Configuration by Source Server ID.
    #
    # @option params [String] :account_id
    #   Request to get Replication Configuration by Account ID.
    #
    # @return [Types::ReplicationConfiguration] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ReplicationConfiguration#source_server_id #source_server_id} => String
    #   * {Types::ReplicationConfiguration#name #name} => String
    #   * {Types::ReplicationConfiguration#staging_area_subnet_id #staging_area_subnet_id} => String
    #   * {Types::ReplicationConfiguration#associate_default_security_group #associate_default_security_group} => Boolean
    #   * {Types::ReplicationConfiguration#replication_servers_security_groups_i_ds #replication_servers_security_groups_i_ds} => Array&lt;String&gt;
    #   * {Types::ReplicationConfiguration#replication_server_instance_type #replication_server_instance_type} => String
    #   * {Types::ReplicationConfiguration#use_dedicated_replication_server #use_dedicated_replication_server} => Boolean
    #   * {Types::ReplicationConfiguration#default_large_staging_disk_type #default_large_staging_disk_type} => String
    #   * {Types::ReplicationConfiguration#replicated_disks #replicated_disks} => Array&lt;Types::ReplicationConfigurationReplicatedDisk&gt;
    #   * {Types::ReplicationConfiguration#ebs_encryption #ebs_encryption} => String
    #   * {Types::ReplicationConfiguration#ebs_encryption_key_arn #ebs_encryption_key_arn} => String
    #   * {Types::ReplicationConfiguration#bandwidth_throttling #bandwidth_throttling} => Integer
    #   * {Types::ReplicationConfiguration#data_plane_routing #data_plane_routing} => String
    #   * {Types::ReplicationConfiguration#create_public_ip #create_public_ip} => Boolean
    #   * {Types::ReplicationConfiguration#staging_area_tags #staging_area_tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfiguration#use_fips_endpoint #use_fips_endpoint} => Boolean
    #   * {Types::ReplicationConfiguration#internet_protocol #internet_protocol} => String
    #   * {Types::ReplicationConfiguration#store_snapshot_on_local_zone #store_snapshot_on_local_zone} => Boolean
    #   * {Types::ReplicationConfiguration#outpost_snapshot_location #outpost_snapshot_location} => String
    #   * {Types::ReplicationConfiguration#storage_configuration #storage_configuration} => Types::StorageConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_replication_configuration({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.name #=> String
    #   resp.staging_area_subnet_id #=> String
    #   resp.associate_default_security_group #=> Boolean
    #   resp.replication_servers_security_groups_i_ds #=> Array
    #   resp.replication_servers_security_groups_i_ds[0] #=> String
    #   resp.replication_server_instance_type #=> String
    #   resp.use_dedicated_replication_server #=> Boolean
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "ST1", "GP3"
    #   resp.replicated_disks #=> Array
    #   resp.replicated_disks[0].device_name #=> String
    #   resp.replicated_disks[0].is_boot_disk #=> Boolean
    #   resp.replicated_disks[0].staging_disk_type #=> String, one of "AUTO", "GP2", "IO1", "SC1", "ST1", "STANDARD", "GP3", "IO2", "FSX_ONTAP"
    #   resp.replicated_disks[0].iops #=> Integer
    #   resp.replicated_disks[0].throughput #=> Integer
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.use_fips_endpoint #=> Boolean
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #   resp.store_snapshot_on_local_zone #=> Boolean
    #   resp.outpost_snapshot_location #=> String, one of "OUTPOST", "REGION"
    #   resp.storage_configuration.storage_type #=> String, one of "EBS", "FSX_ONTAP"
    #   resp.storage_configuration.fsx_ontap_configuration.storage_virtual_machine_id #=> String
    #   resp.storage_configuration.fsx_ontap_configuration.credentials_secret_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetReplicationConfiguration AWS API Documentation
    #
    # @overload get_replication_configuration(params = {})
    # @param [Hash] params ({})
    def get_replication_configuration(params = {}, options = {})
      req = build_request(:get_replication_configuration, params)
      req.send_request(options)
    end

    # Initialize Application Migration Service.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/InitializeService AWS API Documentation
    #
    # @overload initialize_service(params = {})
    # @param [Hash] params ({})
    def initialize_service(params = {}, options = {})
      req = build_request(:initialize_service, params)
      req.send_request(options)
    end

    # Retrieves all applications or multiple applications by ID.
    #
    # @option params [Types::ListApplicationsRequestFilters] :filters
    #   Applications list filters.
    #
    # @option params [Integer] :max_results
    #   Maximum results to return when listing applications.
    #
    # @option params [String] :next_token
    #   Request next token.
    #
    # @option params [String] :account_id
    #   Applications list Account ID.
    #
    # @return [Types::ListApplicationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListApplicationsResponse#items #items} => Array&lt;Types::Application&gt;
    #   * {Types::ListApplicationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_applications({
    #     filters: {
    #       application_i_ds: ["ApplicationID"],
    #       is_archived: false,
    #       wave_i_ds: ["WaveID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].application_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].is_archived #=> Boolean
    #   resp.items[0].application_aggregated_status.last_update_date_time #=> String
    #   resp.items[0].application_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.items[0].application_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.items[0].application_aggregated_status.total_source_servers #=> Integer
    #   resp.items[0].creation_date_time #=> String
    #   resp.items[0].last_modified_date_time #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].wave_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListApplications AWS API Documentation
    #
    # @overload list_applications(params = {})
    # @param [Hash] params ({})
    def list_applications(params = {}, options = {})
      req = build_request(:list_applications, params)
      req.send_request(options)
    end

    # List Connectors.
    #
    # @option params [Types::ListConnectorsRequestFilters] :filters
    #   List Connectors Request filters.
    #
    # @option params [Integer] :max_results
    #   List Connectors Request max results.
    #
    # @option params [String] :next_token
    #   List Connectors Request next token.
    #
    # @return [Types::ListConnectorsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListConnectorsResponse#items #items} => Array&lt;Types::Connector&gt;
    #   * {Types::ListConnectorsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_connectors({
    #     filters: {
    #       connector_i_ds: ["ConnectorID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].connector_id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].ssm_instance_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].ssm_command_config.s3_output_enabled #=> Boolean
    #   resp.items[0].ssm_command_config.output_s3_bucket_name #=> String
    #   resp.items[0].ssm_command_config.cloud_watch_output_enabled #=> Boolean
    #   resp.items[0].ssm_command_config.cloud_watch_log_group_name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListConnectors AWS API Documentation
    #
    # @overload list_connectors(params = {})
    # @param [Hash] params ({})
    def list_connectors(params = {}, options = {})
      req = build_request(:list_connectors, params)
      req.send_request(options)
    end

    # List export errors.
    #
    # @option params [required, String] :export_id
    #   List export errors request export id.
    #
    # @option params [Integer] :max_results
    #   List export errors request max results.
    #
    # @option params [String] :next_token
    #   List export errors request next token.
    #
    # @return [Types::ListExportErrorsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListExportErrorsResponse#items #items} => Array&lt;Types::ExportTaskError&gt;
    #   * {Types::ListExportErrorsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_export_errors({
    #     export_id: "ExportID", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].error_date_time #=> String
    #   resp.items[0].error_data.raw_error #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListExportErrors AWS API Documentation
    #
    # @overload list_export_errors(params = {})
    # @param [Hash] params ({})
    def list_export_errors(params = {}, options = {})
      req = build_request(:list_export_errors, params)
      req.send_request(options)
    end

    # List exports.
    #
    # @option params [Types::ListExportsRequestFilters] :filters
    #   List exports request filters.
    #
    # @option params [Integer] :max_results
    #   List export request max results.
    #
    # @option params [String] :next_token
    #   List export request next token.
    #
    # @return [Types::ListExportsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListExportsResponse#items #items} => Array&lt;Types::ExportTask&gt;
    #   * {Types::ListExportsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_exports({
    #     filters: {
    #       export_i_ds: ["ExportID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].export_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].s3_bucket #=> String
    #   resp.items[0].s3_key #=> String
    #   resp.items[0].s3_bucket_owner #=> String
    #   resp.items[0].creation_date_time #=> String
    #   resp.items[0].end_date_time #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "FAILED", "SUCCEEDED"
    #   resp.items[0].progress_percentage #=> Float
    #   resp.items[0].summary.servers_count #=> Integer
    #   resp.items[0].summary.applications_count #=> Integer
    #   resp.items[0].summary.waves_count #=> Integer
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListExports AWS API Documentation
    #
    # @overload list_exports(params = {})
    # @param [Hash] params ({})
    def list_exports(params = {}, options = {})
      req = build_request(:list_exports, params)
      req.send_request(options)
    end

    # List import errors.
    #
    # @option params [required, String] :import_id
    #   List import errors request import id.
    #
    # @option params [Integer] :max_results
    #   List import errors request max results.
    #
    # @option params [String] :next_token
    #   List import errors request next token.
    #
    # @return [Types::ListImportErrorsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListImportErrorsResponse#items #items} => Array&lt;Types::ImportTaskError&gt;
    #   * {Types::ListImportErrorsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_import_errors({
    #     import_id: "ImportID", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].error_date_time #=> String
    #   resp.items[0].error_type #=> String, one of "VALIDATION_ERROR", "PROCESSING_ERROR"
    #   resp.items[0].error_data.source_server_id #=> String
    #   resp.items[0].error_data.application_id #=> String
    #   resp.items[0].error_data.wave_id #=> String
    #   resp.items[0].error_data.ec2_launch_template_id #=> String
    #   resp.items[0].error_data.row_number #=> Integer
    #   resp.items[0].error_data.raw_error #=> String
    #   resp.items[0].error_data.account_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportErrors AWS API Documentation
    #
    # @overload list_import_errors(params = {})
    # @param [Hash] params ({})
    def list_import_errors(params = {}, options = {})
      req = build_request(:list_import_errors, params)
      req.send_request(options)
    end

    # Lists import file enrichment jobs with optional filtering by job IDs.
    #
    # @option params [Types::ListImportFileEnrichmentsFilters] :filters
    #   Filters to apply when listing import file enrichment jobs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListImportFileEnrichmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListImportFileEnrichmentsResponse#items #items} => Array&lt;Types::ImportFileEnrichment&gt;
    #   * {Types::ListImportFileEnrichmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListImportFileEnrichments call
    #
    #   resp = client.list_import_file_enrichments({
    #     filters: {
    #       job_i_ds: [
    #         "01234567-abcd-abcd-efab-0123456789ab", 
    #       ], 
    #     }, 
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         created_at: Time.parse(1735334198), 
    #         ended_at: Time.parse(1735334258), 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         s3_bucket_target: {
    #           s3_bucket: "my-target-bucket", 
    #           s3_bucket_owner: "123456789012", 
    #           s3_key: "enriched/output.csv", 
    #         }, 
    #         status: "SUCCEEDED", 
    #         status_details: "Import file enrichment completed successfully", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_import_file_enrichments({
    #     filters: {
    #       job_i_ds: ["ImportFileEnrichmentJobID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "FAILED", "SUCCEEDED", "SUCCEEDED_WITH_WARNINGS"
    #   resp.items[0].status_details #=> String
    #   resp.items[0].checksum.encryption_algorithm #=> String, one of "SHA256"
    #   resp.items[0].checksum.hash #=> String
    #   resp.items[0].s3_bucket_target.s3_bucket #=> String
    #   resp.items[0].s3_bucket_target.s3_bucket_owner #=> String
    #   resp.items[0].s3_bucket_target.s3_key #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportFileEnrichments AWS API Documentation
    #
    # @overload list_import_file_enrichments(params = {})
    # @param [Hash] params ({})
    def list_import_file_enrichments(params = {}, options = {})
      req = build_request(:list_import_file_enrichments, params)
      req.send_request(options)
    end

    # List imports.
    #
    # @option params [Types::ListImportsRequestFilters] :filters
    #   List imports request filters.
    #
    # @option params [Integer] :max_results
    #   List imports request max results.
    #
    # @option params [String] :next_token
    #   List imports request next token.
    #
    # @return [Types::ListImportsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListImportsResponse#items #items} => Array&lt;Types::ImportTask&gt;
    #   * {Types::ListImportsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_imports({
    #     filters: {
    #       import_i_ds: ["ImportID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].import_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].s3_bucket_source.s3_bucket #=> String
    #   resp.items[0].s3_bucket_source.s3_key #=> String
    #   resp.items[0].s3_bucket_source.s3_bucket_owner #=> String
    #   resp.items[0].creation_date_time #=> String
    #   resp.items[0].end_date_time #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "FAILED", "SUCCEEDED"
    #   resp.items[0].progress_percentage #=> Float
    #   resp.items[0].summary.waves.created_count #=> Integer
    #   resp.items[0].summary.waves.modified_count #=> Integer
    #   resp.items[0].summary.applications.created_count #=> Integer
    #   resp.items[0].summary.applications.modified_count #=> Integer
    #   resp.items[0].summary.servers.created_count #=> Integer
    #   resp.items[0].summary.servers.modified_count #=> Integer
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImports AWS API Documentation
    #
    # @overload list_imports(params = {})
    # @param [Hash] params ({})
    def list_imports(params = {}, options = {})
      req = build_request(:list_imports, params)
      req.send_request(options)
    end

    # List Managed Accounts.
    #
    # @option params [Integer] :max_results
    #   List managed accounts request max results.
    #
    # @option params [String] :next_token
    #   List managed accounts request next token.
    #
    # @return [Types::ListManagedAccountsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListManagedAccountsResponse#items #items} => Array&lt;Types::ManagedAccount&gt;
    #   * {Types::ListManagedAccountsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_managed_accounts({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].account_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListManagedAccounts AWS API Documentation
    #
    # @overload list_managed_accounts(params = {})
    # @param [Hash] params ({})
    def list_managed_accounts(params = {}, options = {})
      req = build_request(:list_managed_accounts, params)
      req.send_request(options)
    end

    # Lists network migration analysis jobs for a specified execution.
    # Returns information about analysis job status and results.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution to list
    #   analyses for.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationAnalysesFilters] :filters
    #   Filters to apply when listing analysis jobs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationAnalysesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationAnalysesResponse#items #items} => Array&lt;Types::NetworkMigrationAnalysisJobDetails&gt;
    #   * {Types::ListNetworkMigrationAnalysesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationAnalyses call
    #
    #   resp = client.list_network_migration_analyses({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         created_at: Time.parse(1735334198), 
    #         ended_at: Time.parse(1735334258), 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         status: "SUCCEEDED", 
    #         status_details: "Job status details", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_analyses({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       job_i_ds: ["NetworkMigrationJobID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "SUCCEEDED", "FAILED"
    #   resp.items[0].status_details #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalyses AWS API Documentation
    #
    # @overload list_network_migration_analyses(params = {})
    # @param [Hash] params ({})
    def list_network_migration_analyses(params = {}, options = {})
      req = build_request(:list_network_migration_analyses, params)
      req.send_request(options)
    end

    # Lists the results of network migration analyses, showing connectivity
    # and compatibility findings for migrated resources.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationAnalysisResultsFilters] :filters
    #   Filters to apply when listing analysis results, such as VPC IDs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationAnalysisResultsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationAnalysisResultsResponse#items #items} => Array&lt;Types::NetworkMigrationAnalysisResult&gt;
    #   * {Types::ListNetworkMigrationAnalysisResultsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationAnalysisResults call
    #
    #   resp = client.list_network_migration_analysis_results({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         analysis_result: "analysis result", 
    #         analyzer_type: "REACHABILITY_ANALYZER", 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         source: {
    #           subnet_id: "subnet-12345678", 
    #           vpc_id: "vpc-12345678", 
    #         }, 
    #         status: "SUCCEEDED", 
    #         target: {
    #           subnet_id: "subnet-01234567", 
    #           vpc_id: "vpc-01234567", 
    #         }, 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_analysis_results({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       vpc_i_ds: ["VpcID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].analyzer_type #=> String, one of "REACHABILITY_ANALYZER"
    #   resp.items[0].source.vpc_id #=> String
    #   resp.items[0].source.subnet_id #=> String
    #   resp.items[0].target.vpc_id #=> String
    #   resp.items[0].target.subnet_id #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "SUCCEEDED", "FAILED"
    #   resp.items[0].analysis_result #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalysisResults AWS API Documentation
    #
    # @overload list_network_migration_analysis_results(params = {})
    # @param [Hash] params ({})
    def list_network_migration_analysis_results(params = {}, options = {})
      req = build_request(:list_network_migration_analysis_results, params)
      req.send_request(options)
    end

    # Lists code generation segments, which represent individual
    # infrastructure components generated as code templates.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationCodeGenerationSegmentsFilters] :filters
    #   Filters to apply when listing code generation segments.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationCodeGenerationSegmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationCodeGenerationSegmentsResponse#items #items} => Array&lt;Types::NetworkMigrationCodeGenerationSegment&gt;
    #   * {Types::ListNetworkMigrationCodeGenerationSegmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationCodeGenerationSegments call
    #
    #   resp = client.list_network_migration_code_generation_segments({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         artifacts: [
    #           {
    #             artifact_id: "a2345678-abcd-abcd-efab-0123456789ab", 
    #             artifact_sub_type: "STACK", 
    #             artifact_type: "CDK_TYPESCRIPT", 
    #             checksum: {
    #               encryption_algorithm: "SHA256", 
    #               hash: "0123456789aAbBcCdDeEfF0123456789", 
    #             }, 
    #             created_at: Time.parse(1735334198), 
    #             logical_id: "logical-id2", 
    #             output_s3_configuration: {
    #               s3_bucket: "s3_bucket", 
    #               s3_bucket_owner: "012345678901", 
    #               s3_key: "S3KeyName", 
    #             }, 
    #           }, 
    #         ], 
    #         created_at: Time.parse(1735334198), 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         logical_id: "logical-id1", 
    #         mapper_segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #         segment_type: "WORKLOAD", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_code_generation_segments({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       segment_i_ds: ["SegmentID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].segment_id #=> String
    #   resp.items[0].segment_type #=> String, one of "WORKLOAD", "APPLIANCE", "NETWORK"
    #   resp.items[0].logical_id #=> String
    #   resp.items[0].mapper_segment_id #=> String
    #   resp.items[0].artifacts #=> Array
    #   resp.items[0].artifacts[0].artifact_id #=> String
    #   resp.items[0].artifacts[0].artifact_type #=> String, one of "CDK_TYPESCRIPT", "CLOUDFORMATION_TEMPLATE", "CDKTF_TYPESCRIPT", "TERRAFORM_CONFIGURATION", "CDK_L2_TYPESCRIPT"
    #   resp.items[0].artifacts[0].artifact_sub_type #=> String, one of "APPLICATION", "NESTED_STACK", "STACK"
    #   resp.items[0].artifacts[0].logical_id #=> String
    #   resp.items[0].artifacts[0].output_s3_configuration.s3_bucket #=> String
    #   resp.items[0].artifacts[0].output_s3_configuration.s3_bucket_owner #=> String
    #   resp.items[0].artifacts[0].output_s3_configuration.s3_key #=> String
    #   resp.items[0].artifacts[0].checksum.encryption_algorithm #=> String, one of "SHA256"
    #   resp.items[0].artifacts[0].checksum.hash #=> String
    #   resp.items[0].artifacts[0].created_at #=> Time
    #   resp.items[0].referenced_segments #=> Array
    #   resp.items[0].referenced_segments[0] #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerationSegments AWS API Documentation
    #
    # @overload list_network_migration_code_generation_segments(params = {})
    # @param [Hash] params ({})
    def list_network_migration_code_generation_segments(params = {}, options = {})
      req = build_request(:list_network_migration_code_generation_segments, params)
      req.send_request(options)
    end

    # Lists network migration code generation jobs, which convert network
    # mappings into infrastructure-as-code templates.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationCodeGenerationsFilters] :filters
    #   Filters to apply when listing code generation jobs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationCodeGenerationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationCodeGenerationsResponse#items #items} => Array&lt;Types::NetworkMigrationCodeGenerationJobDetails&gt;
    #   * {Types::ListNetworkMigrationCodeGenerationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationCodeGenerations call
    #
    #   resp = client.list_network_migration_code_generations({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         created_at: Time.parse(1735334198), 
    #         ended_at: Time.parse(1735334258), 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         status: "SUCCEEDED", 
    #         status_details: "Job status details", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_code_generations({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       job_i_ds: ["NetworkMigrationJobID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "SUCCEEDED", "FAILED"
    #   resp.items[0].status_details #=> String
    #   resp.items[0].code_generation_output_format_status_details_map #=> Hash
    #   resp.items[0].code_generation_output_format_status_details_map["CodeGenerationOutputFormatType"].status #=> String, one of "SUCCEEDED", "FAILED"
    #   resp.items[0].code_generation_output_format_status_details_map["CodeGenerationOutputFormatType"].status_detail_list #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerations AWS API Documentation
    #
    # @overload list_network_migration_code_generations(params = {})
    # @param [Hash] params ({})
    def list_network_migration_code_generations(params = {}, options = {})
      req = build_request(:list_network_migration_code_generations, params)
      req.send_request(options)
    end

    # Lists all network migration definitions in the account, with optional
    # filtering.
    #
    # @option params [Types::ListNetworkMigrationDefinitionsRequestFilters] :filters
    #   Filters to apply when listing network migration definitions.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @return [Types::ListNetworkMigrationDefinitionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationDefinitionsResponse#items #items} => Array&lt;Types::NetworkMigrationDefinitionSummary&gt;
    #   * {Types::ListNetworkMigrationDefinitionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationDefinitions call
    #
    #   resp = client.list_network_migration_definitions({
    #     filters: {
    #       network_migration_definition_i_ds: [
    #         "nmd-01234567891234567", 
    #       ], 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "network1", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         source_environment: "NSX", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_definitions({
    #     filters: {
    #       network_migration_definition_i_ds: ["NetworkMigrationDefinitionID"],
    #     },
    #     next_token: "PaginationToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].source_environment #=> String, one of "NSX", "VSPHERE", "FORTIGATE_FIREWALL", "PALO_ALTO_FIREWALL", "CISCO_ACI", "LOGICAL_MODEL", "MODELIZE_IT", "AWS_DISCOVERY_COLLECTOR", "MIGRATION_PLANNING_ARTIFACTS", "F5_BIGIP"
    #   resp.items[0].arn #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].scope_tags #=> Hash
    #   resp.items[0].scope_tags["ScopeTagKey"] #=> String
    #   resp.items[0].definition_type #=> String, one of "MIGRATION", "NEW_NETWORK"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDefinitions AWS API Documentation
    #
    # @overload list_network_migration_definitions(params = {})
    # @param [Hash] params ({})
    def list_network_migration_definitions(params = {}, options = {})
      req = build_request(:list_network_migration_definitions, params)
      req.send_request(options)
    end

    # Lists CloudFormation stacks that have been deployed as part of the
    # network migration.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationDeployedStacksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationDeployedStacksResponse#items #items} => Array&lt;Types::NetworkMigrationDeployedStackDetails&gt;
    #   * {Types::ListNetworkMigrationDeployedStacksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationDeployedStacks call
    #
    #   resp = client.list_network_migration_deployed_stacks({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         failed_resources: [
    #         ], 
    #         segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #         stack_logical_id: "logical-id1", 
    #         stack_physical_id: "arn:aws:cloudformation:us-east-1:012345678901:stack/ExampleStack/b2345678-abcd-abcd-efab-0123456789ab", 
    #         status: "CREATE_STARTED", 
    #         target_account: "234567890123", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_deployed_stacks({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].status #=> String, one of "CREATE_COMPLETE", "CREATE_FAILED", "CREATE_STARTED", "DELETE_COMPLETE", "DELETE_FAILED", "DELETE_STARTED"
    #   resp.items[0].stack_physical_id #=> String
    #   resp.items[0].stack_logical_id #=> String
    #   resp.items[0].segment_id #=> String
    #   resp.items[0].target_account #=> String
    #   resp.items[0].failed_resources #=> Array
    #   resp.items[0].failed_resources[0].logical_id #=> String
    #   resp.items[0].failed_resources[0].status #=> String, one of "CREATE_FAILED", "DELETE_FAILED"
    #   resp.items[0].failed_resources[0].status_reason #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDeployedStacks AWS API Documentation
    #
    # @overload list_network_migration_deployed_stacks(params = {})
    # @param [Hash] params ({})
    def list_network_migration_deployed_stacks(params = {}, options = {})
      req = build_request(:list_network_migration_deployed_stacks, params)
      req.send_request(options)
    end

    # Lists network migration deployment jobs and their current status.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationDeployerJobFilters] :filters
    #   Filters to apply when listing deployment jobs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationDeployerJobResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationDeployerJobResponse#items #items} => Array&lt;Types::NetworkMigrationDeployerJobDetails&gt;
    #   * {Types::ListNetworkMigrationDeployerJobResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationDeployments call
    #
    #   resp = client.list_network_migration_deployments({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         created_at: Time.parse(1735334198), 
    #         ended_at: Time.parse(1735334258), 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         status: "SUCCEEDED", 
    #         status_details: "Job status details", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_deployments({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       job_i_ds: ["NetworkMigrationJobID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "SUCCEEDED", "FAILED"
    #   resp.items[0].status_details #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDeployments AWS API Documentation
    #
    # @overload list_network_migration_deployments(params = {})
    # @param [Hash] params ({})
    def list_network_migration_deployments(params = {}, options = {})
      req = build_request(:list_network_migration_deployments, params)
      req.send_request(options)
    end

    # Lists network migration execution instances for a given definition,
    # showing the status and progress of each execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition to list
    #   executions for.
    #
    # @option params [Types::ListNetworkMigrationExecutionRequestFilters] :filters
    #   Filters to apply when listing executions, such as status or execution
    #   ID.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @return [Types::ListNetworkMigrationExecutionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationExecutionsResponse#items #items} => Array&lt;Types::NetworkMigrationExecution&gt;
    #   * {Types::ListNetworkMigrationExecutionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationExecutions call
    #
    #   resp = client.list_network_migration_executions({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         activity: "CODE_GENERATION", 
    #         created_at: Time.parse(1735334198), 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         stage: "CODE_GENERATION", 
    #         status: "SUCCEEDED", 
    #         tags: {
    #         }, 
    #         updated_at: Time.parse(1735334198), 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_executions({
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       network_migration_execution_i_ds: ["NetworkMigrationExecutionID"],
    #       network_migration_execution_statuses: ["PENDING"], # accepts PENDING, STARTED, SUCCEEDED, FAILED
    #     },
    #     next_token: "PaginationToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "SUCCEEDED", "FAILED"
    #   resp.items[0].stage #=> String, one of "MAPPING", "CODE_GENERATION", "DEPLOY", "DEPLOYED_STACKS_DELETION", "ANALYZE"
    #   resp.items[0].activity #=> String, one of "MAPPING", "MAPPING_UPDATE", "CODE_GENERATION", "DEPLOY", "DEPLOYED_STACKS_DELETION", "ANALYZE"
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationExecutions AWS API Documentation
    #
    # @overload list_network_migration_executions(params = {})
    # @param [Hash] params ({})
    def list_network_migration_executions(params = {}, options = {})
      req = build_request(:list_network_migration_executions, params)
      req.send_request(options)
    end

    # Lists network migration insights for a network migration definition.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [String] :network_migration_execution_id
    #   The unique identifier of the network migration execution to narrow the
    #   results to.
    #
    # @option params [String] :producer_id
    #   The identifier of the job or API request to narrow the results to.
    #
    # @option params [String] :segment_id
    #   The unique identifier of the segment to narrow the results to.
    #
    # @option params [String] :construct_id
    #   The unique identifier of the construct to narrow the results to.
    #
    # @option params [Types::ListNetworkMigrationInsightsFilters] :filters
    #   Filters to apply when listing insights.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationInsightsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationInsightsResponse#items #items} => Array&lt;Types::NetworkMigrationInsight&gt;
    #   * {Types::ListNetworkMigrationInsightsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the WARNING insights a mapping job recorded for one construct
    #
    #   resp = client.list_network_migration_insights({
    #     filters: {
    #       insight_types: [
    #         "WARNING", 
    #       ], 
    #     }, 
    #     network_migration_definition_id: "nmd-54cf850b22f7cf65e", 
    #     network_migration_execution_id: "b1235ba8-398e-4ef0-b803-78c8c85b5021", 
    #     producer_id: "f7aa9266-b070-421b-a630-e503783b7f12", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         construct_id: "533af212-2d0b-4a98-a89c-c01cd2070b5b", 
    #         created_at: Time.parse(1793621845), 
    #         insight_id: "0bf04d20-205b-58f6-ac5d-9419e1decf8b", 
    #         insight_level: "CONSTRUCT", 
    #         insight_message: {
    #           code: "mapper.load_balancers.alb_address_conflict_risk", 
    #           message: "AWS picks this application load balancer's addresses in its subnets when NM deploys it, before the servers launch, and adds more as it scales. Its subnets hold 2 addresses of servers or network load balancers: a server that keeps its address fails to launch, and a network load balancer fails to deploy, if this load balancer took it first. In each zone the load balancer uses the subnet with the most addresses free.", 
    #           topic: "load_balancers.placement", 
    #         }, 
    #         insight_type: "WARNING", 
    #         network_migration_definition_id: "nmd-54cf850b22f7cf65e", 
    #         network_migration_execution_id: "b1235ba8-398e-4ef0-b803-78c8c85b5021", 
    #         producer_id: "f7aa9266-b070-421b-a630-e503783b7f12", 
    #         producer_name: "MAPPING", 
    #         producer_type: "JOB", 
    #         segment_id: "47088070-f6d7-4724-846e-bce3ee48a2d0", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_insights({
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     network_migration_execution_id: "NetworkMigrationExecutionID",
    #     producer_id: "InsightProducerID",
    #     segment_id: "SegmentID",
    #     construct_id: "ConstructID",
    #     filters: {
    #       insight_types: ["INTENT_GAP"], # accepts INTENT_GAP, WARNING, QUESTION, INFO, ERROR, CONTEXT, EXCLUDED, BEHAVIOR_CHANGE
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].producer_id #=> String
    #   resp.items[0].producer_type #=> String, one of "JOB", "API"
    #   resp.items[0].producer_name #=> String, one of "MAPPING", "MAPPING_UPDATE", "CODE_GENERATION", "DEPLOY", "DEPLOYED_STACKS_DELETION", "ANALYZE"
    #   resp.items[0].segment_id #=> String
    #   resp.items[0].construct_id #=> String
    #   resp.items[0].insight_id #=> String
    #   resp.items[0].insight_level #=> String, one of "RUN", "SEGMENT", "CONSTRUCT"
    #   resp.items[0].insight_type #=> String, one of "INTENT_GAP", "WARNING", "QUESTION", "INFO", "ERROR", "CONTEXT", "EXCLUDED", "BEHAVIOR_CHANGE"
    #   resp.items[0].insight_message.code #=> String
    #   resp.items[0].insight_message.message #=> String
    #   resp.items[0].insight_message.topic #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationInsights AWS API Documentation
    #
    # @overload list_network_migration_insights(params = {})
    # @param [Hash] params ({})
    def list_network_migration_insights(params = {}, options = {})
      req = build_request(:list_network_migration_insights, params)
      req.send_request(options)
    end

    # Lists constructs within a mapper segment, representing individual
    # infrastructure components like VPCs, subnets, or security groups.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [required, String] :segment_id
    #   The unique identifier of the segment to list constructs for.
    #
    # @option params [Types::ListNetworkMigrationMapperSegmentConstructsFilters] :filters
    #   Filters to apply when listing constructs, such as construct type or
    #   ID.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Boolean] :include_enriched_properties
    #   Whether to return construct properties using their native value types.
    #
    # @option params [Boolean] :include_configuration
    #   Whether to return construct-type-specific behavioral configuration.
    #
    # @return [Types::ListNetworkMigrationMapperSegmentConstructsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationMapperSegmentConstructsResponse#items #items} => Array&lt;Types::NetworkMigrationMapperSegmentConstruct&gt;
    #   * {Types::ListNetworkMigrationMapperSegmentConstructsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationMapperSegmentConstructs call with properties enabled
    #
    #   resp = client.list_network_migration_mapper_segment_constructs({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #     segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "SegmentConstructName", 
    #         construct_id: "abc45678-abcd-abcd-efab-012345678abc", 
    #         construct_type: "AWS::EC2::VPC", 
    #         created_at: Time.parse(1735334198), 
    #         description: "Segment construct description", 
    #         logical_id: "logical-id1", 
    #         properties: {
    #           "CidrBlock" => "192.168.101.0/24", 
    #           "MapPublicIpOnLaunch" => "False", 
    #           "Tags" => "[{'Key': 'Name', 'Value': '/infra/tier-1s/cgw/segments/Lab1-veeam-test-192.168.101.0/24'}]", 
    #         }, 
    #         updated_at: Time.parse(1735334198), 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Example: Sample ListNetworkMigrationMapperSegmentConstructs call with properties disabled (default)
    #
    #   resp = client.list_network_migration_mapper_segment_constructs({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #     segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "SegmentConstructName", 
    #         construct_id: "abc45678-abcd-abcd-efab-012345678abc", 
    #         construct_type: "AWS::EC2::VPC", 
    #         created_at: Time.parse(1735334198), 
    #         description: "Segment construct description", 
    #         logical_id: "logical-id1", 
    #         updated_at: Time.parse(1735334198), 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_mapper_segment_constructs({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     segment_id: "SegmentID", # required
    #     filters: {
    #       construct_i_ds: ["ConstructID"],
    #       construct_types: ["NetworkMigrationMapperSegmentConstructType"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     include_enriched_properties: false,
    #     include_configuration: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].construct_id #=> String
    #   resp.items[0].construct_type #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].logical_id #=> String
    #   resp.items[0].excluded #=> Boolean
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].properties #=> Hash
    #   resp.items[0].properties["ConstructPropertyKey"] #=> String
    #   resp.items[0].enriched_properties #=> Hash
    #   resp.items[0].configuration.security_group.associations.cidrs #=> Array
    #   resp.items[0].configuration.security_group.associations.cidrs[0] #=> String
    #   resp.items[0].configuration.security_group.associations.vm_uui_ds #=> Array
    #   resp.items[0].configuration.security_group.associations.vm_uui_ds[0] #=> String
    #   resp.items[0].configuration.security_group.associations.user_provided_i_ds #=> Array
    #   resp.items[0].configuration.security_group.associations.user_provided_i_ds[0] #=> String
    #   resp.items[0].configuration.security_group_rule.enable_referencing #=> Boolean
    #   resp.items[0].resource_configuration.subnet.availability_zone_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegmentConstructs AWS API Documentation
    #
    # @overload list_network_migration_mapper_segment_constructs(params = {})
    # @param [Hash] params ({})
    def list_network_migration_mapper_segment_constructs(params = {}, options = {})
      req = build_request(:list_network_migration_mapper_segment_constructs, params)
      req.send_request(options)
    end

    # Lists mapper segments, which represent logical groupings of network
    # resources to be migrated together.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationMapperSegmentsFilters] :filters
    #   Filters to apply when listing segments.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationMapperSegmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationMapperSegmentsResponse#items #items} => Array&lt;Types::NetworkMigrationMapperSegment&gt;
    #   * {Types::ListNetworkMigrationMapperSegmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationMapperSegments call
    #
    #   resp = client.list_network_migration_mapper_segments({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "SegmentName", 
    #         checksum: {
    #           encryption_algorithm: "SHA256", 
    #           hash: "0123456789aAbBcCdDeEfF0123456789", 
    #         }, 
    #         created_at: Time.parse(1735334198), 
    #         description: "Segment description", 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         logical_id: "logical-id1", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         output_s3_configuration: {
    #           s3_bucket: "s3_bucket", 
    #           s3_bucket_owner: "012345678901", 
    #           s3_key: "S3KeyName", 
    #         }, 
    #         segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #         segment_type: "WORKLOAD", 
    #         updated_at: Time.parse(1735334198), 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_mapper_segments({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       segment_i_ds: ["SegmentID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].segment_id #=> String
    #   resp.items[0].segment_type #=> String, one of "WORKLOAD", "APPLIANCE"
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].logical_id #=> String
    #   resp.items[0].checksum.encryption_algorithm #=> String, one of "SHA256"
    #   resp.items[0].checksum.hash #=> String
    #   resp.items[0].output_s3_configuration.s3_bucket #=> String
    #   resp.items[0].output_s3_configuration.s3_bucket_owner #=> String
    #   resp.items[0].output_s3_configuration.s3_key #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].scope_tags #=> Hash
    #   resp.items[0].scope_tags["ScopeTagKey"] #=> String
    #   resp.items[0].target_account #=> String
    #   resp.items[0].referenced_segments #=> Array
    #   resp.items[0].referenced_segments[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegments AWS API Documentation
    #
    # @overload list_network_migration_mapper_segments(params = {})
    # @param [Hash] params ({})
    def list_network_migration_mapper_segments(params = {}, options = {})
      req = build_request(:list_network_migration_mapper_segments, params)
      req.send_request(options)
    end

    # Lists mapping update jobs, which apply customer modifications to the
    # generated network mappings.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationMappingUpdatesFilters] :filters
    #   Filters to apply when listing mapping update jobs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationMappingUpdatesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationMappingUpdatesResponse#items #items} => Array&lt;Types::NetworkMigrationMappingUpdateJobDetails&gt;
    #   * {Types::ListNetworkMigrationMappingUpdatesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationMappingUpdates call
    #
    #   resp = client.list_network_migration_mapping_updates({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         created_at: Time.parse(1735334198), 
    #         ended_at: Time.parse(1735334258), 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         status: "SUCCEEDED", 
    #         status_details: "Job status details", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_mapping_updates({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       job_i_ds: ["NetworkMigrationJobID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "SUCCEEDED", "FAILED"
    #   resp.items[0].status_details #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappingUpdates AWS API Documentation
    #
    # @overload list_network_migration_mapping_updates(params = {})
    # @param [Hash] params ({})
    def list_network_migration_mapping_updates(params = {}, options = {})
      req = build_request(:list_network_migration_mapping_updates, params)
      req.send_request(options)
    end

    # Lists network migration mapping jobs, which analyze and create
    # relationships between source and target network resources.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Types::ListNetworkMigrationMappingsFilters] :filters
    #   Filters to apply when listing mapping jobs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkMigrationMappingsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkMigrationMappingsResponse#items #items} => Array&lt;Types::NetworkMigrationMappingJobDetails&gt;
    #   * {Types::ListNetworkMigrationMappingsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Sample ListNetworkMigrationMappings call
    #
    #   resp = client.list_network_migration_mappings({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         created_at: Time.parse(1735334198), 
    #         ended_at: Time.parse(1735334258), 
    #         job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #         network_migration_definition_id: "nmd-01234567891234567", 
    #         network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #         status: "SUCCEEDED", 
    #         status_details: "Job status details", 
    #       }, 
    #     ], 
    #     next_token: "NextTokenId", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_migration_mappings({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     filters: {
    #       job_i_ds: ["NetworkMigrationJobID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].network_migration_execution_id #=> String
    #   resp.items[0].network_migration_definition_id #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "SUCCEEDED", "FAILED"
    #   resp.items[0].status_details #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappings AWS API Documentation
    #
    # @overload list_network_migration_mappings(params = {})
    # @param [Hash] params ({})
    def list_network_migration_mappings(params = {}, options = {})
      req = build_request(:list_network_migration_mappings, params)
      req.send_request(options)
    end

    # Lists the latest invocation result of each source action that ran on a
    # source server.
    #
    # @option params [required, String] :source_server_id
    #   The unique identifier of the source server to list invocation results
    #   for.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::ListRemoteSourceActionInvocationResultsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRemoteSourceActionInvocationResultsResponse#items #items} => Array&lt;Types::RemoteSourceActionInvocationResult&gt;
    #   * {Types::ListRemoteSourceActionInvocationResultsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_remote_source_action_invocation_results({
    #     source_server_id: "SourceServerID", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].remote_source_action_id #=> String
    #   resp.items[0].connector_owner_account_id #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "IN_PROGRESS", "DELAYED", "SUCCESS", "CANCELLED", "TIMED_OUT", "FAILED", "CANCELLING", "STALLED"
    #   resp.items[0].started_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionInvocationResults AWS API Documentation
    #
    # @overload list_remote_source_action_invocation_results(params = {})
    # @param [Hash] params ({})
    def list_remote_source_action_invocation_results(params = {}, options = {})
      req = build_request(:list_remote_source_action_invocation_results, params)
      req.send_request(options)
    end

    # Lists the invocations of a source action job, one for each source
    # server and source action, with optional filtering.
    #
    # @option params [required, String] :remote_source_action_job_id
    #   The unique identifier of the job to list invocations for.
    #
    # @option params [Types::ListRemoteSourceActionInvocationsRequestFilters] :filters
    #   Filters to apply when listing invocations, such as source server or
    #   status.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::ListRemoteSourceActionInvocationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRemoteSourceActionInvocationsResponse#items #items} => Array&lt;Types::RemoteSourceActionInvocation&gt;
    #   * {Types::ListRemoteSourceActionInvocationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_remote_source_action_invocations({
    #     remote_source_action_job_id: "RemoteSourceActionJobID", # required
    #     filters: {
    #       source_server_arns: ["SourceServerArn"],
    #       remote_source_action_arns: ["RemoteSourceActionArn"],
    #       statuses: ["PENDING"], # accepts PENDING, IN_PROGRESS, DELAYED, SUCCESS, CANCELLED, TIMED_OUT, FAILED, CANCELLING, STALLED
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].source_server_arn #=> String
    #   resp.items[0].remote_source_action_arn #=> String
    #   resp.items[0].ssm_command_invocation_id #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "IN_PROGRESS", "DELAYED", "SUCCESS", "CANCELLED", "TIMED_OUT", "FAILED", "CANCELLING", "STALLED"
    #   resp.items[0].started_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionInvocations AWS API Documentation
    #
    # @overload list_remote_source_action_invocations(params = {})
    # @param [Hash] params ({})
    def list_remote_source_action_invocations(params = {}, options = {})
      req = build_request(:list_remote_source_action_invocations, params)
      req.send_request(options)
    end

    # Lists the source action jobs in the account, with optional filtering.
    #
    # @option params [Types::ListRemoteSourceActionJobsRequestFilters] :filters
    #   Filters to apply when listing source action jobs.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::ListRemoteSourceActionJobsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRemoteSourceActionJobsResponse#items #items} => Array&lt;Types::RemoteSourceActionJob&gt;
    #   * {Types::ListRemoteSourceActionJobsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_remote_source_action_jobs({
    #     filters: {
    #       remote_source_action_job_i_ds: ["RemoteSourceActionJobID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].remote_source_action_job_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "RUNNING", "COMPLETED", "FAILED", "STALLED"
    #   resp.items[0].source_server_arns #=> Array
    #   resp.items[0].source_server_arns[0] #=> String
    #   resp.items[0].remote_source_action_arns #=> Array
    #   resp.items[0].remote_source_action_arns[0] #=> String
    #   resp.items[0].connector_arn #=> String
    #   resp.items[0].started_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.items[0].status_reason #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionJobs AWS API Documentation
    #
    # @overload list_remote_source_action_jobs(params = {})
    # @param [Hash] params ({})
    def list_remote_source_action_jobs(params = {}, options = {})
      req = build_request(:list_remote_source_action_jobs, params)
      req.send_request(options)
    end

    # Lists the source actions in the account, with optional filtering.
    #
    # @option params [Types::ListRemoteSourceActionsRequestFilters] :filters
    #   Filters to apply when listing source actions.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::ListRemoteSourceActionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRemoteSourceActionsResponse#items #items} => Array&lt;Types::RemoteSourceAction&gt;
    #   * {Types::ListRemoteSourceActionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_remote_source_actions({
    #     filters: {
    #       remote_source_action_i_ds: ["RemoteSourceActionID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].remote_source_action_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].ssm_parameter_name #=> String
    #   resp.items[0].timeout_seconds #=> Integer
    #   resp.items[0].operating_system #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActions AWS API Documentation
    #
    # @overload list_remote_source_actions(params = {})
    # @param [Hash] params ({})
    def list_remote_source_actions(params = {}, options = {})
      req = build_request(:list_remote_source_actions, params)
      req.send_request(options)
    end

    # List source server post migration custom actions.
    #
    # @option params [required, String] :source_server_id
    #   Source server ID.
    #
    # @option params [Types::SourceServerActionsRequestFilters] :filters
    #   Filters to apply when listing source server post migration custom
    #   actions.
    #
    # @option params [Integer] :max_results
    #   Maximum amount of items to return when listing source server post
    #   migration custom actions.
    #
    # @option params [String] :next_token
    #   Next token to use when listing source server post migration custom
    #   actions.
    #
    # @option params [String] :account_id
    #   Account ID to return when listing source server post migration custom
    #   actions.
    #
    # @return [Types::ListSourceServerActionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSourceServerActionsResponse#items #items} => Array&lt;Types::SourceServerActionDocument&gt;
    #   * {Types::ListSourceServerActionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_source_server_actions({
    #     source_server_id: "SourceServerID", # required
    #     filters: {
    #       action_i_ds: ["ActionID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].action_id #=> String
    #   resp.items[0].action_name #=> String
    #   resp.items[0].document_identifier #=> String
    #   resp.items[0].order #=> Integer
    #   resp.items[0].document_version #=> String
    #   resp.items[0].active #=> Boolean
    #   resp.items[0].timeout_seconds #=> Integer
    #   resp.items[0].must_succeed_for_cutover #=> Boolean
    #   resp.items[0].parameters #=> Hash
    #   resp.items[0].parameters["SsmDocumentParameterName"] #=> Array
    #   resp.items[0].parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.items[0].parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.items[0].external_parameters #=> Hash
    #   resp.items[0].external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].category #=> String, one of "DISASTER_RECOVERY", "OPERATING_SYSTEM", "LICENSE_AND_SUBSCRIPTION", "VALIDATION", "OBSERVABILITY", "REFACTORING", "SECURITY", "NETWORKING", "CONFIGURATION", "BACKUP", "OTHER"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListSourceServerActions AWS API Documentation
    #
    # @overload list_source_server_actions(params = {})
    # @param [Hash] params ({})
    def list_source_server_actions(params = {}, options = {})
      req = build_request(:list_source_server_actions, params)
      req.send_request(options)
    end

    # List all tags for your Application Migration Service resources.
    #
    # @option params [required, String] :resource_arn
    #   List tags for resource request by ARN.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "ARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # List template post migration custom actions.
    #
    # @option params [required, String] :launch_configuration_template_id
    #   Launch configuration template ID.
    #
    # @option params [Types::TemplateActionsRequestFilters] :filters
    #   Filters to apply when listing template post migration custom actions.
    #
    # @option params [Integer] :max_results
    #   Maximum amount of items to return when listing template post migration
    #   custom actions.
    #
    # @option params [String] :next_token
    #   Next token to use when listing template post migration custom actions.
    #
    # @return [Types::ListTemplateActionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTemplateActionsResponse#items #items} => Array&lt;Types::TemplateActionDocument&gt;
    #   * {Types::ListTemplateActionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_template_actions({
    #     launch_configuration_template_id: "LaunchConfigurationTemplateID", # required
    #     filters: {
    #       action_i_ds: ["ActionID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].action_id #=> String
    #   resp.items[0].action_name #=> String
    #   resp.items[0].document_identifier #=> String
    #   resp.items[0].order #=> Integer
    #   resp.items[0].document_version #=> String
    #   resp.items[0].active #=> Boolean
    #   resp.items[0].timeout_seconds #=> Integer
    #   resp.items[0].must_succeed_for_cutover #=> Boolean
    #   resp.items[0].parameters #=> Hash
    #   resp.items[0].parameters["SsmDocumentParameterName"] #=> Array
    #   resp.items[0].parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.items[0].parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.items[0].operating_system #=> String
    #   resp.items[0].external_parameters #=> Hash
    #   resp.items[0].external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].category #=> String, one of "DISASTER_RECOVERY", "OPERATING_SYSTEM", "LICENSE_AND_SUBSCRIPTION", "VALIDATION", "OBSERVABILITY", "REFACTORING", "SECURITY", "NETWORKING", "CONFIGURATION", "BACKUP", "OTHER"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListTemplateActions AWS API Documentation
    #
    # @overload list_template_actions(params = {})
    # @param [Hash] params ({})
    def list_template_actions(params = {}, options = {})
      req = build_request(:list_template_actions, params)
      req.send_request(options)
    end

    # Retrieves all waves or multiple waves by ID.
    #
    # @option params [Types::ListWavesRequestFilters] :filters
    #   Waves list filters.
    #
    # @option params [Integer] :max_results
    #   Maximum results to return when listing waves.
    #
    # @option params [String] :next_token
    #   Request next token.
    #
    # @option params [String] :account_id
    #   Request account ID.
    #
    # @return [Types::ListWavesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListWavesResponse#items #items} => Array&lt;Types::Wave&gt;
    #   * {Types::ListWavesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_waves({
    #     filters: {
    #       wave_i_ds: ["WaveID"],
    #       is_archived: false,
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].wave_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].is_archived #=> Boolean
    #   resp.items[0].wave_aggregated_status.last_update_date_time #=> String
    #   resp.items[0].wave_aggregated_status.replication_started_date_time #=> String
    #   resp.items[0].wave_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.items[0].wave_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.items[0].wave_aggregated_status.total_applications #=> Integer
    #   resp.items[0].creation_date_time #=> String
    #   resp.items[0].last_modified_date_time #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListWaves AWS API Documentation
    #
    # @overload list_waves(params = {})
    # @param [Hash] params ({})
    def list_waves(params = {}, options = {})
      req = build_request(:list_waves, params)
      req.send_request(options)
    end

    # Archives specific Source Servers by setting the
    # SourceServer.isArchived property to true for specified SourceServers
    # by ID. This command only works for SourceServers with a lifecycle
    # state that equals DISCONNECTED or CUTOVER.
    #
    # @option params [required, String] :source_server_id
    #   Mark as archived by Source Server ID.
    #
    # @option params [String] :account_id
    #   Mark as archived by Account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.mark_as_archived({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/MarkAsArchived AWS API Documentation
    #
    # @overload mark_as_archived(params = {})
    # @param [Hash] params ({})
    def mark_as_archived(params = {}, options = {})
      req = build_request(:mark_as_archived, params)
      req.send_request(options)
    end

    # Pause Replication.
    #
    # @option params [required, String] :source_server_id
    #   Pause Replication Request source server ID.
    #
    # @option params [String] :account_id
    #   Pause Replication Request account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.pause_replication({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PauseReplication AWS API Documentation
    #
    # @overload pause_replication(params = {})
    # @param [Hash] params ({})
    def pause_replication(params = {}, options = {})
      req = build_request(:pause_replication, params)
      req.send_request(options)
    end

    # Put source server post migration custom action.
    #
    # @option params [required, String] :source_server_id
    #   Source server ID.
    #
    # @option params [required, String] :action_name
    #   Source server post migration custom action name.
    #
    # @option params [required, String] :document_identifier
    #   Source server post migration custom action document identifier.
    #
    # @option params [required, Integer] :order
    #   Source server post migration custom action order.
    #
    # @option params [required, String] :action_id
    #   Source server post migration custom action ID.
    #
    # @option params [String] :document_version
    #   Source server post migration custom action document version.
    #
    # @option params [Boolean] :active
    #   Source server post migration custom action active status.
    #
    # @option params [Integer] :timeout_seconds
    #   Source server post migration custom action timeout in seconds.
    #
    # @option params [Boolean] :must_succeed_for_cutover
    #   Source server post migration custom action must succeed for cutover.
    #
    # @option params [Hash<String,Array>] :parameters
    #   Source server post migration custom action parameters.
    #
    # @option params [Hash<String,Types::SsmExternalParameter>] :external_parameters
    #   Source server post migration custom action external parameters.
    #
    # @option params [String] :description
    #   Source server post migration custom action description.
    #
    # @option params [String] :category
    #   Source server post migration custom action category.
    #
    # @option params [String] :account_id
    #   Source server post migration custom account ID.
    #
    # @return [Types::SourceServerActionDocument] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServerActionDocument#action_id #action_id} => String
    #   * {Types::SourceServerActionDocument#action_name #action_name} => String
    #   * {Types::SourceServerActionDocument#document_identifier #document_identifier} => String
    #   * {Types::SourceServerActionDocument#order #order} => Integer
    #   * {Types::SourceServerActionDocument#document_version #document_version} => String
    #   * {Types::SourceServerActionDocument#active #active} => Boolean
    #   * {Types::SourceServerActionDocument#timeout_seconds #timeout_seconds} => Integer
    #   * {Types::SourceServerActionDocument#must_succeed_for_cutover #must_succeed_for_cutover} => Boolean
    #   * {Types::SourceServerActionDocument#parameters #parameters} => Hash&lt;String,Array&lt;Types::SsmParameterStoreParameter&gt;&gt;
    #   * {Types::SourceServerActionDocument#external_parameters #external_parameters} => Hash&lt;String,Types::SsmExternalParameter&gt;
    #   * {Types::SourceServerActionDocument#description #description} => String
    #   * {Types::SourceServerActionDocument#category #category} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_source_server_action({
    #     source_server_id: "SourceServerID", # required
    #     action_name: "ActionName", # required
    #     document_identifier: "BoundedString", # required
    #     order: 1, # required
    #     action_id: "ActionID", # required
    #     document_version: "DocumentVersion",
    #     active: false,
    #     timeout_seconds: 1,
    #     must_succeed_for_cutover: false,
    #     parameters: {
    #       "SsmDocumentParameterName" => [
    #         {
    #           parameter_type: "STRING", # required, accepts STRING, SECURE_STRING
    #           parameter_name: "SsmParameterStoreParameterName", # required
    #         },
    #       ],
    #     },
    #     external_parameters: {
    #       "SsmDocumentParameterName" => {
    #         dynamic_path: "JmesPathString",
    #       },
    #     },
    #     description: "ActionDescription",
    #     category: "DISASTER_RECOVERY", # accepts DISASTER_RECOVERY, OPERATING_SYSTEM, LICENSE_AND_SUBSCRIPTION, VALIDATION, OBSERVABILITY, REFACTORING, SECURITY, NETWORKING, CONFIGURATION, BACKUP, OTHER
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.action_id #=> String
    #   resp.action_name #=> String
    #   resp.document_identifier #=> String
    #   resp.order #=> Integer
    #   resp.document_version #=> String
    #   resp.active #=> Boolean
    #   resp.timeout_seconds #=> Integer
    #   resp.must_succeed_for_cutover #=> Boolean
    #   resp.parameters #=> Hash
    #   resp.parameters["SsmDocumentParameterName"] #=> Array
    #   resp.parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.external_parameters #=> Hash
    #   resp.external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.description #=> String
    #   resp.category #=> String, one of "DISASTER_RECOVERY", "OPERATING_SYSTEM", "LICENSE_AND_SUBSCRIPTION", "VALIDATION", "OBSERVABILITY", "REFACTORING", "SECURITY", "NETWORKING", "CONFIGURATION", "BACKUP", "OTHER"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PutSourceServerAction AWS API Documentation
    #
    # @overload put_source_server_action(params = {})
    # @param [Hash] params ({})
    def put_source_server_action(params = {}, options = {})
      req = build_request(:put_source_server_action, params)
      req.send_request(options)
    end

    # Put template post migration custom action.
    #
    # @option params [required, String] :launch_configuration_template_id
    #   Launch configuration template ID.
    #
    # @option params [required, String] :action_name
    #   Template post migration custom action name.
    #
    # @option params [required, String] :document_identifier
    #   Template post migration custom action document identifier.
    #
    # @option params [required, Integer] :order
    #   Template post migration custom action order.
    #
    # @option params [required, String] :action_id
    #   Template post migration custom action ID.
    #
    # @option params [String] :document_version
    #   Template post migration custom action document version.
    #
    # @option params [Boolean] :active
    #   Template post migration custom action active status.
    #
    # @option params [Integer] :timeout_seconds
    #   Template post migration custom action timeout in seconds.
    #
    # @option params [Boolean] :must_succeed_for_cutover
    #   Template post migration custom action must succeed for cutover.
    #
    # @option params [Hash<String,Array>] :parameters
    #   Template post migration custom action parameters.
    #
    # @option params [String] :operating_system
    #   Operating system eligible for this template post migration custom
    #   action.
    #
    # @option params [Hash<String,Types::SsmExternalParameter>] :external_parameters
    #   Template post migration custom action external parameters.
    #
    # @option params [String] :description
    #   Template post migration custom action description.
    #
    # @option params [String] :category
    #   Template post migration custom action category.
    #
    # @return [Types::TemplateActionDocument] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::TemplateActionDocument#action_id #action_id} => String
    #   * {Types::TemplateActionDocument#action_name #action_name} => String
    #   * {Types::TemplateActionDocument#document_identifier #document_identifier} => String
    #   * {Types::TemplateActionDocument#order #order} => Integer
    #   * {Types::TemplateActionDocument#document_version #document_version} => String
    #   * {Types::TemplateActionDocument#active #active} => Boolean
    #   * {Types::TemplateActionDocument#timeout_seconds #timeout_seconds} => Integer
    #   * {Types::TemplateActionDocument#must_succeed_for_cutover #must_succeed_for_cutover} => Boolean
    #   * {Types::TemplateActionDocument#parameters #parameters} => Hash&lt;String,Array&lt;Types::SsmParameterStoreParameter&gt;&gt;
    #   * {Types::TemplateActionDocument#operating_system #operating_system} => String
    #   * {Types::TemplateActionDocument#external_parameters #external_parameters} => Hash&lt;String,Types::SsmExternalParameter&gt;
    #   * {Types::TemplateActionDocument#description #description} => String
    #   * {Types::TemplateActionDocument#category #category} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_template_action({
    #     launch_configuration_template_id: "LaunchConfigurationTemplateID", # required
    #     action_name: "BoundedString", # required
    #     document_identifier: "BoundedString", # required
    #     order: 1, # required
    #     action_id: "ActionID", # required
    #     document_version: "DocumentVersion",
    #     active: false,
    #     timeout_seconds: 1,
    #     must_succeed_for_cutover: false,
    #     parameters: {
    #       "SsmDocumentParameterName" => [
    #         {
    #           parameter_type: "STRING", # required, accepts STRING, SECURE_STRING
    #           parameter_name: "SsmParameterStoreParameterName", # required
    #         },
    #       ],
    #     },
    #     operating_system: "OperatingSystemString",
    #     external_parameters: {
    #       "SsmDocumentParameterName" => {
    #         dynamic_path: "JmesPathString",
    #       },
    #     },
    #     description: "ActionDescription",
    #     category: "DISASTER_RECOVERY", # accepts DISASTER_RECOVERY, OPERATING_SYSTEM, LICENSE_AND_SUBSCRIPTION, VALIDATION, OBSERVABILITY, REFACTORING, SECURITY, NETWORKING, CONFIGURATION, BACKUP, OTHER
    #   })
    #
    # @example Response structure
    #
    #   resp.action_id #=> String
    #   resp.action_name #=> String
    #   resp.document_identifier #=> String
    #   resp.order #=> Integer
    #   resp.document_version #=> String
    #   resp.active #=> Boolean
    #   resp.timeout_seconds #=> Integer
    #   resp.must_succeed_for_cutover #=> Boolean
    #   resp.parameters #=> Hash
    #   resp.parameters["SsmDocumentParameterName"] #=> Array
    #   resp.parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.operating_system #=> String
    #   resp.external_parameters #=> Hash
    #   resp.external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.description #=> String
    #   resp.category #=> String, one of "DISASTER_RECOVERY", "OPERATING_SYSTEM", "LICENSE_AND_SUBSCRIPTION", "VALIDATION", "OBSERVABILITY", "REFACTORING", "SECURITY", "NETWORKING", "CONFIGURATION", "BACKUP", "OTHER"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PutTemplateAction AWS API Documentation
    #
    # @overload put_template_action(params = {})
    # @param [Hash] params ({})
    def put_template_action(params = {}, options = {})
      req = build_request(:put_template_action, params)
      req.send_request(options)
    end

    # Remove source server post migration custom action.
    #
    # @option params [required, String] :source_server_id
    #   Source server ID of the post migration custom action to remove.
    #
    # @option params [required, String] :action_id
    #   Source server post migration custom action ID to remove.
    #
    # @option params [String] :account_id
    #   Source server post migration account ID.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.remove_source_server_action({
    #     source_server_id: "SourceServerID", # required
    #     action_id: "ActionID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoveSourceServerAction AWS API Documentation
    #
    # @overload remove_source_server_action(params = {})
    # @param [Hash] params ({})
    def remove_source_server_action(params = {}, options = {})
      req = build_request(:remove_source_server_action, params)
      req.send_request(options)
    end

    # Remove template post migration custom action.
    #
    # @option params [required, String] :launch_configuration_template_id
    #   Launch configuration template ID of the post migration custom action
    #   to remove.
    #
    # @option params [required, String] :action_id
    #   Template post migration custom action ID to remove.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.remove_template_action({
    #     launch_configuration_template_id: "LaunchConfigurationTemplateID", # required
    #     action_id: "ActionID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoveTemplateAction AWS API Documentation
    #
    # @overload remove_template_action(params = {})
    # @param [Hash] params ({})
    def remove_template_action(params = {}, options = {})
      req = build_request(:remove_template_action, params)
      req.send_request(options)
    end

    # Resume Replication.
    #
    # @option params [required, String] :source_server_id
    #   Resume Replication Request source server ID.
    #
    # @option params [String] :account_id
    #   Resume Replication Request account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.resume_replication({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ResumeReplication AWS API Documentation
    #
    # @overload resume_replication(params = {})
    # @param [Hash] params ({})
    def resume_replication(params = {}, options = {})
      req = build_request(:resume_replication, params)
      req.send_request(options)
    end

    # Causes the data replication initiation sequence to begin immediately
    # upon next Handshake for specified SourceServer IDs, regardless of when
    # the previous initiation started. This command will not work if the
    # SourceServer is not stalled or is in a DISCONNECTED or STOPPED state.
    #
    # @option params [required, String] :source_server_id
    #   Retry data replication for Source Server ID.
    #
    # @option params [String] :account_id
    #   Retry data replication for Account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.retry_data_replication({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RetryDataReplication AWS API Documentation
    #
    # @overload retry_data_replication(params = {})
    # @param [Hash] params ({})
    def retry_data_replication(params = {}, options = {})
      req = build_request(:retry_data_replication, params)
      req.send_request(options)
    end

    # Launches a Cutover Instance for specific Source Servers. This command
    # starts a LAUNCH job whose initiatedBy property is StartCutover and
    # changes the SourceServer.lifeCycle.state property to CUTTING\_OVER.
    #
    # @option params [required, Array<String>] :source_server_i_ds
    #   Start Cutover by Source Server IDs.
    #
    # @option params [Hash<String,String>] :tags
    #   Start Cutover by Tags.
    #
    # @option params [String] :account_id
    #   Start Cutover by Account IDs
    #
    # @return [Types::StartCutoverResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartCutoverResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_cutover({
    #     source_server_i_ds: ["SourceServerID"], # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE"
    #   resp.job.initiated_by #=> String, one of "START_TEST", "START_CUTOVER", "DIAGNOSTIC", "TERMINATE"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launched_ec2_instance_id #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list #=> Array
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.action_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.ssm_document_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.timeout_seconds #=> Integer
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.must_succeed_for_cutover #=> Boolean
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters #=> Hash
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"] #=> Array
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters #=> Hash
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document_type #=> String, one of "AUTOMATION", "COMMAND"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_id #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_status #=> String, one of "IN_PROGRESS", "SUCCESS", "FAILED"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartCutover AWS API Documentation
    #
    # @overload start_cutover(params = {})
    # @param [Hash] params ({})
    def start_cutover(params = {}, options = {})
      req = build_request(:start_cutover, params)
      req.send_request(options)
    end

    # Start export.
    #
    # @option params [required, String] :s3_bucket
    #   Start export request s3 bucket.
    #
    # @option params [required, String] :s3_key
    #   Start export request s3key.
    #
    # @option params [String] :s3_bucket_owner
    #   Start export request s3 bucket owner.
    #
    # @option params [Hash<String,String>] :tags
    #   Start export request tags.
    #
    # @return [Types::StartExportResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartExportResponse#export_task #export_task} => Types::ExportTask
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_export({
    #     s3_bucket: "S3BucketName", # required
    #     s3_key: "S3Key", # required
    #     s3_bucket_owner: "AccountID",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.export_task.export_id #=> String
    #   resp.export_task.arn #=> String
    #   resp.export_task.s3_bucket #=> String
    #   resp.export_task.s3_key #=> String
    #   resp.export_task.s3_bucket_owner #=> String
    #   resp.export_task.creation_date_time #=> String
    #   resp.export_task.end_date_time #=> String
    #   resp.export_task.status #=> String, one of "PENDING", "STARTED", "FAILED", "SUCCEEDED"
    #   resp.export_task.progress_percentage #=> Float
    #   resp.export_task.summary.servers_count #=> Integer
    #   resp.export_task.summary.applications_count #=> Integer
    #   resp.export_task.summary.waves_count #=> Integer
    #   resp.export_task.tags #=> Hash
    #   resp.export_task.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartExport AWS API Documentation
    #
    # @overload start_export(params = {})
    # @param [Hash] params ({})
    def start_export(params = {}, options = {})
      req = build_request(:start_export, params)
      req.send_request(options)
    end

    # Start import.
    #
    # @option params [String] :client_token
    #   Start import request client token.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Types::S3BucketSource] :s3_bucket_source
    #   Start import request s3 bucket source.
    #
    # @option params [Hash<String,String>] :tags
    #   Start import request tags.
    #
    # @return [Types::StartImportResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartImportResponse#import_task #import_task} => Types::ImportTask
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_import({
    #     client_token: "ClientIdempotencyToken",
    #     s3_bucket_source: { # required
    #       s3_bucket: "S3BucketName", # required
    #       s3_key: "S3Key", # required
    #       s3_bucket_owner: "AccountID",
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.import_task.import_id #=> String
    #   resp.import_task.arn #=> String
    #   resp.import_task.s3_bucket_source.s3_bucket #=> String
    #   resp.import_task.s3_bucket_source.s3_key #=> String
    #   resp.import_task.s3_bucket_source.s3_bucket_owner #=> String
    #   resp.import_task.creation_date_time #=> String
    #   resp.import_task.end_date_time #=> String
    #   resp.import_task.status #=> String, one of "PENDING", "STARTED", "FAILED", "SUCCEEDED"
    #   resp.import_task.progress_percentage #=> Float
    #   resp.import_task.summary.waves.created_count #=> Integer
    #   resp.import_task.summary.waves.modified_count #=> Integer
    #   resp.import_task.summary.applications.created_count #=> Integer
    #   resp.import_task.summary.applications.modified_count #=> Integer
    #   resp.import_task.summary.servers.created_count #=> Integer
    #   resp.import_task.summary.servers.modified_count #=> Integer
    #   resp.import_task.tags #=> Hash
    #   resp.import_task.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartImport AWS API Documentation
    #
    # @overload start_import(params = {})
    # @param [Hash] params ({})
    def start_import(params = {}, options = {})
      req = build_request(:start_import, params)
      req.send_request(options)
    end

    # Starts an import file enrichment job to process and enrich network
    # migration import files with additional metadata and IP assignment
    # strategies.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Types::EnrichmentSourceS3Configuration] :s3_bucket_source
    #   The S3 configuration specifying the source location of the import file
    #   to be enriched.
    #
    # @option params [required, Types::EnrichmentTargetS3Configuration] :s3_bucket_target
    #   The S3 configuration specifying the target location where the enriched
    #   import file will be stored.
    #
    # @option params [String] :ip_assignment_strategy
    #   The IP assignment strategy to use when enriching the import file. Can
    #   be STATIC or DYNAMIC.
    #
    # @return [Types::StartImportFileEnrichmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartImportFileEnrichmentResponse#job_id #job_id} => String
    #
    #
    # @example Example: Sample StartImportFileEnrichment call
    #
    #   resp = client.start_import_file_enrichment({
    #     ip_assignment_strategy: "STATIC", 
    #     s3_bucket_source: {
    #       s3_bucket: "my-source-bucket", 
    #       s3_bucket_owner: "123456789012", 
    #       s3_key: "imports/source-file.csv", 
    #     }, 
    #     s3_bucket_target: {
    #       s3_bucket: "my-target-bucket", 
    #       s3_bucket_owner: "123456789012", 
    #       s3_key: "enriched/output.csv", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_import_file_enrichment({
    #     client_token: "ClientIdempotencyToken",
    #     s3_bucket_source: { # required
    #       s3_bucket: "S3BucketName", # required
    #       s3_bucket_owner: "AccountID", # required
    #       s3_key: "S3KeyName", # required
    #     },
    #     s3_bucket_target: { # required
    #       s3_bucket: "S3BucketName", # required
    #       s3_bucket_owner: "AccountID", # required
    #       s3_key: "S3KeyName", # required
    #     },
    #     ip_assignment_strategy: "STATIC", # accepts STATIC, DYNAMIC
    #   })
    #
    # @example Response structure
    #
    #   resp.job_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartImportFileEnrichment AWS API Documentation
    #
    # @overload start_import_file_enrichment(params = {})
    # @param [Hash] params ({})
    def start_import_file_enrichment(params = {}, options = {})
      req = build_request(:start_import_file_enrichment, params)
      req.send_request(options)
    end

    # Starts a network migration analysis job to evaluate connectivity and
    # compatibility of the migration mappings.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution to analyze.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @return [Types::StartNetworkMigrationAnalysisResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartNetworkMigrationAnalysisResponse#job_id #job_id} => String
    #
    #
    # @example Example: Sample StartNetworkMigrationAnalysis call
    #
    #   resp = client.start_network_migration_analysis({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_network_migration_analysis({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.job_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationAnalysis AWS API Documentation
    #
    # @overload start_network_migration_analysis(params = {})
    # @param [Hash] params ({})
    def start_network_migration_analysis(params = {}, options = {})
      req = build_request(:start_network_migration_analysis, params)
      req.send_request(options)
    end

    # Starts a code generation job to convert network migration mappings
    # into infrastructure-as-code templates.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Array<String>] :code_generation_output_format_types
    #   The output format types for code generation, such as CloudFormation or
    #   Terraform.
    #
    # @return [Types::StartNetworkMigrationCodeGenerationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartNetworkMigrationCodeGenerationResponse#job_id #job_id} => String
    #
    #
    # @example Example: Sample StartNetworkMigrationCodeGeneration call
    #
    #   resp = client.start_network_migration_code_generation({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_network_migration_code_generation({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     code_generation_output_format_types: ["CDK_L1"], # accepts CDK_L1, CDK_L2, TERRAFORM, LZA
    #   })
    #
    # @example Response structure
    #
    #   resp.job_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationCodeGeneration AWS API Documentation
    #
    # @overload start_network_migration_code_generation(params = {})
    # @param [Hash] params ({})
    def start_network_migration_code_generation(params = {}, options = {})
      req = build_request(:start_network_migration_code_generation, params)
      req.send_request(options)
    end

    # Starts a deployment job to create the target network infrastructure
    # based on the generated code templates.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @return [Types::StartNetworkMigrationDeployerJobResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartNetworkMigrationDeployerJobResponse#job_id #job_id} => String
    #
    #
    # @example Example: Sample StartNetworkMigrationDeployment call
    #
    #   resp = client.start_network_migration_deployment({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_network_migration_deployment({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.job_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationDeployment AWS API Documentation
    #
    # @overload start_network_migration_deployment(params = {})
    # @param [Hash] params ({})
    def start_network_migration_deployment(params = {}, options = {})
      req = build_request(:start_network_migration_deployment, params)
      req.send_request(options)
    end

    # Starts the network migration mapping process for a given network
    # migration execution.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [String] :security_group_mapping_strategy
    #   The security group mapping strategy to use.
    #
    # @return [Types::StartNetworkMigrationMappingResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartNetworkMigrationMappingResponse#job_id #job_id} => String
    #
    #
    # @example Example: Sample StartNetworkMigrationMapping call
    #
    #   resp = client.start_network_migration_mapping({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_network_migration_mapping({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     security_group_mapping_strategy: "MAP", # accepts MAP, SKIP, MAP_DHCP
    #   })
    #
    # @example Response structure
    #
    #   resp.job_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMapping AWS API Documentation
    #
    # @overload start_network_migration_mapping(params = {})
    # @param [Hash] params ({})
    def start_network_migration_mapping(params = {}, options = {})
      req = build_request(:start_network_migration_mapping, params)
      req.send_request(options)
    end

    # Starts a job to apply customer modifications to network migration
    # mappings, such as changing properties.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [Array<Types::StartNetworkMigrationMappingUpdateConstruct>] :constructs
    #   A list of construct updates to apply.
    #
    # @option params [Array<Types::StartNetworkMigrationMappingUpdateSegment>] :segments
    #   A list of segment updates to apply.
    #
    # @return [Types::StartNetworkMigrationMappingUpdateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartNetworkMigrationMappingUpdateResponse#job_id #job_id} => String
    #
    #
    # @example Example: Sample StartNetworkMigrationMappingUpdate call
    #
    #   resp = client.start_network_migration_mapping_update({
    #     constructs: [
    #       {
    #         construct_id: "abc45678-abcd-abcd-efab-012345678abc", 
    #         construct_type: "AWS::EC2::VPC", 
    #         operation: {
    #           update: {
    #             properties: {
    #               "CidrBlock" => "10.31.0.0/22", 
    #             }, 
    #           }, 
    #         }, 
    #         segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #       }, 
    #     ], 
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #     segments: [
    #       {
    #         scope_tags: {
    #           "key1" => "val1", 
    #           "key2" => "val2", 
    #         }, 
    #         segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #         target_account: "234567890123", 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_network_migration_mapping_update({
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     constructs: [
    #       {
    #         segment_id: "SegmentID",
    #         segment_logical_id: "LogicalID",
    #         construct_id: "ConstructID",
    #         construct_type: "NetworkMigrationMapperSegmentConstructType", # required
    #         construct_logical_id: "ConstructLogicalID",
    #         operation: {
    #           merge: {
    #             merge_constructs: [
    #               {
    #                 segment_id: "SegmentID",
    #                 construct_id: "ConstructID",
    #               },
    #             ],
    #           },
    #           split: {
    #             split_constructs: [
    #               {
    #                 cidr_block: "CidrBlock",
    #               },
    #             ],
    #           },
    #           delete: {
    #           },
    #           update: {
    #             name: "SegmentConstructName",
    #             excluded: false,
    #             properties: {
    #               "ConstructPropertyKey" => "MarshalledResourceDefinition",
    #             },
    #           },
    #           update_v2: {
    #             name: "SegmentConstructName",
    #             excluded: false,
    #             properties: {
    #               "EnrichedPropertyKey" => {
    #               },
    #             },
    #             properties_to_delete: ["EnrichedPropertyKey"],
    #             configuration: {
    #               security_group: {
    #                 associations: {
    #                   cidrs: ["CidrBlock"],
    #                   vm_uui_ds: ["VmUUID"],
    #                   user_provided_i_ds: ["AssociationUserProvidedID"],
    #                 },
    #               },
    #               security_group_rule: {
    #                 enable_referencing: false,
    #               },
    #             },
    #           },
    #           create: {
    #             name: "SegmentConstructName",
    #             excluded: false,
    #             properties: {
    #               "EnrichedPropertyKey" => {
    #               },
    #             },
    #             configuration: {
    #               security_group: {
    #                 associations: {
    #                   cidrs: ["CidrBlock"],
    #                   vm_uui_ds: ["VmUUID"],
    #                   user_provided_i_ds: ["AssociationUserProvidedID"],
    #                 },
    #               },
    #               security_group_rule: {
    #                 enable_referencing: false,
    #               },
    #             },
    #           },
    #         },
    #       },
    #     ],
    #     segments: [
    #       {
    #         segment_id: "SegmentID",
    #         segment_logical_id: "SegmentLogicalID",
    #         operation: {
    #           create: {
    #             name: "SegmentName", # required
    #             description: "SegmentDescription",
    #             target_account: "AccountID",
    #             scope_tags: {
    #               "ScopeTagKey" => "ScopeTagValue",
    #             },
    #           },
    #           update: {
    #             name: "SegmentName",
    #             description: "SegmentDescription",
    #             target_account: "AccountID",
    #             scope_tags: {
    #               "ScopeTagKey" => "ScopeTagValue",
    #             },
    #           },
    #           delete: {
    #           },
    #         },
    #         target_account: "AccountID",
    #         scope_tags: {
    #           "ScopeTagKey" => "ScopeTagValue",
    #         },
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.job_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMappingUpdate AWS API Documentation
    #
    # @overload start_network_migration_mapping_update(params = {})
    # @param [Hash] params ({})
    def start_network_migration_mapping_update(params = {}, options = {})
      req = build_request(:start_network_migration_mapping_update, params)
      req.send_request(options)
    end

    # Starts a job that runs a source action on source servers through a
    # connector.
    #
    # @option params [required, Array<String>] :remote_source_action_arns
    #   The ARNs of the source actions to run.
    #
    # @option params [required, String] :connector_arn
    #   The ARN of the connector that runs the source actions.
    #
    # @option params [required, Array<String>] :source_server_arns
    #   The ARNs of the source servers to run the source actions on.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to assign to the job.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::StartRemoteSourceActionJobResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartRemoteSourceActionJobResponse#remote_source_action_job #remote_source_action_job} => Types::RemoteSourceActionJob
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_remote_source_action_job({
    #     remote_source_action_arns: ["RemoteSourceActionArn"], # required
    #     connector_arn: "ConnectorArn", # required
    #     source_server_arns: ["SourceServerArn"], # required
    #     client_token: "ClientIdempotencyToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.remote_source_action_job.remote_source_action_job_id #=> String
    #   resp.remote_source_action_job.arn #=> String
    #   resp.remote_source_action_job.status #=> String, one of "PENDING", "RUNNING", "COMPLETED", "FAILED", "STALLED"
    #   resp.remote_source_action_job.source_server_arns #=> Array
    #   resp.remote_source_action_job.source_server_arns[0] #=> String
    #   resp.remote_source_action_job.remote_source_action_arns #=> Array
    #   resp.remote_source_action_job.remote_source_action_arns[0] #=> String
    #   resp.remote_source_action_job.connector_arn #=> String
    #   resp.remote_source_action_job.started_at #=> Time
    #   resp.remote_source_action_job.ended_at #=> Time
    #   resp.remote_source_action_job.status_reason #=> String
    #   resp.remote_source_action_job.tags #=> Hash
    #   resp.remote_source_action_job.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartRemoteSourceActionJob AWS API Documentation
    #
    # @overload start_remote_source_action_job(params = {})
    # @param [Hash] params ({})
    def start_remote_source_action_job(params = {}, options = {})
      req = build_request(:start_remote_source_action_job, params)
      req.send_request(options)
    end

    # Start replication for source server irrespective of its replication
    # type.
    #
    # @option params [required, String] :source_server_id
    #   ID of source server on which to start replication.
    #
    # @option params [String] :account_id
    #   Account ID on which to start replication.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_replication({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartReplication AWS API Documentation
    #
    # @overload start_replication(params = {})
    # @param [Hash] params ({})
    def start_replication(params = {}, options = {})
      req = build_request(:start_replication, params)
      req.send_request(options)
    end

    # Launches a Test Instance for specific Source Servers. This command
    # starts a LAUNCH job whose initiatedBy property is StartTest and
    # changes the SourceServer.lifeCycle.state property to TESTING.
    #
    # @option params [required, Array<String>] :source_server_i_ds
    #   Start Test for Source Server IDs.
    #
    # @option params [Hash<String,String>] :tags
    #   Start Test by Tags.
    #
    # @option params [String] :account_id
    #   Start Test for Account ID.
    #
    # @return [Types::StartTestResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartTestResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_test({
    #     source_server_i_ds: ["SourceServerID"], # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE"
    #   resp.job.initiated_by #=> String, one of "START_TEST", "START_CUTOVER", "DIAGNOSTIC", "TERMINATE"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launched_ec2_instance_id #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list #=> Array
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.action_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.ssm_document_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.timeout_seconds #=> Integer
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.must_succeed_for_cutover #=> Boolean
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters #=> Hash
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"] #=> Array
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters #=> Hash
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document_type #=> String, one of "AUTOMATION", "COMMAND"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_id #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_status #=> String, one of "IN_PROGRESS", "SUCCESS", "FAILED"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartTest AWS API Documentation
    #
    # @overload start_test(params = {})
    # @param [Hash] params ({})
    def start_test(params = {}, options = {})
      req = build_request(:start_test, params)
      req.send_request(options)
    end

    # Stop Replication.
    #
    # @option params [required, String] :source_server_id
    #   Stop Replication Request source server ID.
    #
    # @option params [String] :account_id
    #   Stop Replication Request account ID.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_replication({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StopReplication AWS API Documentation
    #
    # @overload stop_replication(params = {})
    # @param [Hash] params ({})
    def stop_replication(params = {}, options = {})
      req = build_request(:stop_replication, params)
      req.send_request(options)
    end

    # Adds or overwrites only the specified tags for the specified
    # Application Migration Service resource or resources. When you specify
    # an existing tag key, the value is overwritten with the new value. Each
    # resource can have a maximum of 50 tags. Each tag consists of a key and
    # optional value.
    #
    # @option params [required, String] :resource_arn
    #   Tag resource by ARN.
    #
    # @option params [required, Hash<String,String>] :tags
    #   Tag resource by Tags.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "ARN", # required
    #     tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Starts a job that terminates specific launched EC2 Test and Cutover
    # instances. This command will not work for any Source Server with a
    # lifecycle.state of TESTING, CUTTING\_OVER, or CUTOVER.
    #
    # @option params [required, Array<String>] :source_server_i_ds
    #   Terminate Target instance by Source Server IDs.
    #
    # @option params [Hash<String,String>] :tags
    #   Terminate Target instance by Tags.
    #
    # @option params [String] :account_id
    #   Terminate Target instance by Account ID
    #
    # @return [Types::TerminateTargetInstancesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::TerminateTargetInstancesResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.terminate_target_instances({
    #     source_server_i_ds: ["SourceServerID"], # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE"
    #   resp.job.initiated_by #=> String, one of "START_TEST", "START_CUTOVER", "DIAGNOSTIC", "TERMINATE"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launched_ec2_instance_id #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list #=> Array
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.action_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.ssm_document_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.timeout_seconds #=> Integer
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.must_succeed_for_cutover #=> Boolean
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters #=> Hash
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"] #=> Array
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters #=> Hash
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document.external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].ssm_document_type #=> String, one of "AUTOMATION", "COMMAND"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_id #=> String
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].execution_status #=> String, one of "IN_PROGRESS", "SUCCESS", "FAILED"
    #   resp.job.participating_servers[0].post_launch_actions_status.post_launch_actions_launch_status_list[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TerminateTargetInstances AWS API Documentation
    #
    # @overload terminate_target_instances(params = {})
    # @param [Hash] params ({})
    def terminate_target_instances(params = {}, options = {})
      req = build_request(:terminate_target_instances, params)
      req.send_request(options)
    end

    # Unarchive application.
    #
    # @option params [required, String] :application_id
    #   Application ID.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Application] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Application#application_id #application_id} => String
    #   * {Types::Application#arn #arn} => String
    #   * {Types::Application#name #name} => String
    #   * {Types::Application#description #description} => String
    #   * {Types::Application#is_archived #is_archived} => Boolean
    #   * {Types::Application#application_aggregated_status #application_aggregated_status} => Types::ApplicationAggregatedStatus
    #   * {Types::Application#creation_date_time #creation_date_time} => String
    #   * {Types::Application#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Application#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::Application#wave_id #wave_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.unarchive_application({
    #     application_id: "ApplicationID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.application_aggregated_status.last_update_date_time #=> String
    #   resp.application_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.application_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.application_aggregated_status.total_source_servers #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.wave_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UnarchiveApplication AWS API Documentation
    #
    # @overload unarchive_application(params = {})
    # @param [Hash] params ({})
    def unarchive_application(params = {}, options = {})
      req = build_request(:unarchive_application, params)
      req.send_request(options)
    end

    # Unarchive wave.
    #
    # @option params [required, String] :wave_id
    #   Wave ID.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Wave] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Wave#wave_id #wave_id} => String
    #   * {Types::Wave#arn #arn} => String
    #   * {Types::Wave#name #name} => String
    #   * {Types::Wave#description #description} => String
    #   * {Types::Wave#is_archived #is_archived} => Boolean
    #   * {Types::Wave#wave_aggregated_status #wave_aggregated_status} => Types::WaveAggregatedStatus
    #   * {Types::Wave#creation_date_time #creation_date_time} => String
    #   * {Types::Wave#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Wave#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.unarchive_wave({
    #     wave_id: "WaveID", # required
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.wave_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.wave_aggregated_status.last_update_date_time #=> String
    #   resp.wave_aggregated_status.replication_started_date_time #=> String
    #   resp.wave_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.wave_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.wave_aggregated_status.total_applications #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UnarchiveWave AWS API Documentation
    #
    # @overload unarchive_wave(params = {})
    # @param [Hash] params ({})
    def unarchive_wave(params = {}, options = {})
      req = build_request(:unarchive_wave, params)
      req.send_request(options)
    end

    # Deletes the specified set of tags from the specified set of
    # Application Migration Service resources.
    #
    # @option params [required, String] :resource_arn
    #   Untag resource by ARN.
    #
    # @option params [required, Array<String>] :tag_keys
    #   Untag resource by Keys.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "ARN", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Update application.
    #
    # @option params [required, String] :application_id
    #   Application ID.
    #
    # @option params [String] :name
    #   Application name.
    #
    # @option params [String] :description
    #   Application description.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Application] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Application#application_id #application_id} => String
    #   * {Types::Application#arn #arn} => String
    #   * {Types::Application#name #name} => String
    #   * {Types::Application#description #description} => String
    #   * {Types::Application#is_archived #is_archived} => Boolean
    #   * {Types::Application#application_aggregated_status #application_aggregated_status} => Types::ApplicationAggregatedStatus
    #   * {Types::Application#creation_date_time #creation_date_time} => String
    #   * {Types::Application#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Application#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::Application#wave_id #wave_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_application({
    #     application_id: "ApplicationID", # required
    #     name: "ApplicationName",
    #     description: "ApplicationDescription",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.application_aggregated_status.last_update_date_time #=> String
    #   resp.application_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.application_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.application_aggregated_status.total_source_servers #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.wave_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateApplication AWS API Documentation
    #
    # @overload update_application(params = {})
    # @param [Hash] params ({})
    def update_application(params = {}, options = {})
      req = build_request(:update_application, params)
      req.send_request(options)
    end

    # Update Connector.
    #
    # @option params [required, String] :connector_id
    #   Update Connector request connector ID.
    #
    # @option params [String] :name
    #   Update Connector request name.
    #
    # @option params [Types::ConnectorSsmCommandConfig] :ssm_command_config
    #   Update Connector request SSM command config.
    #
    # @return [Types::Connector] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Connector#connector_id #connector_id} => String
    #   * {Types::Connector#name #name} => String
    #   * {Types::Connector#ssm_instance_id #ssm_instance_id} => String
    #   * {Types::Connector#arn #arn} => String
    #   * {Types::Connector#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::Connector#ssm_command_config #ssm_command_config} => Types::ConnectorSsmCommandConfig
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_connector({
    #     connector_id: "ConnectorID", # required
    #     name: "ConnectorName",
    #     ssm_command_config: {
    #       s3_output_enabled: false, # required
    #       output_s3_bucket_name: "S3BucketName",
    #       cloud_watch_output_enabled: false, # required
    #       cloud_watch_log_group_name: "CloudWatchLogGroupName",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.connector_id #=> String
    #   resp.name #=> String
    #   resp.ssm_instance_id #=> String
    #   resp.arn #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.ssm_command_config.s3_output_enabled #=> Boolean
    #   resp.ssm_command_config.output_s3_bucket_name #=> String
    #   resp.ssm_command_config.cloud_watch_output_enabled #=> Boolean
    #   resp.ssm_command_config.cloud_watch_log_group_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateConnector AWS API Documentation
    #
    # @overload update_connector(params = {})
    # @param [Hash] params ({})
    def update_connector(params = {}, options = {})
      req = build_request(:update_connector, params)
      req.send_request(options)
    end

    # Updates multiple LaunchConfigurations by Source Server ID.
    #
    # <note markdown="1"> bootMode valid values are `LEGACY_BIOS | UEFI | USE_SOURCE`
    #
    #  </note>
    #
    # @option params [required, String] :source_server_id
    #   Update Launch configuration by Source Server ID request.
    #
    # @option params [String] :name
    #   Update Launch configuration name request.
    #
    # @option params [String] :launch_disposition
    #   Update Launch configuration launch disposition request.
    #
    # @option params [String] :target_instance_type_right_sizing_method
    #   Update Launch configuration Target instance right sizing request.
    #
    # @option params [Boolean] :copy_private_ip
    #   Update Launch configuration copy Private IP request.
    #
    # @option params [Boolean] :copy_tags
    #   Update Launch configuration copy Tags request.
    #
    # @option params [Types::Licensing] :licensing
    #   Update Launch configuration licensing request.
    #
    # @option params [String] :boot_mode
    #   Update Launch configuration boot mode request.
    #
    # @option params [Types::PostLaunchActions] :post_launch_actions
    #   Post Launch Actions to be executed on the Test or Cutover instance.
    #
    # @option params [Boolean] :enable_map_auto_tagging
    #   Enable map auto tagging.
    #
    # @option params [String] :map_auto_tagging_mpe_id
    #   Launch configuration map auto tagging MPE ID.
    #
    # @option params [String] :map_auto_tagging_key
    #   Launch configuration map auto tagging key.
    #
    # @option params [String] :account_id
    #   Update Launch configuration Account ID.
    #
    # @return [Types::LaunchConfiguration] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::LaunchConfiguration#source_server_id #source_server_id} => String
    #   * {Types::LaunchConfiguration#name #name} => String
    #   * {Types::LaunchConfiguration#ec2_launch_template_id #ec2_launch_template_id} => String
    #   * {Types::LaunchConfiguration#launch_disposition #launch_disposition} => String
    #   * {Types::LaunchConfiguration#target_instance_type_right_sizing_method #target_instance_type_right_sizing_method} => String
    #   * {Types::LaunchConfiguration#copy_private_ip #copy_private_ip} => Boolean
    #   * {Types::LaunchConfiguration#copy_tags #copy_tags} => Boolean
    #   * {Types::LaunchConfiguration#licensing #licensing} => Types::Licensing
    #   * {Types::LaunchConfiguration#boot_mode #boot_mode} => String
    #   * {Types::LaunchConfiguration#post_launch_actions #post_launch_actions} => Types::PostLaunchActions
    #   * {Types::LaunchConfiguration#enable_map_auto_tagging #enable_map_auto_tagging} => Boolean
    #   * {Types::LaunchConfiguration#map_auto_tagging_mpe_id #map_auto_tagging_mpe_id} => String
    #   * {Types::LaunchConfiguration#map_auto_tagging_key #map_auto_tagging_key} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_launch_configuration({
    #     source_server_id: "SourceServerID", # required
    #     name: "SmallBoundedString",
    #     launch_disposition: "STOPPED", # accepts STOPPED, STARTED
    #     target_instance_type_right_sizing_method: "NONE", # accepts NONE, BASIC
    #     copy_private_ip: false,
    #     copy_tags: false,
    #     licensing: {
    #       os_byol: false,
    #     },
    #     boot_mode: "LEGACY_BIOS", # accepts LEGACY_BIOS, UEFI, USE_SOURCE
    #     post_launch_actions: {
    #       deployment: "TEST_AND_CUTOVER", # accepts TEST_AND_CUTOVER, CUTOVER_ONLY, TEST_ONLY
    #       s3_log_bucket: "S3LogBucketName",
    #       s3_output_key_prefix: "BoundedString",
    #       cloud_watch_log_group_name: "CloudWatchLogGroupName",
    #       ssm_documents: [
    #         {
    #           action_name: "BoundedString", # required
    #           ssm_document_name: "SsmDocumentName", # required
    #           timeout_seconds: 1,
    #           must_succeed_for_cutover: false,
    #           parameters: {
    #             "SsmDocumentParameterName" => [
    #               {
    #                 parameter_type: "STRING", # required, accepts STRING, SECURE_STRING
    #                 parameter_name: "SsmParameterStoreParameterName", # required
    #               },
    #             ],
    #           },
    #           external_parameters: {
    #             "SsmDocumentParameterName" => {
    #               dynamic_path: "JmesPathString",
    #             },
    #           },
    #         },
    #       ],
    #     },
    #     enable_map_auto_tagging: false,
    #     map_auto_tagging_mpe_id: "TagValue",
    #     map_auto_tagging_key: "TagKey",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.name #=> String
    #   resp.ec2_launch_template_id #=> String
    #   resp.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC"
    #   resp.copy_private_ip #=> Boolean
    #   resp.copy_tags #=> Boolean
    #   resp.licensing.os_byol #=> Boolean
    #   resp.boot_mode #=> String, one of "LEGACY_BIOS", "UEFI", "USE_SOURCE"
    #   resp.post_launch_actions.deployment #=> String, one of "TEST_AND_CUTOVER", "CUTOVER_ONLY", "TEST_ONLY"
    #   resp.post_launch_actions.s3_log_bucket #=> String
    #   resp.post_launch_actions.s3_output_key_prefix #=> String
    #   resp.post_launch_actions.cloud_watch_log_group_name #=> String
    #   resp.post_launch_actions.ssm_documents #=> Array
    #   resp.post_launch_actions.ssm_documents[0].action_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].ssm_document_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].timeout_seconds #=> Integer
    #   resp.post_launch_actions.ssm_documents[0].must_succeed_for_cutover #=> Boolean
    #   resp.post_launch_actions.ssm_documents[0].parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"] #=> Array
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].external_parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.enable_map_auto_tagging #=> Boolean
    #   resp.map_auto_tagging_mpe_id #=> String
    #   resp.map_auto_tagging_key #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateLaunchConfiguration AWS API Documentation
    #
    # @overload update_launch_configuration(params = {})
    # @param [Hash] params ({})
    def update_launch_configuration(params = {}, options = {})
      req = build_request(:update_launch_configuration, params)
      req.send_request(options)
    end

    # Updates the launch configuration defaults of a source server. They
    # apply only to disk mappings created later in the source server's
    # Amazon Elastic Compute Cloud (Amazon EC2) launch template, and members
    # you omit keep their current values.
    #
    # @option params [required, String] :source_server_id
    #   Request to update the launch configuration defaults by Source Server
    #   ID.
    #
    # @option params [String] :account_id
    #   Request to update the launch configuration defaults by Account ID.
    #
    # @option params [Integer] :small_volume_max_size
    #   Disks up to this size, in GiB, use the small volume configuration, and
    #   larger disks use the large one. `0` means every disk uses the large
    #   one. If you omit it, the current value is kept.
    #
    # @option params [Types::SourceServerVolumeConfiguration] :small_volume_configuration
    #   Volume configuration for disks up to `smallVolumeMaxSize`. If you omit
    #   it, the current one is kept. If you send it, it replaces the current
    #   one: fields you omit are cleared, and an empty configuration, `{}`,
    #   clears all of them.
    #
    # @option params [Types::SourceServerVolumeConfiguration] :large_volume_configuration
    #   Volume configuration for disks larger than `smallVolumeMaxSize`. If
    #   you omit it, the current one is kept. If you send it, it replaces the
    #   current one: fields you omit are cleared, and an empty configuration,
    #   `{}`, clears all of them.
    #
    # @return [Types::UpdateLaunchConfigurationDefaultsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateLaunchConfigurationDefaultsResponse#source_server_id #source_server_id} => String
    #   * {Types::UpdateLaunchConfigurationDefaultsResponse#small_volume_max_size #small_volume_max_size} => Integer
    #   * {Types::UpdateLaunchConfigurationDefaultsResponse#small_volume_configuration #small_volume_configuration} => Types::SourceServerVolumeConfiguration
    #   * {Types::UpdateLaunchConfigurationDefaultsResponse#large_volume_configuration #large_volume_configuration} => Types::SourceServerVolumeConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_launch_configuration_defaults({
    #     source_server_id: "SourceServerID", # required
    #     account_id: "AccountID",
    #     small_volume_max_size: 1,
    #     small_volume_configuration: {
    #       volume_type: "io1", # accepts io1, io2, gp3, gp2, st1, sc1, standard, gp3a, io2a
    #       iops: 1,
    #       throughput: 1,
    #       volume_initialization_rate: 1,
    #       delete_on_termination: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #     large_volume_configuration: {
    #       volume_type: "io1", # accepts io1, io2, gp3, gp2, st1, sc1, standard, gp3a, io2a
    #       iops: 1,
    #       throughput: 1,
    #       volume_initialization_rate: 1,
    #       delete_on_termination: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.small_volume_max_size #=> Integer
    #   resp.small_volume_configuration.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.small_volume_configuration.iops #=> Integer
    #   resp.small_volume_configuration.throughput #=> Integer
    #   resp.small_volume_configuration.volume_initialization_rate #=> Integer
    #   resp.small_volume_configuration.delete_on_termination #=> String, one of "ENABLED", "DISABLED"
    #   resp.large_volume_configuration.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.large_volume_configuration.iops #=> Integer
    #   resp.large_volume_configuration.throughput #=> Integer
    #   resp.large_volume_configuration.volume_initialization_rate #=> Integer
    #   resp.large_volume_configuration.delete_on_termination #=> String, one of "ENABLED", "DISABLED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateLaunchConfigurationDefaults AWS API Documentation
    #
    # @overload update_launch_configuration_defaults(params = {})
    # @param [Hash] params ({})
    def update_launch_configuration_defaults(params = {}, options = {})
      req = build_request(:update_launch_configuration_defaults, params)
      req.send_request(options)
    end

    # Updates an existing Launch Configuration Template by ID.
    #
    # @option params [required, String] :launch_configuration_template_id
    #   Launch Configuration Template ID.
    #
    # @option params [Types::PostLaunchActions] :post_launch_actions
    #   Post Launch Action to execute on the Test or Cutover instance.
    #
    # @option params [Boolean] :enable_map_auto_tagging
    #   Enable map auto tagging.
    #
    # @option params [String] :map_auto_tagging_mpe_id
    #   Launch configuration template map auto tagging MPE ID.
    #
    # @option params [String] :map_auto_tagging_key
    #   Launch configuration template map auto tagging key.
    #
    # @option params [String] :launch_disposition
    #   Launch disposition.
    #
    # @option params [String] :target_instance_type_right_sizing_method
    #   Target instance type right-sizing method.
    #
    # @option params [Boolean] :copy_private_ip
    #   Copy private Ip.
    #
    # @option params [Boolean] :associate_public_ip_address
    #   Associate public Ip address.
    #
    # @option params [Boolean] :copy_tags
    #   Copy tags.
    #
    # @option params [Types::Licensing] :licensing
    #   Configure Licensing.
    #
    # @option params [String] :boot_mode
    #   Launch configuration template boot mode.
    #
    # @option params [Integer] :small_volume_max_size
    #   Small volume maximum size.
    #
    # @option params [Types::LaunchTemplateDiskConf] :small_volume_conf
    #   Small volume config.
    #
    # @option params [Types::LaunchTemplateDiskConf] :large_volume_conf
    #   Large volume config.
    #
    # @option params [Boolean] :enable_parameters_encryption
    #   Enable parameters encryption.
    #
    # @option params [String] :parameters_encryption_key
    #   Parameters encryption key.
    #
    # @return [Types::LaunchConfigurationTemplate] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::LaunchConfigurationTemplate#launch_configuration_template_id #launch_configuration_template_id} => String
    #   * {Types::LaunchConfigurationTemplate#arn #arn} => String
    #   * {Types::LaunchConfigurationTemplate#post_launch_actions #post_launch_actions} => Types::PostLaunchActions
    #   * {Types::LaunchConfigurationTemplate#enable_map_auto_tagging #enable_map_auto_tagging} => Boolean
    #   * {Types::LaunchConfigurationTemplate#map_auto_tagging_mpe_id #map_auto_tagging_mpe_id} => String
    #   * {Types::LaunchConfigurationTemplate#map_auto_tagging_key #map_auto_tagging_key} => String
    #   * {Types::LaunchConfigurationTemplate#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::LaunchConfigurationTemplate#ec2_launch_template_id #ec2_launch_template_id} => String
    #   * {Types::LaunchConfigurationTemplate#launch_disposition #launch_disposition} => String
    #   * {Types::LaunchConfigurationTemplate#target_instance_type_right_sizing_method #target_instance_type_right_sizing_method} => String
    #   * {Types::LaunchConfigurationTemplate#copy_private_ip #copy_private_ip} => Boolean
    #   * {Types::LaunchConfigurationTemplate#associate_public_ip_address #associate_public_ip_address} => Boolean
    #   * {Types::LaunchConfigurationTemplate#copy_tags #copy_tags} => Boolean
    #   * {Types::LaunchConfigurationTemplate#licensing #licensing} => Types::Licensing
    #   * {Types::LaunchConfigurationTemplate#boot_mode #boot_mode} => String
    #   * {Types::LaunchConfigurationTemplate#small_volume_max_size #small_volume_max_size} => Integer
    #   * {Types::LaunchConfigurationTemplate#small_volume_conf #small_volume_conf} => Types::LaunchTemplateDiskConf
    #   * {Types::LaunchConfigurationTemplate#large_volume_conf #large_volume_conf} => Types::LaunchTemplateDiskConf
    #   * {Types::LaunchConfigurationTemplate#enable_parameters_encryption #enable_parameters_encryption} => Boolean
    #   * {Types::LaunchConfigurationTemplate#parameters_encryption_key #parameters_encryption_key} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_launch_configuration_template({
    #     launch_configuration_template_id: "LaunchConfigurationTemplateID", # required
    #     post_launch_actions: {
    #       deployment: "TEST_AND_CUTOVER", # accepts TEST_AND_CUTOVER, CUTOVER_ONLY, TEST_ONLY
    #       s3_log_bucket: "S3LogBucketName",
    #       s3_output_key_prefix: "BoundedString",
    #       cloud_watch_log_group_name: "CloudWatchLogGroupName",
    #       ssm_documents: [
    #         {
    #           action_name: "BoundedString", # required
    #           ssm_document_name: "SsmDocumentName", # required
    #           timeout_seconds: 1,
    #           must_succeed_for_cutover: false,
    #           parameters: {
    #             "SsmDocumentParameterName" => [
    #               {
    #                 parameter_type: "STRING", # required, accepts STRING, SECURE_STRING
    #                 parameter_name: "SsmParameterStoreParameterName", # required
    #               },
    #             ],
    #           },
    #           external_parameters: {
    #             "SsmDocumentParameterName" => {
    #               dynamic_path: "JmesPathString",
    #             },
    #           },
    #         },
    #       ],
    #     },
    #     enable_map_auto_tagging: false,
    #     map_auto_tagging_mpe_id: "TagValue",
    #     map_auto_tagging_key: "TagKey",
    #     launch_disposition: "STOPPED", # accepts STOPPED, STARTED
    #     target_instance_type_right_sizing_method: "NONE", # accepts NONE, BASIC
    #     copy_private_ip: false,
    #     associate_public_ip_address: false,
    #     copy_tags: false,
    #     licensing: {
    #       os_byol: false,
    #     },
    #     boot_mode: "LEGACY_BIOS", # accepts LEGACY_BIOS, UEFI, USE_SOURCE
    #     small_volume_max_size: 1,
    #     small_volume_conf: {
    #       volume_type: "io1", # accepts io1, io2, gp3, gp2, st1, sc1, standard, gp3a, io2a
    #       iops: 1,
    #       throughput: 1,
    #       volume_initialization_rate: 1,
    #       delete_on_termination: false,
    #     },
    #     large_volume_conf: {
    #       volume_type: "io1", # accepts io1, io2, gp3, gp2, st1, sc1, standard, gp3a, io2a
    #       iops: 1,
    #       throughput: 1,
    #       volume_initialization_rate: 1,
    #       delete_on_termination: false,
    #     },
    #     enable_parameters_encryption: false,
    #     parameters_encryption_key: "ARN",
    #   })
    #
    # @example Response structure
    #
    #   resp.launch_configuration_template_id #=> String
    #   resp.arn #=> String
    #   resp.post_launch_actions.deployment #=> String, one of "TEST_AND_CUTOVER", "CUTOVER_ONLY", "TEST_ONLY"
    #   resp.post_launch_actions.s3_log_bucket #=> String
    #   resp.post_launch_actions.s3_output_key_prefix #=> String
    #   resp.post_launch_actions.cloud_watch_log_group_name #=> String
    #   resp.post_launch_actions.ssm_documents #=> Array
    #   resp.post_launch_actions.ssm_documents[0].action_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].ssm_document_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].timeout_seconds #=> Integer
    #   resp.post_launch_actions.ssm_documents[0].must_succeed_for_cutover #=> Boolean
    #   resp.post_launch_actions.ssm_documents[0].parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"] #=> Array
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_type #=> String, one of "STRING", "SECURE_STRING"
    #   resp.post_launch_actions.ssm_documents[0].parameters["SsmDocumentParameterName"][0].parameter_name #=> String
    #   resp.post_launch_actions.ssm_documents[0].external_parameters #=> Hash
    #   resp.post_launch_actions.ssm_documents[0].external_parameters["SsmDocumentParameterName"].dynamic_path #=> String
    #   resp.enable_map_auto_tagging #=> Boolean
    #   resp.map_auto_tagging_mpe_id #=> String
    #   resp.map_auto_tagging_key #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.ec2_launch_template_id #=> String
    #   resp.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC"
    #   resp.copy_private_ip #=> Boolean
    #   resp.associate_public_ip_address #=> Boolean
    #   resp.copy_tags #=> Boolean
    #   resp.licensing.os_byol #=> Boolean
    #   resp.boot_mode #=> String, one of "LEGACY_BIOS", "UEFI", "USE_SOURCE"
    #   resp.small_volume_max_size #=> Integer
    #   resp.small_volume_conf.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.small_volume_conf.iops #=> Integer
    #   resp.small_volume_conf.throughput #=> Integer
    #   resp.small_volume_conf.volume_initialization_rate #=> Integer
    #   resp.small_volume_conf.delete_on_termination #=> Boolean
    #   resp.large_volume_conf.volume_type #=> String, one of "io1", "io2", "gp3", "gp2", "st1", "sc1", "standard", "gp3a", "io2a"
    #   resp.large_volume_conf.iops #=> Integer
    #   resp.large_volume_conf.throughput #=> Integer
    #   resp.large_volume_conf.volume_initialization_rate #=> Integer
    #   resp.large_volume_conf.delete_on_termination #=> Boolean
    #   resp.enable_parameters_encryption #=> Boolean
    #   resp.parameters_encryption_key #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateLaunchConfigurationTemplate AWS API Documentation
    #
    # @overload update_launch_configuration_template(params = {})
    # @param [Hash] params ({})
    def update_launch_configuration_template(params = {}, options = {})
      req = build_request(:update_launch_configuration_template, params)
      req.send_request(options)
    end

    # Updates an existing network migration definition with new source or
    # target configurations.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition to update.
    #
    # @option params [String] :name
    #   The updated name of the network migration definition.
    #
    # @option params [String] :description
    #   The updated description of the network migration definition.
    #
    # @option params [Array<Types::SourceConfiguration>] :source_configurations
    #   The updated list of source configurations.
    #
    # @option params [Types::TargetS3ConfigurationUpdate] :target_s3_configuration
    #   The updated S3 configuration for storing the target network artifacts.
    #
    # @option params [Types::TargetNetworkUpdate] :target_network
    #   The updated target network configuration.
    #
    # @option params [String] :target_deployment
    #   The updated target deployment configuration.
    #
    # @option params [String] :vpc_provisioning_strategy
    #   Updates whether the migration creates new target VPCs or uses existing
    #   ones. Set to `USE_EXISTING` to migrate into existing VPCs in the
    #   target account, or to `CREATE_NEW` to provision new target VPCs.
    #
    # @option params [Array<Types::CidrMapping>] :cidr_mappings
    #   The updated list of CIDR mappings that map original source CIDR ranges
    #   to updated target CIDR ranges. CIDR mappings can be provided only when
    #   `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    #
    # @option params [Hash<String,String>] :scope_tags
    #   The updated scope tags for the network migration definition.
    #
    # @option params [String] :definition_type
    #   The updated type of the network migration definition.
    #
    # @return [Types::NetworkMigrationDefinition] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::NetworkMigrationDefinition#arn #arn} => String
    #   * {Types::NetworkMigrationDefinition#network_migration_definition_id #network_migration_definition_id} => String
    #   * {Types::NetworkMigrationDefinition#name #name} => String
    #   * {Types::NetworkMigrationDefinition#description #description} => String
    #   * {Types::NetworkMigrationDefinition#source_configurations #source_configurations} => Array&lt;Types::SourceConfiguration&gt;
    #   * {Types::NetworkMigrationDefinition#definition_type #definition_type} => String
    #   * {Types::NetworkMigrationDefinition#target_s3_configuration #target_s3_configuration} => Types::TargetS3Configuration
    #   * {Types::NetworkMigrationDefinition#target_network #target_network} => Types::TargetNetwork
    #   * {Types::NetworkMigrationDefinition#target_deployment #target_deployment} => String
    #   * {Types::NetworkMigrationDefinition#vpc_provisioning_strategy #vpc_provisioning_strategy} => String
    #   * {Types::NetworkMigrationDefinition#cidr_mappings #cidr_mappings} => Array&lt;Types::CidrMapping&gt;
    #   * {Types::NetworkMigrationDefinition#created_at #created_at} => Time
    #   * {Types::NetworkMigrationDefinition#updated_at #updated_at} => Time
    #   * {Types::NetworkMigrationDefinition#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::NetworkMigrationDefinition#scope_tags #scope_tags} => Hash&lt;String,String&gt;
    #
    #
    # @example Example: Sample UpdateNetworkMigrationDefinition call
    #
    #   resp = client.update_network_migration_definition({
    #     name: "network1", 
    #     description: "network 1 description", 
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     source_configurations: [
    #       {
    #         source_environment: "NSX", 
    #         source_s3_configuration: {
    #           s3_bucket: "source_bucket", 
    #           s3_bucket_owner: "012345678901", 
    #           s3_key: "source_key", 
    #         }, 
    #       }, 
    #     ], 
    #     target_network: {
    #       inbound_cidr: "192.168.1.0/24", 
    #       topology: "ISOLATED_VPC", 
    #     }, 
    #     target_s3_configuration: {
    #       s3_bucket: "target_bucket", 
    #       s3_bucket_owner: "012345678901", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "network1", 
    #     created_at: Time.parse(1735334198), 
    #     description: "network 1 description", 
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     source_configurations: [
    #       {
    #         source_environment: "NSX", 
    #         source_s3_configuration: {
    #           s3_bucket: "source_bucket", 
    #           s3_bucket_owner: "012345678901", 
    #           s3_key: "source_key", 
    #         }, 
    #       }, 
    #     ], 
    #     tags: {
    #     }, 
    #     target_network: {
    #       inbound_cidr: "192.168.1.0/24", 
    #       topology: "ISOLATED_VPC", 
    #     }, 
    #     target_s3_configuration: {
    #       s3_bucket: "target_bucket", 
    #       s3_bucket_owner: "012345678901", 
    #     }, 
    #     updated_at: Time.parse(1735680998), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_network_migration_definition({
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     name: "NetworkMigrationDefinitionName",
    #     description: "NetworkMigrationDefinitionDescription",
    #     source_configurations: [
    #       {
    #         source_environment: "NSX", # required, accepts NSX, VSPHERE, FORTIGATE_FIREWALL, PALO_ALTO_FIREWALL, CISCO_ACI, LOGICAL_MODEL, MODELIZE_IT, AWS_DISCOVERY_COLLECTOR, MIGRATION_PLANNING_ARTIFACTS, F5_BIGIP
    #         source_s3_configuration: { # required
    #           s3_bucket: "S3BucketName", # required
    #           s3_bucket_owner: "AccountID", # required
    #           s3_key: "S3KeyName", # required
    #         },
    #       },
    #     ],
    #     target_s3_configuration: {
    #       s3_bucket: "S3BucketName",
    #       s3_bucket_owner: "AccountID",
    #     },
    #     target_network: {
    #       topology: "ISOLATED_VPC", # accepts ISOLATED_VPC, HUB_AND_SPOKE
    #       inbound_cidr: "Cidr",
    #       outbound_cidr: "Cidr",
    #       inspection_cidr: "Cidr",
    #     },
    #     target_deployment: "SINGLE_ACCOUNT", # accepts SINGLE_ACCOUNT, MULTI_ACCOUNT
    #     vpc_provisioning_strategy: "CREATE_NEW", # accepts CREATE_NEW, USE_EXISTING
    #     cidr_mappings: [
    #       {
    #         original_cidr: "Cidr", # required
    #         updated_cidr: "Cidr", # required
    #       },
    #     ],
    #     scope_tags: {
    #       "ScopeTagKey" => "ScopeTagValue",
    #     },
    #     definition_type: "MIGRATION", # accepts MIGRATION, NEW_NETWORK
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.network_migration_definition_id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.source_configurations #=> Array
    #   resp.source_configurations[0].source_environment #=> String, one of "NSX", "VSPHERE", "FORTIGATE_FIREWALL", "PALO_ALTO_FIREWALL", "CISCO_ACI", "LOGICAL_MODEL", "MODELIZE_IT", "AWS_DISCOVERY_COLLECTOR", "MIGRATION_PLANNING_ARTIFACTS", "F5_BIGIP"
    #   resp.source_configurations[0].source_s3_configuration.s3_bucket #=> String
    #   resp.source_configurations[0].source_s3_configuration.s3_bucket_owner #=> String
    #   resp.source_configurations[0].source_s3_configuration.s3_key #=> String
    #   resp.definition_type #=> String, one of "MIGRATION", "NEW_NETWORK"
    #   resp.target_s3_configuration.s3_bucket #=> String
    #   resp.target_s3_configuration.s3_bucket_owner #=> String
    #   resp.target_network.topology #=> String, one of "ISOLATED_VPC", "HUB_AND_SPOKE"
    #   resp.target_network.inbound_cidr #=> String
    #   resp.target_network.outbound_cidr #=> String
    #   resp.target_network.inspection_cidr #=> String
    #   resp.target_deployment #=> String, one of "SINGLE_ACCOUNT", "MULTI_ACCOUNT"
    #   resp.vpc_provisioning_strategy #=> String, one of "CREATE_NEW", "USE_EXISTING"
    #   resp.cidr_mappings #=> Array
    #   resp.cidr_mappings[0].original_cidr #=> String
    #   resp.cidr_mappings[0].updated_cidr #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.scope_tags #=> Hash
    #   resp.scope_tags["ScopeTagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateNetworkMigrationDefinition AWS API Documentation
    #
    # @overload update_network_migration_definition(params = {})
    # @param [Hash] params ({})
    def update_network_migration_definition(params = {}, options = {})
      req = build_request(:update_network_migration_definition, params)
      req.send_request(options)
    end

    # Updates a mapper segment's configuration, such as changing its scope
    # tags.
    #
    # @option params [required, String] :network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #
    # @option params [required, String] :network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #
    # @option params [required, String] :segment_id
    #   The unique identifier of the segment to update.
    #
    # @option params [Hash<String,String>] :scope_tags
    #   The updated scope tags for the segment.
    #
    # @return [Types::NetworkMigrationMapperSegment] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::NetworkMigrationMapperSegment#job_id #job_id} => String
    #   * {Types::NetworkMigrationMapperSegment#network_migration_execution_id #network_migration_execution_id} => String
    #   * {Types::NetworkMigrationMapperSegment#network_migration_definition_id #network_migration_definition_id} => String
    #   * {Types::NetworkMigrationMapperSegment#segment_id #segment_id} => String
    #   * {Types::NetworkMigrationMapperSegment#segment_type #segment_type} => String
    #   * {Types::NetworkMigrationMapperSegment#name #name} => String
    #   * {Types::NetworkMigrationMapperSegment#description #description} => String
    #   * {Types::NetworkMigrationMapperSegment#logical_id #logical_id} => String
    #   * {Types::NetworkMigrationMapperSegment#checksum #checksum} => Types::Checksum
    #   * {Types::NetworkMigrationMapperSegment#output_s3_configuration #output_s3_configuration} => Types::S3Configuration
    #   * {Types::NetworkMigrationMapperSegment#created_at #created_at} => Time
    #   * {Types::NetworkMigrationMapperSegment#updated_at #updated_at} => Time
    #   * {Types::NetworkMigrationMapperSegment#scope_tags #scope_tags} => Hash&lt;String,String&gt;
    #   * {Types::NetworkMigrationMapperSegment#target_account #target_account} => String
    #   * {Types::NetworkMigrationMapperSegment#referenced_segments #referenced_segments} => Array&lt;String&gt;
    #
    #
    # @example Example: Sample UpdateNetworkMigrationMapperSegment call
    #
    #   resp = client.update_network_migration_mapper_segment({
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #     segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "SegmentName", 
    #     checksum: {
    #       encryption_algorithm: "SHA256", 
    #       hash: "0123456789aAbBcCdDeEfF0123456789", 
    #     }, 
    #     created_at: Time.parse(1735334198), 
    #     description: "Segment description", 
    #     job_id: "01234567-abcd-abcd-efab-0123456789ab", 
    #     logical_id: "logical-id1", 
    #     network_migration_definition_id: "nmd-01234567891234567", 
    #     network_migration_execution_id: "01234567-abcd-abcd-abcd-0123456789ab", 
    #     output_s3_configuration: {
    #       s3_bucket: "s3_bucket", 
    #       s3_bucket_owner: "012345678901", 
    #       s3_key: "S3KeyName", 
    #     }, 
    #     segment_id: "12345678-abcd-abcd-efab-0123456789ab", 
    #     segment_type: "WORKLOAD", 
    #     updated_at: Time.parse(1735334198), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_network_migration_mapper_segment({
    #     network_migration_definition_id: "NetworkMigrationDefinitionID", # required
    #     network_migration_execution_id: "NetworkMigrationExecutionID", # required
    #     segment_id: "SegmentID", # required
    #     scope_tags: {
    #       "ScopeTagKey" => "ScopeTagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.job_id #=> String
    #   resp.network_migration_execution_id #=> String
    #   resp.network_migration_definition_id #=> String
    #   resp.segment_id #=> String
    #   resp.segment_type #=> String, one of "WORKLOAD", "APPLIANCE"
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.logical_id #=> String
    #   resp.checksum.encryption_algorithm #=> String, one of "SHA256"
    #   resp.checksum.hash #=> String
    #   resp.output_s3_configuration.s3_bucket #=> String
    #   resp.output_s3_configuration.s3_bucket_owner #=> String
    #   resp.output_s3_configuration.s3_key #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.scope_tags #=> Hash
    #   resp.scope_tags["ScopeTagKey"] #=> String
    #   resp.target_account #=> String
    #   resp.referenced_segments #=> Array
    #   resp.referenced_segments[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateNetworkMigrationMapperSegment AWS API Documentation
    #
    # @overload update_network_migration_mapper_segment(params = {})
    # @param [Hash] params ({})
    def update_network_migration_mapper_segment(params = {}, options = {})
      req = build_request(:update_network_migration_mapper_segment, params)
      req.send_request(options)
    end

    # Updates a source action.
    #
    # @option params [required, String] :remote_source_action_id
    #   The unique identifier of the source action to update.
    #
    # @option params [String] :name
    #   The updated name of the source action.
    #
    # @option params [String] :description
    #   The updated description of the source action.
    #
    # @option params [String] :ssm_parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #
    # @option params [Integer] :timeout_seconds
    #   The updated maximum time, in seconds, that the script can run on each
    #   source server.
    #
    # @option params [String] :operating_system
    #   The updated operating system of the source servers that the script
    #   runs on. Set to `linux` or `windows` to run the script only on source
    #   servers with that operating system, or `all` to run it on both.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::UpdateRemoteSourceActionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateRemoteSourceActionResponse#remote_source_action_id #remote_source_action_id} => String
    #   * {Types::UpdateRemoteSourceActionResponse#arn #arn} => String
    #   * {Types::UpdateRemoteSourceActionResponse#name #name} => String
    #   * {Types::UpdateRemoteSourceActionResponse#description #description} => String
    #   * {Types::UpdateRemoteSourceActionResponse#ssm_parameter_name #ssm_parameter_name} => String
    #   * {Types::UpdateRemoteSourceActionResponse#timeout_seconds #timeout_seconds} => Integer
    #   * {Types::UpdateRemoteSourceActionResponse#operating_system #operating_system} => String
    #   * {Types::UpdateRemoteSourceActionResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_remote_source_action({
    #     remote_source_action_id: "RemoteSourceActionID", # required
    #     name: "RemoteSourceActionName",
    #     description: "RemoteSourceActionDescription",
    #     ssm_parameter_name: "SsmParameterStoreParameterName",
    #     timeout_seconds: 1,
    #     operating_system: "RemoteSourceActionOperatingSystem",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.remote_source_action_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.ssm_parameter_name #=> String
    #   resp.timeout_seconds #=> Integer
    #   resp.operating_system #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateRemoteSourceAction AWS API Documentation
    #
    # @overload update_remote_source_action(params = {})
    # @param [Hash] params ({})
    def update_remote_source_action(params = {}, options = {})
      req = build_request(:update_remote_source_action, params)
      req.send_request(options)
    end

    # Allows you to update multiple ReplicationConfigurations by Source
    # Server ID.
    #
    # @option params [required, String] :source_server_id
    #   Update replication configuration Source Server ID request.
    #
    # @option params [String] :name
    #   Update replication configuration name request.
    #
    # @option params [String] :staging_area_subnet_id
    #   Update replication configuration Staging Area subnet request.
    #
    # @option params [Boolean] :associate_default_security_group
    #   Update replication configuration associate default Application
    #   Migration Service Security group request.
    #
    # @option params [Array<String>] :replication_servers_security_groups_i_ds
    #   Update replication configuration Replication Server Security Groups
    #   IDs request.
    #
    # @option params [String] :replication_server_instance_type
    #   Update replication configuration Replication Server instance type
    #   request.
    #
    # @option params [Boolean] :use_dedicated_replication_server
    #   Update replication configuration use dedicated Replication Server
    #   request.
    #
    # @option params [String] :default_large_staging_disk_type
    #   Update replication configuration use default large Staging Disk type
    #   request.
    #
    # @option params [Array<Types::ReplicationConfigurationReplicatedDisk>] :replicated_disks
    #   Update replication configuration replicated disks request.
    #
    # @option params [String] :ebs_encryption
    #   Update replication configuration EBS encryption request.
    #
    # @option params [String] :ebs_encryption_key_arn
    #   Update replication configuration EBS encryption key ARN request.
    #
    # @option params [Integer] :bandwidth_throttling
    #   Update replication configuration bandwidth throttling request.
    #
    # @option params [String] :data_plane_routing
    #   Update replication configuration data plane routing request.
    #
    # @option params [Boolean] :create_public_ip
    #   Update replication configuration create Public IP request.
    #
    # @option params [Hash<String,String>] :staging_area_tags
    #   Update replication configuration Staging Area Tags request.
    #
    # @option params [Boolean] :use_fips_endpoint
    #   Update replication configuration use Fips Endpoint.
    #
    # @option params [String] :account_id
    #   Update replication configuration Account ID request.
    #
    # @option params [String] :internet_protocol
    #   Update replication configuration internet protocol.
    #
    # @option params [Boolean] :store_snapshot_on_local_zone
    #   Update replication configuration store snapshot on local zone.
    #
    # @option params [String] :outpost_snapshot_location
    #   Updates the location of replication snapshots when the staging area
    #   subnet is on an AWS Outpost. Set to `OUTPOST` to keep replication
    #   snapshots on the Outpost, or `REGION` to store them in the AWS Region.
    #   Required when the staging area subnet is on an Outpost, and not
    #   allowed otherwise.
    #
    # @option params [Types::StorageConfiguration] :storage_configuration
    #   Update replication configuration storage configuration.
    #
    # @return [Types::ReplicationConfiguration] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ReplicationConfiguration#source_server_id #source_server_id} => String
    #   * {Types::ReplicationConfiguration#name #name} => String
    #   * {Types::ReplicationConfiguration#staging_area_subnet_id #staging_area_subnet_id} => String
    #   * {Types::ReplicationConfiguration#associate_default_security_group #associate_default_security_group} => Boolean
    #   * {Types::ReplicationConfiguration#replication_servers_security_groups_i_ds #replication_servers_security_groups_i_ds} => Array&lt;String&gt;
    #   * {Types::ReplicationConfiguration#replication_server_instance_type #replication_server_instance_type} => String
    #   * {Types::ReplicationConfiguration#use_dedicated_replication_server #use_dedicated_replication_server} => Boolean
    #   * {Types::ReplicationConfiguration#default_large_staging_disk_type #default_large_staging_disk_type} => String
    #   * {Types::ReplicationConfiguration#replicated_disks #replicated_disks} => Array&lt;Types::ReplicationConfigurationReplicatedDisk&gt;
    #   * {Types::ReplicationConfiguration#ebs_encryption #ebs_encryption} => String
    #   * {Types::ReplicationConfiguration#ebs_encryption_key_arn #ebs_encryption_key_arn} => String
    #   * {Types::ReplicationConfiguration#bandwidth_throttling #bandwidth_throttling} => Integer
    #   * {Types::ReplicationConfiguration#data_plane_routing #data_plane_routing} => String
    #   * {Types::ReplicationConfiguration#create_public_ip #create_public_ip} => Boolean
    #   * {Types::ReplicationConfiguration#staging_area_tags #staging_area_tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfiguration#use_fips_endpoint #use_fips_endpoint} => Boolean
    #   * {Types::ReplicationConfiguration#internet_protocol #internet_protocol} => String
    #   * {Types::ReplicationConfiguration#store_snapshot_on_local_zone #store_snapshot_on_local_zone} => Boolean
    #   * {Types::ReplicationConfiguration#outpost_snapshot_location #outpost_snapshot_location} => String
    #   * {Types::ReplicationConfiguration#storage_configuration #storage_configuration} => Types::StorageConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_replication_configuration({
    #     source_server_id: "SourceServerID", # required
    #     name: "SmallBoundedString",
    #     staging_area_subnet_id: "SubnetID",
    #     associate_default_security_group: false,
    #     replication_servers_security_groups_i_ds: ["SecurityGroupID"],
    #     replication_server_instance_type: "EC2InstanceType",
    #     use_dedicated_replication_server: false,
    #     default_large_staging_disk_type: "GP2", # accepts GP2, ST1, GP3
    #     replicated_disks: [
    #       {
    #         device_name: "BoundedString",
    #         is_boot_disk: false,
    #         staging_disk_type: "AUTO", # accepts AUTO, GP2, IO1, SC1, ST1, STANDARD, GP3, IO2, FSX_ONTAP
    #         iops: 1,
    #         throughput: 1,
    #       },
    #     ],
    #     ebs_encryption: "DEFAULT", # accepts DEFAULT, CUSTOM
    #     ebs_encryption_key_arn: "ARN",
    #     bandwidth_throttling: 1,
    #     data_plane_routing: "PRIVATE_IP", # accepts PRIVATE_IP, PUBLIC_IP
    #     create_public_ip: false,
    #     staging_area_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     use_fips_endpoint: false,
    #     account_id: "AccountID",
    #     internet_protocol: "IPV4", # accepts IPV4, IPV6
    #     store_snapshot_on_local_zone: false,
    #     outpost_snapshot_location: "OUTPOST", # accepts OUTPOST, REGION
    #     storage_configuration: {
    #       storage_type: "EBS", # required, accepts EBS, FSX_ONTAP
    #       fsx_ontap_configuration: {
    #         storage_virtual_machine_id: "StorageVirtualMachineId", # required
    #         credentials_secret_arn: "SecretArn", # required
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.name #=> String
    #   resp.staging_area_subnet_id #=> String
    #   resp.associate_default_security_group #=> Boolean
    #   resp.replication_servers_security_groups_i_ds #=> Array
    #   resp.replication_servers_security_groups_i_ds[0] #=> String
    #   resp.replication_server_instance_type #=> String
    #   resp.use_dedicated_replication_server #=> Boolean
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "ST1", "GP3"
    #   resp.replicated_disks #=> Array
    #   resp.replicated_disks[0].device_name #=> String
    #   resp.replicated_disks[0].is_boot_disk #=> Boolean
    #   resp.replicated_disks[0].staging_disk_type #=> String, one of "AUTO", "GP2", "IO1", "SC1", "ST1", "STANDARD", "GP3", "IO2", "FSX_ONTAP"
    #   resp.replicated_disks[0].iops #=> Integer
    #   resp.replicated_disks[0].throughput #=> Integer
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.use_fips_endpoint #=> Boolean
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #   resp.store_snapshot_on_local_zone #=> Boolean
    #   resp.outpost_snapshot_location #=> String, one of "OUTPOST", "REGION"
    #   resp.storage_configuration.storage_type #=> String, one of "EBS", "FSX_ONTAP"
    #   resp.storage_configuration.fsx_ontap_configuration.storage_virtual_machine_id #=> String
    #   resp.storage_configuration.fsx_ontap_configuration.credentials_secret_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateReplicationConfiguration AWS API Documentation
    #
    # @overload update_replication_configuration(params = {})
    # @param [Hash] params ({})
    def update_replication_configuration(params = {}, options = {})
      req = build_request(:update_replication_configuration, params)
      req.send_request(options)
    end

    # Updates a ReplicationConfigurationTemplate by ID.
    #
    # @option params [required, String] :replication_configuration_template_id
    #   Update replication configuration template template ID request.
    #
    # @option params [String] :arn
    #   Update replication configuration template ARN request.
    #
    # @option params [String] :staging_area_subnet_id
    #   Update replication configuration template Staging Area subnet ID
    #   request.
    #
    # @option params [Boolean] :associate_default_security_group
    #   Update replication configuration template associate default
    #   Application Migration Service Security group request.
    #
    # @option params [Array<String>] :replication_servers_security_groups_i_ds
    #   Update replication configuration template Replication Server Security
    #   groups IDs request.
    #
    # @option params [String] :replication_server_instance_type
    #   Update replication configuration template Replication Server instance
    #   type request.
    #
    # @option params [Boolean] :use_dedicated_replication_server
    #   Update replication configuration template use dedicated Replication
    #   Server request.
    #
    # @option params [String] :default_large_staging_disk_type
    #   Update replication configuration template use default large Staging
    #   Disk type request.
    #
    # @option params [String] :ebs_encryption
    #   Update replication configuration template EBS encryption request.
    #
    # @option params [String] :ebs_encryption_key_arn
    #   Update replication configuration template EBS encryption key ARN
    #   request.
    #
    # @option params [Integer] :bandwidth_throttling
    #   Update replication configuration template bandwidth throttling
    #   request.
    #
    # @option params [String] :data_plane_routing
    #   Update replication configuration template data plane routing request.
    #
    # @option params [Boolean] :create_public_ip
    #   Update replication configuration template create Public IP request.
    #
    # @option params [Hash<String,String>] :staging_area_tags
    #   Update replication configuration template Staging Area Tags request.
    #
    # @option params [Boolean] :use_fips_endpoint
    #   Update replication configuration template use Fips Endpoint request.
    #
    # @option params [String] :internet_protocol
    #   Update replication configuration template internet protocol request.
    #
    # @option params [Boolean] :store_snapshot_on_local_zone
    #   Update replication configuration template store snapshot on local zone
    #   request.
    #
    # @option params [String] :outpost_snapshot_location
    #   Updates the location of replication snapshots in the Replication
    #   Configuration template when the staging area subnet is on an AWS
    #   Outpost. Set to `OUTPOST` to keep replication snapshots on the
    #   Outpost, or `REGION` to store them in the AWS Region. Required when
    #   the staging area subnet is on an Outpost, and not allowed otherwise.
    #
    # @option params [Types::StorageConfiguration] :storage_configuration
    #   Update replication configuration template storage configuration
    #   request.
    #
    # @return [Types::ReplicationConfigurationTemplate] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ReplicationConfigurationTemplate#replication_configuration_template_id #replication_configuration_template_id} => String
    #   * {Types::ReplicationConfigurationTemplate#arn #arn} => String
    #   * {Types::ReplicationConfigurationTemplate#staging_area_subnet_id #staging_area_subnet_id} => String
    #   * {Types::ReplicationConfigurationTemplate#associate_default_security_group #associate_default_security_group} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#replication_servers_security_groups_i_ds #replication_servers_security_groups_i_ds} => Array&lt;String&gt;
    #   * {Types::ReplicationConfigurationTemplate#replication_server_instance_type #replication_server_instance_type} => String
    #   * {Types::ReplicationConfigurationTemplate#use_dedicated_replication_server #use_dedicated_replication_server} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#default_large_staging_disk_type #default_large_staging_disk_type} => String
    #   * {Types::ReplicationConfigurationTemplate#ebs_encryption #ebs_encryption} => String
    #   * {Types::ReplicationConfigurationTemplate#ebs_encryption_key_arn #ebs_encryption_key_arn} => String
    #   * {Types::ReplicationConfigurationTemplate#bandwidth_throttling #bandwidth_throttling} => Integer
    #   * {Types::ReplicationConfigurationTemplate#data_plane_routing #data_plane_routing} => String
    #   * {Types::ReplicationConfigurationTemplate#create_public_ip #create_public_ip} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#staging_area_tags #staging_area_tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfigurationTemplate#use_fips_endpoint #use_fips_endpoint} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfigurationTemplate#internet_protocol #internet_protocol} => String
    #   * {Types::ReplicationConfigurationTemplate#store_snapshot_on_local_zone #store_snapshot_on_local_zone} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#outpost_snapshot_location #outpost_snapshot_location} => String
    #   * {Types::ReplicationConfigurationTemplate#storage_configuration #storage_configuration} => Types::StorageConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_replication_configuration_template({
    #     replication_configuration_template_id: "ReplicationConfigurationTemplateID", # required
    #     arn: "ARN",
    #     staging_area_subnet_id: "SubnetID",
    #     associate_default_security_group: false,
    #     replication_servers_security_groups_i_ds: ["SecurityGroupID"],
    #     replication_server_instance_type: "EC2InstanceType",
    #     use_dedicated_replication_server: false,
    #     default_large_staging_disk_type: "GP2", # accepts GP2, ST1, GP3
    #     ebs_encryption: "DEFAULT", # accepts DEFAULT, CUSTOM
    #     ebs_encryption_key_arn: "ARN",
    #     bandwidth_throttling: 1,
    #     data_plane_routing: "PRIVATE_IP", # accepts PRIVATE_IP, PUBLIC_IP
    #     create_public_ip: false,
    #     staging_area_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     use_fips_endpoint: false,
    #     internet_protocol: "IPV4", # accepts IPV4, IPV6
    #     store_snapshot_on_local_zone: false,
    #     outpost_snapshot_location: "OUTPOST", # accepts OUTPOST, REGION
    #     storage_configuration: {
    #       storage_type: "EBS", # required, accepts EBS, FSX_ONTAP
    #       fsx_ontap_configuration: {
    #         storage_virtual_machine_id: "StorageVirtualMachineId", # required
    #         credentials_secret_arn: "SecretArn", # required
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.replication_configuration_template_id #=> String
    #   resp.arn #=> String
    #   resp.staging_area_subnet_id #=> String
    #   resp.associate_default_security_group #=> Boolean
    #   resp.replication_servers_security_groups_i_ds #=> Array
    #   resp.replication_servers_security_groups_i_ds[0] #=> String
    #   resp.replication_server_instance_type #=> String
    #   resp.use_dedicated_replication_server #=> Boolean
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "ST1", "GP3"
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.use_fips_endpoint #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #   resp.store_snapshot_on_local_zone #=> Boolean
    #   resp.outpost_snapshot_location #=> String, one of "OUTPOST", "REGION"
    #   resp.storage_configuration.storage_type #=> String, one of "EBS", "FSX_ONTAP"
    #   resp.storage_configuration.fsx_ontap_configuration.storage_virtual_machine_id #=> String
    #   resp.storage_configuration.fsx_ontap_configuration.credentials_secret_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateReplicationConfigurationTemplate AWS API Documentation
    #
    # @overload update_replication_configuration_template(params = {})
    # @param [Hash] params ({})
    def update_replication_configuration_template(params = {}, options = {})
      req = build_request(:update_replication_configuration_template, params)
      req.send_request(options)
    end

    # Update Source Server.
    #
    # @option params [String] :account_id
    #   Update Source Server request account ID.
    #
    # @option params [required, String] :source_server_id
    #   Update Source Server request source server ID.
    #
    # @option params [Types::SourceServerConnectorAction] :connector_action
    #   Update Source Server request connector action.
    #
    # @option params [String] :user_provided_id
    #   Update Source Server request user provided ID.
    #
    # @option params [String] :fqdn_for_action_framework
    #   Update Source Server request FQDN for action framework.
    #
    # @option params [String] :platform
    #   Update Source Server request platform operating system.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_source_server({
    #     account_id: "AccountID",
    #     source_server_id: "SourceServerID", # required
    #     connector_action: {
    #       credentials_secret_arn: "SecretArn",
    #       connector_arn: "ConnectorArn",
    #     },
    #     user_provided_id: "UserProvidedId",
    #     fqdn_for_action_framework: "FqdnForActionFramework",
    #     platform: "OperatingSystemString",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateSourceServer AWS API Documentation
    #
    # @overload update_source_server(params = {})
    # @param [Hash] params ({})
    def update_source_server(params = {}, options = {})
      req = build_request(:update_source_server, params)
      req.send_request(options)
    end

    # Allows you to change between the AGENT\_BASED replication type and the
    # SNAPSHOT\_SHIPPING replication type.
    #
    # SNAPSHOT\_SHIPPING should be used for agentless replication.
    #
    # @option params [required, String] :source_server_id
    #   ID of source server on which to update replication type.
    #
    # @option params [required, String] :replication_type
    #   Replication type to which to update source server.
    #
    # @option params [String] :account_id
    #   Account ID on which to update replication type.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#is_archived #is_archived} => Boolean
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#launched_instance #launched_instance} => Types::LaunchedInstance
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#replication_type #replication_type} => String
    #   * {Types::SourceServer#vcenter_client_id #vcenter_client_id} => String
    #   * {Types::SourceServer#application_id #application_id} => String
    #   * {Types::SourceServer#user_provided_id #user_provided_id} => String
    #   * {Types::SourceServer#fqdn_for_action_framework #fqdn_for_action_framework} => String
    #   * {Types::SourceServer#connector_action #connector_action} => Types::SourceServerConnectorAction
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_source_server_replication_type({
    #     source_server_id: "SourceServerID", # required
    #     replication_type: "AGENT_BASED", # required, accepts AGENT_BASED, SNAPSHOT_SHIPPING
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.is_archived #=> Boolean
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.launched_instance.ec2_instance_id #=> String
    #   resp.launched_instance.job_id #=> String
    #   resp.launched_instance.first_boot #=> String, one of "WAITING", "SUCCEEDED", "UNKNOWN", "STOPPED"
    #   resp.launched_instance.last_known_checks #=> Array
    #   resp.launched_instance.last_known_checks[0].type #=> String, one of "EC2", "FSx"
    #   resp.launched_instance.last_known_checks[0].name #=> String
    #   resp.launched_instance.last_known_checks[0].status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.launched_instance.last_known_checks[0].error #=> String
    #   resp.launched_instance.last_known_checks[0].checked_at #=> Time
    #   resp.launched_instance.last_known_fsx_checks_status #=> String, one of "PASSED", "FAILED", "PENDING"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "PENDING_SNAPSHOT_SHIPPING", "SHIPPING_SNAPSHOT"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER", "SETUP_FSX_PROXY"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER", "UNSUPPORTED_VM_CONFIGURATION", "LAST_SNAPSHOT_JOB_FAILED", "FAILED_TO_SETUP_FSX_PROXY", "FAILED_TO_CREATE_FSX_SNAPSHOT"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.last_snapshot_date_time #=> String
    #   resp.data_replication_info.replicator_id #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_test.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_test.initiated.job_id #=> String
    #   resp.life_cycle.last_test.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_test.finalized.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.initiated.job_id #=> String
    #   resp.life_cycle.last_cutover.reverted.api_call_date_time #=> String
    #   resp.life_cycle.last_cutover.finalized.api_call_date_time #=> String
    #   resp.life_cycle.state #=> String, one of "STOPPED", "NOT_READY", "READY_FOR_TEST", "TESTING", "READY_FOR_CUTOVER", "CUTTING_OVER", "CUTOVER", "DISCONNECTED", "DISCOVERED", "PENDING_INSTALLATION"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_properties.identification_hints.vm_path #=> String
    #   resp.source_properties.network_interfaces #=> Array
    #   resp.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_properties.disks #=> Array
    #   resp.source_properties.disks[0].device_name #=> String
    #   resp.source_properties.disks[0].bytes #=> Integer
    #   resp.source_properties.cpus #=> Array
    #   resp.source_properties.cpus[0].cores #=> Integer
    #   resp.source_properties.cpus[0].model_name #=> String
    #   resp.source_properties.ram_bytes #=> Integer
    #   resp.source_properties.os.full_string #=> String
    #   resp.replication_type #=> String, one of "AGENT_BASED", "SNAPSHOT_SHIPPING"
    #   resp.vcenter_client_id #=> String
    #   resp.application_id #=> String
    #   resp.user_provided_id #=> String
    #   resp.fqdn_for_action_framework #=> String
    #   resp.connector_action.credentials_secret_arn #=> String
    #   resp.connector_action.connector_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateSourceServerReplicationType AWS API Documentation
    #
    # @overload update_source_server_replication_type(params = {})
    # @param [Hash] params ({})
    def update_source_server_replication_type(params = {}, options = {})
      req = build_request(:update_source_server_replication_type, params)
      req.send_request(options)
    end

    # Update wave.
    #
    # @option params [required, String] :wave_id
    #   Wave ID.
    #
    # @option params [String] :name
    #   Wave name.
    #
    # @option params [String] :description
    #   Wave description.
    #
    # @option params [String] :account_id
    #   Account ID.
    #
    # @return [Types::Wave] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Wave#wave_id #wave_id} => String
    #   * {Types::Wave#arn #arn} => String
    #   * {Types::Wave#name #name} => String
    #   * {Types::Wave#description #description} => String
    #   * {Types::Wave#is_archived #is_archived} => Boolean
    #   * {Types::Wave#wave_aggregated_status #wave_aggregated_status} => Types::WaveAggregatedStatus
    #   * {Types::Wave#creation_date_time #creation_date_time} => String
    #   * {Types::Wave#last_modified_date_time #last_modified_date_time} => String
    #   * {Types::Wave#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_wave({
    #     wave_id: "WaveID", # required
    #     name: "WaveName",
    #     description: "WaveDescription",
    #     account_id: "AccountID",
    #   })
    #
    # @example Response structure
    #
    #   resp.wave_id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.is_archived #=> Boolean
    #   resp.wave_aggregated_status.last_update_date_time #=> String
    #   resp.wave_aggregated_status.replication_started_date_time #=> String
    #   resp.wave_aggregated_status.health_status #=> String, one of "HEALTHY", "LAGGING", "ERROR"
    #   resp.wave_aggregated_status.progress_status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETED"
    #   resp.wave_aggregated_status.total_applications #=> Integer
    #   resp.creation_date_time #=> String
    #   resp.last_modified_date_time #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateWave AWS API Documentation
    #
    # @overload update_wave(params = {})
    # @param [Hash] params ({})
    def update_wave(params = {}, options = {})
      req = build_request(:update_wave, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::Mgn')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-mgn'
      context[:gem_version] = '1.96.0'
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
