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

module Aws::AppConfig
  # An API client for AppConfig.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::AppConfig::Client.new(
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

    @identifier = :appconfig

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
    add_plugin(Aws::AppConfig::Plugins::Endpoints)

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
    #   @option options [Aws::AppConfig::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::AppConfig::EndpointParameters`.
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

    # Creates an application. In AppConfig, an application is simply an
    # organizational construct like a folder. This organizational construct
    # has a relationship with some unit of executable code. For example, you
    # could create an application called MyMobileApp to organize and manage
    # configuration data for a mobile application installed by your users.
    #
    # @option params [required, String] :name
    #   A name for the application.
    #
    # @option params [String] :description
    #   A description of the application.
    #
    # @option params [Hash<String,String>] :tags
    #   Metadata to assign to the application. Tags help organize and
    #   categorize your AppConfig resources. Each tag consists of a key and an
    #   optional value, both of which you define.
    #
    # @return [Types::Application] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Application#id #id} => String
    #   * {Types::Application#name #name} => String
    #   * {Types::Application#description #description} => String
    #
    #
    # @example Example: To create an application
    #
    #   # The following create-application example creates an application in AWS AppConfig.
    #
    #   resp = client.create_application({
    #     description: "An application used for creating an example.", 
    #     name: "example-application", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     description: "An application used for creating an example.", 
    #     id: "339ohji", 
    #     name: "example-application", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_application({
    #     name: "Name", # required
    #     description: "Description",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateApplication AWS API Documentation
    #
    # @overload create_application(params = {})
    # @param [Hash] params ({})
    def create_application(params = {}, options = {})
      req = build_request(:create_application, params)
      req.send_request(options)
    end

    # Creates a configuration profile, which is information that enables
    # AppConfig to access the configuration source. Valid configuration
    # sources include the following:
    #
    # * Configuration data in YAML, JSON, and other formats stored in the
    #   AppConfig hosted configuration store
    #
    # * Configuration data stored as objects in an Amazon Simple Storage
    #   Service (Amazon S3) bucket
    #
    # * Pipelines stored in CodePipeline
    #
    # * Secrets stored in Secrets Manager
    #
    # * Standard and secure string parameters stored in Amazon Web Services
    #   Systems Manager Parameter Store
    #
    # * Configuration data in SSM documents stored in the Systems Manager
    #   document store
    #
    # A configuration profile includes the following information:
    #
    # * The URI location of the configuration data.
    #
    # * The Identity and Access Management (IAM) role that provides access
    #   to the configuration data.
    #
    # * A validator for the configuration data. Available validators include
    #   either a JSON Schema or an Amazon Web Services Lambda function.
    #
    # For more information, see [Create a Configuration and a Configuration
    # Profile][1] in the *AppConfig User Guide*.
    #
    #
    #
    # [1]: http://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-configuration-and-profile.html
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :name
    #   A name for the configuration profile.
    #
    # @option params [String] :description
    #   A description of the configuration profile.
    #
    # @option params [required, String] :location_uri
    #   A URI to locate the configuration. You can specify the following:
    #
    #   * For the AppConfig hosted configuration store and for feature flags,
    #     specify `hosted`.
    #
    #   * For an Amazon Web Services Systems Manager Parameter Store
    #     parameter, specify either the parameter name in the format
    #     `ssm-parameter://<parameter name>` or the ARN.
    #
    #   * For an Amazon Web Services CodePipeline pipeline, specify the URI in
    #     the following format: `codepipeline`://&lt;pipeline name&gt;.
    #
    #   * For an Secrets Manager secret, specify the URI in the following
    #     format: `secretsmanager`://&lt;secret name&gt;.
    #
    #   * For an Amazon S3 object, specify the URI in the following format:
    #     `s3://<bucket>/<objectKey> `. Here is an example:
    #     `s3://amzn-s3-demo-bucket/my-app/us-east-1/my-config.json`
    #
    #   * For an SSM document, specify either the document name in the format
    #     `ssm-document://<document name>` or the Amazon Resource Name (ARN).
    #
    # @option params [String] :retrieval_role_arn
    #   The ARN of an IAM role with permission to access the configuration at
    #   the specified `LocationUri`.
    #
    #   A retrieval role ARN is not required for configurations stored in
    #   CodePipeline or the AppConfig hosted configuration store. It is
    #   required for all other sources that store your configuration.
    #
    # @option params [Array<Types::Validator>] :validators
    #   A list of methods for validating the configuration.
    #
    # @option params [Hash<String,String>] :tags
    #   Metadata to assign to the configuration profile. Tags help organize
    #   and categorize your AppConfig resources. Each tag consists of a key
    #   and an optional value, both of which you define.
    #
    # @option params [String] :type
    #   The type of configurations contained in the profile. AppConfig
    #   supports `feature flags` and `freeform` configurations. We recommend
    #   you create feature flag configurations to enable or disable new
    #   features and freeform configurations to distribute configurations to
    #   an application. When calling this API, enter one of the following
    #   values for `Type`:
    #
    #   `AWS.AppConfig.FeatureFlags`
    #
    #   `AWS.Freeform`
    #
    # @option params [String] :kms_key_identifier
    #   The identifier for an Key Management Service key to encrypt new
    #   configuration data versions in the AppConfig hosted configuration
    #   store. This attribute is only used for `hosted` configuration types.
    #   The identifier can be an KMS key ID, alias, or the Amazon Resource
    #   Name (ARN) of the key ID or alias. To encrypt data managed in other
    #   configuration stores, see the documentation for how to specify an KMS
    #   key for that particular service.
    #
    # @return [Types::ConfigurationProfile] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ConfigurationProfile#application_id #application_id} => String
    #   * {Types::ConfigurationProfile#id #id} => String
    #   * {Types::ConfigurationProfile#name #name} => String
    #   * {Types::ConfigurationProfile#description #description} => String
    #   * {Types::ConfigurationProfile#location_uri #location_uri} => String
    #   * {Types::ConfigurationProfile#retrieval_role_arn #retrieval_role_arn} => String
    #   * {Types::ConfigurationProfile#validators #validators} => Array&lt;Types::Validator&gt;
    #   * {Types::ConfigurationProfile#type #type} => String
    #   * {Types::ConfigurationProfile#kms_key_arn #kms_key_arn} => String
    #   * {Types::ConfigurationProfile#kms_key_identifier #kms_key_identifier} => String
    #
    #
    # @example Example: To create a configuration profile
    #
    #   # The following create-configuration-profile example creates a configuration profile using a configuration stored in
    #   # Parameter Store, a capability of Systems Manager.
    #
    #   resp = client.create_configuration_profile({
    #     application_id: "339ohji", 
    #     location_uri: "ssm-parameter://Example-Parameter", 
    #     name: "Example-Configuration-Profile", 
    #     retrieval_role_arn: "arn:aws:iam::111122223333:role/Example-App-Config-Role", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     id: "ur8hx2f", 
    #     location_uri: "ssm-parameter://Example-Parameter", 
    #     name: "Example-Configuration-Profile", 
    #     retrieval_role_arn: "arn:aws:iam::111122223333:role/Example-App-Config-Role", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_configuration_profile({
    #     application_id: "Name", # required
    #     name: "LongName", # required
    #     description: "Description",
    #     location_uri: "Uri", # required
    #     retrieval_role_arn: "RoleArn",
    #     validators: [
    #       {
    #         type: "JSON_SCHEMA", # required, accepts JSON_SCHEMA, LAMBDA
    #         content: "StringWithLengthBetween0And32768", # required
    #       },
    #     ],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     type: "ConfigurationProfileType",
    #     kms_key_identifier: "KmsKeyIdentifier",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.location_uri #=> String
    #   resp.retrieval_role_arn #=> String
    #   resp.validators #=> Array
    #   resp.validators[0].type #=> String, one of "JSON_SCHEMA", "LAMBDA"
    #   resp.validators[0].content #=> String
    #   resp.type #=> String
    #   resp.kms_key_arn #=> String
    #   resp.kms_key_identifier #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateConfigurationProfile AWS API Documentation
    #
    # @overload create_configuration_profile(params = {})
    # @param [Hash] params ({})
    def create_configuration_profile(params = {}, options = {})
      req = build_request(:create_configuration_profile, params)
      req.send_request(options)
    end

    # Creates a deployment strategy that defines important criteria for
    # rolling out your configuration to the designated targets. A deployment
    # strategy includes the overall duration required, a percentage of
    # targets to receive the deployment during each interval, an algorithm
    # that defines how percentage grows, and bake time.
    #
    # @option params [required, String] :name
    #   A name for the deployment strategy.
    #
    # @option params [String] :description
    #   A description of the deployment strategy.
    #
    # @option params [required, Integer] :deployment_duration_in_minutes
    #   Total amount of time for a deployment to last.
    #
    #   <note markdown="1"> AppConfig Agent supports deploying feature flag or free-form
    #   configuration data to specific segments or individual users during a
    #   gradual rollout. Entity-based gradual deployments ensure that once a
    #   user or segment receives a configuration version, they continue to
    #   receive that same version throughout the deployment period, regardless
    #   of which compute resource serves their requests. For more information,
    #   see [Using AppConfig Agent for user-based or entity-based gradual
    #   deployments][1]
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-agent-how-to-use.html#appconfig-entity-based-gradual-deployments
    #
    # @option params [Integer] :final_bake_time_in_minutes
    #   Specifies the amount of time AppConfig monitors for Amazon CloudWatch
    #   alarms after the configuration has been deployed to 100% of its
    #   targets, before considering the deployment to be complete. If an alarm
    #   is triggered during this time, AppConfig rolls back the deployment.
    #   You must configure permissions for AppConfig to roll back based on
    #   CloudWatch alarms. For more information, see [Configuring permissions
    #   for rollback based on Amazon CloudWatch alarms][1] in the *AppConfig
    #   User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/getting-started-with-appconfig-cloudwatch-alarms-permissions.html
    #
    # @option params [required, Float] :growth_factor
    #   The percentage of targets to receive a deployed configuration during
    #   each interval.
    #
    # @option params [String] :growth_type
    #   The algorithm used to define how percentage grows over time. AppConfig
    #   supports the following growth types:
    #
    #   **Linear**: For this type, AppConfig processes the deployment by
    #   dividing the total number of targets by the value specified for `Step
    #   percentage`. For example, a linear deployment that uses a `Step
    #   percentage` of 10 deploys the configuration to 10 percent of the
    #   hosts. After those deployments are complete, the system deploys the
    #   configuration to the next 10 percent. This continues until 100% of the
    #   targets have successfully received the configuration.
    #
    #   **Exponential**: For this type, AppConfig processes the deployment
    #   exponentially using the following formula: `G*(2^N)`. In this formula,
    #   `G` is the growth factor specified by the user and `N` is the number
    #   of steps until the configuration is deployed to all targets. For
    #   example, if you specify a growth factor of 2, then the system rolls
    #   out the configuration as follows:
    #
    #   `2*(2^0)`
    #
    #   `2*(2^1)`
    #
    #   `2*(2^2)`
    #
    #   Expressed numerically, the deployment rolls out as follows: 2% of the
    #   targets, 4% of the targets, 8% of the targets, and continues until the
    #   configuration has been deployed to all targets.
    #
    # @option params [String] :replicate_to
    #   Save the deployment strategy to a Systems Manager (SSM) document.
    #
    # @option params [Hash<String,String>] :tags
    #   Metadata to assign to the deployment strategy. Tags help organize and
    #   categorize your AppConfig resources. Each tag consists of a key and an
    #   optional value, both of which you define.
    #
    # @return [Types::DeploymentStrategy] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeploymentStrategy#id #id} => String
    #   * {Types::DeploymentStrategy#name #name} => String
    #   * {Types::DeploymentStrategy#description #description} => String
    #   * {Types::DeploymentStrategy#deployment_duration_in_minutes #deployment_duration_in_minutes} => Integer
    #   * {Types::DeploymentStrategy#growth_type #growth_type} => String
    #   * {Types::DeploymentStrategy#growth_factor #growth_factor} => Float
    #   * {Types::DeploymentStrategy#final_bake_time_in_minutes #final_bake_time_in_minutes} => Integer
    #   * {Types::DeploymentStrategy#replicate_to #replicate_to} => String
    #
    #
    # @example Example: To create a deployment strategy
    #
    #   # The following create-deployment-strategy example creates a deployment strategy called Example-Deployment that takes 15
    #   # minutes and deploys the configuration to 25% of the application at a time. The strategy is also copied to an SSM
    #   # Document.
    #
    #   resp = client.create_deployment_strategy({
    #     deployment_duration_in_minutes: 15, 
    #     growth_factor: 25, 
    #     name: "Example-Deployment", 
    #     replicate_to: "SSM_DOCUMENT", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     deployment_duration_in_minutes: 15, 
    #     final_bake_time_in_minutes: 0, 
    #     growth_factor: 25, 
    #     growth_type: "LINEAR", 
    #     id: "1225qzk", 
    #     name: "Example-Deployment", 
    #     replicate_to: "SSM_DOCUMENT", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_deployment_strategy({
    #     name: "Name", # required
    #     description: "Description",
    #     deployment_duration_in_minutes: 1, # required
    #     final_bake_time_in_minutes: 1,
    #     growth_factor: 1.0, # required
    #     growth_type: "LINEAR", # accepts LINEAR, EXPONENTIAL
    #     replicate_to: "NONE", # accepts NONE, SSM_DOCUMENT
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.deployment_duration_in_minutes #=> Integer
    #   resp.growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.growth_factor #=> Float
    #   resp.final_bake_time_in_minutes #=> Integer
    #   resp.replicate_to #=> String, one of "NONE", "SSM_DOCUMENT"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateDeploymentStrategy AWS API Documentation
    #
    # @overload create_deployment_strategy(params = {})
    # @param [Hash] params ({})
    def create_deployment_strategy(params = {}, options = {})
      req = build_request(:create_deployment_strategy, params)
      req.send_request(options)
    end

    # Creates an environment. For each application, you define one or more
    # environments. An environment is a deployment group of AppConfig
    # targets, such as applications in a `Beta` or `Production` environment.
    # You can also define environments for application subcomponents such as
    # the `Web`, `Mobile` and `Back-end` components for your application.
    # You can configure Amazon CloudWatch alarms for each environment. The
    # system monitors alarms during a configuration deployment. If an alarm
    # is triggered, the system rolls back the configuration.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :name
    #   A name for the environment.
    #
    # @option params [String] :description
    #   A description of the environment.
    #
    # @option params [Array<Types::Monitor>] :monitors
    #   Amazon CloudWatch alarms to monitor during the deployment process.
    #
    # @option params [Hash<String,String>] :tags
    #   Metadata to assign to the environment. Tags help organize and
    #   categorize your AppConfig resources. Each tag consists of a key and an
    #   optional value, both of which you define.
    #
    # @return [Types::Environment] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Environment#application_id #application_id} => String
    #   * {Types::Environment#id #id} => String
    #   * {Types::Environment#name #name} => String
    #   * {Types::Environment#description #description} => String
    #   * {Types::Environment#state #state} => String
    #   * {Types::Environment#monitors #monitors} => Array&lt;Types::Monitor&gt;
    #
    #
    # @example Example: To create an environment
    #
    #   # The following create-environment example creates an AWS AppConfig environment named Example-Environment using the
    #   # application you created using create-application
    #
    #   resp = client.create_environment({
    #     application_id: "339ohji", 
    #     name: "Example-Environment", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     id: "54j1r29", 
    #     name: "Example-Environment", 
    #     state: "READY_FOR_DEPLOYMENT", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_environment({
    #     application_id: "Name", # required
    #     name: "Name", # required
    #     description: "Description",
    #     monitors: [
    #       {
    #         alarm_arn: "StringWithLengthBetween1And2048", # required
    #         alarm_role_arn: "RoleArn",
    #       },
    #     ],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.state #=> String, one of "READY_FOR_DEPLOYMENT", "DEPLOYING", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.monitors #=> Array
    #   resp.monitors[0].alarm_arn #=> String
    #   resp.monitors[0].alarm_role_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateEnvironment AWS API Documentation
    #
    # @overload create_environment(params = {})
    # @param [Hash] params ({})
    def create_environment(params = {}, options = {})
      req = build_request(:create_environment, params)
      req.send_request(options)
    end

    # Creates an experiment definition in AppConfig. An experiment
    # definition describes the purpose, scope, and operational configuration
    # of an experiment, including the target audience, feature flag, and
    # treatment configurations.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :name
    #   A name for the experiment definition.
    #
    # @option params [required, String] :configuration_profile_identifier
    #   The configuration profile ID or name that stores the feature flag.
    #
    # @option params [required, String] :environment_identifier
    #   The environment ID or name where the experiment will run.
    #
    # @option params [required, String] :flag_key
    #   The key of the existing feature flag to use with the experiment.
    #
    # @option params [required, Array<Types::TreatmentInput>] :treatments
    #   A list of treatments to evaluate during the experiment. Each treatment
    #   defines a distinct variation compared to the control.
    #
    # @option params [required, Types::TreatmentInput] :control
    #   The control treatment that represents the baseline experience for
    #   comparison.
    #
    # @option params [required, String] :audience_rule
    #   A rule that defines which users are eligible to be assigned to
    #   treatments during the experiment.
    #
    # @option params [String] :hypothesis
    #   A description of the goal or hypothesis the experiment is designed to
    #   validate.
    #
    # @option params [String] :audience_description
    #   A description of the intended audience for the experiment.
    #
    # @option params [String] :launch_criteria
    #   Information about the conditions under which you would launch the
    #   winning treatment.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to assign to the experiment definition. Tags help organize
    #   and categorize your AppConfig resources.
    #
    # @return [Types::ExperimentDefinition] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentDefinition#application_id #application_id} => String
    #   * {Types::ExperimentDefinition#id #id} => String
    #   * {Types::ExperimentDefinition#name #name} => String
    #   * {Types::ExperimentDefinition#hypothesis #hypothesis} => String
    #   * {Types::ExperimentDefinition#status #status} => String
    #   * {Types::ExperimentDefinition#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::ExperimentDefinition#environment_id #environment_id} => String
    #   * {Types::ExperimentDefinition#flag_key #flag_key} => String
    #   * {Types::ExperimentDefinition#audience_rule #audience_rule} => String
    #   * {Types::ExperimentDefinition#audience_description #audience_description} => String
    #   * {Types::ExperimentDefinition#launch_criteria #launch_criteria} => String
    #   * {Types::ExperimentDefinition#treatments #treatments} => Array&lt;Types::Treatment&gt;
    #   * {Types::ExperimentDefinition#control #control} => Types::Treatment
    #   * {Types::ExperimentDefinition#created_at #created_at} => Time
    #   * {Types::ExperimentDefinition#updated_at #updated_at} => Time
    #   * {Types::ExperimentDefinition#kms_key_identifier #kms_key_identifier} => String
    #
    #
    # @example Example: To create an experiment definition
    #
    #   # The following CreateExperimentDefinition example creates an experiment definition that tests a feature flag with a 50/50
    #   # traffic split.
    #
    #   resp = client.create_experiment_definition({
    #     application_identifier: "339ohji", 
    #     audience_rule: "(eq $country \"US\")", 
    #     configuration_profile_identifier: "ur8hx2f", 
    #     control: {
    #       flag_value: {
    #         enabled: false, 
    #       }, 
    #       weight: 50, 
    #     }, 
    #     environment_identifier: "54j1r29", 
    #     flag_key: "my-feature-flag", 
    #     name: "Example-Experiment-Definition", 
    #     treatments: [
    #       {
    #         flag_value: {
    #           enabled: true, 
    #         }, 
    #         weight: 50, 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     audience_rule: "(eq $country \"US\")", 
    #     configuration_profile_id: "ur8hx2f", 
    #     control: {
    #       flag_value: {
    #         enabled: false, 
    #       }, 
    #       key: "c", 
    #       weight: 50.0, 
    #     }, 
    #     created_at: Time.parse("2026-06-16T17:54:55.847Z"), 
    #     environment_id: "54j1r29", 
    #     flag_key: "my-feature-flag", 
    #     id: "bsxyd7k", 
    #     name: "Example-Experiment-Definition", 
    #     status: "IDLE", 
    #     treatments: [
    #       {
    #         flag_value: {
    #           enabled: true, 
    #         }, 
    #         key: "t1", 
    #         weight: 50.0, 
    #       }, 
    #     ], 
    #     updated_at: Time.parse("2026-06-16T17:54:55.847Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_experiment_definition({
    #     application_identifier: "Identifier", # required
    #     name: "NameWithReservedAwsPrefix", # required
    #     configuration_profile_identifier: "Identifier", # required
    #     environment_identifier: "Identifier", # required
    #     flag_key: "FlagKey", # required
    #     treatments: [ # required
    #       {
    #         weight: 1.0, # required
    #         description: "Description",
    #         flag_value: { # required
    #           enabled: false, # required
    #           attribute_values: {
    #             "AttributeKey" => "value", # value <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #           },
    #         },
    #       },
    #     ],
    #     control: { # required
    #       weight: 1.0, # required
    #       description: "Description",
    #       flag_value: { # required
    #         enabled: false, # required
    #         attribute_values: {
    #           "AttributeKey" => "value", # value <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #         },
    #       },
    #     },
    #     audience_rule: "Rule", # required
    #     hypothesis: "Description",
    #     audience_description: "Description",
    #     launch_criteria: "Description",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.hypothesis #=> String
    #   resp.status #=> String, one of "ACTIVE", "IDLE", "ARCHIVED"
    #   resp.configuration_profile_id #=> String
    #   resp.environment_id #=> String
    #   resp.flag_key #=> String
    #   resp.audience_rule #=> String
    #   resp.audience_description #=> String
    #   resp.launch_criteria #=> String
    #   resp.treatments #=> Array
    #   resp.treatments[0].key #=> String
    #   resp.treatments[0].weight #=> Float
    #   resp.treatments[0].description #=> String
    #   resp.treatments[0].flag_value.enabled #=> Boolean
    #   resp.treatments[0].flag_value.attribute_values #=> Hash
    #   resp.treatments[0].flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.control.key #=> String
    #   resp.control.weight #=> Float
    #   resp.control.description #=> String
    #   resp.control.flag_value.enabled #=> Boolean
    #   resp.control.flag_value.attribute_values #=> Hash
    #   resp.control.flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.kms_key_identifier #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateExperimentDefinition AWS API Documentation
    #
    # @overload create_experiment_definition(params = {})
    # @param [Hash] params ({})
    def create_experiment_definition(params = {}, options = {})
      req = build_request(:create_experiment_definition, params)
      req.send_request(options)
    end

    # Creates an AppConfig extension. An extension augments your ability to
    # inject logic or behavior at different points during the AppConfig
    # workflow of creating or deploying a configuration.
    #
    # You can create your own extensions or use the Amazon Web Services
    # authored extensions provided by AppConfig. For an AppConfig extension
    # that uses Lambda, you must create a Lambda function to perform any
    # computation and processing defined in the extension. If you plan to
    # create custom versions of the Amazon Web Services authored
    # notification extensions, you only need to specify an Amazon Resource
    # Name (ARN) in the `Uri` field for the new extension version.
    #
    # * For a custom EventBridge notification extension, enter the ARN of
    #   the EventBridge default events in the `Uri` field.
    #
    # * For a custom Amazon SNS notification extension, enter the ARN of an
    #   Amazon SNS topic in the `Uri` field.
    #
    # * For a custom Amazon SQS notification extension, enter the ARN of an
    #   Amazon SQS message queue in the `Uri` field.
    #
    # For more information about extensions, see [Extending workflows][1] in
    # the *AppConfig User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html
    #
    # @option params [required, String] :name
    #   A name for the extension. Each extension name in your account must be
    #   unique. Extension versions use the same name.
    #
    # @option params [String] :description
    #   Information about the extension.
    #
    # @option params [required, Hash<String,Array>] :actions
    #   The actions defined in the extension.
    #
    # @option params [Hash<String,Types::Parameter>] :parameters
    #   The parameters accepted by the extension. You specify parameter values
    #   when you associate the extension to an AppConfig resource by using the
    #   `CreateExtensionAssociation` API action. For Lambda extension actions,
    #   these parameters are included in the Lambda request object.
    #
    # @option params [Hash<String,String>] :tags
    #   Adds one or more tags for the specified extension. Tags are metadata
    #   that help you categorize resources in different ways, for example, by
    #   purpose, owner, or environment. Each tag consists of a key and an
    #   optional value, both of which you define.
    #
    # @option params [Integer] :latest_version_number
    #   You can omit this field when you create an extension. When you create
    #   a new version, specify the most recent current version number. For
    #   example, you create version 3, enter 2 for this field.
    #
    # @return [Types::Extension] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Extension#id #id} => String
    #   * {Types::Extension#name #name} => String
    #   * {Types::Extension#version_number #version_number} => Integer
    #   * {Types::Extension#arn #arn} => String
    #   * {Types::Extension#description #description} => String
    #   * {Types::Extension#actions #actions} => Hash&lt;String,Array&lt;Types::Action&gt;&gt;
    #   * {Types::Extension#parameters #parameters} => Hash&lt;String,Types::Parameter&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_extension({
    #     name: "ExtensionOrParameterName", # required
    #     description: "Description",
    #     actions: { # required
    #       "PRE_CREATE_HOSTED_CONFIGURATION_VERSION" => [
    #         {
    #           name: "Name",
    #           description: "Description",
    #           uri: "Uri",
    #           role_arn: "Arn",
    #         },
    #       ],
    #     },
    #     parameters: {
    #       "ExtensionOrParameterName" => {
    #         description: "Description",
    #         required: false,
    #         dynamic: false,
    #       },
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     latest_version_number: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.version_number #=> Integer
    #   resp.arn #=> String
    #   resp.description #=> String
    #   resp.actions #=> Hash
    #   resp.actions["ActionPoint"] #=> Array
    #   resp.actions["ActionPoint"][0].name #=> String
    #   resp.actions["ActionPoint"][0].description #=> String
    #   resp.actions["ActionPoint"][0].uri #=> String
    #   resp.actions["ActionPoint"][0].role_arn #=> String
    #   resp.parameters #=> Hash
    #   resp.parameters["ExtensionOrParameterName"].description #=> String
    #   resp.parameters["ExtensionOrParameterName"].required #=> Boolean
    #   resp.parameters["ExtensionOrParameterName"].dynamic #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateExtension AWS API Documentation
    #
    # @overload create_extension(params = {})
    # @param [Hash] params ({})
    def create_extension(params = {}, options = {})
      req = build_request(:create_extension, params)
      req.send_request(options)
    end

    # When you create an extension or configure an Amazon Web Services
    # authored extension, you associate the extension with an AppConfig
    # application, environment, or configuration profile. For example, you
    # can choose to run the `AppConfig deployment events to Amazon SNS`
    # Amazon Web Services authored extension and receive notifications on an
    # Amazon SNS topic anytime a configuration deployment is started for a
    # specific application. Defining which extension to associate with an
    # AppConfig resource is called an *extension association*. An extension
    # association is a specified relationship between an extension and an
    # AppConfig resource, such as an application or a configuration profile.
    # For more information about extensions and associations, see [Extending
    # workflows][1] in the *AppConfig User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html
    #
    # @option params [required, String] :extension_identifier
    #   The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    #
    # @option params [Integer] :extension_version_number
    #   The version number of the extension. If not specified, AppConfig uses
    #   the maximum version of the extension.
    #
    # @option params [required, String] :resource_identifier
    #   The ARN of an application, configuration profile, or environment.
    #
    # @option params [Hash<String,String>] :parameters
    #   The parameter names and values defined in the extensions. Extension
    #   parameters marked `Required` must be entered for this field.
    #
    # @option params [Hash<String,String>] :tags
    #   Adds one or more tags for the specified extension association. Tags
    #   are metadata that help you categorize resources in different ways, for
    #   example, by purpose, owner, or environment. Each tag consists of a key
    #   and an optional value, both of which you define.
    #
    # @return [Types::ExtensionAssociation] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExtensionAssociation#id #id} => String
    #   * {Types::ExtensionAssociation#extension_arn #extension_arn} => String
    #   * {Types::ExtensionAssociation#resource_arn #resource_arn} => String
    #   * {Types::ExtensionAssociation#arn #arn} => String
    #   * {Types::ExtensionAssociation#parameters #parameters} => Hash&lt;String,String&gt;
    #   * {Types::ExtensionAssociation#extension_version_number #extension_version_number} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_extension_association({
    #     extension_identifier: "Identifier", # required
    #     extension_version_number: 1,
    #     resource_identifier: "Identifier", # required
    #     parameters: {
    #       "ExtensionOrParameterName" => "StringWithLengthBetween1And2048",
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.extension_arn #=> String
    #   resp.resource_arn #=> String
    #   resp.arn #=> String
    #   resp.parameters #=> Hash
    #   resp.parameters["ExtensionOrParameterName"] #=> String
    #   resp.extension_version_number #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateExtensionAssociation AWS API Documentation
    #
    # @overload create_extension_association(params = {})
    # @param [Hash] params ({})
    def create_extension_association(params = {}, options = {})
      req = build_request(:create_extension_association, params)
      req.send_request(options)
    end

    # Creates a new configuration in the AppConfig hosted configuration
    # store. If you're creating a feature flag, we recommend you
    # familiarize yourself with the JSON schema for feature flag data. For
    # more information, see [Type reference for
    # AWS.AppConfig.FeatureFlags][1] in the *AppConfig User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-type-reference-feature-flags.html
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :configuration_profile_id
    #   The configuration profile ID.
    #
    # @option params [String] :description
    #   A description of the configuration.
    #
    #   <note markdown="1"> Due to HTTP limitations, this field only supports ASCII characters.
    #
    #    </note>
    #
    # @option params [required, String, StringIO, File] :content
    #   The configuration data, as bytes.
    #
    #   <note markdown="1"> AppConfig accepts any type of data, including text formats like JSON
    #   or TOML, or binary formats like protocol buffers or compressed data.
    #
    #    </note>
    #
    # @option params [required, String] :content_type
    #   A standard MIME type describing the format of the configuration
    #   content. For more information, see [Content-Type][1].
    #
    #
    #
    #   [1]: https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17
    #
    # @option params [Integer] :latest_version_number
    #   An optional locking token used to prevent race conditions from
    #   overwriting configuration updates when creating a new version. To
    #   ensure your data is not overwritten when creating multiple hosted
    #   configuration versions in rapid succession, specify the version number
    #   of the latest hosted configuration version.
    #
    # @option params [String] :version_label
    #   An optional, user-defined label for the AppConfig hosted configuration
    #   version. This value must contain at least one non-numeric character.
    #   For example, "v2.2.0".
    #
    # @return [Types::HostedConfigurationVersion] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::HostedConfigurationVersion#application_id #application_id} => String
    #   * {Types::HostedConfigurationVersion#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::HostedConfigurationVersion#version_number #version_number} => Integer
    #   * {Types::HostedConfigurationVersion#description #description} => String
    #   * {Types::HostedConfigurationVersion#content #content} => String
    #   * {Types::HostedConfigurationVersion#content_type #content_type} => String
    #   * {Types::HostedConfigurationVersion#version_label #version_label} => String
    #   * {Types::HostedConfigurationVersion#kms_key_arn #kms_key_arn} => String
    #
    #
    # @example Example: To create a hosted configuration version
    #
    #   # The following create-hosted-configuration-version example creates a new configuration in the AWS AppConfig configuration
    #   # store.
    #
    #   resp = client.create_hosted_configuration_version({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #     content: "eyAiTmFtZSI6ICJFeGFtcGxlQXBwbGljYXRpb24iLCAiSWQiOiBFeGFtcGxlSUQsICJSYW5rIjogNyB9", 
    #     content_type: "text", 
    #     latest_version_number: 1, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #     content_type: "text", 
    #     version_number: 1, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_hosted_configuration_version({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #     description: "Description",
    #     content: "data", # required
    #     content_type: "StringWithLengthBetween1And255", # required
    #     latest_version_number: 1,
    #     version_label: "VersionLabel",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.configuration_profile_id #=> String
    #   resp.version_number #=> Integer
    #   resp.description #=> String
    #   resp.content #=> String
    #   resp.content_type #=> String
    #   resp.version_label #=> String
    #   resp.kms_key_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/CreateHostedConfigurationVersion AWS API Documentation
    #
    # @overload create_hosted_configuration_version(params = {})
    # @param [Hash] params ({})
    def create_hosted_configuration_version(params = {}, options = {})
      req = build_request(:create_hosted_configuration_version, params)
      req.send_request(options)
    end

    # Deletes an application.
    #
    # @option params [required, String] :application_id
    #   The ID of the application to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To delete an application
    #
    #   # The following delete-application example deletes the specified application. 
    #
    #   resp = client.delete_application({
    #     application_id: "339ohji", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_application({
    #     application_id: "Name", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteApplication AWS API Documentation
    #
    # @overload delete_application(params = {})
    # @param [Hash] params ({})
    def delete_application(params = {}, options = {})
      req = build_request(:delete_application, params)
      req.send_request(options)
    end

    # Deletes a configuration profile.
    #
    # To prevent users from unintentionally deleting actively-used
    # configuration profiles, enable [deletion protection][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/deletion-protection.html
    #
    # @option params [required, String] :application_id
    #   The application ID that includes the configuration profile you want to
    #   delete.
    #
    # @option params [required, String] :configuration_profile_id
    #   The ID of the configuration profile you want to delete.
    #
    # @option params [String] :deletion_protection_check
    #   A parameter to configure deletion protection. Deletion protection
    #   prevents a user from deleting a configuration profile if your
    #   application has called either [GetLatestConfiguration][1] or for the
    #   configuration profile during the specified interval.
    #
    #   This parameter supports the following values:
    #
    #   * `BYPASS`: Instructs AppConfig to bypass the deletion protection
    #     check and delete a configuration profile even if deletion protection
    #     would have otherwise prevented it.
    #
    #   * `APPLY`: Instructs the deletion protection check to run, even if
    #     deletion protection is disabled at the account level. `APPLY` also
    #     forces the deletion protection check to run against resources
    #     created in the past hour, which are normally excluded from deletion
    #     protection checks.
    #
    #   * `ACCOUNT_DEFAULT`: The default setting, which instructs AppConfig to
    #     implement the deletion protection value specified in the
    #     `UpdateAccountSettings` API.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To delete a configuration profile
    #
    #   # The following delete-configuration-profile example deletes the specified configuration profile.
    #
    #   resp = client.delete_configuration_profile({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_configuration_profile({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #     deletion_protection_check: "ACCOUNT_DEFAULT", # accepts ACCOUNT_DEFAULT, APPLY, BYPASS
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteConfigurationProfile AWS API Documentation
    #
    # @overload delete_configuration_profile(params = {})
    # @param [Hash] params ({})
    def delete_configuration_profile(params = {}, options = {})
      req = build_request(:delete_configuration_profile, params)
      req.send_request(options)
    end

    # Deletes a deployment strategy.
    #
    # @option params [required, String] :deployment_strategy_id
    #   The ID of the deployment strategy you want to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To delete a deployment strategy
    #
    #   # The following delete-deployment-strategy example deletes the specified deployment strategy.
    #
    #   resp = client.delete_deployment_strategy({
    #     deployment_strategy_id: "1225qzk", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_deployment_strategy({
    #     deployment_strategy_id: "DeploymentStrategyId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteDeploymentStrategy AWS API Documentation
    #
    # @overload delete_deployment_strategy(params = {})
    # @param [Hash] params ({})
    def delete_deployment_strategy(params = {}, options = {})
      req = build_request(:delete_deployment_strategy, params)
      req.send_request(options)
    end

    # Deletes an environment.
    #
    # To prevent users from unintentionally deleting actively-used
    # environments, enable [deletion protection][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/deletion-protection.html
    #
    # @option params [required, String] :environment_id
    #   The ID of the environment that you want to delete.
    #
    # @option params [required, String] :application_id
    #   The application ID that includes the environment that you want to
    #   delete.
    #
    # @option params [String] :deletion_protection_check
    #   A parameter to configure deletion protection. Deletion protection
    #   prevents a user from deleting an environment if your application
    #   called either [GetLatestConfiguration][1] or in the environment during
    #   the specified interval.
    #
    #   This parameter supports the following values:
    #
    #   * `BYPASS`: Instructs AppConfig to bypass the deletion protection
    #     check and delete a configuration profile even if deletion protection
    #     would have otherwise prevented it.
    #
    #   * `APPLY`: Instructs the deletion protection check to run, even if
    #     deletion protection is disabled at the account level. `APPLY` also
    #     forces the deletion protection check to run against resources
    #     created in the past hour, which are normally excluded from deletion
    #     protection checks.
    #
    #   * `ACCOUNT_DEFAULT`: The default setting, which instructs AppConfig to
    #     implement the deletion protection value specified in the
    #     `UpdateAccountSettings` API.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To delete an environment
    #
    #   # The following delete-environment example deletes the specified application environment.
    #
    #   resp = client.delete_environment({
    #     application_id: "339ohji", 
    #     environment_id: "54j1r29", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_environment({
    #     environment_id: "Name", # required
    #     application_id: "Name", # required
    #     deletion_protection_check: "ACCOUNT_DEFAULT", # accepts ACCOUNT_DEFAULT, APPLY, BYPASS
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteEnvironment AWS API Documentation
    #
    # @overload delete_environment(params = {})
    # @param [Hash] params ({})
    def delete_environment(params = {}, options = {})
      req = build_request(:delete_environment, params)
      req.send_request(options)
    end

    # Deletes an experiment definition. You can archive the definition to
    # hide it from the active list while preserving it for future reference,
    # or permanently delete it along with all associated run history.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [String] :delete_type
    #   The type of deletion to perform. Valid values include archive (hide
    #   but preserve) and permanent (delete permanently).
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To delete an experiment definition
    #
    #   # The following DeleteExperimentDefinition example archives (soft-deletes) the specified experiment definition.
    #
    #   resp = client.delete_experiment_definition({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_experiment_definition({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     delete_type: "ARCHIVE", # accepts ARCHIVE, DESTROY
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteExperimentDefinition AWS API Documentation
    #
    # @overload delete_experiment_definition(params = {})
    # @param [Hash] params ({})
    def delete_experiment_definition(params = {}, options = {})
      req = build_request(:delete_experiment_definition, params)
      req.send_request(options)
    end

    # Deletes an AppConfig extension. You must delete all associations to an
    # extension before you delete the extension.
    #
    # @option params [required, String] :extension_identifier
    #   The name, ID, or Amazon Resource Name (ARN) of the extension you want
    #   to delete.
    #
    # @option params [Integer] :version_number
    #   A specific version of an extension to delete. If omitted, the highest
    #   version is deleted.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_extension({
    #     extension_identifier: "Identifier", # required
    #     version_number: 1,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteExtension AWS API Documentation
    #
    # @overload delete_extension(params = {})
    # @param [Hash] params ({})
    def delete_extension(params = {}, options = {})
      req = build_request(:delete_extension, params)
      req.send_request(options)
    end

    # Deletes an extension association. This action doesn't delete
    # extensions defined in the association.
    #
    # @option params [required, String] :extension_association_id
    #   The ID of the extension association to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_extension_association({
    #     extension_association_id: "Id", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteExtensionAssociation AWS API Documentation
    #
    # @overload delete_extension_association(params = {})
    # @param [Hash] params ({})
    def delete_extension_association(params = {}, options = {})
      req = build_request(:delete_extension_association, params)
      req.send_request(options)
    end

    # Deletes a version of a configuration from the AppConfig hosted
    # configuration store.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :configuration_profile_id
    #   The configuration profile ID.
    #
    # @option params [required, Integer] :version_number
    #   The versions number to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To delete a hosted configuration version
    #
    #   # The following delete-hosted-configuration-version example deletes a configuration version hosted in the AWS AppConfig
    #   # configuration store.
    #
    #   resp = client.delete_hosted_configuration_version({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #     version_number: 1, 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_hosted_configuration_version({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #     version_number: 1, # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/DeleteHostedConfigurationVersion AWS API Documentation
    #
    # @overload delete_hosted_configuration_version(params = {})
    # @param [Hash] params ({})
    def delete_hosted_configuration_version(params = {}, options = {})
      req = build_request(:delete_hosted_configuration_version, params)
      req.send_request(options)
    end

    # Returns information about the status of the `DeletionProtection`
    # parameter.
    #
    # @return [Types::AccountSettings] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AccountSettings#deletion_protection #deletion_protection} => Types::DeletionProtectionSettings
    #   * {Types::AccountSettings#vended_metrics #vended_metrics} => Types::VendedMetricsSettings
    #
    # @example Response structure
    #
    #   resp.deletion_protection.enabled #=> Boolean
    #   resp.deletion_protection.protection_period_in_minutes #=> Integer
    #   resp.vended_metrics.enabled #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetAccountSettings AWS API Documentation
    #
    # @overload get_account_settings(params = {})
    # @param [Hash] params ({})
    def get_account_settings(params = {}, options = {})
      req = build_request(:get_account_settings, params)
      req.send_request(options)
    end

    # Retrieves information about an application.
    #
    # @option params [required, String] :application_id
    #   The ID of the application you want to get.
    #
    # @return [Types::Application] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Application#id #id} => String
    #   * {Types::Application#name #name} => String
    #   * {Types::Application#description #description} => String
    #
    #
    # @example Example: To list details of an application
    #
    #   # The following get-application example lists the details of the specified application.
    #
    #   resp = client.get_application({
    #     application_id: "339ohji", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     id: "339ohji", 
    #     name: "example-application", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_application({
    #     application_id: "Name", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetApplication AWS API Documentation
    #
    # @overload get_application(params = {})
    # @param [Hash] params ({})
    def get_application(params = {}, options = {})
      req = build_request(:get_application, params)
      req.send_request(options)
    end

    # (Deprecated) Retrieves the latest deployed configuration.
    #
    # Note the following important information.
    #
    #  * This API action is deprecated. Calls to receive configuration data
    #   should use the [StartConfigurationSession][1] and
    #   [GetLatestConfiguration][2] APIs instead.
    #
    # * GetConfiguration is a priced call. For more information, see
    #   [Pricing][3].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_StartConfigurationSession.html
    # [2]: https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html
    # [3]: https://aws.amazon.com/systems-manager/pricing/
    #
    # @option params [required, String] :application
    #   The application to get. Specify either the application name or the
    #   application ID.
    #
    # @option params [required, String] :environment
    #   The environment to get. Specify either the environment name or the
    #   environment ID.
    #
    # @option params [required, String] :configuration
    #   The configuration to get. Specify either the configuration name or the
    #   configuration ID.
    #
    # @option params [required, String] :client_id
    #   The clientId parameter in the following command is a unique,
    #   user-specified ID to identify the client for the configuration. This
    #   ID enables AppConfig to deploy the configuration in intervals, as
    #   defined in the deployment strategy.
    #
    # @option params [String] :client_configuration_version
    #   The configuration version returned in the most recent GetConfiguration
    #   response.
    #
    #   AppConfig uses the value of the `ClientConfigurationVersion` parameter
    #   to identify the configuration version on your clients. If you don’t
    #   send `ClientConfigurationVersion` with each call to GetConfiguration,
    #   your clients receive the current configuration. You are charged each
    #   time your clients receive a configuration.
    #
    #    To avoid excess charges, we recommend you use the
    #   [StartConfigurationSession][1] and [GetLatestConfiguration][2] APIs,
    #   which track the client configuration version on your behalf. If you
    #   choose to continue using GetConfiguration, we recommend that you
    #   include the `ClientConfigurationVersion` value with every call to
    #   GetConfiguration. The value to use for `ClientConfigurationVersion`
    #   comes from the `ConfigurationVersion` attribute returned by
    #   GetConfiguration when there is new or updated data, and should be
    #   saved for subsequent calls to GetConfiguration.
    #
    #   For more information about working with configurations, see
    #   [Retrieving feature flags and configuration data in AppConfig][3] in
    #   the *AppConfig User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/StartConfigurationSession.html
    #   [2]: https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/GetLatestConfiguration.html
    #   [3]: http://docs.aws.amazon.com/appconfig/latest/userguide/retrieving-feature-flags.html
    #
    # @return [Types::Configuration] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Configuration#content #content} => String
    #   * {Types::Configuration#configuration_version #configuration_version} => String
    #   * {Types::Configuration#content_type #content_type} => String
    #
    #
    # @example Example: To retrieve configuration details
    #
    #   # The following get-configuration example returns the configuration details of the example application. On subsequent
    #   # calls to get-configuration, use the client-configuration-version parameter to only update the configuration of your
    #   # application if the version has changed. Only updating the configuration when the version has changed avoids excess
    #   # charges incurred by calling get-configuration.
    #
    #   resp = client.get_configuration({
    #     application: "example-application", 
    #     client_id: "example-id", 
    #     configuration: "Example-Configuration-Profile", 
    #     environment: "Example-Environment", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     configuration_version: "1", 
    #     content_type: "application/octet-stream", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_configuration({
    #     application: "StringWithLengthBetween1And64", # required
    #     environment: "StringWithLengthBetween1And64", # required
    #     configuration: "StringWithLengthBetween1And64", # required
    #     client_id: "StringWithLengthBetween1And64", # required
    #     client_configuration_version: "Version",
    #   })
    #
    # @example Response structure
    #
    #   resp.content #=> String
    #   resp.configuration_version #=> String
    #   resp.content_type #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetConfiguration AWS API Documentation
    #
    # @overload get_configuration(params = {})
    # @param [Hash] params ({})
    def get_configuration(params = {}, options = {})
      req = build_request(:get_configuration, params)
      req.send_request(options)
    end

    # Retrieves information about a configuration profile.
    #
    # @option params [required, String] :application_id
    #   The ID of the application that includes the configuration profile you
    #   want to get.
    #
    # @option params [required, String] :configuration_profile_id
    #   The ID of the configuration profile that you want to get.
    #
    # @return [Types::ConfigurationProfile] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ConfigurationProfile#application_id #application_id} => String
    #   * {Types::ConfigurationProfile#id #id} => String
    #   * {Types::ConfigurationProfile#name #name} => String
    #   * {Types::ConfigurationProfile#description #description} => String
    #   * {Types::ConfigurationProfile#location_uri #location_uri} => String
    #   * {Types::ConfigurationProfile#retrieval_role_arn #retrieval_role_arn} => String
    #   * {Types::ConfigurationProfile#validators #validators} => Array&lt;Types::Validator&gt;
    #   * {Types::ConfigurationProfile#type #type} => String
    #   * {Types::ConfigurationProfile#kms_key_arn #kms_key_arn} => String
    #   * {Types::ConfigurationProfile#kms_key_identifier #kms_key_identifier} => String
    #
    #
    # @example Example: To retrieve configuration profile details
    #
    #   # The following get-configuration-profile example returns the details of the specified configuration profile.
    #
    #   resp = client.get_configuration_profile({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     id: "ur8hx2f", 
    #     location_uri: "ssm-parameter://Example-Parameter", 
    #     name: "Example-Configuration-Profile", 
    #     retrieval_role_arn: "arn:aws:iam::111122223333:role/Example-App-Config-Role", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_configuration_profile({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.location_uri #=> String
    #   resp.retrieval_role_arn #=> String
    #   resp.validators #=> Array
    #   resp.validators[0].type #=> String, one of "JSON_SCHEMA", "LAMBDA"
    #   resp.validators[0].content #=> String
    #   resp.type #=> String
    #   resp.kms_key_arn #=> String
    #   resp.kms_key_identifier #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetConfigurationProfile AWS API Documentation
    #
    # @overload get_configuration_profile(params = {})
    # @param [Hash] params ({})
    def get_configuration_profile(params = {}, options = {})
      req = build_request(:get_configuration_profile, params)
      req.send_request(options)
    end

    # Retrieves information about a configuration deployment.
    #
    # @option params [required, String] :application_id
    #   The ID of the application that includes the deployment you want to
    #   get.
    #
    # @option params [required, String] :environment_id
    #   The ID of the environment that includes the deployment you want to
    #   get.
    #
    # @option params [required, Integer] :deployment_number
    #   The sequence number of the deployment.
    #
    # @return [Types::Deployment] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Deployment#application_id #application_id} => String
    #   * {Types::Deployment#environment_id #environment_id} => String
    #   * {Types::Deployment#deployment_strategy_id #deployment_strategy_id} => String
    #   * {Types::Deployment#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::Deployment#deployment_number #deployment_number} => Integer
    #   * {Types::Deployment#configuration_name #configuration_name} => String
    #   * {Types::Deployment#configuration_location_uri #configuration_location_uri} => String
    #   * {Types::Deployment#configuration_version #configuration_version} => String
    #   * {Types::Deployment#description #description} => String
    #   * {Types::Deployment#deployment_duration_in_minutes #deployment_duration_in_minutes} => Integer
    #   * {Types::Deployment#growth_type #growth_type} => String
    #   * {Types::Deployment#growth_factor #growth_factor} => Float
    #   * {Types::Deployment#final_bake_time_in_minutes #final_bake_time_in_minutes} => Integer
    #   * {Types::Deployment#state #state} => String
    #   * {Types::Deployment#event_log #event_log} => Array&lt;Types::DeploymentEvent&gt;
    #   * {Types::Deployment#percentage_complete #percentage_complete} => Float
    #   * {Types::Deployment#started_at #started_at} => Time
    #   * {Types::Deployment#completed_at #completed_at} => Time
    #   * {Types::Deployment#applied_extensions #applied_extensions} => Array&lt;Types::AppliedExtension&gt;
    #   * {Types::Deployment#kms_key_arn #kms_key_arn} => String
    #   * {Types::Deployment#kms_key_identifier #kms_key_identifier} => String
    #   * {Types::Deployment#version_label #version_label} => String
    #
    #
    # @example Example: To retrieve deployment details
    #
    #   # The following get-deployment example lists details of the deployment to the application in the specified environment and
    #   # deployment.
    #
    #   resp = client.get_deployment({
    #     application_id: "339ohji", 
    #     deployment_number: 1, 
    #     environment_id: "54j1r29", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     completed_at: Time.parse("2021-09-17T21:59:03.888000+00:00"), 
    #     configuration_location_uri: "ssm-parameter://Example-Parameter", 
    #     configuration_name: "Example-Configuration-Profile", 
    #     configuration_profile_id: "ur8hx2f", 
    #     configuration_version: "1", 
    #     deployment_duration_in_minutes: 15, 
    #     deployment_number: 1, 
    #     deployment_strategy_id: "1225qzk", 
    #     environment_id: "54j1r29", 
    #     event_log: [
    #       {
    #         description: "Deployment completed", 
    #         event_type: "DEPLOYMENT_COMPLETED", 
    #         occurred_at: Time.parse("2021-09-17T21:59:03.888000+00:00"), 
    #         triggered_by: "APPCONFIG", 
    #       }, 
    #       {
    #         description: "Deployment bake time started", 
    #         event_type: "BAKE_TIME_STARTED", 
    #         occurred_at: Time.parse("2021-09-17T21:58:57.722000+00:00"), 
    #         triggered_by: "APPCONFIG", 
    #       }, 
    #       {
    #         description: "Configuration available to 100.00% of clients", 
    #         event_type: "PERCENTAGE_UPDATED", 
    #         occurred_at: Time.parse("2021-09-17T21:55:56.816000+00:00"), 
    #         triggered_by: "APPCONFIG", 
    #       }, 
    #       {
    #         description: "Configuration available to 75.00% of clients", 
    #         event_type: "PERCENTAGE_UPDATED", 
    #         occurred_at: Time.parse("2021-09-17T21:52:56.567000+00:00"), 
    #         triggered_by: "APPCONFIG", 
    #       }, 
    #       {
    #         description: "Configuration available to 50.00% of clients", 
    #         event_type: "PERCENTAGE_UPDATED", 
    #         occurred_at: Time.parse("2021-09-17T21:49:55.737000+00:00"), 
    #         triggered_by: "APPCONFIG", 
    #       }, 
    #       {
    #         description: "Configuration available to 25.00% of clients", 
    #         event_type: "PERCENTAGE_UPDATED", 
    #         occurred_at: Time.parse("2021-09-17T21:46:55.187000+00:00"), 
    #         triggered_by: "APPCONFIG", 
    #       }, 
    #       {
    #         description: "Deployment started", 
    #         event_type: "DEPLOYMENT_STARTED", 
    #         occurred_at: Time.parse("2021-09-17T21:43:54.205000+00:00"), 
    #         triggered_by: "USER", 
    #       }, 
    #     ], 
    #     final_bake_time_in_minutes: 0, 
    #     growth_factor: 25, 
    #     growth_type: "LINEAR", 
    #     percentage_complete: 100, 
    #     started_at: Time.parse("2021-09-17T21:43:54.205000+00:00"), 
    #     state: "COMPLETE", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_deployment({
    #     application_id: "Name", # required
    #     environment_id: "Name", # required
    #     deployment_number: 1, # required
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.environment_id #=> String
    #   resp.deployment_strategy_id #=> String
    #   resp.configuration_profile_id #=> String
    #   resp.deployment_number #=> Integer
    #   resp.configuration_name #=> String
    #   resp.configuration_location_uri #=> String
    #   resp.configuration_version #=> String
    #   resp.description #=> String
    #   resp.deployment_duration_in_minutes #=> Integer
    #   resp.growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.growth_factor #=> Float
    #   resp.final_bake_time_in_minutes #=> Integer
    #   resp.state #=> String, one of "BAKING", "VALIDATING", "DEPLOYING", "COMPLETE", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.event_log #=> Array
    #   resp.event_log[0].event_type #=> String, one of "PERCENTAGE_UPDATED", "ROLLBACK_STARTED", "ROLLBACK_COMPLETED", "BAKE_TIME_STARTED", "DEPLOYMENT_STARTED", "DEPLOYMENT_COMPLETED", "REVERT_COMPLETED"
    #   resp.event_log[0].triggered_by #=> String, one of "USER", "APPCONFIG", "CLOUDWATCH_ALARM", "INTERNAL_ERROR"
    #   resp.event_log[0].description #=> String
    #   resp.event_log[0].action_invocations #=> Array
    #   resp.event_log[0].action_invocations[0].extension_identifier #=> String
    #   resp.event_log[0].action_invocations[0].action_name #=> String
    #   resp.event_log[0].action_invocations[0].uri #=> String
    #   resp.event_log[0].action_invocations[0].role_arn #=> String
    #   resp.event_log[0].action_invocations[0].error_message #=> String
    #   resp.event_log[0].action_invocations[0].error_code #=> String
    #   resp.event_log[0].action_invocations[0].invocation_id #=> String
    #   resp.event_log[0].occurred_at #=> Time
    #   resp.percentage_complete #=> Float
    #   resp.started_at #=> Time
    #   resp.completed_at #=> Time
    #   resp.applied_extensions #=> Array
    #   resp.applied_extensions[0].extension_id #=> String
    #   resp.applied_extensions[0].extension_association_id #=> String
    #   resp.applied_extensions[0].version_number #=> Integer
    #   resp.applied_extensions[0].parameters #=> Hash
    #   resp.applied_extensions[0].parameters["ExtensionOrParameterName"] #=> String
    #   resp.kms_key_arn #=> String
    #   resp.kms_key_identifier #=> String
    #   resp.version_label #=> String
    #
    #
    # The following waiters are defined for this operation (see {Client#wait_until} for detailed usage):
    #
    #   * deployment_complete
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetDeployment AWS API Documentation
    #
    # @overload get_deployment(params = {})
    # @param [Hash] params ({})
    def get_deployment(params = {}, options = {})
      req = build_request(:get_deployment, params)
      req.send_request(options)
    end

    # Retrieves information about a deployment strategy. A deployment
    # strategy defines important criteria for rolling out your configuration
    # to the designated targets. A deployment strategy includes the overall
    # duration required, a percentage of targets to receive the deployment
    # during each interval, an algorithm that defines how percentage grows,
    # and bake time.
    #
    # @option params [required, String] :deployment_strategy_id
    #   The ID of the deployment strategy to get.
    #
    # @return [Types::DeploymentStrategy] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeploymentStrategy#id #id} => String
    #   * {Types::DeploymentStrategy#name #name} => String
    #   * {Types::DeploymentStrategy#description #description} => String
    #   * {Types::DeploymentStrategy#deployment_duration_in_minutes #deployment_duration_in_minutes} => Integer
    #   * {Types::DeploymentStrategy#growth_type #growth_type} => String
    #   * {Types::DeploymentStrategy#growth_factor #growth_factor} => Float
    #   * {Types::DeploymentStrategy#final_bake_time_in_minutes #final_bake_time_in_minutes} => Integer
    #   * {Types::DeploymentStrategy#replicate_to #replicate_to} => String
    #
    #
    # @example Example: To retrieve details of a deployment strategy
    #
    #   # The following get-deployment-strategy example lists the details of the specified deployment strategy.
    #
    #   resp = client.get_deployment_strategy({
    #     deployment_strategy_id: "1225qzk", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     deployment_duration_in_minutes: 15, 
    #     final_bake_time_in_minutes: 0, 
    #     growth_factor: 25, 
    #     growth_type: "LINEAR", 
    #     id: "1225qzk", 
    #     name: "Example-Deployment", 
    #     replicate_to: "SSM_DOCUMENT", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_deployment_strategy({
    #     deployment_strategy_id: "DeploymentStrategyId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.deployment_duration_in_minutes #=> Integer
    #   resp.growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.growth_factor #=> Float
    #   resp.final_bake_time_in_minutes #=> Integer
    #   resp.replicate_to #=> String, one of "NONE", "SSM_DOCUMENT"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetDeploymentStrategy AWS API Documentation
    #
    # @overload get_deployment_strategy(params = {})
    # @param [Hash] params ({})
    def get_deployment_strategy(params = {}, options = {})
      req = build_request(:get_deployment_strategy, params)
      req.send_request(options)
    end

    # Retrieves information about an environment. An environment is a
    # deployment group of AppConfig applications, such as applications in a
    # `Production` environment or in an `EU_Region` environment. Each
    # configuration deployment targets an environment. You can enable one or
    # more Amazon CloudWatch alarms for an environment. If an alarm is
    # triggered during a deployment, AppConfig roles back the configuration.
    #
    # @option params [required, String] :application_id
    #   The ID of the application that includes the environment you want to
    #   get.
    #
    # @option params [required, String] :environment_id
    #   The ID of the environment that you want to get.
    #
    # @return [Types::Environment] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Environment#application_id #application_id} => String
    #   * {Types::Environment#id #id} => String
    #   * {Types::Environment#name #name} => String
    #   * {Types::Environment#description #description} => String
    #   * {Types::Environment#state #state} => String
    #   * {Types::Environment#monitors #monitors} => Array&lt;Types::Monitor&gt;
    #
    #
    # @example Example: To retrieve environment details
    #
    #   # The following get-environment example returns the details and state of the specified environment.
    #
    #   resp = client.get_environment({
    #     application_id: "339ohji", 
    #     environment_id: "54j1r29", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     id: "54j1r29", 
    #     name: "Example-Environment", 
    #     state: "READY_FOR_DEPLOYMENT", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_environment({
    #     application_id: "Name", # required
    #     environment_id: "Name", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.state #=> String, one of "READY_FOR_DEPLOYMENT", "DEPLOYING", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.monitors #=> Array
    #   resp.monitors[0].alarm_arn #=> String
    #   resp.monitors[0].alarm_role_arn #=> String
    #
    #
    # The following waiters are defined for this operation (see {Client#wait_until} for detailed usage):
    #
    #   * environment_ready_for_deployment
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetEnvironment AWS API Documentation
    #
    # @overload get_environment(params = {})
    # @param [Hash] params ({})
    def get_environment(params = {}, options = {})
      req = build_request(:get_environment, params)
      req.send_request(options)
    end

    # Retrieves information about an experiment definition.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @return [Types::ExperimentDefinition] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentDefinition#application_id #application_id} => String
    #   * {Types::ExperimentDefinition#id #id} => String
    #   * {Types::ExperimentDefinition#name #name} => String
    #   * {Types::ExperimentDefinition#hypothesis #hypothesis} => String
    #   * {Types::ExperimentDefinition#status #status} => String
    #   * {Types::ExperimentDefinition#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::ExperimentDefinition#environment_id #environment_id} => String
    #   * {Types::ExperimentDefinition#flag_key #flag_key} => String
    #   * {Types::ExperimentDefinition#audience_rule #audience_rule} => String
    #   * {Types::ExperimentDefinition#audience_description #audience_description} => String
    #   * {Types::ExperimentDefinition#launch_criteria #launch_criteria} => String
    #   * {Types::ExperimentDefinition#treatments #treatments} => Array&lt;Types::Treatment&gt;
    #   * {Types::ExperimentDefinition#control #control} => Types::Treatment
    #   * {Types::ExperimentDefinition#created_at #created_at} => Time
    #   * {Types::ExperimentDefinition#updated_at #updated_at} => Time
    #   * {Types::ExperimentDefinition#kms_key_identifier #kms_key_identifier} => String
    #
    #
    # @example Example: To get an experiment definition
    #
    #   # The following GetExperimentDefinition example retrieves the details of an experiment definition.
    #
    #   resp = client.get_experiment_definition({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     audience_rule: "(eq $country \"US\")", 
    #     configuration_profile_id: "ur8hx2f", 
    #     control: {
    #       flag_value: {
    #         enabled: false, 
    #       }, 
    #       key: "c", 
    #       weight: 50.0, 
    #     }, 
    #     created_at: Time.parse("2026-06-16T17:54:55.847Z"), 
    #     environment_id: "54j1r29", 
    #     flag_key: "my-feature-flag", 
    #     id: "bsxyd7k", 
    #     name: "Example-Experiment-Definition", 
    #     status: "IDLE", 
    #     treatments: [
    #       {
    #         flag_value: {
    #           enabled: true, 
    #         }, 
    #         key: "t1", 
    #         weight: 50.0, 
    #       }, 
    #     ], 
    #     updated_at: Time.parse("2026-06-16T17:57:36Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_experiment_definition({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.hypothesis #=> String
    #   resp.status #=> String, one of "ACTIVE", "IDLE", "ARCHIVED"
    #   resp.configuration_profile_id #=> String
    #   resp.environment_id #=> String
    #   resp.flag_key #=> String
    #   resp.audience_rule #=> String
    #   resp.audience_description #=> String
    #   resp.launch_criteria #=> String
    #   resp.treatments #=> Array
    #   resp.treatments[0].key #=> String
    #   resp.treatments[0].weight #=> Float
    #   resp.treatments[0].description #=> String
    #   resp.treatments[0].flag_value.enabled #=> Boolean
    #   resp.treatments[0].flag_value.attribute_values #=> Hash
    #   resp.treatments[0].flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.control.key #=> String
    #   resp.control.weight #=> Float
    #   resp.control.description #=> String
    #   resp.control.flag_value.enabled #=> Boolean
    #   resp.control.flag_value.attribute_values #=> Hash
    #   resp.control.flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.kms_key_identifier #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetExperimentDefinition AWS API Documentation
    #
    # @overload get_experiment_definition(params = {})
    # @param [Hash] params ({})
    def get_experiment_definition(params = {}, options = {})
      req = build_request(:get_experiment_definition, params)
      req.send_request(options)
    end

    # Retrieves information about an experiment run, including its status,
    # start time, and exposure settings.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [required, Integer] :run
    #   The run number to retrieve.
    #
    # @return [Types::ExperimentRun] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentRun#application_id #application_id} => String
    #   * {Types::ExperimentRun#experiment_definition_id #experiment_definition_id} => String
    #   * {Types::ExperimentRun#run #run} => Integer
    #   * {Types::ExperimentRun#description #description} => String
    #   * {Types::ExperimentRun#status #status} => String
    #   * {Types::ExperimentRun#exposure_percentage #exposure_percentage} => Float
    #   * {Types::ExperimentRun#treatment_overrides #treatment_overrides} => Types::TreatmentOverrides
    #   * {Types::ExperimentRun#result #result} => Types::ExperimentRunResult
    #   * {Types::ExperimentRun#started_at #started_at} => Time
    #   * {Types::ExperimentRun#updated_at #updated_at} => Time
    #   * {Types::ExperimentRun#ended_at #ended_at} => Time
    #   * {Types::ExperimentRun#experiment_definition_snapshot #experiment_definition_snapshot} => Types::ExperimentDefinitionSnapshot
    #
    #
    # @example Example: To get an experiment run
    #
    #   # The following GetExperimentRun example retrieves the details of an experiment run.
    #
    #   resp = client.get_experiment_run({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #     run: 1, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     experiment_definition_id: "bsxyd7k", 
    #     experiment_definition_snapshot: {
    #       application_id: "339ohji", 
    #       audience_rule: "(eq $country \"US\")", 
    #       configuration_profile_id: "ur8hx2f", 
    #       control: {
    #         flag_value: {
    #           enabled: false, 
    #         }, 
    #         key: "c", 
    #         weight: 50.0, 
    #       }, 
    #       environment_id: "54j1r29", 
    #       flag_key: "my-feature-flag", 
    #       id: "bsxyd7k", 
    #       name: "Example-Experiment-Definition", 
    #       treatments: [
    #         {
    #           flag_value: {
    #             enabled: true, 
    #           }, 
    #           key: "t1", 
    #           weight: 50.0, 
    #         }, 
    #       ], 
    #     }, 
    #     exposure_percentage: 50.0, 
    #     run: 1, 
    #     started_at: Time.parse("2026-06-16T17:57:10.046Z"), 
    #     status: "RUNNING", 
    #     updated_at: Time.parse("2026-06-16T17:57:10.567Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_experiment_run({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     run: 1, # required
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.experiment_definition_id #=> String
    #   resp.run #=> Integer
    #   resp.description #=> String
    #   resp.status #=> String, one of "RUNNING", "DONE"
    #   resp.exposure_percentage #=> Float
    #   resp.treatment_overrides.inline #=> Hash
    #   resp.treatment_overrides.inline["EntityId"] #=> String
    #   resp.result.executive_summary #=> String
    #   resp.result.reasons_to_launch #=> String
    #   resp.result.reasons_not_to_launch #=> String
    #   resp.started_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.experiment_definition_snapshot.application_id #=> String
    #   resp.experiment_definition_snapshot.id #=> String
    #   resp.experiment_definition_snapshot.name #=> String
    #   resp.experiment_definition_snapshot.hypothesis #=> String
    #   resp.experiment_definition_snapshot.configuration_profile_id #=> String
    #   resp.experiment_definition_snapshot.environment_id #=> String
    #   resp.experiment_definition_snapshot.flag_key #=> String
    #   resp.experiment_definition_snapshot.audience_rule #=> String
    #   resp.experiment_definition_snapshot.audience_description #=> String
    #   resp.experiment_definition_snapshot.launch_criteria #=> String
    #   resp.experiment_definition_snapshot.treatments #=> Array
    #   resp.experiment_definition_snapshot.treatments[0].key #=> String
    #   resp.experiment_definition_snapshot.treatments[0].weight #=> Float
    #   resp.experiment_definition_snapshot.treatments[0].description #=> String
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.experiment_definition_snapshot.control.key #=> String
    #   resp.experiment_definition_snapshot.control.weight #=> Float
    #   resp.experiment_definition_snapshot.control.description #=> String
    #   resp.experiment_definition_snapshot.control.flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetExperimentRun AWS API Documentation
    #
    # @overload get_experiment_run(params = {})
    # @param [Hash] params ({})
    def get_experiment_run(params = {}, options = {})
      req = build_request(:get_experiment_run, params)
      req.send_request(options)
    end

    # Returns information about an AppConfig extension.
    #
    # @option params [required, String] :extension_identifier
    #   The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    #
    # @option params [Integer] :version_number
    #   The extension version number. If no version number was defined,
    #   AppConfig uses the highest version.
    #
    # @return [Types::Extension] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Extension#id #id} => String
    #   * {Types::Extension#name #name} => String
    #   * {Types::Extension#version_number #version_number} => Integer
    #   * {Types::Extension#arn #arn} => String
    #   * {Types::Extension#description #description} => String
    #   * {Types::Extension#actions #actions} => Hash&lt;String,Array&lt;Types::Action&gt;&gt;
    #   * {Types::Extension#parameters #parameters} => Hash&lt;String,Types::Parameter&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_extension({
    #     extension_identifier: "Identifier", # required
    #     version_number: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.version_number #=> Integer
    #   resp.arn #=> String
    #   resp.description #=> String
    #   resp.actions #=> Hash
    #   resp.actions["ActionPoint"] #=> Array
    #   resp.actions["ActionPoint"][0].name #=> String
    #   resp.actions["ActionPoint"][0].description #=> String
    #   resp.actions["ActionPoint"][0].uri #=> String
    #   resp.actions["ActionPoint"][0].role_arn #=> String
    #   resp.parameters #=> Hash
    #   resp.parameters["ExtensionOrParameterName"].description #=> String
    #   resp.parameters["ExtensionOrParameterName"].required #=> Boolean
    #   resp.parameters["ExtensionOrParameterName"].dynamic #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetExtension AWS API Documentation
    #
    # @overload get_extension(params = {})
    # @param [Hash] params ({})
    def get_extension(params = {}, options = {})
      req = build_request(:get_extension, params)
      req.send_request(options)
    end

    # Returns information about an AppConfig extension association. For more
    # information about extensions and associations, see [Extending
    # workflows][1] in the *AppConfig User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html
    #
    # @option params [required, String] :extension_association_id
    #   The extension association ID to get.
    #
    # @return [Types::ExtensionAssociation] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExtensionAssociation#id #id} => String
    #   * {Types::ExtensionAssociation#extension_arn #extension_arn} => String
    #   * {Types::ExtensionAssociation#resource_arn #resource_arn} => String
    #   * {Types::ExtensionAssociation#arn #arn} => String
    #   * {Types::ExtensionAssociation#parameters #parameters} => Hash&lt;String,String&gt;
    #   * {Types::ExtensionAssociation#extension_version_number #extension_version_number} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_extension_association({
    #     extension_association_id: "Id", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.extension_arn #=> String
    #   resp.resource_arn #=> String
    #   resp.arn #=> String
    #   resp.parameters #=> Hash
    #   resp.parameters["ExtensionOrParameterName"] #=> String
    #   resp.extension_version_number #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetExtensionAssociation AWS API Documentation
    #
    # @overload get_extension_association(params = {})
    # @param [Hash] params ({})
    def get_extension_association(params = {}, options = {})
      req = build_request(:get_extension_association, params)
      req.send_request(options)
    end

    # Retrieves information about a specific configuration version.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :configuration_profile_id
    #   The configuration profile ID.
    #
    # @option params [required, Integer] :version_number
    #   The version.
    #
    # @return [Types::HostedConfigurationVersion] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::HostedConfigurationVersion#application_id #application_id} => String
    #   * {Types::HostedConfigurationVersion#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::HostedConfigurationVersion#version_number #version_number} => Integer
    #   * {Types::HostedConfigurationVersion#description #description} => String
    #   * {Types::HostedConfigurationVersion#content #content} => String
    #   * {Types::HostedConfigurationVersion#content_type #content_type} => String
    #   * {Types::HostedConfigurationVersion#version_label #version_label} => String
    #   * {Types::HostedConfigurationVersion#kms_key_arn #kms_key_arn} => String
    #
    #
    # @example Example: To retrieve hosted configuration details
    #
    #   # The following get-hosted-configuration-version example retrieves the configuration details of the AWS AppConfig hosted
    #   # configuration.
    #
    #   resp = client.get_hosted_configuration_version({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #     version_number: 1, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #     content_type: "application/json", 
    #     version_number: 1, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_hosted_configuration_version({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #     version_number: 1, # required
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.configuration_profile_id #=> String
    #   resp.version_number #=> Integer
    #   resp.description #=> String
    #   resp.content #=> String
    #   resp.content_type #=> String
    #   resp.version_label #=> String
    #   resp.kms_key_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/GetHostedConfigurationVersion AWS API Documentation
    #
    # @overload get_hosted_configuration_version(params = {})
    # @param [Hash] params ({})
    def get_hosted_configuration_version(params = {}, options = {})
      req = build_request(:get_hosted_configuration_version, params)
      req.send_request(options)
    end

    # Lists all applications in your Amazon Web Services account.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #
    # @option params [String] :next_token
    #   A token to start the list. Next token is a pagination token generated
    #   by AppConfig to describe what page the previous List call ended on.
    #   For the first List request, the nextToken should not be set. On
    #   subsequent calls, the nextToken parameter should be set to the
    #   previous responses nextToken value. Use this token to get the next set
    #   of results.
    #
    # @return [Types::Applications] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Applications#items #items} => Array&lt;Types::Application&gt;
    #   * {Types::Applications#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the available applications
    #
    #   # The following list-applications example lists the available applications in your AWS account.
    #
    #   resp = client.list_applications({
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         description: "An application used for creating an example.", 
    #         id: "339ohji", 
    #         name: "test-application", 
    #       }, 
    #       {
    #         id: "rwalwu7", 
    #         name: "Test-Application", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_applications({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListApplications AWS API Documentation
    #
    # @overload list_applications(params = {})
    # @param [Hash] params ({})
    def list_applications(params = {}, options = {})
      req = build_request(:list_applications, params)
      req.send_request(options)
    end

    # Lists the configuration profiles for an application.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #
    # @option params [String] :next_token
    #   A token to start the list. Use this token to get the next set of
    #   results.
    #
    # @option params [String] :type
    #   A filter based on the type of configurations that the configuration
    #   profile contains. A configuration can be a feature flag or a freeform
    #   configuration.
    #
    # @return [Types::ConfigurationProfiles] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ConfigurationProfiles#items #items} => Array&lt;Types::ConfigurationProfileSummary&gt;
    #   * {Types::ConfigurationProfiles#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the available configuration profiles
    #
    #   # The following list-configuration-profiles example lists the available configuration profiles for the specified
    #   # application.
    #
    #   resp = client.list_configuration_profiles({
    #     application_id: "339ohji", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         application_id: "339ohji", 
    #         id: "ur8hx2f", 
    #         location_uri: "ssm-parameter://Example-Parameter", 
    #         name: "Example-Configuration-Profile", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_configuration_profiles({
    #     application_id: "Name", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     type: "ConfigurationProfileType",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].application_id #=> String
    #   resp.items[0].id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].location_uri #=> String
    #   resp.items[0].validator_types #=> Array
    #   resp.items[0].validator_types[0] #=> String, one of "JSON_SCHEMA", "LAMBDA"
    #   resp.items[0].type #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListConfigurationProfiles AWS API Documentation
    #
    # @overload list_configuration_profiles(params = {})
    # @param [Hash] params ({})
    def list_configuration_profiles(params = {}, options = {})
      req = build_request(:list_configuration_profiles, params)
      req.send_request(options)
    end

    # Lists deployment strategies.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #
    # @option params [String] :next_token
    #   A token to start the list. Use this token to get the next set of
    #   results.
    #
    # @return [Types::DeploymentStrategies] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeploymentStrategies#items #items} => Array&lt;Types::DeploymentStrategy&gt;
    #   * {Types::DeploymentStrategies#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the available deployment strategies
    #
    #   # The following list-deployment-strategies example lists the available deployment strategies in your AWS account.
    #
    #   resp = client.list_deployment_strategies({
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         deployment_duration_in_minutes: 15, 
    #         final_bake_time_in_minutes: 0, 
    #         growth_factor: 25, 
    #         growth_type: "LINEAR", 
    #         id: "1225qzk", 
    #         name: "Example-Deployment", 
    #         replicate_to: "SSM_DOCUMENT", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_deployment_strategies({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].deployment_duration_in_minutes #=> Integer
    #   resp.items[0].growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.items[0].growth_factor #=> Float
    #   resp.items[0].final_bake_time_in_minutes #=> Integer
    #   resp.items[0].replicate_to #=> String, one of "NONE", "SSM_DOCUMENT"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListDeploymentStrategies AWS API Documentation
    #
    # @overload list_deployment_strategies(params = {})
    # @param [Hash] params ({})
    def list_deployment_strategies(params = {}, options = {})
      req = build_request(:list_deployment_strategies, params)
      req.send_request(options)
    end

    # Lists the deployments for an environment in descending deployment
    # number order.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :environment_id
    #   The environment ID.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items that may be returned for this call. If
    #   there are items that have not yet been returned, the response will
    #   include a non-null `NextToken` that you can provide in a subsequent
    #   call to get the next set of results.
    #
    # @option params [String] :next_token
    #   The token returned by a prior call to this operation indicating the
    #   next set of results to be returned. If not specified, the operation
    #   will return the first set of results.
    #
    # @return [Types::Deployments] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Deployments#items #items} => Array&lt;Types::DeploymentSummary&gt;
    #   * {Types::Deployments#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the available deployments
    #
    #   # The following list-deployments example lists the available deployments in your AWS account for the specified application
    #   # and environment.
    #
    #   resp = client.list_deployments({
    #     application_id: "339ohji", 
    #     environment_id: "54j1r29", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         completed_at: Time.parse("2021-09-17T21:59:03.888000+00:00"), 
    #         configuration_name: "Example-Configuration-Profile", 
    #         configuration_version: "1", 
    #         deployment_duration_in_minutes: 15, 
    #         deployment_number: 1, 
    #         final_bake_time_in_minutes: 0, 
    #         growth_factor: 25, 
    #         growth_type: "LINEAR", 
    #         percentage_complete: 100, 
    #         started_at: Time.parse("2021-09-17T21:43:54.205000+00:00"), 
    #         state: "COMPLETE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_deployments({
    #     application_id: "Name", # required
    #     environment_id: "Name", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].deployment_number #=> Integer
    #   resp.items[0].configuration_profile_id #=> String
    #   resp.items[0].configuration_name #=> String
    #   resp.items[0].configuration_version #=> String
    #   resp.items[0].deployment_duration_in_minutes #=> Integer
    #   resp.items[0].growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.items[0].growth_factor #=> Float
    #   resp.items[0].final_bake_time_in_minutes #=> Integer
    #   resp.items[0].state #=> String, one of "BAKING", "VALIDATING", "DEPLOYING", "COMPLETE", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.items[0].percentage_complete #=> Float
    #   resp.items[0].started_at #=> Time
    #   resp.items[0].completed_at #=> Time
    #   resp.items[0].version_label #=> String
    #   resp.items[0].type #=> String, one of "USER", "MANAGED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListDeployments AWS API Documentation
    #
    # @overload list_deployments(params = {})
    # @param [Hash] params ({})
    def list_deployments(params = {}, options = {})
      req = build_request(:list_deployments, params)
      req.send_request(options)
    end

    # Lists the environments for an application.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #
    # @option params [String] :next_token
    #   A token to start the list. Use this token to get the next set of
    #   results.
    #
    # @return [Types::Environments] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Environments#items #items} => Array&lt;Types::Environment&gt;
    #   * {Types::Environments#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the available environments
    #
    #   # The following list-environments example lists the available environments in your AWS account for the specified
    #   # application.
    #
    #   resp = client.list_environments({
    #     application_id: "339ohji", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         application_id: "339ohji", 
    #         id: "54j1r29", 
    #         name: "Example-Environment", 
    #         state: "READY_FOR_DEPLOYMENT", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_environments({
    #     application_id: "Name", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].application_id #=> String
    #   resp.items[0].id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].state #=> String, one of "READY_FOR_DEPLOYMENT", "DEPLOYING", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.items[0].monitors #=> Array
    #   resp.items[0].monitors[0].alarm_arn #=> String
    #   resp.items[0].monitors[0].alarm_role_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListEnvironments AWS API Documentation
    #
    # @overload list_environments(params = {})
    # @param [Hash] params ({})
    def list_environments(params = {}, options = {})
      req = build_request(:list_environments, params)
      req.send_request(options)
    end

    # Lists the experiment definitions for an account. You can filter
    # results by application, configuration profile, environment, or status.
    #
    # @option params [String] :application_identifier
    #   The application ID or name to filter results.
    #
    # @option params [String] :configuration_profile_identifier
    #   The configuration profile ID or name to filter results.
    #
    # @option params [String] :environment_identifier
    #   The environment ID or name to filter results.
    #
    # @option params [String] :status
    #   A filter for the experiment definition status.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call.
    #
    # @option params [String] :next_token
    #   A token to start the list from a previously truncated response.
    #
    # @return [Types::ExperimentDefinitions] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentDefinitions#items #items} => Array&lt;Types::ExperimentDefinitionSummary&gt;
    #   * {Types::ExperimentDefinitions#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list experiment definitions
    #
    #   # The following ListExperimentDefinitions example lists the experiment definitions for an application.
    #
    #   resp = client.list_experiment_definitions({
    #     application_identifier: "339ohji", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         application_id: "339ohji", 
    #         configuration_profile_id: "ur8hx2f", 
    #         created_at: Time.parse("2026-06-16T17:54:55.847Z"), 
    #         environment_id: "54j1r29", 
    #         flag_key: "my-feature-flag", 
    #         id: "bsxyd7k", 
    #         name: "Example-Experiment-Definition", 
    #         status: "IDLE", 
    #         updated_at: Time.parse("2026-06-16T17:57:36Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_experiment_definitions({
    #     application_identifier: "Identifier",
    #     configuration_profile_identifier: "Identifier",
    #     environment_identifier: "Identifier",
    #     status: "ACTIVE", # accepts ACTIVE, IDLE, ARCHIVED
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].application_id #=> String
    #   resp.items[0].id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].hypothesis #=> String
    #   resp.items[0].status #=> String, one of "ACTIVE", "IDLE", "ARCHIVED"
    #   resp.items[0].configuration_profile_id #=> String
    #   resp.items[0].environment_id #=> String
    #   resp.items[0].flag_key #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListExperimentDefinitions AWS API Documentation
    #
    # @overload list_experiment_definitions(params = {})
    # @param [Hash] params ({})
    def list_experiment_definitions(params = {}, options = {})
      req = build_request(:list_experiment_definitions, params)
      req.send_request(options)
    end

    # Lists the events for a specified experiment run. Events provide a
    # timeline of actions and state changes that occurred during the run.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [required, Integer] :run
    #   The run number.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return.
    #
    # @option params [String] :next_token
    #   A token to start the list from a previously truncated response.
    #
    # @return [Types::ExperimentRunEvents] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentRunEvents#items #items} => Array&lt;Types::ExperimentRunEvent&gt;
    #   * {Types::ExperimentRunEvents#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list experiment run events
    #
    #   # The following ListExperimentRunEvents example lists the events for an experiment run.
    #
    #   resp = client.list_experiment_run_events({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #     run: 1, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         description: "Experiment run stopped", 
    #         event_type: "RUN_STOPPED", 
    #         exposure_percentage: 50.0, 
    #         occurred_at: Time.parse("2026-06-16T17:57:36.083Z"), 
    #         triggered_by: "USER", 
    #       }, 
    #       {
    #         description: "Experiment run started", 
    #         event_type: "RUN_STARTED", 
    #         exposure_percentage: 50.0, 
    #         occurred_at: Time.parse("2026-06-16T17:57:10.567Z"), 
    #         triggered_by: "USER", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_experiment_run_events({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     run: 1, # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].description #=> String
    #   resp.items[0].associated_deployment #=> String
    #   resp.items[0].event_type #=> String, one of "RUN_STARTED", "EXPOSURE_UPDATED", "OVERRIDES_UPDATED", "RUN_STOPPED"
    #   resp.items[0].occurred_at #=> Time
    #   resp.items[0].triggered_by #=> String, one of "USER", "APPCONFIG", "CLOUDWATCH_ALARM", "INTERNAL_ERROR"
    #   resp.items[0].exposure_percentage #=> Float
    #   resp.items[0].treatment_overrides.inline #=> Hash
    #   resp.items[0].treatment_overrides.inline["EntityId"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListExperimentRunEvents AWS API Documentation
    #
    # @overload list_experiment_run_events(params = {})
    # @param [Hash] params ({})
    def list_experiment_run_events(params = {}, options = {})
      req = build_request(:list_experiment_run_events, params)
      req.send_request(options)
    end

    # Lists the experiment runs for a specified experiment definition. You
    # can filter by status.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return.
    #
    # @option params [String] :next_token
    #   A token to start the list from a previously truncated response.
    #
    # @option params [String] :status
    #   A filter for the experiment run status.
    #
    # @return [Types::ExperimentRuns] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentRuns#items #items} => Array&lt;Types::ExperimentRunSummary&gt;
    #   * {Types::ExperimentRuns#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list experiment runs
    #
    #   # The following ListExperimentRuns example lists the experiment runs for an experiment definition.
    #
    #   resp = client.list_experiment_runs({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         ended_at: Time.parse("2026-06-16T17:57:36.083Z"), 
    #         experiment_definition_id: "bsxyd7k", 
    #         run: 1, 
    #         started_at: Time.parse("2026-06-16T17:57:10.046Z"), 
    #         status: "DONE", 
    #         updated_at: Time.parse("2026-06-16T17:57:36.083Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_experiment_runs({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     status: "RUNNING", # accepts RUNNING, DONE
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].experiment_definition_id #=> String
    #   resp.items[0].run #=> Integer
    #   resp.items[0].description #=> String
    #   resp.items[0].status #=> String, one of "RUNNING", "DONE"
    #   resp.items[0].started_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].ended_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListExperimentRuns AWS API Documentation
    #
    # @overload list_experiment_runs(params = {})
    # @param [Hash] params ({})
    def list_experiment_runs(params = {}, options = {})
      req = build_request(:list_experiment_runs, params)
      req.send_request(options)
    end

    # Lists all AppConfig extension associations in the account. For more
    # information about extensions and associations, see [Extending
    # workflows][1] in the *AppConfig User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html
    #
    # @option params [String] :resource_identifier
    #   The ARN of an application, configuration profile, or environment.
    #
    # @option params [String] :extension_identifier
    #   The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    #
    # @option params [Integer] :extension_version_number
    #   The version number for the extension defined in the association.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #
    # @option params [String] :next_token
    #   A token to start the list. Use this token to get the next set of
    #   results or pass null to get the first set of results.
    #
    # @return [Types::ExtensionAssociations] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExtensionAssociations#items #items} => Array&lt;Types::ExtensionAssociationSummary&gt;
    #   * {Types::ExtensionAssociations#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_extension_associations({
    #     resource_identifier: "Arn",
    #     extension_identifier: "Identifier",
    #     extension_version_number: 1,
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].extension_arn #=> String
    #   resp.items[0].resource_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListExtensionAssociations AWS API Documentation
    #
    # @overload list_extension_associations(params = {})
    # @param [Hash] params ({})
    def list_extension_associations(params = {}, options = {})
      req = build_request(:list_extension_associations, params)
      req.send_request(options)
    end

    # Lists all custom and Amazon Web Services authored AppConfig extensions
    # in the account. For more information about extensions, see [Extending
    # workflows][1] in the *AppConfig User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #
    # @option params [String] :next_token
    #   A token to start the list. Use this token to get the next set of
    #   results.
    #
    # @option params [String] :name
    #   The extension name.
    #
    # @return [Types::Extensions] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Extensions#items #items} => Array&lt;Types::ExtensionSummary&gt;
    #   * {Types::Extensions#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_extensions({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     name: "QueryName",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].version_number #=> Integer
    #   resp.items[0].arn #=> String
    #   resp.items[0].description #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListExtensions AWS API Documentation
    #
    # @overload list_extensions(params = {})
    # @param [Hash] params ({})
    def list_extensions(params = {}, options = {})
      req = build_request(:list_extensions, params)
      req.send_request(options)
    end

    # Lists configurations stored in the AppConfig hosted configuration
    # store by version.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :configuration_profile_id
    #   The configuration profile ID.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return for this call. If `MaxResults`
    #   is not provided in the call, AppConfig returns the maximum of 50. The
    #   call also returns a token that you can specify in a subsequent call to
    #   get the next set of results.
    #
    # @option params [String] :next_token
    #   A token to start the list. Use this token to get the next set of
    #   results.
    #
    # @option params [String] :version_label
    #   An optional filter that can be used to specify the version label of an
    #   AppConfig hosted configuration version. This parameter supports
    #   filtering by prefix using a wildcard, for example "v2*". If you
    #   don't specify an asterisk at the end of the value, only an exact
    #   match is returned.
    #
    # @return [Types::HostedConfigurationVersions] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::HostedConfigurationVersions#items #items} => Array&lt;Types::HostedConfigurationVersionSummary&gt;
    #   * {Types::HostedConfigurationVersions#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the available hosted configuration versions
    #
    #   # The following list-hosted-configuration-versions example lists the configurations versions hosted in the AWS AppConfig
    #   # hosted configuration store for the specified application and configuration profile.
    #
    #   resp = client.list_hosted_configuration_versions({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         application_id: "339ohji", 
    #         configuration_profile_id: "ur8hx2f", 
    #         content_type: "application/json", 
    #         version_number: 1, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_hosted_configuration_versions({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     version_label: "QueryName",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].application_id #=> String
    #   resp.items[0].configuration_profile_id #=> String
    #   resp.items[0].version_number #=> Integer
    #   resp.items[0].description #=> String
    #   resp.items[0].content_type #=> String
    #   resp.items[0].version_label #=> String
    #   resp.items[0].kms_key_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListHostedConfigurationVersions AWS API Documentation
    #
    # @overload list_hosted_configuration_versions(params = {})
    # @param [Hash] params ({})
    def list_hosted_configuration_versions(params = {}, options = {})
      req = build_request(:list_hosted_configuration_versions, params)
      req.send_request(options)
    end

    # Retrieves the list of key-value tags assigned to the resource.
    #
    # @option params [required, String] :resource_arn
    #   The resource ARN.
    #
    # @return [Types::ResourceTags] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ResourceTags#tags #tags} => Hash&lt;String,String&gt;
    #
    #
    # @example Example: To list the tags of an application
    #
    #   # The following list-tags-for-resource example lists the tags of a specified application.
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "arn:aws:appconfig:us-east-1:111122223333:application/339ohji", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     tags: {
    #       "group1" => "1", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "Arn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Starts a deployment.
    #
    # <note markdown="1"> AppConfig Agent supports deploying feature flag or free-form
    # configuration data to specific segments or individual users during a
    # gradual rollout. Entity-based gradual deployments ensure that once a
    # user or segment receives a configuration version, they continue to
    # receive that same version throughout the deployment period, regardless
    # of which compute resource serves their requests. For more information,
    # see [Using AppConfig Agent for user-based or entity-based gradual
    # deployments][1]
    #
    #  </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-agent-how-to-use.html#appconfig-entity-based-gradual-deployments
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :environment_id
    #   The environment ID.
    #
    # @option params [required, String] :deployment_strategy_id
    #   The deployment strategy ID.
    #
    # @option params [required, String] :configuration_profile_id
    #   The configuration profile ID.
    #
    # @option params [required, String] :configuration_version
    #   The configuration version to deploy. If deploying an AppConfig hosted
    #   configuration version, you can specify either the version number or
    #   version label. For all other configurations, you must specify the
    #   version number.
    #
    # @option params [String] :description
    #   A description of the deployment.
    #
    # @option params [Hash<String,String>] :tags
    #   Metadata to assign to the deployment. Tags help organize and
    #   categorize your AppConfig resources. Each tag consists of a key and an
    #   optional value, both of which you define.
    #
    # @option params [String] :kms_key_identifier
    #   The KMS key identifier (key ID, key alias, or key ARN). AppConfig uses
    #   this ID to encrypt the configuration data using a customer managed
    #   key.
    #
    # @option params [Hash<String,String>] :dynamic_extension_parameters
    #   A map of dynamic extension parameter names to values to pass to
    #   associated extensions with `PRE_START_DEPLOYMENT` actions.
    #
    # @option params [Integer] :latest_deployment_number
    #   The number of the latest deployment. Use this value to ensure that the
    #   deployment starts from the expected state and to prevent conflicting
    #   updates.
    #
    # @return [Types::Deployment] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Deployment#application_id #application_id} => String
    #   * {Types::Deployment#environment_id #environment_id} => String
    #   * {Types::Deployment#deployment_strategy_id #deployment_strategy_id} => String
    #   * {Types::Deployment#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::Deployment#deployment_number #deployment_number} => Integer
    #   * {Types::Deployment#configuration_name #configuration_name} => String
    #   * {Types::Deployment#configuration_location_uri #configuration_location_uri} => String
    #   * {Types::Deployment#configuration_version #configuration_version} => String
    #   * {Types::Deployment#description #description} => String
    #   * {Types::Deployment#deployment_duration_in_minutes #deployment_duration_in_minutes} => Integer
    #   * {Types::Deployment#growth_type #growth_type} => String
    #   * {Types::Deployment#growth_factor #growth_factor} => Float
    #   * {Types::Deployment#final_bake_time_in_minutes #final_bake_time_in_minutes} => Integer
    #   * {Types::Deployment#state #state} => String
    #   * {Types::Deployment#event_log #event_log} => Array&lt;Types::DeploymentEvent&gt;
    #   * {Types::Deployment#percentage_complete #percentage_complete} => Float
    #   * {Types::Deployment#started_at #started_at} => Time
    #   * {Types::Deployment#completed_at #completed_at} => Time
    #   * {Types::Deployment#applied_extensions #applied_extensions} => Array&lt;Types::AppliedExtension&gt;
    #   * {Types::Deployment#kms_key_arn #kms_key_arn} => String
    #   * {Types::Deployment#kms_key_identifier #kms_key_identifier} => String
    #   * {Types::Deployment#version_label #version_label} => String
    #
    #
    # @example Example: To start a configuration deployment
    #
    #   # The following start-deployment example starts a deployment to the application using the specified environment,
    #   # deployment strategy, and configuration profile.
    #
    #   resp = client.start_deployment({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #     configuration_version: "1", 
    #     deployment_strategy_id: "1225qzk", 
    #     description: "", 
    #     environment_id: "54j1r29", 
    #     tags: {
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     configuration_location_uri: "ssm-parameter://Example-Parameter", 
    #     configuration_name: "Example-Configuration-Profile", 
    #     configuration_profile_id: "ur8hx2f", 
    #     configuration_version: "1", 
    #     deployment_duration_in_minutes: 15, 
    #     deployment_number: 1, 
    #     deployment_strategy_id: "1225qzk", 
    #     environment_id: "54j1r29", 
    #     event_log: [
    #       {
    #         description: "Deployment started", 
    #         event_type: "DEPLOYMENT_STARTED", 
    #         occurred_at: Time.parse("2021-09-17T21:43:54.205000+00:00"), 
    #         triggered_by: "USER", 
    #       }, 
    #     ], 
    #     final_bake_time_in_minutes: 0, 
    #     growth_factor: 25, 
    #     growth_type: "LINEAR", 
    #     percentage_complete: 1.0, 
    #     started_at: Time.parse("2021-09-17T21:43:54.205000+00:00"), 
    #     state: "DEPLOYING", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_deployment({
    #     application_id: "Name", # required
    #     environment_id: "Name", # required
    #     deployment_strategy_id: "DeploymentStrategyId", # required
    #     configuration_profile_id: "LongName", # required
    #     configuration_version: "Version", # required
    #     description: "Description",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     kms_key_identifier: "KmsKeyIdentifier",
    #     dynamic_extension_parameters: {
    #       "DynamicParameterKey" => "StringWithLengthBetween1And2048",
    #     },
    #     latest_deployment_number: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.environment_id #=> String
    #   resp.deployment_strategy_id #=> String
    #   resp.configuration_profile_id #=> String
    #   resp.deployment_number #=> Integer
    #   resp.configuration_name #=> String
    #   resp.configuration_location_uri #=> String
    #   resp.configuration_version #=> String
    #   resp.description #=> String
    #   resp.deployment_duration_in_minutes #=> Integer
    #   resp.growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.growth_factor #=> Float
    #   resp.final_bake_time_in_minutes #=> Integer
    #   resp.state #=> String, one of "BAKING", "VALIDATING", "DEPLOYING", "COMPLETE", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.event_log #=> Array
    #   resp.event_log[0].event_type #=> String, one of "PERCENTAGE_UPDATED", "ROLLBACK_STARTED", "ROLLBACK_COMPLETED", "BAKE_TIME_STARTED", "DEPLOYMENT_STARTED", "DEPLOYMENT_COMPLETED", "REVERT_COMPLETED"
    #   resp.event_log[0].triggered_by #=> String, one of "USER", "APPCONFIG", "CLOUDWATCH_ALARM", "INTERNAL_ERROR"
    #   resp.event_log[0].description #=> String
    #   resp.event_log[0].action_invocations #=> Array
    #   resp.event_log[0].action_invocations[0].extension_identifier #=> String
    #   resp.event_log[0].action_invocations[0].action_name #=> String
    #   resp.event_log[0].action_invocations[0].uri #=> String
    #   resp.event_log[0].action_invocations[0].role_arn #=> String
    #   resp.event_log[0].action_invocations[0].error_message #=> String
    #   resp.event_log[0].action_invocations[0].error_code #=> String
    #   resp.event_log[0].action_invocations[0].invocation_id #=> String
    #   resp.event_log[0].occurred_at #=> Time
    #   resp.percentage_complete #=> Float
    #   resp.started_at #=> Time
    #   resp.completed_at #=> Time
    #   resp.applied_extensions #=> Array
    #   resp.applied_extensions[0].extension_id #=> String
    #   resp.applied_extensions[0].extension_association_id #=> String
    #   resp.applied_extensions[0].version_number #=> Integer
    #   resp.applied_extensions[0].parameters #=> Hash
    #   resp.applied_extensions[0].parameters["ExtensionOrParameterName"] #=> String
    #   resp.kms_key_arn #=> String
    #   resp.kms_key_identifier #=> String
    #   resp.version_label #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/StartDeployment AWS API Documentation
    #
    # @overload start_deployment(params = {})
    # @param [Hash] params ({})
    def start_deployment(params = {}, options = {})
      req = build_request(:start_deployment, params)
      req.send_request(options)
    end

    # Starts an experiment run for the specified experiment definition. An
    # experiment run delivers treatments to the target audience and collects
    # metrics. You can start multiple experiment runs from the same
    # experiment definition.
    #
    # <note markdown="1"> Billing for this experiment begins when you call this operation and
    # continues until the experiment is stopped. For pricing details, see
    # [AppConfig pricing][1].
    #
    #  </note>
    #
    #
    #
    # [1]: https://aws.amazon.com/systems-manager/pricing/
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [String] :description
    #   A description of this experiment run.
    #
    # @option params [Float] :exposure_percentage
    #   The percentage of the target audience to expose to treatments. Set to
    #   0 to validate the experiment before exposing production users.
    #
    # @option params [Types::TreatmentOverrides] :treatment_overrides
    #   Treatment assignment overrides that assign specific entity IDs to
    #   treatments directly, bypassing random assignment.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to assign to the experiment run.
    #
    # @option params [Types::DeploymentParameters] :deployment_parameters
    #   The deployment parameters for the experiment run, including a KMS key
    #   identifier for encryption.
    #
    # @return [Types::ExperimentRun] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentRun#application_id #application_id} => String
    #   * {Types::ExperimentRun#experiment_definition_id #experiment_definition_id} => String
    #   * {Types::ExperimentRun#run #run} => Integer
    #   * {Types::ExperimentRun#description #description} => String
    #   * {Types::ExperimentRun#status #status} => String
    #   * {Types::ExperimentRun#exposure_percentage #exposure_percentage} => Float
    #   * {Types::ExperimentRun#treatment_overrides #treatment_overrides} => Types::TreatmentOverrides
    #   * {Types::ExperimentRun#result #result} => Types::ExperimentRunResult
    #   * {Types::ExperimentRun#started_at #started_at} => Time
    #   * {Types::ExperimentRun#updated_at #updated_at} => Time
    #   * {Types::ExperimentRun#ended_at #ended_at} => Time
    #   * {Types::ExperimentRun#experiment_definition_snapshot #experiment_definition_snapshot} => Types::ExperimentDefinitionSnapshot
    #
    #
    # @example Example: To start an experiment run
    #
    #   # The following StartExperimentRun example starts an experiment run with 50% audience exposure.
    #
    #   resp = client.start_experiment_run({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #     exposure_percentage: 50.0, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     experiment_definition_id: "bsxyd7k", 
    #     experiment_definition_snapshot: {
    #       application_id: "339ohji", 
    #       audience_rule: "(eq $country \"US\")", 
    #       configuration_profile_id: "ur8hx2f", 
    #       control: {
    #         flag_value: {
    #           enabled: false, 
    #         }, 
    #         key: "c", 
    #         weight: 50.0, 
    #       }, 
    #       environment_id: "54j1r29", 
    #       flag_key: "my-feature-flag", 
    #       id: "bsxyd7k", 
    #       name: "Example-Experiment-Definition", 
    #       treatments: [
    #         {
    #           flag_value: {
    #             enabled: true, 
    #           }, 
    #           key: "t1", 
    #           weight: 50.0, 
    #         }, 
    #       ], 
    #     }, 
    #     exposure_percentage: 50.0, 
    #     run: 1, 
    #     started_at: Time.parse("2026-06-16T17:57:10.046Z"), 
    #     status: "RUNNING", 
    #     updated_at: Time.parse("2026-06-16T17:57:10.567Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_experiment_run({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     description: "Description",
    #     exposure_percentage: 1.0,
    #     treatment_overrides: {
    #       inline: {
    #         "EntityId" => "TreatmentKey",
    #       },
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     deployment_parameters: {
    #       dynamic_extension_parameters: {
    #         "DynamicParameterKey" => "StringWithLengthBetween1And2048",
    #       },
    #       tags: {
    #         "TagKey" => "TagValue",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.experiment_definition_id #=> String
    #   resp.run #=> Integer
    #   resp.description #=> String
    #   resp.status #=> String, one of "RUNNING", "DONE"
    #   resp.exposure_percentage #=> Float
    #   resp.treatment_overrides.inline #=> Hash
    #   resp.treatment_overrides.inline["EntityId"] #=> String
    #   resp.result.executive_summary #=> String
    #   resp.result.reasons_to_launch #=> String
    #   resp.result.reasons_not_to_launch #=> String
    #   resp.started_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.experiment_definition_snapshot.application_id #=> String
    #   resp.experiment_definition_snapshot.id #=> String
    #   resp.experiment_definition_snapshot.name #=> String
    #   resp.experiment_definition_snapshot.hypothesis #=> String
    #   resp.experiment_definition_snapshot.configuration_profile_id #=> String
    #   resp.experiment_definition_snapshot.environment_id #=> String
    #   resp.experiment_definition_snapshot.flag_key #=> String
    #   resp.experiment_definition_snapshot.audience_rule #=> String
    #   resp.experiment_definition_snapshot.audience_description #=> String
    #   resp.experiment_definition_snapshot.launch_criteria #=> String
    #   resp.experiment_definition_snapshot.treatments #=> Array
    #   resp.experiment_definition_snapshot.treatments[0].key #=> String
    #   resp.experiment_definition_snapshot.treatments[0].weight #=> Float
    #   resp.experiment_definition_snapshot.treatments[0].description #=> String
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.experiment_definition_snapshot.control.key #=> String
    #   resp.experiment_definition_snapshot.control.weight #=> Float
    #   resp.experiment_definition_snapshot.control.description #=> String
    #   resp.experiment_definition_snapshot.control.flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/StartExperimentRun AWS API Documentation
    #
    # @overload start_experiment_run(params = {})
    # @param [Hash] params ({})
    def start_experiment_run(params = {}, options = {})
      req = build_request(:start_experiment_run, params)
      req.send_request(options)
    end

    # Stops a deployment. This API action works only on deployments that
    # have a status of `DEPLOYING`, unless an `AllowRevert` parameter is
    # supplied. If the `AllowRevert` parameter is supplied, the status of an
    # in-progress deployment will be `ROLLED_BACK`. The status of a
    # completed deployment will be `REVERTED`. AppConfig only allows a
    # revert within 72 hours of deployment completion.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :environment_id
    #   The environment ID.
    #
    # @option params [required, Integer] :deployment_number
    #   The sequence number of the deployment.
    #
    # @option params [Boolean] :allow_revert
    #   A Boolean that enables AppConfig to rollback a `COMPLETED` deployment
    #   to the previous configuration version. This action moves the
    #   deployment to a status of `REVERTED`.
    #
    # @return [Types::Deployment] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Deployment#application_id #application_id} => String
    #   * {Types::Deployment#environment_id #environment_id} => String
    #   * {Types::Deployment#deployment_strategy_id #deployment_strategy_id} => String
    #   * {Types::Deployment#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::Deployment#deployment_number #deployment_number} => Integer
    #   * {Types::Deployment#configuration_name #configuration_name} => String
    #   * {Types::Deployment#configuration_location_uri #configuration_location_uri} => String
    #   * {Types::Deployment#configuration_version #configuration_version} => String
    #   * {Types::Deployment#description #description} => String
    #   * {Types::Deployment#deployment_duration_in_minutes #deployment_duration_in_minutes} => Integer
    #   * {Types::Deployment#growth_type #growth_type} => String
    #   * {Types::Deployment#growth_factor #growth_factor} => Float
    #   * {Types::Deployment#final_bake_time_in_minutes #final_bake_time_in_minutes} => Integer
    #   * {Types::Deployment#state #state} => String
    #   * {Types::Deployment#event_log #event_log} => Array&lt;Types::DeploymentEvent&gt;
    #   * {Types::Deployment#percentage_complete #percentage_complete} => Float
    #   * {Types::Deployment#started_at #started_at} => Time
    #   * {Types::Deployment#completed_at #completed_at} => Time
    #   * {Types::Deployment#applied_extensions #applied_extensions} => Array&lt;Types::AppliedExtension&gt;
    #   * {Types::Deployment#kms_key_arn #kms_key_arn} => String
    #   * {Types::Deployment#kms_key_identifier #kms_key_identifier} => String
    #   * {Types::Deployment#version_label #version_label} => String
    #
    #
    # @example Example: To stop configuration deployment
    #
    #   # The following stop-deployment example stops the deployment of an application configuration to the specified environment.
    #
    #   resp = client.stop_deployment({
    #     application_id: "339ohji", 
    #     deployment_number: 2, 
    #     environment_id: "54j1r29", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     deployment_duration_in_minutes: 15, 
    #     deployment_number: 2, 
    #     final_bake_time_in_minutes: 0, 
    #     growth_factor: 25.0, 
    #     percentage_complete: 1.0, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_deployment({
    #     application_id: "Name", # required
    #     environment_id: "Name", # required
    #     deployment_number: 1, # required
    #     allow_revert: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.environment_id #=> String
    #   resp.deployment_strategy_id #=> String
    #   resp.configuration_profile_id #=> String
    #   resp.deployment_number #=> Integer
    #   resp.configuration_name #=> String
    #   resp.configuration_location_uri #=> String
    #   resp.configuration_version #=> String
    #   resp.description #=> String
    #   resp.deployment_duration_in_minutes #=> Integer
    #   resp.growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.growth_factor #=> Float
    #   resp.final_bake_time_in_minutes #=> Integer
    #   resp.state #=> String, one of "BAKING", "VALIDATING", "DEPLOYING", "COMPLETE", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.event_log #=> Array
    #   resp.event_log[0].event_type #=> String, one of "PERCENTAGE_UPDATED", "ROLLBACK_STARTED", "ROLLBACK_COMPLETED", "BAKE_TIME_STARTED", "DEPLOYMENT_STARTED", "DEPLOYMENT_COMPLETED", "REVERT_COMPLETED"
    #   resp.event_log[0].triggered_by #=> String, one of "USER", "APPCONFIG", "CLOUDWATCH_ALARM", "INTERNAL_ERROR"
    #   resp.event_log[0].description #=> String
    #   resp.event_log[0].action_invocations #=> Array
    #   resp.event_log[0].action_invocations[0].extension_identifier #=> String
    #   resp.event_log[0].action_invocations[0].action_name #=> String
    #   resp.event_log[0].action_invocations[0].uri #=> String
    #   resp.event_log[0].action_invocations[0].role_arn #=> String
    #   resp.event_log[0].action_invocations[0].error_message #=> String
    #   resp.event_log[0].action_invocations[0].error_code #=> String
    #   resp.event_log[0].action_invocations[0].invocation_id #=> String
    #   resp.event_log[0].occurred_at #=> Time
    #   resp.percentage_complete #=> Float
    #   resp.started_at #=> Time
    #   resp.completed_at #=> Time
    #   resp.applied_extensions #=> Array
    #   resp.applied_extensions[0].extension_id #=> String
    #   resp.applied_extensions[0].extension_association_id #=> String
    #   resp.applied_extensions[0].version_number #=> Integer
    #   resp.applied_extensions[0].parameters #=> Hash
    #   resp.applied_extensions[0].parameters["ExtensionOrParameterName"] #=> String
    #   resp.kms_key_arn #=> String
    #   resp.kms_key_identifier #=> String
    #   resp.version_label #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/StopDeployment AWS API Documentation
    #
    # @overload stop_deployment(params = {})
    # @param [Hash] params ({})
    def stop_deployment(params = {}, options = {})
      req = build_request(:stop_deployment, params)
      req.send_request(options)
    end

    # Stops a running experiment. Stopping an experiment run ends audience
    # exposure and returns users to the currently deployed feature flag
    # configuration.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [required, Integer] :run
    #   The run number to stop.
    #
    # @option params [Types::ExperimentRunResult] :result
    #   The result of the experiment run, including an executive summary and
    #   reasons for or against launching.
    #
    # @option params [Types::DeploymentParameters] :deployment_parameters
    #   The deployment parameters for the stop operation.
    #
    # @return [Types::ExperimentRun] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentRun#application_id #application_id} => String
    #   * {Types::ExperimentRun#experiment_definition_id #experiment_definition_id} => String
    #   * {Types::ExperimentRun#run #run} => Integer
    #   * {Types::ExperimentRun#description #description} => String
    #   * {Types::ExperimentRun#status #status} => String
    #   * {Types::ExperimentRun#exposure_percentage #exposure_percentage} => Float
    #   * {Types::ExperimentRun#treatment_overrides #treatment_overrides} => Types::TreatmentOverrides
    #   * {Types::ExperimentRun#result #result} => Types::ExperimentRunResult
    #   * {Types::ExperimentRun#started_at #started_at} => Time
    #   * {Types::ExperimentRun#updated_at #updated_at} => Time
    #   * {Types::ExperimentRun#ended_at #ended_at} => Time
    #   * {Types::ExperimentRun#experiment_definition_snapshot #experiment_definition_snapshot} => Types::ExperimentDefinitionSnapshot
    #
    #
    # @example Example: To stop an experiment run
    #
    #   # The following StopExperimentRun example stops a running experiment and records the result.
    #
    #   resp = client.stop_experiment_run({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #     result: {
    #       executive_summary: "t1 wins with 16% lift in conversion", 
    #       reasons_to_launch: "Significant improvement in key metric", 
    #     }, 
    #     run: 1, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     ended_at: Time.parse("2026-06-16T17:57:36.083Z"), 
    #     experiment_definition_id: "bsxyd7k", 
    #     experiment_definition_snapshot: {
    #       application_id: "339ohji", 
    #       audience_rule: "(eq $country \"US\")", 
    #       configuration_profile_id: "ur8hx2f", 
    #       control: {
    #         flag_value: {
    #           enabled: false, 
    #         }, 
    #         key: "c", 
    #         weight: 50.0, 
    #       }, 
    #       environment_id: "54j1r29", 
    #       flag_key: "my-feature-flag", 
    #       id: "bsxyd7k", 
    #       name: "Example-Experiment-Definition", 
    #       treatments: [
    #         {
    #           flag_value: {
    #             enabled: true, 
    #           }, 
    #           key: "t1", 
    #           weight: 50.0, 
    #         }, 
    #       ], 
    #     }, 
    #     exposure_percentage: 50.0, 
    #     result: {
    #       executive_summary: "t1 wins with 16% lift in conversion", 
    #       reasons_to_launch: "Significant improvement in key metric", 
    #     }, 
    #     run: 1, 
    #     started_at: Time.parse("2026-06-16T17:57:10.046Z"), 
    #     status: "DONE", 
    #     updated_at: Time.parse("2026-06-16T17:57:36.083Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_experiment_run({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     run: 1, # required
    #     result: {
    #       executive_summary: "Description",
    #       reasons_to_launch: "Description",
    #       reasons_not_to_launch: "Description",
    #     },
    #     deployment_parameters: {
    #       dynamic_extension_parameters: {
    #         "DynamicParameterKey" => "StringWithLengthBetween1And2048",
    #       },
    #       tags: {
    #         "TagKey" => "TagValue",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.experiment_definition_id #=> String
    #   resp.run #=> Integer
    #   resp.description #=> String
    #   resp.status #=> String, one of "RUNNING", "DONE"
    #   resp.exposure_percentage #=> Float
    #   resp.treatment_overrides.inline #=> Hash
    #   resp.treatment_overrides.inline["EntityId"] #=> String
    #   resp.result.executive_summary #=> String
    #   resp.result.reasons_to_launch #=> String
    #   resp.result.reasons_not_to_launch #=> String
    #   resp.started_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.experiment_definition_snapshot.application_id #=> String
    #   resp.experiment_definition_snapshot.id #=> String
    #   resp.experiment_definition_snapshot.name #=> String
    #   resp.experiment_definition_snapshot.hypothesis #=> String
    #   resp.experiment_definition_snapshot.configuration_profile_id #=> String
    #   resp.experiment_definition_snapshot.environment_id #=> String
    #   resp.experiment_definition_snapshot.flag_key #=> String
    #   resp.experiment_definition_snapshot.audience_rule #=> String
    #   resp.experiment_definition_snapshot.audience_description #=> String
    #   resp.experiment_definition_snapshot.launch_criteria #=> String
    #   resp.experiment_definition_snapshot.treatments #=> Array
    #   resp.experiment_definition_snapshot.treatments[0].key #=> String
    #   resp.experiment_definition_snapshot.treatments[0].weight #=> Float
    #   resp.experiment_definition_snapshot.treatments[0].description #=> String
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.experiment_definition_snapshot.control.key #=> String
    #   resp.experiment_definition_snapshot.control.weight #=> Float
    #   resp.experiment_definition_snapshot.control.description #=> String
    #   resp.experiment_definition_snapshot.control.flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/StopExperimentRun AWS API Documentation
    #
    # @overload stop_experiment_run(params = {})
    # @param [Hash] params ({})
    def stop_experiment_run(params = {}, options = {})
      req = build_request(:stop_experiment_run, params)
      req.send_request(options)
    end

    # Assigns metadata to an AppConfig resource. Tags help organize and
    # categorize your AppConfig resources. Each tag consists of a key and an
    # optional value, both of which you define. You can specify a maximum of
    # 50 tags for a resource.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource for which to retrieve tags.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The key-value string map. The valid character set is
    #   \[a-zA-Z+-=.\_:/\]. The tag key can be up to 128 characters and must
    #   not start with `aws:`. The tag value can be up to 256 characters.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To tag an application
    #
    #   # The following tag-resource example tags an application resource.
    #
    #   resp = client.tag_resource({
    #     resource_arn: "arn:aws:appconfig:us-east-1:111122223333:application/339ohji", 
    #     tags: {
    #       "group1" => "1", 
    #     }, 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "Arn", # required
    #     tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Deletes a tag key and value from an AppConfig resource.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource for which to remove tags.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The tag keys to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To remove a tag from an application
    #
    #   # The following untag-resource example removes the group1 tag from the specified application.
    #
    #   resp = client.untag_resource({
    #     resource_arn: "arn:aws:appconfig:us-east-1:111122223333:application/339ohji", 
    #     tag_keys: [
    #       "group1", 
    #     ], 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "Arn", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the value of the `DeletionProtection` parameter.
    #
    # @option params [Types::DeletionProtectionSettings] :deletion_protection
    #   A parameter to configure deletion protection. Deletion protection
    #   prevents a user from deleting a configuration profile or an
    #   environment if AppConfig has called either [GetLatestConfiguration][1]
    #   or for the configuration profile or from the environment during the
    #   specified interval. The default interval for
    #   `ProtectionPeriodInMinutes` is 60.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html
    #
    # @option params [Types::VendedMetricsSettings] :vended_metrics
    #   The configuration for vended metrics in the account.
    #
    # @return [Types::AccountSettings] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AccountSettings#deletion_protection #deletion_protection} => Types::DeletionProtectionSettings
    #   * {Types::AccountSettings#vended_metrics #vended_metrics} => Types::VendedMetricsSettings
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_account_settings({
    #     deletion_protection: {
    #       enabled: false,
    #       protection_period_in_minutes: 1,
    #     },
    #     vended_metrics: {
    #       enabled: false,
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.deletion_protection.enabled #=> Boolean
    #   resp.deletion_protection.protection_period_in_minutes #=> Integer
    #   resp.vended_metrics.enabled #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateAccountSettings AWS API Documentation
    #
    # @overload update_account_settings(params = {})
    # @param [Hash] params ({})
    def update_account_settings(params = {}, options = {})
      req = build_request(:update_account_settings, params)
      req.send_request(options)
    end

    # Updates an application.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [String] :name
    #   The name of the application.
    #
    # @option params [String] :description
    #   A description of the application.
    #
    # @return [Types::Application] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Application#id #id} => String
    #   * {Types::Application#name #name} => String
    #   * {Types::Application#description #description} => String
    #
    #
    # @example Example: To update an application
    #
    #   # The following update-application example updates the name of the specified application.
    #
    #   resp = client.update_application({
    #     application_id: "339ohji", 
    #     description: "", 
    #     name: "Example-Application", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     description: "An application used for creating an example.", 
    #     id: "339ohji", 
    #     name: "Example-Application", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_application({
    #     application_id: "Name", # required
    #     name: "Name",
    #     description: "Description",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateApplication AWS API Documentation
    #
    # @overload update_application(params = {})
    # @param [Hash] params ({})
    def update_application(params = {}, options = {})
      req = build_request(:update_application, params)
      req.send_request(options)
    end

    # Updates a configuration profile.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :configuration_profile_id
    #   The ID of the configuration profile.
    #
    # @option params [String] :name
    #   The name of the configuration profile.
    #
    # @option params [String] :description
    #   A description of the configuration profile.
    #
    # @option params [String] :retrieval_role_arn
    #   The ARN of an IAM role with permission to access the configuration at
    #   the specified `LocationUri`.
    #
    #   A retrieval role ARN is not required for configurations stored in
    #   CodePipeline or the AppConfig hosted configuration store. It is
    #   required for all other sources that store your configuration.
    #
    # @option params [Array<Types::Validator>] :validators
    #   A list of methods for validating the configuration.
    #
    # @option params [String] :kms_key_identifier
    #   The identifier for a Key Management Service key to encrypt new
    #   configuration data versions in the AppConfig hosted configuration
    #   store. This attribute is only used for `hosted` configuration types.
    #   The identifier can be an KMS key ID, alias, or the Amazon Resource
    #   Name (ARN) of the key ID or alias. To encrypt data managed in other
    #   configuration stores, see the documentation for how to specify an KMS
    #   key for that particular service.
    #
    # @return [Types::ConfigurationProfile] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ConfigurationProfile#application_id #application_id} => String
    #   * {Types::ConfigurationProfile#id #id} => String
    #   * {Types::ConfigurationProfile#name #name} => String
    #   * {Types::ConfigurationProfile#description #description} => String
    #   * {Types::ConfigurationProfile#location_uri #location_uri} => String
    #   * {Types::ConfigurationProfile#retrieval_role_arn #retrieval_role_arn} => String
    #   * {Types::ConfigurationProfile#validators #validators} => Array&lt;Types::Validator&gt;
    #   * {Types::ConfigurationProfile#type #type} => String
    #   * {Types::ConfigurationProfile#kms_key_arn #kms_key_arn} => String
    #   * {Types::ConfigurationProfile#kms_key_identifier #kms_key_identifier} => String
    #
    #
    # @example Example: To update a configuration profile
    #
    #   # The following update-configuration-profile example updates the description of the specified configuration profile.
    #
    #   resp = client.update_configuration_profile({
    #     application_id: "339ohji", 
    #     configuration_profile_id: "ur8hx2f", 
    #     description: "Configuration profile used for examples.", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     description: "Configuration profile used for examples.", 
    #     id: "ur8hx2f", 
    #     location_uri: "ssm-parameter://Example-Parameter", 
    #     name: "Example-Configuration-Profile", 
    #     retrieval_role_arn: "arn:aws:iam::111122223333:role/Example-App-Config-Role", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_configuration_profile({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #     name: "LongName",
    #     description: "Description",
    #     retrieval_role_arn: "RoleArn",
    #     validators: [
    #       {
    #         type: "JSON_SCHEMA", # required, accepts JSON_SCHEMA, LAMBDA
    #         content: "StringWithLengthBetween0And32768", # required
    #       },
    #     ],
    #     kms_key_identifier: "KmsKeyIdentifierOrEmpty",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.location_uri #=> String
    #   resp.retrieval_role_arn #=> String
    #   resp.validators #=> Array
    #   resp.validators[0].type #=> String, one of "JSON_SCHEMA", "LAMBDA"
    #   resp.validators[0].content #=> String
    #   resp.type #=> String
    #   resp.kms_key_arn #=> String
    #   resp.kms_key_identifier #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateConfigurationProfile AWS API Documentation
    #
    # @overload update_configuration_profile(params = {})
    # @param [Hash] params ({})
    def update_configuration_profile(params = {}, options = {})
      req = build_request(:update_configuration_profile, params)
      req.send_request(options)
    end

    # Updates a deployment strategy.
    #
    # @option params [required, String] :deployment_strategy_id
    #   The deployment strategy ID.
    #
    # @option params [String] :description
    #   A description of the deployment strategy.
    #
    # @option params [Integer] :deployment_duration_in_minutes
    #   Total amount of time for a deployment to last.
    #
    # @option params [Integer] :final_bake_time_in_minutes
    #   The amount of time that AppConfig monitors for alarms before
    #   considering the deployment to be complete and no longer eligible for
    #   automatic rollback.
    #
    # @option params [Float] :growth_factor
    #   The percentage of targets to receive a deployed configuration during
    #   each interval.
    #
    # @option params [String] :growth_type
    #   The algorithm used to define how percentage grows over time. AppConfig
    #   supports the following growth types:
    #
    #   **Linear**: For this type, AppConfig processes the deployment by
    #   increments of the growth factor evenly distributed over the deployment
    #   time. For example, a linear deployment that uses a growth factor of 20
    #   initially makes the configuration available to 20 percent of the
    #   targets. After 1/5th of the deployment time has passed, the system
    #   updates the percentage to 40 percent. This continues until 100% of the
    #   targets are set to receive the deployed configuration.
    #
    #   **Exponential**: For this type, AppConfig processes the deployment
    #   exponentially using the following formula: `G*(2^N)`. In this formula,
    #   `G` is the growth factor specified by the user and `N` is the number
    #   of steps until the configuration is deployed to all targets. For
    #   example, if you specify a growth factor of 2, then the system rolls
    #   out the configuration as follows:
    #
    #   `2*(2^0)`
    #
    #   `2*(2^1)`
    #
    #   `2*(2^2)`
    #
    #   Expressed numerically, the deployment rolls out as follows: 2% of the
    #   targets, 4% of the targets, 8% of the targets, and continues until the
    #   configuration has been deployed to all targets.
    #
    # @return [Types::DeploymentStrategy] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeploymentStrategy#id #id} => String
    #   * {Types::DeploymentStrategy#name #name} => String
    #   * {Types::DeploymentStrategy#description #description} => String
    #   * {Types::DeploymentStrategy#deployment_duration_in_minutes #deployment_duration_in_minutes} => Integer
    #   * {Types::DeploymentStrategy#growth_type #growth_type} => String
    #   * {Types::DeploymentStrategy#growth_factor #growth_factor} => Float
    #   * {Types::DeploymentStrategy#final_bake_time_in_minutes #final_bake_time_in_minutes} => Integer
    #   * {Types::DeploymentStrategy#replicate_to #replicate_to} => String
    #
    #
    # @example Example: To update a deployment strategy
    #
    #   # The following update-deployment-strategy example updates final bake time to 20 minutes in the specified deployment
    #   # strategy. ::
    #
    #   resp = client.update_deployment_strategy({
    #     deployment_strategy_id: "1225qzk", 
    #     final_bake_time_in_minutes: 20, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     deployment_duration_in_minutes: 15, 
    #     final_bake_time_in_minutes: 20, 
    #     growth_factor: 25, 
    #     growth_type: "LINEAR", 
    #     id: "1225qzk", 
    #     name: "Example-Deployment", 
    #     replicate_to: "SSM_DOCUMENT", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_deployment_strategy({
    #     deployment_strategy_id: "DeploymentStrategyId", # required
    #     description: "Description",
    #     deployment_duration_in_minutes: 1,
    #     final_bake_time_in_minutes: 1,
    #     growth_factor: 1.0,
    #     growth_type: "LINEAR", # accepts LINEAR, EXPONENTIAL
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.deployment_duration_in_minutes #=> Integer
    #   resp.growth_type #=> String, one of "LINEAR", "EXPONENTIAL"
    #   resp.growth_factor #=> Float
    #   resp.final_bake_time_in_minutes #=> Integer
    #   resp.replicate_to #=> String, one of "NONE", "SSM_DOCUMENT"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateDeploymentStrategy AWS API Documentation
    #
    # @overload update_deployment_strategy(params = {})
    # @param [Hash] params ({})
    def update_deployment_strategy(params = {}, options = {})
      req = build_request(:update_deployment_strategy, params)
      req.send_request(options)
    end

    # Updates an environment.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :environment_id
    #   The environment ID.
    #
    # @option params [String] :name
    #   The name of the environment.
    #
    # @option params [String] :description
    #   A description of the environment.
    #
    # @option params [Array<Types::Monitor>] :monitors
    #   Amazon CloudWatch alarms to monitor during the deployment process.
    #
    # @return [Types::Environment] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Environment#application_id #application_id} => String
    #   * {Types::Environment#id #id} => String
    #   * {Types::Environment#name #name} => String
    #   * {Types::Environment#description #description} => String
    #   * {Types::Environment#state #state} => String
    #   * {Types::Environment#monitors #monitors} => Array&lt;Types::Monitor&gt;
    #
    #
    # @example Example: To update an environment
    #
    #   # The following update-environment example updates an environment's description.
    #
    #   resp = client.update_environment({
    #     application_id: "339ohji", 
    #     description: "An environment for examples.", 
    #     environment_id: "54j1r29", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     description: "An environment for examples.", 
    #     id: "54j1r29", 
    #     name: "Example-Environment", 
    #     state: "ROLLED_BACK", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_environment({
    #     application_id: "Name", # required
    #     environment_id: "Name", # required
    #     name: "Name",
    #     description: "Description",
    #     monitors: [
    #       {
    #         alarm_arn: "StringWithLengthBetween1And2048", # required
    #         alarm_role_arn: "RoleArn",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.state #=> String, one of "READY_FOR_DEPLOYMENT", "DEPLOYING", "ROLLING_BACK", "ROLLED_BACK", "REVERTED"
    #   resp.monitors #=> Array
    #   resp.monitors[0].alarm_arn #=> String
    #   resp.monitors[0].alarm_role_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateEnvironment AWS API Documentation
    #
    # @overload update_environment(params = {})
    # @param [Hash] params ({})
    def update_environment(params = {}, options = {})
      req = build_request(:update_environment, params)
      req.send_request(options)
    end

    # Updates an experiment definition. You can update treatments, the
    # control, audience rules, and other properties. You cannot update an
    # experiment definition while an experiment run is active.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [Array<Types::TreatmentInput>] :treatments
    #   The updated list of treatments to evaluate during the experiment. Each
    #   treatment defines a distinct variation compared to the control.
    #
    # @option params [Types::TreatmentInput] :control
    #   An updated control treatment.
    #
    # @option params [String] :hypothesis
    #   An updated hypothesis.
    #
    # @option params [String] :audience_rule
    #   An updated audience rule.
    #
    # @option params [String] :audience_description
    #   An updated audience description.
    #
    # @option params [String] :launch_criteria
    #   Updated launch criteria.
    #
    # @return [Types::ExperimentDefinition] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentDefinition#application_id #application_id} => String
    #   * {Types::ExperimentDefinition#id #id} => String
    #   * {Types::ExperimentDefinition#name #name} => String
    #   * {Types::ExperimentDefinition#hypothesis #hypothesis} => String
    #   * {Types::ExperimentDefinition#status #status} => String
    #   * {Types::ExperimentDefinition#configuration_profile_id #configuration_profile_id} => String
    #   * {Types::ExperimentDefinition#environment_id #environment_id} => String
    #   * {Types::ExperimentDefinition#flag_key #flag_key} => String
    #   * {Types::ExperimentDefinition#audience_rule #audience_rule} => String
    #   * {Types::ExperimentDefinition#audience_description #audience_description} => String
    #   * {Types::ExperimentDefinition#launch_criteria #launch_criteria} => String
    #   * {Types::ExperimentDefinition#treatments #treatments} => Array&lt;Types::Treatment&gt;
    #   * {Types::ExperimentDefinition#control #control} => Types::Treatment
    #   * {Types::ExperimentDefinition#created_at #created_at} => Time
    #   * {Types::ExperimentDefinition#updated_at #updated_at} => Time
    #   * {Types::ExperimentDefinition#kms_key_identifier #kms_key_identifier} => String
    #
    #
    # @example Example: To update an experiment definition
    #
    #   # The following UpdateExperimentDefinition example updates the hypothesis and audience rule of an experiment definition.
    #
    #   resp = client.update_experiment_definition({
    #     application_identifier: "339ohji", 
    #     audience_rule: "(eq $country \"US\")", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #     hypothesis: "Enabling the feature will increase conversion by 10%", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     audience_rule: "(eq $country \"US\")", 
    #     configuration_profile_id: "ur8hx2f", 
    #     control: {
    #       flag_value: {
    #         enabled: false, 
    #       }, 
    #       key: "c", 
    #       weight: 50.0, 
    #     }, 
    #     created_at: Time.parse("2026-06-16T17:54:55.847Z"), 
    #     environment_id: "54j1r29", 
    #     flag_key: "my-feature-flag", 
    #     hypothesis: "Enabling the feature will increase conversion by 10%", 
    #     id: "bsxyd7k", 
    #     name: "Example-Experiment-Definition", 
    #     status: "IDLE", 
    #     treatments: [
    #       {
    #         flag_value: {
    #           enabled: true, 
    #         }, 
    #         key: "t1", 
    #         weight: 50.0, 
    #       }, 
    #     ], 
    #     updated_at: Time.parse("2026-06-16T18:04:33.632Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_experiment_definition({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     treatments: [
    #       {
    #         weight: 1.0, # required
    #         description: "Description",
    #         flag_value: { # required
    #           enabled: false, # required
    #           attribute_values: {
    #             "AttributeKey" => "value", # value <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #           },
    #         },
    #       },
    #     ],
    #     control: {
    #       weight: 1.0, # required
    #       description: "Description",
    #       flag_value: { # required
    #         enabled: false, # required
    #         attribute_values: {
    #           "AttributeKey" => "value", # value <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #         },
    #       },
    #     },
    #     hypothesis: "Description",
    #     audience_rule: "Rule",
    #     audience_description: "Description",
    #     launch_criteria: "Description",
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.hypothesis #=> String
    #   resp.status #=> String, one of "ACTIVE", "IDLE", "ARCHIVED"
    #   resp.configuration_profile_id #=> String
    #   resp.environment_id #=> String
    #   resp.flag_key #=> String
    #   resp.audience_rule #=> String
    #   resp.audience_description #=> String
    #   resp.launch_criteria #=> String
    #   resp.treatments #=> Array
    #   resp.treatments[0].key #=> String
    #   resp.treatments[0].weight #=> Float
    #   resp.treatments[0].description #=> String
    #   resp.treatments[0].flag_value.enabled #=> Boolean
    #   resp.treatments[0].flag_value.attribute_values #=> Hash
    #   resp.treatments[0].flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.control.key #=> String
    #   resp.control.weight #=> Float
    #   resp.control.description #=> String
    #   resp.control.flag_value.enabled #=> Boolean
    #   resp.control.flag_value.attribute_values #=> Hash
    #   resp.control.flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.kms_key_identifier #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateExperimentDefinition AWS API Documentation
    #
    # @overload update_experiment_definition(params = {})
    # @param [Hash] params ({})
    def update_experiment_definition(params = {}, options = {})
      req = build_request(:update_experiment_definition, params)
      req.send_request(options)
    end

    # Updates a running experiment. Use this operation to increase audience
    # exposure, modify treatment assignment overrides, or update the
    # description of an active experiment run. Audience exposure can only be
    # increased, not decreased.
    #
    # @option params [required, String] :application_identifier
    #   The application ID or name.
    #
    # @option params [required, String] :experiment_definition_identifier
    #   The experiment definition ID or name.
    #
    # @option params [required, Integer] :run
    #   The run number to update.
    #
    # @option params [String] :description
    #   An updated description for the experiment run.
    #
    # @option params [Float] :exposure_percentage
    #   The new exposure percentage. This value can only be increased from the
    #   current setting.
    #
    # @option params [Types::TreatmentOverrides] :treatment_overrides
    #   The updated treatment assignment overrides that assign specific entity
    #   IDs to treatments, bypassing random assignment.
    #
    # @option params [Types::DeploymentParameters] :deployment_parameters
    #   The updated deployment parameters for the experiment run.
    #
    # @return [Types::ExperimentRun] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExperimentRun#application_id #application_id} => String
    #   * {Types::ExperimentRun#experiment_definition_id #experiment_definition_id} => String
    #   * {Types::ExperimentRun#run #run} => Integer
    #   * {Types::ExperimentRun#description #description} => String
    #   * {Types::ExperimentRun#status #status} => String
    #   * {Types::ExperimentRun#exposure_percentage #exposure_percentage} => Float
    #   * {Types::ExperimentRun#treatment_overrides #treatment_overrides} => Types::TreatmentOverrides
    #   * {Types::ExperimentRun#result #result} => Types::ExperimentRunResult
    #   * {Types::ExperimentRun#started_at #started_at} => Time
    #   * {Types::ExperimentRun#updated_at #updated_at} => Time
    #   * {Types::ExperimentRun#ended_at #ended_at} => Time
    #   * {Types::ExperimentRun#experiment_definition_snapshot #experiment_definition_snapshot} => Types::ExperimentDefinitionSnapshot
    #
    #
    # @example Example: To update an experiment run
    #
    #   # The following UpdateExperimentRun example increases the exposure percentage of a running experiment.
    #
    #   resp = client.update_experiment_run({
    #     application_identifier: "339ohji", 
    #     experiment_definition_identifier: "bsxyd7k", 
    #     exposure_percentage: 75.0, 
    #     run: 1, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     application_id: "339ohji", 
    #     experiment_definition_id: "bsxyd7k", 
    #     experiment_definition_snapshot: {
    #       application_id: "339ohji", 
    #       audience_rule: "(eq $country \"US\")", 
    #       configuration_profile_id: "ur8hx2f", 
    #       control: {
    #         flag_value: {
    #           enabled: false, 
    #         }, 
    #         key: "c", 
    #         weight: 50.0, 
    #       }, 
    #       environment_id: "54j1r29", 
    #       flag_key: "my-feature-flag", 
    #       id: "bsxyd7k", 
    #       name: "Example-Experiment-Definition", 
    #       treatments: [
    #         {
    #           flag_value: {
    #             enabled: true, 
    #           }, 
    #           key: "t1", 
    #           weight: 50.0, 
    #         }, 
    #       ], 
    #     }, 
    #     exposure_percentage: 75.0, 
    #     run: 1, 
    #     started_at: Time.parse("2026-06-16T17:57:10.046Z"), 
    #     status: "RUNNING", 
    #     updated_at: Time.parse("2026-06-16T18:01:24.769Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_experiment_run({
    #     application_identifier: "Identifier", # required
    #     experiment_definition_identifier: "Identifier", # required
    #     run: 1, # required
    #     description: "Description",
    #     exposure_percentage: 1.0,
    #     treatment_overrides: {
    #       inline: {
    #         "EntityId" => "TreatmentKey",
    #       },
    #     },
    #     deployment_parameters: {
    #       dynamic_extension_parameters: {
    #         "DynamicParameterKey" => "StringWithLengthBetween1And2048",
    #       },
    #       tags: {
    #         "TagKey" => "TagValue",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.application_id #=> String
    #   resp.experiment_definition_id #=> String
    #   resp.run #=> Integer
    #   resp.description #=> String
    #   resp.status #=> String, one of "RUNNING", "DONE"
    #   resp.exposure_percentage #=> Float
    #   resp.treatment_overrides.inline #=> Hash
    #   resp.treatment_overrides.inline["EntityId"] #=> String
    #   resp.result.executive_summary #=> String
    #   resp.result.reasons_to_launch #=> String
    #   resp.result.reasons_not_to_launch #=> String
    #   resp.started_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.experiment_definition_snapshot.application_id #=> String
    #   resp.experiment_definition_snapshot.id #=> String
    #   resp.experiment_definition_snapshot.name #=> String
    #   resp.experiment_definition_snapshot.hypothesis #=> String
    #   resp.experiment_definition_snapshot.configuration_profile_id #=> String
    #   resp.experiment_definition_snapshot.environment_id #=> String
    #   resp.experiment_definition_snapshot.flag_key #=> String
    #   resp.experiment_definition_snapshot.audience_rule #=> String
    #   resp.experiment_definition_snapshot.audience_description #=> String
    #   resp.experiment_definition_snapshot.launch_criteria #=> String
    #   resp.experiment_definition_snapshot.treatments #=> Array
    #   resp.experiment_definition_snapshot.treatments[0].key #=> String
    #   resp.experiment_definition_snapshot.treatments[0].weight #=> Float
    #   resp.experiment_definition_snapshot.treatments[0].description #=> String
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.treatments[0].flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #   resp.experiment_definition_snapshot.control.key #=> String
    #   resp.experiment_definition_snapshot.control.weight #=> Float
    #   resp.experiment_definition_snapshot.control.description #=> String
    #   resp.experiment_definition_snapshot.control.flag_value.enabled #=> Boolean
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values #=> Hash
    #   resp.experiment_definition_snapshot.control.flag_value.attribute_values["AttributeKey"] #=> <Hash,Array,String,Numeric,Boolean,IO,Set,nil>
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateExperimentRun AWS API Documentation
    #
    # @overload update_experiment_run(params = {})
    # @param [Hash] params ({})
    def update_experiment_run(params = {}, options = {})
      req = build_request(:update_experiment_run, params)
      req.send_request(options)
    end

    # Updates an AppConfig extension. For more information about extensions,
    # see [Extending workflows][1] in the *AppConfig User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html
    #
    # @option params [required, String] :extension_identifier
    #   The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    #
    # @option params [String] :description
    #   Information about the extension.
    #
    # @option params [Hash<String,Array>] :actions
    #   The actions defined in the extension.
    #
    # @option params [Hash<String,Types::Parameter>] :parameters
    #   One or more parameters for the actions called by the extension.
    #
    # @option params [Integer] :version_number
    #   The extension version number.
    #
    # @return [Types::Extension] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::Extension#id #id} => String
    #   * {Types::Extension#name #name} => String
    #   * {Types::Extension#version_number #version_number} => Integer
    #   * {Types::Extension#arn #arn} => String
    #   * {Types::Extension#description #description} => String
    #   * {Types::Extension#actions #actions} => Hash&lt;String,Array&lt;Types::Action&gt;&gt;
    #   * {Types::Extension#parameters #parameters} => Hash&lt;String,Types::Parameter&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_extension({
    #     extension_identifier: "Identifier", # required
    #     description: "Description",
    #     actions: {
    #       "PRE_CREATE_HOSTED_CONFIGURATION_VERSION" => [
    #         {
    #           name: "Name",
    #           description: "Description",
    #           uri: "Uri",
    #           role_arn: "Arn",
    #         },
    #       ],
    #     },
    #     parameters: {
    #       "ExtensionOrParameterName" => {
    #         description: "Description",
    #         required: false,
    #         dynamic: false,
    #       },
    #     },
    #     version_number: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.name #=> String
    #   resp.version_number #=> Integer
    #   resp.arn #=> String
    #   resp.description #=> String
    #   resp.actions #=> Hash
    #   resp.actions["ActionPoint"] #=> Array
    #   resp.actions["ActionPoint"][0].name #=> String
    #   resp.actions["ActionPoint"][0].description #=> String
    #   resp.actions["ActionPoint"][0].uri #=> String
    #   resp.actions["ActionPoint"][0].role_arn #=> String
    #   resp.parameters #=> Hash
    #   resp.parameters["ExtensionOrParameterName"].description #=> String
    #   resp.parameters["ExtensionOrParameterName"].required #=> Boolean
    #   resp.parameters["ExtensionOrParameterName"].dynamic #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateExtension AWS API Documentation
    #
    # @overload update_extension(params = {})
    # @param [Hash] params ({})
    def update_extension(params = {}, options = {})
      req = build_request(:update_extension, params)
      req.send_request(options)
    end

    # Updates an association. For more information about extensions and
    # associations, see [Extending workflows][1] in the *AppConfig User
    # Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html
    #
    # @option params [required, String] :extension_association_id
    #   The system-generated ID for the association.
    #
    # @option params [Hash<String,String>] :parameters
    #   The parameter names and values defined in the extension.
    #
    # @return [Types::ExtensionAssociation] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExtensionAssociation#id #id} => String
    #   * {Types::ExtensionAssociation#extension_arn #extension_arn} => String
    #   * {Types::ExtensionAssociation#resource_arn #resource_arn} => String
    #   * {Types::ExtensionAssociation#arn #arn} => String
    #   * {Types::ExtensionAssociation#parameters #parameters} => Hash&lt;String,String&gt;
    #   * {Types::ExtensionAssociation#extension_version_number #extension_version_number} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_extension_association({
    #     extension_association_id: "Id", # required
    #     parameters: {
    #       "ExtensionOrParameterName" => "StringWithLengthBetween1And2048",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.extension_arn #=> String
    #   resp.resource_arn #=> String
    #   resp.arn #=> String
    #   resp.parameters #=> Hash
    #   resp.parameters["ExtensionOrParameterName"] #=> String
    #   resp.extension_version_number #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/UpdateExtensionAssociation AWS API Documentation
    #
    # @overload update_extension_association(params = {})
    # @param [Hash] params ({})
    def update_extension_association(params = {}, options = {})
      req = build_request(:update_extension_association, params)
      req.send_request(options)
    end

    # Uses the validators in a configuration profile to validate a
    # configuration.
    #
    # @option params [required, String] :application_id
    #   The application ID.
    #
    # @option params [required, String] :configuration_profile_id
    #   The configuration profile ID.
    #
    # @option params [required, String] :configuration_version
    #   The version of the configuration to validate.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To validate a configuration
    #
    #   # The following validate-configuration example uses the validators in a configuration profile to validate a configuration.
    #
    #   resp = client.validate_configuration({
    #     application_id: "abc1234", 
    #     configuration_profile_id: "ur8hx2f", 
    #     configuration_version: "1", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.validate_configuration({
    #     application_id: "Name", # required
    #     configuration_profile_id: "LongName", # required
    #     configuration_version: "Version", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfig-2019-10-09/ValidateConfiguration AWS API Documentation
    #
    # @overload validate_configuration(params = {})
    # @param [Hash] params ({})
    def validate_configuration(params = {}, options = {})
      req = build_request(:validate_configuration, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::AppConfig')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-appconfig'
      context[:gem_version] = '1.100.0'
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
    # | waiter_name                      | params                   | :delay   | :max_attempts |
    # | -------------------------------- | ------------------------ | -------- | ------------- |
    # | deployment_complete              | {Client#get_deployment}  | 30       | 999           |
    # | environment_ready_for_deployment | {Client#get_environment} | 30       | 999           |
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
        deployment_complete: Waiters::DeploymentComplete,
        environment_ready_for_deployment: Waiters::EnvironmentReadyForDeployment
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
