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

module Aws::AmplifyGen3
  # An API client for AmplifyGen3.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::AmplifyGen3::Client.new(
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

    @identifier = :amplifygen3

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
    add_plugin(Aws::AmplifyGen3::Plugins::Endpoints)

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
    #   @option options [Aws::AmplifyGen3::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::AmplifyGen3::EndpointParameters`.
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

    # Accepts a deployment for a specific commit from a forked-repository
    # pull request. Each commit must be accepted before it can be deployed
    # to a preview environment.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :commit_sha
    #   The full commit SHA in the forked-repository pull request to accept.
    #
    # @option params [String] :pull_request_number
    #   The number of the forked-repository pull request.
    #
    # @return [Types::AcceptForkPullRequestDeploymentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptForkPullRequestDeploymentResponse#outcome #outcome} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_fork_pull_request_deployment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     commit_sha: "CommitSha", # required
    #     pull_request_number: "PullRequestNumber",
    #   })
    #
    # @example Response structure
    #
    #   resp.outcome #=> String, one of "ACCEPTED", "ALREADY_ACCEPTED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AcceptForkPullRequestDeployment AWS API Documentation
    #
    # @overload accept_fork_pull_request_deployment(params = {})
    # @param [Hash] params ({})
    def accept_fork_pull_request_deployment(params = {}, options = {})
      req = build_request(:accept_fork_pull_request_deployment, params)
      req.send_request(options)
    end

    # Cancels an in-progress gradual rollout for an alias of an environment
    # and returns traffic to the previous deployment.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :alias_name
    #   The name of the alias.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_gradual_rollout({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     alias_name: "AliasName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CancelGradualRollout AWS API Documentation
    #
    # @overload cancel_gradual_rollout(params = {})
    # @param [Hash] params ({})
    def cancel_gradual_rollout(params = {}, options = {})
      req = build_request(:cancel_gradual_rollout, params)
      req.send_request(options)
    end

    # Creates a new Amplify Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [Types::AppSourceConfigRequest] :source_config
    #   The source repository configuration for the app.
    #
    # @option params [Types::AppWebConfigRequest] :web
    #   The web hosting settings for the app.
    #
    # @option params [Types::AppBackendRequest] :backend
    #   The backend settings for the app. Omit this for a frontend-only app.
    #
    # @option params [required, Array<Types::DefaultEnvironmentConfiguration>] :default_environments_configuration
    #   The settings for the Production and Preview environments that Amplify
    #   creates for the app. Specify one entry for each environment.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the resource.
    #
    # @return [Types::CreateAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAppResponse#app_arn #app_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_app({
    #     app_name: "AppName", # required
    #     source_config: {
    #       git_hub_source: {
    #         repository_url: "AppGitHubSourceRequestRepositoryUrlString", # required
    #         production_branch: "AppGitHubSourceRequestProductionBranchString", # required
    #       },
    #       git_lab_source: {
    #         repository_url: "AppGitLabSourceRequestRepositoryUrlString", # required
    #         owner: "AppGitLabSourceRequestOwnerString", # required
    #         production_branch: "AppGitLabSourceRequestProductionBranchString", # required
    #       },
    #     },
    #     web: {
    #       build_config: {
    #         install_command: "AppBuildConfigRequestInstallCommandString",
    #         build_command: "AppBuildConfigRequestBuildCommandString",
    #         root_directory: "AppBuildConfigRequestRootDirectoryString",
    #         output_directory: "AppBuildConfigRequestOutputDirectoryString",
    #       },
    #     },
    #     backend: {
    #       migrations_directory: "AppBackendRequestMigrationsDirectoryString",
    #     },
    #     default_environments_configuration: [ # required
    #       {
    #         environment_type: "PRODUCTION", # required, accepts PRODUCTION, PREVIEW
    #         environment_permissions_config: { # required
    #           execution_role_arn: "EnvironmentRoleArn", # required
    #           permission_mode: "SCOPED", # accepts SCOPED, FULL
    #         },
    #         environment_network_config: {
    #           build_network_connector_arn: "NetworkConnectorArn",
    #           compute_network_connector_arn: "NetworkConnectorArn",
    #         },
    #         backend: {
    #           auth: "AuthConfigDocument",
    #           database: {
    #             max_backend_capacity_units: 1,
    #             backup_retention_days: 1,
    #           },
    #         },
    #       },
    #     ],
    #     tags: {
    #       "TagMapKeyString" => "TagMapValueString",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.app_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateApp AWS API Documentation
    #
    # @overload create_app(params = {})
    # @param [Hash] params ({})
    def create_app(params = {}, options = {})
      req = build_request(:create_app, params)
      req.send_request(options)
    end

    # Creates a deployment for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [Types::DeploymentSourceConfigRequest] :source_config
    #   The source to deploy.
    #
    # @option params [String] :description
    #   The description of the deployment.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the resource.
    #
    # @option params [String] :branch_arn
    #   The Amazon Resource Name (ARN) of the branch to deploy to. This
    #   applies only to an app with a backend. The branch must belong to the
    #   same app and environment. In the Production environment, it must be
    #   the production branch. If you omit this, Amplify chooses the branch
    #   and creates it if it doesn't exist.
    #
    # @option params [String] :publishable_key_action
    #   Specifies what the deployment does with the branch's publishable key,
    #   for an app with a backend. CREATE\_NEW creates a new key that this
    #   deployment and later deployments use. The previous key stays active
    #   until you revoke it with RevokeApiKey. REUSE, the default, uses the
    #   branch's current key.
    #
    # @return [Types::CreateDeploymentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateDeploymentResponse#deployment_id #deployment_id} => String
    #   * {Types::CreateDeploymentResponse#deployment_arn #deployment_arn} => String
    #   * {Types::CreateDeploymentResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_deployment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     source_config: {
    #       git_source: {
    #         git_ref: "DeploymentGitSourceRequestGitRefString", # required
    #       },
    #       manual_upload_source: {
    #         source_upload_id: "SourceUploadId", # required
    #         source_type: "SOURCE_CODE", # required, accepts SOURCE_CODE, PREBUILT_ARTIFACT
    #       },
    #     },
    #     description: "Description",
    #     tags: {
    #       "TagMapKeyString" => "TagMapValueString",
    #     },
    #     branch_arn: "BranchArn",
    #     publishable_key_action: "REUSE", # accepts REUSE, CREATE_NEW
    #   })
    #
    # @example Response structure
    #
    #   resp.deployment_id #=> String
    #   resp.deployment_arn #=> String
    #   resp.status #=> String, one of "QUEUED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "EXPIRED", "CANCELLED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateDeployment AWS API Documentation
    #
    # @overload create_deployment(params = {})
    # @param [Hash] params ({})
    def create_deployment(params = {}, options = {})
      req = build_request(:create_deployment, params)
      req.send_request(options)
    end

    # Creates a domain association that connects a custom domain to a Gen 3
    # app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :domain_name
    #   The fully qualified domain name.
    #
    # @option params [required, Types::Routing] :routing
    #   The routing configuration for the domain.
    #
    # @option params [required, String] :dns_management_type
    #   How DNS records for the domain are managed.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the resource.
    #
    # @return [Types::CreateDomainAssociationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateDomainAssociationResponse#domain_association_arn #domain_association_arn} => String
    #   * {Types::CreateDomainAssociationResponse#domain_status #domain_status} => String
    #   * {Types::CreateDomainAssociationResponse#dns_records #dns_records} => Array&lt;Types::DnsRecord&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_domain_association({
    #     app_name: "AppName", # required
    #     domain_name: "CustomDomainName", # required
    #     routing: { # required
    #       alias: {
    #         alias_arn: "AliasArn", # required
    #       },
    #       redirect: {
    #         target_url: "RedirectTargetUrl", # required
    #         status_code: "HTTP_301", # required, accepts HTTP_301, HTTP_302, HTTP_307, HTTP_308
    #       },
    #     },
    #     dns_management_type: "ROUTE_53", # required, accepts ROUTE_53, MANUAL, NS_DELEGATION
    #     tags: {
    #       "TagMapKeyString" => "TagMapValueString",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.domain_association_arn #=> String
    #   resp.domain_status #=> String, one of "CREATING", "PENDING_CERTIFICATE_VALIDATION", "PENDING_OWNERSHIP_VALIDATION", "PENDING_DNS_VALIDATION", "PENDING_NS_DELEGATION", "PROVISIONING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED", "DELETE_FAILED"
    #   resp.dns_records #=> Array
    #   resp.dns_records[0].type #=> String, one of "CNAME", "TXT", "A", "AAAA", "NS"
    #   resp.dns_records[0].name #=> String
    #   resp.dns_records[0].value #=> String
    #   resp.dns_records[0].purpose #=> String, one of "CERTIFICATE_VALIDATION", "OWNERSHIP_VERIFICATION", "NAMESERVER_DELEGATION", "DNS_VALIDATION"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateDomainAssociation AWS API Documentation
    #
    # @overload create_domain_association(params = {})
    # @param [Hash] params ({})
    def create_domain_association(params = {}, options = {})
      req = build_request(:create_domain_association, params)
      req.send_request(options)
    end

    # Creates an environment for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :environment_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the environment.
    #
    # @option params [String] :environment_role_permission_mode
    #   The permission mode for the environment's IAM role.
    #
    # @option params [Types::EnvironmentSourceConfigRequest] :source_config
    #   The source configuration for the environment.
    #
    # @option params [Types::GradualRolloutConfig] :gradual_rollout_config
    #   The gradual rollout settings for the environment.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the resource.
    #
    # @option params [Types::EnvironmentWebConfigRequest] :web
    #   The web hosting settings for the environment.
    #
    # @option params [Types::EnvironmentNetworkConfigRequest] :network_config
    #   The VPC network configuration for the environment.
    #
    # @option params [Types::EnvironmentBackendConfigRequest] :backend
    #   The backend settings for the environment. You can specify this only
    #   when the app has a backend. If you omit this, the default
    #   authentication settings and the plan's default database settings are
    #   used.
    #
    # @return [Types::CreateEnvironmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateEnvironmentResponse#environment_arn #environment_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_environment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     environment_role_arn: "EnvironmentRoleArn", # required
    #     environment_role_permission_mode: "SCOPED", # accepts SCOPED, FULL
    #     source_config: {
    #       git_source: {
    #         branch_match_patterns: ["BranchMatchPatternsMemberString"], # required
    #         deployment_trigger_events: ["PUSH"], # accepts PUSH, PULL_REQUEST, FORK_PULL_REQUEST
    #       },
    #     },
    #     gradual_rollout_config: {
    #       preset_config: {
    #         preset: "ALL_AT_ONCE", # required, accepts ALL_AT_ONCE, CANARY_10_PERCENT_5_MINUTES, CANARY_10_PERCENT_15_MINUTES, CANARY_10_PERCENT_30_MINUTES, LINEAR_10_PERCENT_EVERY_1_MINUTE, LINEAR_10_PERCENT_EVERY_3_MINUTES, LINEAR_10_PERCENT_EVERY_10_MINUTES
    #       },
    #     },
    #     tags: {
    #       "TagMapKeyString" => "TagMapValueString",
    #     },
    #     web: {
    #       environment_alias_config: {
    #         routing_mode: "AUTO_ROUTE_TO_LATEST", # accepts AUTO_ROUTE_TO_LATEST, MANUAL
    #       },
    #       skew_protection_config: {
    #         status: "ENABLED", # accepts ENABLED, DISABLED
    #         cookie_max_age_seconds: 1,
    #       },
    #     },
    #     network_config: {
    #       build_network_connector_arn: "NetworkConnectorArn",
    #       compute_network_connector_arn: "NetworkConnectorArn",
    #     },
    #     backend: {
    #       auth: "AuthConfigDocument",
    #       database: {
    #         max_backend_capacity_units: 1,
    #         backup_retention_days: 1,
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateEnvironment AWS API Documentation
    #
    # @overload create_environment(params = {})
    # @param [Hash] params ({})
    def create_environment(params = {}, options = {})
      req = build_request(:create_environment, params)
      req.send_request(options)
    end

    # Creates an integration configuration that makes an external resource
    # available to app environments. Amplify Gen 3 handles IAM permissions
    # and credential management automatically, so there are no role
    # assumptions in your application code.
    #
    # @option params [required, String] :integration_name
    #   The name of the integration.
    #
    # @option params [required, String] :integration_type_id
    #   The ID of the integration type.
    #
    # @option params [Types::ResourceConfiguration] :resource_configuration
    #   The resource configuration for the integration.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the resource.
    #
    # @option params [Array<Types::IntegrationEnvironmentVariableInput>] :environment_variables
    #   The environment variables.
    #
    # @return [Types::CreateIntegrationConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateIntegrationConfigurationResponse#integration_arn #integration_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_integration_configuration({
    #     integration_name: "IntegrationName", # required
    #     integration_type_id: "IntegrationTypeId", # required
    #     resource_configuration: {
    #       s3: {
    #         bucket_arn: "S3ConfigurationBucketArnString", # required
    #       },
    #       dsql: {
    #         cluster_arn: "DsqlConfigurationClusterArnString", # required
    #         database_user: "DsqlConfigurationDatabaseUserString", # required
    #       },
    #       bedrock: {
    #         region_name: "BedrockConfigurationRegionNameString", # required
    #         model_id: "BedrockConfigurationModelIdString",
    #       },
    #       custom: {
    #         resource_arn: "CustomConfigurationResourceArnString",
    #       },
    #     },
    #     tags: {
    #       "TagMapKeyString" => "TagMapValueString",
    #     },
    #     environment_variables: [
    #       {
    #         key: "EnvironmentVariableKey", # required
    #         key_override: "EnvironmentVariableKey",
    #         value: "EnvironmentVariableValue",
    #         type: "PLAINTEXT", # accepts PLAINTEXT, SENSITIVE
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateIntegrationConfiguration AWS API Documentation
    #
    # @overload create_integration_configuration(params = {})
    # @param [Hash] params ({})
    def create_integration_configuration(params = {}, options = {})
      req = build_request(:create_integration_configuration, params)
      req.send_request(options)
    end

    # Creates a connection between an integration configuration and an
    # environment.
    #
    # @option params [required, String] :integration_arn
    #   The Amazon Resource Name (ARN) of the integration configuration to
    #   connect.
    #
    # @option params [required, String] :environment_arn
    #   The Amazon Resource Name (ARN) of the environment to connect the
    #   integration to.
    #
    # @return [Types::CreateIntegrationConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateIntegrationConnectionResponse#connection_id #connection_id} => String
    #   * {Types::CreateIntegrationConnectionResponse#integration_name #integration_name} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_integration_connection({
    #     integration_arn: "IntegrationArn", # required
    #     environment_arn: "EnvironmentArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connection_id #=> String
    #   resp.integration_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateIntegrationConnection AWS API Documentation
    #
    # @overload create_integration_connection(params = {})
    # @param [Hash] params ({})
    def create_integration_connection(params = {}, options = {})
      req = build_request(:create_integration_connection, params)
      req.send_request(options)
    end

    # Creates a network connector that provides a Gen 3 app with access to a
    # virtual private cloud (VPC).
    #
    # @option params [required, String] :network_connector_name
    #   The name of the network connector.
    #
    # @option params [required, Array<String>] :subnet_ids
    #   The IDs of the subnets for the network connector. The network
    #   connector uses the virtual private cloud (VPC) that the subnets belong
    #   to.
    #
    # @option params [required, Array<String>] :security_group_ids
    #   The IDs of the security groups for the network connector.
    #
    # @option params [required, String] :network_connector_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the network
    #   connector.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to apply to the resource.
    #
    # @return [Types::CreateNetworkConnectorResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateNetworkConnectorResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_network_connector({
    #     network_connector_name: "NetworkConnectorName", # required
    #     subnet_ids: ["SubnetId"], # required
    #     security_group_ids: ["SecurityGroupId"], # required
    #     network_connector_role_arn: "NetworkConnectorRoleArn", # required
    #     tags: {
    #       "TagMapKeyString" => "TagMapValueString",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "CREATE_FAILED", "UPDATING", "UPDATE_FAILED", "DELETING", "DELETE_FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateNetworkConnector AWS API Documentation
    #
    # @overload create_network_connector(params = {})
    # @param [Hash] params ({})
    def create_network_connector(params = {}, options = {})
      req = build_request(:create_network_connector, params)
      req.send_request(options)
    end

    # Creates a source upload and returns a presigned URL for uploading
    # application source artifacts from .zip files.
    #
    # @option params [required, Types::ZipUploadRequest] :zip_upload
    #   The .zip file to upload as the source.
    #
    # @return [Types::CreateSourceUploadResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSourceUploadResponse#source_upload_id #source_upload_id} => String
    #   * {Types::CreateSourceUploadResponse#zip_upload #zip_upload} => Types::ZipUpload
    #   * {Types::CreateSourceUploadResponse#upload_expires_at #upload_expires_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_source_upload({
    #     zip_upload: { # required
    #       digest: "Digest", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.source_upload_id #=> String
    #   resp.zip_upload.digest #=> String
    #   resp.zip_upload.upload_url #=> String
    #   resp.zip_upload.url_expires_at #=> Time
    #   resp.upload_expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateSourceUpload AWS API Documentation
    #
    # @overload create_source_upload(params = {})
    # @param [Hash] params ({})
    def create_source_upload(params = {}, options = {})
      req = build_request(:create_source_upload, params)
      req.send_request(options)
    end

    # Deletes an alias for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :alias_name
    #   The name of the alias.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_alias({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     alias_name: "AliasName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteAlias AWS API Documentation
    #
    # @overload delete_alias(params = {})
    # @param [Hash] params ({})
    def delete_alias(params = {}, options = {})
      req = build_request(:delete_alias, params)
      req.send_request(options)
    end

    # Deletes a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_app({
    #     app_name: "AppName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteApp AWS API Documentation
    #
    # @overload delete_app(params = {})
    # @param [Hash] params ({})
    def delete_app(params = {}, options = {})
      req = build_request(:delete_app, params)
      req.send_request(options)
    end

    # Removes the backend from an app. The app remains as a frontend-only
    # app. The request returns after the backend is detached from the app,
    # and the backend and its branches are deleted asynchronously. This
    # permanently deletes the backend's data. If the app has no backend,
    # the request succeeds.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_backend_from_app({
    #     app_name: "AppName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteBackendFromApp AWS API Documentation
    #
    # @overload delete_backend_from_app(params = {})
    # @param [Hash] params ({})
    def delete_backend_from_app(params = {}, options = {})
      req = build_request(:delete_backend_from_app, params)
      req.send_request(options)
    end

    # Deletes a branch of an environment and its data. The deletion happens
    # asynchronously. You can't delete the production branch. You can
    # delete other branches even while deployments use them.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :branch_name
    #   The name of the branch to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_branch({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     branch_name: "BranchName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteBranch AWS API Documentation
    #
    # @overload delete_branch(params = {})
    # @param [Hash] params ({})
    def delete_branch(params = {}, options = {})
      req = build_request(:delete_branch, params)
      req.send_request(options)
    end

    # Deletes a deployment for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :deployment_id
    #   The ID of the deployment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_deployment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     deployment_id: "DeploymentId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteDeployment AWS API Documentation
    #
    # @overload delete_deployment(params = {})
    # @param [Hash] params ({})
    def delete_deployment(params = {}, options = {})
      req = build_request(:delete_deployment, params)
      req.send_request(options)
    end

    # Deletes a domain association for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :domain_name
    #   The fully qualified domain name.
    #
    # @return [Types::DeleteDomainAssociationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteDomainAssociationResponse#domain_status #domain_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_domain_association({
    #     app_name: "AppName", # required
    #     domain_name: "CustomDomainName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.domain_status #=> String, one of "CREATING", "PENDING_CERTIFICATE_VALIDATION", "PENDING_OWNERSHIP_VALIDATION", "PENDING_DNS_VALIDATION", "PENDING_NS_DELEGATION", "PROVISIONING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED", "DELETE_FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteDomainAssociation AWS API Documentation
    #
    # @overload delete_domain_association(params = {})
    # @param [Hash] params ({})
    def delete_domain_association(params = {}, options = {})
      req = build_request(:delete_domain_association, params)
      req.send_request(options)
    end

    # Deletes an environment for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_environment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteEnvironment AWS API Documentation
    #
    # @overload delete_environment(params = {})
    # @param [Hash] params ({})
    def delete_environment(params = {}, options = {})
      req = build_request(:delete_environment, params)
      req.send_request(options)
    end

    # Deletes environment variables for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, Array<String>] :keys
    #   The keys of the environment variables to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_environment_variables({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     keys: ["EnvironmentVariableKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteEnvironmentVariables AWS API Documentation
    #
    # @overload delete_environment_variables(params = {})
    # @param [Hash] params ({})
    def delete_environment_variables(params = {}, options = {})
      req = build_request(:delete_environment_variables, params)
      req.send_request(options)
    end

    # Deletes a Git connection, so that the service can no longer access
    # repositories through it. This operation doesn't remove the app
    # installation or authorization from your Git provider account. To
    # remove them, use your Git provider's settings. If the connection
    # doesn't exist, the operation succeeds and does nothing.
    #
    # @option params [required, String] :provider
    #   The Git provider.
    #
    # @option params [required, String] :owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_git_connection({
    #     provider: "GITHUB", # required, accepts GITHUB, GITLAB
    #     owner: "GitOwnerName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteGitConnection AWS API Documentation
    #
    # @overload delete_git_connection(params = {})
    # @param [Hash] params ({})
    def delete_git_connection(params = {}, options = {})
      req = build_request(:delete_git_connection, params)
      req.send_request(options)
    end

    # Deletes the identity provider configuration for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_identity_provider_config({
    #     app_name: "AppName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIdentityProviderConfig AWS API Documentation
    #
    # @overload delete_identity_provider_config(params = {})
    # @param [Hash] params ({})
    def delete_identity_provider_config(params = {}, options = {})
      req = build_request(:delete_identity_provider_config, params)
      req.send_request(options)
    end

    # Deletes an integration configuration.
    #
    # @option params [required, String] :integration_name
    #   The name of the integration.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_integration_configuration({
    #     integration_name: "IntegrationName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIntegrationConfiguration AWS API Documentation
    #
    # @overload delete_integration_configuration(params = {})
    # @param [Hash] params ({})
    def delete_integration_configuration(params = {}, options = {})
      req = build_request(:delete_integration_configuration, params)
      req.send_request(options)
    end

    # Deletes an integration connection.
    #
    # @option params [required, String] :connection_id
    #   The ID of the integration connection.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_integration_connection({
    #     connection_id: "ConnectionId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIntegrationConnection AWS API Documentation
    #
    # @overload delete_integration_connection(params = {})
    # @param [Hash] params ({})
    def delete_integration_connection(params = {}, options = {})
      req = build_request(:delete_integration_connection, params)
      req.send_request(options)
    end

    # Deletes a network connector.
    #
    # @option params [required, String] :network_connector_name
    #   The name of the network connector.
    #
    # @return [Types::DeleteNetworkConnectorResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteNetworkConnectorResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_network_connector({
    #     network_connector_name: "NetworkConnectorName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "CREATE_FAILED", "UPDATING", "UPDATE_FAILED", "DELETING", "DELETE_FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteNetworkConnector AWS API Documentation
    #
    # @overload delete_network_connector(params = {})
    # @param [Hash] params ({})
    def delete_network_connector(params = {}, options = {})
      req = build_request(:delete_network_connector, params)
      req.send_request(options)
    end

    # Deletes a source upload.
    #
    # @option params [required, String] :source_upload_id
    #   The ID of the source upload.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_source_upload({
    #     source_upload_id: "SourceUploadId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteSourceUpload AWS API Documentation
    #
    # @overload delete_source_upload(params = {})
    # @param [Hash] params ({})
    def delete_source_upload(params = {}, options = {})
      req = build_request(:delete_source_upload, params)
      req.send_request(options)
    end

    # Disables access control for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disable_access_control({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DisableAccessControl AWS API Documentation
    #
    # @overload disable_access_control(params = {})
    # @param [Hash] params ({})
    def disable_access_control(params = {}, options = {})
      req = build_request(:disable_access_control, params)
      req.send_request(options)
    end

    # Enables access control for an environment of a Gen 3 app so that only
    # authorized users can access it.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [String] :scope
    #   The scope that the access control configuration applies to.
    #
    # @option params [Types::AccessControlRule] :rule
    #   The rule that determines which users are granted access.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    # @return [Types::EnableAccessControlResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::EnableAccessControlResponse#status #status} => String
    #   * {Types::EnableAccessControlResponse#status_reason #status_reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.enable_access_control({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     scope: "ALL_DEPLOYMENTS", # accepts ALL_DEPLOYMENTS, NON_ACTIVE_DEPLOYMENTS
    #     rule: {
    #       any_authenticated_user: {
    #       },
    #       user_claims: [
    #         {
    #           key: "AccessRuleConditionKeyString", # required
    #           operator: "EQUALS", # accepts EQUALS, CONTAINS, BEGINS_WITH, ENDS_WITH
    #           value: "AccessRuleConditionValueString", # required
    #         },
    #       ],
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "ENABLING", "ENABLED", "ENABLE_FAILED", "UPDATING", "UPDATE_FAILED", "DISABLING", "DISABLED", "DISABLE_FAILED"
    #   resp.status_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnableAccessControl AWS API Documentation
    #
    # @overload enable_access_control(params = {})
    # @param [Hash] params ({})
    def enable_access_control(params = {}, options = {})
      req = build_request(:enable_access_control, params)
      req.send_request(options)
    end

    # Retrieves the access control configuration for an environment of a Gen
    # 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @return [Types::GetAccessControlResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAccessControlResponse#app_name #app_name} => String
    #   * {Types::GetAccessControlResponse#environment_name #environment_name} => String
    #   * {Types::GetAccessControlResponse#provider_type #provider_type} => String
    #   * {Types::GetAccessControlResponse#scope #scope} => String
    #   * {Types::GetAccessControlResponse#rule #rule} => Types::AccessControlRule
    #   * {Types::GetAccessControlResponse#status #status} => String
    #   * {Types::GetAccessControlResponse#status_reason #status_reason} => String
    #   * {Types::GetAccessControlResponse#enabled_at #enabled_at} => Time
    #   * {Types::GetAccessControlResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_access_control({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_name #=> String
    #   resp.environment_name #=> String
    #   resp.provider_type #=> String, one of "OIDC", "IAM_IDENTITY_CENTER"
    #   resp.scope #=> String, one of "ALL_DEPLOYMENTS", "NON_ACTIVE_DEPLOYMENTS"
    #   resp.rule.user_claims #=> Array
    #   resp.rule.user_claims[0].key #=> String
    #   resp.rule.user_claims[0].operator #=> String, one of "EQUALS", "CONTAINS", "BEGINS_WITH", "ENDS_WITH"
    #   resp.rule.user_claims[0].value #=> String
    #   resp.status #=> String, one of "ENABLING", "ENABLED", "ENABLE_FAILED", "UPDATING", "UPDATE_FAILED", "DISABLING", "DISABLED", "DISABLE_FAILED"
    #   resp.status_reason #=> String
    #   resp.enabled_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAccessControl AWS API Documentation
    #
    # @overload get_access_control(params = {})
    # @param [Hash] params ({})
    def get_access_control(params = {}, options = {})
      req = build_request(:get_access_control, params)
      req.send_request(options)
    end

    # Retrieves an alias for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :alias_name
    #   The name of the alias.
    #
    # @return [Types::GetAliasResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAliasResponse#alias_name #alias_name} => String
    #   * {Types::GetAliasResponse#alias_arn #alias_arn} => String
    #   * {Types::GetAliasResponse#type #type} => String
    #   * {Types::GetAliasResponse#url #url} => String
    #   * {Types::GetAliasResponse#routing_config #routing_config} => Array&lt;Types::RoutingConfigEntry&gt;
    #   * {Types::GetAliasResponse#gradual_rollout_config #gradual_rollout_config} => Types::GradualRolloutConfig
    #   * {Types::GetAliasResponse#gradual_rollout_state #gradual_rollout_state} => Types::GradualRolloutState
    #   * {Types::GetAliasResponse#created_at #created_at} => Time
    #   * {Types::GetAliasResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_alias({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     alias_name: "AliasName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.alias_name #=> String
    #   resp.alias_arn #=> String
    #   resp.type #=> String, one of "ENVIRONMENT", "BRANCH", "PULL_REQUEST"
    #   resp.url #=> String
    #   resp.routing_config #=> Array
    #   resp.routing_config[0].deployment_id #=> String
    #   resp.routing_config[0].weight #=> Integer
    #   resp.gradual_rollout_config.preset_config.preset #=> String, one of "ALL_AT_ONCE", "CANARY_10_PERCENT_5_MINUTES", "CANARY_10_PERCENT_15_MINUTES", "CANARY_10_PERCENT_30_MINUTES", "LINEAR_10_PERCENT_EVERY_1_MINUTE", "LINEAR_10_PERCENT_EVERY_3_MINUTES", "LINEAR_10_PERCENT_EVERY_10_MINUTES"
    #   resp.gradual_rollout_state.status #=> String, one of "IN_PROGRESS", "COMPLETED", "CANCELLED"
    #   resp.gradual_rollout_state.source_routing_config #=> Array
    #   resp.gradual_rollout_state.source_routing_config[0].deployment_id #=> String
    #   resp.gradual_rollout_state.source_routing_config[0].weight #=> Integer
    #   resp.gradual_rollout_state.target_routing_config #=> Array
    #   resp.gradual_rollout_state.target_routing_config[0].deployment_id #=> String
    #   resp.gradual_rollout_state.target_routing_config[0].weight #=> Integer
    #   resp.gradual_rollout_state.schedule #=> Array
    #   resp.gradual_rollout_state.schedule[0].weight #=> Integer
    #   resp.gradual_rollout_state.schedule[0].effective_at #=> Time
    #   resp.gradual_rollout_state.current_stage_index #=> Integer
    #   resp.gradual_rollout_state.started_at #=> Time
    #   resp.gradual_rollout_state.ended_at #=> Time
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAlias AWS API Documentation
    #
    # @overload get_alias(params = {})
    # @param [Hash] params ({})
    def get_alias(params = {}, options = {})
      req = build_request(:get_alias, params)
      req.send_request(options)
    end

    # Returns an API key for a branch, including the key value. The key
    # value is a credential. Store it securely and don't log it.
    #
    # @option params [required, String] :branch_arn
    #   The Amazon Resource Name (ARN) of the branch that the API key belongs
    #   to.
    #
    # @option params [required, String] :api_key_id
    #   The ID of the API key to return.
    #
    # @return [Types::GetApiKeyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetApiKeyResponse#api_key #api_key} => String
    #   * {Types::GetApiKeyResponse#api_key_id #api_key_id} => String
    #   * {Types::GetApiKeyResponse#created_at #created_at} => Time
    #   * {Types::GetApiKeyResponse#status #status} => String
    #   * {Types::GetApiKeyResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_api_key({
    #     branch_arn: "BranchArn", # required
    #     api_key_id: "ApiKeyId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.api_key #=> String
    #   resp.api_key_id #=> String
    #   resp.created_at #=> Time
    #   resp.status #=> String, one of "ACTIVE", "INACTIVE"
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetApiKey AWS API Documentation
    #
    # @overload get_api_key(params = {})
    # @param [Hash] params ({})
    def get_api_key(params = {}, options = {})
      req = build_request(:get_api_key, params)
      req.send_request(options)
    end

    # Retrieves a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @return [Types::GetAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAppResponse#app_name #app_name} => String
    #   * {Types::GetAppResponse#app_arn #app_arn} => String
    #   * {Types::GetAppResponse#source_config #source_config} => Types::AppSourceConfig
    #   * {Types::GetAppResponse#web #web} => Types::AppWebConfig
    #   * {Types::GetAppResponse#backend #backend} => Types::AppBackend
    #   * {Types::GetAppResponse#waf_configs #waf_configs} => Array&lt;Types::WafConfig&gt;
    #   * {Types::GetAppResponse#created_at #created_at} => Time
    #   * {Types::GetAppResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_app({
    #     app_name: "AppName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_name #=> String
    #   resp.app_arn #=> String
    #   resp.source_config.git_hub_source.repository_url #=> String
    #   resp.source_config.git_lab_source.repository_url #=> String
    #   resp.source_config.git_lab_source.owner #=> String
    #   resp.web.build_config.install_command #=> String
    #   resp.web.build_config.build_command #=> String
    #   resp.web.build_config.root_directory #=> String
    #   resp.web.build_config.output_directory #=> String
    #   resp.backend.migrations_directory #=> String
    #   resp.backend.status #=> String, one of "READY", "CREATING", "DELETING", "PAUSING", "PAUSED", "RESUMING"
    #   resp.backend.database_usage.last_used_at #=> Time
    #   resp.backend.database_usage.monthly_backend_capacity_unit_hours #=> Float
    #   resp.waf_configs #=> Array
    #   resp.waf_configs[0].web_acl_arn #=> String
    #   resp.waf_configs[0].waf_status #=> String, one of "ASSOCIATING", "ASSOCIATED", "ASSOCIATION_FAILED", "DISASSOCIATING", "DISASSOCIATION_FAILED"
    #   resp.waf_configs[0].status_reason #=> String
    #   resp.waf_configs[0].status_reason_code #=> String, one of "WEBACL_NOT_FOUND", "ASSOCIATION_LIMIT_EXCEEDED", "FIREWALL_UPDATE_TIMEOUT", "FIREWALL_UPDATE_FAILED", "INTERNAL_ERROR"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetApp AWS API Documentation
    #
    # @overload get_app(params = {})
    # @param [Hash] params ({})
    def get_app(params = {}, options = {})
      req = build_request(:get_app, params)
      req.send_request(options)
    end

    # Returns information about a branch of an environment.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :branch_name
    #   The name of the branch.
    #
    # @return [Types::GetBranchResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBranchResponse#app_name #app_name} => String
    #   * {Types::GetBranchResponse#environment_name #environment_name} => String
    #   * {Types::GetBranchResponse#branch_name #branch_name} => String
    #   * {Types::GetBranchResponse#branch_arn #branch_arn} => String
    #   * {Types::GetBranchResponse#git_branch_name #git_branch_name} => String
    #   * {Types::GetBranchResponse#created_at #created_at} => Time
    #   * {Types::GetBranchResponse#backend #backend} => Types::BranchBackend
    #   * {Types::GetBranchResponse#source_branch #source_branch} => Types::RestoreSourceBranch
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_branch({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     branch_name: "BranchName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_name #=> String
    #   resp.environment_name #=> String
    #   resp.branch_name #=> String
    #   resp.branch_arn #=> String
    #   resp.git_branch_name #=> String
    #   resp.created_at #=> Time
    #   resp.backend.url #=> String
    #   resp.backend.status #=> String, one of "READY", "CREATING", "DELETING", "FAILED_TO_CREATE", "PAUSING", "PAUSED", "RESUMING"
    #   resp.backend.database_config.max_backend_capacity_units #=> Integer
    #   resp.backend.database_config.backup_retention_days #=> Integer
    #   resp.backend.auth #=> String
    #   resp.backend.database_usage.storage_bytes #=> Integer
    #   resp.backend.database_usage.connections #=> Integer
    #   resp.backend.database_usage.last_used_at #=> Time
    #   resp.backend.database_usage.sampled_at #=> Time
    #   resp.backend.database_usage.monthly_backend_capacity_unit_hours #=> Float
    #   resp.backend.database_connection.host #=> String
    #   resp.backend.database_connection.port #=> Integer
    #   resp.backend.database_connection.username #=> String
    #   resp.backend.database_connection.database_name #=> String
    #   resp.source_branch.branch_name #=> String
    #   resp.source_branch.branch_arn #=> String
    #   resp.source_branch.restore_to_time #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetBranch AWS API Documentation
    #
    # @overload get_branch(params = {})
    # @param [Hash] params ({})
    def get_branch(params = {}, options = {})
      req = build_request(:get_branch, params)
      req.send_request(options)
    end

    # Retrieves a deployment for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :deployment_id
    #   The ID of the deployment.
    #
    # @return [Types::GetDeploymentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDeploymentResponse#app_name #app_name} => String
    #   * {Types::GetDeploymentResponse#deployment_id #deployment_id} => String
    #   * {Types::GetDeploymentResponse#deployment_arn #deployment_arn} => String
    #   * {Types::GetDeploymentResponse#environment_name #environment_name} => String
    #   * {Types::GetDeploymentResponse#source_config #source_config} => Types::DeploymentSourceConfig
    #   * {Types::GetDeploymentResponse#description #description} => String
    #   * {Types::GetDeploymentResponse#status #status} => String
    #   * {Types::GetDeploymentResponse#domain_name #domain_name} => String
    #   * {Types::GetDeploymentResponse#aliases #aliases} => Array&lt;Types::AliasSummary&gt;
    #   * {Types::GetDeploymentResponse#environment_variables #environment_variables} => Array&lt;Types::EnvironmentVariableOutput&gt;
    #   * {Types::GetDeploymentResponse#created_at #created_at} => Time
    #   * {Types::GetDeploymentResponse#started_at #started_at} => Time
    #   * {Types::GetDeploymentResponse#ended_at #ended_at} => Time
    #   * {Types::GetDeploymentResponse#expired_at #expired_at} => Time
    #   * {Types::GetDeploymentResponse#status_reason #status_reason} => String
    #   * {Types::GetDeploymentResponse#status_reason_code #status_reason_code} => String
    #   * {Types::GetDeploymentResponse#session_policy #session_policy} => String
    #   * {Types::GetDeploymentResponse#branch #branch} => Types::DeploymentBranch
    #   * {Types::GetDeploymentResponse#backend #backend} => Types::DeploymentBackend
    #   * {Types::GetDeploymentResponse#steps #steps} => Types::DeploymentSteps
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_deployment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     deployment_id: "DeploymentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_name #=> String
    #   resp.deployment_id #=> String
    #   resp.deployment_arn #=> String
    #   resp.environment_name #=> String
    #   resp.source_config.git_source.git_ref #=> String
    #   resp.source_config.git_source.repository_url #=> String
    #   resp.source_config.git_source.commit_id #=> String
    #   resp.source_config.git_source.commit_message #=> String
    #   resp.source_config.git_source.author #=> String
    #   resp.source_config.manual_upload_source.source_upload_id #=> String
    #   resp.source_config.manual_upload_source.source_type #=> String, one of "SOURCE_CODE", "PREBUILT_ARTIFACT"
    #   resp.description #=> String
    #   resp.status #=> String, one of "QUEUED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "EXPIRED", "CANCELLED"
    #   resp.domain_name #=> String
    #   resp.aliases #=> Array
    #   resp.aliases[0].alias_name #=> String
    #   resp.aliases[0].alias_arn #=> String
    #   resp.aliases[0].type #=> String, one of "ENVIRONMENT", "BRANCH", "PULL_REQUEST"
    #   resp.aliases[0].url #=> String
    #   resp.aliases[0].routing_config #=> Array
    #   resp.aliases[0].routing_config[0].deployment_id #=> String
    #   resp.aliases[0].routing_config[0].weight #=> Integer
    #   resp.aliases[0].created_at #=> Time
    #   resp.aliases[0].updated_at #=> Time
    #   resp.environment_variables #=> Array
    #   resp.environment_variables[0].key #=> String
    #   resp.environment_variables[0].value #=> String
    #   resp.environment_variables[0].type #=> String, one of "PLAINTEXT", "SENSITIVE"
    #   resp.environment_variables[0].comment #=> String
    #   resp.environment_variables[0].source_integration_arn #=> String
    #   resp.environment_variables[0].scope #=> String, one of "BUILD", "RUNTIME", "ALL", "BACKEND"
    #   resp.created_at #=> Time
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.expired_at #=> Time
    #   resp.status_reason #=> String
    #   resp.status_reason_code #=> String, one of "INTERNAL_SERVICE_ERROR", "BUILD_FAILED", "BUILD_TIMEOUT", "OUTPUT_DIRECTORY_NOT_FOUND", "GIT_CLONE_FAILED", "SOURCE_DOWNLOAD_FAILED", "CONFIG_RETRIEVAL_FAILED", "BINDING_RESOLUTION_FAILED", "RESOURCE_DELETED", "COLLAPSED", "AT_ACCOUNT_CONCURRENCY_LIMIT", "OTHER_DEPLOYMENT_IN_PROGRESS", "MIGRATION_FAILED", "BRANCH_LIMIT_EXCEEDED", "PUBLISHABLE_KEY_LIMIT_EXCEEDED", "ROLE_NOT_ASSUMABLE"
    #   resp.session_policy #=> String
    #   resp.branch.branch_name #=> String
    #   resp.branch.branch_arn #=> String
    #   resp.branch.backend.url #=> String
    #   resp.branch.backend.publishable_key_id #=> String
    #   resp.backend.migrations_directory #=> String
    #   resp.backend.auth #=> String
    #   resp.backend.database.max_backend_capacity_units #=> Integer
    #   resp.backend.database.backup_retention_days #=> Integer
    #   resp.steps.build.status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.steps.build.started_at #=> Time
    #   resp.steps.build.ended_at #=> Time
    #   resp.steps.migration.status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.steps.migration.started_at #=> Time
    #   resp.steps.migration.ended_at #=> Time
    #   resp.steps.migration.applied_migration_names #=> Array
    #   resp.steps.migration.applied_migration_names[0] #=> String
    #   resp.steps.migration.skipped_migration_names #=> Array
    #   resp.steps.migration.skipped_migration_names[0] #=> String
    #   resp.steps.deploy.status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   resp.steps.deploy.started_at #=> Time
    #   resp.steps.deploy.ended_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDeployment AWS API Documentation
    #
    # @overload get_deployment(params = {})
    # @param [Hash] params ({})
    def get_deployment(params = {}, options = {})
      req = build_request(:get_deployment, params)
      req.send_request(options)
    end

    # Retrieves a domain association for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :domain_name
    #   The fully qualified domain name.
    #
    # @return [Types::GetDomainAssociationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDomainAssociationResponse#domain_association_arn #domain_association_arn} => String
    #   * {Types::GetDomainAssociationResponse#domain_name #domain_name} => String
    #   * {Types::GetDomainAssociationResponse#app_name #app_name} => String
    #   * {Types::GetDomainAssociationResponse#routing #routing} => Types::Routing
    #   * {Types::GetDomainAssociationResponse#dns_management_type #dns_management_type} => String
    #   * {Types::GetDomainAssociationResponse#domain_status #domain_status} => String
    #   * {Types::GetDomainAssociationResponse#status_reason_code #status_reason_code} => String
    #   * {Types::GetDomainAssociationResponse#status_message #status_message} => String
    #   * {Types::GetDomainAssociationResponse#ownership_verification_status #ownership_verification_status} => String
    #   * {Types::GetDomainAssociationResponse#certificate_status #certificate_status} => String
    #   * {Types::GetDomainAssociationResponse#dns_records #dns_records} => Array&lt;Types::DnsRecord&gt;
    #   * {Types::GetDomainAssociationResponse#created_at #created_at} => Time
    #   * {Types::GetDomainAssociationResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_domain_association({
    #     app_name: "AppName", # required
    #     domain_name: "CustomDomainName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.domain_association_arn #=> String
    #   resp.domain_name #=> String
    #   resp.app_name #=> String
    #   resp.routing.alias.alias_arn #=> String
    #   resp.routing.redirect.target_url #=> String
    #   resp.routing.redirect.status_code #=> String, one of "HTTP_301", "HTTP_302", "HTTP_307", "HTTP_308"
    #   resp.dns_management_type #=> String, one of "ROUTE_53", "MANUAL", "NS_DELEGATION"
    #   resp.domain_status #=> String, one of "CREATING", "PENDING_CERTIFICATE_VALIDATION", "PENDING_OWNERSHIP_VALIDATION", "PENDING_DNS_VALIDATION", "PENDING_NS_DELEGATION", "PROVISIONING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED", "DELETE_FAILED"
    #   resp.status_reason_code #=> String, one of "CERTIFICATE_VALIDATION_TIMEOUT", "DNS_VALIDATION_TIMEOUT", "OWNERSHIP_VALIDATION_TIMEOUT", "NS_DELEGATION_TIMEOUT", "CAA_RECORD_BLOCKED", "ALIAS_NOT_FOUND", "CLOUDFRONT_LIMIT_EXCEEDED", "CERTIFICATE_ISSUANCE_FAILED", "CLOUDFRONT_CONFIGURATION_FAILED", "CLOUDFRONT_UPDATE_FAILED", "CLOUDFRONT_CLEANUP_FAILED", "INTERNAL_ERROR"
    #   resp.status_message #=> String
    #   resp.ownership_verification_status #=> String, one of "PENDING_VERIFICATION", "VERIFIED", "FAILED"
    #   resp.certificate_status #=> String, one of "PENDING_VERIFICATION", "ISSUED", "FAILED"
    #   resp.dns_records #=> Array
    #   resp.dns_records[0].type #=> String, one of "CNAME", "TXT", "A", "AAAA", "NS"
    #   resp.dns_records[0].name #=> String
    #   resp.dns_records[0].value #=> String
    #   resp.dns_records[0].purpose #=> String, one of "CERTIFICATE_VALIDATION", "OWNERSHIP_VERIFICATION", "NAMESERVER_DELEGATION", "DNS_VALIDATION"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDomainAssociation AWS API Documentation
    #
    # @overload get_domain_association(params = {})
    # @param [Hash] params ({})
    def get_domain_association(params = {}, options = {})
      req = build_request(:get_domain_association, params)
      req.send_request(options)
    end

    # Retrieves a signed URL you can use to configure DNS for a custom
    # domain through a supported registrar.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :domain_name
    #   The domain name.
    #
    # @option params [String] :callback_url
    #   The URL to return to after the registrar setup completes.
    #
    # @return [Types::GetDomainConnectUrlResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDomainConnectUrlResponse#status #status} => String
    #   * {Types::GetDomainConnectUrlResponse#signed_redirect_url #signed_redirect_url} => String
    #   * {Types::GetDomainConnectUrlResponse#provider_id #provider_id} => String
    #   * {Types::GetDomainConnectUrlResponse#provider_display_name #provider_display_name} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_domain_connect_url({
    #     app_name: "AppName", # required
    #     domain_name: "CustomDomainName", # required
    #     callback_url: "DomainConnectCallbackUrl",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "SUPPORTED", "UNSUPPORTED"
    #   resp.signed_redirect_url #=> String
    #   resp.provider_id #=> String
    #   resp.provider_display_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDomainConnectUrl AWS API Documentation
    #
    # @overload get_domain_connect_url(params = {})
    # @param [Hash] params ({})
    def get_domain_connect_url(params = {}, options = {})
      req = build_request(:get_domain_connect_url, params)
      req.send_request(options)
    end

    # Retrieves an environment for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @return [Types::GetEnvironmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEnvironmentResponse#app_name #app_name} => String
    #   * {Types::GetEnvironmentResponse#environment_name #environment_name} => String
    #   * {Types::GetEnvironmentResponse#environment_arn #environment_arn} => String
    #   * {Types::GetEnvironmentResponse#type #type} => String
    #   * {Types::GetEnvironmentResponse#environment_role_arn #environment_role_arn} => String
    #   * {Types::GetEnvironmentResponse#environment_role_permission_mode #environment_role_permission_mode} => String
    #   * {Types::GetEnvironmentResponse#source_config #source_config} => Types::EnvironmentSourceConfig
    #   * {Types::GetEnvironmentResponse#waf_log_configs #waf_log_configs} => Array&lt;Types::WafLogConfig&gt;
    #   * {Types::GetEnvironmentResponse#gradual_rollout_config #gradual_rollout_config} => Types::GradualRolloutConfig
    #   * {Types::GetEnvironmentResponse#web #web} => Types::EnvironmentWebConfig
    #   * {Types::GetEnvironmentResponse#backend #backend} => Types::EnvironmentBackend
    #   * {Types::GetEnvironmentResponse#network_config #network_config} => Types::EnvironmentNetworkConfig
    #   * {Types::GetEnvironmentResponse#created_at #created_at} => Time
    #   * {Types::GetEnvironmentResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_environment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_name #=> String
    #   resp.environment_name #=> String
    #   resp.environment_arn #=> String
    #   resp.type #=> String, one of "PRODUCTION", "PREVIEW", "CUSTOM"
    #   resp.environment_role_arn #=> String
    #   resp.environment_role_permission_mode #=> String, one of "SCOPED", "FULL"
    #   resp.source_config.git_source.branch_match_patterns #=> Array
    #   resp.source_config.git_source.branch_match_patterns[0] #=> String
    #   resp.source_config.git_source.deployment_trigger_events #=> Array
    #   resp.source_config.git_source.deployment_trigger_events[0] #=> String, one of "PUSH", "PULL_REQUEST", "FORK_PULL_REQUEST"
    #   resp.waf_log_configs #=> Array
    #   resp.waf_log_configs[0].cloud_watch_logs_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.waf_log_configs[0].cloud_watch_logs_config.sampling_rate #=> Integer
    #   resp.waf_log_configs[0].cloud_watch_logs_config.scope #=> String, one of "ALL_REQUESTS", "BLOCKED_ONLY"
    #   resp.waf_log_configs[0].cloud_watch_logs_config.log_group_arn #=> String
    #   resp.waf_log_configs[0].s3_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.waf_log_configs[0].s3_config.sampling_rate #=> Integer
    #   resp.waf_log_configs[0].s3_config.scope #=> String, one of "ALL_REQUESTS", "BLOCKED_ONLY"
    #   resp.waf_log_configs[0].s3_config.bucket_arn #=> String
    #   resp.gradual_rollout_config.preset_config.preset #=> String, one of "ALL_AT_ONCE", "CANARY_10_PERCENT_5_MINUTES", "CANARY_10_PERCENT_15_MINUTES", "CANARY_10_PERCENT_30_MINUTES", "LINEAR_10_PERCENT_EVERY_1_MINUTE", "LINEAR_10_PERCENT_EVERY_3_MINUTES", "LINEAR_10_PERCENT_EVERY_10_MINUTES"
    #   resp.web.access_log_config.cloud_watch_logs_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.web.access_log_config.cloud_watch_logs_config.sampling_rate #=> Integer
    #   resp.web.access_log_config.cloud_watch_logs_config.log_group_arn #=> String
    #   resp.web.access_log_config.s3_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.web.access_log_config.s3_config.sampling_rate #=> Integer
    #   resp.web.access_log_config.s3_config.bucket_arn #=> String
    #   resp.web.environment_alias_config.routing_mode #=> String, one of "AUTO_ROUTE_TO_LATEST", "MANUAL"
    #   resp.web.skew_protection_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.web.skew_protection_config.cookie_max_age_seconds #=> Integer
    #   resp.backend.auth #=> String
    #   resp.backend.database.max_backend_capacity_units #=> Integer
    #   resp.backend.database.backup_retention_days #=> Integer
    #   resp.backend.database_log_config.cloud_watch_logs_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.backend.database_log_config.cloud_watch_logs_config.sampling_rate #=> Integer
    #   resp.backend.database_log_config.cloud_watch_logs_config.log_group_arn #=> String
    #   resp.backend.database_log_config.s3_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.backend.database_log_config.s3_config.sampling_rate #=> Integer
    #   resp.backend.database_log_config.s3_config.bucket_arn #=> String
    #   resp.network_config.build_network_connector_arn #=> String
    #   resp.network_config.compute_network_connector_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetEnvironment AWS API Documentation
    #
    # @overload get_environment(params = {})
    # @param [Hash] params ({})
    def get_environment(params = {}, options = {})
      req = build_request(:get_environment, params)
      req.send_request(options)
    end

    # Returns a list of the environments that have a network connector.
    #
    # @option params [required, String] :network_connector_name
    #   The name of the network connector.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::GetEnvironmentsForNetworkConnectorResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEnvironmentsForNetworkConnectorResponse#connector_references #connector_references} => Array&lt;Types::ConnectorReferenceSummary&gt;
    #   * {Types::GetEnvironmentsForNetworkConnectorResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_environments_for_network_connector({
    #     network_connector_name: "NetworkConnectorName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.connector_references #=> Array
    #   resp.connector_references[0].environment_name #=> String
    #   resp.connector_references[0].environment_arn #=> String
    #   resp.connector_references[0].app_name #=> String
    #   resp.connector_references[0].app_arn #=> String
    #   resp.connector_references[0].connection_types #=> Array
    #   resp.connector_references[0].connection_types[0] #=> String, one of "BUILD", "COMPUTE"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetEnvironmentsForNetworkConnector AWS API Documentation
    #
    # @overload get_environments_for_network_connector(params = {})
    # @param [Hash] params ({})
    def get_environments_for_network_connector(params = {}, options = {})
      req = build_request(:get_environments_for_network_connector, params)
      req.send_request(options)
    end

    # Gets the contents of a file from a repository branch. Files can be up
    # to 1 MiB. The AWS Management Console uses this operation when you
    # create an app from a repository. To view files in detail, use your Git
    # provider.
    #
    # @option params [required, String] :provider
    #   The Git provider.
    #
    # @option params [required, String] :owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #
    # @option params [String] :repository_name
    #   The name of the repository, which is the last segment of
    #   RepositoryPath.
    #
    # @option params [required, String] :repository_path
    #   The full path of the repository in the Git provider, for example
    #   my-org/my-app. GitLab paths can include subgroups, for example
    #   my-group/subgroup/my-app. To get this value, call ListRepositories.
    #
    # @option params [required, String] :file_path
    #   The path of the file, relative to the root of the repository, for
    #   example package.json.
    #
    # @option params [required, String] :branch
    #   The name of the branch to read from.
    #
    # @return [Types::GetFileResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetFileResponse#file_path #file_path} => String
    #   * {Types::GetFileResponse#content #content} => String
    #   * {Types::GetFileResponse#sha #sha} => String
    #   * {Types::GetFileResponse#size #size} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_file({
    #     provider: "GITHUB", # required, accepts GITHUB, GITLAB
    #     owner: "GitOwnerName", # required
    #     repository_name: "GitRepositoryName",
    #     repository_path: "GitRepositoryPath", # required
    #     file_path: "GitFilePath", # required
    #     branch: "GitBranchName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.file_path #=> String
    #   resp.content #=> String
    #   resp.sha #=> String
    #   resp.size #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetFile AWS API Documentation
    #
    # @overload get_file(params = {})
    # @param [Hash] params ({})
    def get_file(params = {}, options = {})
      req = build_request(:get_file, params)
      req.send_request(options)
    end

    # Lists the files and subfolders directly inside a folder of a
    # repository branch. The AWS Management Console uses this operation when
    # you create an app from a repository. To browse a repository in detail,
    # use your Git provider.
    #
    # @option params [required, String] :provider
    #   The Git provider.
    #
    # @option params [required, String] :owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #
    # @option params [String] :repository_name
    #   The name of the repository, which is the last segment of
    #   RepositoryPath.
    #
    # @option params [required, String] :repository_path
    #   The full path of the repository in the Git provider, for example
    #   my-org/my-app. GitLab paths can include subgroups, for example
    #   my-group/subgroup/my-app. To get this value, call ListRepositories.
    #
    # @option params [required, String] :folder_path
    #   The path of the folder, relative to the root of the repository, for
    #   example src/app. To list the root of the repository, use /.
    #
    # @option params [required, String] :branch
    #   The name of the branch to read from.
    #
    # @return [Types::GetFolderResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetFolderResponse#folder_path #folder_path} => String
    #   * {Types::GetFolderResponse#sub_folders #sub_folders} => Array&lt;Types::FolderReference&gt;
    #   * {Types::GetFolderResponse#files #files} => Array&lt;Types::FileReference&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_folder({
    #     provider: "GITHUB", # required, accepts GITHUB, GITLAB
    #     owner: "GitOwnerName", # required
    #     repository_name: "GitRepositoryName",
    #     repository_path: "GitRepositoryPath", # required
    #     folder_path: "GitFilePath", # required
    #     branch: "GitBranchName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.folder_path #=> String
    #   resp.sub_folders #=> Array
    #   resp.sub_folders[0].absolute_path #=> String
    #   resp.sub_folders[0].relative_path #=> String
    #   resp.files #=> Array
    #   resp.files[0].absolute_path #=> String
    #   resp.files[0].relative_path #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetFolder AWS API Documentation
    #
    # @overload get_folder(params = {})
    # @param [Hash] params ({})
    def get_folder(params = {}, options = {})
      req = build_request(:get_folder, params)
      req.send_request(options)
    end

    # Retrieves the identity provider configuration for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @return [Types::GetIdentityProviderConfigResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetIdentityProviderConfigResponse#app_name #app_name} => String
    #   * {Types::GetIdentityProviderConfigResponse#identity_provider_name #identity_provider_name} => String
    #   * {Types::GetIdentityProviderConfigResponse#identity_provider_config #identity_provider_config} => Types::IdentityProviderConfig
    #   * {Types::GetIdentityProviderConfigResponse#status #status} => String
    #   * {Types::GetIdentityProviderConfigResponse#status_reason #status_reason} => String
    #   * {Types::GetIdentityProviderConfigResponse#created_at #created_at} => Time
    #   * {Types::GetIdentityProviderConfigResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_identity_provider_config({
    #     app_name: "AppName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.app_name #=> String
    #   resp.identity_provider_name #=> String
    #   resp.identity_provider_config.oidc.issuer_url #=> String
    #   resp.identity_provider_config.oidc.client_id #=> String
    #   resp.identity_provider_config.oidc.token_type #=> String, one of "ID", "ACCESS"
    #   resp.identity_provider_config.oidc.token_validations #=> Array
    #   resp.identity_provider_config.oidc.token_validations[0] #=> String
    #   resp.identity_provider_config.oidc.authorization_endpoint #=> String
    #   resp.identity_provider_config.oidc.token_endpoint #=> String
    #   resp.identity_provider_config.oidc.grant_type #=> String, one of "CODE", "CODE_WITH_PKCE"
    #   resp.identity_provider_config.oidc.refresh_token_strategy #=> String, one of "OFFLINE_ACCESS_SCOPE", "NO_SCOPE"
    #   resp.identity_provider_config.oidc.authorize_request_params #=> Hash
    #   resp.identity_provider_config.oidc.authorize_request_params["String"] #=> String
    #   resp.identity_provider_config.oidc.token_request_params #=> Hash
    #   resp.identity_provider_config.oidc.token_request_params["String"] #=> String
    #   resp.identity_provider_config.iam_identity_center.instance_arn #=> String
    #   resp.identity_provider_config.iam_identity_center.group_id #=> String
    #   resp.status #=> String, one of "ACTIVE", "UPDATING", "ROLLED_BACK"
    #   resp.status_reason #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIdentityProviderConfig AWS API Documentation
    #
    # @overload get_identity_provider_config(params = {})
    # @param [Hash] params ({})
    def get_identity_provider_config(params = {}, options = {})
      req = build_request(:get_identity_provider_config, params)
      req.send_request(options)
    end

    # Retrieves an integration configuration.
    #
    # @option params [required, String] :integration_name
    #   The name of the integration.
    #
    # @return [Types::GetIntegrationConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetIntegrationConfigurationResponse#integration_name #integration_name} => String
    #   * {Types::GetIntegrationConfigurationResponse#integration_arn #integration_arn} => String
    #   * {Types::GetIntegrationConfigurationResponse#integration_type_id #integration_type_id} => String
    #   * {Types::GetIntegrationConfigurationResponse#resource_configuration #resource_configuration} => Types::ResourceConfiguration
    #   * {Types::GetIntegrationConfigurationResponse#created_at #created_at} => Time
    #   * {Types::GetIntegrationConfigurationResponse#updated_at #updated_at} => Time
    #   * {Types::GetIntegrationConfigurationResponse#environment_variables #environment_variables} => Array&lt;Types::IntegrationEnvironmentVariable&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_integration_configuration({
    #     integration_name: "IntegrationName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_name #=> String
    #   resp.integration_arn #=> String
    #   resp.integration_type_id #=> String
    #   resp.resource_configuration.s3.bucket_arn #=> String
    #   resp.resource_configuration.dsql.cluster_arn #=> String
    #   resp.resource_configuration.dsql.database_user #=> String
    #   resp.resource_configuration.bedrock.region_name #=> String
    #   resp.resource_configuration.bedrock.model_id #=> String
    #   resp.resource_configuration.custom.resource_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.environment_variables #=> Array
    #   resp.environment_variables[0].key #=> String
    #   resp.environment_variables[0].key_override #=> String
    #   resp.environment_variables[0].value #=> String
    #   resp.environment_variables[0].type #=> String, one of "PLAINTEXT", "SENSITIVE"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIntegrationConfiguration AWS API Documentation
    #
    # @overload get_integration_configuration(params = {})
    # @param [Hash] params ({})
    def get_integration_configuration(params = {}, options = {})
      req = build_request(:get_integration_configuration, params)
      req.send_request(options)
    end

    # Retrieves an integration connection.
    #
    # @option params [required, String] :connection_id
    #   The ID of the integration connection.
    #
    # @return [Types::GetIntegrationConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetIntegrationConnectionResponse#connection_id #connection_id} => String
    #   * {Types::GetIntegrationConnectionResponse#integration_name #integration_name} => String
    #   * {Types::GetIntegrationConnectionResponse#integration_arn #integration_arn} => String
    #   * {Types::GetIntegrationConnectionResponse#environment_arn #environment_arn} => String
    #   * {Types::GetIntegrationConnectionResponse#created_at #created_at} => Time
    #   * {Types::GetIntegrationConnectionResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_integration_connection({
    #     connection_id: "ConnectionId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connection_id #=> String
    #   resp.integration_name #=> String
    #   resp.integration_arn #=> String
    #   resp.environment_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIntegrationConnection AWS API Documentation
    #
    # @overload get_integration_connection(params = {})
    # @param [Hash] params ({})
    def get_integration_connection(params = {}, options = {})
      req = build_request(:get_integration_connection, params)
      req.send_request(options)
    end

    # Retrieves a network connector.
    #
    # @option params [required, String] :network_connector_name
    #   The name of the network connector.
    #
    # @return [Types::GetNetworkConnectorResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkConnectorResponse#network_connector_name #network_connector_name} => String
    #   * {Types::GetNetworkConnectorResponse#network_connector_arn #network_connector_arn} => String
    #   * {Types::GetNetworkConnectorResponse#subnet_ids #subnet_ids} => Array&lt;String&gt;
    #   * {Types::GetNetworkConnectorResponse#security_group_ids #security_group_ids} => Array&lt;String&gt;
    #   * {Types::GetNetworkConnectorResponse#network_connector_role_arn #network_connector_role_arn} => String
    #   * {Types::GetNetworkConnectorResponse#status #status} => String
    #   * {Types::GetNetworkConnectorResponse#status_reason #status_reason} => String
    #   * {Types::GetNetworkConnectorResponse#created_at #created_at} => Time
    #   * {Types::GetNetworkConnectorResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_connector({
    #     network_connector_name: "NetworkConnectorName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.network_connector_name #=> String
    #   resp.network_connector_arn #=> String
    #   resp.subnet_ids #=> Array
    #   resp.subnet_ids[0] #=> String
    #   resp.security_group_ids #=> Array
    #   resp.security_group_ids[0] #=> String
    #   resp.network_connector_role_arn #=> String
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "CREATE_FAILED", "UPDATING", "UPDATE_FAILED", "DELETING", "DELETE_FAILED"
    #   resp.status_reason #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetNetworkConnector AWS API Documentation
    #
    # @overload get_network_connector(params = {})
    # @param [Hash] params ({})
    def get_network_connector(params = {}, options = {})
      req = build_request(:get_network_connector, params)
      req.send_request(options)
    end

    # Returns the point-in-time restore window for the production branch.
    # The window is the range of times that you can specify in a
    # RestoreBranch request. The latest restorable time advances
    # continuously. If no restore window is available yet, for example
    # because the production branch has no completed deployment, the
    # response omits both times.
    #
    # @option params [required, String] :branch_arn
    #   The Amazon Resource Name (ARN) of the production branch of the
    #   Production environment. Other branches can't be restored.
    #
    # @return [Types::GetRestoreWindowResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRestoreWindowResponse#earliest_restorable_time #earliest_restorable_time} => Time
    #   * {Types::GetRestoreWindowResponse#latest_restorable_time #latest_restorable_time} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_restore_window({
    #     branch_arn: "BranchArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.earliest_restorable_time #=> Time
    #   resp.latest_restorable_time #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetRestoreWindow AWS API Documentation
    #
    # @overload get_restore_window(params = {})
    # @param [Hash] params ({})
    def get_restore_window(params = {}, options = {})
      req = build_request(:get_restore_window, params)
      req.send_request(options)
    end

    # Retrieves a source upload.
    #
    # @option params [required, String] :source_upload_id
    #   The ID of the source upload.
    #
    # @return [Types::GetSourceUploadResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSourceUploadResponse#source_upload_id #source_upload_id} => String
    #   * {Types::GetSourceUploadResponse#zip_upload #zip_upload} => Types::ZipUpload
    #   * {Types::GetSourceUploadResponse#created_at #created_at} => Time
    #   * {Types::GetSourceUploadResponse#upload_expires_at #upload_expires_at} => Time
    #   * {Types::GetSourceUploadResponse#size_in_bytes #size_in_bytes} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_source_upload({
    #     source_upload_id: "SourceUploadId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_upload_id #=> String
    #   resp.zip_upload.digest #=> String
    #   resp.zip_upload.upload_url #=> String
    #   resp.zip_upload.url_expires_at #=> Time
    #   resp.created_at #=> Time
    #   resp.upload_expires_at #=> Time
    #   resp.size_in_bytes #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetSourceUpload AWS API Documentation
    #
    # @overload get_source_upload(params = {})
    # @param [Hash] params ({})
    def get_source_upload(params = {}, options = {})
      req = build_request(:get_source_upload, params)
      req.send_request(options)
    end

    # Returns a list of the access control configurations for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListAccessControlsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAccessControlsResponse#access_controls #access_controls} => Array&lt;Types::AccessControlSummary&gt;
    #   * {Types::ListAccessControlsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_access_controls({
    #     app_name: "AppName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.access_controls #=> Array
    #   resp.access_controls[0].environment_name #=> String
    #   resp.access_controls[0].provider_type #=> String, one of "OIDC", "IAM_IDENTITY_CENTER"
    #   resp.access_controls[0].scope #=> String, one of "ALL_DEPLOYMENTS", "NON_ACTIVE_DEPLOYMENTS"
    #   resp.access_controls[0].rule.user_claims #=> Array
    #   resp.access_controls[0].rule.user_claims[0].key #=> String
    #   resp.access_controls[0].rule.user_claims[0].operator #=> String, one of "EQUALS", "CONTAINS", "BEGINS_WITH", "ENDS_WITH"
    #   resp.access_controls[0].rule.user_claims[0].value #=> String
    #   resp.access_controls[0].status #=> String, one of "ENABLING", "ENABLED", "ENABLE_FAILED", "UPDATING", "UPDATE_FAILED", "DISABLING", "DISABLED", "DISABLE_FAILED"
    #   resp.access_controls[0].enabled_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAccessControls AWS API Documentation
    #
    # @overload list_access_controls(params = {})
    # @param [Hash] params ({})
    def list_access_controls(params = {}, options = {})
      req = build_request(:list_access_controls, params)
      req.send_request(options)
    end

    # Returns a list of the aliases for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @return [Types::ListAliasesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAliasesResponse#aliases #aliases} => Array&lt;Types::AliasSummary&gt;
    #   * {Types::ListAliasesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_aliases({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.aliases #=> Array
    #   resp.aliases[0].alias_name #=> String
    #   resp.aliases[0].alias_arn #=> String
    #   resp.aliases[0].type #=> String, one of "ENVIRONMENT", "BRANCH", "PULL_REQUEST"
    #   resp.aliases[0].url #=> String
    #   resp.aliases[0].routing_config #=> Array
    #   resp.aliases[0].routing_config[0].deployment_id #=> String
    #   resp.aliases[0].routing_config[0].weight #=> Integer
    #   resp.aliases[0].created_at #=> Time
    #   resp.aliases[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAliases AWS API Documentation
    #
    # @overload list_aliases(params = {})
    # @param [Hash] params ({})
    def list_aliases(params = {}, options = {})
      req = build_request(:list_aliases, params)
      req.send_request(options)
    end

    # Returns a list of the API keys for a branch. The response includes
    # only the metadata for each key, not the key value. To get the value of
    # a key, use GetApiKey.
    #
    # @option params [required, String] :branch_arn
    #   The Amazon Resource Name (ARN) of the branch to list the API keys for.
    #
    # @option params [String] :status
    #   The status to filter by. If you specify a status, the response
    #   includes only the keys that have that status. If you omit this, the
    #   response includes keys in every status.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListApiKeysResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListApiKeysResponse#api_keys #api_keys} => Array&lt;Types::ApiKeySummary&gt;
    #   * {Types::ListApiKeysResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_api_keys({
    #     branch_arn: "BranchArn", # required
    #     status: "ACTIVE", # accepts ACTIVE, INACTIVE
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.api_keys #=> Array
    #   resp.api_keys[0].api_key_id #=> String
    #   resp.api_keys[0].status #=> String, one of "ACTIVE", "INACTIVE"
    #   resp.api_keys[0].created_at #=> Time
    #   resp.api_keys[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListApiKeys AWS API Documentation
    #
    # @overload list_api_keys(params = {})
    # @param [Hash] params ({})
    def list_api_keys(params = {}, options = {})
      req = build_request(:list_api_keys, params)
      req.send_request(options)
    end

    # Returns a list of the existing Gen 3 apps.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListAppsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAppsResponse#apps #apps} => Array&lt;Types::AppSummary&gt;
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
    #   resp.apps[0].app_name #=> String
    #   resp.apps[0].app_arn #=> String
    #   resp.apps[0].source_config.git_hub_source.repository_url #=> String
    #   resp.apps[0].source_config.git_lab_source.repository_url #=> String
    #   resp.apps[0].source_config.git_lab_source.owner #=> String
    #   resp.apps[0].created_at #=> Time
    #   resp.apps[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListApps AWS API Documentation
    #
    # @overload list_apps(params = {})
    # @param [Hash] params ({})
    def list_apps(params = {}, options = {})
      req = build_request(:list_apps, params)
      req.send_request(options)
    end

    # Returns a list of the branches for an environment.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @return [Types::ListBranchesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBranchesResponse#branches #branches} => Array&lt;Types::BranchSummary&gt;
    #   * {Types::ListBranchesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_branches({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.branches #=> Array
    #   resp.branches[0].branch_name #=> String
    #   resp.branches[0].branch_arn #=> String
    #   resp.branches[0].git_branch_name #=> String
    #   resp.branches[0].created_at #=> Time
    #   resp.branches[0].source_branch.branch_name #=> String
    #   resp.branches[0].source_branch.branch_arn #=> String
    #   resp.branches[0].source_branch.restore_to_time #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListBranches AWS API Documentation
    #
    # @overload list_branches(params = {})
    # @param [Hash] params ({})
    def list_branches(params = {}, options = {})
      req = build_request(:list_branches, params)
      req.send_request(options)
    end

    # Returns a list of the deployments for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListDeploymentsForAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDeploymentsForAppResponse#deployments #deployments} => Array&lt;Types::DeploymentSummary&gt;
    #   * {Types::ListDeploymentsForAppResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_deployments_for_app({
    #     app_name: "AppName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.deployments #=> Array
    #   resp.deployments[0].app_name #=> String
    #   resp.deployments[0].deployment_id #=> String
    #   resp.deployments[0].deployment_arn #=> String
    #   resp.deployments[0].environment_name #=> String
    #   resp.deployments[0].status #=> String, one of "QUEUED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "EXPIRED", "CANCELLED"
    #   resp.deployments[0].source_config.git_source.git_ref #=> String
    #   resp.deployments[0].source_config.git_source.repository_url #=> String
    #   resp.deployments[0].source_config.git_source.commit_id #=> String
    #   resp.deployments[0].source_config.git_source.commit_message #=> String
    #   resp.deployments[0].source_config.git_source.author #=> String
    #   resp.deployments[0].source_config.manual_upload_source.source_upload_id #=> String
    #   resp.deployments[0].source_config.manual_upload_source.source_type #=> String, one of "SOURCE_CODE", "PREBUILT_ARTIFACT"
    #   resp.deployments[0].description #=> String
    #   resp.deployments[0].domain_name #=> String
    #   resp.deployments[0].created_at #=> Time
    #   resp.deployments[0].started_at #=> Time
    #   resp.deployments[0].ended_at #=> Time
    #   resp.deployments[0].expired_at #=> Time
    #   resp.deployments[0].status_reason #=> String
    #   resp.deployments[0].status_reason_code #=> String, one of "INTERNAL_SERVICE_ERROR", "BUILD_FAILED", "BUILD_TIMEOUT", "OUTPUT_DIRECTORY_NOT_FOUND", "GIT_CLONE_FAILED", "SOURCE_DOWNLOAD_FAILED", "CONFIG_RETRIEVAL_FAILED", "BINDING_RESOLUTION_FAILED", "RESOURCE_DELETED", "COLLAPSED", "AT_ACCOUNT_CONCURRENCY_LIMIT", "OTHER_DEPLOYMENT_IN_PROGRESS", "MIGRATION_FAILED", "BRANCH_LIMIT_EXCEEDED", "PUBLISHABLE_KEY_LIMIT_EXCEEDED", "ROLE_NOT_ASSUMABLE"
    #   resp.deployments[0].branch_name #=> String
    #   resp.deployments[0].branch_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDeploymentsForApp AWS API Documentation
    #
    # @overload list_deployments_for_app(params = {})
    # @param [Hash] params ({})
    def list_deployments_for_app(params = {}, options = {})
      req = build_request(:list_deployments_for_app, params)
      req.send_request(options)
    end

    # Returns a list of the deployments for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListDeploymentsForEnvironmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDeploymentsForEnvironmentResponse#deployments #deployments} => Array&lt;Types::DeploymentSummary&gt;
    #   * {Types::ListDeploymentsForEnvironmentResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_deployments_for_environment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.deployments #=> Array
    #   resp.deployments[0].app_name #=> String
    #   resp.deployments[0].deployment_id #=> String
    #   resp.deployments[0].deployment_arn #=> String
    #   resp.deployments[0].environment_name #=> String
    #   resp.deployments[0].status #=> String, one of "QUEUED", "IN_PROGRESS", "SUCCEEDED", "FAILED", "EXPIRED", "CANCELLED"
    #   resp.deployments[0].source_config.git_source.git_ref #=> String
    #   resp.deployments[0].source_config.git_source.repository_url #=> String
    #   resp.deployments[0].source_config.git_source.commit_id #=> String
    #   resp.deployments[0].source_config.git_source.commit_message #=> String
    #   resp.deployments[0].source_config.git_source.author #=> String
    #   resp.deployments[0].source_config.manual_upload_source.source_upload_id #=> String
    #   resp.deployments[0].source_config.manual_upload_source.source_type #=> String, one of "SOURCE_CODE", "PREBUILT_ARTIFACT"
    #   resp.deployments[0].description #=> String
    #   resp.deployments[0].domain_name #=> String
    #   resp.deployments[0].created_at #=> Time
    #   resp.deployments[0].started_at #=> Time
    #   resp.deployments[0].ended_at #=> Time
    #   resp.deployments[0].expired_at #=> Time
    #   resp.deployments[0].status_reason #=> String
    #   resp.deployments[0].status_reason_code #=> String, one of "INTERNAL_SERVICE_ERROR", "BUILD_FAILED", "BUILD_TIMEOUT", "OUTPUT_DIRECTORY_NOT_FOUND", "GIT_CLONE_FAILED", "SOURCE_DOWNLOAD_FAILED", "CONFIG_RETRIEVAL_FAILED", "BINDING_RESOLUTION_FAILED", "RESOURCE_DELETED", "COLLAPSED", "AT_ACCOUNT_CONCURRENCY_LIMIT", "OTHER_DEPLOYMENT_IN_PROGRESS", "MIGRATION_FAILED", "BRANCH_LIMIT_EXCEEDED", "PUBLISHABLE_KEY_LIMIT_EXCEEDED", "ROLE_NOT_ASSUMABLE"
    #   resp.deployments[0].branch_name #=> String
    #   resp.deployments[0].branch_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDeploymentsForEnvironment AWS API Documentation
    #
    # @overload list_deployments_for_environment(params = {})
    # @param [Hash] params ({})
    def list_deployments_for_environment(params = {}, options = {})
      req = build_request(:list_deployments_for_environment, params)
      req.send_request(options)
    end

    # Returns a list of the domain associations for all Gen 3 apps in the
    # account.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListDomainAssociationsForAccountResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDomainAssociationsForAccountResponse#domain_associations #domain_associations} => Array&lt;Types::DomainAssociationAccountSummary&gt;
    #   * {Types::ListDomainAssociationsForAccountResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_domain_associations_for_account({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.domain_associations #=> Array
    #   resp.domain_associations[0].domain_name #=> String
    #   resp.domain_associations[0].app_name #=> String
    #   resp.domain_associations[0].domain_status #=> String, one of "CREATING", "PENDING_CERTIFICATE_VALIDATION", "PENDING_OWNERSHIP_VALIDATION", "PENDING_DNS_VALIDATION", "PENDING_NS_DELEGATION", "PROVISIONING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED", "DELETE_FAILED"
    #   resp.domain_associations[0].routing.alias.alias_arn #=> String
    #   resp.domain_associations[0].routing.redirect.target_url #=> String
    #   resp.domain_associations[0].routing.redirect.status_code #=> String, one of "HTTP_301", "HTTP_302", "HTTP_307", "HTTP_308"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDomainAssociationsForAccount AWS API Documentation
    #
    # @overload list_domain_associations_for_account(params = {})
    # @param [Hash] params ({})
    def list_domain_associations_for_account(params = {}, options = {})
      req = build_request(:list_domain_associations_for_account, params)
      req.send_request(options)
    end

    # Returns a list of the domain associations for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListDomainAssociationsForAppResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDomainAssociationsForAppResponse#domain_associations #domain_associations} => Array&lt;Types::DomainAssociationSummary&gt;
    #   * {Types::ListDomainAssociationsForAppResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_domain_associations_for_app({
    #     app_name: "AppName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.domain_associations #=> Array
    #   resp.domain_associations[0].domain_association_arn #=> String
    #   resp.domain_associations[0].domain_name #=> String
    #   resp.domain_associations[0].domain_status #=> String, one of "CREATING", "PENDING_CERTIFICATE_VALIDATION", "PENDING_OWNERSHIP_VALIDATION", "PENDING_DNS_VALIDATION", "PENDING_NS_DELEGATION", "PROVISIONING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED", "DELETE_FAILED"
    #   resp.domain_associations[0].routing.alias.alias_arn #=> String
    #   resp.domain_associations[0].routing.redirect.target_url #=> String
    #   resp.domain_associations[0].routing.redirect.status_code #=> String, one of "HTTP_301", "HTTP_302", "HTTP_307", "HTTP_308"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDomainAssociationsForApp AWS API Documentation
    #
    # @overload list_domain_associations_for_app(params = {})
    # @param [Hash] params ({})
    def list_domain_associations_for_app(params = {}, options = {})
      req = build_request(:list_domain_associations_for_app, params)
      req.send_request(options)
    end

    # Returns a list of the environment variables for an environment of a
    # Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListEnvironmentVariablesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEnvironmentVariablesResponse#environment_variables #environment_variables} => Array&lt;Types::EnvironmentVariableOutput&gt;
    #   * {Types::ListEnvironmentVariablesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_environment_variables({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_variables #=> Array
    #   resp.environment_variables[0].key #=> String
    #   resp.environment_variables[0].value #=> String
    #   resp.environment_variables[0].type #=> String, one of "PLAINTEXT", "SENSITIVE"
    #   resp.environment_variables[0].comment #=> String
    #   resp.environment_variables[0].source_integration_arn #=> String
    #   resp.environment_variables[0].scope #=> String, one of "BUILD", "RUNTIME", "ALL", "BACKEND"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListEnvironmentVariables AWS API Documentation
    #
    # @overload list_environment_variables(params = {})
    # @param [Hash] params ({})
    def list_environment_variables(params = {}, options = {})
      req = build_request(:list_environment_variables, params)
      req.send_request(options)
    end

    # Returns a list of the environments for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @return [Types::ListEnvironmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEnvironmentsResponse#environments #environments} => Array&lt;Types::EnvironmentSummary&gt;
    #   * {Types::ListEnvironmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_environments({
    #     app_name: "AppName", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.environments #=> Array
    #   resp.environments[0].app_name #=> String
    #   resp.environments[0].environment_name #=> String
    #   resp.environments[0].environment_arn #=> String
    #   resp.environments[0].type #=> String, one of "PRODUCTION", "PREVIEW", "CUSTOM"
    #   resp.environments[0].source_config.git_source.branch_match_patterns #=> Array
    #   resp.environments[0].source_config.git_source.branch_match_patterns[0] #=> String
    #   resp.environments[0].source_config.git_source.deployment_trigger_events #=> Array
    #   resp.environments[0].source_config.git_source.deployment_trigger_events[0] #=> String, one of "PUSH", "PULL_REQUEST", "FORK_PULL_REQUEST"
    #   resp.environments[0].waf_log_configs #=> Array
    #   resp.environments[0].waf_log_configs[0].cloud_watch_logs_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.environments[0].waf_log_configs[0].cloud_watch_logs_config.sampling_rate #=> Integer
    #   resp.environments[0].waf_log_configs[0].cloud_watch_logs_config.scope #=> String, one of "ALL_REQUESTS", "BLOCKED_ONLY"
    #   resp.environments[0].waf_log_configs[0].cloud_watch_logs_config.log_group_arn #=> String
    #   resp.environments[0].waf_log_configs[0].s3_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.environments[0].waf_log_configs[0].s3_config.sampling_rate #=> Integer
    #   resp.environments[0].waf_log_configs[0].s3_config.scope #=> String, one of "ALL_REQUESTS", "BLOCKED_ONLY"
    #   resp.environments[0].waf_log_configs[0].s3_config.bucket_arn #=> String
    #   resp.environments[0].web.access_log_config.cloud_watch_logs_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.environments[0].web.access_log_config.cloud_watch_logs_config.sampling_rate #=> Integer
    #   resp.environments[0].web.access_log_config.cloud_watch_logs_config.log_group_arn #=> String
    #   resp.environments[0].web.access_log_config.s3_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.environments[0].web.access_log_config.s3_config.sampling_rate #=> Integer
    #   resp.environments[0].web.access_log_config.s3_config.bucket_arn #=> String
    #   resp.environments[0].backend.database_log_config.cloud_watch_logs_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.environments[0].backend.database_log_config.cloud_watch_logs_config.sampling_rate #=> Integer
    #   resp.environments[0].backend.database_log_config.cloud_watch_logs_config.log_group_arn #=> String
    #   resp.environments[0].backend.database_log_config.s3_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.environments[0].backend.database_log_config.s3_config.sampling_rate #=> Integer
    #   resp.environments[0].backend.database_log_config.s3_config.bucket_arn #=> String
    #   resp.environments[0].created_at #=> Time
    #   resp.environments[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListEnvironments AWS API Documentation
    #
    # @overload list_environments(params = {})
    # @param [Hash] params ({})
    def list_environments(params = {}, options = {})
      req = build_request(:list_environments, params)
      req.send_request(options)
    end

    # Lists the branches of a repository. The AWS Management Console uses
    # this operation to show the branches that you can choose from when you
    # create an app.
    #
    # @option params [required, String] :provider
    #   The Git provider.
    #
    # @option params [required, String] :owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #
    # @option params [String] :repository_name
    #   The name of the repository, which is the last segment of
    #   RepositoryPath.
    #
    # @option params [required, String] :repository_path
    #   The full path of the repository in the Git provider, for example
    #   my-org/my-app. GitLab paths can include subgroups, for example
    #   my-group/subgroup/my-app. To get this value, call ListRepositories.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListGitBranchesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListGitBranchesResponse#branches #branches} => Array&lt;Types::GitBranchSummary&gt;
    #   * {Types::ListGitBranchesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_git_branches({
    #     provider: "GITHUB", # required, accepts GITHUB, GITLAB
    #     owner: "GitOwnerName", # required
    #     repository_name: "GitRepositoryName",
    #     repository_path: "GitRepositoryPath", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.branches #=> Array
    #   resp.branches[0].name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListGitBranches AWS API Documentation
    #
    # @overload list_git_branches(params = {})
    # @param [Hash] params ({})
    def list_git_branches(params = {}, options = {})
      req = build_request(:list_git_branches, params)
      req.send_request(options)
    end

    # Lists the GitHub and GitLab accounts that are connected to your AWS
    # account in this Region.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListGitConnectionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListGitConnectionsResponse#git_connections #git_connections} => Array&lt;Types::GitConnectionSummary&gt;
    #   * {Types::ListGitConnectionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_git_connections({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.git_connections #=> Array
    #   resp.git_connections[0].provider #=> String, one of "GITHUB", "GITLAB"
    #   resp.git_connections[0].owner #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListGitConnections AWS API Documentation
    #
    # @overload list_git_connections(params = {})
    # @param [Hash] params ({})
    def list_git_connections(params = {}, options = {})
      req = build_request(:list_git_connections, params)
      req.send_request(options)
    end

    # Returns a list of the integration configurations in the account.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListIntegrationConfigurationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListIntegrationConfigurationsResponse#integration_configurations #integration_configurations} => Array&lt;Types::IntegrationConfigurationSummary&gt;
    #   * {Types::ListIntegrationConfigurationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_integration_configurations({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_configurations #=> Array
    #   resp.integration_configurations[0].integration_name #=> String
    #   resp.integration_configurations[0].integration_arn #=> String
    #   resp.integration_configurations[0].integration_type_id #=> String
    #   resp.integration_configurations[0].resource_configuration.s3.bucket_arn #=> String
    #   resp.integration_configurations[0].resource_configuration.dsql.cluster_arn #=> String
    #   resp.integration_configurations[0].resource_configuration.dsql.database_user #=> String
    #   resp.integration_configurations[0].resource_configuration.bedrock.region_name #=> String
    #   resp.integration_configurations[0].resource_configuration.bedrock.model_id #=> String
    #   resp.integration_configurations[0].resource_configuration.custom.resource_arn #=> String
    #   resp.integration_configurations[0].created_at #=> Time
    #   resp.integration_configurations[0].updated_at #=> Time
    #   resp.integration_configurations[0].environment_variables #=> Array
    #   resp.integration_configurations[0].environment_variables[0].key #=> String
    #   resp.integration_configurations[0].environment_variables[0].key_override #=> String
    #   resp.integration_configurations[0].environment_variables[0].value #=> String
    #   resp.integration_configurations[0].environment_variables[0].type #=> String, one of "PLAINTEXT", "SENSITIVE"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationConfigurations AWS API Documentation
    #
    # @overload list_integration_configurations(params = {})
    # @param [Hash] params ({})
    def list_integration_configurations(params = {}, options = {})
      req = build_request(:list_integration_configurations, params)
      req.send_request(options)
    end

    # Returns a list of the integration connections.
    #
    # @option params [String] :integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #
    # @option params [String] :environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListIntegrationConnectionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListIntegrationConnectionsResponse#integration_connections #integration_connections} => Array&lt;Types::IntegrationConnectionSummary&gt;
    #   * {Types::ListIntegrationConnectionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_integration_connections({
    #     integration_arn: "IntegrationArn",
    #     environment_arn: "EnvironmentArn",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_connections #=> Array
    #   resp.integration_connections[0].connection_id #=> String
    #   resp.integration_connections[0].integration_name #=> String
    #   resp.integration_connections[0].integration_arn #=> String
    #   resp.integration_connections[0].environment_arn #=> String
    #   resp.integration_connections[0].created_at #=> Time
    #   resp.integration_connections[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationConnections AWS API Documentation
    #
    # @overload list_integration_connections(params = {})
    # @param [Hash] params ({})
    def list_integration_connections(params = {}, options = {})
      req = build_request(:list_integration_connections, params)
      req.send_request(options)
    end

    # Returns a list of the available integrations.
    #
    # @option params [Integer] :max_results
    #   The maximum number of integration types to return in one page.
    #
    # @option params [String] :next_token
    #   A pagination token returned from a previous request.
    #
    # @return [Types::ListIntegrationTypesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListIntegrationTypesResponse#integration_types #integration_types} => Array&lt;Types::IntegrationType&gt;
    #   * {Types::ListIntegrationTypesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_integration_types({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_types #=> Array
    #   resp.integration_types[0].id #=> String
    #   resp.integration_types[0].name #=> String
    #   resp.integration_types[0].environment_variables #=> Array
    #   resp.integration_types[0].environment_variables[0].key #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationTypes AWS API Documentation
    #
    # @overload list_integration_types(params = {})
    # @param [Hash] params ({})
    def list_integration_types(params = {}, options = {})
      req = build_request(:list_integration_types, params)
      req.send_request(options)
    end

    # Returns a list of the network connectors.
    #
    # @option params [String] :status_filter
    #   Filters the results to network connectors with the specified status.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListNetworkConnectorsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkConnectorsResponse#network_connectors #network_connectors} => Array&lt;Types::NetworkConnectorSummary&gt;
    #   * {Types::ListNetworkConnectorsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_connectors({
    #     status_filter: "CREATING", # accepts CREATING, ACTIVE, CREATE_FAILED, UPDATING, UPDATE_FAILED, DELETING, DELETE_FAILED
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_connectors #=> Array
    #   resp.network_connectors[0].network_connector_name #=> String
    #   resp.network_connectors[0].network_connector_arn #=> String
    #   resp.network_connectors[0].status #=> String, one of "CREATING", "ACTIVE", "CREATE_FAILED", "UPDATING", "UPDATE_FAILED", "DELETING", "DELETE_FAILED"
    #   resp.network_connectors[0].status_reason #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListNetworkConnectors AWS API Documentation
    #
    # @overload list_network_connectors(params = {})
    # @param [Hash] params ({})
    def list_network_connectors(params = {}, options = {})
      req = build_request(:list_network_connectors, params)
      req.send_request(options)
    end

    # List the violations preventing an account to change flat rate plans.
    # An empty list means the account already fits the target plan. If you
    # allow the ListPlanViolations permission for your account, any
    # requestor can see all project names that violate a downgrade from all
    # Regions.
    #
    # @option params [required, String] :target_plan
    #   The plan to check the account's resources against.
    #
    # @option params [Integer] :max_results
    #   The maximum number of violations to return in one page.
    #
    # @option params [String] :next_token
    #   A pagination token returned from a previous request.
    #
    # @return [Types::ListPlanViolationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPlanViolationsResponse#violations #violations} => Array&lt;Types::PlanViolation&gt;
    #   * {Types::ListPlanViolationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_plan_violations({
    #     target_plan: "BASIC", # required, accepts BASIC, PRO
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.violations #=> Array
    #   resp.violations[0].code #=> String, one of "APP_LIMIT", "ENVIRONMENT_LIMIT", "BACKEND_LIMIT", "BRANCH_LIMIT", "BRANCH_STORAGE_LIMIT", "DATABASE_MAX_CAPACITY_LIMIT", "DATABASE_BACKUP_RETENTION_LIMIT", "GRADUAL_DEPLOY", "VPC_BINDING", "OIDC"
    #   resp.violations[0].message #=> String
    #   resp.violations[0].region_limits #=> Array
    #   resp.violations[0].region_limits[0].region #=> String
    #   resp.violations[0].region_limits[0].current #=> Integer
    #   resp.violations[0].region_limits[0].target_limit #=> Integer
    #   resp.violations[0].app_limits #=> Array
    #   resp.violations[0].app_limits[0].arn #=> String
    #   resp.violations[0].app_limits[0].region #=> String
    #   resp.violations[0].app_limits[0].current #=> Integer
    #   resp.violations[0].app_limits[0].target_limit #=> Integer
    #   resp.violations[0].resources #=> Array
    #   resp.violations[0].resources[0].arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListPlanViolations AWS API Documentation
    #
    # @overload list_plan_violations(params = {})
    # @param [Hash] params ({})
    def list_plan_violations(params = {}, options = {})
      req = build_request(:list_plan_violations, params)
      req.send_request(options)
    end

    # Lists the repositories that a Git connection can access. For GitHub,
    # these are the repositories that you granted to the app installation.
    # For GitLab, these are the projects that you're a member of, with the
    # most recently active first. The AWS Management Console uses this
    # operation to show the repositories that you can choose from when you
    # create an app.
    #
    # @option params [required, String] :provider
    #   The Git provider.
    #
    # @option params [required, String] :owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListRepositoriesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRepositoriesResponse#repositories #repositories} => Array&lt;Types::RepositorySummary&gt;
    #   * {Types::ListRepositoriesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_repositories({
    #     provider: "GITHUB", # required, accepts GITHUB, GITLAB
    #     owner: "GitOwnerName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.repositories #=> Array
    #   resp.repositories[0].provider #=> String, one of "GITHUB", "GITLAB"
    #   resp.repositories[0].owner #=> String
    #   resp.repositories[0].name #=> String
    #   resp.repositories[0].default_branch #=> String
    #   resp.repositories[0].repository_path #=> String
    #   resp.repositories[0].updated_at #=> Time
    #   resp.repositories[0].clone_url #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListRepositories AWS API Documentation
    #
    # @overload list_repositories(params = {})
    # @param [Hash] params ({})
    def list_repositories(params = {}, options = {})
      req = build_request(:list_repositories, params)
      req.send_request(options)
    end

    # Returns a list of the source uploads in the account.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The pagination token returned in a previous response, used to retrieve
    #   the next page of results.
    #
    # @return [Types::ListSourceUploadsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSourceUploadsResponse#source_uploads #source_uploads} => Array&lt;Types::SourceUploadSummary&gt;
    #   * {Types::ListSourceUploadsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_source_uploads({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_uploads #=> Array
    #   resp.source_uploads[0].source_upload_id #=> String
    #   resp.source_uploads[0].created_at #=> Time
    #   resp.source_uploads[0].upload_expires_at #=> Time
    #   resp.source_uploads[0].size_in_bytes #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListSourceUploads AWS API Documentation
    #
    # @overload list_source_uploads(params = {})
    # @param [Hash] params ({})
    def list_source_uploads(params = {}, options = {})
      req = build_request(:list_source_uploads, params)
      req.send_request(options)
    end

    # Returns the tags for an Amplify resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to list the tags for.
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
    #   resp.tags["TagMapKeyString"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Updates environment variables for an environment of a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, Array<Types::EnvironmentVariableInput>] :environment_variables
    #   The environment variables.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_environment_variables({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     environment_variables: [ # required
    #       {
    #         key: "EnvironmentVariableKey", # required
    #         value: "EnvironmentVariableValue", # required
    #         type: "PLAINTEXT", # required, accepts PLAINTEXT, SENSITIVE
    #         comment: "EnvironmentVariableComment",
    #         scope: "BUILD", # accepts BUILD, RUNTIME, ALL, BACKEND
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PutEnvironmentVariables AWS API Documentation
    #
    # @overload put_environment_variables(params = {})
    # @param [Hash] params ({})
    def put_environment_variables(params = {}, options = {})
      req = build_request(:put_environment_variables, params)
      req.send_request(options)
    end

    # Updates the identity provider configuration for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :identity_provider_name
    #   The name of the identity provider.
    #
    # @option params [required, Types::IdentityProviderConfigRequest] :identity_provider_config
    #   The identity provider configuration.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    # @return [Types::PutIdentityProviderConfigResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutIdentityProviderConfigResponse#status #status} => String
    #   * {Types::PutIdentityProviderConfigResponse#status_reason #status_reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_identity_provider_config({
    #     app_name: "AppName", # required
    #     identity_provider_name: "IdentityProviderName", # required
    #     identity_provider_config: { # required
    #       oidc: {
    #         issuer_url: "OidcConfigIssuerUrlString", # required
    #         client_id: "OidcConfigClientIdString", # required
    #         client_secret: "OidcClientSecret", # required
    #         token_type: "ID", # accepts ID, ACCESS
    #         token_validations: ["String"],
    #         authorization_endpoint: "OidcConfigAuthorizationEndpointString",
    #         token_endpoint: "OidcConfigTokenEndpointString",
    #         grant_type: "CODE", # accepts CODE, CODE_WITH_PKCE
    #         refresh_token_strategy: "OFFLINE_ACCESS_SCOPE", # accepts OFFLINE_ACCESS_SCOPE, NO_SCOPE
    #         authorize_request_params: {
    #           "String" => "String",
    #         },
    #         token_request_params: {
    #           "String" => "String",
    #         },
    #       },
    #       iam_identity_center: {
    #         instance_arn: "String",
    #         group_id: "String",
    #       },
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "ACTIVE", "UPDATING", "ROLLED_BACK"
    #   resp.status_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PutIdentityProviderConfig AWS API Documentation
    #
    # @overload put_identity_provider_config(params = {})
    # @param [Hash] params ({})
    def put_identity_provider_config(params = {}, options = {})
      req = build_request(:put_identity_provider_config, params)
      req.send_request(options)
    end

    # Removes cached content for a deployment of an environment by cache
    # tag.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :deployment_id
    #   The ID of the deployment.
    #
    # @option params [required, Array<String>] :cache_tags
    #   The cache tags that identify the content to remove.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reset_cache({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     deployment_id: "DeploymentId", # required
    #     cache_tags: ["CacheTag"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResetCache AWS API Documentation
    #
    # @overload reset_cache(params = {})
    # @param [Hash] params ({})
    def reset_cache(params = {}, options = {})
      req = build_request(:reset_cache, params)
      req.send_request(options)
    end

    # Restores the data of the production branch to a point in time in a new
    # branch of the Production environment. The production branch isn't
    # changed, and no deployment uses the new branch. The name of the new
    # branch is production- followed by the restore time in seconds since
    # the epoch. The restore runs asynchronously. To connect to the new
    # branch, call GetBranch with the returned branch ARN until it returns a
    # DatabaseConnection. When you no longer need the branch, delete it with
    # DeleteBranch. A request to restore to the same time as an earlier
    # request returns the branch that the earlier request created.
    #
    # @option params [required, String] :branch_arn
    #   The Amazon Resource Name (ARN) of the production branch of the
    #   Production environment. Other branches can't be restored.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :restore_to_time
    #   The point in time to restore the production branch to. The time must
    #   be within the window that GetRestoreWindow returns and can't be in
    #   the future. Fractions of a second are ignored.
    #
    # @return [Types::RestoreBranchResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RestoreBranchResponse#branch_arn #branch_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.restore_branch({
    #     branch_arn: "BranchArn", # required
    #     restore_to_time: Time.now, # required
    #   })
    #
    # @example Response structure
    #
    #   resp.branch_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RestoreBranch AWS API Documentation
    #
    # @overload restore_branch(params = {})
    # @param [Hash] params ({})
    def restore_branch(params = {}, options = {})
      req = build_request(:restore_branch, params)
      req.send_request(options)
    end

    # Resumes the paused backend of an app by restoring its database from a
    # snapshot. The resume runs asynchronously. Call GetApp until the
    # backend status is READY. You can resume only a backend that is PAUSED
    # or PAUSING. For any other status, the request fails with a
    # ConflictException. The operation isn't idempotent: repeating the
    # request after the backend is RESUMING or READY fails with a
    # ConflictException. A backend that was paused because a database
    # reached its storage limit can't be resumed until the plan covers the
    # size of the database or the database is deleted. A backend that used
    # its plan's monthly allowance can't be resumed until the plan is
    # upgraded or the allowance resets at the start of the next month (UTC).
    # In both cases, the request fails with a ConflictException. If the
    # account already has the maximum number of backends and the resume
    # needs a new backend, the request fails with a
    # ServiceQuotaExceededException.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @return [Types::ResumeBackendResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ResumeBackendResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.resume_backend({
    #     app_name: "AppName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "READY", "CREATING", "DELETING", "PAUSING", "PAUSED", "RESUMING"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResumeBackend AWS API Documentation
    #
    # @overload resume_backend(params = {})
    # @param [Hash] params ({})
    def resume_backend(params = {}, options = {})
      req = build_request(:resume_backend, params)
      req.send_request(options)
    end

    # Revokes an API key for a branch. A revoked key has a status of
    # INACTIVE and is rejected. You can't reactivate a revoked key, and
    # Amplify doesn't create a replacement key. Revoking a key that is
    # already revoked succeeds and leaves the key INACTIVE.
    #
    # @option params [required, String] :branch_arn
    #   The Amazon Resource Name (ARN) of the branch that the API key belongs
    #   to.
    #
    # @option params [required, String] :api_key_id
    #   The ID of the API key to revoke.
    #
    # @return [Types::RevokeApiKeyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RevokeApiKeyResponse#api_key_id #api_key_id} => String
    #   * {Types::RevokeApiKeyResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.revoke_api_key({
    #     branch_arn: "BranchArn", # required
    #     api_key_id: "ApiKeyId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.api_key_id #=> String
    #   resp.status #=> String, one of "ACTIVE", "INACTIVE"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RevokeApiKey AWS API Documentation
    #
    # @overload revoke_api_key(params = {})
    # @param [Hash] params ({})
    def revoke_api_key(params = {}, options = {})
      req = build_request(:revoke_api_key, params)
      req.send_request(options)
    end

    # Rotates the client secret for the identity provider configuration of a
    # Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :client_secret
    #   The new client secret for the identity provider.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.rotate_identity_provider_secret({
    #     app_name: "AppName", # required
    #     client_secret: "OidcClientSecret", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RotateIdentityProviderSecret AWS API Documentation
    #
    # @overload rotate_identity_provider_secret(params = {})
    # @param [Hash] params ({})
    def rotate_identity_provider_secret(params = {}, options = {})
      req = build_request(:rotate_identity_provider_secret, params)
      req.send_request(options)
    end

    # Starts connecting a GitHub or GitLab account to your AWS account. The
    # returned URL opens the Git provider page where you sign in and grant
    # access. The AWS Management Console uses this operation when you
    # connect a Git provider account.
    #
    # @option params [required, String] :provider
    #   The Git provider.
    #
    # @option params [required, String] :redirect_url
    #   The AWS Management Console page to return to after authorization
    #   completes.
    #
    # @return [Types::StartAuthorizationFlowResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartAuthorizationFlowResponse#git_provider_authorization_url #git_provider_authorization_url} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_authorization_flow({
    #     provider: "GITHUB", # required, accepts GITHUB, GITLAB
    #     redirect_url: "String", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.git_provider_authorization_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/StartAuthorizationFlow AWS API Documentation
    #
    # @overload start_authorization_flow(params = {})
    # @param [Hash] params ({})
    def start_authorization_flow(params = {}, options = {})
      req = build_request(:start_authorization_flow, params)
      req.send_request(options)
    end

    # Revalidates cached content for a deployment of an environment by cache
    # tag.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :deployment_id
    #   The ID of the deployment.
    #
    # @option params [required, Array<String>] :cache_tags
    #   The cache tags that identify the content to revalidate.
    #
    # @option params [Integer] :expiration_period_seconds
    #   The period, in seconds, after which the revalidated content expires.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_cache_revalidation({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     deployment_id: "DeploymentId", # required
    #     cache_tags: ["CacheTag"], # required
    #     expiration_period_seconds: 1,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/StartCacheRevalidation AWS API Documentation
    #
    # @overload start_cache_revalidation(params = {})
    # @param [Hash] params ({})
    def start_cache_revalidation(params = {}, options = {})
      req = build_request(:start_cache_revalidation, params)
      req.send_request(options)
    end

    # Adds tags to an Amplify resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to tag.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The tags to add to the resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "ResourceArn", # required
    #     tags: { # required
    #       "TagMapKeyString" => "TagMapValueString",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes tags from an Amplify resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to remove tags from.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to remove from the resource.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the access control configuration for an environment of a Gen 3
    # app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [String] :scope
    #   The scope that the access control configuration applies to.
    #
    # @option params [Types::AccessControlRule] :rule
    #   The rule that determines which users are granted access.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    # @return [Types::UpdateAccessControlResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAccessControlResponse#status #status} => String
    #   * {Types::UpdateAccessControlResponse#status_reason #status_reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_access_control({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     scope: "ALL_DEPLOYMENTS", # accepts ALL_DEPLOYMENTS, NON_ACTIVE_DEPLOYMENTS
    #     rule: {
    #       any_authenticated_user: {
    #       },
    #       user_claims: [
    #         {
    #           key: "AccessRuleConditionKeyString", # required
    #           operator: "EQUALS", # accepts EQUALS, CONTAINS, BEGINS_WITH, ENDS_WITH
    #           value: "AccessRuleConditionValueString", # required
    #         },
    #       ],
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "ENABLING", "ENABLED", "ENABLE_FAILED", "UPDATING", "UPDATE_FAILED", "DISABLING", "DISABLED", "DISABLE_FAILED"
    #   resp.status_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAccessControl AWS API Documentation
    #
    # @overload update_access_control(params = {})
    # @param [Hash] params ({})
    def update_access_control(params = {}, options = {})
      req = build_request(:update_access_control, params)
      req.send_request(options)
    end

    # Updates the traffic routing for an alias of an environment.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [required, String] :alias_name
    #   The name of the alias.
    #
    # @option params [required, Array<Types::RoutingConfigEntry>] :routing_config
    #   The traffic routing configuration to apply to the alias.
    #
    # @option params [Types::GradualRolloutConfig] :gradual_rollout_config
    #   The gradual rollout settings to apply to the alias.
    #
    # @return [Types::UpdateAliasRoutingResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAliasRoutingResponse#gradual_rollout_state #gradual_rollout_state} => Types::GradualRolloutState
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_alias_routing({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     alias_name: "AliasName", # required
    #     routing_config: [ # required
    #       {
    #         deployment_id: "DeploymentId", # required
    #         weight: 1, # required
    #       },
    #     ],
    #     gradual_rollout_config: {
    #       preset_config: {
    #         preset: "ALL_AT_ONCE", # required, accepts ALL_AT_ONCE, CANARY_10_PERCENT_5_MINUTES, CANARY_10_PERCENT_15_MINUTES, CANARY_10_PERCENT_30_MINUTES, LINEAR_10_PERCENT_EVERY_1_MINUTE, LINEAR_10_PERCENT_EVERY_3_MINUTES, LINEAR_10_PERCENT_EVERY_10_MINUTES
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.gradual_rollout_state.status #=> String, one of "IN_PROGRESS", "COMPLETED", "CANCELLED"
    #   resp.gradual_rollout_state.source_routing_config #=> Array
    #   resp.gradual_rollout_state.source_routing_config[0].deployment_id #=> String
    #   resp.gradual_rollout_state.source_routing_config[0].weight #=> Integer
    #   resp.gradual_rollout_state.target_routing_config #=> Array
    #   resp.gradual_rollout_state.target_routing_config[0].deployment_id #=> String
    #   resp.gradual_rollout_state.target_routing_config[0].weight #=> Integer
    #   resp.gradual_rollout_state.schedule #=> Array
    #   resp.gradual_rollout_state.schedule[0].weight #=> Integer
    #   resp.gradual_rollout_state.schedule[0].effective_at #=> Time
    #   resp.gradual_rollout_state.current_stage_index #=> Integer
    #   resp.gradual_rollout_state.started_at #=> Time
    #   resp.gradual_rollout_state.ended_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAliasRouting AWS API Documentation
    #
    # @overload update_alias_routing(params = {})
    # @param [Hash] params ({})
    def update_alias_routing(params = {}, options = {})
      req = build_request(:update_alias_routing, params)
      req.send_request(options)
    end

    # Updates a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [Types::AppUpdateSourceConfigRequest] :source_config
    #   The source configuration for the app.
    #
    # @option params [Types::AppUpdateWebConfigRequest] :web
    #   The web hosting settings for the app.
    #
    # @option params [Types::AppBackendRequest] :backend
    #   The backend settings for the app. Specify this to add a backend to an
    #   app that doesn't have one. For an app that already has a backend, you
    #   can change only the migrations directory. Omit this to leave the
    #   backend unchanged.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_app({
    #     app_name: "AppName", # required
    #     source_config: {
    #       git_hub_source: {
    #         repository_url: "AppUpdateGitHubSourceRequestRepositoryUrlString", # required
    #       },
    #       git_lab_source: {
    #         repository_url: "AppUpdateGitLabSourceRequestRepositoryUrlString", # required
    #         owner: "AppUpdateGitLabSourceRequestOwnerString", # required
    #       },
    #       no_source: {
    #       },
    #     },
    #     web: {
    #       build_config: {
    #         install_command: "AppUpdateBuildConfigRequestInstallCommandString",
    #         build_command: "AppUpdateBuildConfigRequestBuildCommandString",
    #         root_directory: "AppUpdateBuildConfigRequestRootDirectoryString",
    #         output_directory: "AppUpdateBuildConfigRequestOutputDirectoryString",
    #       },
    #     },
    #     backend: {
    #       migrations_directory: "AppBackendRequestMigrationsDirectoryString",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateApp AWS API Documentation
    #
    # @overload update_app(params = {})
    # @param [Hash] params ({})
    def update_app(params = {}, options = {})
      req = build_request(:update_app, params)
      req.send_request(options)
    end

    # Updates a domain association for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :domain_name
    #   The fully qualified domain name.
    #
    # @option params [Types::Routing] :routing
    #   The routing configuration for the domain.
    #
    # @return [Types::UpdateDomainAssociationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateDomainAssociationResponse#domain_status #domain_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_domain_association({
    #     app_name: "AppName", # required
    #     domain_name: "CustomDomainName", # required
    #     routing: {
    #       alias: {
    #         alias_arn: "AliasArn", # required
    #       },
    #       redirect: {
    #         target_url: "RedirectTargetUrl", # required
    #         status_code: "HTTP_301", # required, accepts HTTP_301, HTTP_302, HTTP_307, HTTP_308
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.domain_status #=> String, one of "CREATING", "PENDING_CERTIFICATE_VALIDATION", "PENDING_OWNERSHIP_VALIDATION", "PENDING_DNS_VALIDATION", "PENDING_NS_DELEGATION", "PROVISIONING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED", "DELETE_FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateDomainAssociation AWS API Documentation
    #
    # @overload update_domain_association(params = {})
    # @param [Hash] params ({})
    def update_domain_association(params = {}, options = {})
      req = build_request(:update_domain_association, params)
      req.send_request(options)
    end

    # Updates an environment for a Gen 3 app.
    #
    # @option params [required, String] :app_name
    #   The name of the app.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [String] :environment_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the environment.
    #
    # @option params [String] :environment_role_permission_mode
    #   The permission mode for the environment's IAM role.
    #
    # @option params [Types::EnvironmentUpdateSourceConfigRequest] :source_config
    #   The source configuration for the environment.
    #
    # @option params [Array<Types::WafLogConfigRequest>] :waf_log_configs
    #   A list of the environment's AWS WAF log configurations.
    #
    # @option params [Types::GradualRolloutConfig] :gradual_rollout_config
    #   The gradual rollout settings.
    #
    # @option params [Types::EnvironmentUpdateWebConfigRequest] :web
    #   The web hosting settings for the environment.
    #
    # @option params [Types::EnvironmentUpdateBackendRequest] :backend
    #   The backend settings for the environment. You can specify Auth and
    #   Database only when the app has a backend. An app without a backend can
    #   specify this only to turn off backend log delivery. If you omit a
    #   member, that setting is unchanged.
    #
    # @option params [Types::EnvironmentUpdateNetworkConfigRequest] :network_config
    #   The VPC network configuration for the environment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_environment({
    #     app_name: "AppName", # required
    #     environment_name: "EnvironmentName", # required
    #     environment_role_arn: "EnvironmentRoleArn",
    #     environment_role_permission_mode: "SCOPED", # accepts SCOPED, FULL
    #     source_config: {
    #       git_source: {
    #         branch_match_patterns: ["BranchMatchPatternsMemberString"], # required
    #         deployment_trigger_events: ["PUSH"], # accepts PUSH, PULL_REQUEST, FORK_PULL_REQUEST
    #       },
    #       no_source: {
    #       },
    #     },
    #     waf_log_configs: [
    #       {
    #         cloud_watch_logs_config: {
    #           status: "ENABLED", # required, accepts ENABLED, DISABLED
    #           sampling_rate: 1,
    #           scope: "ALL_REQUESTS", # accepts ALL_REQUESTS, BLOCKED_ONLY
    #         },
    #         s3_config: {
    #           status: "ENABLED", # required, accepts ENABLED, DISABLED
    #           sampling_rate: 1,
    #           scope: "ALL_REQUESTS", # accepts ALL_REQUESTS, BLOCKED_ONLY
    #           bucket_arn: "WafS3DeliveryConfigRequestBucketArnString",
    #         },
    #       },
    #     ],
    #     gradual_rollout_config: {
    #       preset_config: {
    #         preset: "ALL_AT_ONCE", # required, accepts ALL_AT_ONCE, CANARY_10_PERCENT_5_MINUTES, CANARY_10_PERCENT_15_MINUTES, CANARY_10_PERCENT_30_MINUTES, LINEAR_10_PERCENT_EVERY_1_MINUTE, LINEAR_10_PERCENT_EVERY_3_MINUTES, LINEAR_10_PERCENT_EVERY_10_MINUTES
    #       },
    #     },
    #     web: {
    #       access_log_config: {
    #         cloud_watch_logs_config: {
    #           status: "ENABLED", # required, accepts ENABLED, DISABLED
    #           sampling_rate: 1,
    #         },
    #         s3_config: {
    #           status: "ENABLED", # required, accepts ENABLED, DISABLED
    #           sampling_rate: 1,
    #           bucket_arn: "S3DeliveryConfigRequestBucketArnString",
    #         },
    #       },
    #       environment_alias_config: {
    #         routing_mode: "AUTO_ROUTE_TO_LATEST", # accepts AUTO_ROUTE_TO_LATEST, MANUAL
    #       },
    #       skew_protection_config: {
    #         status: "ENABLED", # accepts ENABLED, DISABLED
    #         cookie_max_age_seconds: 1,
    #       },
    #     },
    #     backend: {
    #       auth: "AuthConfigDocument",
    #       database: {
    #         max_backend_capacity_units: 1,
    #         backup_retention_days: 1,
    #       },
    #       database_log_config: {
    #         cloud_watch_logs_config: {
    #           status: "ENABLED", # required, accepts ENABLED, DISABLED
    #           sampling_rate: 1,
    #         },
    #         s3_config: {
    #           status: "ENABLED", # required, accepts ENABLED, DISABLED
    #           sampling_rate: 1,
    #           bucket_arn: "DatabaseS3DeliveryConfigRequestBucketArnString",
    #         },
    #       },
    #     },
    #     network_config: {
    #       build_network_connector_arn: "OptionalNetworkConnectorArn",
    #       compute_network_connector_arn: "OptionalNetworkConnectorArn",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateEnvironment AWS API Documentation
    #
    # @overload update_environment(params = {})
    # @param [Hash] params ({})
    def update_environment(params = {}, options = {})
      req = build_request(:update_environment, params)
      req.send_request(options)
    end

    # Updates an integration configuration.
    #
    # @option params [required, String] :integration_name
    #   The name of the integration.
    #
    # @option params [String] :integration_type_id
    #   The ID of the integration type.
    #
    # @option params [Types::ResourceConfiguration] :resource_configuration
    #   The resource configuration for the integration.
    #
    # @option params [Array<Types::IntegrationEnvironmentVariableInput>] :environment_variables
    #   The environment variables.
    #
    # @option params [Array<String>] :remove_environment_variable_keys
    #   The keys of the environment variables to remove.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_integration_configuration({
    #     integration_name: "IntegrationName", # required
    #     integration_type_id: "IntegrationTypeId",
    #     resource_configuration: {
    #       s3: {
    #         bucket_arn: "S3ConfigurationBucketArnString", # required
    #       },
    #       dsql: {
    #         cluster_arn: "DsqlConfigurationClusterArnString", # required
    #         database_user: "DsqlConfigurationDatabaseUserString", # required
    #       },
    #       bedrock: {
    #         region_name: "BedrockConfigurationRegionNameString", # required
    #         model_id: "BedrockConfigurationModelIdString",
    #       },
    #       custom: {
    #         resource_arn: "CustomConfigurationResourceArnString",
    #       },
    #     },
    #     environment_variables: [
    #       {
    #         key: "EnvironmentVariableKey", # required
    #         key_override: "EnvironmentVariableKey",
    #         value: "EnvironmentVariableValue",
    #         type: "PLAINTEXT", # accepts PLAINTEXT, SENSITIVE
    #       },
    #     ],
    #     remove_environment_variable_keys: ["EnvironmentVariableKey"],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateIntegrationConfiguration AWS API Documentation
    #
    # @overload update_integration_configuration(params = {})
    # @param [Hash] params ({})
    def update_integration_configuration(params = {}, options = {})
      req = build_request(:update_integration_configuration, params)
      req.send_request(options)
    end

    # Updates a network connector.
    #
    # @option params [required, String] :network_connector_name
    #   The name of the network connector.
    #
    # @option params [Array<String>] :subnet_ids
    #   The IDs of the subnets.
    #
    # @option params [Array<String>] :security_group_ids
    #   The IDs of the security groups.
    #
    # @option params [String] :network_connector_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the network
    #   connector.
    #
    # @return [Types::UpdateNetworkConnectorResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateNetworkConnectorResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_network_connector({
    #     network_connector_name: "NetworkConnectorName", # required
    #     subnet_ids: ["SubnetId"],
    #     security_group_ids: ["SecurityGroupId"],
    #     network_connector_role_arn: "NetworkConnectorRoleArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "CREATE_FAILED", "UPDATING", "UPDATE_FAILED", "DELETING", "DELETE_FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateNetworkConnector AWS API Documentation
    #
    # @overload update_network_connector(params = {})
    # @param [Hash] params ({})
    def update_network_connector(params = {}, options = {})
      req = build_request(:update_network_connector, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::AmplifyGen3')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-amplifygen3'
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
