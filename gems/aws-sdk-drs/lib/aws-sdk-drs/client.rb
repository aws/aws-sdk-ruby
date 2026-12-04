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

module Aws::Drs
  # An API client for Drs.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::Drs::Client.new(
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

    @identifier = :drs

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
    add_plugin(Aws::Drs::Plugins::Endpoints)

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
    #   @option options [Aws::Drs::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::Drs::EndpointParameters`.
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

    # Associate a Source Network to an existing CloudFormation Stack and
    # modify launch templates to use this network. Can be used for reverting
    # to previously deployed CloudFormation stacks.
    #
    # @option params [required, String] :source_network_id
    #   The Source Network ID to associate with CloudFormation template.
    #
    # @option params [required, String] :cfn_stack_name
    #   CloudFormation template to associate with a Source Network.
    #
    # @return [Types::AssociateSourceNetworkStackResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateSourceNetworkStackResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_source_network_stack({
    #     source_network_id: "SourceNetworkID", # required
    #     cfn_stack_name: "CfnStackName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE", "CREATE_CONVERTED_SNAPSHOT"
    #   resp.job.initiated_by #=> String, one of "START_RECOVERY", "START_DRILL", "FAILBACK", "DIAGNOSTIC", "TERMINATE_RECOVERY_INSTANCES", "TARGET_ACCOUNT", "CREATE_NETWORK_RECOVERY", "UPDATE_NETWORK_RECOVERY", "ASSOCIATE_NETWORK_RECOVERY"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].recovery_instance_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs #=> Array
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_code #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.name #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.active #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.order #=> Integer
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_version #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.optional #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters #=> Hash
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].value #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.description #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].run_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #   resp.job.participating_resources #=> Array
    #   resp.job.participating_resources[0].participating_resource_id.source_network_id #=> String
    #   resp.job.participating_resources[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/AssociateSourceNetworkStack AWS API Documentation
    #
    # @overload associate_source_network_stack(params = {})
    # @param [Hash] params ({})
    def associate_source_network_stack(params = {}, options = {})
      req = build_request(:associate_source_network_stack, params)
      req.send_request(options)
    end

    # Cancels an in-progress Recovery Plan execution. Remaining steps are
    # skipped.
    #
    # @option params [required, String] :recovery_plan_execution_arn
    #   The ARN of the Recovery Plan execution to cancel.
    #
    # @return [Types::CancelRecoveryPlanExecutionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelRecoveryPlanExecutionResponse#recovery_plan_execution #recovery_plan_execution} => Types::RecoveryPlanExecution
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_recovery_plan_execution({
    #     recovery_plan_execution_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution.recovery_plan_execution_arn #=> String
    #   resp.recovery_plan_execution.recovery_plan_arn #=> String
    #   resp.recovery_plan_execution.mode #=> String, one of "DRILL", "RECOVERY"
    #   resp.recovery_plan_execution.status #=> String, one of "CREATED", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.recovery_plan_execution.started_at #=> String
    #   resp.recovery_plan_execution.completed_at #=> String
    #   resp.recovery_plan_execution.error_detail.message #=> String
    #   resp.recovery_plan_execution.error_detail.code #=> String
    #   resp.recovery_plan_execution.tags #=> Hash
    #   resp.recovery_plan_execution.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/CancelRecoveryPlanExecution AWS API Documentation
    #
    # @overload cancel_recovery_plan_execution(params = {})
    # @param [Hash] params ({})
    def cancel_recovery_plan_execution(params = {}, options = {})
      req = build_request(:cancel_recovery_plan_execution, params)
      req.send_request(options)
    end

    # Create an extended source server in the target Account based on the
    # source server in staging account.
    #
    # @option params [required, String] :source_server_arn
    #   This defines the ARN of the source server in staging Account based on
    #   which you want to create an extended source server.
    #
    # @option params [Hash<String,String>] :tags
    #   A list of tags associated with the extended source server.
    #
    # @return [Types::CreateExtendedSourceServerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateExtendedSourceServerResponse#source_server #source_server} => Types::SourceServer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_extended_source_server({
    #     source_server_arn: "SourceServerARN", # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server.source_server_id #=> String
    #   resp.source_server.arn #=> String
    #   resp.source_server.tags #=> Hash
    #   resp.source_server.tags["TagKey"] #=> String
    #   resp.source_server.recovery_instance_id #=> String
    #   resp.source_server.last_launch_result #=> String, one of "NOT_STARTED", "PENDING", "SUCCEEDED", "FAILED"
    #   resp.source_server.data_replication_info.lag_duration #=> String
    #   resp.source_server.data_replication_info.eta_date_time #=> String
    #   resp.source_server.data_replication_info.replicated_disks #=> Array
    #   resp.source_server.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.source_server.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].volume_status #=> String, one of "REGULAR", "CONTAINS_MARKETPLACE_PRODUCT_CODES", "MISSING_VOLUME_ATTRIBUTES", "MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE", "PENDING"
    #   resp.source_server.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED"
    #   resp.source_server.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.source_server.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.source_server.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.source_server.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER"
    #   resp.source_server.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.source_server.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER"
    #   resp.source_server.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.source_server.data_replication_info.staging_availability_zone #=> String
    #   resp.source_server.data_replication_info.staging_outpost_arn #=> String
    #   resp.source_server.life_cycle.added_to_service_date_time #=> String
    #   resp.source_server.life_cycle.first_byte_date_time #=> String
    #   resp.source_server.life_cycle.elapsed_replication_duration #=> String
    #   resp.source_server.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.api_call_date_time #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.job_id #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.type #=> String, one of "RECOVERY", "DRILL"
    #   resp.source_server.life_cycle.last_launch.status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.source_server.source_properties.last_updated_date_time #=> String
    #   resp.source_server.source_properties.recommended_instance_type #=> String
    #   resp.source_server.source_properties.identification_hints.fqdn #=> String
    #   resp.source_server.source_properties.identification_hints.hostname #=> String
    #   resp.source_server.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_server.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_server.source_properties.network_interfaces #=> Array
    #   resp.source_server.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_server.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_server.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_server.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_server.source_properties.disks #=> Array
    #   resp.source_server.source_properties.disks[0].device_name #=> String
    #   resp.source_server.source_properties.disks[0].bytes #=> Integer
    #   resp.source_server.source_properties.cpus #=> Array
    #   resp.source_server.source_properties.cpus[0].cores #=> Integer
    #   resp.source_server.source_properties.cpus[0].model_name #=> String
    #   resp.source_server.source_properties.ram_bytes #=> Integer
    #   resp.source_server.source_properties.os.full_string #=> String
    #   resp.source_server.source_properties.supports_nitro_instances #=> Boolean
    #   resp.source_server.source_properties.architecture #=> String, one of "x86_64", "arm64"
    #   resp.source_server.staging_area.status #=> String, one of "EXTENDED", "EXTENSION_ERROR", "NOT_EXTENDED"
    #   resp.source_server.staging_area.staging_account_id #=> String
    #   resp.source_server.staging_area.staging_source_server_arn #=> String
    #   resp.source_server.staging_area.error_message #=> String
    #   resp.source_server.source_cloud_properties.origin_account_id #=> String
    #   resp.source_server.source_cloud_properties.origin_region #=> String
    #   resp.source_server.source_cloud_properties.origin_availability_zone #=> String
    #   resp.source_server.source_cloud_properties.source_outpost_arn #=> String
    #   resp.source_server.replication_direction #=> String, one of "FAILOVER", "FAILBACK"
    #   resp.source_server.reversed_direction_source_server_arn #=> String
    #   resp.source_server.source_network_id #=> String
    #   resp.source_server.agent_version #=> String
    #   resp.source_server.multi_az_enabled_type #=> String, one of "MULTI_AZ_ENABLED_VOLUME"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/CreateExtendedSourceServer AWS API Documentation
    #
    # @overload create_extended_source_server(params = {})
    # @param [Hash] params ({})
    def create_extended_source_server(params = {}, options = {})
      req = build_request(:create_extended_source_server, params)
      req.send_request(options)
    end

    # Creates a new Launch Configuration Template.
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
    #   Copy private IP.
    #
    # @option params [Boolean] :copy_tags
    #   Copy tags.
    #
    # @option params [Types::Licensing] :licensing
    #   Licensing.
    #
    # @option params [String] :export_bucket_arn
    #   S3 bucket ARN to export Source Network templates.
    #
    # @option params [Boolean] :post_launch_enabled
    #   Whether we want to activate post-launch actions.
    #
    # @option params [Boolean] :launch_into_source_instance
    #   DRS will set the 'launch into instance ID' of any source server when
    #   performing a drill, recovery or failback to the previous region or
    #   availability zone, using the instance ID of the source instance.
    #
    # @option params [String] :recovery_mode
    #   Recovery mode.
    #
    # @return [Types::CreateLaunchConfigurationTemplateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateLaunchConfigurationTemplateResponse#launch_configuration_template #launch_configuration_template} => Types::LaunchConfigurationTemplate
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_launch_configuration_template({
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     launch_disposition: "STOPPED", # accepts STOPPED, STARTED
    #     target_instance_type_right_sizing_method: "NONE", # accepts NONE, BASIC, IN_AWS
    #     copy_private_ip: false,
    #     copy_tags: false,
    #     licensing: {
    #       os_byol: false,
    #     },
    #     export_bucket_arn: "ARN",
    #     post_launch_enabled: false,
    #     launch_into_source_instance: false,
    #     recovery_mode: "FAST", # accepts FAST, OPTIMAL
    #   })
    #
    # @example Response structure
    #
    #   resp.launch_configuration_template.launch_configuration_template_id #=> String
    #   resp.launch_configuration_template.arn #=> String
    #   resp.launch_configuration_template.tags #=> Hash
    #   resp.launch_configuration_template.tags["TagKey"] #=> String
    #   resp.launch_configuration_template.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.launch_configuration_template.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC", "IN_AWS"
    #   resp.launch_configuration_template.copy_private_ip #=> Boolean
    #   resp.launch_configuration_template.copy_tags #=> Boolean
    #   resp.launch_configuration_template.licensing.os_byol #=> Boolean
    #   resp.launch_configuration_template.export_bucket_arn #=> String
    #   resp.launch_configuration_template.post_launch_enabled #=> Boolean
    #   resp.launch_configuration_template.launch_into_source_instance #=> Boolean
    #   resp.launch_configuration_template.recovery_mode #=> String, one of "FAST", "OPTIMAL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/CreateLaunchConfigurationTemplate AWS API Documentation
    #
    # @overload create_launch_configuration_template(params = {})
    # @param [Hash] params ({})
    def create_launch_configuration_template(params = {}, options = {})
      req = build_request(:create_launch_configuration_template, params)
      req.send_request(options)
    end

    # Creates a Recovery Plan to orchestrate multi-server disaster recovery.
    #
    # @option params [required, String] :name
    #   The name of a Recovery Plan.
    #
    # @option params [String] :description
    #   The description of a Recovery Plan.
    #
    # @option params [String] :client_token
    #   A unique string provided to ensure request idempotency.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the Recovery Plan.
    #
    # @return [Types::CreateRecoveryPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateRecoveryPlanResponse#recovery_plan #recovery_plan} => Types::RecoveryPlan
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_recovery_plan({
    #     name: "RecoveryPlanName", # required
    #     description: "RecoveryPlanDescription",
    #     client_token: "ClientIdempotencyToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan.recovery_plan_arn #=> String
    #   resp.recovery_plan.name #=> String
    #   resp.recovery_plan.description #=> String
    #   resp.recovery_plan.status #=> String, one of "ACTIVE", "INVALID"
    #   resp.recovery_plan.created_at #=> String
    #   resp.recovery_plan.updated_at #=> String
    #   resp.recovery_plan.tags #=> Hash
    #   resp.recovery_plan.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/CreateRecoveryPlan AWS API Documentation
    #
    # @overload create_recovery_plan(params = {})
    # @param [Hash] params ({})
    def create_recovery_plan(params = {}, options = {})
      req = build_request(:create_recovery_plan, params)
      req.send_request(options)
    end

    # Creates a step in a Recovery Plan. A step is either `SERVER` type
    # (servers to recover in parallel) or `WAIT` type (timed pause between
    # steps).
    #
    # @option params [required, String] :recovery_plan_arn
    #   The ARN of the Recovery Plan to add the step to.
    #
    # @option params [required, String] :step_name
    #   The name of a Recovery Plan Step.
    #
    # @option params [Integer] :step_order
    #   The order of a step within a Recovery Plan (1-based).
    #
    # @option params [required, Types::RecoveryPlanStepConfiguration] :configuration
    #   Type-specific configuration for a recovery plan step. Exactly one
    #   member must be set.
    #
    # @option params [String] :client_token
    #   A unique string provided to ensure request idempotency.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateRecoveryPlanStepResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateRecoveryPlanStepResponse#recovery_plan_step #recovery_plan_step} => Types::RecoveryPlanStep
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_recovery_plan_step({
    #     recovery_plan_arn: "StrictDRSARN", # required
    #     step_name: "RecoveryPlanStepName", # required
    #     step_order: 1,
    #     configuration: { # required
    #       server_step_configuration: {
    #         servers: [ # required
    #           {
    #             server_arn: "SourceServerARN", # required
    #             impact_level: "CRITICAL", # accepts CRITICAL, OPTIONAL
    #           },
    #         ],
    #       },
    #       wait_step_configuration: {
    #         wait_duration_minutes: 1, # required
    #       },
    #     },
    #     client_token: "ClientIdempotencyToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_step.recovery_plan_step_arn #=> String
    #   resp.recovery_plan_step.step_order #=> Integer
    #   resp.recovery_plan_step.step_name #=> String
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers #=> Array
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_step.configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_step.created_at #=> String
    #   resp.recovery_plan_step.updated_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/CreateRecoveryPlanStep AWS API Documentation
    #
    # @overload create_recovery_plan_step(params = {})
    # @param [Hash] params ({})
    def create_recovery_plan_step(params = {}, options = {})
      req = build_request(:create_recovery_plan_step, params)
      req.send_request(options)
    end

    # Creates a new ReplicationConfigurationTemplate.
    #
    # @option params [required, String] :staging_area_subnet_id
    #   The subnet to be used by the replication staging area.
    #
    # @option params [Boolean] :associate_default_security_group
    #   Whether to associate the default Elastic Disaster Recovery Security
    #   group with the Replication Configuration Template.
    #
    # @option params [required, Array<String>] :replication_servers_security_groups_i_ds
    #   The security group IDs that will be used by the replication server.
    #
    # @option params [String] :replication_server_instance_type
    #   The instance type to be used for the replication server.
    #
    # @option params [Boolean] :use_dedicated_replication_server
    #   Whether to use a dedicated Replication Server in the replication
    #   staging area.
    #
    # @option params [String] :default_large_staging_disk_type
    #   The Staging Disk EBS volume type to be used during replication.
    #
    # @option params [required, String] :ebs_encryption
    #   The type of EBS encryption to be used during replication.
    #
    # @option params [String] :ebs_encryption_key_arn
    #   The ARN of the EBS encryption key to be used during replication.
    #
    # @option params [required, Integer] :bandwidth_throttling
    #   Configure bandwidth throttling for the outbound data transfer rate of
    #   the Source Server in Mbps.
    #
    # @option params [String] :data_plane_routing
    #   The data plane routing mechanism that will be used for replication.
    #
    # @option params [Boolean] :create_public_ip
    #   Whether to create a Public IP for the Recovery Instance by default.
    #
    # @option params [required, Hash<String,String>] :staging_area_tags
    #   A set of tags to be associated with all resources created in the
    #   replication staging area: EC2 replication server, EBS volumes, EBS
    #   snapshots, etc.
    #
    # @option params [required, Array<Types::PITPolicyRule>] :pit_policy
    #   The Point in time (PIT) policy to manage snapshots taken during
    #   replication.
    #
    # @option params [Hash<String,String>] :tags
    #   A set of tags to be associated with the Replication Configuration
    #   Template resource.
    #
    # @option params [Boolean] :auto_replicate_new_disks
    #   Whether to allow the AWS replication agent to automatically replicate
    #   newly added disks.
    #
    # @option params [String] :internet_protocol
    #   Which version of the Internet Protocol to use for replication of data.
    #   (IPv4 or IPv6)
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
    #   * {Types::ReplicationConfigurationTemplate#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfigurationTemplate#pit_policy #pit_policy} => Array&lt;Types::PITPolicyRule&gt;
    #   * {Types::ReplicationConfigurationTemplate#auto_replicate_new_disks #auto_replicate_new_disks} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#internet_protocol #internet_protocol} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_replication_configuration_template({
    #     staging_area_subnet_id: "SubnetID", # required
    #     associate_default_security_group: false,
    #     replication_servers_security_groups_i_ds: ["SecurityGroupID"], # required
    #     replication_server_instance_type: "EC2InstanceType",
    #     use_dedicated_replication_server: false,
    #     default_large_staging_disk_type: "GP2", # accepts GP2, GP3, ST1, AUTO
    #     ebs_encryption: "DEFAULT", # required, accepts DEFAULT, CUSTOM, NONE
    #     ebs_encryption_key_arn: "ARN",
    #     bandwidth_throttling: 1, # required
    #     data_plane_routing: "PRIVATE_IP", # accepts PRIVATE_IP, PUBLIC_IP
    #     create_public_ip: false,
    #     staging_area_tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #     pit_policy: [ # required
    #       {
    #         rule_id: 1,
    #         units: "MINUTE", # required, accepts MINUTE, HOUR, DAY
    #         interval: 1, # required
    #         retention_duration: 1, # required
    #         enabled: false,
    #       },
    #     ],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     auto_replicate_new_disks: false,
    #     internet_protocol: "IPV4", # accepts IPV4, IPV6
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
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "GP3", "ST1", "AUTO"
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM", "NONE"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.pit_policy #=> Array
    #   resp.pit_policy[0].rule_id #=> Integer
    #   resp.pit_policy[0].units #=> String, one of "MINUTE", "HOUR", "DAY"
    #   resp.pit_policy[0].interval #=> Integer
    #   resp.pit_policy[0].retention_duration #=> Integer
    #   resp.pit_policy[0].enabled #=> Boolean
    #   resp.auto_replicate_new_disks #=> Boolean
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/CreateReplicationConfigurationTemplate AWS API Documentation
    #
    # @overload create_replication_configuration_template(params = {})
    # @param [Hash] params ({})
    def create_replication_configuration_template(params = {}, options = {})
      req = build_request(:create_replication_configuration_template, params)
      req.send_request(options)
    end

    # Create a new Source Network resource for a provided VPC ID.
    #
    # @option params [required, String] :vpc_id
    #   Which VPC ID to protect.
    #
    # @option params [required, String] :origin_account_id
    #   Account containing the VPC to protect.
    #
    # @option params [required, String] :origin_region
    #   Region containing the VPC to protect.
    #
    # @option params [Hash<String,String>] :tags
    #   A set of tags to be associated with the Source Network resource.
    #
    # @return [Types::CreateSourceNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSourceNetworkResponse#source_network_id #source_network_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_source_network({
    #     vpc_id: "VpcID", # required
    #     origin_account_id: "AccountID", # required
    #     origin_region: "AwsRegion", # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.source_network_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/CreateSourceNetwork AWS API Documentation
    #
    # @overload create_source_network(params = {})
    # @param [Hash] params ({})
    def create_source_network(params = {}, options = {})
      req = build_request(:create_source_network, params)
      req.send_request(options)
    end

    # Deletes a single Job by ID.
    #
    # @option params [required, String] :job_id
    #   The ID of the Job to be deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_job({
    #     job_id: "JobID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteJob AWS API Documentation
    #
    # @overload delete_job(params = {})
    # @param [Hash] params ({})
    def delete_job(params = {}, options = {})
      req = build_request(:delete_job, params)
      req.send_request(options)
    end

    # Deletes a resource launch action.
    #
    # @option params [required, String] :resource_id
    #   Launch configuration template Id or Source Server Id
    #
    # @option params [required, String] :action_id
    #   Launch action Id.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_launch_action({
    #     resource_id: "LaunchActionResourceId", # required
    #     action_id: "LaunchActionId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteLaunchAction AWS API Documentation
    #
    # @overload delete_launch_action(params = {})
    # @param [Hash] params ({})
    def delete_launch_action(params = {}, options = {})
      req = build_request(:delete_launch_action, params)
      req.send_request(options)
    end

    # Deletes a single Launch Configuration Template by ID.
    #
    # @option params [required, String] :launch_configuration_template_id
    #   The ID of the Launch Configuration Template to be deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_launch_configuration_template({
    #     launch_configuration_template_id: "LaunchConfigurationTemplateID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteLaunchConfigurationTemplate AWS API Documentation
    #
    # @overload delete_launch_configuration_template(params = {})
    # @param [Hash] params ({})
    def delete_launch_configuration_template(params = {}, options = {})
      req = build_request(:delete_launch_configuration_template, params)
      req.send_request(options)
    end

    # Deletes a single Recovery Instance by ID. This deletes the Recovery
    # Instance resource from Elastic Disaster Recovery. The Recovery
    # Instance must be disconnected first in order to delete it.
    #
    # @option params [required, String] :recovery_instance_id
    #   The ID of the Recovery Instance to be deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_recovery_instance({
    #     recovery_instance_id: "RecoveryInstanceID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteRecoveryInstance AWS API Documentation
    #
    # @overload delete_recovery_instance(params = {})
    # @param [Hash] params ({})
    def delete_recovery_instance(params = {}, options = {})
      req = build_request(:delete_recovery_instance, params)
      req.send_request(options)
    end

    # Deletes a Recovery Plan. Cannot delete a plan that has an execution in
    # a non-terminal status (`CREATED`, `IN_PROGRESS`).
    #
    # @option params [required, String] :recovery_plan_arn
    #   The ARN of the Recovery Plan to delete.
    #
    # @return [Types::DeleteRecoveryPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteRecoveryPlanResponse#recovery_plan_arn #recovery_plan_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_recovery_plan({
    #     recovery_plan_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteRecoveryPlan AWS API Documentation
    #
    # @overload delete_recovery_plan(params = {})
    # @param [Hash] params ({})
    def delete_recovery_plan(params = {}, options = {})
      req = build_request(:delete_recovery_plan, params)
      req.send_request(options)
    end

    # Deletes a Recovery Plan execution record. Must be in a terminal
    # status.
    #
    # @option params [required, String] :recovery_plan_execution_arn
    #   The ARN of the Recovery Plan execution to delete.
    #
    # @return [Types::DeleteRecoveryPlanExecutionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteRecoveryPlanExecutionResponse#recovery_plan_execution_arn #recovery_plan_execution_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_recovery_plan_execution({
    #     recovery_plan_execution_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteRecoveryPlanExecution AWS API Documentation
    #
    # @overload delete_recovery_plan_execution(params = {})
    # @param [Hash] params ({})
    def delete_recovery_plan_execution(params = {}, options = {})
      req = build_request(:delete_recovery_plan_execution, params)
      req.send_request(options)
    end

    # Deletes a step from a Recovery Plan.
    #
    # @option params [required, String] :recovery_plan_step_arn
    #   The ARN of the Recovery Plan step to delete.
    #
    # @return [Types::DeleteRecoveryPlanStepResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteRecoveryPlanStepResponse#recovery_plan_step_arn #recovery_plan_step_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_recovery_plan_step({
    #     recovery_plan_step_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_step_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteRecoveryPlanStep AWS API Documentation
    #
    # @overload delete_recovery_plan_step(params = {})
    # @param [Hash] params ({})
    def delete_recovery_plan_step(params = {}, options = {})
      req = build_request(:delete_recovery_plan_step, params)
      req.send_request(options)
    end

    # Deletes a single Replication Configuration Template by ID
    #
    # @option params [required, String] :replication_configuration_template_id
    #   The ID of the Replication Configuration Template to be deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_replication_configuration_template({
    #     replication_configuration_template_id: "ReplicationConfigurationTemplateID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteReplicationConfigurationTemplate AWS API Documentation
    #
    # @overload delete_replication_configuration_template(params = {})
    # @param [Hash] params ({})
    def delete_replication_configuration_template(params = {}, options = {})
      req = build_request(:delete_replication_configuration_template, params)
      req.send_request(options)
    end

    # Delete Source Network resource.
    #
    # @option params [required, String] :source_network_id
    #   ID of the Source Network to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_source_network({
    #     source_network_id: "SourceNetworkID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteSourceNetwork AWS API Documentation
    #
    # @overload delete_source_network(params = {})
    # @param [Hash] params ({})
    def delete_source_network(params = {}, options = {})
      req = build_request(:delete_source_network, params)
      req.send_request(options)
    end

    # Deletes a single Source Server by ID. The Source Server must be
    # disconnected first.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server to be deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_source_server({
    #     source_server_id: "SourceServerID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DeleteSourceServer AWS API Documentation
    #
    # @overload delete_source_server(params = {})
    # @param [Hash] params ({})
    def delete_source_server(params = {}, options = {})
      req = build_request(:delete_source_server, params)
      req.send_request(options)
    end

    # Retrieves a detailed Job log with pagination.
    #
    # @option params [required, String] :job_id
    #   The ID of the Job for which Job log items will be retrieved.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Job log items to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next Job log items to retrieve.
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
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].log_date_time #=> String
    #   resp.items[0].event #=> String, one of "JOB_START", "SERVER_SKIPPED", "CLEANUP_START", "CLEANUP_END", "CLEANUP_FAIL", "SNAPSHOT_START", "SNAPSHOT_END", "SNAPSHOT_FAIL", "USING_PREVIOUS_SNAPSHOT", "USING_PREVIOUS_SNAPSHOT_FAILED", "CONVERSION_START", "CONVERSION_END", "CONVERSION_FAIL", "LAUNCH_START", "LAUNCH_FAILED", "JOB_CANCEL", "JOB_END", "DEPLOY_NETWORK_CONFIGURATION_START", "DEPLOY_NETWORK_CONFIGURATION_END", "DEPLOY_NETWORK_CONFIGURATION_FAILED", "UPDATE_NETWORK_CONFIGURATION_START", "UPDATE_NETWORK_CONFIGURATION_END", "UPDATE_NETWORK_CONFIGURATION_FAILED", "UPDATE_LAUNCH_TEMPLATE_START", "UPDATE_LAUNCH_TEMPLATE_END", "UPDATE_LAUNCH_TEMPLATE_FAILED", "NETWORK_RECOVERY_FAIL"
    #   resp.items[0].event_data.source_server_id #=> String
    #   resp.items[0].event_data.conversion_server_id #=> String
    #   resp.items[0].event_data.target_instance_id #=> String
    #   resp.items[0].event_data.raw_error #=> String
    #   resp.items[0].event_data.conversion_properties.volume_to_conversion_map #=> Hash
    #   resp.items[0].event_data.conversion_properties.volume_to_conversion_map["LargeBoundedString"] #=> Hash
    #   resp.items[0].event_data.conversion_properties.volume_to_conversion_map["LargeBoundedString"]["EbsSnapshot"] #=> String
    #   resp.items[0].event_data.conversion_properties.root_volume_name #=> String
    #   resp.items[0].event_data.conversion_properties.force_uefi #=> Boolean
    #   resp.items[0].event_data.conversion_properties.data_timestamp #=> String
    #   resp.items[0].event_data.conversion_properties.volume_to_volume_size #=> Hash
    #   resp.items[0].event_data.conversion_properties.volume_to_volume_size["LargeBoundedString"] #=> Integer
    #   resp.items[0].event_data.conversion_properties.volume_to_product_codes #=> Hash
    #   resp.items[0].event_data.conversion_properties.volume_to_product_codes["LargeBoundedString"] #=> Array
    #   resp.items[0].event_data.conversion_properties.volume_to_product_codes["LargeBoundedString"][0].product_code_id #=> String
    #   resp.items[0].event_data.conversion_properties.volume_to_product_codes["LargeBoundedString"][0].product_code_mode #=> String, one of "ENABLED", "DISABLED"
    #   resp.items[0].event_data.event_resource_data.source_network_data.source_network_id #=> String
    #   resp.items[0].event_data.event_resource_data.source_network_data.source_vpc #=> String
    #   resp.items[0].event_data.event_resource_data.source_network_data.target_vpc #=> String
    #   resp.items[0].event_data.event_resource_data.source_network_data.stack_name #=> String
    #   resp.items[0].event_data.attempt_count #=> Integer
    #   resp.items[0].event_data.max_attempts_count #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeJobLogItems AWS API Documentation
    #
    # @overload describe_job_log_items(params = {})
    # @param [Hash] params ({})
    def describe_job_log_items(params = {}, options = {})
      req = build_request(:describe_job_log_items, params)
      req.send_request(options)
    end

    # Returns a list of Jobs. Use the JobsID and fromDate and toDate filters
    # to limit which jobs are returned. The response is sorted by
    # creationDataTime - latest date first. Jobs are created by the
    # StartRecovery, TerminateRecoveryInstances and StartFailbackLaunch
    # APIs. Jobs are also created by DiagnosticLaunch and
    # TerminateDiagnosticInstances, which are APIs available only to
    # *Support* and only used in response to relevant support tickets.
    #
    # @option params [Types::DescribeJobsRequestFilters] :filters
    #   A set of filters by which to return Jobs.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Jobs to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next Job to retrieve.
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
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].job_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].type #=> String, one of "LAUNCH", "TERMINATE", "CREATE_CONVERTED_SNAPSHOT"
    #   resp.items[0].initiated_by #=> String, one of "START_RECOVERY", "START_DRILL", "FAILBACK", "DIAGNOSTIC", "TERMINATE_RECOVERY_INSTANCES", "TARGET_ACCOUNT", "CREATE_NETWORK_RECOVERY", "UPDATE_NETWORK_RECOVERY", "ASSOCIATE_NETWORK_RECOVERY"
    #   resp.items[0].creation_date_time #=> String
    #   resp.items[0].end_date_time #=> String
    #   resp.items[0].status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.items[0].participating_servers #=> Array
    #   resp.items[0].participating_servers[0].source_server_id #=> String
    #   resp.items[0].participating_servers[0].recovery_instance_id #=> String
    #   resp.items[0].participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.items[0].participating_servers[0].launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs #=> Array
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.action_id #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.action_code #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.name #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.active #=> Boolean
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.order #=> Integer
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.action_version #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.optional #=> Boolean
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.parameters #=> Hash
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].value #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.description #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].action.category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].run_id #=> String
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.items[0].participating_servers[0].launch_actions_status.runs[0].failure_reason #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].participating_resources #=> Array
    #   resp.items[0].participating_resources[0].participating_resource_id.source_network_id #=> String
    #   resp.items[0].participating_resources[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeJobs AWS API Documentation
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
    #   The token of the next Launch Configuration Template to retrieve.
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
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.items[0].target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC", "IN_AWS"
    #   resp.items[0].copy_private_ip #=> Boolean
    #   resp.items[0].copy_tags #=> Boolean
    #   resp.items[0].licensing.os_byol #=> Boolean
    #   resp.items[0].export_bucket_arn #=> String
    #   resp.items[0].post_launch_enabled #=> Boolean
    #   resp.items[0].launch_into_source_instance #=> Boolean
    #   resp.items[0].recovery_mode #=> String, one of "FAST", "OPTIMAL"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeLaunchConfigurationTemplates AWS API Documentation
    #
    # @overload describe_launch_configuration_templates(params = {})
    # @param [Hash] params ({})
    def describe_launch_configuration_templates(params = {}, options = {})
      req = build_request(:describe_launch_configuration_templates, params)
      req.send_request(options)
    end

    # Lists all Recovery Instances or multiple Recovery Instances by ID.
    #
    # @option params [Types::DescribeRecoveryInstancesRequestFilters] :filters
    #   A set of filters by which to return Recovery Instances.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Recovery Instances to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next Recovery Instance to retrieve.
    #
    # @return [Types::DescribeRecoveryInstancesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeRecoveryInstancesResponse#next_token #next_token} => String
    #   * {Types::DescribeRecoveryInstancesResponse#items #items} => Array&lt;Types::RecoveryInstance&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_recovery_instances({
    #     filters: {
    #       recovery_instance_i_ds: ["RecoveryInstanceID"],
    #       source_server_i_ds: ["SourceServerID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.items #=> Array
    #   resp.items[0].ec2_instance_id #=> String
    #   resp.items[0].ec2_instance_state #=> String, one of "PENDING", "RUNNING", "STOPPING", "STOPPED", "SHUTTING-DOWN", "TERMINATED", "NOT_FOUND"
    #   resp.items[0].job_id #=> String
    #   resp.items[0].recovery_instance_id #=> String
    #   resp.items[0].source_server_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].failback.failback_client_id #=> String
    #   resp.items[0].failback.failback_job_id #=> String
    #   resp.items[0].failback.failback_initiation_time #=> String
    #   resp.items[0].failback.state #=> String, one of "FAILBACK_NOT_STARTED", "FAILBACK_IN_PROGRESS", "FAILBACK_READY_FOR_LAUNCH", "FAILBACK_COMPLETED", "FAILBACK_ERROR", "FAILBACK_NOT_READY_FOR_LAUNCH", "FAILBACK_LAUNCH_STATE_NOT_AVAILABLE"
    #   resp.items[0].failback.agent_last_seen_by_service_date_time #=> String
    #   resp.items[0].failback.failback_client_last_seen_by_service_date_time #=> String
    #   resp.items[0].failback.failback_to_original_server #=> Boolean
    #   resp.items[0].failback.first_byte_date_time #=> String
    #   resp.items[0].failback.elapsed_replication_duration #=> String
    #   resp.items[0].failback.failback_launch_type #=> String, one of "RECOVERY", "DRILL"
    #   resp.items[0].data_replication_info.lag_duration #=> String
    #   resp.items[0].data_replication_info.eta_date_time #=> String
    #   resp.items[0].data_replication_info.replicated_disks #=> Array
    #   resp.items[0].data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.items[0].data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED", "REPLICATION_STATE_NOT_AVAILABLE", "NOT_STARTED"
    #   resp.items[0].data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.items[0].data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.items[0].data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "LINK_FAILBACK_CLIENT_WITH_RECOVERY_INSTANCE", "COMPLETE_VOLUME_MAPPING", "ESTABLISH_RECOVERY_INSTANCE_COMMUNICATION", "DOWNLOAD_REPLICATION_SOFTWARE_TO_FAILBACK_CLIENT", "CONFIGURE_REPLICATION_SOFTWARE", "PAIR_AGENT_WITH_REPLICATION_SOFTWARE", "ESTABLISH_AGENT_REPLICATOR_SOFTWARE_COMMUNICATION", "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER"
    #   resp.items[0].data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.items[0].data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "FAILBACK_CLIENT_NOT_SEEN", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_ESTABLISH_RECOVERY_INSTANCE_COMMUNICATION", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE_TO_FAILBACK_CLIENT", "FAILED_TO_CONFIGURE_REPLICATION_SOFTWARE", "FAILED_TO_PAIR_AGENT_WITH_REPLICATION_SOFTWARE", "FAILED_TO_ESTABLISH_AGENT_REPLICATOR_SOFTWARE_COMMUNICATION", "FAILED_GETTING_REPLICATION_STATE", "SNAPSHOTS_FAILURE", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER"
    #   resp.items[0].data_replication_info.data_replication_error.raw_error #=> String
    #   resp.items[0].data_replication_info.staging_availability_zone #=> String
    #   resp.items[0].data_replication_info.staging_outpost_arn #=> String
    #   resp.items[0].recovery_instance_properties.last_updated_date_time #=> String
    #   resp.items[0].recovery_instance_properties.identification_hints.fqdn #=> String
    #   resp.items[0].recovery_instance_properties.identification_hints.hostname #=> String
    #   resp.items[0].recovery_instance_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.items[0].recovery_instance_properties.identification_hints.aws_instance_id #=> String
    #   resp.items[0].recovery_instance_properties.network_interfaces #=> Array
    #   resp.items[0].recovery_instance_properties.network_interfaces[0].mac_address #=> String
    #   resp.items[0].recovery_instance_properties.network_interfaces[0].ips #=> Array
    #   resp.items[0].recovery_instance_properties.network_interfaces[0].ips[0] #=> String
    #   resp.items[0].recovery_instance_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.items[0].recovery_instance_properties.disks #=> Array
    #   resp.items[0].recovery_instance_properties.disks[0].internal_device_name #=> String
    #   resp.items[0].recovery_instance_properties.disks[0].bytes #=> Integer
    #   resp.items[0].recovery_instance_properties.disks[0].ebs_volume_id #=> String
    #   resp.items[0].recovery_instance_properties.cpus #=> Array
    #   resp.items[0].recovery_instance_properties.cpus[0].cores #=> Integer
    #   resp.items[0].recovery_instance_properties.cpus[0].model_name #=> String
    #   resp.items[0].recovery_instance_properties.ram_bytes #=> Integer
    #   resp.items[0].recovery_instance_properties.os.full_string #=> String
    #   resp.items[0].point_in_time_snapshot_date_time #=> String
    #   resp.items[0].is_drill #=> Boolean
    #   resp.items[0].origin_environment #=> String, one of "ON_PREMISES", "AWS"
    #   resp.items[0].origin_availability_zone #=> String
    #   resp.items[0].agent_version #=> String
    #   resp.items[0].source_outpost_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeRecoveryInstances AWS API Documentation
    #
    # @overload describe_recovery_instances(params = {})
    # @param [Hash] params ({})
    def describe_recovery_instances(params = {}, options = {})
      req = build_request(:describe_recovery_instances, params)
      req.send_request(options)
    end

    # Lists all Recovery Snapshots for a single Source Server.
    #
    # @option params [required, String] :source_server_id
    #   Filter Recovery Snapshots by Source Server ID.
    #
    # @option params [Types::DescribeRecoverySnapshotsRequestFilters] :filters
    #   A set of filters by which to return Recovery Snapshots.
    #
    # @option params [String] :order
    #   The sorted ordering by which to return Recovery Snapshots.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Recovery Snapshots to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next Recovery Snapshot to retrieve.
    #
    # @return [Types::DescribeRecoverySnapshotsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeRecoverySnapshotsResponse#items #items} => Array&lt;Types::RecoverySnapshot&gt;
    #   * {Types::DescribeRecoverySnapshotsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_recovery_snapshots({
    #     source_server_id: "SourceServerID", # required
    #     filters: {
    #       from_date_time: "ISO8601DatetimeString",
    #       to_date_time: "ISO8601DatetimeString",
    #     },
    #     order: "ASC", # accepts ASC, DESC
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].snapshot_id #=> String
    #   resp.items[0].source_server_id #=> String
    #   resp.items[0].expected_timestamp #=> String
    #   resp.items[0].timestamp #=> String
    #   resp.items[0].ebs_snapshots #=> Array
    #   resp.items[0].ebs_snapshots[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeRecoverySnapshots AWS API Documentation
    #
    # @overload describe_recovery_snapshots(params = {})
    # @param [Hash] params ({})
    def describe_recovery_snapshots(params = {}, options = {})
      req = build_request(:describe_recovery_snapshots, params)
      req.send_request(options)
    end

    # Lists all ReplicationConfigurationTemplates, filtered by Source Server
    # IDs.
    #
    # @option params [Array<String>] :replication_configuration_template_i_ds
    #   The IDs of the Replication Configuration Templates to retrieve. An
    #   empty list means all Replication Configuration Templates.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Replication Configuration Templates to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next Replication Configuration Template to retrieve.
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
    #   resp.items[0].default_large_staging_disk_type #=> String, one of "GP2", "GP3", "ST1", "AUTO"
    #   resp.items[0].ebs_encryption #=> String, one of "DEFAULT", "CUSTOM", "NONE"
    #   resp.items[0].ebs_encryption_key_arn #=> String
    #   resp.items[0].bandwidth_throttling #=> Integer
    #   resp.items[0].data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.items[0].create_public_ip #=> Boolean
    #   resp.items[0].staging_area_tags #=> Hash
    #   resp.items[0].staging_area_tags["TagKey"] #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].pit_policy #=> Array
    #   resp.items[0].pit_policy[0].rule_id #=> Integer
    #   resp.items[0].pit_policy[0].units #=> String, one of "MINUTE", "HOUR", "DAY"
    #   resp.items[0].pit_policy[0].interval #=> Integer
    #   resp.items[0].pit_policy[0].retention_duration #=> Integer
    #   resp.items[0].pit_policy[0].enabled #=> Boolean
    #   resp.items[0].auto_replicate_new_disks #=> Boolean
    #   resp.items[0].internet_protocol #=> String, one of "IPV4", "IPV6"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeReplicationConfigurationTemplates AWS API Documentation
    #
    # @overload describe_replication_configuration_templates(params = {})
    # @param [Hash] params ({})
    def describe_replication_configuration_templates(params = {}, options = {})
      req = build_request(:describe_replication_configuration_templates, params)
      req.send_request(options)
    end

    # Lists all Source Networks or multiple Source Networks filtered by ID.
    #
    # @option params [Types::DescribeSourceNetworksRequestFilters] :filters
    #   A set of filters by which to return Source Networks.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Source Networks to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next Source Networks to retrieve.
    #
    # @return [Types::DescribeSourceNetworksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeSourceNetworksResponse#items #items} => Array&lt;Types::SourceNetwork&gt;
    #   * {Types::DescribeSourceNetworksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_source_networks({
    #     filters: {
    #       source_network_i_ds: ["SourceNetworkID"],
    #       origin_account_id: "AccountID",
    #       origin_region: "AwsRegion",
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].source_network_id #=> String
    #   resp.items[0].source_vpc_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].replication_status #=> String, one of "STOPPED", "IN_PROGRESS", "PROTECTED", "ERROR"
    #   resp.items[0].replication_status_details #=> String
    #   resp.items[0].cfn_stack_name #=> String
    #   resp.items[0].source_region #=> String
    #   resp.items[0].source_account_id #=> String
    #   resp.items[0].last_recovery.api_call_date_time #=> Time
    #   resp.items[0].last_recovery.job_id #=> String
    #   resp.items[0].last_recovery.last_recovery_result #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCESS", "FAIL", "PARTIAL_SUCCESS", "ASSOCIATE_SUCCESS", "ASSOCIATE_FAIL"
    #   resp.items[0].launched_vpc_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeSourceNetworks AWS API Documentation
    #
    # @overload describe_source_networks(params = {})
    # @param [Hash] params ({})
    def describe_source_networks(params = {}, options = {})
      req = build_request(:describe_source_networks, params)
      req.send_request(options)
    end

    # Lists all Source Servers or multiple Source Servers filtered by ID.
    #
    # @option params [Types::DescribeSourceServersRequestFilters] :filters
    #   A set of filters by which to return Source Servers.
    #
    # @option params [Integer] :max_results
    #   Maximum number of Source Servers to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next Source Server to retrieve.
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
    #       hardware_id: "BoundedString",
    #       staging_account_i_ds: ["AccountID"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].source_server_id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.items[0].recovery_instance_id #=> String
    #   resp.items[0].last_launch_result #=> String, one of "NOT_STARTED", "PENDING", "SUCCEEDED", "FAILED"
    #   resp.items[0].data_replication_info.lag_duration #=> String
    #   resp.items[0].data_replication_info.eta_date_time #=> String
    #   resp.items[0].data_replication_info.replicated_disks #=> Array
    #   resp.items[0].data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.items[0].data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.items[0].data_replication_info.replicated_disks[0].volume_status #=> String, one of "REGULAR", "CONTAINS_MARKETPLACE_PRODUCT_CODES", "MISSING_VOLUME_ATTRIBUTES", "MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE", "PENDING"
    #   resp.items[0].data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED"
    #   resp.items[0].data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.items[0].data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.items[0].data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.items[0].data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER"
    #   resp.items[0].data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.items[0].data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER"
    #   resp.items[0].data_replication_info.data_replication_error.raw_error #=> String
    #   resp.items[0].data_replication_info.staging_availability_zone #=> String
    #   resp.items[0].data_replication_info.staging_outpost_arn #=> String
    #   resp.items[0].life_cycle.added_to_service_date_time #=> String
    #   resp.items[0].life_cycle.first_byte_date_time #=> String
    #   resp.items[0].life_cycle.elapsed_replication_duration #=> String
    #   resp.items[0].life_cycle.last_seen_by_service_date_time #=> String
    #   resp.items[0].life_cycle.last_launch.initiated.api_call_date_time #=> String
    #   resp.items[0].life_cycle.last_launch.initiated.job_id #=> String
    #   resp.items[0].life_cycle.last_launch.initiated.type #=> String, one of "RECOVERY", "DRILL"
    #   resp.items[0].life_cycle.last_launch.status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.items[0].source_properties.last_updated_date_time #=> String
    #   resp.items[0].source_properties.recommended_instance_type #=> String
    #   resp.items[0].source_properties.identification_hints.fqdn #=> String
    #   resp.items[0].source_properties.identification_hints.hostname #=> String
    #   resp.items[0].source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.items[0].source_properties.identification_hints.aws_instance_id #=> String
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
    #   resp.items[0].source_properties.supports_nitro_instances #=> Boolean
    #   resp.items[0].source_properties.architecture #=> String, one of "x86_64", "arm64"
    #   resp.items[0].staging_area.status #=> String, one of "EXTENDED", "EXTENSION_ERROR", "NOT_EXTENDED"
    #   resp.items[0].staging_area.staging_account_id #=> String
    #   resp.items[0].staging_area.staging_source_server_arn #=> String
    #   resp.items[0].staging_area.error_message #=> String
    #   resp.items[0].source_cloud_properties.origin_account_id #=> String
    #   resp.items[0].source_cloud_properties.origin_region #=> String
    #   resp.items[0].source_cloud_properties.origin_availability_zone #=> String
    #   resp.items[0].source_cloud_properties.source_outpost_arn #=> String
    #   resp.items[0].replication_direction #=> String, one of "FAILOVER", "FAILBACK"
    #   resp.items[0].reversed_direction_source_server_arn #=> String
    #   resp.items[0].source_network_id #=> String
    #   resp.items[0].agent_version #=> String
    #   resp.items[0].multi_az_enabled_type #=> String, one of "MULTI_AZ_ENABLED_VOLUME"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DescribeSourceServers AWS API Documentation
    #
    # @overload describe_source_servers(params = {})
    # @param [Hash] params ({})
    def describe_source_servers(params = {}, options = {})
      req = build_request(:describe_source_servers, params)
      req.send_request(options)
    end

    # Disconnect a Recovery Instance from Elastic Disaster Recovery. Data
    # replication is stopped immediately. All AWS resources created by
    # Elastic Disaster Recovery for enabling the replication of the Recovery
    # Instance will be terminated / deleted within 90 minutes. If the agent
    # on the Recovery Instance has not been prevented from communicating
    # with the Elastic Disaster Recovery service, then it will receive a
    # command to uninstall itself (within approximately 10 minutes). The
    # following properties of the Recovery Instance will be changed
    # immediately: dataReplicationInfo.dataReplicationState will be set to
    # DISCONNECTED; The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.lagDuration
    # will be nullified.
    #
    # @option params [required, String] :recovery_instance_id
    #   The ID of the Recovery Instance to disconnect.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disconnect_recovery_instance({
    #     recovery_instance_id: "RecoveryInstanceID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DisconnectRecoveryInstance AWS API Documentation
    #
    # @overload disconnect_recovery_instance(params = {})
    # @param [Hash] params ({})
    def disconnect_recovery_instance(params = {}, options = {})
      req = build_request(:disconnect_recovery_instance, params)
      req.send_request(options)
    end

    # Disconnects a specific Source Server from Elastic Disaster Recovery.
    # Data replication is stopped immediately. All AWS resources created by
    # Elastic Disaster Recovery for enabling the replication of the Source
    # Server will be terminated / deleted within 90 minutes. You cannot
    # disconnect a Source Server if it has a Recovery Instance. If the agent
    # on the Source Server has not been prevented from communicating with
    # the Elastic Disaster Recovery service, then it will receive a command
    # to uninstall itself (within approximately 10 minutes). The following
    # properties of the SourceServer will be changed immediately:
    # dataReplicationInfo.dataReplicationState will be set to DISCONNECTED;
    # The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.lagDuration
    # will be nullified.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server to disconnect.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#recovery_instance_id #recovery_instance_id} => String
    #   * {Types::SourceServer#last_launch_result #last_launch_result} => String
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#staging_area #staging_area} => Types::StagingArea
    #   * {Types::SourceServer#source_cloud_properties #source_cloud_properties} => Types::SourceCloudProperties
    #   * {Types::SourceServer#replication_direction #replication_direction} => String
    #   * {Types::SourceServer#reversed_direction_source_server_arn #reversed_direction_source_server_arn} => String
    #   * {Types::SourceServer#source_network_id #source_network_id} => String
    #   * {Types::SourceServer#agent_version #agent_version} => String
    #   * {Types::SourceServer#multi_az_enabled_type #multi_az_enabled_type} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disconnect_source_server({
    #     source_server_id: "SourceServerID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.recovery_instance_id #=> String
    #   resp.last_launch_result #=> String, one of "NOT_STARTED", "PENDING", "SUCCEEDED", "FAILED"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].volume_status #=> String, one of "REGULAR", "CONTAINS_MARKETPLACE_PRODUCT_CODES", "MISSING_VOLUME_ATTRIBUTES", "MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE", "PENDING"
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.staging_availability_zone #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_launch.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_launch.initiated.job_id #=> String
    #   resp.life_cycle.last_launch.initiated.type #=> String, one of "RECOVERY", "DRILL"
    #   resp.life_cycle.last_launch.status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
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
    #   resp.source_properties.supports_nitro_instances #=> Boolean
    #   resp.source_properties.architecture #=> String, one of "x86_64", "arm64"
    #   resp.staging_area.status #=> String, one of "EXTENDED", "EXTENSION_ERROR", "NOT_EXTENDED"
    #   resp.staging_area.staging_account_id #=> String
    #   resp.staging_area.staging_source_server_arn #=> String
    #   resp.staging_area.error_message #=> String
    #   resp.source_cloud_properties.origin_account_id #=> String
    #   resp.source_cloud_properties.origin_region #=> String
    #   resp.source_cloud_properties.origin_availability_zone #=> String
    #   resp.source_cloud_properties.source_outpost_arn #=> String
    #   resp.replication_direction #=> String, one of "FAILOVER", "FAILBACK"
    #   resp.reversed_direction_source_server_arn #=> String
    #   resp.source_network_id #=> String
    #   resp.agent_version #=> String
    #   resp.multi_az_enabled_type #=> String, one of "MULTI_AZ_ENABLED_VOLUME"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/DisconnectSourceServer AWS API Documentation
    #
    # @overload disconnect_source_server(params = {})
    # @param [Hash] params ({})
    def disconnect_source_server(params = {}, options = {})
      req = build_request(:disconnect_source_server, params)
      req.send_request(options)
    end

    # Export the Source Network CloudFormation template to an S3 bucket.
    #
    # @option params [required, String] :source_network_id
    #   The Source Network ID to export its CloudFormation template to an S3
    #   bucket.
    #
    # @return [Types::ExportSourceNetworkCfnTemplateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExportSourceNetworkCfnTemplateResponse#s3_destination_url #s3_destination_url} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.export_source_network_cfn_template({
    #     source_network_id: "SourceNetworkID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.s3_destination_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ExportSourceNetworkCfnTemplate AWS API Documentation
    #
    # @overload export_source_network_cfn_template(params = {})
    # @param [Hash] params ({})
    def export_source_network_cfn_template(params = {}, options = {})
      req = build_request(:export_source_network_cfn_template, params)
      req.send_request(options)
    end

    # Lists all Failback ReplicationConfigurations, filtered by Recovery
    # Instance ID.
    #
    # @option params [required, String] :recovery_instance_id
    #   The ID of the Recovery Instance whose failback replication
    #   configuration should be returned.
    #
    # @return [Types::GetFailbackReplicationConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetFailbackReplicationConfigurationResponse#recovery_instance_id #recovery_instance_id} => String
    #   * {Types::GetFailbackReplicationConfigurationResponse#name #name} => String
    #   * {Types::GetFailbackReplicationConfigurationResponse#bandwidth_throttling #bandwidth_throttling} => Integer
    #   * {Types::GetFailbackReplicationConfigurationResponse#use_private_ip #use_private_ip} => Boolean
    #   * {Types::GetFailbackReplicationConfigurationResponse#internet_protocol #internet_protocol} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_failback_replication_configuration({
    #     recovery_instance_id: "RecoveryInstanceID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_instance_id #=> String
    #   resp.name #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.use_private_ip #=> Boolean
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/GetFailbackReplicationConfiguration AWS API Documentation
    #
    # @overload get_failback_replication_configuration(params = {})
    # @param [Hash] params ({})
    def get_failback_replication_configuration(params = {}, options = {})
      req = build_request(:get_failback_replication_configuration, params)
      req.send_request(options)
    end

    # Gets a LaunchConfiguration, filtered by Source Server IDs.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server that we want to retrieve a Launch
    #   Configuration for.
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
    #   * {Types::LaunchConfiguration#post_launch_enabled #post_launch_enabled} => Boolean
    #   * {Types::LaunchConfiguration#launch_into_instance_properties #launch_into_instance_properties} => Types::LaunchIntoInstanceProperties
    #   * {Types::LaunchConfiguration#recovery_mode #recovery_mode} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_launch_configuration({
    #     source_server_id: "SourceServerID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.name #=> String
    #   resp.ec2_launch_template_id #=> String
    #   resp.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC", "IN_AWS"
    #   resp.copy_private_ip #=> Boolean
    #   resp.copy_tags #=> Boolean
    #   resp.licensing.os_byol #=> Boolean
    #   resp.post_launch_enabled #=> Boolean
    #   resp.launch_into_instance_properties.launch_into_ec2_instance_id #=> String
    #   resp.recovery_mode #=> String, one of "FAST", "OPTIMAL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/GetLaunchConfiguration AWS API Documentation
    #
    # @overload get_launch_configuration(params = {})
    # @param [Hash] params ({})
    def get_launch_configuration(params = {}, options = {})
      req = build_request(:get_launch_configuration, params)
      req.send_request(options)
    end

    # Gets a Recovery Plan by ARN.
    #
    # @option params [required, String] :recovery_plan_arn
    #   The ARN of the Recovery Plan to retrieve.
    #
    # @return [Types::GetRecoveryPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRecoveryPlanResponse#recovery_plan #recovery_plan} => Types::RecoveryPlan
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_recovery_plan({
    #     recovery_plan_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan.recovery_plan_arn #=> String
    #   resp.recovery_plan.name #=> String
    #   resp.recovery_plan.description #=> String
    #   resp.recovery_plan.status #=> String, one of "ACTIVE", "INVALID"
    #   resp.recovery_plan.created_at #=> String
    #   resp.recovery_plan.updated_at #=> String
    #   resp.recovery_plan.tags #=> Hash
    #   resp.recovery_plan.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/GetRecoveryPlan AWS API Documentation
    #
    # @overload get_recovery_plan(params = {})
    # @param [Hash] params ({})
    def get_recovery_plan(params = {}, options = {})
      req = build_request(:get_recovery_plan, params)
      req.send_request(options)
    end

    # Gets the details of a Recovery Plan execution.
    #
    # @option params [required, String] :recovery_plan_execution_arn
    #   The ARN of the Recovery Plan execution.
    #
    # @return [Types::GetRecoveryPlanExecutionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRecoveryPlanExecutionResponse#recovery_plan_execution #recovery_plan_execution} => Types::RecoveryPlanExecution
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_recovery_plan_execution({
    #     recovery_plan_execution_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution.recovery_plan_execution_arn #=> String
    #   resp.recovery_plan_execution.recovery_plan_arn #=> String
    #   resp.recovery_plan_execution.mode #=> String, one of "DRILL", "RECOVERY"
    #   resp.recovery_plan_execution.status #=> String, one of "CREATED", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.recovery_plan_execution.started_at #=> String
    #   resp.recovery_plan_execution.completed_at #=> String
    #   resp.recovery_plan_execution.error_detail.message #=> String
    #   resp.recovery_plan_execution.error_detail.code #=> String
    #   resp.recovery_plan_execution.tags #=> Hash
    #   resp.recovery_plan_execution.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/GetRecoveryPlanExecution AWS API Documentation
    #
    # @overload get_recovery_plan_execution(params = {})
    # @param [Hash] params ({})
    def get_recovery_plan_execution(params = {}, options = {})
      req = build_request(:get_recovery_plan_execution, params)
      req.send_request(options)
    end

    # Gets the details of a step within a Recovery Plan execution.
    #
    # @option params [required, String] :recovery_plan_execution_step_arn
    #   The ARN of the execution step.
    #
    # @return [Types::GetRecoveryPlanExecutionStepResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRecoveryPlanExecutionStepResponse#recovery_plan_execution_step #recovery_plan_execution_step} => Types::RecoveryPlanExecutionStep
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_recovery_plan_execution_step({
    #     recovery_plan_execution_step_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution_step.recovery_plan_execution_step_arn #=> String
    #   resp.recovery_plan_execution_step.step_index #=> Integer
    #   resp.recovery_plan_execution_step.status #=> String, one of "NOT_STARTED", "EXECUTING", "WAITING", "COMPLETED", "FAILED", "TIMED_OUT", "SKIPPED"
    #   resp.recovery_plan_execution_step.step_name #=> String
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers #=> Array
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].job_id #=> String
    #   resp.recovery_plan_execution_step.configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_execution_step.error_detail.message #=> String
    #   resp.recovery_plan_execution_step.error_detail.code #=> String
    #   resp.recovery_plan_execution_step.attempt #=> Integer
    #   resp.recovery_plan_execution_step.created_at #=> String
    #   resp.recovery_plan_execution_step.updated_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/GetRecoveryPlanExecutionStep AWS API Documentation
    #
    # @overload get_recovery_plan_execution_step(params = {})
    # @param [Hash] params ({})
    def get_recovery_plan_execution_step(params = {}, options = {})
      req = build_request(:get_recovery_plan_execution_step, params)
      req.send_request(options)
    end

    # Gets a Recovery Plan step by ARN.
    #
    # @option params [required, String] :recovery_plan_step_arn
    #   The ARN of the Recovery Plan step to retrieve.
    #
    # @return [Types::GetRecoveryPlanStepResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRecoveryPlanStepResponse#recovery_plan_step #recovery_plan_step} => Types::RecoveryPlanStep
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_recovery_plan_step({
    #     recovery_plan_step_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_step.recovery_plan_step_arn #=> String
    #   resp.recovery_plan_step.step_order #=> Integer
    #   resp.recovery_plan_step.step_name #=> String
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers #=> Array
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_step.configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_step.created_at #=> String
    #   resp.recovery_plan_step.updated_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/GetRecoveryPlanStep AWS API Documentation
    #
    # @overload get_recovery_plan_step(params = {})
    # @param [Hash] params ({})
    def get_recovery_plan_step(params = {}, options = {})
      req = build_request(:get_recovery_plan_step, params)
      req.send_request(options)
    end

    # Gets a ReplicationConfiguration, filtered by Source Server ID.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Serve for this Replication Configuration.r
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
    #   * {Types::ReplicationConfiguration#pit_policy #pit_policy} => Array&lt;Types::PITPolicyRule&gt;
    #   * {Types::ReplicationConfiguration#auto_replicate_new_disks #auto_replicate_new_disks} => Boolean
    #   * {Types::ReplicationConfiguration#internet_protocol #internet_protocol} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_replication_configuration({
    #     source_server_id: "SourceServerID", # required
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
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "GP3", "ST1", "AUTO"
    #   resp.replicated_disks #=> Array
    #   resp.replicated_disks[0].device_name #=> String
    #   resp.replicated_disks[0].is_boot_disk #=> Boolean
    #   resp.replicated_disks[0].staging_disk_type #=> String, one of "AUTO", "GP2", "GP3", "IO1", "IO2", "SC1", "ST1", "STANDARD"
    #   resp.replicated_disks[0].iops #=> Integer
    #   resp.replicated_disks[0].throughput #=> Integer
    #   resp.replicated_disks[0].optimized_staging_disk_type #=> String, one of "AUTO", "GP2", "GP3", "IO1", "IO2", "SC1", "ST1", "STANDARD"
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM", "NONE"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.pit_policy #=> Array
    #   resp.pit_policy[0].rule_id #=> Integer
    #   resp.pit_policy[0].units #=> String, one of "MINUTE", "HOUR", "DAY"
    #   resp.pit_policy[0].interval #=> Integer
    #   resp.pit_policy[0].retention_duration #=> Integer
    #   resp.pit_policy[0].enabled #=> Boolean
    #   resp.auto_replicate_new_disks #=> Boolean
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/GetReplicationConfiguration AWS API Documentation
    #
    # @overload get_replication_configuration(params = {})
    # @param [Hash] params ({})
    def get_replication_configuration(params = {}, options = {})
      req = build_request(:get_replication_configuration, params)
      req.send_request(options)
    end

    # Initialize Elastic Disaster Recovery.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/InitializeService AWS API Documentation
    #
    # @overload initialize_service(params = {})
    # @param [Hash] params ({})
    def initialize_service(params = {}, options = {})
      req = build_request(:initialize_service, params)
      req.send_request(options)
    end

    # Returns a list of source servers on a staging account that are
    # extensible, which means that: a. The source server is not already
    # extended into this Account. b. The source server on the Account we’re
    # reading from is not an extension of another source server.
    #
    # @option params [required, String] :staging_account_id
    #   The Id of the staging Account to retrieve extensible source servers
    #   from.
    #
    # @option params [Integer] :max_results
    #   The maximum number of extensible source servers to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next extensible source server to retrieve.
    #
    # @return [Types::ListExtensibleSourceServersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListExtensibleSourceServersResponse#items #items} => Array&lt;Types::StagingSourceServer&gt;
    #   * {Types::ListExtensibleSourceServersResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_extensible_source_servers({
    #     staging_account_id: "AccountID", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].hostname #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].tags #=> Hash
    #   resp.items[0].tags["TagKey"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListExtensibleSourceServers AWS API Documentation
    #
    # @overload list_extensible_source_servers(params = {})
    # @param [Hash] params ({})
    def list_extensible_source_servers(params = {}, options = {})
      req = build_request(:list_extensible_source_servers, params)
      req.send_request(options)
    end

    # Lists resource launch actions.
    #
    # @option params [required, String] :resource_id
    #   Launch configuration template Id or Source Server Id
    #
    # @option params [Types::LaunchActionsRequestFilters] :filters
    #   Filters to apply when listing resource launch actions.
    #
    # @option params [Integer] :max_results
    #   Maximum amount of items to return when listing resource launch
    #   actions.
    #
    # @option params [String] :next_token
    #   Next token to use when listing resource launch actions.
    #
    # @return [Types::ListLaunchActionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListLaunchActionsResponse#items #items} => Array&lt;Types::LaunchAction&gt;
    #   * {Types::ListLaunchActionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_launch_actions({
    #     resource_id: "LaunchActionResourceId", # required
    #     filters: {
    #       action_ids: ["LaunchActionId"],
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].action_id #=> String
    #   resp.items[0].action_code #=> String
    #   resp.items[0].type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.items[0].name #=> String
    #   resp.items[0].active #=> Boolean
    #   resp.items[0].order #=> Integer
    #   resp.items[0].action_version #=> String
    #   resp.items[0].optional #=> Boolean
    #   resp.items[0].parameters #=> Hash
    #   resp.items[0].parameters["LaunchActionParameterName"].value #=> String
    #   resp.items[0].parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.items[0].description #=> String
    #   resp.items[0].category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListLaunchActions AWS API Documentation
    #
    # @overload list_launch_actions(params = {})
    # @param [Hash] params ({})
    def list_launch_actions(params = {}, options = {})
      req = build_request(:list_launch_actions, params)
      req.send_request(options)
    end

    # Lists all steps within a Recovery Plan execution.
    #
    # @option params [required, String] :recovery_plan_execution_arn
    #   The ARN of the Recovery Plan execution.
    #
    # @option params [Types::ListRecoveryPlanExecutionStepsFilter] :filter
    #   Filters for listing execution steps.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListRecoveryPlanExecutionStepsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRecoveryPlanExecutionStepsResponse#recovery_plan_execution_steps #recovery_plan_execution_steps} => Array&lt;Types::RecoveryPlanExecutionStepSummary&gt;
    #   * {Types::ListRecoveryPlanExecutionStepsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_recovery_plan_execution_steps({
    #     recovery_plan_execution_arn: "StrictDRSARN", # required
    #     filter: {
    #       status: "NOT_STARTED", # accepts NOT_STARTED, EXECUTING, WAITING, COMPLETED, FAILED, TIMED_OUT, SKIPPED
    #     },
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution_steps #=> Array
    #   resp.recovery_plan_execution_steps[0].recovery_plan_execution_step_arn #=> String
    #   resp.recovery_plan_execution_steps[0].step_name #=> String
    #   resp.recovery_plan_execution_steps[0].step_index #=> Integer
    #   resp.recovery_plan_execution_steps[0].status #=> String, one of "NOT_STARTED", "EXECUTING", "WAITING", "COMPLETED", "FAILED", "TIMED_OUT", "SKIPPED"
    #   resp.recovery_plan_execution_steps[0].configuration.execution_server_step_configuration.servers #=> Array
    #   resp.recovery_plan_execution_steps[0].configuration.execution_server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_execution_steps[0].configuration.execution_server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_execution_steps[0].configuration.execution_server_step_configuration.servers[0].job_id #=> String
    #   resp.recovery_plan_execution_steps[0].configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_execution_steps[0].error_detail.message #=> String
    #   resp.recovery_plan_execution_steps[0].error_detail.code #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListRecoveryPlanExecutionSteps AWS API Documentation
    #
    # @overload list_recovery_plan_execution_steps(params = {})
    # @param [Hash] params ({})
    def list_recovery_plan_execution_steps(params = {}, options = {})
      req = build_request(:list_recovery_plan_execution_steps, params)
      req.send_request(options)
    end

    # Lists executions of Recovery Plans, optionally filtered by plan or
    # status.
    #
    # @option params [String] :recovery_plan_arn
    #   Filter executions by Recovery Plan ARN.
    #
    # @option params [String] :status
    #   Filter executions by status.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListRecoveryPlanExecutionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRecoveryPlanExecutionsResponse#recovery_plan_executions #recovery_plan_executions} => Array&lt;Types::RecoveryPlanExecutionSummary&gt;
    #   * {Types::ListRecoveryPlanExecutionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_recovery_plan_executions({
    #     recovery_plan_arn: "StrictDRSARN",
    #     status: "CREATED", # accepts CREATED, IN_PROGRESS, COMPLETED, FAILED, CANCELLING, CANCELLED
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_executions #=> Array
    #   resp.recovery_plan_executions[0].recovery_plan_execution_arn #=> String
    #   resp.recovery_plan_executions[0].recovery_plan_arn #=> String
    #   resp.recovery_plan_executions[0].mode #=> String, one of "DRILL", "RECOVERY"
    #   resp.recovery_plan_executions[0].status #=> String, one of "CREATED", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.recovery_plan_executions[0].started_at #=> String
    #   resp.recovery_plan_executions[0].error_detail.message #=> String
    #   resp.recovery_plan_executions[0].error_detail.code #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListRecoveryPlanExecutions AWS API Documentation
    #
    # @overload list_recovery_plan_executions(params = {})
    # @param [Hash] params ({})
    def list_recovery_plan_executions(params = {}, options = {})
      req = build_request(:list_recovery_plan_executions, params)
      req.send_request(options)
    end

    # Lists all steps in a Recovery Plan.
    #
    # @option params [required, String] :recovery_plan_arn
    #   The ARN of the Recovery Plan.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListRecoveryPlanStepsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRecoveryPlanStepsResponse#recovery_plan_steps #recovery_plan_steps} => Array&lt;Types::RecoveryPlanStep&gt;
    #   * {Types::ListRecoveryPlanStepsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_recovery_plan_steps({
    #     recovery_plan_arn: "StrictDRSARN", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_steps #=> Array
    #   resp.recovery_plan_steps[0].recovery_plan_step_arn #=> String
    #   resp.recovery_plan_steps[0].step_order #=> Integer
    #   resp.recovery_plan_steps[0].step_name #=> String
    #   resp.recovery_plan_steps[0].configuration.server_step_configuration.servers #=> Array
    #   resp.recovery_plan_steps[0].configuration.server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_steps[0].configuration.server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_steps[0].configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_steps[0].created_at #=> String
    #   resp.recovery_plan_steps[0].updated_at #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListRecoveryPlanSteps AWS API Documentation
    #
    # @overload list_recovery_plan_steps(params = {})
    # @param [Hash] params ({})
    def list_recovery_plan_steps(params = {}, options = {})
      req = build_request(:list_recovery_plan_steps, params)
      req.send_request(options)
    end

    # Lists all Recovery Plans in the account.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListRecoveryPlansResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRecoveryPlansResponse#recovery_plans #recovery_plans} => Array&lt;Types::RecoveryPlanSummary&gt;
    #   * {Types::ListRecoveryPlansResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_recovery_plans({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plans #=> Array
    #   resp.recovery_plans[0].recovery_plan_arn #=> String
    #   resp.recovery_plans[0].name #=> String
    #   resp.recovery_plans[0].status #=> String, one of "ACTIVE", "INVALID"
    #   resp.recovery_plans[0].created_at #=> String
    #   resp.recovery_plans[0].updated_at #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListRecoveryPlans AWS API Documentation
    #
    # @overload list_recovery_plans(params = {})
    # @param [Hash] params ({})
    def list_recovery_plans(params = {}, options = {})
      req = build_request(:list_recovery_plans, params)
      req.send_request(options)
    end

    # Returns an array of staging accounts for existing extended source
    # servers.
    #
    # @option params [Integer] :max_results
    #   The maximum number of staging Accounts to retrieve.
    #
    # @option params [String] :next_token
    #   The token of the next staging Account to retrieve.
    #
    # @return [Types::ListStagingAccountsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListStagingAccountsResponse#accounts #accounts} => Array&lt;Types::Account&gt;
    #   * {Types::ListStagingAccountsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_staging_accounts({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.accounts #=> Array
    #   resp.accounts[0].account_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListStagingAccounts AWS API Documentation
    #
    # @overload list_staging_accounts(params = {})
    # @param [Hash] params ({})
    def list_staging_accounts(params = {}, options = {})
      req = build_request(:list_staging_accounts, params)
      req.send_request(options)
    end

    # List all tags for your Elastic Disaster Recovery resources.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource whose tags should be returned.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Puts a resource launch action.
    #
    # @option params [required, String] :resource_id
    #   Launch configuration template Id or Source Server Id
    #
    # @option params [required, String] :action_code
    #   Launch action code.
    #
    # @option params [required, Integer] :order
    #   Launch action order.
    #
    # @option params [required, String] :action_id
    #   Launch action Id.
    #
    # @option params [required, Boolean] :optional
    #   Whether the launch will not be marked as failed if this action fails.
    #
    # @option params [required, Boolean] :active
    #   Whether the launch action is active.
    #
    # @option params [required, String] :name
    #   Launch action name.
    #
    # @option params [required, String] :action_version
    #   Launch action version.
    #
    # @option params [required, String] :category
    #   Launch action category.
    #
    # @option params [Hash<String,Types::LaunchActionParameter>] :parameters
    #   Launch action parameters.
    #
    # @option params [required, String] :description
    #   Launch action description.
    #
    # @return [Types::PutLaunchActionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutLaunchActionResponse#resource_id #resource_id} => String
    #   * {Types::PutLaunchActionResponse#action_id #action_id} => String
    #   * {Types::PutLaunchActionResponse#action_code #action_code} => String
    #   * {Types::PutLaunchActionResponse#type #type} => String
    #   * {Types::PutLaunchActionResponse#name #name} => String
    #   * {Types::PutLaunchActionResponse#active #active} => Boolean
    #   * {Types::PutLaunchActionResponse#order #order} => Integer
    #   * {Types::PutLaunchActionResponse#action_version #action_version} => String
    #   * {Types::PutLaunchActionResponse#optional #optional} => Boolean
    #   * {Types::PutLaunchActionResponse#parameters #parameters} => Hash&lt;String,Types::LaunchActionParameter&gt;
    #   * {Types::PutLaunchActionResponse#description #description} => String
    #   * {Types::PutLaunchActionResponse#category #category} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_launch_action({
    #     resource_id: "LaunchActionResourceId", # required
    #     action_code: "SsmDocumentName", # required
    #     order: 1, # required
    #     action_id: "LaunchActionId", # required
    #     optional: false, # required
    #     active: false, # required
    #     name: "LaunchActionName", # required
    #     action_version: "LaunchActionVersion", # required
    #     category: "MONITORING", # required, accepts MONITORING, VALIDATION, CONFIGURATION, SECURITY, OTHER
    #     parameters: {
    #       "LaunchActionParameterName" => {
    #         value: "LaunchActionParameterValue",
    #         type: "SSM_STORE", # accepts SSM_STORE, DYNAMIC
    #       },
    #     },
    #     description: "LaunchActionDescription", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_id #=> String
    #   resp.action_id #=> String
    #   resp.action_code #=> String
    #   resp.type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.name #=> String
    #   resp.active #=> Boolean
    #   resp.order #=> Integer
    #   resp.action_version #=> String
    #   resp.optional #=> Boolean
    #   resp.parameters #=> Hash
    #   resp.parameters["LaunchActionParameterName"].value #=> String
    #   resp.parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.description #=> String
    #   resp.category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/PutLaunchAction AWS API Documentation
    #
    # @overload put_launch_action(params = {})
    # @param [Hash] params ({})
    def put_launch_action(params = {}, options = {})
      req = build_request(:put_launch_action, params)
      req.send_request(options)
    end

    # Reorders steps in a Recovery Plan. Accepts a complete ordered list of
    # step ARNs.
    #
    # @option params [required, String] :recovery_plan_arn
    #   The ARN of the Recovery Plan.
    #
    # @option params [required, Array<String>] :ordered_step_arns
    #   Ordered list of all step ARNs representing the desired sequence.
    #
    # @return [Types::ReorderRecoveryPlanStepsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ReorderRecoveryPlanStepsResponse#recovery_plan_steps #recovery_plan_steps} => Array&lt;Types::RecoveryPlanStep&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reorder_recovery_plan_steps({
    #     recovery_plan_arn: "StrictDRSARN", # required
    #     ordered_step_arns: ["StrictDRSARN"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_steps #=> Array
    #   resp.recovery_plan_steps[0].recovery_plan_step_arn #=> String
    #   resp.recovery_plan_steps[0].step_order #=> Integer
    #   resp.recovery_plan_steps[0].step_name #=> String
    #   resp.recovery_plan_steps[0].configuration.server_step_configuration.servers #=> Array
    #   resp.recovery_plan_steps[0].configuration.server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_steps[0].configuration.server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_steps[0].configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_steps[0].created_at #=> String
    #   resp.recovery_plan_steps[0].updated_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ReorderRecoveryPlanSteps AWS API Documentation
    #
    # @overload reorder_recovery_plan_steps(params = {})
    # @param [Hash] params ({})
    def reorder_recovery_plan_steps(params = {}, options = {})
      req = build_request(:reorder_recovery_plan_steps, params)
      req.send_request(options)
    end

    # WARNING: RetryDataReplication is deprecated. Causes the data
    # replication initiation sequence to begin immediately upon next
    # Handshake for the specified Source Server ID, regardless of when the
    # previous initiation started. This command will work only if the Source
    # Server is stalled or is in a DISCONNECTED or STOPPED state.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server whose data replication should be retried.
    #
    # @return [Types::SourceServer] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SourceServer#source_server_id #source_server_id} => String
    #   * {Types::SourceServer#arn #arn} => String
    #   * {Types::SourceServer#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::SourceServer#recovery_instance_id #recovery_instance_id} => String
    #   * {Types::SourceServer#last_launch_result #last_launch_result} => String
    #   * {Types::SourceServer#data_replication_info #data_replication_info} => Types::DataReplicationInfo
    #   * {Types::SourceServer#life_cycle #life_cycle} => Types::LifeCycle
    #   * {Types::SourceServer#source_properties #source_properties} => Types::SourceProperties
    #   * {Types::SourceServer#staging_area #staging_area} => Types::StagingArea
    #   * {Types::SourceServer#source_cloud_properties #source_cloud_properties} => Types::SourceCloudProperties
    #   * {Types::SourceServer#replication_direction #replication_direction} => String
    #   * {Types::SourceServer#reversed_direction_source_server_arn #reversed_direction_source_server_arn} => String
    #   * {Types::SourceServer#source_network_id #source_network_id} => String
    #   * {Types::SourceServer#agent_version #agent_version} => String
    #   * {Types::SourceServer#multi_az_enabled_type #multi_az_enabled_type} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.retry_data_replication({
    #     source_server_id: "SourceServerID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.arn #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.recovery_instance_id #=> String
    #   resp.last_launch_result #=> String, one of "NOT_STARTED", "PENDING", "SUCCEEDED", "FAILED"
    #   resp.data_replication_info.lag_duration #=> String
    #   resp.data_replication_info.eta_date_time #=> String
    #   resp.data_replication_info.replicated_disks #=> Array
    #   resp.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.data_replication_info.replicated_disks[0].volume_status #=> String, one of "REGULAR", "CONTAINS_MARKETPLACE_PRODUCT_CODES", "MISSING_VOLUME_ATTRIBUTES", "MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE", "PENDING"
    #   resp.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED"
    #   resp.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER"
    #   resp.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER"
    #   resp.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.data_replication_info.staging_availability_zone #=> String
    #   resp.data_replication_info.staging_outpost_arn #=> String
    #   resp.life_cycle.added_to_service_date_time #=> String
    #   resp.life_cycle.first_byte_date_time #=> String
    #   resp.life_cycle.elapsed_replication_duration #=> String
    #   resp.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.life_cycle.last_launch.initiated.api_call_date_time #=> String
    #   resp.life_cycle.last_launch.initiated.job_id #=> String
    #   resp.life_cycle.last_launch.initiated.type #=> String, one of "RECOVERY", "DRILL"
    #   resp.life_cycle.last_launch.status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.source_properties.last_updated_date_time #=> String
    #   resp.source_properties.recommended_instance_type #=> String
    #   resp.source_properties.identification_hints.fqdn #=> String
    #   resp.source_properties.identification_hints.hostname #=> String
    #   resp.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_properties.identification_hints.aws_instance_id #=> String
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
    #   resp.source_properties.supports_nitro_instances #=> Boolean
    #   resp.source_properties.architecture #=> String, one of "x86_64", "arm64"
    #   resp.staging_area.status #=> String, one of "EXTENDED", "EXTENSION_ERROR", "NOT_EXTENDED"
    #   resp.staging_area.staging_account_id #=> String
    #   resp.staging_area.staging_source_server_arn #=> String
    #   resp.staging_area.error_message #=> String
    #   resp.source_cloud_properties.origin_account_id #=> String
    #   resp.source_cloud_properties.origin_region #=> String
    #   resp.source_cloud_properties.origin_availability_zone #=> String
    #   resp.source_cloud_properties.source_outpost_arn #=> String
    #   resp.replication_direction #=> String, one of "FAILOVER", "FAILBACK"
    #   resp.reversed_direction_source_server_arn #=> String
    #   resp.source_network_id #=> String
    #   resp.agent_version #=> String
    #   resp.multi_az_enabled_type #=> String, one of "MULTI_AZ_ENABLED_VOLUME"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/RetryDataReplication AWS API Documentation
    #
    # @overload retry_data_replication(params = {})
    # @param [Hash] params ({})
    def retry_data_replication(params = {}, options = {})
      req = build_request(:retry_data_replication, params)
      req.send_request(options)
    end

    # Retries a failed `SERVER` type execution step.
    #
    # @option params [required, String] :recovery_plan_execution_step_arn
    #   The ARN of the execution step to retry.
    #
    # @return [Types::RetryRecoveryPlanExecutionStepResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RetryRecoveryPlanExecutionStepResponse#recovery_plan_execution_step #recovery_plan_execution_step} => Types::RecoveryPlanExecutionStep
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.retry_recovery_plan_execution_step({
    #     recovery_plan_execution_step_arn: "StrictDRSARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution_step.recovery_plan_execution_step_arn #=> String
    #   resp.recovery_plan_execution_step.step_index #=> Integer
    #   resp.recovery_plan_execution_step.status #=> String, one of "NOT_STARTED", "EXECUTING", "WAITING", "COMPLETED", "FAILED", "TIMED_OUT", "SKIPPED"
    #   resp.recovery_plan_execution_step.step_name #=> String
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers #=> Array
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].job_id #=> String
    #   resp.recovery_plan_execution_step.configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_execution_step.error_detail.message #=> String
    #   resp.recovery_plan_execution_step.error_detail.code #=> String
    #   resp.recovery_plan_execution_step.attempt #=> Integer
    #   resp.recovery_plan_execution_step.created_at #=> String
    #   resp.recovery_plan_execution_step.updated_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/RetryRecoveryPlanExecutionStep AWS API Documentation
    #
    # @overload retry_recovery_plan_execution_step(params = {})
    # @param [Hash] params ({})
    def retry_recovery_plan_execution_step(params = {}, options = {})
      req = build_request(:retry_recovery_plan_execution_step, params)
      req.send_request(options)
    end

    # Start replication to origin / target region - applies only to
    # protected instances that originated in EC2. For recovery instances on
    # target region - starts replication back to origin region. For failback
    # instances on origin region - starts replication to target region to
    # re-protect them.
    #
    # @option params [required, String] :recovery_instance_id
    #   The ID of the Recovery Instance that we want to reverse the
    #   replication for.
    #
    # @return [Types::ReverseReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ReverseReplicationResponse#reversed_direction_source_server_arn #reversed_direction_source_server_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reverse_replication({
    #     recovery_instance_id: "RecoveryInstanceID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.reversed_direction_source_server_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/ReverseReplication AWS API Documentation
    #
    # @overload reverse_replication(params = {})
    # @param [Hash] params ({})
    def reverse_replication(params = {}, options = {})
      req = build_request(:reverse_replication, params)
      req.send_request(options)
    end

    # Initiates a Job for launching the machine that is being failed back to
    # from the specified Recovery Instance. This will run conversion on the
    # failback client and will reboot your machine, thus completing the
    # failback process.
    #
    # @option params [required, Array<String>] :recovery_instance_i_ds
    #   The IDs of the Recovery Instance whose failback launch we want to
    #   request.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to be associated with the failback launch Job.
    #
    # @return [Types::StartFailbackLaunchResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartFailbackLaunchResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_failback_launch({
    #     recovery_instance_i_ds: ["RecoveryInstanceID"], # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE", "CREATE_CONVERTED_SNAPSHOT"
    #   resp.job.initiated_by #=> String, one of "START_RECOVERY", "START_DRILL", "FAILBACK", "DIAGNOSTIC", "TERMINATE_RECOVERY_INSTANCES", "TARGET_ACCOUNT", "CREATE_NETWORK_RECOVERY", "UPDATE_NETWORK_RECOVERY", "ASSOCIATE_NETWORK_RECOVERY"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].recovery_instance_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs #=> Array
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_code #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.name #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.active #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.order #=> Integer
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_version #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.optional #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters #=> Hash
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].value #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.description #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].run_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #   resp.job.participating_resources #=> Array
    #   resp.job.participating_resources[0].participating_resource_id.source_network_id #=> String
    #   resp.job.participating_resources[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StartFailbackLaunch AWS API Documentation
    #
    # @overload start_failback_launch(params = {})
    # @param [Hash] params ({})
    def start_failback_launch(params = {}, options = {})
      req = build_request(:start_failback_launch, params)
      req.send_request(options)
    end

    # Launches Recovery Instances for the specified Source Servers. For each
    # Source Server you may choose a point in time snapshot to launch from,
    # or use an on demand snapshot.
    #
    # @option params [required, Array<Types::StartRecoveryRequestSourceServer>] :source_servers
    #   The Source Servers that we want to start a Recovery Job for.
    #
    # @option params [Boolean] :is_drill
    #   Whether this Source Server Recovery operation is a drill or not.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to be associated with the Recovery Job.
    #
    # @return [Types::StartRecoveryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartRecoveryResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_recovery({
    #     source_servers: [ # required
    #       {
    #         source_server_id: "SourceServerID", # required
    #         recovery_snapshot_id: "RecoverySnapshotID",
    #       },
    #     ],
    #     is_drill: false,
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE", "CREATE_CONVERTED_SNAPSHOT"
    #   resp.job.initiated_by #=> String, one of "START_RECOVERY", "START_DRILL", "FAILBACK", "DIAGNOSTIC", "TERMINATE_RECOVERY_INSTANCES", "TARGET_ACCOUNT", "CREATE_NETWORK_RECOVERY", "UPDATE_NETWORK_RECOVERY", "ASSOCIATE_NETWORK_RECOVERY"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].recovery_instance_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs #=> Array
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_code #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.name #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.active #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.order #=> Integer
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_version #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.optional #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters #=> Hash
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].value #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.description #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].run_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #   resp.job.participating_resources #=> Array
    #   resp.job.participating_resources[0].participating_resource_id.source_network_id #=> String
    #   resp.job.participating_resources[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StartRecovery AWS API Documentation
    #
    # @overload start_recovery(params = {})
    # @param [Hash] params ({})
    def start_recovery(params = {}, options = {})
      req = build_request(:start_recovery, params)
      req.send_request(options)
    end

    # Starts executing a Recovery Plan in `DRILL` or `RECOVERY` mode. A plan
    # cannot have more than one execution in a non-terminal status at a
    # time.
    #
    # @option params [required, String] :recovery_plan_arn
    #   The ARN of the Recovery Plan to execute.
    #
    # @option params [required, String] :mode
    #   The execution mode (`DRILL` or `RECOVERY`).
    #
    # @option params [String] :client_token
    #   A unique string provided to ensure request idempotency.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Array<Types::RecoveryPlanExecutionSourceServer>] :source_servers
    #   Optional list of source servers with specific recovery snapshots. If
    #   not provided, the latest snapshot is used for each server.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the Recovery Plan execution.
    #
    # @return [Types::StartRecoveryPlanExecutionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartRecoveryPlanExecutionResponse#recovery_plan_execution #recovery_plan_execution} => Types::RecoveryPlanExecution
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_recovery_plan_execution({
    #     recovery_plan_arn: "StrictDRSARN", # required
    #     mode: "DRILL", # required, accepts DRILL, RECOVERY
    #     client_token: "ClientIdempotencyToken",
    #     source_servers: [
    #       {
    #         source_server_id: "SourceServerID", # required
    #         recovery_snapshot_id: "RecoverySnapshotID", # required
    #       },
    #     ],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution.recovery_plan_execution_arn #=> String
    #   resp.recovery_plan_execution.recovery_plan_arn #=> String
    #   resp.recovery_plan_execution.mode #=> String, one of "DRILL", "RECOVERY"
    #   resp.recovery_plan_execution.status #=> String, one of "CREATED", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.recovery_plan_execution.started_at #=> String
    #   resp.recovery_plan_execution.completed_at #=> String
    #   resp.recovery_plan_execution.error_detail.message #=> String
    #   resp.recovery_plan_execution.error_detail.code #=> String
    #   resp.recovery_plan_execution.tags #=> Hash
    #   resp.recovery_plan_execution.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StartRecoveryPlanExecution AWS API Documentation
    #
    # @overload start_recovery_plan_execution(params = {})
    # @param [Hash] params ({})
    def start_recovery_plan_execution(params = {}, options = {})
      req = build_request(:start_recovery_plan_execution, params)
      req.send_request(options)
    end

    # Starts replication for a stopped Source Server. This action would make
    # the Source Server protected again and restart billing for it.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server to start replication for.
    #
    # @return [Types::StartReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartReplicationResponse#source_server #source_server} => Types::SourceServer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_replication({
    #     source_server_id: "SourceServerID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server.source_server_id #=> String
    #   resp.source_server.arn #=> String
    #   resp.source_server.tags #=> Hash
    #   resp.source_server.tags["TagKey"] #=> String
    #   resp.source_server.recovery_instance_id #=> String
    #   resp.source_server.last_launch_result #=> String, one of "NOT_STARTED", "PENDING", "SUCCEEDED", "FAILED"
    #   resp.source_server.data_replication_info.lag_duration #=> String
    #   resp.source_server.data_replication_info.eta_date_time #=> String
    #   resp.source_server.data_replication_info.replicated_disks #=> Array
    #   resp.source_server.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.source_server.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].volume_status #=> String, one of "REGULAR", "CONTAINS_MARKETPLACE_PRODUCT_CODES", "MISSING_VOLUME_ATTRIBUTES", "MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE", "PENDING"
    #   resp.source_server.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED"
    #   resp.source_server.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.source_server.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.source_server.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.source_server.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER"
    #   resp.source_server.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.source_server.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER"
    #   resp.source_server.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.source_server.data_replication_info.staging_availability_zone #=> String
    #   resp.source_server.data_replication_info.staging_outpost_arn #=> String
    #   resp.source_server.life_cycle.added_to_service_date_time #=> String
    #   resp.source_server.life_cycle.first_byte_date_time #=> String
    #   resp.source_server.life_cycle.elapsed_replication_duration #=> String
    #   resp.source_server.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.api_call_date_time #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.job_id #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.type #=> String, one of "RECOVERY", "DRILL"
    #   resp.source_server.life_cycle.last_launch.status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.source_server.source_properties.last_updated_date_time #=> String
    #   resp.source_server.source_properties.recommended_instance_type #=> String
    #   resp.source_server.source_properties.identification_hints.fqdn #=> String
    #   resp.source_server.source_properties.identification_hints.hostname #=> String
    #   resp.source_server.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_server.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_server.source_properties.network_interfaces #=> Array
    #   resp.source_server.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_server.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_server.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_server.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_server.source_properties.disks #=> Array
    #   resp.source_server.source_properties.disks[0].device_name #=> String
    #   resp.source_server.source_properties.disks[0].bytes #=> Integer
    #   resp.source_server.source_properties.cpus #=> Array
    #   resp.source_server.source_properties.cpus[0].cores #=> Integer
    #   resp.source_server.source_properties.cpus[0].model_name #=> String
    #   resp.source_server.source_properties.ram_bytes #=> Integer
    #   resp.source_server.source_properties.os.full_string #=> String
    #   resp.source_server.source_properties.supports_nitro_instances #=> Boolean
    #   resp.source_server.source_properties.architecture #=> String, one of "x86_64", "arm64"
    #   resp.source_server.staging_area.status #=> String, one of "EXTENDED", "EXTENSION_ERROR", "NOT_EXTENDED"
    #   resp.source_server.staging_area.staging_account_id #=> String
    #   resp.source_server.staging_area.staging_source_server_arn #=> String
    #   resp.source_server.staging_area.error_message #=> String
    #   resp.source_server.source_cloud_properties.origin_account_id #=> String
    #   resp.source_server.source_cloud_properties.origin_region #=> String
    #   resp.source_server.source_cloud_properties.origin_availability_zone #=> String
    #   resp.source_server.source_cloud_properties.source_outpost_arn #=> String
    #   resp.source_server.replication_direction #=> String, one of "FAILOVER", "FAILBACK"
    #   resp.source_server.reversed_direction_source_server_arn #=> String
    #   resp.source_server.source_network_id #=> String
    #   resp.source_server.agent_version #=> String
    #   resp.source_server.multi_az_enabled_type #=> String, one of "MULTI_AZ_ENABLED_VOLUME"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StartReplication AWS API Documentation
    #
    # @overload start_replication(params = {})
    # @param [Hash] params ({})
    def start_replication(params = {}, options = {})
      req = build_request(:start_replication, params)
      req.send_request(options)
    end

    # Deploy VPC for the specified Source Network and modify launch
    # templates to use this network. The VPC will be deployed using a
    # dedicated CloudFormation stack.
    #
    # @option params [required, Array<Types::StartSourceNetworkRecoveryRequestNetworkEntry>] :source_networks
    #   The Source Networks that we want to start a Recovery Job for.
    #
    # @option params [Boolean] :deploy_as_new
    #   Don't update existing CloudFormation Stack, recover the network using
    #   a new stack.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to be associated with the Source Network recovery Job.
    #
    # @return [Types::StartSourceNetworkRecoveryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartSourceNetworkRecoveryResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_source_network_recovery({
    #     source_networks: [ # required
    #       {
    #         source_network_id: "SourceNetworkID", # required
    #         cfn_stack_name: "CfnStackName",
    #       },
    #     ],
    #     deploy_as_new: false,
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE", "CREATE_CONVERTED_SNAPSHOT"
    #   resp.job.initiated_by #=> String, one of "START_RECOVERY", "START_DRILL", "FAILBACK", "DIAGNOSTIC", "TERMINATE_RECOVERY_INSTANCES", "TARGET_ACCOUNT", "CREATE_NETWORK_RECOVERY", "UPDATE_NETWORK_RECOVERY", "ASSOCIATE_NETWORK_RECOVERY"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].recovery_instance_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs #=> Array
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_code #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.name #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.active #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.order #=> Integer
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_version #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.optional #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters #=> Hash
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].value #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.description #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].run_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #   resp.job.participating_resources #=> Array
    #   resp.job.participating_resources[0].participating_resource_id.source_network_id #=> String
    #   resp.job.participating_resources[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StartSourceNetworkRecovery AWS API Documentation
    #
    # @overload start_source_network_recovery(params = {})
    # @param [Hash] params ({})
    def start_source_network_recovery(params = {}, options = {})
      req = build_request(:start_source_network_recovery, params)
      req.send_request(options)
    end

    # Starts replication for a Source Network. This action would make the
    # Source Network protected.
    #
    # @option params [required, String] :source_network_id
    #   ID of the Source Network to replicate.
    #
    # @return [Types::StartSourceNetworkReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartSourceNetworkReplicationResponse#source_network #source_network} => Types::SourceNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_source_network_replication({
    #     source_network_id: "SourceNetworkID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_network.source_network_id #=> String
    #   resp.source_network.source_vpc_id #=> String
    #   resp.source_network.arn #=> String
    #   resp.source_network.tags #=> Hash
    #   resp.source_network.tags["TagKey"] #=> String
    #   resp.source_network.replication_status #=> String, one of "STOPPED", "IN_PROGRESS", "PROTECTED", "ERROR"
    #   resp.source_network.replication_status_details #=> String
    #   resp.source_network.cfn_stack_name #=> String
    #   resp.source_network.source_region #=> String
    #   resp.source_network.source_account_id #=> String
    #   resp.source_network.last_recovery.api_call_date_time #=> Time
    #   resp.source_network.last_recovery.job_id #=> String
    #   resp.source_network.last_recovery.last_recovery_result #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCESS", "FAIL", "PARTIAL_SUCCESS", "ASSOCIATE_SUCCESS", "ASSOCIATE_FAIL"
    #   resp.source_network.launched_vpc_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StartSourceNetworkReplication AWS API Documentation
    #
    # @overload start_source_network_replication(params = {})
    # @param [Hash] params ({})
    def start_source_network_replication(params = {}, options = {})
      req = build_request(:start_source_network_replication, params)
      req.send_request(options)
    end

    # Stops the failback process for a specified Recovery Instance. This
    # changes the Failback State of the Recovery Instance back to
    # FAILBACK\_NOT\_STARTED.
    #
    # @option params [required, String] :recovery_instance_id
    #   The ID of the Recovery Instance we want to stop failback for.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_failback({
    #     recovery_instance_id: "RecoveryInstanceID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StopFailback AWS API Documentation
    #
    # @overload stop_failback(params = {})
    # @param [Hash] params ({})
    def stop_failback(params = {}, options = {})
      req = build_request(:stop_failback, params)
      req.send_request(options)
    end

    # Stops replication for a Source Server. This action would make the
    # Source Server unprotected, delete its existing snapshots and stop
    # billing for it.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server to stop replication for.
    #
    # @return [Types::StopReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StopReplicationResponse#source_server #source_server} => Types::SourceServer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_replication({
    #     source_server_id: "SourceServerID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server.source_server_id #=> String
    #   resp.source_server.arn #=> String
    #   resp.source_server.tags #=> Hash
    #   resp.source_server.tags["TagKey"] #=> String
    #   resp.source_server.recovery_instance_id #=> String
    #   resp.source_server.last_launch_result #=> String, one of "NOT_STARTED", "PENDING", "SUCCEEDED", "FAILED"
    #   resp.source_server.data_replication_info.lag_duration #=> String
    #   resp.source_server.data_replication_info.eta_date_time #=> String
    #   resp.source_server.data_replication_info.replicated_disks #=> Array
    #   resp.source_server.data_replication_info.replicated_disks[0].device_name #=> String
    #   resp.source_server.data_replication_info.replicated_disks[0].total_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].replicated_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].rescanned_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].backlogged_storage_bytes #=> Integer
    #   resp.source_server.data_replication_info.replicated_disks[0].volume_status #=> String, one of "REGULAR", "CONTAINS_MARKETPLACE_PRODUCT_CODES", "MISSING_VOLUME_ATTRIBUTES", "MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE", "PENDING"
    #   resp.source_server.data_replication_info.data_replication_state #=> String, one of "STOPPED", "INITIATING", "INITIAL_SYNC", "BACKLOG", "CREATING_SNAPSHOT", "CONTINUOUS", "PAUSED", "RESCAN", "STALLED", "DISCONNECTED"
    #   resp.source_server.data_replication_info.data_replication_initiation.start_date_time #=> String
    #   resp.source_server.data_replication_info.data_replication_initiation.next_attempt_date_time #=> String
    #   resp.source_server.data_replication_info.data_replication_initiation.steps #=> Array
    #   resp.source_server.data_replication_info.data_replication_initiation.steps[0].name #=> String, one of "WAIT", "CREATE_SECURITY_GROUP", "LAUNCH_REPLICATION_SERVER", "BOOT_REPLICATION_SERVER", "AUTHENTICATE_WITH_SERVICE", "DOWNLOAD_REPLICATION_SOFTWARE", "CREATE_STAGING_DISKS", "ATTACH_STAGING_DISKS", "PAIR_REPLICATION_SERVER_WITH_AGENT", "CONNECT_AGENT_TO_REPLICATION_SERVER", "START_DATA_TRANSFER"
    #   resp.source_server.data_replication_info.data_replication_initiation.steps[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "SKIPPED"
    #   resp.source_server.data_replication_info.data_replication_error.error #=> String, one of "AGENT_NOT_SEEN", "SNAPSHOTS_FAILURE", "NOT_CONVERGING", "UNSTABLE_NETWORK", "FAILED_TO_CREATE_SECURITY_GROUP", "FAILED_TO_LAUNCH_REPLICATION_SERVER", "FAILED_TO_BOOT_REPLICATION_SERVER", "FAILED_TO_AUTHENTICATE_WITH_SERVICE", "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", "FAILED_TO_CREATE_STAGING_DISKS", "FAILED_TO_ATTACH_STAGING_DISKS", "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", "FAILED_TO_START_DATA_TRANSFER"
    #   resp.source_server.data_replication_info.data_replication_error.raw_error #=> String
    #   resp.source_server.data_replication_info.staging_availability_zone #=> String
    #   resp.source_server.data_replication_info.staging_outpost_arn #=> String
    #   resp.source_server.life_cycle.added_to_service_date_time #=> String
    #   resp.source_server.life_cycle.first_byte_date_time #=> String
    #   resp.source_server.life_cycle.elapsed_replication_duration #=> String
    #   resp.source_server.life_cycle.last_seen_by_service_date_time #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.api_call_date_time #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.job_id #=> String
    #   resp.source_server.life_cycle.last_launch.initiated.type #=> String, one of "RECOVERY", "DRILL"
    #   resp.source_server.life_cycle.last_launch.status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.source_server.source_properties.last_updated_date_time #=> String
    #   resp.source_server.source_properties.recommended_instance_type #=> String
    #   resp.source_server.source_properties.identification_hints.fqdn #=> String
    #   resp.source_server.source_properties.identification_hints.hostname #=> String
    #   resp.source_server.source_properties.identification_hints.vm_ware_uuid #=> String
    #   resp.source_server.source_properties.identification_hints.aws_instance_id #=> String
    #   resp.source_server.source_properties.network_interfaces #=> Array
    #   resp.source_server.source_properties.network_interfaces[0].mac_address #=> String
    #   resp.source_server.source_properties.network_interfaces[0].ips #=> Array
    #   resp.source_server.source_properties.network_interfaces[0].ips[0] #=> String
    #   resp.source_server.source_properties.network_interfaces[0].is_primary #=> Boolean
    #   resp.source_server.source_properties.disks #=> Array
    #   resp.source_server.source_properties.disks[0].device_name #=> String
    #   resp.source_server.source_properties.disks[0].bytes #=> Integer
    #   resp.source_server.source_properties.cpus #=> Array
    #   resp.source_server.source_properties.cpus[0].cores #=> Integer
    #   resp.source_server.source_properties.cpus[0].model_name #=> String
    #   resp.source_server.source_properties.ram_bytes #=> Integer
    #   resp.source_server.source_properties.os.full_string #=> String
    #   resp.source_server.source_properties.supports_nitro_instances #=> Boolean
    #   resp.source_server.source_properties.architecture #=> String, one of "x86_64", "arm64"
    #   resp.source_server.staging_area.status #=> String, one of "EXTENDED", "EXTENSION_ERROR", "NOT_EXTENDED"
    #   resp.source_server.staging_area.staging_account_id #=> String
    #   resp.source_server.staging_area.staging_source_server_arn #=> String
    #   resp.source_server.staging_area.error_message #=> String
    #   resp.source_server.source_cloud_properties.origin_account_id #=> String
    #   resp.source_server.source_cloud_properties.origin_region #=> String
    #   resp.source_server.source_cloud_properties.origin_availability_zone #=> String
    #   resp.source_server.source_cloud_properties.source_outpost_arn #=> String
    #   resp.source_server.replication_direction #=> String, one of "FAILOVER", "FAILBACK"
    #   resp.source_server.reversed_direction_source_server_arn #=> String
    #   resp.source_server.source_network_id #=> String
    #   resp.source_server.agent_version #=> String
    #   resp.source_server.multi_az_enabled_type #=> String, one of "MULTI_AZ_ENABLED_VOLUME"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StopReplication AWS API Documentation
    #
    # @overload stop_replication(params = {})
    # @param [Hash] params ({})
    def stop_replication(params = {}, options = {})
      req = build_request(:stop_replication, params)
      req.send_request(options)
    end

    # Stops replication for a Source Network. This action would make the
    # Source Network unprotected.
    #
    # @option params [required, String] :source_network_id
    #   ID of the Source Network to stop replication.
    #
    # @return [Types::StopSourceNetworkReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StopSourceNetworkReplicationResponse#source_network #source_network} => Types::SourceNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_source_network_replication({
    #     source_network_id: "SourceNetworkID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_network.source_network_id #=> String
    #   resp.source_network.source_vpc_id #=> String
    #   resp.source_network.arn #=> String
    #   resp.source_network.tags #=> Hash
    #   resp.source_network.tags["TagKey"] #=> String
    #   resp.source_network.replication_status #=> String, one of "STOPPED", "IN_PROGRESS", "PROTECTED", "ERROR"
    #   resp.source_network.replication_status_details #=> String
    #   resp.source_network.cfn_stack_name #=> String
    #   resp.source_network.source_region #=> String
    #   resp.source_network.source_account_id #=> String
    #   resp.source_network.last_recovery.api_call_date_time #=> Time
    #   resp.source_network.last_recovery.job_id #=> String
    #   resp.source_network.last_recovery.last_recovery_result #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCESS", "FAIL", "PARTIAL_SUCCESS", "ASSOCIATE_SUCCESS", "ASSOCIATE_FAIL"
    #   resp.source_network.launched_vpc_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/StopSourceNetworkReplication AWS API Documentation
    #
    # @overload stop_source_network_replication(params = {})
    # @param [Hash] params ({})
    def stop_source_network_replication(params = {}, options = {})
      req = build_request(:stop_source_network_replication, params)
      req.send_request(options)
    end

    # Adds or overwrites only the specified tags for the specified Elastic
    # Disaster Recovery resource or resources. When you specify an existing
    # tag key, the value is overwritten with the new value. Each resource
    # can have a maximum of 50 tags. Each tag consists of a key and optional
    # value.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the resource for which tags are to be added or updated.
    #
    # @option params [required, Hash<String,String>] :tags
    #   Array of tags to be added or updated.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Initiates a Job for terminating the EC2 resources associated with the
    # specified Recovery Instances, and then will delete the Recovery
    # Instances from the Elastic Disaster Recovery service.
    #
    # @option params [required, Array<String>] :recovery_instance_i_ds
    #   The IDs of the Recovery Instances that should be terminated.
    #
    # @return [Types::TerminateRecoveryInstancesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::TerminateRecoveryInstancesResponse#job #job} => Types::Job
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.terminate_recovery_instances({
    #     recovery_instance_i_ds: ["RecoveryInstanceID"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.job.job_id #=> String
    #   resp.job.arn #=> String
    #   resp.job.type #=> String, one of "LAUNCH", "TERMINATE", "CREATE_CONVERTED_SNAPSHOT"
    #   resp.job.initiated_by #=> String, one of "START_RECOVERY", "START_DRILL", "FAILBACK", "DIAGNOSTIC", "TERMINATE_RECOVERY_INSTANCES", "TARGET_ACCOUNT", "CREATE_NETWORK_RECOVERY", "UPDATE_NETWORK_RECOVERY", "ASSOCIATE_NETWORK_RECOVERY"
    #   resp.job.creation_date_time #=> String
    #   resp.job.end_date_time #=> String
    #   resp.job.status #=> String, one of "PENDING", "STARTED", "COMPLETED"
    #   resp.job.participating_servers #=> Array
    #   resp.job.participating_servers[0].source_server_id #=> String
    #   resp.job.participating_servers[0].recovery_instance_id #=> String
    #   resp.job.participating_servers[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #   resp.job.participating_servers[0].launch_actions_status.ssm_agent_discovery_datetime #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs #=> Array
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_code #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.type #=> String, one of "SSM_AUTOMATION", "SSM_COMMAND"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.name #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.active #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.order #=> Integer
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.action_version #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.optional #=> Boolean
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters #=> Hash
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].value #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.parameters["LaunchActionParameterName"].type #=> String, one of "SSM_STORE", "DYNAMIC"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.description #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].action.category #=> String, one of "MONITORING", "VALIDATION", "CONFIGURATION", "SECURITY", "OTHER"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].run_id #=> String
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.job.participating_servers[0].launch_actions_status.runs[0].failure_reason #=> String
    #   resp.job.tags #=> Hash
    #   resp.job.tags["TagKey"] #=> String
    #   resp.job.participating_resources #=> Array
    #   resp.job.participating_resources[0].participating_resource_id.source_network_id #=> String
    #   resp.job.participating_resources[0].launch_status #=> String, one of "PENDING", "IN_PROGRESS", "LAUNCHED", "FAILED", "TERMINATED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/TerminateRecoveryInstances AWS API Documentation
    #
    # @overload terminate_recovery_instances(params = {})
    # @param [Hash] params ({})
    def terminate_recovery_instances(params = {}, options = {})
      req = build_request(:terminate_recovery_instances, params)
      req.send_request(options)
    end

    # Deletes the specified set of tags from the specified set of Elastic
    # Disaster Recovery resources.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the resource for which tags are to be removed.
    #
    # @option params [required, Array<String>] :tag_keys
    #   Array of tags to be removed.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Allows you to update the failback replication configuration of a
    # Recovery Instance by ID.
    #
    # @option params [required, String] :recovery_instance_id
    #   The ID of the Recovery Instance.
    #
    # @option params [String] :name
    #   The name of the Failback Replication Configuration.
    #
    # @option params [Integer] :bandwidth_throttling
    #   Configure bandwidth throttling for the outbound data transfer rate of
    #   the Recovery Instance in Mbps.
    #
    # @option params [Boolean] :use_private_ip
    #   Whether to use Private IP for the failback replication of the Recovery
    #   Instance.
    #
    # @option params [String] :internet_protocol
    #   Which version of the Internet Protocol to use for replication of data.
    #   (IPv4 or IPv6)
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_failback_replication_configuration({
    #     recovery_instance_id: "RecoveryInstanceID", # required
    #     name: "BoundedString",
    #     bandwidth_throttling: 1,
    #     use_private_ip: false,
    #     internet_protocol: "IPV4", # accepts IPV4, IPV6
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateFailbackReplicationConfiguration AWS API Documentation
    #
    # @overload update_failback_replication_configuration(params = {})
    # @param [Hash] params ({})
    def update_failback_replication_configuration(params = {}, options = {})
      req = build_request(:update_failback_replication_configuration, params)
      req.send_request(options)
    end

    # Updates a LaunchConfiguration by Source Server ID.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server that we want to retrieve a Launch
    #   Configuration for.
    #
    # @option params [String] :name
    #   The name of the launch configuration.
    #
    # @option params [String] :launch_disposition
    #   The state of the Recovery Instance in EC2 after the recovery
    #   operation.
    #
    # @option params [String] :target_instance_type_right_sizing_method
    #   Whether Elastic Disaster Recovery should try to automatically choose
    #   the instance type that best matches the OS, CPU, and RAM of your
    #   Source Server.
    #
    # @option params [Boolean] :copy_private_ip
    #   Whether we should copy the Private IP of the Source Server to the
    #   Recovery Instance.
    #
    # @option params [Boolean] :copy_tags
    #   Whether we want to copy the tags of the Source Server to the EC2
    #   machine of the Recovery Instance.
    #
    # @option params [Types::Licensing] :licensing
    #   The licensing configuration to be used for this launch configuration.
    #
    # @option params [Boolean] :post_launch_enabled
    #   Whether we want to enable post-launch actions for the Source Server.
    #
    # @option params [Types::LaunchIntoInstanceProperties] :launch_into_instance_properties
    #   Launch into existing instance properties.
    #
    # @option params [String] :recovery_mode
    #   Recovery mode.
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
    #   * {Types::LaunchConfiguration#post_launch_enabled #post_launch_enabled} => Boolean
    #   * {Types::LaunchConfiguration#launch_into_instance_properties #launch_into_instance_properties} => Types::LaunchIntoInstanceProperties
    #   * {Types::LaunchConfiguration#recovery_mode #recovery_mode} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_launch_configuration({
    #     source_server_id: "SourceServerID", # required
    #     name: "SmallBoundedString",
    #     launch_disposition: "STOPPED", # accepts STOPPED, STARTED
    #     target_instance_type_right_sizing_method: "NONE", # accepts NONE, BASIC, IN_AWS
    #     copy_private_ip: false,
    #     copy_tags: false,
    #     licensing: {
    #       os_byol: false,
    #     },
    #     post_launch_enabled: false,
    #     launch_into_instance_properties: {
    #       launch_into_ec2_instance_id: "EC2InstanceID",
    #     },
    #     recovery_mode: "FAST", # accepts FAST, OPTIMAL
    #   })
    #
    # @example Response structure
    #
    #   resp.source_server_id #=> String
    #   resp.name #=> String
    #   resp.ec2_launch_template_id #=> String
    #   resp.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC", "IN_AWS"
    #   resp.copy_private_ip #=> Boolean
    #   resp.copy_tags #=> Boolean
    #   resp.licensing.os_byol #=> Boolean
    #   resp.post_launch_enabled #=> Boolean
    #   resp.launch_into_instance_properties.launch_into_ec2_instance_id #=> String
    #   resp.recovery_mode #=> String, one of "FAST", "OPTIMAL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateLaunchConfiguration AWS API Documentation
    #
    # @overload update_launch_configuration(params = {})
    # @param [Hash] params ({})
    def update_launch_configuration(params = {}, options = {})
      req = build_request(:update_launch_configuration, params)
      req.send_request(options)
    end

    # Updates an existing Launch Configuration Template by ID.
    #
    # @option params [required, String] :launch_configuration_template_id
    #   Launch Configuration Template ID.
    #
    # @option params [String] :launch_disposition
    #   Launch disposition.
    #
    # @option params [String] :target_instance_type_right_sizing_method
    #   Target instance type right-sizing method.
    #
    # @option params [Boolean] :copy_private_ip
    #   Copy private IP.
    #
    # @option params [Boolean] :copy_tags
    #   Copy tags.
    #
    # @option params [Types::Licensing] :licensing
    #   Licensing.
    #
    # @option params [String] :export_bucket_arn
    #   S3 bucket ARN to export Source Network templates.
    #
    # @option params [Boolean] :post_launch_enabled
    #   Whether we want to activate post-launch actions.
    #
    # @option params [Boolean] :launch_into_source_instance
    #   DRS will set the 'launch into instance ID' of any source server when
    #   performing a drill, recovery or failback to the previous region or
    #   availability zone, using the instance ID of the source instance.
    #
    # @option params [String] :recovery_mode
    #   Recovery mode.
    #
    # @return [Types::UpdateLaunchConfigurationTemplateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateLaunchConfigurationTemplateResponse#launch_configuration_template #launch_configuration_template} => Types::LaunchConfigurationTemplate
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_launch_configuration_template({
    #     launch_configuration_template_id: "LaunchConfigurationTemplateID", # required
    #     launch_disposition: "STOPPED", # accepts STOPPED, STARTED
    #     target_instance_type_right_sizing_method: "NONE", # accepts NONE, BASIC, IN_AWS
    #     copy_private_ip: false,
    #     copy_tags: false,
    #     licensing: {
    #       os_byol: false,
    #     },
    #     export_bucket_arn: "ARN",
    #     post_launch_enabled: false,
    #     launch_into_source_instance: false,
    #     recovery_mode: "FAST", # accepts FAST, OPTIMAL
    #   })
    #
    # @example Response structure
    #
    #   resp.launch_configuration_template.launch_configuration_template_id #=> String
    #   resp.launch_configuration_template.arn #=> String
    #   resp.launch_configuration_template.tags #=> Hash
    #   resp.launch_configuration_template.tags["TagKey"] #=> String
    #   resp.launch_configuration_template.launch_disposition #=> String, one of "STOPPED", "STARTED"
    #   resp.launch_configuration_template.target_instance_type_right_sizing_method #=> String, one of "NONE", "BASIC", "IN_AWS"
    #   resp.launch_configuration_template.copy_private_ip #=> Boolean
    #   resp.launch_configuration_template.copy_tags #=> Boolean
    #   resp.launch_configuration_template.licensing.os_byol #=> Boolean
    #   resp.launch_configuration_template.export_bucket_arn #=> String
    #   resp.launch_configuration_template.post_launch_enabled #=> Boolean
    #   resp.launch_configuration_template.launch_into_source_instance #=> Boolean
    #   resp.launch_configuration_template.recovery_mode #=> String, one of "FAST", "OPTIMAL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateLaunchConfigurationTemplate AWS API Documentation
    #
    # @overload update_launch_configuration_template(params = {})
    # @param [Hash] params ({})
    def update_launch_configuration_template(params = {}, options = {})
      req = build_request(:update_launch_configuration_template, params)
      req.send_request(options)
    end

    # Updates a Recovery Plan's name or description.
    #
    # @option params [required, String] :recovery_plan_arn
    #   The ARN of the Recovery Plan to update.
    #
    # @option params [String] :name
    #   The name of a Recovery Plan.
    #
    # @option params [String] :description
    #   The description of a Recovery Plan.
    #
    # @return [Types::UpdateRecoveryPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateRecoveryPlanResponse#recovery_plan #recovery_plan} => Types::RecoveryPlan
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_recovery_plan({
    #     recovery_plan_arn: "StrictDRSARN", # required
    #     name: "RecoveryPlanName",
    #     description: "RecoveryPlanDescription",
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan.recovery_plan_arn #=> String
    #   resp.recovery_plan.name #=> String
    #   resp.recovery_plan.description #=> String
    #   resp.recovery_plan.status #=> String, one of "ACTIVE", "INVALID"
    #   resp.recovery_plan.created_at #=> String
    #   resp.recovery_plan.updated_at #=> String
    #   resp.recovery_plan.tags #=> Hash
    #   resp.recovery_plan.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateRecoveryPlan AWS API Documentation
    #
    # @overload update_recovery_plan(params = {})
    # @param [Hash] params ({})
    def update_recovery_plan(params = {}, options = {})
      req = build_request(:update_recovery_plan, params)
      req.send_request(options)
    end

    # Updates an execution step. Supports two actions: (1) skip a step that
    # is in `NOT_STARTED` or `FAILED` status; (2) update the wait duration
    # of a `WAIT` type step that is in `NOT_STARTED` status.
    #
    # @option params [required, String] :recovery_plan_execution_step_arn
    #   The ARN of the execution step to update.
    #
    # @option params [String] :status
    #   Only SKIPPED is accepted. Step must be in NOT\_STARTED or FAILED
    #   status.
    #
    # @option params [Array<Types::RecoveryPlanServer>] :servers
    #   Full replacement of the server list. Only allowed when the step is in
    #   NOT\_STARTED status (Server type steps only).
    #
    # @option params [Integer] :wait_duration_minutes
    #   Updated wait duration. Only allowed when the step is in NOT\_STARTED
    #   status (Wait type steps only).
    #
    # @return [Types::UpdateRecoveryPlanExecutionStepResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateRecoveryPlanExecutionStepResponse#recovery_plan_execution_step #recovery_plan_execution_step} => Types::RecoveryPlanExecutionStep
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_recovery_plan_execution_step({
    #     recovery_plan_execution_step_arn: "StrictDRSARN", # required
    #     status: "NOT_STARTED", # accepts NOT_STARTED, EXECUTING, WAITING, COMPLETED, FAILED, TIMED_OUT, SKIPPED
    #     servers: [
    #       {
    #         server_arn: "SourceServerARN", # required
    #         impact_level: "CRITICAL", # accepts CRITICAL, OPTIONAL
    #       },
    #     ],
    #     wait_duration_minutes: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_execution_step.recovery_plan_execution_step_arn #=> String
    #   resp.recovery_plan_execution_step.step_index #=> Integer
    #   resp.recovery_plan_execution_step.status #=> String, one of "NOT_STARTED", "EXECUTING", "WAITING", "COMPLETED", "FAILED", "TIMED_OUT", "SKIPPED"
    #   resp.recovery_plan_execution_step.step_name #=> String
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers #=> Array
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_execution_step.configuration.execution_server_step_configuration.servers[0].job_id #=> String
    #   resp.recovery_plan_execution_step.configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_execution_step.error_detail.message #=> String
    #   resp.recovery_plan_execution_step.error_detail.code #=> String
    #   resp.recovery_plan_execution_step.attempt #=> Integer
    #   resp.recovery_plan_execution_step.created_at #=> String
    #   resp.recovery_plan_execution_step.updated_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateRecoveryPlanExecutionStep AWS API Documentation
    #
    # @overload update_recovery_plan_execution_step(params = {})
    # @param [Hash] params ({})
    def update_recovery_plan_execution_step(params = {}, options = {})
      req = build_request(:update_recovery_plan_execution_step, params)
      req.send_request(options)
    end

    # Updates a Recovery Plan step's name or configuration. Step type is
    # immutable.
    #
    # @option params [required, String] :recovery_plan_step_arn
    #   The ARN of the Recovery Plan step to update.
    #
    # @option params [String] :step_name
    #   The name of a Recovery Plan Step.
    #
    # @option params [Types::RecoveryPlanStepConfiguration] :configuration
    #   Type-specific configuration for a recovery plan step. Exactly one
    #   member must be set.
    #
    # @return [Types::UpdateRecoveryPlanStepResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateRecoveryPlanStepResponse#recovery_plan_step #recovery_plan_step} => Types::RecoveryPlanStep
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_recovery_plan_step({
    #     recovery_plan_step_arn: "StrictDRSARN", # required
    #     step_name: "RecoveryPlanStepName",
    #     configuration: {
    #       server_step_configuration: {
    #         servers: [ # required
    #           {
    #             server_arn: "SourceServerARN", # required
    #             impact_level: "CRITICAL", # accepts CRITICAL, OPTIONAL
    #           },
    #         ],
    #       },
    #       wait_step_configuration: {
    #         wait_duration_minutes: 1, # required
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.recovery_plan_step.recovery_plan_step_arn #=> String
    #   resp.recovery_plan_step.step_order #=> Integer
    #   resp.recovery_plan_step.step_name #=> String
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers #=> Array
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers[0].server_arn #=> String
    #   resp.recovery_plan_step.configuration.server_step_configuration.servers[0].impact_level #=> String, one of "CRITICAL", "OPTIONAL"
    #   resp.recovery_plan_step.configuration.wait_step_configuration.wait_duration_minutes #=> Integer
    #   resp.recovery_plan_step.created_at #=> String
    #   resp.recovery_plan_step.updated_at #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateRecoveryPlanStep AWS API Documentation
    #
    # @overload update_recovery_plan_step(params = {})
    # @param [Hash] params ({})
    def update_recovery_plan_step(params = {}, options = {})
      req = build_request(:update_recovery_plan_step, params)
      req.send_request(options)
    end

    # Allows you to update a ReplicationConfiguration by Source Server ID.
    #
    # @option params [required, String] :source_server_id
    #   The ID of the Source Server for this Replication Configuration.
    #
    # @option params [String] :name
    #   The name of the Replication Configuration.
    #
    # @option params [String] :staging_area_subnet_id
    #   The subnet to be used by the replication staging area.
    #
    # @option params [Boolean] :associate_default_security_group
    #   Whether to associate the default Elastic Disaster Recovery Security
    #   group with the Replication Configuration.
    #
    # @option params [Array<String>] :replication_servers_security_groups_i_ds
    #   The security group IDs that will be used by the replication server.
    #
    # @option params [String] :replication_server_instance_type
    #   The instance type to be used for the replication server.
    #
    # @option params [Boolean] :use_dedicated_replication_server
    #   Whether to use a dedicated Replication Server in the replication
    #   staging area.
    #
    # @option params [String] :default_large_staging_disk_type
    #   The Staging Disk EBS volume type to be used during replication.
    #
    # @option params [Array<Types::ReplicationConfigurationReplicatedDisk>] :replicated_disks
    #   The configuration of the disks of the Source Server to be replicated.
    #
    # @option params [String] :ebs_encryption
    #   The type of EBS encryption to be used during replication.
    #
    # @option params [String] :ebs_encryption_key_arn
    #   The ARN of the EBS encryption key to be used during replication.
    #
    # @option params [Integer] :bandwidth_throttling
    #   Configure bandwidth throttling for the outbound data transfer rate of
    #   the Source Server in Mbps.
    #
    # @option params [String] :data_plane_routing
    #   The data plane routing mechanism that will be used for replication.
    #
    # @option params [Boolean] :create_public_ip
    #   Whether to create a Public IP for the Recovery Instance by default.
    #
    # @option params [Hash<String,String>] :staging_area_tags
    #   A set of tags to be associated with all resources created in the
    #   replication staging area: EC2 replication server, EBS volumes, EBS
    #   snapshots, etc.
    #
    # @option params [Array<Types::PITPolicyRule>] :pit_policy
    #   The Point in time (PIT) policy to manage snapshots taken during
    #   replication.
    #
    # @option params [Boolean] :auto_replicate_new_disks
    #   Whether to allow the AWS replication agent to automatically replicate
    #   newly added disks.
    #
    # @option params [String] :internet_protocol
    #   Which version of the Internet Protocol to use for replication of data.
    #   (IPv4 or IPv6)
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
    #   * {Types::ReplicationConfiguration#pit_policy #pit_policy} => Array&lt;Types::PITPolicyRule&gt;
    #   * {Types::ReplicationConfiguration#auto_replicate_new_disks #auto_replicate_new_disks} => Boolean
    #   * {Types::ReplicationConfiguration#internet_protocol #internet_protocol} => String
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
    #     default_large_staging_disk_type: "GP2", # accepts GP2, GP3, ST1, AUTO
    #     replicated_disks: [
    #       {
    #         device_name: "BoundedString",
    #         is_boot_disk: false,
    #         staging_disk_type: "AUTO", # accepts AUTO, GP2, GP3, IO1, IO2, SC1, ST1, STANDARD
    #         iops: 1,
    #         throughput: 1,
    #         optimized_staging_disk_type: "AUTO", # accepts AUTO, GP2, GP3, IO1, IO2, SC1, ST1, STANDARD
    #       },
    #     ],
    #     ebs_encryption: "DEFAULT", # accepts DEFAULT, CUSTOM, NONE
    #     ebs_encryption_key_arn: "ARN",
    #     bandwidth_throttling: 1,
    #     data_plane_routing: "PRIVATE_IP", # accepts PRIVATE_IP, PUBLIC_IP
    #     create_public_ip: false,
    #     staging_area_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     pit_policy: [
    #       {
    #         rule_id: 1,
    #         units: "MINUTE", # required, accepts MINUTE, HOUR, DAY
    #         interval: 1, # required
    #         retention_duration: 1, # required
    #         enabled: false,
    #       },
    #     ],
    #     auto_replicate_new_disks: false,
    #     internet_protocol: "IPV4", # accepts IPV4, IPV6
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
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "GP3", "ST1", "AUTO"
    #   resp.replicated_disks #=> Array
    #   resp.replicated_disks[0].device_name #=> String
    #   resp.replicated_disks[0].is_boot_disk #=> Boolean
    #   resp.replicated_disks[0].staging_disk_type #=> String, one of "AUTO", "GP2", "GP3", "IO1", "IO2", "SC1", "ST1", "STANDARD"
    #   resp.replicated_disks[0].iops #=> Integer
    #   resp.replicated_disks[0].throughput #=> Integer
    #   resp.replicated_disks[0].optimized_staging_disk_type #=> String, one of "AUTO", "GP2", "GP3", "IO1", "IO2", "SC1", "ST1", "STANDARD"
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM", "NONE"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.pit_policy #=> Array
    #   resp.pit_policy[0].rule_id #=> Integer
    #   resp.pit_policy[0].units #=> String, one of "MINUTE", "HOUR", "DAY"
    #   resp.pit_policy[0].interval #=> Integer
    #   resp.pit_policy[0].retention_duration #=> Integer
    #   resp.pit_policy[0].enabled #=> Boolean
    #   resp.auto_replicate_new_disks #=> Boolean
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateReplicationConfiguration AWS API Documentation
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
    #   The Replication Configuration Template ID.
    #
    # @option params [String] :arn
    #   The Replication Configuration Template ARN.
    #
    # @option params [String] :staging_area_subnet_id
    #   The subnet to be used by the replication staging area.
    #
    # @option params [Boolean] :associate_default_security_group
    #   Whether to associate the default Elastic Disaster Recovery Security
    #   group with the Replication Configuration Template.
    #
    # @option params [Array<String>] :replication_servers_security_groups_i_ds
    #   The security group IDs that will be used by the replication server.
    #
    # @option params [String] :replication_server_instance_type
    #   The instance type to be used for the replication server.
    #
    # @option params [Boolean] :use_dedicated_replication_server
    #   Whether to use a dedicated Replication Server in the replication
    #   staging area.
    #
    # @option params [String] :default_large_staging_disk_type
    #   The Staging Disk EBS volume type to be used during replication.
    #
    # @option params [String] :ebs_encryption
    #   The type of EBS encryption to be used during replication.
    #
    # @option params [String] :ebs_encryption_key_arn
    #   The ARN of the EBS encryption key to be used during replication.
    #
    # @option params [Integer] :bandwidth_throttling
    #   Configure bandwidth throttling for the outbound data transfer rate of
    #   the Source Server in Mbps.
    #
    # @option params [String] :data_plane_routing
    #   The data plane routing mechanism that will be used for replication.
    #
    # @option params [Boolean] :create_public_ip
    #   Whether to create a Public IP for the Recovery Instance by default.
    #
    # @option params [Hash<String,String>] :staging_area_tags
    #   A set of tags to be associated with all resources created in the
    #   replication staging area: EC2 replication server, EBS volumes, EBS
    #   snapshots, etc.
    #
    # @option params [Array<Types::PITPolicyRule>] :pit_policy
    #   The Point in time (PIT) policy to manage snapshots taken during
    #   replication.
    #
    # @option params [Boolean] :auto_replicate_new_disks
    #   Whether to allow the AWS replication agent to automatically replicate
    #   newly added disks.
    #
    # @option params [String] :internet_protocol
    #   Which version of the Internet Protocol to use for replication of data.
    #   (IPv4 or IPv6)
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
    #   * {Types::ReplicationConfigurationTemplate#tags #tags} => Hash&lt;String,String&gt;
    #   * {Types::ReplicationConfigurationTemplate#pit_policy #pit_policy} => Array&lt;Types::PITPolicyRule&gt;
    #   * {Types::ReplicationConfigurationTemplate#auto_replicate_new_disks #auto_replicate_new_disks} => Boolean
    #   * {Types::ReplicationConfigurationTemplate#internet_protocol #internet_protocol} => String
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
    #     default_large_staging_disk_type: "GP2", # accepts GP2, GP3, ST1, AUTO
    #     ebs_encryption: "DEFAULT", # accepts DEFAULT, CUSTOM, NONE
    #     ebs_encryption_key_arn: "ARN",
    #     bandwidth_throttling: 1,
    #     data_plane_routing: "PRIVATE_IP", # accepts PRIVATE_IP, PUBLIC_IP
    #     create_public_ip: false,
    #     staging_area_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     pit_policy: [
    #       {
    #         rule_id: 1,
    #         units: "MINUTE", # required, accepts MINUTE, HOUR, DAY
    #         interval: 1, # required
    #         retention_duration: 1, # required
    #         enabled: false,
    #       },
    #     ],
    #     auto_replicate_new_disks: false,
    #     internet_protocol: "IPV4", # accepts IPV4, IPV6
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
    #   resp.default_large_staging_disk_type #=> String, one of "GP2", "GP3", "ST1", "AUTO"
    #   resp.ebs_encryption #=> String, one of "DEFAULT", "CUSTOM", "NONE"
    #   resp.ebs_encryption_key_arn #=> String
    #   resp.bandwidth_throttling #=> Integer
    #   resp.data_plane_routing #=> String, one of "PRIVATE_IP", "PUBLIC_IP"
    #   resp.create_public_ip #=> Boolean
    #   resp.staging_area_tags #=> Hash
    #   resp.staging_area_tags["TagKey"] #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #   resp.pit_policy #=> Array
    #   resp.pit_policy[0].rule_id #=> Integer
    #   resp.pit_policy[0].units #=> String, one of "MINUTE", "HOUR", "DAY"
    #   resp.pit_policy[0].interval #=> Integer
    #   resp.pit_policy[0].retention_duration #=> Integer
    #   resp.pit_policy[0].enabled #=> Boolean
    #   resp.auto_replicate_new_disks #=> Boolean
    #   resp.internet_protocol #=> String, one of "IPV4", "IPV6"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/drs-2020-02-26/UpdateReplicationConfigurationTemplate AWS API Documentation
    #
    # @overload update_replication_configuration_template(params = {})
    # @param [Hash] params ({})
    def update_replication_configuration_template(params = {}, options = {})
      req = build_request(:update_replication_configuration_template, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::Drs')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-drs'
      context[:gem_version] = '1.86.0'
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
