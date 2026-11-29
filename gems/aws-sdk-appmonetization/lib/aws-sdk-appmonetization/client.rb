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

module Aws::AppMonetization
  # An API client for AppMonetization.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::AppMonetization::Client.new(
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

    @identifier = :appmonetization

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
    add_plugin(Aws::AppMonetization::Plugins::Endpoints)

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
    #   @option options [Aws::AppMonetization::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::AppMonetization::EndpointParameters`.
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

    # Archives a metric, removing its definition from the app's draft
    # configuration. The removal takes effect on the next call to
    # PublishDraft. Already-recorded usage events and usage history are
    # retained; archiving only stops the metric from aggregating further
    # usage. Any plan quota or usage pack keyed to the metric is removed
    # with it. If the metric was published, its metric ID and display name
    # are permanently retired and cannot be reused.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :metric_id
    #   The ID of the metric to archive.
    #
    # @return [Types::ArchiveMetricResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ArchiveMetricResponse#app_id #app_id} => String
    #   * {Types::ArchiveMetricResponse#metric_id #metric_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.archive_metric({
    #     app_id: "AppId", # required
    #     metric_id: "MetricId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_id #=> String
    #   resp.metric_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ArchiveMetric AWS API Documentation
    #
    # @overload archive_metric(params = {})
    # @param [Hash] params ({})
    def archive_metric(params = {}, options = {})
      req = build_request(:archive_metric, params)
      req.send_request(options)
    end

    # Archives a plan, removing it from the app's draft configuration so
    # that it can no longer be subscribed to. The removal takes effect on
    # the next call to PublishDraft. Existing subscriptions to the plan are
    # unaffected, and the plan's display name is freed for reuse. The
    # plan's included quotas are removed with it.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :plan_id
    #   The identifier of the plan. We generate this value when you create the
    #   plan. It is unique within the app and is never reused. Treat it as
    #   opaque.
    #
    # @return [Types::ArchivePlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ArchivePlanResponse#app_id #app_id} => String
    #   * {Types::ArchivePlanResponse#plan_id #plan_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.archive_plan({
    #     app_id: "AppId", # required
    #     plan_id: "PlanId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_id #=> String
    #   resp.plan_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ArchivePlan AWS API Documentation
    #
    # @overload archive_plan(params = {})
    # @param [Hash] params ({})
    def archive_plan(params = {}, options = {})
      req = build_request(:archive_plan, params)
      req.send_request(options)
    end

    # Cancels a user's subscription at the end of the current billing
    # period.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :effective_at
    #   The subscription's current effective time, as returned by
    #   GetSubscription, used as an optimistic-concurrency check. If
    #   GetSubscription returns a pending change, pass
    #   `pendingChange.effectiveAt`; otherwise pass
    #   `subscription.effectiveAt`. This value does not choose when the
    #   cancellation takes effect: a new cancellation takes effect at the end
    #   of the current billing period, returned as `cancellationEffectiveAt`.
    #   If the subscription's effective time has changed since you read it
    #   (for example, because another plan change was made), the value no
    #   longer matches and the request fails with ConflictException; call
    #   GetSubscription again and retry with the new value. If the
    #   subscription is already cancelled or a cancellation is already
    #   scheduled, the request returns its current state and does not compare
    #   this value.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::CancelSubscriptionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelSubscriptionResponse#subscription #subscription} => Types::Subscription
    #   * {Types::CancelSubscriptionResponse#cancellation_effective_at #cancellation_effective_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_subscription({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     effective_at: Time.now, # required
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.subscription.app_id #=> String
    #   resp.subscription.user_id #=> String
    #   resp.subscription.plan_id #=> String
    #   resp.subscription.effective_at #=> Time
    #   resp.subscription.billing_anchor_date #=> Time
    #   resp.subscription.billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.cancellation_effective_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CancelSubscription AWS API Documentation
    #
    # @overload cancel_subscription(params = {})
    # @param [Hash] params ({})
    def cancel_subscription(params = {}, options = {})
      req = build_request(:cancel_subscription, params)
      req.send_request(options)
    end

    # Creates an app. AWS App Monetization assigns a unique app identifier.
    # This operation is idempotent: a repeated request with the same
    # clientToken returns the app created by the original request.
    #
    # @option params [required, String] :name
    #   A human-readable display name for the app.
    #
    # @option params [String] :description
    #   A longer description of what the app does.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request, but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   Optional tags to add to the app when it is created. To add tags when
    #   you create the app, you must also have permission for
    #   appmonetization:TagResource.
    #
    # @option params [Types::CostTrackingConfiguration] :cost_tracking
    #   Optional cost-tracking configuration: the IAM role AWS App
    #   Monetization uses to track this app's AWS costs. To pass a role, you
    #   must have permission for iam:PassRole on it.
    #
    # @return [Types::CreateAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAppResponse#app #app} => Types::App
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_app({
    #     name: "AppName", # required
    #     description: "AppDescription",
    #     client_token: "ClientToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     cost_tracking: {
    #       role_arn: "CostTrackingRoleArn", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.app.app_id #=> String
    #   resp.app.name #=> String
    #   resp.app.description #=> String
    #   resp.app.status #=> String, one of "ACTIVE", "DELETED"
    #   resp.app.created_at #=> Time
    #   resp.app.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateApp AWS API Documentation
    #
    # @overload create_app(params = {})
    # @param [Hash] params ({})
    def create_app(params = {}, options = {})
      req = build_request(:create_app, params)
      req.send_request(options)
    end

    # Creates a hosted URL that an app owner uses to register payment and
    # tax details.
    #
    # @option params [required, String] :app_id
    #   The ID of the app being registered for payment.
    #
    # @option params [String] :legal_name
    #   Your registered legal name.
    #
    # @option params [Types::DeveloperAddress] :developer_address
    #   Your business address.
    #
    # @option params [String] :tax_registration_number
    #   Your tax registration number (for example, VAT, GST, or EIN).
    #
    # @option params [String] :business_type
    #   Whether the seller is an individual or a registered business.
    #
    # @option params [String] :email
    #   Your primary contact email for this registration, distinct from
    #   supportEmail (the address shown to customers). If you omit it, AWS App
    #   Monetization uses supportEmail.
    #
    # @option params [String] :support_email
    #   Your support email address, displayed in the invoice footer.
    #
    # @option params [String] :display_name
    #   Customer-facing name (doing-business-as) shown to buyers on invoices,
    #   distinct from legalName.
    #
    # @option params [String] :support_phone
    #   Customer-facing support phone number shown to buyers on invoices.
    #
    # @option params [String, StringIO, File] :invoice_logo
    #   Logo printed on the seller's invoices: raw PNG or JPEG bytes, up to
    #   100 KiB. The image type is detected from the bytes. Write-only: the
    #   logo is not returned by GetAppPaymentRegistration.
    #
    # @option params [Array<Types::TaxRegistration>] :tax_registrations
    #   The jurisdictions where the seller is registered to collect tax.
    #
    # @option params [required, String] :return_url
    #   The URL the seller's browser is redirected to after completing hosted
    #   registration.
    #
    # @option params [required, String] :refresh_url
    #   The URL the seller's browser is redirected to if the hosted
    #   registration session expires.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::CreateAppPaymentRegistrationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAppPaymentRegistrationResponse#registration_url #registration_url} => String
    #   * {Types::CreateAppPaymentRegistrationResponse#expires_at #expires_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_app_payment_registration({
    #     app_id: "AppId", # required
    #     legal_name: "LegalName",
    #     developer_address: {
    #       street1: "AddressLine", # required
    #       street2: "AddressLine",
    #       city: "AddressCity", # required
    #       state: "AddressState", # required
    #       postal_code: "PostalCode", # required
    #       country: "CountryCode", # required
    #     },
    #     tax_registration_number: "TaxRegistrationNumber",
    #     business_type: "INDIVIDUAL", # accepts INDIVIDUAL, REGISTERED_BUSINESS
    #     email: "Email",
    #     support_email: "Email",
    #     display_name: "SellerDisplayName",
    #     support_phone: "SupportPhone",
    #     invoice_logo: "data",
    #     tax_registrations: [
    #       {
    #         country_code: "CountryCode", # required
    #         state: "AddressState",
    #         collection_type: "TaxCollectionType", # required
    #         registration_type: "SALES_USE", # accepts SALES_USE, RETAIL_DELIVERY_FEE, VAT, VAT_OSS, VAT_IOSS, GST, FEDERAL_EIN, CPF, CNPJ, SST, TIN, NIP, NPWP, NCID
    #         registration_id: "TaxRegistrationId",
    #         locality: "TaxLocalityCode",
    #       },
    #     ],
    #     return_url: "Url", # required
    #     refresh_url: "Url", # required
    #     client_token: "ClientToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.registration_url #=> String
    #   resp.expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateAppPaymentRegistration AWS API Documentation
    #
    # @overload create_app_payment_registration(params = {})
    # @param [Hash] params ({})
    def create_app_payment_registration(params = {}, options = {})
      req = build_request(:create_app_payment_registration, params)
      req.send_request(options)
    end

    # Opens the AWS App Monetization hosted customer billing portal for a
    # user. This operation returns the billing portal URL that your
    # application redirects the user's browser to. No state is persisted.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the portal is for.
    #
    # @option params [required, String] :user_id
    #   The ID of the end user the portal is for. Do not include personally
    #   identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, String] :return_url
    #   A URL in your app. A plan checkout started from the portal doesn't
    #   redirect here: after payment, the buyer returns to the portal's My
    #   subscription page. Bound into the session and reused for every
    #   checkout the buyer launches from the portal.
    #
    # @option params [required, String] :refresh_url
    #   A URL in your app. A plan checkout started from the portal doesn't
    #   redirect here: if the buyer cancels, they return to the portal's
    #   plans page. Bound into the session alongside returnUrl.
    #
    # @option params [Integer] :session_duration_seconds
    #   The lifetime of the hosted session, in seconds, counted from this
    #   call. Omit to use the service default. It does not set how long
    #   billingPortalUrl works; see expiresAt.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::CreateBillingPortalSessionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateBillingPortalSessionResponse#billing_portal_url #billing_portal_url} => String
    #   * {Types::CreateBillingPortalSessionResponse#session_token #session_token} => String
    #   * {Types::CreateBillingPortalSessionResponse#expires_at #expires_at} => Time
    #   * {Types::CreateBillingPortalSessionResponse#manage_token #manage_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_billing_portal_session({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     return_url: "Url", # required
    #     refresh_url: "Url", # required
    #     session_duration_seconds: 1,
    #     client_token: "ClientToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.billing_portal_url #=> String
    #   resp.session_token #=> String
    #   resp.expires_at #=> Time
    #   resp.manage_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateBillingPortalSession AWS API Documentation
    #
    # @overload create_billing_portal_session(params = {})
    # @param [Hash] params ({})
    def create_billing_portal_session(params = {}, options = {})
      req = build_request(:create_billing_portal_session, params)
      req.send_request(options)
    end

    # Creates a usage metric definition for an app. A metric beyond the
    # Metrics per app quota is refused with ServiceQuotaExceededException.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the metric belongs to.
    #
    # @option params [required, String] :name
    #   A human-readable display name for the metric (for example, `Riddles
    #   Solved`).
    #
    # @option params [required, String] :description
    #   A description of what the metric measures.
    #
    # @option params [required, String] :event_type
    #   The event type this metric aggregates. Must match the eventType sent
    #   on PutEvent.
    #
    # @option params [required, String] :unit_name
    #   The unit of measure for the metric (for example, "requests" or
    #   "tokens").
    #
    # @option params [required, Types::MetricDefinition] :definition
    #   The aggregation definition: filters, aggregation function, grouping,
    #   and period.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   Optional tags to add to the metric when it is created. Tagging on
    #   create also requires permission for appmonetization:TagResource.
    #
    # @return [Types::CreateMetricResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateMetricResponse#metric #metric} => Types::Metric
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_metric({
    #     app_id: "AppId", # required
    #     name: "MetricDisplayName", # required
    #     description: "MetricDescription", # required
    #     event_type: "SourceEventType", # required
    #     unit_name: "UnitName", # required
    #     definition: { # required
    #       filters: [ # required
    #         {
    #           field: "IdentifierField", # required
    #           operator: "EQUALS", # required, accepts EQUALS, NOT_EQUALS, IN, NOT_IN
    #           values: ["FilterValueListMemberString"], # required
    #         },
    #       ],
    #       function: "SUM", # required, accepts SUM, COUNT, MAX
    #       function_field: "IdentifierField",
    #       group_by: ["IdentifierField"], # required
    #       period: "MONTHLY", # required, accepts MONTHLY
    #     },
    #     client_token: "ClientToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.metric.app_id #=> String
    #   resp.metric.metric_id #=> String
    #   resp.metric.name #=> String
    #   resp.metric.description #=> String
    #   resp.metric.event_type #=> String
    #   resp.metric.unit_name #=> String
    #   resp.metric.definition.filters #=> Array
    #   resp.metric.definition.filters[0].field #=> String
    #   resp.metric.definition.filters[0].operator #=> String, one of "EQUALS", "NOT_EQUALS", "IN", "NOT_IN"
    #   resp.metric.definition.filters[0].values #=> Array
    #   resp.metric.definition.filters[0].values[0] #=> String
    #   resp.metric.definition.function #=> String, one of "SUM", "COUNT", "MAX"
    #   resp.metric.definition.function_field #=> String
    #   resp.metric.definition.group_by #=> Array
    #   resp.metric.definition.group_by[0] #=> String
    #   resp.metric.definition.period #=> String, one of "MONTHLY"
    #   resp.metric.arn #=> String
    #   resp.metric.stage #=> String, one of "DRAFT", "PUBLISHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateMetric AWS API Documentation
    #
    # @overload create_metric(params = {})
    # @param [Hash] params ({})
    def create_metric(params = {}, options = {})
      req = build_request(:create_metric, params)
      req.send_request(options)
    end

    # Creates a checkout session for a one-time purchase of usage packs or
    # add-ons against the user's current subscription, or against the app
    # when the user has no subscription. A one-time purchase always requires
    # payment, so the response returns a checkout URL and a checkout session
    # identifier. To subscribe a user to a plan or change the user's plan,
    # use CreateSubscriptionCheckoutSession.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the purchase is for.
    #
    # @option params [required, String] :user_id
    #   The ID of the end user making the purchase. Do not include personally
    #   identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, Array<Types::CheckoutItem>] :items
    #   The purchasables to buy. Each line is a usage pack or add-on and the
    #   number of units to buy.
    #
    # @option params [required, String] :return_url
    #   The URL the buyer's browser is sent to after they complete payment at
    #   checkout (the checkout page's success-redirect target). A one-time
    #   purchase always requires payment, so there is no cancel-redirect field
    #   on this operation.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::CreateOneTimeCheckoutSessionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateOneTimeCheckoutSessionResponse#checkout_url #checkout_url} => String
    #   * {Types::CreateOneTimeCheckoutSessionResponse#expires_at #expires_at} => Time
    #   * {Types::CreateOneTimeCheckoutSessionResponse#checkout_session_id #checkout_session_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_one_time_checkout_session({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     items: [ # required
    #       {
    #         one_time_price_id: "OneTimePriceId", # required
    #         quantity: 1,
    #       },
    #     ],
    #     return_url: "Url", # required
    #     client_token: "ClientToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.checkout_url #=> String
    #   resp.expires_at #=> Time
    #   resp.checkout_session_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateOneTimeCheckoutSession AWS API Documentation
    #
    # @overload create_one_time_checkout_session(params = {})
    # @param [Hash] params ({})
    def create_one_time_checkout_session(params = {}, options = {})
      req = build_request(:create_one_time_checkout_session, params)
      req.send_request(options)
    end

    # Creates a one-time price for an app. The one-time price exists on the
    # draft (DRAFT) offering until published.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the one-time price belongs to.
    #
    # @option params [required, Types::OneTimePriceDefinition] :definition
    #   The definition of the one-time price to create, including its display
    #   name, price, metric, and credited capacity.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   Optional tags to add to the one-time price when it is created. Tagging
    #   on create also requires permission for appmonetization:TagResource.
    #
    # @return [Types::CreateOneTimePriceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateOneTimePriceResponse#one_time_price #one_time_price} => Types::OneTimePrice
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_one_time_price({
    #     app_id: "AppId", # required
    #     definition: { # required
    #       name: "DisplayName", # required
    #       price: { # required
    #         currency_code: "CurrencyCode", # required
    #         amount: "PriceAmount", # required
    #       },
    #       metric_id: "MetricId", # required
    #       capacity: 1, # required
    #     },
    #     client_token: "ClientToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.one_time_price.arn #=> String
    #   resp.one_time_price.app_id #=> String
    #   resp.one_time_price.one_time_price_id #=> String
    #   resp.one_time_price.definition.name #=> String
    #   resp.one_time_price.definition.price.currency_code #=> String
    #   resp.one_time_price.definition.price.amount #=> String
    #   resp.one_time_price.definition.metric_id #=> String
    #   resp.one_time_price.definition.capacity #=> Integer
    #   resp.one_time_price.stage #=> String, one of "DRAFT", "PUBLISHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateOneTimePrice AWS API Documentation
    #
    # @overload create_one_time_price(params = {})
    # @param [Hash] params ({})
    def create_one_time_price(params = {}, options = {})
      req = build_request(:create_one_time_price, params)
      req.send_request(options)
    end

    # Creates a pricing plan for an app. The plan's identifier is not
    # supplied in the request; AWS App Monetization mints a server-generated
    # planId and returns it on the created plan. The new plan exists on the
    # draft (DRAFT) offering until it is published with PublishDraft.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the plan belongs to.
    #
    # @option params [required, Types::PlanDefinition] :definition
    #   The pricing and packaging definition for the plan. The plan's
    #   identifier is not supplied here: CreatePlan mints a server-generated
    #   planId and returns it on the created plan.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   Optional tags to add to the plan when it is created. Tagging on create
    #   also requires permission for appmonetization:TagResource.
    #
    # @return [Types::CreatePlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePlanResponse#plan #plan} => Types::Plan
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_plan({
    #     app_id: "AppId", # required
    #     definition: { # required
    #       name: "DisplayName", # required
    #       description: "Description",
    #       billing_cycle: "MONTHLY", # required, accepts MONTHLY, ANNUAL, ONE_TIME
    #       subscription_price: { # required
    #         currency_code: "CurrencyCode", # required
    #         amount: "PriceAmount", # required
    #       },
    #       included_quotas: {
    #         "MetricId" => {
    #           flat: {
    #             included_quantity: 1, # required
    #             overage_policy: "NO_OVERAGE_THROTTLE", # accepts NO_OVERAGE_THROTTLE, APPLY_FIXED_OVERAGE, APPLY_TIERED_OVERAGE
    #             overage_price: {
    #               currency_code: "CurrencyCode", # required
    #               amount: "PriceAmount", # required
    #             },
    #             tiered_overage: {
    #               semantics: "GRADUATED", # required, accepts GRADUATED, VOLUME
    #               tiers: [ # required
    #                 {
    #                   first_unit: 1, # required
    #                   last_unit: 1,
    #                   unit_price: { # required
    #                     currency_code: "CurrencyCode", # required
    #                     amount: "PriceAmount", # required
    #                   },
    #                 },
    #               ],
    #             },
    #             max_quantity: 1,
    #           },
    #           tiered: {
    #             included_quantity: 1, # required
    #             tiered_price: { # required
    #               semantics: "GRADUATED", # required, accepts GRADUATED, VOLUME
    #               tiers: [ # required
    #                 {
    #                   first_unit: 1, # required
    #                   last_unit: 1,
    #                   unit_price: { # required
    #                     currency_code: "CurrencyCode", # required
    #                     amount: "PriceAmount", # required
    #                   },
    #                 },
    #               ],
    #             },
    #             max_quantity: 1,
    #           },
    #         },
    #       },
    #       tax_code: "ProductTaxCode",
    #       payment_failure_policy: {
    #         retry_attempts: 1,
    #         retry_window_days: 1,
    #         downgrade_to_plan_id: "PlanId",
    #       },
    #     },
    #     client_token: "ClientToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.plan.app_id #=> String
    #   resp.plan.plan_id #=> String
    #   resp.plan.definition.name #=> String
    #   resp.plan.definition.description #=> String
    #   resp.plan.definition.billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.plan.definition.subscription_price.currency_code #=> String
    #   resp.plan.definition.subscription_price.amount #=> String
    #   resp.plan.definition.included_quotas #=> Hash
    #   resp.plan.definition.included_quotas["MetricId"].flat.included_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_policy #=> String, one of "NO_OVERAGE_THROTTLE", "APPLY_FIXED_OVERAGE", "APPLY_TIERED_OVERAGE"
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers #=> Array
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].first_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].last_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.max_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.included_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers #=> Array
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].first_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].last_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].tiered.max_quantity #=> Integer
    #   resp.plan.definition.tax_code #=> String
    #   resp.plan.definition.payment_failure_policy.retry_attempts #=> Integer
    #   resp.plan.definition.payment_failure_policy.retry_window_days #=> Integer
    #   resp.plan.definition.payment_failure_policy.downgrade_to_plan_id #=> String
    #   resp.plan.stage #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.plan.created_at #=> Time
    #   resp.plan.updated_at #=> Time
    #   resp.plan.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreatePlan AWS API Documentation
    #
    # @overload create_plan(params = {})
    # @param [Hash] params ({})
    def create_plan(params = {}, options = {})
      req = build_request(:create_plan, params)
      req.send_request(options)
    end

    # Subscribes a user to a plan or changes the user's current plan. The
    # response returns exactly one outcome: payment is required (a checkout
    # URL is returned), payment is not required (an effective date is
    # returned), or, when no plan identifier is provided, plan selection is
    # required (the hosted pricing page URL is returned). To make a one-time
    # purchase of usage packs or add-ons, use CreateOneTimeCheckoutSession.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the subscription is for.
    #
    # @option params [required, String] :user_id
    #   The ID of the end user being subscribed. Do not include personally
    #   identifiable or otherwise sensitive data in this value.
    #
    # @option params [String] :plan_id
    #   The plan to subscribe to or change to. Absent to open the hosted
    #   pricing page for the buyer to choose; the response then carries
    #   planSelectionRequired.pricingUrl.
    #
    # @option params [required, String] :return_url
    #   The URL the buyer's browser is sent to after they complete payment at
    #   checkout. If the buyer is sent to a hosted checkout page, this is that
    #   page's success-redirect target. If you omit `planId`, the buyer
    #   chooses a plan on a hosted pricing page. After that checkout, the
    #   buyer returns to the hosted pages, not to this URL.
    #
    # @option params [required, String] :refresh_url
    #   The URL the buyer's browser is sent to if they cancel or abandon the
    #   hosted checkout page without completing payment (the checkout page's
    #   cancel-redirect target). Point it at a page where the buyer can retry.
    #   If you omit `planId`, the buyer chooses a plan on a hosted pricing
    #   page. After that checkout, the buyer returns to the hosted pages, not
    #   to this URL.
    #
    # @option params [Integer] :session_duration_seconds
    #   The lifetime of the hosted session, in seconds, counted from this
    #   call. Omit to use the service default. It does not set how long
    #   pricingUrl works; see expiresAt.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::CreateSubscriptionCheckoutSessionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSubscriptionCheckoutSessionResponse#outcome #outcome} => Types::CheckoutOutcome
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_subscription_checkout_session({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     plan_id: "PlanId",
    #     return_url: "Url", # required
    #     refresh_url: "Url", # required
    #     session_duration_seconds: 1,
    #     client_token: "ClientToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.outcome.payment_required.checkout_url #=> String
    #   resp.outcome.payment_required.expires_at #=> Time
    #   resp.outcome.payment_not_required.effective_at #=> Time
    #   resp.outcome.plan_selection_required.pricing_url #=> String
    #   resp.outcome.plan_selection_required.session_token #=> String
    #   resp.outcome.plan_selection_required.expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateSubscriptionCheckoutSession AWS API Documentation
    #
    # @overload create_subscription_checkout_session(params = {})
    # @param [Hash] params ({})
    def create_subscription_checkout_session(params = {}, options = {})
      req = build_request(:create_subscription_checkout_session, params)
      req.send_request(options)
    end

    # Deletes an app. If the app's published offering still has plans or
    # metrics, the request fails with a `ConflictException`. Deleting an app
    # that no longer exists returns a `ResourceNotFoundException`.
    #
    # @option params [required, String] :app_id
    #   The ID of the app to delete. You can identify the app by either its ID
    #   or its Amazon Resource Name (ARN). If you provide both, they must
    #   refer to the same app.
    #
    # @option params [String] :identifier
    #   The Amazon Resource Name (ARN) of the app. You can identify the app by
    #   either its ID or its ARN. If you provide both, they must refer to the
    #   same app. A sandbox ARN names the app's sandbox; if you also send
    #   scope, the two must name the same environment.
    #
    # @option params [String] :scope
    #   The environment to act on: live or sandbox. Optional. You can name the
    #   environment with this member, with a sandbox resource ARN, or both; if
    #   you send both they must name the same environment, or the request is
    #   rejected.
    #
    # @return [Types::DeleteAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteAppResponse#app_id #app_id} => String
    #   * {Types::DeleteAppResponse#status #status} => String
    #   * {Types::DeleteAppResponse#arn #arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_app({
    #     app_id: "AppId", # required
    #     identifier: "ResourceArn",
    #     scope: "sandbox", # accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app_id #=> String
    #   resp.status #=> String, one of "ACTIVE", "DELETED"
    #   resp.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteApp AWS API Documentation
    #
    # @overload delete_app(params = {})
    # @param [Hash] params ({})
    def delete_app(params = {}, options = {})
      req = build_request(:delete_app, params)
      req.send_request(options)
    end

    # Deletes a one-time price from an app. This operation is idempotent.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the one-time price belongs to.
    #
    # @option params [required, String] :one_time_price_id
    #   The ID of the one-time price to delete.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_one_time_price({
    #     app_id: "AppId", # required
    #     one_time_price_id: "OneTimePriceId", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteOneTimePrice AWS API Documentation
    #
    # @overload delete_one_time_price(params = {})
    # @param [Hash] params ({})
    def delete_one_time_price(params = {}, options = {})
      req = build_request(:delete_one_time_price, params)
      req.send_request(options)
    end

    # Removes a third-party cost. This operation is idempotent: removing a
    # cost that is already absent still succeeds. A missing or unauthorized
    # parent app returns a ResourceNotFoundException.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :cost_id
    #   The ID of the cost to remove.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_third_party_cost({
    #     app_id: "AppId", # required
    #     cost_id: "ThirdPartyCostId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteThirdPartyCost AWS API Documentation
    #
    # @overload delete_third_party_cost(params = {})
    # @param [Hash] params ({})
    def delete_third_party_cost(params = {}, options = {})
      req = build_request(:delete_third_party_cost, params)
      req.send_request(options)
    end

    # Returns the details of an app.
    #
    # @option params [required, String] :app_id
    #   The ID of the app to read. You can identify the app by either its ID
    #   or its Amazon Resource Name (ARN). If you provide both, they must
    #   refer to the same app.
    #
    # @option params [String] :identifier
    #   The Amazon Resource Name (ARN) of the app. You can identify the app by
    #   either its ID or its ARN. If you provide both, they must refer to the
    #   same app. A sandbox ARN names the app's sandbox; if you also send
    #   scope, the two must name the same environment.
    #
    # @option params [String] :scope
    #   The environment to act on: live or sandbox. Optional. You can name the
    #   environment with this member, with a sandbox resource ARN, or both; if
    #   you send both they must name the same environment, or the request is
    #   rejected.
    #
    # @return [Types::GetAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAppResponse#app #app} => Types::App
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_app({
    #     app_id: "AppId", # required
    #     identifier: "ResourceArn",
    #     scope: "sandbox", # accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app.app_id #=> String
    #   resp.app.name #=> String
    #   resp.app.description #=> String
    #   resp.app.status #=> String, one of "ACTIVE", "DELETED"
    #   resp.app.created_at #=> Time
    #   resp.app.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetApp AWS API Documentation
    #
    # @overload get_app(params = {})
    # @param [Hash] params ({})
    def get_app(params = {}, options = {})
      req = build_request(:get_app, params)
      req.send_request(options)
    end

    # Returns infrastructure cost for an app, grouped by service (the
    # default), user, or time. To use this operation, you must also have
    # permission for ce:GetCostAndUsage on your primary billing view.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :started_at
    #   Start of the reporting window.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :ended_at
    #   End of the reporting window. Must be after startedAt, at most 720
    #   hours after it, and not in the future.
    #
    # @option params [required, String] :cost_type
    #   Specifies which cost data to return.
    #
    # @option params [String] :group_by
    #   The breakdown dimension. Defaults to SERVICE when omitted.
    #
    # @option params [Hash<String,Array>] :filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::GetAppInfraCostSummaryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAppInfraCostSummaryResponse#app_id #app_id} => String
    #   * {Types::GetAppInfraCostSummaryResponse#cost_type #cost_type} => String
    #   * {Types::GetAppInfraCostSummaryResponse#currency #currency} => String
    #   * {Types::GetAppInfraCostSummaryResponse#group_by #data.group_by} => String (This method conflicts with a method on Response, call it through the data member)
    #   * {Types::GetAppInfraCostSummaryResponse#total #total} => String
    #   * {Types::GetAppInfraCostSummaryResponse#groups #groups} => Array&lt;Types::CostGroup&gt;
    #   * {Types::GetAppInfraCostSummaryResponse#started_at #started_at} => Time
    #   * {Types::GetAppInfraCostSummaryResponse#ended_at #ended_at} => Time
    #   * {Types::GetAppInfraCostSummaryResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_app_infra_cost_summary({
    #     app_id: "AppId", # required
    #     started_at: Time.now, # required
    #     ended_at: Time.now, # required
    #     cost_type: "ESTIMATE", # required, accepts ESTIMATE, ACTUAL
    #     group_by: "SERVICE", # accepts SERVICE, USER, TIME
    #     filter_by: {
    #       "SERVICE" => ["FilterValue"],
    #     },
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app_id #=> String
    #   resp.cost_type #=> String, one of "ESTIMATE", "ACTUAL"
    #   resp.currency #=> String, one of "USD"
    #   resp.data.group_by #=> String, one of "SERVICE", "USER", "TIME"
    #   resp.total #=> String
    #   resp.groups #=> Array
    #   resp.groups[0].key #=> String
    #   resp.groups[0].cost #=> String
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppInfraCostSummary AWS API Documentation
    #
    # @overload get_app_infra_cost_summary(params = {})
    # @param [Hash] params ({})
    def get_app_infra_cost_summary(params = {}, options = {})
      req = build_request(:get_app_infra_cost_summary, params)
      req.send_request(options)
    end

    # Returns the current payment registration status and seller profile for
    # an app.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::GetAppPaymentRegistrationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAppPaymentRegistrationResponse#app_payment_registration #app_payment_registration} => Types::AppPaymentRegistration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_app_payment_registration({
    #     app_id: "AppId", # required
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app_payment_registration.app_id #=> String
    #   resp.app_payment_registration.status #=> String, one of "ACTIVE", "PENDING", "FAILED"
    #   resp.app_payment_registration.payment_registration_id #=> String
    #   resp.app_payment_registration.payment_registration_status #=> String, one of "ACTIVE", "PENDING", "FAILED"
    #   resp.app_payment_registration.additional_app_eligibility #=> String, one of "ELIGIBLE", "ONBOARDING_INCOMPLETE", "IDENTITY_PENDING", "REGISTRATION_FAILED"
    #   resp.app_payment_registration.legal_name #=> String
    #   resp.app_payment_registration.developer_address.street1 #=> String
    #   resp.app_payment_registration.developer_address.street2 #=> String
    #   resp.app_payment_registration.developer_address.city #=> String
    #   resp.app_payment_registration.developer_address.state #=> String
    #   resp.app_payment_registration.developer_address.postal_code #=> String
    #   resp.app_payment_registration.developer_address.country #=> String
    #   resp.app_payment_registration.tax_registration_number #=> String
    #   resp.app_payment_registration.business_type #=> String, one of "INDIVIDUAL", "REGISTERED_BUSINESS"
    #   resp.app_payment_registration.email #=> String
    #   resp.app_payment_registration.support_email #=> String
    #   resp.app_payment_registration.display_name #=> String
    #   resp.app_payment_registration.support_phone #=> String
    #   resp.app_payment_registration.tax_registrations #=> Array
    #   resp.app_payment_registration.tax_registrations[0].country_code #=> String
    #   resp.app_payment_registration.tax_registrations[0].state #=> String
    #   resp.app_payment_registration.tax_registrations[0].collection_type #=> String
    #   resp.app_payment_registration.tax_registrations[0].registration_type #=> String, one of "SALES_USE", "RETAIL_DELIVERY_FEE", "VAT", "VAT_OSS", "VAT_IOSS", "GST", "FEDERAL_EIN", "CPF", "CNPJ", "SST", "TIN", "NIP", "NPWP", "NCID"
    #   resp.app_payment_registration.tax_registrations[0].registration_id #=> String
    #   resp.app_payment_registration.tax_registrations[0].locality #=> String
    #   resp.app_payment_registration.created_at #=> Time
    #   resp.app_payment_registration.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppPaymentRegistration AWS API Documentation
    #
    # @overload get_app_payment_registration(params = {})
    # @param [Hash] params ({})
    def get_app_payment_registration(params = {}, options = {})
      req = build_request(:get_app_payment_registration, params)
      req.send_request(options)
    end

    # Returns billed revenue for an app for a billing period, grouped by
    # plan.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [String] :period
    #   The billing period, in "YYYY-MM" form. Defaults to the current month
    #   when omitted.
    #
    # @option params [String] :group_by
    #   The breakdown dimension. Defaults to PLAN when omitted.
    #
    # @option params [Hash<String,Array>] :filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::GetAppRevenueSummaryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAppRevenueSummaryResponse#app_id #app_id} => String
    #   * {Types::GetAppRevenueSummaryResponse#period #period} => String
    #   * {Types::GetAppRevenueSummaryResponse#currency #currency} => String
    #   * {Types::GetAppRevenueSummaryResponse#group_by #data.group_by} => String (This method conflicts with a method on Response, call it through the data member)
    #   * {Types::GetAppRevenueSummaryResponse#total_revenue #total_revenue} => String
    #   * {Types::GetAppRevenueSummaryResponse#subscription_revenue #subscription_revenue} => String
    #   * {Types::GetAppRevenueSummaryResponse#usage_revenue #usage_revenue} => String
    #   * {Types::GetAppRevenueSummaryResponse#groups #groups} => Array&lt;Types::RevenueGroup&gt;
    #   * {Types::GetAppRevenueSummaryResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_app_revenue_summary({
    #     app_id: "AppId", # required
    #     period: "BillingPeriod",
    #     group_by: "PLAN", # accepts PLAN
    #     filter_by: {
    #       "PLAN" => ["FilterValue"],
    #     },
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app_id #=> String
    #   resp.period #=> String
    #   resp.currency #=> String, one of "USD"
    #   resp.data.group_by #=> String, one of "PLAN"
    #   resp.total_revenue #=> String
    #   resp.subscription_revenue #=> String
    #   resp.usage_revenue #=> String
    #   resp.groups #=> Array
    #   resp.groups[0].key #=> String
    #   resp.groups[0].users #=> Integer
    #   resp.groups[0].subscription_revenue #=> String
    #   resp.groups[0].usage_revenue #=> String
    #   resp.groups[0].total_revenue #=> String
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppRevenueSummary AWS API Documentation
    #
    # @overload get_app_revenue_summary(params = {})
    # @param [Hash] params ({})
    def get_app_revenue_summary(params = {}, options = {})
      req = build_request(:get_app_revenue_summary, params)
      req.send_request(options)
    end

    # Returns subscription counts for an app, grouped by status (the
    # default) or by plan. The summary contains no subscriber personally
    # identifiable information.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [String] :group_by
    #   The breakdown dimension. Defaults to STATUS when omitted.
    #
    # @option params [Hash<String,Array>] :filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::GetAppSubscriptionSummaryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAppSubscriptionSummaryResponse#app_id #app_id} => String
    #   * {Types::GetAppSubscriptionSummaryResponse#group_by #data.group_by} => String (This method conflicts with a method on Response, call it through the data member)
    #   * {Types::GetAppSubscriptionSummaryResponse#total_subscribers #total_subscribers} => Integer
    #   * {Types::GetAppSubscriptionSummaryResponse#groups #groups} => Array&lt;Types::SubscriptionGroup&gt;
    #   * {Types::GetAppSubscriptionSummaryResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_app_subscription_summary({
    #     app_id: "AppId", # required
    #     group_by: "STATUS", # accepts STATUS, PLAN
    #     filter_by: {
    #       "STATUS" => ["FilterValue"],
    #     },
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app_id #=> String
    #   resp.data.group_by #=> String, one of "STATUS", "PLAN"
    #   resp.total_subscribers #=> Integer
    #   resp.groups #=> Array
    #   resp.groups[0].key #=> String
    #   resp.groups[0].count #=> Integer
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppSubscriptionSummary AWS API Documentation
    #
    # @overload get_app_subscription_summary(params = {})
    # @param [Hash] params ({})
    def get_app_subscription_summary(params = {}, options = {})
      req = build_request(:get_app_subscription_summary, params)
      req.send_request(options)
    end

    # Returns usage for an app, grouped by metric (the default), user, or
    # time.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :started_at
    #   Start of the reporting window.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :ended_at
    #   End of the reporting window. Must be after startedAt, at most 720
    #   hours after it, and not in the future.
    #
    # @option params [String] :group_by
    #   The breakdown dimension. Defaults to METRIC when omitted.
    #
    # @option params [Hash<String,Array>] :filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::GetAppUsageSummaryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAppUsageSummaryResponse#app_id #app_id} => String
    #   * {Types::GetAppUsageSummaryResponse#group_by #data.group_by} => String (This method conflicts with a method on Response, call it through the data member)
    #   * {Types::GetAppUsageSummaryResponse#total_events #total_events} => Integer
    #   * {Types::GetAppUsageSummaryResponse#groups #groups} => Array&lt;Types::UsageGroup&gt;
    #   * {Types::GetAppUsageSummaryResponse#started_at #started_at} => Time
    #   * {Types::GetAppUsageSummaryResponse#ended_at #ended_at} => Time
    #   * {Types::GetAppUsageSummaryResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_app_usage_summary({
    #     app_id: "AppId", # required
    #     started_at: Time.now, # required
    #     ended_at: Time.now, # required
    #     group_by: "METRIC", # accepts METRIC, USER, TIME
    #     filter_by: {
    #       "METRIC" => ["FilterValue"],
    #     },
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app_id #=> String
    #   resp.data.group_by #=> String, one of "METRIC", "USER", "TIME"
    #   resp.total_events #=> Integer
    #   resp.groups #=> Array
    #   resp.groups[0].key #=> String
    #   resp.groups[0].metric_name #=> String
    #   resp.groups[0].usage #=> Integer
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppUsageSummary AWS API Documentation
    #
    # @overload get_app_usage_summary(params = {})
    # @param [Hash] params ({})
    def get_app_usage_summary(params = {}, options = {})
      req = build_request(:get_app_usage_summary, params)
      req.send_request(options)
    end

    # Returns an entitlement decision for a user action, indicating whether
    # the action is allowed and why. It takes the pending event's quantity
    # and properties so the check sizes the decision per metric the way
    # PutEvent counts the event: it applies each metric's filter to the
    # properties, counts 1 for a COUNT metric, and reads the summed or maxed
    # field value for a SUM or MAX metric. The decision is DENY when usage
    # already reached the limit, or when folding this event in would push it
    # past (a SUM or COUNT metric adds the increment to current usage, a MAX
    # metric takes the larger of the two). Send the same eventType, quantity
    # and properties you will send on the event: the check applies the rules
    # PutEvent applies to that event. A SUM or MAX metric that reads a
    # property rejects the check with a ValidationException when the
    # property is missing or not a plain decimal, including when properties
    # are omitted or sent as \{}; a metric filter matches only properties
    # that are present, so a filtered metric is skipped for an event with no
    # properties, as PutEvent skips it. It is idempotent, and it may create
    # the user's default-plan subscription on first use.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, String] :event_type
    #   The type of action the user is attempting, used to determine the
    #   applicable plan capability and quota. Use the same event type you will
    #   send on the event.
    #
    # @option params [required, String] :scope
    #   The environment of the app that this operation applies to. Specify
    #   live to use the live app, or sandbox to use the app's isolated test
    #   environment.
    #
    # @option params [required, String] :quantity
    #   The number of units the pending action will consume, as a non-negative
    #   decimal string (the same Quantity shape PutEvent uses). Send the real
    #   amount if known, otherwise your best upper estimate (for example a
    #   request's max tokens). Used when a metric counts events or sums or
    #   maxes the event quantity itself. The decision is DENY when usage
    #   already reached the limit, or when folding this event in would push it
    #   past (SUM and COUNT add the increment; MAX takes the larger of current
    #   usage and the increment).
    #
    # @option params [Hash<String,String>] :properties
    #   The same event properties you will send on the event. Each metric's
    #   filter is applied to them, and a summed or maxed field value is read
    #   from them. Omit them or send \{} when the event has none; a metric
    #   that sums or maxes a property then rejects the check, as PutEvent
    #   rejects the event. Do not include personally identifiable or otherwise
    #   sensitive data in these values.
    #
    # @return [Types::GetEntitlementDecisionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEntitlementDecisionResponse#decision #decision} => String
    #   * {Types::GetEntitlementDecisionResponse#reason #reason} => Types::EntitlementReason
    #   * {Types::GetEntitlementDecisionResponse#plan_id #plan_id} => String
    #   * {Types::GetEntitlementDecisionResponse#metrics #metrics} => Array&lt;Types::EntitlementMetricStatus&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_entitlement_decision({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     event_type: "SourceEventType", # required
    #     scope: "sandbox", # required, accepts sandbox, live
    #     quantity: "Quantity", # required
    #     properties: {
    #       "PropertyKey" => "PropertyValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.decision #=> String, one of "ALLOW", "DENY"
    #   resp.reason.category #=> String, one of "CAPABILITY", "USAGE", "SYSTEM"
    #   resp.reason.code #=> String, one of "ALLOWED", "WITHIN_QUOTA", "NO_QUOTA_RESTRICTION", "OVERAGE_ACCRUING", "SERVICE_DEGRADED", "PAYMENT_PAST_DUE", "COVERED_BY_PURCHASED_UNITS", "NO_SUBSCRIPTION", "SUBSCRIPTION_INACTIVE", "CAPABILITY_NOT_INCLUDED", "QUOTA_EXCEEDED", "SUBSCRIPTION_SUSPENDED", "OUT_OF_UNITS"
    #   resp.plan_id #=> String
    #   resp.metrics #=> Array
    #   resp.metrics[0].metric_id #=> String
    #   resp.metrics[0].used_quantity #=> Integer
    #   resp.metrics[0].included_quantity #=> Integer
    #   resp.metrics[0].remaining_quantity #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetEntitlementDecision AWS API Documentation
    #
    # @overload get_entitlement_decision(params = {})
    # @param [Hash] params ({})
    def get_entitlement_decision(params = {}, options = {})
      req = build_request(:get_entitlement_decision, params)
      req.send_request(options)
    end

    # Returns the details of a metric.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :metric_id
    #   The ID of the metric to retrieve.
    #
    # @option params [String] :stage
    #   The offering stage to read the metric from: DRAFT (the latest draft)
    #   or PUBLISHED (the offering customers see). Absent: PUBLISHED when
    #   scope=live, DRAFT when scope=sandbox.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft.
    #
    # @return [Types::GetMetricResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetMetricResponse#metric #metric} => Types::Metric
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_metric({
    #     app_id: "AppId", # required
    #     metric_id: "MetricId", # required
    #     stage: "DRAFT", # accepts DRAFT, PUBLISHED
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.metric.app_id #=> String
    #   resp.metric.metric_id #=> String
    #   resp.metric.name #=> String
    #   resp.metric.description #=> String
    #   resp.metric.event_type #=> String
    #   resp.metric.unit_name #=> String
    #   resp.metric.definition.filters #=> Array
    #   resp.metric.definition.filters[0].field #=> String
    #   resp.metric.definition.filters[0].operator #=> String, one of "EQUALS", "NOT_EQUALS", "IN", "NOT_IN"
    #   resp.metric.definition.filters[0].values #=> Array
    #   resp.metric.definition.filters[0].values[0] #=> String
    #   resp.metric.definition.function #=> String, one of "SUM", "COUNT", "MAX"
    #   resp.metric.definition.function_field #=> String
    #   resp.metric.definition.group_by #=> Array
    #   resp.metric.definition.group_by[0] #=> String
    #   resp.metric.definition.period #=> String, one of "MONTHLY"
    #   resp.metric.arn #=> String
    #   resp.metric.stage #=> String, one of "DRAFT", "PUBLISHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetMetric AWS API Documentation
    #
    # @overload get_metric(params = {})
    # @param [Hash] params ({})
    def get_metric(params = {}, options = {})
      req = build_request(:get_metric, params)
      req.send_request(options)
    end

    # Returns a user's raw per-metric usage over a caller-supplied window.
    # Usage is aggregated by event time with each metric's aggregation
    # function: summed or counted, or the largest value for a MAX metric, in
    # the environment the scope selects (the live app or its sandbox). It
    # returns usage only: it does not resolve the user's plan, apply quota,
    # or attribute usage to a plan. Combine it with GetSubscriptionHistory
    # to compute charges for each plan the user was on, or compare it
    # against a plan's allowance to make an entitlement decision.
    #
    # Usage is read at hour resolution: startedAt is floored to its hour and
    # endedAt is rounded up to the next hour boundary, so the window read
    # can be wider than the requested one.
    #
    # Paginated over the app's metric set: one page of per-metric usage per
    # call, continued with nextToken. The window is fixed across a
    # pagination sequence.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :user_id
    #   The end user whose usage is read. Do not include personally
    #   identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :started_at
    #   Inclusive start of the reporting window (half-open \[startedAt,
    #   endedAt)).
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :ended_at
    #   Exclusive end of the reporting window. Must be after startedAt; the
    #   window may span at most 744 hours (31 days, the longest monthly
    #   billing period). Must not be in the future beyond a small clock-skew
    #   allowance.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox. sandbox reads the app's
    #   isolated test environment. Usage is kept separately per environment.
    #
    # @option params [Integer] :max_results
    #   Maximum number of per-metric usage entries to return in this page
    #   (1-25, default 25).
    #
    # @option params [String] :next_token
    #   Opaque continuation token from a prior response. The window
    #   (startedAt/endedAt) must be unchanged across a pagination sequence.
    #
    # @return [Types::GetMetricUsageResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetMetricUsageResponse#usage #usage} => Array&lt;Types::MetricUsage&gt;
    #   * {Types::GetMetricUsageResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_metric_usage({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     started_at: Time.now, # required
    #     ended_at: Time.now, # required
    #     scope: "sandbox", # required, accepts sandbox, live
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.usage #=> Array
    #   resp.usage[0].metric_id #=> String
    #   resp.usage[0].quantity #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetMetricUsage AWS API Documentation
    #
    # @overload get_metric_usage(params = {})
    # @param [Hash] params ({})
    def get_metric_usage(params = {}, options = {})
      req = build_request(:get_metric_usage, params)
      req.send_request(options)
    end

    # Returns the details of a one-time price.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the one-time price belongs to.
    #
    # @option params [required, String] :one_time_price_id
    #   The ID of the one-time price to return.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering; sandbox reads the app's draft (what the sandbox runs).
    #
    # @return [Types::GetOneTimePriceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetOneTimePriceResponse#one_time_price #one_time_price} => Types::OneTimePrice
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_one_time_price({
    #     app_id: "AppId", # required
    #     one_time_price_id: "OneTimePriceId", # required
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.one_time_price.arn #=> String
    #   resp.one_time_price.app_id #=> String
    #   resp.one_time_price.one_time_price_id #=> String
    #   resp.one_time_price.definition.name #=> String
    #   resp.one_time_price.definition.price.currency_code #=> String
    #   resp.one_time_price.definition.price.amount #=> String
    #   resp.one_time_price.definition.metric_id #=> String
    #   resp.one_time_price.definition.capacity #=> Integer
    #   resp.one_time_price.stage #=> String, one of "DRAFT", "PUBLISHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetOneTimePrice AWS API Documentation
    #
    # @overload get_one_time_price(params = {})
    # @param [Hash] params ({})
    def get_one_time_price(params = {}, options = {})
      req = build_request(:get_one_time_price, params)
      req.send_request(options)
    end

    # Returns the details of a plan.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :plan_id
    #   The identifier of the plan. AWS App Monetization generates this value
    #   when you create the plan. It is unique within the app and is never
    #   reused. Treat it as opaque.
    #
    # @option params [String] :stage
    #   The offering stage to read the plan from: DRAFT (the latest draft) or
    #   PUBLISHED (the offering customers see). Absent: PUBLISHED when
    #   scope=live, DRAFT when scope=sandbox.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the sandbox
    #   runs).
    #
    # @return [Types::GetPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPlanResponse#plan #plan} => Types::Plan
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_plan({
    #     app_id: "AppId", # required
    #     plan_id: "PlanId", # required
    #     stage: "DRAFT", # accepts DRAFT, PUBLISHED
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.plan.app_id #=> String
    #   resp.plan.plan_id #=> String
    #   resp.plan.definition.name #=> String
    #   resp.plan.definition.description #=> String
    #   resp.plan.definition.billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.plan.definition.subscription_price.currency_code #=> String
    #   resp.plan.definition.subscription_price.amount #=> String
    #   resp.plan.definition.included_quotas #=> Hash
    #   resp.plan.definition.included_quotas["MetricId"].flat.included_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_policy #=> String, one of "NO_OVERAGE_THROTTLE", "APPLY_FIXED_OVERAGE", "APPLY_TIERED_OVERAGE"
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers #=> Array
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].first_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].last_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.max_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.included_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers #=> Array
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].first_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].last_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].tiered.max_quantity #=> Integer
    #   resp.plan.definition.tax_code #=> String
    #   resp.plan.definition.payment_failure_policy.retry_attempts #=> Integer
    #   resp.plan.definition.payment_failure_policy.retry_window_days #=> Integer
    #   resp.plan.definition.payment_failure_policy.downgrade_to_plan_id #=> String
    #   resp.plan.stage #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.plan.created_at #=> Time
    #   resp.plan.updated_at #=> Time
    #   resp.plan.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetPlan AWS API Documentation
    #
    # @overload get_plan(params = {})
    # @param [Hash] params ({})
    def get_plan(params = {}, options = {})
      req = build_request(:get_plan, params)
      req.send_request(options)
    end

    # Returns a recommended pricing model and plan set for an app,
    # calculated from the billable actions, costs, customer types,
    # alternatives and preferences in the request. Built to be called by an
    # agent working with the developer: most inputs are estimates the agent
    # gathers from the app's code and from the developer (who the users
    # are, what an action saves them, what it costs to serve), and each
    # optional member's documentation says what its absence means, so send
    # only the inputs you have a basis for. Stateless: nothing is stored, no
    # app is required, and repeating a request returns the same
    # recommendation unless the service has been updated in between. Every
    # response carries the rendered texts summary and details. Smallest call
    # (MEDIUM confidence):
    # \{"segment":"CONSUMER","appType":"DAILY\_WORKFLOW","actions":\[\{"unitCost":0.02,"typicalMonthlyUsage":30,"valuePerUse":0.40}\]}.
    #
    # @option params [String] :app_name
    #   Display name of the app, used in the rendered text. Absent: `your
    #   app`.
    #
    # @option params [required, String] :segment
    #   Who buys the app.
    #
    # @option params [required, String] :app_type
    #   Kind of app. It sets the service's usage and value benchmarks for
    #   this kind of app.
    #
    # @option params [String] :value_kind
    #   What kind of value the app gives its users. Absent: PRODUCTIVITY. An
    #   experiential app has no time or money value, so with EXPERIENTIAL each
    #   of `actions[].minutesSaved`, `actions[].moneySaved`,
    #   `actions[].valuePerUse`, `hourlyRate` and `valueShare` that is sent is
    #   rejected. With EXPERIENTIAL, no `planOptions.publishedPrice` and no
    #   comparables used, a CONSUMER app is valued at the typical monthly
    #   price of public apps of its `appType` (there is none for
    #   API\_WRAPPER), shown as an estimate. That estimate is not used when it
    #   is too close to a typical user's usage cost, so the estimate alone
    #   never makes the verdict NOT\_MONETIZABLE. The estimate exists only for
    #   CONSUMER: a PROSUMER or ENTERPRISE experiential app with no
    #   `planOptions.publishedPrice` and no usable comparables is priced from
    #   cost (verdict COST\_ONLY, or COST\_NOT\_CHECKED when costs are not
    #   checked: no `unitCost`, or `costs.source` NONE; confidence LOW).
    #
    # @option params [required, Array<Types::BillableAction>] :actions
    #   The things that your app charges for, each with its cost to serve,
    #   typical usage, and value to a customer. Names must be unique. Give a
    #   value basis (`minutesSaved`, `moneySaved` or `valuePerUse`, one per
    #   action) on every action or on none: when no action has a value basis
    #   and there is no experiential estimate (see `valueKind`), the price is
    #   based on cost (and comparables, if opted in, or
    #   `planOptions.publishedPrice`) and the confidence is LOW. Give
    #   `unitCost` on every action or on none.
    #
    # @option params [Float] :hourly_rate
    #   What one hour of a customer's time is worth, in USD: the hourly rate
    #   of the person whose time the app saves. Required when any action has
    #   `minutesSaved`. There is no default. It is used only with
    #   `actions[].minutesSaved`: sent when no action has `minutesSaved`, or
    #   with `valueKind` EXPERIENTIAL, it is rejected.
    #
    # @option params [Float] :value_share
    #   The most a typical customer would pay for the app, as a share of the
    #   time value it saves them (`minutesSaved` / 60 times `hourlyRate`).
    #   Above 1 when the minutes understate the value. The value of one use of
    #   an action with `minutesSaved` is `minutesSaved` / 60 times
    #   `hourlyRate` times the share; the share does not apply to `moneySaved`
    #   or `valuePerUse`. When an action's value is above 0, each outside
    #   option's `monthlyCost` is also weighed at this share (see
    #   `OutsideOption`). Absent: the service's benchmark share. For PROSUMER
    #   this value scales the service's benchmark share instead of replacing
    #   it. With usable comparables the recommended price uses the service's
    #   benchmark share for comparables instead, but this value still sets the
    #   price from the app's value alone, which the confidence and the texts
    #   compare with. Rejected unless an action's `minutesSaved`,
    #   `moneySaved` or `valuePerUse` is above 0 and, besides, an action has
    #   `minutesSaved` (0 counts) or an outside option's `monthlyCost` is
    #   above 0: otherwise it changes nothing (with no value above 0 there is
    #   no value estimate, and an outside option counts in full). Rejected
    #   with `valueKind` EXPERIENTIAL.
    #
    # @option params [Types::FeatureScores] :features
    #   How this app scores on the characteristics customers decide on, and
    #   how much each one matters. Required when a comparable or an outside
    #   option in `alternatives` is scored by `features`, and used only then:
    #   sent when no comparable and no outside option is scored by `features`,
    #   it is rejected. A comparable with `alternatives.comparablesOptIn`
    #   OPTED\_OUT is validated but not used, so `features` scored only
    #   against such comparables is validated with them and changes nothing.
    #   Absent: every comparable and outside option is scored by its
    #   `quality`.
    #
    # @option params [Types::CostInputs] :costs
    #   Cost inputs beyond each action's `unitCost`: where the costs came
    #   from, any costs that could not be priced, fixed monthly cost and
    #   target margins. Absent: `costs.source` is inferred from
    #   `actions[].unitCost`, and the costs count as complete but unconfirmed
    #   (see `costs.unknown`).
    #
    # @option params [Types::AlternativeInputs] :alternatives
    #   What customers could use instead of the app: comparable apps and what
    #   they do without any product. Absent: no comparables
    #   (`comparablesOptIn` OPTED\_OUT) and no outside options.
    #
    # @option params [Types::MarketInputs] :market
    #   Who the customers are, how many there are and, for a deployed app, how
    #   many pay today; and any checkout drop-off rates to use instead of the
    #   benchmarks. Absent: each member's default (see `MarketInputs`).
    #
    # @option params [Types::PlanOptions] :plan_options
    #   The pricing model and optional plans to consider, prices to evaluate,
    #   and the developer's own price (`publishedPrice`). Absent: each
    #   member's default (see `PlanOptions`); the service chooses the pricing
    #   model and plans.
    #
    # @option params [Types::RequestContext] :context
    #   Where the inputs came from, and notes on them. Changes no price, plan,
    #   verdict or confidence label: only how `summary` and `details` label
    #   and word the inputs. Absent: the rendered text uses default labels.
    #
    # @return [Types::GetPlanRecommendationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPlanRecommendationResponse#pricing_model #pricing_model} => String
    #   * {Types::GetPlanRecommendationResponse#recommended_price #recommended_price} => Types::Price
    #   * {Types::GetPlanRecommendationResponse#recommended_price_range #recommended_price_range} => Types::PriceRange
    #   * {Types::GetPlanRecommendationResponse#unit_prices #unit_prices} => Array&lt;Types::UnitPrice&gt;
    #   * {Types::GetPlanRecommendationResponse#plans #plans} => Array&lt;Types::RecommendedPlan&gt;
    #   * {Types::GetPlanRecommendationResponse#credit_packs #credit_packs} => Array&lt;Types::RecommendedCreditPack&gt;
    #   * {Types::GetPlanRecommendationResponse#verdict #verdict} => String
    #   * {Types::GetPlanRecommendationResponse#confidence #confidence} => String
    #   * {Types::GetPlanRecommendationResponse#confidence_reason #confidence_reason} => String
    #   * {Types::GetPlanRecommendationResponse#basis #basis} => String
    #   * {Types::GetPlanRecommendationResponse#costs #costs} => Types::CostOutcome
    #   * {Types::GetPlanRecommendationResponse#alternatives #alternatives} => Types::AlternativesOutcome
    #   * {Types::GetPlanRecommendationResponse#plan_options #plan_options} => Types::PlanOptionsOutcome
    #   * {Types::GetPlanRecommendationResponse#analysis #analysis} => Types::PricingAnalysis
    #   * {Types::GetPlanRecommendationResponse#recommendation_version #recommendation_version} => String
    #   * {Types::GetPlanRecommendationResponse#summary #summary} => String
    #   * {Types::GetPlanRecommendationResponse#details #details} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_plan_recommendation({
    #     app_name: "PlanRecommendationAppName",
    #     segment: "CONSUMER", # required, accepts CONSUMER, PROSUMER, ENTERPRISE
    #     app_type: "INFRASTRUCTURE", # required, accepts INFRASTRUCTURE, DAILY_WORKFLOW, PERIODIC_WORKFLOW, POINT_UTILITY, CREATIVE, API_WRAPPER
    #     value_kind: "PRODUCTIVITY", # accepts PRODUCTIVITY, EXPERIENTIAL
    #     actions: [ # required
    #       {
    #         name: "ActionName",
    #         unit: "BillableUnit",
    #         unit_cost: 1.0,
    #         typical_monthly_usage: 1.0, # required
    #         minutes_saved: 1.0,
    #         money_saved: 1.0,
    #         value_per_use: 1.0,
    #       },
    #     ],
    #     hourly_rate: 1.0,
    #     value_share: 1.0,
    #     features: {
    #       app_scores: { # required
    #         "FeatureName" => 1.0,
    #       },
    #       weights: {
    #         "FeatureName" => 1.0,
    #       },
    #     },
    #     costs: {
    #       source: "ACTUALS", # accepts ACTUALS, LIVE, ESTIMATE, NONE
    #       unknown: ["UnknownCostName"],
    #       fixed_monthly_cost: 1.0,
    #       margins: [1.0],
    #     },
    #     alternatives: {
    #       comparables_opt_in: "OPTED_IN", # accepts OPTED_IN, OPTED_OUT
    #       comparables: [
    #         {
    #           name: "ComparableName",
    #           url: "ComparableUrl", # required
    #           mechanism: "PAID_SUB", # required, accepts PAID_SUB, PER_REQUEST, FREE_CAPPED, FREEMIUM, ONE_TIME
    #           price: { # required
    #             currency_code: "CurrencyCode", # required
    #             amount: "PriceAmount", # required
    #           },
    #           cap: 1.0,
    #           included_units: 1.0,
    #           overage_rate: 1.0,
    #           quality: 1.0,
    #           features: {
    #             "FeatureName" => 1.0,
    #           },
    #         },
    #       ],
    #       outside_options: [
    #         {
    #           name: "ComparableName", # required
    #           monthly_cost: 1.0, # required
    #           quality: 1.0,
    #           features: {
    #             "FeatureName" => 1.0,
    #           },
    #         },
    #       ],
    #     },
    #     market: {
    #       expected_users: 1,
    #       measured_conversion: {
    #         paying_users: 1, # required
    #         users: 1, # required
    #       },
    #       customer_types: [
    #         {
    #           name: "CustomerTypeName", # required
    #           share: 1.0, # required
    #           usage_multiplier: 1.0, # required
    #           value_per_use_multiplier: 1.0, # required
    #           usage_spread: "SIMILAR", # accepts SIMILAR, NORMAL, VARIED, EXTREME
    #           feature_weights: {
    #             "FeatureName" => 1.0,
    #           },
    #         },
    #       ],
    #       checkout_drop_off: {
    #         free_plan: 1.0,
    #         flat: 1.0,
    #         per_use: 1.0,
    #         tiered: 1.0,
    #       },
    #     },
    #     plan_options: {
    #       pricing_model_preference: "FLAT", # accepts FLAT, TIERED, PER_USE, PER_USE_SPLIT
    #       free_tier_inclusion: "INCLUDE", # accepts INCLUDE, EXCLUDE
    #       max_tier_inclusion: "INCLUDE", # accepts INCLUDE, EXCLUDE
    #       annual_plan_inclusion: "INCLUDE", # accepts INCLUDE, EXCLUDE
    #       credit_pack_inclusion: "INCLUDE", # accepts INCLUDE, EXCLUDE
    #       plan_prices: [
    #         {
    #           plan_code: "RecommendedPlanCode", # required
    #           action_name: "ActionName",
    #           price: { # required
    #             currency_code: "CurrencyCode", # required
    #             amount: "PriceAmount", # required
    #           },
    #         },
    #       ],
    #       published_price: {
    #         currency_code: "CurrencyCode", # required
    #         amount: "PriceAmount", # required
    #       },
    #     },
    #     context: {
    #       non_aws_costs_note: "SensitiveAssumptionText",
    #       value_basis: "SensitiveAssumptionText",
    #       expected_users_basis: "SensitiveAssumptionText",
    #       usage_sources: {
    #         "BillableActionName" => "ESTIMATE", # accepts ESTIMATE, MEASURED
    #       },
    #       customer_type_descriptions: {
    #         "CustomerTypeName" => "SensitiveAssumptionText",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.pricing_model #=> String, one of "FLAT", "TIERED", "PER_USE", "PER_USE_SPLIT"
    #   resp.recommended_price.currency_code #=> String
    #   resp.recommended_price.amount #=> String
    #   resp.recommended_price_range.low.currency_code #=> String
    #   resp.recommended_price_range.low.amount #=> String
    #   resp.recommended_price_range.high.currency_code #=> String
    #   resp.recommended_price_range.high.amount #=> String
    #   resp.unit_prices #=> Array
    #   resp.unit_prices[0].action_name #=> String
    #   resp.unit_prices[0].price.currency_code #=> String
    #   resp.unit_prices[0].price.amount #=> String
    #   resp.plans #=> Array
    #   resp.plans[0].plan_code #=> String
    #   resp.plans[0].name #=> String
    #   resp.plans[0].billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.plans[0].price.currency_code #=> String
    #   resp.plans[0].price.amount #=> String
    #   resp.plans[0].included_quotas #=> Array
    #   resp.plans[0].included_quotas[0].action_name #=> String
    #   resp.plans[0].included_quotas[0].included_quantity #=> Integer
    #   resp.plans[0].included_quotas[0].overage_policy #=> String, one of "NO_OVERAGE_THROTTLE", "APPLY_FIXED_OVERAGE", "APPLY_TIERED_OVERAGE"
    #   resp.plans[0].included_quotas[0].overage_price.currency_code #=> String
    #   resp.plans[0].included_quotas[0].overage_price.amount #=> String
    #   resp.plans[0].upgrade_plan_codes #=> Array
    #   resp.plans[0].upgrade_plan_codes[0] #=> String
    #   resp.plans[0].downgrade_plan_codes #=> Array
    #   resp.plans[0].downgrade_plan_codes[0] #=> String
    #   resp.credit_packs #=> Array
    #   resp.credit_packs[0].name #=> String
    #   resp.credit_packs[0].action_name #=> String
    #   resp.credit_packs[0].quantity #=> Integer
    #   resp.credit_packs[0].price.currency_code #=> String
    #   resp.credit_packs[0].price.amount #=> String
    #   resp.verdict #=> String, one of "HEALTHY", "THIN_MARGIN", "NOT_MONETIZABLE", "COST_ONLY", "COST_NOT_CHECKED"
    #   resp.confidence #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.confidence_reason #=> String
    #   resp.basis #=> String
    #   resp.costs.status #=> String, one of "COMPLETE", "INCOMPLETE", "NOT_CHECKED"
    #   resp.costs.cover_status #=> String, one of "MODELED", "COVERED", "ARITHMETIC", "NOT_CHECKED"
    #   resp.costs.cover_prices #=> Array
    #   resp.costs.cover_prices[0].margin #=> Float
    #   resp.costs.cover_prices[0].price.currency_code #=> String
    #   resp.costs.cover_prices[0].price.amount #=> String
    #   resp.costs.break_even.expected.cost_per_payer.currency_code #=> String
    #   resp.costs.break_even.expected.cost_per_payer.amount #=> String
    #   resp.costs.break_even.expected.payers #=> Float
    #   resp.costs.break_even.low.cost_per_payer.currency_code #=> String
    #   resp.costs.break_even.low.cost_per_payer.amount #=> String
    #   resp.costs.break_even.low.payers #=> Float
    #   resp.costs.break_even.high.cost_per_payer.currency_code #=> String
    #   resp.costs.break_even.high.cost_per_payer.amount #=> String
    #   resp.costs.break_even.high.payers #=> Float
    #   resp.costs.implied_margin #=> Float
    #   resp.alternatives.comparables_used #=> Array
    #   resp.alternatives.comparables_used[0] #=> String
    #   resp.alternatives.comparables_dropped #=> Array
    #   resp.alternatives.comparables_dropped[0].name #=> String
    #   resp.alternatives.comparables_dropped[0].price.currency_code #=> String
    #   resp.alternatives.comparables_dropped[0].price.amount #=> String
    #   resp.alternatives.comparables_dropped[0].reason #=> String
    #   resp.plan_options.preference_outcome #=> String, one of "HONORED", "NOT_HONORED", "NOT_REQUESTED"
    #   resp.plan_options.free_tier.status #=> String, one of "INCLUDED", "TRIAL_SUGGESTED", "NOT_INCLUDED"
    #   resp.plan_options.free_tier.status_source #=> String, one of "REQUESTED", "SEGMENT_DEFAULT"
    #   resp.plan_options.free_tier.trial_days #=> Integer
    #   resp.plan_options.free_tier.free_users #=> Float
    #   resp.plan_options.free_tier.conversion #=> Float
    #   resp.plan_options.free_tier.monthly_cost.currency_code #=> String
    #   resp.plan_options.free_tier.monthly_cost.amount #=> String
    #   resp.plan_options.max_tier.status #=> String, one of "INCLUDED", "INCLUDED_AS_REQUESTED", "NOT_INCLUDED"
    #   resp.plan_options.max_tier.price.currency_code #=> String
    #   resp.plan_options.max_tier.price.amount #=> String
    #   resp.plan_options.evaluated_plan_prices #=> Array
    #   resp.plan_options.evaluated_plan_prices[0].plan_code #=> String
    #   resp.plan_options.evaluated_plan_prices[0].price.currency_code #=> String
    #   resp.plan_options.evaluated_plan_prices[0].price.amount #=> String
    #   resp.plan_options.evaluated_plan_prices[0].monthly_profit #=> String
    #   resp.plan_options.evaluated_plan_prices[0].paid_share #=> Float
    #   resp.plan_options.evaluated_plan_prices[0].verdict #=> String, one of "HEALTHY", "THIN_MARGIN", "NOT_MONETIZABLE", "COST_ONLY", "COST_NOT_CHECKED"
    #   resp.plan_options.evaluated_plan_prices[0].plans #=> Array
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].plan_code #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].name #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].price.currency_code #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].price.amount #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].included_quotas #=> Array
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].included_quotas[0].action_name #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].included_quotas[0].included_quantity #=> Integer
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].included_quotas[0].overage_policy #=> String, one of "NO_OVERAGE_THROTTLE", "APPLY_FIXED_OVERAGE", "APPLY_TIERED_OVERAGE"
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].included_quotas[0].overage_price.currency_code #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].included_quotas[0].overage_price.amount #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].upgrade_plan_codes #=> Array
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].upgrade_plan_codes[0] #=> String
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].downgrade_plan_codes #=> Array
    #   resp.plan_options.evaluated_plan_prices[0].plans[0].downgrade_plan_codes[0] #=> String
    #   resp.plan_options.evaluated_plan_prices[0].credit_packs #=> Array
    #   resp.plan_options.evaluated_plan_prices[0].credit_packs[0].name #=> String
    #   resp.plan_options.evaluated_plan_prices[0].credit_packs[0].action_name #=> String
    #   resp.plan_options.evaluated_plan_prices[0].credit_packs[0].quantity #=> Integer
    #   resp.plan_options.evaluated_plan_prices[0].credit_packs[0].price.currency_code #=> String
    #   resp.plan_options.evaluated_plan_prices[0].credit_packs[0].price.amount #=> String
    #   resp.analysis.model_comparison #=> Array
    #   resp.analysis.model_comparison[0].pricing_model #=> String, one of "FLAT", "TIERED", "PER_USE", "PER_USE_SPLIT"
    #   resp.analysis.model_comparison[0].monthly_profit #=> String
    #   resp.analysis.model_comparison[0].monthly_revenue.currency_code #=> String
    #   resp.analysis.model_comparison[0].monthly_revenue.amount #=> String
    #   resp.analysis.model_comparison[0].margin #=> Float
    #   resp.analysis.model_comparison[0].paid_share #=> Float
    #   resp.analysis.pricing_model_caveats #=> Array
    #   resp.analysis.pricing_model_caveats[0] #=> String, one of "CLOSE_CALL", "CHECKOUT_DROP_OFF"
    #   resp.analysis.friction_alternative #=> String, one of "FLAT", "TIERED", "PER_USE", "PER_USE_SPLIT"
    #   resp.recommendation_version #=> String
    #   resp.summary #=> String
    #   resp.details #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetPlanRecommendation AWS API Documentation
    #
    # @overload get_plan_recommendation(params = {})
    # @param [Hash] params ({})
    def get_plan_recommendation(params = {}, options = {})
      req = build_request(:get_plan_recommendation, params)
      req.send_request(options)
    end

    # Returns a user's current subscription and any pending change.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::GetSubscriptionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSubscriptionResponse#subscription #subscription} => Types::Subscription
    #   * {Types::GetSubscriptionResponse#pending_change #pending_change} => Types::PendingChange
    #   * {Types::GetSubscriptionResponse#current_period_ends_at #current_period_ends_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_subscription({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.subscription.app_id #=> String
    #   resp.subscription.user_id #=> String
    #   resp.subscription.plan_id #=> String
    #   resp.subscription.effective_at #=> Time
    #   resp.subscription.billing_anchor_date #=> Time
    #   resp.subscription.billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.pending_change.plan_id #=> String
    #   resp.pending_change.plan_name #=> String
    #   resp.pending_change.effective_at #=> Time
    #   resp.current_period_ends_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetSubscription AWS API Documentation
    #
    # @overload get_subscription(params = {})
    # @param [Hash] params ({})
    def get_subscription(params = {}, options = {})
      req = build_request(:get_subscription, params)
      req.send_request(options)
    end

    # Returns the historical subscription records for a user. We recommend
    # using pagination to ensure that the operation returns quickly and
    # successfully.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #
    # @option params [Time,DateTime,Date,Integer,String] :effective_after
    #   Returns records whose effectiveDate is at or after this instant
    #   (inclusive).
    #
    # @option params [Time,DateTime,Date,Integer,String] :effective_before
    #   Returns records whose effectiveDate is before this instant
    #   (exclusive).
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return in a single page.
    #
    # @option params [String] :next_token
    #   An opaque pagination token. Pass the value returned in a response back
    #   on the next request to retrieve the following page; absent when there
    #   are no more results.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::GetSubscriptionHistoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSubscriptionHistoryResponse#items #items} => Array&lt;Types::Subscription&gt;
    #   * {Types::GetSubscriptionHistoryResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_subscription_history({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     effective_after: Time.now,
    #     effective_before: Time.now,
    #     max_results: 1,
    #     next_token: "NextToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].app_id #=> String
    #   resp.items[0].user_id #=> String
    #   resp.items[0].plan_id #=> String
    #   resp.items[0].effective_at #=> Time
    #   resp.items[0].billing_anchor_date #=> Time
    #   resp.items[0].billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetSubscriptionHistory AWS API Documentation
    #
    # @overload get_subscription_history(params = {})
    # @param [Hash] params ({})
    def get_subscription_history(params = {}, options = {})
      req = build_request(:get_subscription_history, params)
      req.send_request(options)
    end

    # Returns a single third-party cost by its identifier. An unknown cost
    # identifier returns a ResourceNotFoundException.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :cost_id
    #   The ID of the cost to return.
    #
    # @return [Types::GetThirdPartyCostResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetThirdPartyCostResponse#item #item} => Types::ThirdPartyCostItem
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_third_party_cost({
    #     app_id: "AppId", # required
    #     cost_id: "ThirdPartyCostId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.item.app_id #=> String
    #   resp.item.cost_id #=> String
    #   resp.item.label #=> String
    #   resp.item.amount #=> String
    #   resp.item.frequency #=> String, one of "MONTHLY"
    #   resp.item.currency #=> String, one of "USD"
    #   resp.item.description #=> String
    #   resp.item.effective_from #=> String
    #   resp.item.effective_to #=> String
    #   resp.item.created_at #=> Time
    #   resp.item.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetThirdPartyCost AWS API Documentation
    #
    # @overload get_third_party_cost(params = {})
    # @param [Hash] params ({})
    def get_third_party_cost(params = {}, options = {})
      req = build_request(:get_third_party_cost, params)
      req.send_request(options)
    end

    # Returns the apps owned by the caller. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return in a single page. Valid range: 1
    #   to 100.
    #
    # @option params [String] :next_token
    #   An opaque pagination token. Pass the value returned in a response back
    #   on the next request to retrieve the following page; absent when there
    #   are no more results.
    #
    # @return [Types::ListAppsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAppsResponse#apps #apps} => Array&lt;Types::App&gt;
    #   * {Types::ListAppsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_apps({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.apps #=> Array
    #   resp.apps[0].app_id #=> String
    #   resp.apps[0].name #=> String
    #   resp.apps[0].description #=> String
    #   resp.apps[0].status #=> String, one of "ACTIVE", "DELETED"
    #   resp.apps[0].created_at #=> Time
    #   resp.apps[0].arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListApps AWS API Documentation
    #
    # @overload list_apps(params = {})
    # @param [Hash] params ({})
    def list_apps(params = {}, options = {})
      req = build_request(:list_apps, params)
      req.send_request(options)
    end

    # Returns the metrics for an app. Returns a paginated list; we recommend
    # using pagination to ensure that the operation returns quickly and
    # successfully.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [String] :stage
    #   The offering stage to list metrics from: DRAFT (the latest authored
    #   draft) or PUBLISHED (the published offering customers see). Absent:
    #   PUBLISHED when scope=live, DRAFT when scope=sandbox. A stage with
    #   nothing published lists as empty.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return in a single page. Valid range is
    #   1 to 100.
    #
    # @option params [String] :next_token
    #   An opaque pagination token. Pass the value returned in a response back
    #   on the next request to retrieve the following page; absent when there
    #   are no more results.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the sandbox
    #   runs).
    #
    # @return [Types::ListMetricsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListMetricsResponse#metrics #metrics} => Array&lt;Types::Metric&gt;
    #   * {Types::ListMetricsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_metrics({
    #     app_id: "AppId", # required
    #     stage: "DRAFT", # accepts DRAFT, PUBLISHED
    #     max_results: 1,
    #     next_token: "NextToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.metrics #=> Array
    #   resp.metrics[0].app_id #=> String
    #   resp.metrics[0].metric_id #=> String
    #   resp.metrics[0].name #=> String
    #   resp.metrics[0].description #=> String
    #   resp.metrics[0].event_type #=> String
    #   resp.metrics[0].unit_name #=> String
    #   resp.metrics[0].definition.filters #=> Array
    #   resp.metrics[0].definition.filters[0].field #=> String
    #   resp.metrics[0].definition.filters[0].operator #=> String, one of "EQUALS", "NOT_EQUALS", "IN", "NOT_IN"
    #   resp.metrics[0].definition.filters[0].values #=> Array
    #   resp.metrics[0].definition.filters[0].values[0] #=> String
    #   resp.metrics[0].definition.function #=> String, one of "SUM", "COUNT", "MAX"
    #   resp.metrics[0].definition.function_field #=> String
    #   resp.metrics[0].definition.group_by #=> Array
    #   resp.metrics[0].definition.group_by[0] #=> String
    #   resp.metrics[0].definition.period #=> String, one of "MONTHLY"
    #   resp.metrics[0].arn #=> String
    #   resp.metrics[0].stage #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListMetrics AWS API Documentation
    #
    # @overload list_metrics(params = {})
    # @param [Hash] params ({})
    def list_metrics(params = {}, options = {})
      req = build_request(:list_metrics, params)
      req.send_request(options)
    end

    # Lists the one-time prices for an app. Returns a paginated list; use
    # the nextToken value to retrieve additional pages.
    #
    # @option params [required, String] :app_id
    #   The ID of the app whose one-time prices are listed.
    #
    # @option params [String] :stage
    #   The offering stage to list one-time prices from: DRAFT (the latest
    #   authored draft) or PUBLISHED (the published offering customers see).
    #   Absent: PUBLISHED when scope=live, DRAFT when scope=sandbox.
    #
    # @option params [Integer] :max_results
    #   The maximum number of one-time prices to return in a single call. To
    #   retrieve the remaining results, make another call with the nextToken
    #   value that is returned in the response.
    #
    # @option params [String] :next_token
    #   The pagination token that is returned by a previous call. Use it to
    #   retrieve the next page of results. Omit this parameter on the first
    #   call.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the sandbox
    #   runs).
    #
    # @return [Types::ListOneTimePricesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListOneTimePricesResponse#one_time_prices #one_time_prices} => Array&lt;Types::OneTimePrice&gt;
    #   * {Types::ListOneTimePricesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_one_time_prices({
    #     app_id: "AppId", # required
    #     stage: "DRAFT", # accepts DRAFT, PUBLISHED
    #     max_results: 1,
    #     next_token: "String",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.one_time_prices #=> Array
    #   resp.one_time_prices[0].arn #=> String
    #   resp.one_time_prices[0].app_id #=> String
    #   resp.one_time_prices[0].one_time_price_id #=> String
    #   resp.one_time_prices[0].definition.name #=> String
    #   resp.one_time_prices[0].definition.price.currency_code #=> String
    #   resp.one_time_prices[0].definition.price.amount #=> String
    #   resp.one_time_prices[0].definition.metric_id #=> String
    #   resp.one_time_prices[0].definition.capacity #=> Integer
    #   resp.one_time_prices[0].stage #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListOneTimePrices AWS API Documentation
    #
    # @overload list_one_time_prices(params = {})
    # @param [Hash] params ({})
    def list_one_time_prices(params = {}, options = {})
      req = build_request(:list_one_time_prices, params)
      req.send_request(options)
    end

    # Returns the plans for an app. We recommend using pagination to ensure
    # that the operation returns quickly and successfully.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [String] :stage
    #   Which offering stage to list plans from: DRAFT (the latest authored
    #   draft) or PUBLISHED (the published offering customers see). Absent:
    #   PUBLISHED when scope=live, DRAFT when scope=sandbox. A stage with
    #   nothing published yet lists as empty.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return in a single page. Valid range is
    #   1 to 100.
    #
    # @option params [String] :next_token
    #   An opaque pagination token. Pass the value returned in a response back
    #   on the next request to retrieve the following page; absent when there
    #   are no more results.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the sandbox
    #   runs).
    #
    # @return [Types::ListPlansResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPlansResponse#plans #plans} => Array&lt;Types::Plan&gt;
    #   * {Types::ListPlansResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_plans({
    #     app_id: "AppId", # required
    #     stage: "DRAFT", # accepts DRAFT, PUBLISHED
    #     max_results: 1,
    #     next_token: "NextToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.plans #=> Array
    #   resp.plans[0].app_id #=> String
    #   resp.plans[0].plan_id #=> String
    #   resp.plans[0].definition.name #=> String
    #   resp.plans[0].definition.description #=> String
    #   resp.plans[0].definition.billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.plans[0].definition.subscription_price.currency_code #=> String
    #   resp.plans[0].definition.subscription_price.amount #=> String
    #   resp.plans[0].definition.included_quotas #=> Hash
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.included_quantity #=> Integer
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.overage_policy #=> String, one of "NO_OVERAGE_THROTTLE", "APPLY_FIXED_OVERAGE", "APPLY_TIERED_OVERAGE"
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.overage_price.currency_code #=> String
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.overage_price.amount #=> String
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.tiered_overage.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.tiered_overage.tiers #=> Array
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].first_unit #=> Integer
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].last_unit #=> Integer
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.currency_code #=> String
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.amount #=> String
    #   resp.plans[0].definition.included_quotas["MetricId"].flat.max_quantity #=> Integer
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.included_quantity #=> Integer
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.tiered_price.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.tiered_price.tiers #=> Array
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].first_unit #=> Integer
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].last_unit #=> Integer
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.currency_code #=> String
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.amount #=> String
    #   resp.plans[0].definition.included_quotas["MetricId"].tiered.max_quantity #=> Integer
    #   resp.plans[0].definition.tax_code #=> String
    #   resp.plans[0].definition.payment_failure_policy.retry_attempts #=> Integer
    #   resp.plans[0].definition.payment_failure_policy.retry_window_days #=> Integer
    #   resp.plans[0].definition.payment_failure_policy.downgrade_to_plan_id #=> String
    #   resp.plans[0].stage #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.plans[0].created_at #=> Time
    #   resp.plans[0].updated_at #=> Time
    #   resp.plans[0].arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListPlans AWS API Documentation
    #
    # @overload list_plans(params = {})
    # @param [Hash] params ({})
    def list_plans(params = {}, options = {})
      req = build_request(:list_plans, params)
      req.send_request(options)
    end

    # Returns the subscriptions for an app. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return in a single page.
    #
    # @option params [String] :next_token
    #   An opaque pagination token. Pass the value returned in a response back
    #   on the next request to retrieve the following page; absent when there
    #   are no more results.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::ListSubscriptionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSubscriptionsResponse#items #items} => Array&lt;Types::SubscriptionSummary&gt;
    #   * {Types::ListSubscriptionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_subscriptions({
    #     app_id: "AppId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].app_id #=> String
    #   resp.items[0].user_id #=> String
    #   resp.items[0].plan_id #=> String
    #   resp.items[0].effective_at #=> Time
    #   resp.items[0].billing_anchor_date #=> Time
    #   resp.items[0].billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListSubscriptions AWS API Documentation
    #
    # @overload list_subscriptions(params = {})
    # @param [Hash] params ({})
    def list_subscriptions(params = {}, options = {})
      req = build_request(:list_subscriptions, params)
      req.send_request(options)
    end

    # Lists the tags on an app, pricing plan, billing metric or one-time
    # price.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the app, pricing plan, billing metric or one-time price whose
    #   tags to list.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Hash&lt;String,String&gt;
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Returns the third-party costs for an app. To calculate a total, sum
    # the amount of the returned items; the costs are not prorated. Returns
    # a paginated list; we recommend using pagination to ensure that the
    # operation returns quickly and successfully.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return in a single page. Valid range:
    #   1-100.
    #
    # @option params [String] :next_token
    #   An opaque pagination token. Pass the value returned in a response back
    #   on the next request to retrieve the following page; absent when there
    #   are no more results.
    #
    # @return [Types::ListThirdPartyCostsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListThirdPartyCostsResponse#items #items} => Array&lt;Types::ThirdPartyCostItem&gt;
    #   * {Types::ListThirdPartyCostsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_third_party_costs({
    #     app_id: "AppId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].app_id #=> String
    #   resp.items[0].cost_id #=> String
    #   resp.items[0].label #=> String
    #   resp.items[0].amount #=> String
    #   resp.items[0].frequency #=> String, one of "MONTHLY"
    #   resp.items[0].currency #=> String, one of "USD"
    #   resp.items[0].description #=> String
    #   resp.items[0].effective_from #=> String
    #   resp.items[0].effective_to #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListThirdPartyCosts AWS API Documentation
    #
    # @overload list_third_party_costs(params = {})
    # @param [Hash] params ({})
    def list_third_party_costs(params = {}, options = {})
      req = build_request(:list_third_party_costs, params)
      req.send_request(options)
    end

    # Publishes the app's current draft configuration to live in a single
    # atomic operation. The published configuration includes all plans,
    # metrics, capabilities, usage packs, add-ons, and free trials. A draft
    # with more plans than the Published plans per app quota allows is
    # refused with ServiceQuotaExceededException.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @return [Types::PublishDraftResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PublishDraftResponse#app #app} => Types::App
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.publish_draft({
    #     app_id: "AppId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app.app_id #=> String
    #   resp.app.name #=> String
    #   resp.app.description #=> String
    #   resp.app.status #=> String, one of "ACTIVE", "DELETED"
    #   resp.app.created_at #=> Time
    #   resp.app.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PublishDraft AWS API Documentation
    #
    # @overload publish_draft(params = {})
    # @param [Hash] params ({})
    def publish_draft(params = {}, options = {})
      req = build_request(:publish_draft, params)
      req.send_request(options)
    end

    # Records an AWS service usage event for cost attribution. The event is
    # accepted and processed asynchronously.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request, but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, String] :service
    #   The AWS service name that emitted the usage event.
    #
    # @option params [required, String] :operation
    #   The AWS operation (API action) that produced the usage event.
    #
    # @option params [String] :quantity
    #   A non-negative decimal quantity represented as a string (for example,
    #   "1500" or "12.5").
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :timestamp
    #   The time the event occurred, as an ISO-8601 date-time in UTC (for
    #   example, "2026-07-26T15:04:05Z").
    #
    # @option params [String] :aws_region
    #   The AWS Region in which the event occurred.
    #
    # @option params [Hash<String,String>] :properties
    #   The key/value properties carried on a usage event. Property values can
    #   be referenced by metric filters and grouping.
    #
    # @option params [required, String] :scope
    #   The environment of the app that this operation applies to. Specify
    #   live to use the live app, or sandbox to use the app's isolated test
    #   environment.
    #
    # @return [Types::PutAwsServiceEventResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutAwsServiceEventResponse#event_id #event_id} => String
    #   * {Types::PutAwsServiceEventResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_aws_service_event({
    #     app_id: "AppId", # required
    #     client_token: "ClientToken",
    #     user_id: "UserId", # required
    #     service: "ServiceName", # required
    #     operation: "OperationName", # required
    #     quantity: "Quantity",
    #     timestamp: Time.now, # required
    #     aws_region: "Region",
    #     properties: {
    #       "PropertyKey" => "PropertyValue",
    #     },
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.event_id #=> String
    #   resp.status #=> String, one of "ACCEPTED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutAwsServiceEvent AWS API Documentation
    #
    # @overload put_aws_service_event(params = {})
    # @param [Hash] params ({})
    def put_aws_service_event(params = {}, options = {})
      req = build_request(:put_aws_service_event, params)
      req.send_request(options)
    end

    # Adds charges that you compute to the end user's next subscription
    # invoice. The charges go to the billing period of the user's current
    # subscription that contains the current time. You don't specify a
    # period.
    #
    # Each charge has a `chargeId` that you choose. If you submit a
    # `chargeId` again in the same billing period, the existing charge is
    # replaced instead of added again. A `chargeId` belongs to the first
    # billing period that accepts it, so use a value that is unique for this
    # user across all billing periods, such as a UUID or your own invoice
    # line ID.
    #
    # The request succeeds or fails as a whole: either every charge is
    # accepted or none is. A successful response means that every charge was
    # accepted.
    #
    # If you submit a `chargeId` after its billing period has ended, the
    # request fails with a `ConflictException`. The charge is already
    # recorded. Don't submit it again under a new `chargeId`, because that
    # bills it twice.
    #
    # A billing period holds at most 100 `chargeId` values for each user. If
    # a request would exceed 100, it fails with a
    # `ServiceQuotaExceededException`. Submitting a `chargeId` that is
    # already in the period doesn't count toward the limit.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :user_id
    #   The end user these charges bill.
    #
    # @option params [required, Array<Types::CustomCharge>] :charges
    #   The custom charges to add to this user's next invoice. Stored at the
    #   submitted grain; the service never splits a charge. Accepted
    #   all-or-nothing.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::PutCustomChargesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutCustomChargesResponse#billing_period_start_at #billing_period_start_at} => Time
    #   * {Types::PutCustomChargesResponse#billing_period_end_at #billing_period_end_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_custom_charges({
    #     app_id: "AppId", # required
    #     user_id: "UserId", # required
    #     charges: [ # required
    #       {
    #         charge_id: "ChargeId", # required
    #         description: "CustomChargeDescription", # required
    #         amount: "PriceAmount", # required
    #         currency: "CurrencyCode", # required
    #         metric_id: "MetricId",
    #         tax_code: "ProductTaxCode",
    #       },
    #     ],
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.billing_period_start_at #=> Time
    #   resp.billing_period_end_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutCustomCharges AWS API Documentation
    #
    # @overload put_custom_charges(params = {})
    # @param [Hash] params ({})
    def put_custom_charges(params = {}, options = {})
      req = build_request(:put_custom_charges, params)
      req.send_request(options)
    end

    # Records a usage event for a user of an app. Usage events are the raw
    # input that metrics aggregate.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the event belongs to.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :user_id
    #   The ID of the end user the event is attributed to. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #
    # @option params [required, String] :event_type
    #   The event type. Correlates with the event type of the metrics that
    #   aggregate it.
    #
    # @option params [required, String] :quantity
    #   The amount of usage the event represents, as a non-negative decimal
    #   string (for example, "1" or "12.5").
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :timestamp
    #   The time the event occurred.
    #
    # @option params [Hash<String,String>] :properties
    #   The key/value properties carried on the event, usable in metric
    #   filters and grouping. When a metric sums or takes the max of a
    #   property, that property's value must be a plain non-negative decimal
    #   (up to 15 digits before the point and 6 after; no sign, exponent,
    #   spaces, or commas, for example "1200" or "12.5"), and events that
    #   break this are rejected.
    #
    # @option params [required, String] :scope
    #   The environment of the app that this operation applies to: the live
    #   app or the app's isolated sandbox test environment.
    #
    # @return [Types::PutEventResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutEventResponse#event_id #event_id} => String
    #   * {Types::PutEventResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_event({
    #     app_id: "AppId", # required
    #     client_token: "ClientToken",
    #     user_id: "UserId", # required
    #     event_type: "SourceEventType", # required
    #     quantity: "Quantity", # required
    #     timestamp: Time.now, # required
    #     properties: {
    #       "PropertyKey" => "PropertyValue",
    #     },
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.event_id #=> String
    #   resp.status #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutEvent AWS API Documentation
    #
    # @overload put_event(params = {})
    # @param [Hash] params ({})
    def put_event(params = {}, options = {})
      req = build_request(:put_event, params)
      req.send_request(options)
    end

    # Adds or updates a seller-declared third-party (non-AWS) monthly cost
    # for an app. Omit the cost identifier to create a new cost, or supply
    # an existing cost identifier to update it in place. The amount is a
    # flat monthly value, and currency defaults to USD when omitted.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the cost belongs to.
    #
    # @option params [String] :cost_id
    #   The ID of the cost. Omit it to create a new cost, or supply an
    #   existing cost ID to update that cost in place.
    #
    # @option params [required, String] :label
    #   A human-readable label for the cost (for example, "Anthropic API").
    #
    # @option params [required, String] :amount
    #   A flat monthly amount as a decimal string (for example, "12.50").
    #
    # @option params [String] :frequency
    #   How often the cost recurs. MONTHLY is the only value today.
    #
    # @option params [String] :currency
    #   The currency of the amount. Defaults to USD when omitted (USD is the
    #   only supported currency).
    #
    # @option params [String] :description
    #   A free-form description of the cost.
    #
    # @option params [String] :effective_from
    #   First month (YYYY-MM) the cost applies in. Absent means the cost has
    #   no start month.
    #
    # @option params [String] :effective_to
    #   Last month (YYYY-MM) the cost applies in. Absent means the cost has no
    #   end month. When both are present, effectiveFrom must not be after
    #   effectiveTo.
    #
    # @option params [String] :client_token
    #   AWS App Monetization does not use this value for this operation. To
    #   retry without creating a duplicate cost, pass the `costId` returned by
    #   the first call.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::PutThirdPartyCostResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutThirdPartyCostResponse#item #item} => Types::ThirdPartyCostItem
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_third_party_cost({
    #     app_id: "AppId", # required
    #     cost_id: "ThirdPartyCostId",
    #     label: "ThirdPartyCostLabel", # required
    #     amount: "CostValue", # required
    #     frequency: "MONTHLY", # accepts MONTHLY
    #     currency: "USD", # accepts USD
    #     description: "ThirdPartyCostDescription",
    #     effective_from: "ThirdPartyCostMonth",
    #     effective_to: "ThirdPartyCostMonth",
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.item.app_id #=> String
    #   resp.item.cost_id #=> String
    #   resp.item.label #=> String
    #   resp.item.amount #=> String
    #   resp.item.frequency #=> String, one of "MONTHLY"
    #   resp.item.currency #=> String, one of "USD"
    #   resp.item.description #=> String
    #   resp.item.effective_from #=> String
    #   resp.item.effective_to #=> String
    #   resp.item.created_at #=> Time
    #   resp.item.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutThirdPartyCost AWS API Documentation
    #
    # @overload put_third_party_cost(params = {})
    # @param [Hash] params ({})
    def put_third_party_cost(params = {}, options = {})
      req = build_request(:put_third_party_cost, params)
      req.send_request(options)
    end

    # Adds or overwrites tags on an app, pricing plan, billing metric or
    # one-time price.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the app, pricing plan, billing metric or one-time price to tag.
    #
    # @option params [required, Hash<String,String>] :tags
    #   Tags to add. A tag whose key already exists on the resource has its
    #   value overwritten.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes tags from an app, pricing plan, billing metric or one-time
    # price.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the app, pricing plan, billing metric or one-time price to
    #   remove tags from.
    #
    # @option params [required, Array<String>] :tag_keys
    #   Keys of the tags to remove. A key that is not on the resource is
    #   ignored.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates an existing app. This operation is idempotent.
    #
    # @option params [required, String] :app_id
    #   The ID of the app to update. You can identify the app by either its ID
    #   or its Amazon Resource Name (ARN). If you provide both, they must
    #   refer to the same app.
    #
    # @option params [String] :name
    #   A human-readable display name for the app.
    #
    # @option params [String] :description
    #   The new description. An empty string clears it; omitting the member
    #   keeps the current one.
    #
    # @option params [String] :identifier
    #   The Amazon Resource Name (ARN) of the app. You can identify the app by
    #   either its ID or its ARN. If you provide both, they must refer to the
    #   same app. A sandbox ARN names the app's sandbox; if you also send
    #   scope, the two must name the same environment.
    #
    # @option params [String] :scope
    #   The environment to act on: live or sandbox. Optional. You can name the
    #   environment with this member, with a sandbox resource ARN, or both; if
    #   you send both they must name the same environment, or the request is
    #   rejected.
    #
    # @option params [Types::CostTrackingConfiguration] :cost_tracking
    #   Optional cost-tracking configuration: the IAM role AWS App
    #   Monetization uses to track this app's AWS costs. Passing a role also
    #   requires permission for iam:PassRole on it. You can send it with or
    #   without a new name or description.
    #
    # @return [Types::UpdateAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAppResponse#app #app} => Types::App
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_app({
    #     app_id: "AppId", # required
    #     name: "AppName",
    #     description: "AppDescription",
    #     identifier: "ResourceArn",
    #     scope: "sandbox", # accepts sandbox, live
    #     cost_tracking: {
    #       role_arn: "CostTrackingRoleArn", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.app.app_id #=> String
    #   resp.app.name #=> String
    #   resp.app.description #=> String
    #   resp.app.status #=> String, one of "ACTIVE", "DELETED"
    #   resp.app.created_at #=> Time
    #   resp.app.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateApp AWS API Documentation
    #
    # @overload update_app(params = {})
    # @param [Hash] params ({})
    def update_app(params = {}, options = {})
      req = build_request(:update_app, params)
      req.send_request(options)
    end

    # Updates the payment and tax details on an app's payment registration.
    #
    # @option params [required, String] :app_id
    #   The ID of the app whose payment registration is updated.
    #
    # @option params [String] :payment_registration_id
    #   Binds the app to this payment registration, owned by the caller, or
    #   rebinds it from another one. Cannot be combined with legal-detail or
    #   contact members. Naming the registration the app already holds
    #   succeeds without a write.
    #
    # @option params [String] :legal_name
    #   Your registered legal name.
    #
    # @option params [Types::DeveloperAddress] :developer_address
    #   Your business address.
    #
    # @option params [String] :tax_registration_number
    #   Your tax registration number (for example, VAT, GST, or EIN).
    #
    # @option params [String] :email
    #   Your primary contact email for this registration, distinct from
    #   supportEmail (the address shown to customers).
    #
    # @option params [String] :support_email
    #   Your support email address, displayed in the invoice footer.
    #
    # @option params [String] :display_name
    #   Customer-facing name (doing-business-as) shown to buyers on invoices,
    #   distinct from legalName.
    #
    # @option params [String] :support_phone
    #   Customer-facing support phone number shown to buyers on invoices.
    #
    # @option params [String, StringIO, File] :invoice_logo
    #   Logo printed on the seller's invoices: raw PNG or JPEG bytes, up to
    #   100 KiB. The image type is detected from the bytes. Write-only: the
    #   logo is not returned by GetAppPaymentRegistration.
    #
    # @option params [Array<Types::TaxRegistration>] :tax_registrations
    #   The jurisdictions where the seller is registered to collect tax.
    #
    # @option params [required, String] :scope
    #   Required. The environment: live or sandbox.
    #
    # @return [Types::UpdateAppPaymentRegistrationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAppPaymentRegistrationResponse#app_payment_registration #app_payment_registration} => Types::AppPaymentRegistration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_app_payment_registration({
    #     app_id: "AppId", # required
    #     payment_registration_id: "PaymentRegistrationId",
    #     legal_name: "LegalName",
    #     developer_address: {
    #       street1: "AddressLine", # required
    #       street2: "AddressLine",
    #       city: "AddressCity", # required
    #       state: "AddressState", # required
    #       postal_code: "PostalCode", # required
    #       country: "CountryCode", # required
    #     },
    #     tax_registration_number: "TaxRegistrationNumber",
    #     email: "Email",
    #     support_email: "Email",
    #     display_name: "SellerDisplayName",
    #     support_phone: "SupportPhone",
    #     invoice_logo: "data",
    #     tax_registrations: [
    #       {
    #         country_code: "CountryCode", # required
    #         state: "AddressState",
    #         collection_type: "TaxCollectionType", # required
    #         registration_type: "SALES_USE", # accepts SALES_USE, RETAIL_DELIVERY_FEE, VAT, VAT_OSS, VAT_IOSS, GST, FEDERAL_EIN, CPF, CNPJ, SST, TIN, NIP, NPWP, NCID
    #         registration_id: "TaxRegistrationId",
    #         locality: "TaxLocalityCode",
    #       },
    #     ],
    #     scope: "sandbox", # required, accepts sandbox, live
    #   })
    #
    # @example Response structure
    #
    #   resp.app_payment_registration.app_id #=> String
    #   resp.app_payment_registration.status #=> String, one of "ACTIVE", "PENDING", "FAILED"
    #   resp.app_payment_registration.payment_registration_id #=> String
    #   resp.app_payment_registration.payment_registration_status #=> String, one of "ACTIVE", "PENDING", "FAILED"
    #   resp.app_payment_registration.additional_app_eligibility #=> String, one of "ELIGIBLE", "ONBOARDING_INCOMPLETE", "IDENTITY_PENDING", "REGISTRATION_FAILED"
    #   resp.app_payment_registration.legal_name #=> String
    #   resp.app_payment_registration.developer_address.street1 #=> String
    #   resp.app_payment_registration.developer_address.street2 #=> String
    #   resp.app_payment_registration.developer_address.city #=> String
    #   resp.app_payment_registration.developer_address.state #=> String
    #   resp.app_payment_registration.developer_address.postal_code #=> String
    #   resp.app_payment_registration.developer_address.country #=> String
    #   resp.app_payment_registration.tax_registration_number #=> String
    #   resp.app_payment_registration.business_type #=> String, one of "INDIVIDUAL", "REGISTERED_BUSINESS"
    #   resp.app_payment_registration.email #=> String
    #   resp.app_payment_registration.support_email #=> String
    #   resp.app_payment_registration.display_name #=> String
    #   resp.app_payment_registration.support_phone #=> String
    #   resp.app_payment_registration.tax_registrations #=> Array
    #   resp.app_payment_registration.tax_registrations[0].country_code #=> String
    #   resp.app_payment_registration.tax_registrations[0].state #=> String
    #   resp.app_payment_registration.tax_registrations[0].collection_type #=> String
    #   resp.app_payment_registration.tax_registrations[0].registration_type #=> String, one of "SALES_USE", "RETAIL_DELIVERY_FEE", "VAT", "VAT_OSS", "VAT_IOSS", "GST", "FEDERAL_EIN", "CPF", "CNPJ", "SST", "TIN", "NIP", "NPWP", "NCID"
    #   resp.app_payment_registration.tax_registrations[0].registration_id #=> String
    #   resp.app_payment_registration.tax_registrations[0].locality #=> String
    #   resp.app_payment_registration.created_at #=> Time
    #   resp.app_payment_registration.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateAppPaymentRegistration AWS API Documentation
    #
    # @overload update_app_payment_registration(params = {})
    # @param [Hash] params ({})
    def update_app_payment_registration(params = {}, options = {})
      req = build_request(:update_app_payment_registration, params)
      req.send_request(options)
    end

    # Updates an existing metric. Only a draft metric, one that has never
    # been published, can be modified. After a metric is published, every
    # field is frozen and any update is rejected with a ConflictException.
    # To change a published metric, archive it and create a new metric.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :metric_id
    #   The ID of the metric to update.
    #
    # @option params [String] :name
    #   A human-readable display name for the metric.
    #
    # @option params [String] :description
    #   A description of what the metric measures.
    #
    # @option params [String] :event_type
    #   The event type this metric aggregates.
    #
    # @option params [String] :unit_name
    #   The unit of measure for the metric (for example, "requests"), in
    #   lowercase snake\_case.
    #
    # @option params [Types::MetricDefinition] :definition
    #   The aggregation definition: filters, aggregation function, grouping,
    #   and period.
    #
    # @return [Types::UpdateMetricResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateMetricResponse#metric #metric} => Types::Metric
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_metric({
    #     app_id: "AppId", # required
    #     metric_id: "MetricId", # required
    #     name: "MetricDisplayName",
    #     description: "MetricDescription",
    #     event_type: "SourceEventType",
    #     unit_name: "UnitName",
    #     definition: {
    #       filters: [ # required
    #         {
    #           field: "IdentifierField", # required
    #           operator: "EQUALS", # required, accepts EQUALS, NOT_EQUALS, IN, NOT_IN
    #           values: ["FilterValueListMemberString"], # required
    #         },
    #       ],
    #       function: "SUM", # required, accepts SUM, COUNT, MAX
    #       function_field: "IdentifierField",
    #       group_by: ["IdentifierField"], # required
    #       period: "MONTHLY", # required, accepts MONTHLY
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.metric.app_id #=> String
    #   resp.metric.metric_id #=> String
    #   resp.metric.name #=> String
    #   resp.metric.description #=> String
    #   resp.metric.event_type #=> String
    #   resp.metric.unit_name #=> String
    #   resp.metric.definition.filters #=> Array
    #   resp.metric.definition.filters[0].field #=> String
    #   resp.metric.definition.filters[0].operator #=> String, one of "EQUALS", "NOT_EQUALS", "IN", "NOT_IN"
    #   resp.metric.definition.filters[0].values #=> Array
    #   resp.metric.definition.filters[0].values[0] #=> String
    #   resp.metric.definition.function #=> String, one of "SUM", "COUNT", "MAX"
    #   resp.metric.definition.function_field #=> String
    #   resp.metric.definition.group_by #=> Array
    #   resp.metric.definition.group_by[0] #=> String
    #   resp.metric.definition.period #=> String, one of "MONTHLY"
    #   resp.metric.arn #=> String
    #   resp.metric.stage #=> String, one of "DRAFT", "PUBLISHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateMetric AWS API Documentation
    #
    # @overload update_metric(params = {})
    # @param [Hash] params ({})
    def update_metric(params = {}, options = {})
      req = build_request(:update_metric, params)
      req.send_request(options)
    end

    # Updates the definition of a one-time price. This operation is
    # idempotent.
    #
    # @option params [required, String] :app_id
    #   The ID of the app the one-time price belongs to.
    #
    # @option params [required, String] :one_time_price_id
    #   The ID of the one-time price to update.
    #
    # @option params [required, Types::OneTimePriceDefinition] :definition
    #   The new definition to apply to the one-time price, including its
    #   display name, price, metric, and credited capacity.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateOneTimePriceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateOneTimePriceResponse#one_time_price #one_time_price} => Types::OneTimePrice
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_one_time_price({
    #     app_id: "AppId", # required
    #     one_time_price_id: "OneTimePriceId", # required
    #     definition: { # required
    #       name: "DisplayName", # required
    #       price: { # required
    #         currency_code: "CurrencyCode", # required
    #         amount: "PriceAmount", # required
    #       },
    #       metric_id: "MetricId", # required
    #       capacity: 1, # required
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.one_time_price.arn #=> String
    #   resp.one_time_price.app_id #=> String
    #   resp.one_time_price.one_time_price_id #=> String
    #   resp.one_time_price.definition.name #=> String
    #   resp.one_time_price.definition.price.currency_code #=> String
    #   resp.one_time_price.definition.price.amount #=> String
    #   resp.one_time_price.definition.metric_id #=> String
    #   resp.one_time_price.definition.capacity #=> Integer
    #   resp.one_time_price.stage #=> String, one of "DRAFT", "PUBLISHED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateOneTimePrice AWS API Documentation
    #
    # @overload update_one_time_price(params = {})
    # @param [Hash] params ({})
    def update_one_time_price(params = {}, options = {})
      req = build_request(:update_one_time_price, params)
      req.send_request(options)
    end

    # Updates an existing plan. Only a draft plan, one that has never been
    # published, can be modified. After a plan is published, all of its
    # fields are frozen and any update is rejected with a ConflictException.
    # To change the terms of a published plan, archive it and create a new
    # plan.
    #
    # @option params [required, String] :app_id
    #   The ID of the app.
    #
    # @option params [required, String] :plan_id
    #   The identifier of the plan. AWS App Monetization generates this value
    #   when you create the plan. It is unique within the app and is never
    #   reused. Treat it as opaque.
    #
    # @option params [required, Types::PlanDefinition] :definition
    #   The plan's updated pricing and packaging definition.
    #
    # @return [Types::UpdatePlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdatePlanResponse#plan #plan} => Types::Plan
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_plan({
    #     app_id: "AppId", # required
    #     plan_id: "PlanId", # required
    #     definition: { # required
    #       name: "DisplayName", # required
    #       description: "Description",
    #       billing_cycle: "MONTHLY", # required, accepts MONTHLY, ANNUAL, ONE_TIME
    #       subscription_price: { # required
    #         currency_code: "CurrencyCode", # required
    #         amount: "PriceAmount", # required
    #       },
    #       included_quotas: {
    #         "MetricId" => {
    #           flat: {
    #             included_quantity: 1, # required
    #             overage_policy: "NO_OVERAGE_THROTTLE", # accepts NO_OVERAGE_THROTTLE, APPLY_FIXED_OVERAGE, APPLY_TIERED_OVERAGE
    #             overage_price: {
    #               currency_code: "CurrencyCode", # required
    #               amount: "PriceAmount", # required
    #             },
    #             tiered_overage: {
    #               semantics: "GRADUATED", # required, accepts GRADUATED, VOLUME
    #               tiers: [ # required
    #                 {
    #                   first_unit: 1, # required
    #                   last_unit: 1,
    #                   unit_price: { # required
    #                     currency_code: "CurrencyCode", # required
    #                     amount: "PriceAmount", # required
    #                   },
    #                 },
    #               ],
    #             },
    #             max_quantity: 1,
    #           },
    #           tiered: {
    #             included_quantity: 1, # required
    #             tiered_price: { # required
    #               semantics: "GRADUATED", # required, accepts GRADUATED, VOLUME
    #               tiers: [ # required
    #                 {
    #                   first_unit: 1, # required
    #                   last_unit: 1,
    #                   unit_price: { # required
    #                     currency_code: "CurrencyCode", # required
    #                     amount: "PriceAmount", # required
    #                   },
    #                 },
    #               ],
    #             },
    #             max_quantity: 1,
    #           },
    #         },
    #       },
    #       tax_code: "ProductTaxCode",
    #       payment_failure_policy: {
    #         retry_attempts: 1,
    #         retry_window_days: 1,
    #         downgrade_to_plan_id: "PlanId",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.plan.app_id #=> String
    #   resp.plan.plan_id #=> String
    #   resp.plan.definition.name #=> String
    #   resp.plan.definition.description #=> String
    #   resp.plan.definition.billing_cycle #=> String, one of "MONTHLY", "ANNUAL", "ONE_TIME"
    #   resp.plan.definition.subscription_price.currency_code #=> String
    #   resp.plan.definition.subscription_price.amount #=> String
    #   resp.plan.definition.included_quotas #=> Hash
    #   resp.plan.definition.included_quotas["MetricId"].flat.included_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_policy #=> String, one of "NO_OVERAGE_THROTTLE", "APPLY_FIXED_OVERAGE", "APPLY_TIERED_OVERAGE"
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.overage_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers #=> Array
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].first_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].last_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.tiered_overage.tiers[0].unit_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].flat.max_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.included_quantity #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.semantics #=> String, one of "GRADUATED", "VOLUME"
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers #=> Array
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].first_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].last_unit #=> Integer
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.currency_code #=> String
    #   resp.plan.definition.included_quotas["MetricId"].tiered.tiered_price.tiers[0].unit_price.amount #=> String
    #   resp.plan.definition.included_quotas["MetricId"].tiered.max_quantity #=> Integer
    #   resp.plan.definition.tax_code #=> String
    #   resp.plan.definition.payment_failure_policy.retry_attempts #=> Integer
    #   resp.plan.definition.payment_failure_policy.retry_window_days #=> Integer
    #   resp.plan.definition.payment_failure_policy.downgrade_to_plan_id #=> String
    #   resp.plan.stage #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.plan.created_at #=> Time
    #   resp.plan.updated_at #=> Time
    #   resp.plan.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdatePlan AWS API Documentation
    #
    # @overload update_plan(params = {})
    # @param [Hash] params ({})
    def update_plan(params = {}, options = {})
      req = build_request(:update_plan, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::AppMonetization')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-appmonetization'
      context[:gem_version] = '1.0.0'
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
