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

module Aws::ECRPublic
  # An API client for ECRPublic.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::ECRPublic::Client.new(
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

    @identifier = :ecrpublic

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
    add_plugin(Aws::ECRPublic::Plugins::Endpoints)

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
    #   @option options [Aws::ECRPublic::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::ECRPublic::EndpointParameters`.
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

    # Associates a repository with another repository of a different type in
    # the same public registry, so that the Amazon ECR Public Gallery shows
    # them side by side. One repository must be `FREE` and the other must be
    # `PREMIUM`. Both repositories must already exist, and each repository
    # can have at most one associated repository.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repositories to associate. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the source repository.
    #
    # @option params [required, String] :repository_type
    #   The type of the source repository. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [required, String] :associated_repository_name
    #   The name of the repository to associate with the source repository.
    #
    # @option params [required, String] :associated_repository_type
    #   The type of the repository to associate with the source repository.
    #   This must be different from the type of the source repository. Valid
    #   values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @return [Types::AssociateRepositoriesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateRepositoriesResponse#registry_id #registry_id} => String
    #   * {Types::AssociateRepositoriesResponse#repository_name #repository_name} => String
    #   * {Types::AssociateRepositoriesResponse#repository_type #repository_type} => String
    #   * {Types::AssociateRepositoriesResponse#associated_repository_name #associated_repository_name} => String
    #   * {Types::AssociateRepositoriesResponse#associated_repository_type #associated_repository_type} => String
    #
    #
    # @example Example: To associate a free repository with a premium repository
    #
    #   # This example associates the free repository my-free-repository with the premium repository my-premium-repository in your
    #   # default registry.
    #
    #   resp = client.associate_repositories({
    #     associated_repository_name: "my-free-repository", 
    #     associated_repository_type: "FREE", 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     associated_repository_name: "my-free-repository", 
    #     associated_repository_type: "FREE", 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_repositories({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # required, accepts FREE, PREMIUM
    #     associated_repository_name: "RepositoryName", # required
    #     associated_repository_type: "FREE", # required, accepts FREE, PREMIUM
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.associated_repository_name #=> String
    #   resp.associated_repository_type #=> String, one of "FREE", "PREMIUM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/AssociateRepositories AWS API Documentation
    #
    # @overload associate_repositories(params = {})
    # @param [Hash] params ({})
    def associate_repositories(params = {}, options = {})
      req = build_request(:associate_repositories, params)
      req.send_request(options)
    end

    # Checks the availability of one or more image layers that are within a
    # repository in a public registry. When an image is pushed to a
    # repository, each image layer is checked to verify if it has been
    # uploaded before. If it has been uploaded, then the image layer is
    # skipped.
    #
    # <note markdown="1"> This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    #
    #  </note>
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID, or registry alias, associated with
    #   the public registry that contains the image layers to check. If you do
    #   not specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository that's associated with the image layers to
    #   check.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [required, Array<String>] :layer_digests
    #   The digests of the image layers to check.
    #
    # @return [Types::BatchCheckLayerAvailabilityResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchCheckLayerAvailabilityResponse#layers #layers} => Array&lt;Types::Layer&gt;
    #   * {Types::BatchCheckLayerAvailabilityResponse#failures #failures} => Array&lt;Types::LayerFailure&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_check_layer_availability({
    #     registry_id: "RegistryIdOrAlias",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     layer_digests: ["BatchedOperationLayerDigest"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.layers #=> Array
    #   resp.layers[0].layer_digest #=> String
    #   resp.layers[0].layer_availability #=> String, one of "AVAILABLE", "UNAVAILABLE"
    #   resp.layers[0].layer_size #=> Integer
    #   resp.layers[0].media_type #=> String
    #   resp.failures #=> Array
    #   resp.failures[0].layer_digest #=> String
    #   resp.failures[0].failure_code #=> String, one of "InvalidLayerDigest", "MissingLayerDigest"
    #   resp.failures[0].failure_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/BatchCheckLayerAvailability AWS API Documentation
    #
    # @overload batch_check_layer_availability(params = {})
    # @param [Hash] params ({})
    def batch_check_layer_availability(params = {}, options = {})
      req = build_request(:batch_check_layer_availability, params)
      req.send_request(options)
    end

    # Deletes a list of specified images that are within a repository in a
    # public registry. Images are specified with either an `imageTag` or
    # `imageDigest`.
    #
    # You can remove a tag from an image by specifying the image's tag in
    # your request. When you remove the last tag from an image, the image is
    # deleted from your repository.
    #
    # You can completely delete an image (and all of its tags) by specifying
    # the digest of the image in your request.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the registry that contains the image to delete. If you
    #   do not specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The repository in a public registry that contains the image to delete.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [required, Array<Types::ImageIdentifier>] :image_ids
    #   A list of image ID references that correspond to images to delete. The
    #   format of the `imageIds` reference is `imageTag=tag` or
    #   `imageDigest=digest`.
    #
    # @return [Types::BatchDeleteImageResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchDeleteImageResponse#image_ids #image_ids} => Array&lt;Types::ImageIdentifier&gt;
    #   * {Types::BatchDeleteImageResponse#failures #failures} => Array&lt;Types::ImageFailure&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_delete_image({
    #     registry_id: "RegistryIdOrAlias",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     image_ids: [ # required
    #       {
    #         image_digest: "ImageDigest",
    #         image_tag: "ImageTag",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.image_ids #=> Array
    #   resp.image_ids[0].image_digest #=> String
    #   resp.image_ids[0].image_tag #=> String
    #   resp.failures #=> Array
    #   resp.failures[0].image_id.image_digest #=> String
    #   resp.failures[0].image_id.image_tag #=> String
    #   resp.failures[0].failure_code #=> String, one of "InvalidImageDigest", "InvalidImageTag", "ImageTagDoesNotMatchDigest", "ImageNotFound", "MissingDigestAndTag", "ImageReferencedByManifestList", "KmsError", "ImageNotEligibleForDeletion"
    #   resp.failures[0].failure_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/BatchDeleteImage AWS API Documentation
    #
    # @overload batch_delete_image(params = {})
    # @param [Hash] params ({})
    def batch_delete_image(params = {}, options = {})
      req = build_request(:batch_delete_image, params)
      req.send_request(options)
    end

    # Informs Amazon ECR that the image layer upload is complete for a
    # specified public registry, repository name, and upload ID. You can
    # optionally provide a `sha256` digest of the image layer for data
    # validation purposes.
    #
    # When an image is pushed, the CompleteLayerUpload API is called once
    # for each new image layer to verify that the upload is complete.
    #
    # <note markdown="1"> This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    #
    #  </note>
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID, or registry alias, associated with
    #   the registry where layers are uploaded. If you do not specify a
    #   registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository in a public registry to associate with the
    #   image layer.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [required, String] :upload_id
    #   The upload ID from a previous `InitiateLayerUpload` operation to
    #   associate with the image layer.
    #
    # @option params [required, Array<String>] :layer_digests
    #   The `sha256` digest of the image layer.
    #
    # @return [Types::CompleteLayerUploadResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CompleteLayerUploadResponse#registry_id #registry_id} => String
    #   * {Types::CompleteLayerUploadResponse#repository_name #repository_name} => String
    #   * {Types::CompleteLayerUploadResponse#repository_type #repository_type} => String
    #   * {Types::CompleteLayerUploadResponse#upload_id #upload_id} => String
    #   * {Types::CompleteLayerUploadResponse#layer_digest #layer_digest} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.complete_layer_upload({
    #     registry_id: "RegistryIdOrAlias",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     upload_id: "UploadId", # required
    #     layer_digests: ["LayerDigest"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.upload_id #=> String
    #   resp.layer_digest #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CompleteLayerUpload AWS API Documentation
    #
    # @overload complete_layer_upload(params = {})
    # @param [Hash] params ({})
    def complete_layer_upload(params = {}, options = {})
      req = build_request(:complete_layer_upload, params)
      req.send_request(options)
    end

    # Creates a premium repository in a public registry for paid content
    # that's sold through Amazon Web Services Marketplace. Your registry
    # must be verified and have an approved custom registry alias;
    # otherwise, the request fails with `ValidationException`. The
    # repository starts in the `DRAFT` state, and you make it available with
    # `SetRepositoryState`.
    #
    # @option params [required, String] :repository_name
    #   The name to use for the premium repository. You can specify the name
    #   on its own (for example `nginx-web-app`) or prepend a namespace to
    #   group the repository into a category (for example
    #   `project-a/nginx-web-app`). You can give a premium repository the same
    #   name as a free repository in the same registry.
    #
    # @option params [Types::RepositoryCatalogDataInput] :catalog_data
    #   The details about the premium repository that are publicly visible in
    #   the Amazon ECR Public Gallery. A premium repository is listed in the
    #   Amazon ECR Public Gallery when it's `AVAILABLE` and at least one of
    #   its Amazon Web Services Marketplace products is public.
    #
    # @option params [required, Array<String>] :marketplace_products
    #   The list of Amazon Web Services Marketplace product IDs for the
    #   premium repository. You can specify from one to five product IDs. Your
    #   account must own each product, and each product must have an Amazon
    #   ECR Public Premium delivery option. You can't specify the same
    #   product ID more than once.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The metadata that you apply to the premium repository to help
    #   categorize and organize your repositories. Each tag consists of a key
    #   and an optional value. You define both of them. Tag keys can have a
    #   maximum character length of 128 characters, and tag values can have a
    #   maximum length of 256 characters.
    #
    # @return [Types::CreatePremiumRepositoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePremiumRepositoryResponse#premium_repository #premium_repository} => Types::PremiumRepository
    #   * {Types::CreatePremiumRepositoryResponse#catalog_data #catalog_data} => Types::RepositoryCatalogData
    #
    #
    # @example Example: To create a premium repository
    #
    #   # This example creates a premium repository called my-premium-repository and links it to one AWS Marketplace product. The
    #   # new repository starts in the DRAFT state.
    #
    #   resp = client.create_premium_repository({
    #     catalog_data: {
    #       architectures: [
    #         "x86-64", 
    #         "ARM 64", 
    #       ], 
    #       categories: [
    #         "BASE_IMAGES", 
    #         "SECURITY", 
    #       ], 
    #       description: "Hardened base image with premium support", 
    #       operating_systems: [
    #         "Linux", 
    #       ], 
    #     }, 
    #     marketplace_products: [
    #       "prod-ad8EXAMPLE651", 
    #     ], 
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     catalog_data: {
    #       architectures: [
    #         "x86-64", 
    #         "ARM 64", 
    #       ], 
    #       categories: [
    #         "BASE_IMAGES", 
    #         "SECURITY", 
    #       ], 
    #       description: "Hardened base image with premium support", 
    #       operating_systems: [
    #         "Linux", 
    #       ], 
    #     }, 
    #     premium_repository: {
    #       created_at: Time.parse("2026-11-03T00:00:00Z"), 
    #       marketplace_products: [
    #         "prod-ad8EXAMPLE651", 
    #       ], 
    #       registry_id: "123456789012", 
    #       repository_arn: "arn:aws:ecr-public::123456789012:premium-repository/my-premium-repository", 
    #       repository_name: "my-premium-repository", 
    #       repository_uri: "ecr-premium.aws.com/example-alias/my-premium-repository", 
    #       state: "DRAFT", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_premium_repository({
    #     repository_name: "RepositoryName", # required
    #     catalog_data: {
    #       description: "RepositoryDescription",
    #       architectures: ["Architecture"],
    #       operating_systems: ["OperatingSystem"],
    #       logo_image_blob: "data",
    #       about_text: "AboutText",
    #       usage_text: "UsageText",
    #       categories: ["BASE_IMAGES"], # accepts BASE_IMAGES, APPLICATION_RUNTIMES, DATABASES, AI_ML, NETWORKING, SECURITY, MONITORING, CI_CD_TOOLS, KUBERNETES_EXTENSIONS, WEB_SERVERS, STREAMING
    #     },
    #     marketplace_products: ["MarketplaceProductId"], # required
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.premium_repository.repository_arn #=> String
    #   resp.premium_repository.registry_id #=> String
    #   resp.premium_repository.repository_name #=> String
    #   resp.premium_repository.repository_uri #=> String
    #   resp.premium_repository.created_at #=> Time
    #   resp.premium_repository.marketplace_products #=> Array
    #   resp.premium_repository.marketplace_products[0] #=> String
    #   resp.premium_repository.associated_repositories #=> Array
    #   resp.premium_repository.associated_repositories[0].repository_name #=> String
    #   resp.premium_repository.associated_repositories[0].repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.premium_repository.state #=> String, one of "DRAFT", "AVAILABLE", "HIDDEN"
    #   resp.catalog_data.description #=> String
    #   resp.catalog_data.architectures #=> Array
    #   resp.catalog_data.architectures[0] #=> String
    #   resp.catalog_data.operating_systems #=> Array
    #   resp.catalog_data.operating_systems[0] #=> String
    #   resp.catalog_data.logo_url #=> String
    #   resp.catalog_data.about_text #=> String
    #   resp.catalog_data.usage_text #=> String
    #   resp.catalog_data.marketplace_certified #=> Boolean
    #   resp.catalog_data.categories #=> Array
    #   resp.catalog_data.categories[0] #=> String, one of "BASE_IMAGES", "APPLICATION_RUNTIMES", "DATABASES", "AI_ML", "NETWORKING", "SECURITY", "MONITORING", "CI_CD_TOOLS", "KUBERNETES_EXTENSIONS", "WEB_SERVERS", "STREAMING"
    #   resp.catalog_data.badges #=> Array
    #   resp.catalog_data.badges[0] #=> String, one of "FIPS", "STIG", "SIGNED", "SBOM", "CIS"
    #   resp.catalog_data.artifact_types #=> Array
    #   resp.catalog_data.artifact_types[0] #=> String, one of "IMAGE", "HELM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CreatePremiumRepository AWS API Documentation
    #
    # @overload create_premium_repository(params = {})
    # @param [Hash] params ({})
    def create_premium_repository(params = {}, options = {})
      req = build_request(:create_premium_repository, params)
      req.send_request(options)
    end

    # Creates a repository in a public registry. For more information, see
    # [Public repositories][1] in the *Amazon Elastic Container Registry
    # Public User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-repositories.html
    #
    # @option params [required, String] :repository_name
    #   The name to use for the repository. This appears publicly in the
    #   Amazon ECR Public Gallery. The repository name can be specified on its
    #   own (for example `nginx-web-app`) or prepended with a namespace to
    #   group the repository into a category (for example
    #   `project-a/nginx-web-app`).
    #
    # @option params [Types::RepositoryCatalogDataInput] :catalog_data
    #   The details about the repository that are publicly visible in the
    #   Amazon ECR Public Gallery.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The metadata that you apply to each repository to help categorize and
    #   organize your repositories. Each tag consists of a key and an optional
    #   value. You define both of them. Tag keys can have a maximum character
    #   length of 128 characters, and tag values can have a maximum length of
    #   256 characters.
    #
    # @return [Types::CreateRepositoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateRepositoryResponse#repository #repository} => Types::Repository
    #   * {Types::CreateRepositoryResponse#catalog_data #catalog_data} => Types::RepositoryCatalogData
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_repository({
    #     repository_name: "RepositoryName", # required
    #     catalog_data: {
    #       description: "RepositoryDescription",
    #       architectures: ["Architecture"],
    #       operating_systems: ["OperatingSystem"],
    #       logo_image_blob: "data",
    #       about_text: "AboutText",
    #       usage_text: "UsageText",
    #       categories: ["BASE_IMAGES"], # accepts BASE_IMAGES, APPLICATION_RUNTIMES, DATABASES, AI_ML, NETWORKING, SECURITY, MONITORING, CI_CD_TOOLS, KUBERNETES_EXTENSIONS, WEB_SERVERS, STREAMING
    #     },
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.repository.repository_arn #=> String
    #   resp.repository.registry_id #=> String
    #   resp.repository.repository_name #=> String
    #   resp.repository.repository_uri #=> String
    #   resp.repository.created_at #=> Time
    #   resp.repository.associated_repositories #=> Array
    #   resp.repository.associated_repositories[0].repository_name #=> String
    #   resp.repository.associated_repositories[0].repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.catalog_data.description #=> String
    #   resp.catalog_data.architectures #=> Array
    #   resp.catalog_data.architectures[0] #=> String
    #   resp.catalog_data.operating_systems #=> Array
    #   resp.catalog_data.operating_systems[0] #=> String
    #   resp.catalog_data.logo_url #=> String
    #   resp.catalog_data.about_text #=> String
    #   resp.catalog_data.usage_text #=> String
    #   resp.catalog_data.marketplace_certified #=> Boolean
    #   resp.catalog_data.categories #=> Array
    #   resp.catalog_data.categories[0] #=> String, one of "BASE_IMAGES", "APPLICATION_RUNTIMES", "DATABASES", "AI_ML", "NETWORKING", "SECURITY", "MONITORING", "CI_CD_TOOLS", "KUBERNETES_EXTENSIONS", "WEB_SERVERS", "STREAMING"
    #   resp.catalog_data.badges #=> Array
    #   resp.catalog_data.badges[0] #=> String, one of "FIPS", "STIG", "SIGNED", "SBOM", "CIS"
    #   resp.catalog_data.artifact_types #=> Array
    #   resp.catalog_data.artifact_types[0] #=> String, one of "IMAGE", "HELM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CreateRepository AWS API Documentation
    #
    # @overload create_repository(params = {})
    # @param [Hash] params ({})
    def create_repository(params = {}, options = {})
      req = build_request(:create_repository, params)
      req.send_request(options)
    end

    # Deletes a premium repository in a public registry. The repository must
    # be empty before you can delete it. While the repository is in the
    # `DRAFT` state, you can remove images with `BatchDeleteImage`; after it
    # leaves the `DRAFT` state, deprecate images with `SetImageStatus`.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repository to delete. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository to delete.
    #
    # @return [Types::DeletePremiumRepositoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeletePremiumRepositoryResponse#premium_repository #premium_repository} => Types::PremiumRepository
    #
    #
    # @example Example: To delete an empty premium repository
    #
    #   # This example deletes the empty premium repository my-premium-repository in your default registry.
    #
    #   resp = client.delete_premium_repository({
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     premium_repository: {
    #       created_at: Time.parse("2026-11-03T00:00:00Z"), 
    #       registry_id: "123456789012", 
    #       repository_arn: "arn:aws:ecr-public::123456789012:premium-repository/my-premium-repository", 
    #       repository_name: "my-premium-repository", 
    #       repository_uri: "ecr-premium.aws.com/example-alias/my-premium-repository", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_premium_repository({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.premium_repository.repository_arn #=> String
    #   resp.premium_repository.registry_id #=> String
    #   resp.premium_repository.repository_name #=> String
    #   resp.premium_repository.repository_uri #=> String
    #   resp.premium_repository.created_at #=> Time
    #   resp.premium_repository.marketplace_products #=> Array
    #   resp.premium_repository.marketplace_products[0] #=> String
    #   resp.premium_repository.associated_repositories #=> Array
    #   resp.premium_repository.associated_repositories[0].repository_name #=> String
    #   resp.premium_repository.associated_repositories[0].repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.premium_repository.state #=> String, one of "DRAFT", "AVAILABLE", "HIDDEN"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeletePremiumRepository AWS API Documentation
    #
    # @overload delete_premium_repository(params = {})
    # @param [Hash] params ({})
    def delete_premium_repository(params = {}, options = {})
      req = build_request(:delete_premium_repository, params)
      req.send_request(options)
    end

    # Deletes the repository policy that's associated with the specified
    # premium repository.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repository policy to delete. If you
    #   do not specify a registry, the default public registry is assumed. You
    #   can specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository that's associated with the
    #   repository policy to delete.
    #
    # @return [Types::DeletePremiumRepositoryPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeletePremiumRepositoryPolicyResponse#registry_id #registry_id} => String
    #   * {Types::DeletePremiumRepositoryPolicyResponse#repository_name #repository_name} => String
    #   * {Types::DeletePremiumRepositoryPolicyResponse#policy_text #policy_text} => String
    #
    #
    # @example Example: To delete the policy of a premium repository
    #
    #   # This example deletes the repository policy of the premium repository my-premium-repository. The response returns the
    #   # policy that was deleted.
    #
    #   resp = client.delete_premium_repository_policy({
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     policy_text: "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowDescribe\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::123456789012:role/ExampleRole\"},\"Action\":[\"ecr-public:DescribePremiumRepositories\"]}]}", 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_premium_repository_policy({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.policy_text #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeletePremiumRepositoryPolicy AWS API Documentation
    #
    # @overload delete_premium_repository_policy(params = {})
    # @param [Hash] params ({})
    def delete_premium_repository_policy(params = {}, options = {})
      req = build_request(:delete_premium_repository_policy, params)
      req.send_request(options)
    end

    # Deletes a repository in a public registry. If the repository contains
    # images, you must either manually delete all images in the repository
    # or use the `force` option. This option deletes all images on your
    # behalf before deleting the repository.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repository to delete. If you do not specify
    #   a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository to delete.
    #
    # @option params [Boolean] :force
    #   The force option can be used to delete a repository that contains
    #   images. If the force option is not used, the repository must be empty
    #   prior to deletion.
    #
    # @return [Types::DeleteRepositoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteRepositoryResponse#repository #repository} => Types::Repository
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_repository({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     force: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.repository.repository_arn #=> String
    #   resp.repository.registry_id #=> String
    #   resp.repository.repository_name #=> String
    #   resp.repository.repository_uri #=> String
    #   resp.repository.created_at #=> Time
    #   resp.repository.associated_repositories #=> Array
    #   resp.repository.associated_repositories[0].repository_name #=> String
    #   resp.repository.associated_repositories[0].repository_type #=> String, one of "FREE", "PREMIUM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeleteRepository AWS API Documentation
    #
    # @overload delete_repository(params = {})
    # @param [Hash] params ({})
    def delete_repository(params = {}, options = {})
      req = build_request(:delete_repository, params)
      req.send_request(options)
    end

    # Deletes the repository policy that's associated with the specified
    # repository.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repository policy to delete. If you do not
    #   specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository that's associated with the repository
    #   policy to delete.
    #
    # @return [Types::DeleteRepositoryPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteRepositoryPolicyResponse#registry_id #registry_id} => String
    #   * {Types::DeleteRepositoryPolicyResponse#repository_name #repository_name} => String
    #   * {Types::DeleteRepositoryPolicyResponse#policy_text #policy_text} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_repository_policy({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.policy_text #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeleteRepositoryPolicy AWS API Documentation
    #
    # @overload delete_repository_policy(params = {})
    # @param [Hash] params ({})
    def delete_repository_policy(params = {}, options = {})
      req = build_request(:delete_repository_policy, params)
      req.send_request(options)
    end

    # Returns the image tag details for a premium repository that you're
    # entitled to through an Amazon Web Services Marketplace purchase.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository that contains the image tags to
    #   describe.
    #
    # @option params [required, String] :registry_alias
    #   The registry alias of the publisher that owns the premium repository.
    #   The alias is the first part of the premium repository URI.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeEntitledImageTags` request where you used `maxResults` and
    #   the results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @option params [Integer] :max_results
    #   The maximum number of results that `DescribeEntitledImageTags` returns
    #   in paginated output. When you use this parameter,
    #   `DescribeEntitledImageTags` returns only `maxResults` results in a
    #   single page along with a `nextToken` response element. To see the
    #   remaining results, send another `DescribeEntitledImageTags` request
    #   with the returned `nextToken` value. You can specify a value between 1
    #   and 1000. If you don't use this parameter,
    #   `DescribeEntitledImageTags` returns up to 100 results and a
    #   `nextToken` value, if applicable.
    #
    # @return [Types::DescribeEntitledImageTagsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeEntitledImageTagsResponse#repository_name #repository_name} => String
    #   * {Types::DescribeEntitledImageTagsResponse#registry_alias #registry_alias} => String
    #   * {Types::DescribeEntitledImageTagsResponse#image_tag_details #image_tag_details} => Array&lt;Types::EntitledImageTagDetail&gt;
    #   * {Types::DescribeEntitledImageTagsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To describe the image tags in an entitled premium repository
    #
    #   # This example describes the image tags in the premium repository my-premium-repository, which you're entitled to through
    #   # an AWS Marketplace purchase.
    #
    #   resp = client.describe_entitled_image_tags({
    #     registry_alias: "example-alias", 
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     image_tag_details: [
    #       {
    #         created_at: Time.parse("2026-11-03T00:00:00Z"), 
    #         image_detail: {
    #           artifact_media_type: "application/vnd.oci.image.config.v1+json", 
    #           image_digest: "sha256:f5c12bd3e4b8b1a2a3a5d5d0e6c4b3a2f1e0d9c8b7a6f5e4d3c2b1a0f9e8d7c6", 
    #           image_manifest_media_type: "application/vnd.oci.image.manifest.v1+json", 
    #           image_pushed_at: Time.parse("2026-11-03T00:00:00Z"), 
    #           image_size_in_bytes: 31637045, 
    #           image_status: "ACTIVE", 
    #         }, 
    #         image_tag: "1.0", 
    #       }, 
    #     ], 
    #     registry_alias: "example-alias", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_entitled_image_tags({
    #     repository_name: "RepositoryName", # required
    #     registry_alias: "RegistryAliasName", # required
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.repository_name #=> String
    #   resp.registry_alias #=> String
    #   resp.image_tag_details #=> Array
    #   resp.image_tag_details[0].image_tag #=> String
    #   resp.image_tag_details[0].created_at #=> Time
    #   resp.image_tag_details[0].image_detail.image_digest #=> String
    #   resp.image_tag_details[0].image_detail.image_size_in_bytes #=> Integer
    #   resp.image_tag_details[0].image_detail.image_pushed_at #=> Time
    #   resp.image_tag_details[0].image_detail.image_manifest_media_type #=> String
    #   resp.image_tag_details[0].image_detail.artifact_media_type #=> String
    #   resp.image_tag_details[0].image_detail.image_status #=> String, one of "ACTIVE", "DEPRECATED"
    #   resp.image_tag_details[0].image_detail.scheduled_deletion_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledImageTags AWS API Documentation
    #
    # @overload describe_entitled_image_tags(params = {})
    # @param [Hash] params ({})
    def describe_entitled_image_tags(params = {}, options = {})
      req = build_request(:describe_entitled_image_tags, params)
      req.send_request(options)
    end

    # Returns metadata about the images in a premium repository that you're
    # entitled to through an Amazon Web Services Marketplace purchase.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository that contains the images to
    #   describe.
    #
    # @option params [required, String] :registry_alias
    #   The registry alias of the publisher that owns the premium repository.
    #   The alias is the first part of the premium repository URI.
    #
    # @option params [Array<Types::ImageIdentifier>] :image_ids
    #   The list of image IDs for the requested premium repository. If you
    #   specify images with `imageIds`, you can't use `maxResults` or
    #   `nextToken`.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeEntitledImages` request where you used `maxResults` and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @option params [Integer] :max_results
    #   The maximum number of results that `DescribeEntitledImages` returns in
    #   paginated output. When you use this parameter,
    #   `DescribeEntitledImages` returns only `maxResults` results in a single
    #   page along with a `nextToken` response element. To see the remaining
    #   results, send another `DescribeEntitledImages` request with the
    #   returned `nextToken` value. You can specify a value between 1 and
    #   1000. If you don't use this parameter, `DescribeEntitledImages`
    #   returns up to 100 results and a `nextToken` value, if applicable.
    #
    # @return [Types::DescribeEntitledImagesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeEntitledImagesResponse#repository_name #repository_name} => String
    #   * {Types::DescribeEntitledImagesResponse#registry_alias #registry_alias} => String
    #   * {Types::DescribeEntitledImagesResponse#image_details #image_details} => Array&lt;Types::EntitledImageDetail&gt;
    #   * {Types::DescribeEntitledImagesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To describe the images in an entitled premium repository
    #
    #   # This example describes the images in the premium repository my-premium-repository, which you're entitled to through an
    #   # AWS Marketplace purchase.
    #
    #   resp = client.describe_entitled_images({
    #     registry_alias: "example-alias", 
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     image_details: [
    #       {
    #         artifact_media_type: "application/vnd.oci.image.config.v1+json", 
    #         image_digest: "sha256:f5c12bd3e4b8b1a2a3a5d5d0e6c4b3a2f1e0d9c8b7a6f5e4d3c2b1a0f9e8d7c6", 
    #         image_manifest_media_type: "application/vnd.oci.image.manifest.v1+json", 
    #         image_pushed_at: Time.parse("2026-11-03T00:00:00Z"), 
    #         image_size_in_bytes: 31637045, 
    #         image_status: "ACTIVE", 
    #         image_tags: [
    #           "1.0", 
    #           "latest", 
    #         ], 
    #         repository_name: "my-premium-repository", 
    #       }, 
    #     ], 
    #     registry_alias: "example-alias", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_entitled_images({
    #     repository_name: "RepositoryName", # required
    #     registry_alias: "RegistryAliasName", # required
    #     image_ids: [
    #       {
    #         image_digest: "ImageDigest",
    #         image_tag: "ImageTag",
    #       },
    #     ],
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.repository_name #=> String
    #   resp.registry_alias #=> String
    #   resp.image_details #=> Array
    #   resp.image_details[0].repository_name #=> String
    #   resp.image_details[0].image_digest #=> String
    #   resp.image_details[0].image_tags #=> Array
    #   resp.image_details[0].image_tags[0] #=> String
    #   resp.image_details[0].image_size_in_bytes #=> Integer
    #   resp.image_details[0].image_pushed_at #=> Time
    #   resp.image_details[0].image_manifest_media_type #=> String
    #   resp.image_details[0].artifact_media_type #=> String
    #   resp.image_details[0].image_status #=> String, one of "ACTIVE", "DEPRECATED"
    #   resp.image_details[0].scheduled_deletion_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledImages AWS API Documentation
    #
    # @overload describe_entitled_images(params = {})
    # @param [Hash] params ({})
    def describe_entitled_images(params = {}, options = {})
      req = build_request(:describe_entitled_images, params)
      req.send_request(options)
    end

    # Returns the premium repositories that you're entitled to through your
    # active Amazon Web Services Marketplace purchases. Amazon ECR looks up
    # your purchases by calling the Amazon Web Services Marketplace
    # `SearchAgreements` operation on your behalf, so you need permission
    # for the `aws-marketplace:SearchAgreements` action in addition to
    # `ecr-public:DescribeEntitledRepositories`.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeEntitledRepositories` request. Pagination continues from the
    #   end of the previous results. A `nextToken` is valid only for the
    #   account that received it. If the request fails with
    #   `InvalidParameterException` because the token no longer matches, start
    #   again without a `nextToken`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @option params [Integer] :max_results
    #   The maximum number of results that `DescribeEntitledRepositories`
    #   returns in paginated output. You can specify a value between 1 and
    #   1000. If you don't use this parameter, `DescribeEntitledRepositories`
    #   returns up to 100 results. A page can contain fewer than `maxResults`
    #   results, or none, and still return a `nextToken`. Keep sending
    #   requests until `nextToken` is `null`.
    #
    # @return [Types::DescribeEntitledRepositoriesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeEntitledRepositoriesResponse#repositories #repositories} => Array&lt;Types::EntitledRepository&gt;
    #   * {Types::DescribeEntitledRepositoriesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the premium repositories you're entitled to
    #
    #   # This example lists the premium repositories that you're entitled to through active AWS Marketplace purchases.
    #
    #   resp = client.describe_entitled_repositories({
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     repositories: [
    #       {
    #         entitled_via_product_id: "prod-ad8EXAMPLE651", 
    #         registry_alias: "example-alias", 
    #         registry_display_name: "Example Publisher", 
    #         repository_arn: "arn:aws:ecr-public:::entitled-repository/example-alias/my-premium-repository", 
    #         repository_name: "my-premium-repository", 
    #         repository_uri: "ecr-premium.aws.com/example-alias/my-premium-repository", 
    #         state: "AVAILABLE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_entitled_repositories({
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.repositories #=> Array
    #   resp.repositories[0].registry_alias #=> String
    #   resp.repositories[0].repository_name #=> String
    #   resp.repositories[0].repository_arn #=> String
    #   resp.repositories[0].repository_uri #=> String
    #   resp.repositories[0].state #=> String, one of "DRAFT", "AVAILABLE", "HIDDEN"
    #   resp.repositories[0].entitled_via_product_id #=> String
    #   resp.repositories[0].registry_display_name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledRepositories AWS API Documentation
    #
    # @overload describe_entitled_repositories(params = {})
    # @param [Hash] params ({})
    def describe_entitled_repositories(params = {}, options = {})
      req = build_request(:describe_entitled_repositories, params)
      req.send_request(options)
    end

    # Returns the scan status and vulnerability findings for an image in a
    # premium repository. Images in premium repositories are scanned
    # automatically when they're pushed, and are rescanned as new
    # vulnerabilities are published. Image scanning isn't currently
    # supported for free repositories.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repository where the image is. If you do
    #   not specify a registry, the default public registry is assumed. You
    #   can specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The repository that contains the image to describe scan findings for.
    #
    # @option params [String] :repository_type
    #   The type of the repository. Currently, image scanning is supported
    #   only for premium repositories, so you must specify `PREMIUM`. If you
    #   don't specify a type, Amazon ECR uses `FREE`, and the request fails
    #   with `ValidationException`.
    #
    # @option params [required, Types::ImageIdentifier] :image_id
    #   The image ID of the image to describe scan findings for.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeImageScanFindings` request where you used `maxResults` and
    #   the results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @option params [Integer] :max_results
    #   The maximum number of results that `DescribeImageScanFindings` returns
    #   in paginated output. When you use this parameter,
    #   `DescribeImageScanFindings` returns only `maxResults` results in a
    #   single page along with a `nextToken` response element. To see the
    #   remaining results, send another `DescribeImageScanFindings` request
    #   with the returned `nextToken` value. You can specify a value between 1
    #   and 100. If you don't use this parameter, `DescribeImageScanFindings`
    #   returns up to 100 results and a `nextToken` value, if applicable.
    #
    # @return [Types::DescribeImageScanFindingsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeImageScanFindingsResponse#registry_id #registry_id} => String
    #   * {Types::DescribeImageScanFindingsResponse#repository_name #repository_name} => String
    #   * {Types::DescribeImageScanFindingsResponse#image_id #image_id} => Types::ImageIdentifier
    #   * {Types::DescribeImageScanFindingsResponse#image_scan_status #image_scan_status} => Types::ImageScanStatus
    #   * {Types::DescribeImageScanFindingsResponse#image_scan_findings #image_scan_findings} => Types::ImageScanFindings
    #   * {Types::DescribeImageScanFindingsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To describe the scan findings for an image in a premium repository
    #
    #   # This example describes the vulnerability scan findings for an image in the premium repository my-premium-repository.
    #
    #   resp = client.describe_image_scan_findings({
    #     image_id: {
    #       image_digest: "sha256:f5c12bd3e4b8b1a2a3a5d5d0e6c4b3a2f1e0d9c8b7a6f5e4d3c2b1a0f9e8d7c6", 
    #     }, 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     image_id: {
    #       image_digest: "sha256:f5c12bd3e4b8b1a2a3a5d5d0e6c4b3a2f1e0d9c8b7a6f5e4d3c2b1a0f9e8d7c6", 
    #     }, 
    #     image_scan_findings: {
    #       finding_severity_counts: {
    #         "HIGH" => 1, 
    #       }, 
    #       findings: [
    #         {
    #           type: "PACKAGE_VULNERABILITY", 
    #           aws_account_id: "123456789012", 
    #           description: "An example vulnerability in the openssl package.", 
    #           exploit_available: "NO", 
    #           finding_id: "EXAMPLE1234567890abcdef", 
    #           first_observed_at: Time.parse("2026-11-04T00:00:00Z"), 
    #           fix_available: "YES", 
    #           last_observed_at: Time.parse("2026-11-04T00:00:00Z"), 
    #           package_vulnerability_details: {
    #             source: "NVD", 
    #             vendor_severity: "HIGH", 
    #             vulnerability_id: "CVE-2026-12345", 
    #             vulnerable_packages: [
    #               {
    #                 version: "3.0.1", 
    #                 name: "openssl", 
    #                 arch: "x86_64", 
    #                 fixed_in_version: "3.0.2", 
    #                 package_manager: "OS", 
    #               }, 
    #             ], 
    #           }, 
    #           remediation: {
    #             recommendation: {
    #               text: "Upgrade openssl to version 3.0.2 or later.", 
    #             }, 
    #           }, 
    #           score: 7.5, 
    #           severity: "HIGH", 
    #           status: "ACTIVE", 
    #           title: "CVE-2026-12345 - openssl", 
    #           updated_at: Time.parse("2026-11-04T00:00:00Z"), 
    #         }, 
    #       ], 
    #       image_scan_completed_at: Time.parse("2026-11-04T00:00:00Z"), 
    #       vulnerability_source_updated_at: Time.parse("2026-11-04T00:00:00Z"), 
    #     }, 
    #     image_scan_status: {
    #       description: "Continuous scan is selected for image.", 
    #       status: "ACTIVE", 
    #     }, 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_image_scan_findings({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     image_id: { # required
    #       image_digest: "ImageDigest",
    #       image_tag: "ImageTag",
    #     },
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.image_id.image_digest #=> String
    #   resp.image_id.image_tag #=> String
    #   resp.image_scan_status.status #=> String, one of "FAILED", "UNSUPPORTED_IMAGE", "ACTIVE", "COMPLETE", "PENDING", "SCAN_ELIGIBILITY_EXPIRED", "FINDINGS_UNAVAILABLE"
    #   resp.image_scan_status.description #=> String
    #   resp.image_scan_findings.image_scan_completed_at #=> Time
    #   resp.image_scan_findings.vulnerability_source_updated_at #=> Time
    #   resp.image_scan_findings.finding_severity_counts #=> Hash
    #   resp.image_scan_findings.finding_severity_counts["FindingSeverity"] #=> Integer
    #   resp.image_scan_findings.findings #=> Array
    #   resp.image_scan_findings.findings[0].aws_account_id #=> String
    #   resp.image_scan_findings.findings[0].finding_id #=> String
    #   resp.image_scan_findings.findings[0].description #=> String
    #   resp.image_scan_findings.findings[0].first_observed_at #=> Time
    #   resp.image_scan_findings.findings[0].last_observed_at #=> Time
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.cvss #=> Array
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.cvss[0].base_score #=> Float
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.cvss[0].scoring_vector #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.cvss[0].source #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.cvss[0].version #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.reference_urls #=> Array
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.reference_urls[0] #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.related_vulnerabilities #=> Array
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.related_vulnerabilities[0] #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.source #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.source_url #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vendor_created_at #=> Time
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vendor_severity #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vendor_updated_at #=> Time
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerability_id #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages #=> Array
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].arch #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].epoch #=> Integer
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].file_path #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].name #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].package_manager #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].release #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].source_layer_hash #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].version #=> String
    #   resp.image_scan_findings.findings[0].package_vulnerability_details.vulnerable_packages[0].fixed_in_version #=> String
    #   resp.image_scan_findings.findings[0].remediation.recommendation.url #=> String
    #   resp.image_scan_findings.findings[0].remediation.recommendation.text #=> String
    #   resp.image_scan_findings.findings[0].resources #=> Array
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.architecture #=> String
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.author #=> String
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.image_hash #=> String
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.image_tags #=> Array
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.image_tags[0] #=> String
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.platform #=> String
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.pushed_at #=> Time
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.registry #=> String
    #   resp.image_scan_findings.findings[0].resources[0].details.container_image.repository_name #=> String
    #   resp.image_scan_findings.findings[0].resources[0].type #=> String
    #   resp.image_scan_findings.findings[0].score #=> Float
    #   resp.image_scan_findings.findings[0].score_details.cvss.adjustments #=> Array
    #   resp.image_scan_findings.findings[0].score_details.cvss.adjustments[0].metric #=> String
    #   resp.image_scan_findings.findings[0].score_details.cvss.adjustments[0].reason #=> String
    #   resp.image_scan_findings.findings[0].score_details.cvss.score #=> Float
    #   resp.image_scan_findings.findings[0].score_details.cvss.score_source #=> String
    #   resp.image_scan_findings.findings[0].score_details.cvss.scoring_vector #=> String
    #   resp.image_scan_findings.findings[0].score_details.cvss.version #=> String
    #   resp.image_scan_findings.findings[0].severity #=> String
    #   resp.image_scan_findings.findings[0].status #=> String
    #   resp.image_scan_findings.findings[0].title #=> String
    #   resp.image_scan_findings.findings[0].type #=> String
    #   resp.image_scan_findings.findings[0].updated_at #=> Time
    #   resp.image_scan_findings.findings[0].fix_available #=> String
    #   resp.image_scan_findings.findings[0].exploit_available #=> String
    #   resp.next_token #=> String
    #
    #
    # The following waiters are defined for this operation (see {Client#wait_until} for detailed usage):
    #
    #   * image_scan_complete
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImageScanFindings AWS API Documentation
    #
    # @overload describe_image_scan_findings(params = {})
    # @param [Hash] params ({})
    def describe_image_scan_findings(params = {}, options = {})
      req = build_request(:describe_image_scan_findings, params)
      req.send_request(options)
    end

    # Returns the image tag details for a repository in a public registry.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repository where images are described. If
    #   you do not specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository that contains the image tag details to
    #   describe.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeImageTags` request where `maxResults` was used and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #   If you specify images with `imageIds`, you can't use this option.
    #
    # @option params [Integer] :max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeImageTags` in paginated output. When this parameter is used,
    #   `DescribeImageTags` only returns `maxResults` results in a single page
    #   along with a `nextToken` response element. You can see the remaining
    #   results of the initial request by sending another `DescribeImageTags`
    #   request with the returned `nextToken` value. This value can be between
    #   1 and 1000. If this parameter isn't used, then `DescribeImageTags`
    #   returns up to 100 results and a `nextToken` value, if applicable. If
    #   you specify images with `imageIds`, you can't use this option.
    #
    # @return [Types::DescribeImageTagsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeImageTagsResponse#image_tag_details #image_tag_details} => Array&lt;Types::ImageTagDetail&gt;
    #   * {Types::DescribeImageTagsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_image_tags({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.image_tag_details #=> Array
    #   resp.image_tag_details[0].image_tag #=> String
    #   resp.image_tag_details[0].created_at #=> Time
    #   resp.image_tag_details[0].image_detail.image_digest #=> String
    #   resp.image_tag_details[0].image_detail.image_size_in_bytes #=> Integer
    #   resp.image_tag_details[0].image_detail.image_pushed_at #=> Time
    #   resp.image_tag_details[0].image_detail.image_manifest_media_type #=> String
    #   resp.image_tag_details[0].image_detail.artifact_media_type #=> String
    #   resp.image_tag_details[0].image_detail.image_status #=> String, one of "ACTIVE", "DEPRECATED"
    #   resp.image_tag_details[0].image_detail.scheduled_deletion_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImageTags AWS API Documentation
    #
    # @overload describe_image_tags(params = {})
    # @param [Hash] params ({})
    def describe_image_tags(params = {}, options = {})
      req = build_request(:describe_image_tags, params)
      req.send_request(options)
    end

    # Returns metadata that's related to the images in a repository in a
    # public registry.
    #
    # <note markdown="1"> Beginning with Docker version 1.9, the Docker client compresses image
    # layers before pushing them to a V2 Docker registry. The output of the
    # `docker images` command shows the uncompressed image size. Therefore,
    # it might return a larger image size than the image sizes that are
    # returned by `DescribeImages`.
    #
    #  </note>
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repository where images are described. If
    #   you do not specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The repository that contains the images to describe.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [Array<Types::ImageIdentifier>] :image_ids
    #   The list of image IDs for the requested repository.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeImages` request where `maxResults` was used and the results
    #   exceeded the value of that parameter. Pagination continues from the
    #   end of the previous results that returned the `nextToken` value. If
    #   there are no more results to return, this value is `null`. If you
    #   specify images with `imageIds`, you can't use this option.
    #
    # @option params [Integer] :max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeImages` in paginated output. When this parameter is used,
    #   `DescribeImages` only returns `maxResults` results in a single page
    #   along with a `nextToken` response element. You can see the remaining
    #   results of the initial request by sending another `DescribeImages`
    #   request with the returned `nextToken` value. This value can be between
    #   1 and 1000. If this parameter isn't used, then `DescribeImages`
    #   returns up to 100 results and a `nextToken` value, if applicable. If
    #   you specify images with `imageIds`, you can't use this option.
    #
    # @return [Types::DescribeImagesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeImagesResponse#image_details #image_details} => Array&lt;Types::ImageDetail&gt;
    #   * {Types::DescribeImagesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_images({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     image_ids: [
    #       {
    #         image_digest: "ImageDigest",
    #         image_tag: "ImageTag",
    #       },
    #     ],
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.image_details #=> Array
    #   resp.image_details[0].registry_id #=> String
    #   resp.image_details[0].repository_name #=> String
    #   resp.image_details[0].repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.image_details[0].image_digest #=> String
    #   resp.image_details[0].image_tags #=> Array
    #   resp.image_details[0].image_tags[0] #=> String
    #   resp.image_details[0].image_size_in_bytes #=> Integer
    #   resp.image_details[0].image_pushed_at #=> Time
    #   resp.image_details[0].image_manifest_media_type #=> String
    #   resp.image_details[0].artifact_media_type #=> String
    #   resp.image_details[0].subject_manifest_digest #=> String
    #   resp.image_details[0].image_status #=> String, one of "ACTIVE", "DEPRECATED"
    #   resp.image_details[0].scheduled_deletion_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImages AWS API Documentation
    #
    # @overload describe_images(params = {})
    # @param [Hash] params ({})
    def describe_images(params = {}, options = {})
      req = build_request(:describe_images, params)
      req.send_request(options)
    end

    # Describes the premium repositories in a public registry, including
    # their Amazon Web Services Marketplace products, associated
    # repositories, and state. Repositories in the `DRAFT`, `AVAILABLE`, and
    # `HIDDEN` states are returned.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repositories to describe. If you do
    #   not specify a registry, the default public registry is assumed. You
    #   can specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #
    # @option params [Array<String>] :repository_names
    #   The names of the premium repositories to describe. If this parameter
    #   isn't specified, all premium repositories in the registry are
    #   described. If you specify repository names, you can't use
    #   `maxResults` or `nextToken`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results that `DescribePremiumRepositories`
    #   returns in paginated output. When you use this parameter,
    #   `DescribePremiumRepositories` returns only `maxResults` results in a
    #   single page along with a `nextToken` response element. To see the
    #   remaining results, send another `DescribePremiumRepositories` request
    #   with the returned `nextToken` value. You can specify a value between 1
    #   and 1000. If you don't use this parameter,
    #   `DescribePremiumRepositories` returns up to 100 results and a
    #   `nextToken` value, if applicable.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribePremiumRepositories` request where you used `maxResults` and
    #   the results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @return [Types::DescribePremiumRepositoriesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribePremiumRepositoriesResponse#repositories #repositories} => Array&lt;Types::PremiumRepository&gt;
    #   * {Types::DescribePremiumRepositoriesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To describe the premium repositories in a registry
    #
    #   # This example describes all of the premium repositories in your default registry.
    #
    #   resp = client.describe_premium_repositories({
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     repositories: [
    #       {
    #         associated_repositories: [
    #           {
    #             repository_name: "my-free-repository", 
    #             repository_type: "FREE", 
    #           }, 
    #         ], 
    #         created_at: Time.parse("2026-11-03T00:00:00Z"), 
    #         marketplace_products: [
    #           "prod-ad8EXAMPLE651", 
    #           "prod-9f2EXAMPLE108", 
    #         ], 
    #         registry_id: "123456789012", 
    #         repository_arn: "arn:aws:ecr-public::123456789012:premium-repository/my-premium-repository", 
    #         repository_name: "my-premium-repository", 
    #         repository_uri: "ecr-premium.aws.com/example-alias/my-premium-repository", 
    #         state: "AVAILABLE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_premium_repositories({
    #     registry_id: "RegistryId",
    #     repository_names: ["RepositoryName"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.repositories #=> Array
    #   resp.repositories[0].repository_arn #=> String
    #   resp.repositories[0].registry_id #=> String
    #   resp.repositories[0].repository_name #=> String
    #   resp.repositories[0].repository_uri #=> String
    #   resp.repositories[0].created_at #=> Time
    #   resp.repositories[0].marketplace_products #=> Array
    #   resp.repositories[0].marketplace_products[0] #=> String
    #   resp.repositories[0].associated_repositories #=> Array
    #   resp.repositories[0].associated_repositories[0].repository_name #=> String
    #   resp.repositories[0].associated_repositories[0].repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.repositories[0].state #=> String, one of "DRAFT", "AVAILABLE", "HIDDEN"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribePremiumRepositories AWS API Documentation
    #
    # @overload describe_premium_repositories(params = {})
    # @param [Hash] params ({})
    def describe_premium_repositories(params = {}, options = {})
      req = build_request(:describe_premium_repositories, params)
      req.send_request(options)
    end

    # Returns details for a public registry.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeRegistries` request where `maxResults` was used and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @option params [Integer] :max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeRegistries` in paginated output. When this parameter is used,
    #   `DescribeRegistries` only returns `maxResults` results in a single
    #   page along with a `nextToken` response element. The remaining results
    #   of the initial request can be seen by sending another
    #   `DescribeRegistries` request with the returned `nextToken` value. This
    #   value can be between 1 and 1000. If this parameter isn't used, then
    #   `DescribeRegistries` returns up to 100 results and a `nextToken`
    #   value, if applicable.
    #
    # @return [Types::DescribeRegistriesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeRegistriesResponse#registries #registries} => Array&lt;Types::Registry&gt;
    #   * {Types::DescribeRegistriesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_registries({
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.registries #=> Array
    #   resp.registries[0].registry_id #=> String
    #   resp.registries[0].registry_arn #=> String
    #   resp.registries[0].registry_uri #=> String
    #   resp.registries[0].verified #=> Boolean
    #   resp.registries[0].aliases #=> Array
    #   resp.registries[0].aliases[0].name #=> String
    #   resp.registries[0].aliases[0].status #=> String, one of "ACTIVE", "PENDING", "REJECTED"
    #   resp.registries[0].aliases[0].primary_registry_alias #=> Boolean
    #   resp.registries[0].aliases[0].default_registry_alias #=> Boolean
    #   resp.registries[0].premium_status #=> String, one of "ENABLED", "DISABLED"
    #   resp.registries[0].premium_registry_uri #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeRegistries AWS API Documentation
    #
    # @overload describe_registries(params = {})
    # @param [Hash] params ({})
    def describe_registries(params = {}, options = {})
      req = build_request(:describe_registries, params)
      req.send_request(options)
    end

    # Describes repositories that are in a public registry.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry that contains the repositories to be described. If you do not
    #   specify a registry, the default public registry is assumed.
    #
    # @option params [Array<String>] :repository_names
    #   A list of repositories to describe. If this parameter is omitted, then
    #   all repositories in a registry are described.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeRepositories` request where `maxResults` was used and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #   If you specify repositories with `repositoryNames`, you can't use
    #   this option.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @option params [Integer] :max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeRepositories` in paginated output. When this parameter is
    #   used, `DescribeRepositories` only returns `maxResults` results in a
    #   single page along with a `nextToken` response element. You can see the
    #   remaining results of the initial request by sending another
    #   `DescribeRepositories` request with the returned `nextToken` value.
    #   This value can be between 1 and 1000. If this parameter isn't used,
    #   then `DescribeRepositories` returns up to 100 results and a
    #   `nextToken` value, if applicable. If you specify repositories with
    #   `repositoryNames`, you can't use this option.
    #
    # @return [Types::DescribeRepositoriesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeRepositoriesResponse#repositories #repositories} => Array&lt;Types::Repository&gt;
    #   * {Types::DescribeRepositoriesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_repositories({
    #     registry_id: "RegistryId",
    #     repository_names: ["RepositoryName"],
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.repositories #=> Array
    #   resp.repositories[0].repository_arn #=> String
    #   resp.repositories[0].registry_id #=> String
    #   resp.repositories[0].repository_name #=> String
    #   resp.repositories[0].repository_uri #=> String
    #   resp.repositories[0].created_at #=> Time
    #   resp.repositories[0].associated_repositories #=> Array
    #   resp.repositories[0].associated_repositories[0].repository_name #=> String
    #   resp.repositories[0].associated_repositories[0].repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeRepositories AWS API Documentation
    #
    # @overload describe_repositories(params = {})
    # @param [Hash] params ({})
    def describe_repositories(params = {}, options = {})
      req = build_request(:describe_repositories, params)
      req.send_request(options)
    end

    # Removes the association between two repositories in a public registry.
    # One repository must be `FREE` and the other must be `PREMIUM`.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repositories to disassociate. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the source repository.
    #
    # @option params [required, String] :repository_type
    #   The type of the source repository. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [required, String] :associated_repository_name
    #   The name of the repository to disassociate from the source repository.
    #
    # @option params [required, String] :associated_repository_type
    #   The type of the repository to disassociate from the source repository.
    #   Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @return [Types::DisassociateRepositoriesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateRepositoriesResponse#registry_id #registry_id} => String
    #   * {Types::DisassociateRepositoriesResponse#repository_name #repository_name} => String
    #   * {Types::DisassociateRepositoriesResponse#repository_type #repository_type} => String
    #   * {Types::DisassociateRepositoriesResponse#associated_repository_name #associated_repository_name} => String
    #   * {Types::DisassociateRepositoriesResponse#associated_repository_type #associated_repository_type} => String
    #
    #
    # @example Example: To disassociate a free repository from a premium repository
    #
    #   # This example removes the association between the premium repository my-premium-repository and the free repository
    #   # my-free-repository.
    #
    #   resp = client.disassociate_repositories({
    #     associated_repository_name: "my-free-repository", 
    #     associated_repository_type: "FREE", 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     associated_repository_name: "my-free-repository", 
    #     associated_repository_type: "FREE", 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_repositories({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # required, accepts FREE, PREMIUM
    #     associated_repository_name: "RepositoryName", # required
    #     associated_repository_type: "FREE", # required, accepts FREE, PREMIUM
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.associated_repository_name #=> String
    #   resp.associated_repository_type #=> String, one of "FREE", "PREMIUM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DisassociateRepositories AWS API Documentation
    #
    # @overload disassociate_repositories(params = {})
    # @param [Hash] params ({})
    def disassociate_repositories(params = {}, options = {})
      req = build_request(:disassociate_repositories, params)
      req.send_request(options)
    end

    # Retrieves an authorization token. An authorization token represents
    # your IAM authentication credentials. You can use it to access any
    # Amazon ECR registry that your IAM principal has access to. The
    # authorization token is valid for 12 hours. This API requires the
    # `ecr-public:GetAuthorizationToken` and `sts:GetServiceBearerToken`
    # permissions.
    #
    # @return [Types::GetAuthorizationTokenResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAuthorizationTokenResponse#authorization_data #authorization_data} => Types::AuthorizationData
    #
    # @example Response structure
    #
    #   resp.authorization_data.authorization_token #=> String
    #   resp.authorization_data.expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetAuthorizationToken AWS API Documentation
    #
    # @overload get_authorization_token(params = {})
    # @param [Hash] params ({})
    def get_authorization_token(params = {}, options = {})
      req = build_request(:get_authorization_token, params)
      req.send_request(options)
    end

    # Returns a URL that you can use to download a publisher report as a
    # compressed CSV file. You can download only reports for your own
    # account. Use `ListPublisherReports` to get the report IDs.
    #
    # @option params [required, String] :report_id
    #   The ID of the publisher report to download.
    #
    # @return [Types::GetDownloadUrlForPublisherReportResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDownloadUrlForPublisherReportResponse#report_id #report_id} => String
    #   * {Types::GetDownloadUrlForPublisherReportResponse#download_url #download_url} => String
    #
    #
    # @example Example: To get a download URL for a publisher report
    #
    #   # This example returns a URL that you can use to download a publisher report.
    #
    #   resp = client.get_download_url_for_publisher_report({
    #     report_id: "k3x9q0m2v7b1n8z4c6w5ta", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     download_url: "https://example-bucket.s3.us-east-1.amazonaws.com/123456789012/reports/SUMMARY/MONTHLY/2026-10-01/k3x9q0m2v7b1n8z4c6w5ta.csv.gz?X-Amz-Expires=3600&X-Amz-Signature=EXAMPLE", 
    #     report_id: "k3x9q0m2v7b1n8z4c6w5ta", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_download_url_for_publisher_report({
    #     report_id: "PublisherReportId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.report_id #=> String
    #   resp.download_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetDownloadUrlForPublisherReport AWS API Documentation
    #
    # @overload get_download_url_for_publisher_report(params = {})
    # @param [Hash] params ({})
    def get_download_url_for_publisher_report(params = {}, options = {})
      req = build_request(:get_download_url_for_publisher_report, params)
      req.send_request(options)
    end

    # Retrieves the catalog data that's associated with a premium
    # repository.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repository. If you do not specify a
    #   registry, the default public registry is assumed. You can specify only
    #   your own account ID. Cross-account access through a repository policy
    #   isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository to retrieve the catalog data for.
    #
    # @return [Types::GetPremiumRepositoryCatalogDataResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPremiumRepositoryCatalogDataResponse#registry_id #registry_id} => String
    #   * {Types::GetPremiumRepositoryCatalogDataResponse#repository_name #repository_name} => String
    #   * {Types::GetPremiumRepositoryCatalogDataResponse#catalog_data #catalog_data} => Types::RepositoryCatalogData
    #
    #
    # @example Example: To get the catalog data for a premium repository
    #
    #   # This example gets the catalog data for the premium repository my-premium-repository.
    #
    #   resp = client.get_premium_repository_catalog_data({
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     catalog_data: {
    #       architectures: [
    #         "x86-64", 
    #         "ARM 64", 
    #       ], 
    #       categories: [
    #         "BASE_IMAGES", 
    #         "SECURITY", 
    #       ], 
    #       description: "Hardened base image with premium support", 
    #       operating_systems: [
    #         "Linux", 
    #       ], 
    #     }, 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_premium_repository_catalog_data({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.catalog_data.description #=> String
    #   resp.catalog_data.architectures #=> Array
    #   resp.catalog_data.architectures[0] #=> String
    #   resp.catalog_data.operating_systems #=> Array
    #   resp.catalog_data.operating_systems[0] #=> String
    #   resp.catalog_data.logo_url #=> String
    #   resp.catalog_data.about_text #=> String
    #   resp.catalog_data.usage_text #=> String
    #   resp.catalog_data.marketplace_certified #=> Boolean
    #   resp.catalog_data.categories #=> Array
    #   resp.catalog_data.categories[0] #=> String, one of "BASE_IMAGES", "APPLICATION_RUNTIMES", "DATABASES", "AI_ML", "NETWORKING", "SECURITY", "MONITORING", "CI_CD_TOOLS", "KUBERNETES_EXTENSIONS", "WEB_SERVERS", "STREAMING"
    #   resp.catalog_data.badges #=> Array
    #   resp.catalog_data.badges[0] #=> String, one of "FIPS", "STIG", "SIGNED", "SBOM", "CIS"
    #   resp.catalog_data.artifact_types #=> Array
    #   resp.catalog_data.artifact_types[0] #=> String, one of "IMAGE", "HELM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetPremiumRepositoryCatalogData AWS API Documentation
    #
    # @overload get_premium_repository_catalog_data(params = {})
    # @param [Hash] params ({})
    def get_premium_repository_catalog_data(params = {}, options = {})
      req = build_request(:get_premium_repository_catalog_data, params)
      req.send_request(options)
    end

    # Retrieves the repository policy for the specified premium repository.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repository. If you do not specify a
    #   registry, the default public registry is assumed. You can specify only
    #   your own account ID. Cross-account access through a repository policy
    #   isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository with the policy to retrieve.
    #
    # @return [Types::GetPremiumRepositoryPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPremiumRepositoryPolicyResponse#registry_id #registry_id} => String
    #   * {Types::GetPremiumRepositoryPolicyResponse#repository_name #repository_name} => String
    #   * {Types::GetPremiumRepositoryPolicyResponse#policy_text #policy_text} => String
    #
    #
    # @example Example: To get the policy of a premium repository
    #
    #   # This example gets the repository policy of the premium repository my-premium-repository.
    #
    #   resp = client.get_premium_repository_policy({
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     policy_text: "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowDescribe\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::123456789012:role/ExampleRole\"},\"Action\":[\"ecr-public:DescribePremiumRepositories\"]}]}", 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_premium_repository_policy({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.policy_text #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetPremiumRepositoryPolicy AWS API Documentation
    #
    # @overload get_premium_repository_policy(params = {})
    # @param [Hash] params ({})
    def get_premium_repository_policy(params = {}, options = {})
      req = build_request(:get_premium_repository_policy, params)
      req.send_request(options)
    end

    # Retrieves catalog metadata for a public registry.
    #
    # @return [Types::GetRegistryCatalogDataResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRegistryCatalogDataResponse#registry_catalog_data #registry_catalog_data} => Types::RegistryCatalogData
    #
    # @example Response structure
    #
    #   resp.registry_catalog_data.display_name #=> String
    #   resp.registry_catalog_data.description #=> String
    #   resp.registry_catalog_data.logo_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRegistryCatalogData AWS API Documentation
    #
    # @overload get_registry_catalog_data(params = {})
    # @param [Hash] params ({})
    def get_registry_catalog_data(params = {}, options = {})
      req = build_request(:get_registry_catalog_data, params)
      req.send_request(options)
    end

    # Retrieve catalog metadata for a repository in a public registry. This
    # metadata is displayed publicly in the Amazon ECR Public Gallery.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry that contains the repositories to be described. If you do not
    #   specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository to retrieve the catalog metadata for.
    #
    # @return [Types::GetRepositoryCatalogDataResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRepositoryCatalogDataResponse#catalog_data #catalog_data} => Types::RepositoryCatalogData
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_repository_catalog_data({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog_data.description #=> String
    #   resp.catalog_data.architectures #=> Array
    #   resp.catalog_data.architectures[0] #=> String
    #   resp.catalog_data.operating_systems #=> Array
    #   resp.catalog_data.operating_systems[0] #=> String
    #   resp.catalog_data.logo_url #=> String
    #   resp.catalog_data.about_text #=> String
    #   resp.catalog_data.usage_text #=> String
    #   resp.catalog_data.marketplace_certified #=> Boolean
    #   resp.catalog_data.categories #=> Array
    #   resp.catalog_data.categories[0] #=> String, one of "BASE_IMAGES", "APPLICATION_RUNTIMES", "DATABASES", "AI_ML", "NETWORKING", "SECURITY", "MONITORING", "CI_CD_TOOLS", "KUBERNETES_EXTENSIONS", "WEB_SERVERS", "STREAMING"
    #   resp.catalog_data.badges #=> Array
    #   resp.catalog_data.badges[0] #=> String, one of "FIPS", "STIG", "SIGNED", "SBOM", "CIS"
    #   resp.catalog_data.artifact_types #=> Array
    #   resp.catalog_data.artifact_types[0] #=> String, one of "IMAGE", "HELM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRepositoryCatalogData AWS API Documentation
    #
    # @overload get_repository_catalog_data(params = {})
    # @param [Hash] params ({})
    def get_repository_catalog_data(params = {}, options = {})
      req = build_request(:get_repository_catalog_data, params)
      req.send_request(options)
    end

    # Retrieves the repository policy for the specified repository.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repository. If you do not specify a
    #   registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository with the policy to retrieve.
    #
    # @return [Types::GetRepositoryPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRepositoryPolicyResponse#registry_id #registry_id} => String
    #   * {Types::GetRepositoryPolicyResponse#repository_name #repository_name} => String
    #   * {Types::GetRepositoryPolicyResponse#policy_text #policy_text} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_repository_policy({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.policy_text #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRepositoryPolicy AWS API Documentation
    #
    # @overload get_repository_policy(params = {})
    # @param [Hash] params ({})
    def get_repository_policy(params = {}, options = {})
      req = build_request(:get_repository_policy, params)
      req.send_request(options)
    end

    # Notifies Amazon ECR that you intend to upload an image layer.
    #
    # When an image is pushed, the InitiateLayerUpload API is called once
    # for each image layer that hasn't already been uploaded. Whether an
    # image layer uploads is determined by the BatchCheckLayerAvailability
    # API action.
    #
    # <note markdown="1"> This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    #
    #  </note>
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the registry to which you intend to upload layers. If
    #   you do not specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository that you want to upload layers to.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @return [Types::InitiateLayerUploadResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::InitiateLayerUploadResponse#upload_id #upload_id} => String
    #   * {Types::InitiateLayerUploadResponse#part_size #part_size} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.initiate_layer_upload({
    #     registry_id: "RegistryIdOrAlias",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #   })
    #
    # @example Response structure
    #
    #   resp.upload_id #=> String
    #   resp.part_size #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/InitiateLayerUpload AWS API Documentation
    #
    # @overload initiate_layer_upload(params = {})
    # @param [Hash] params ({})
    def initiate_layer_upload(params = {}, options = {})
      req = build_request(:initiate_layer_upload, params)
      req.send_request(options)
    end

    # Lists the publisher reports for your public registry that were created
    # in the last 365 days. Each report is a compressed CSV file. Reports
    # include images in your premium repositories and in free repositories
    # that are associated with a premium repository.
    #
    # @option params [String] :report_type
    #   The type of report to list. If you don't specify a type, reports of
    #   all types are listed. Valid values:
    #
    #   * `SUMMARY`: The number of pulls and version checks for each image.
    #
    #   * `TRENDS`: The same counts for each image, broken down by the
    #     country, cloud provider, client, domain and company of the puller.
    #
    # @option params [String] :granularity
    #   The time period that each report covers. If you don't specify a
    #   granularity, reports of all granularities are listed. Valid values:
    #
    #   * `WEEKLY`: Each report covers one week, from Monday to Sunday.
    #
    #   * `MONTHLY`: Each report covers one calendar month.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results that `ListPublisherReports` returns in
    #   paginated output. When you use this parameter, `ListPublisherReports`
    #   returns only `maxResults` results in a single page along with a
    #   `nextToken` response element. To see the remaining results, send
    #   another `ListPublisherReports` request with the returned `nextToken`
    #   value. You can specify a value between 1 and 1000. If you don't use
    #   this parameter, `ListPublisherReports` returns up to 100 results and a
    #   `nextToken` value, if applicable. A page can contain fewer than
    #   `maxResults` reports, so use `nextToken` to check for more.
    #
    # @option params [String] :next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `ListPublisherReports` request. Pagination continues from the end of
    #   the previous results. You must specify the same `reportType` and
    #   `granularity` values as the request that returned the token;
    #   otherwise, the request fails with `InvalidParameterException`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only used
    #   to retrieve the next items in a list and not for other programmatic
    #   purposes.
    #
    #    </note>
    #
    # @return [Types::ListPublisherReportsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPublisherReportsResponse#reports #reports} => Array&lt;Types::PublisherReport&gt;
    #   * {Types::ListPublisherReportsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the monthly summary reports for a registry
    #
    #   # This example lists the monthly summary publisher reports that are available for your public registry.
    #
    #   resp = client.list_publisher_reports({
    #     granularity: "MONTHLY", 
    #     report_type: "SUMMARY", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     reports: [
    #       {
    #         created_at: Time.parse("2026-11-01T00:00:00Z"), 
    #         granularity: "MONTHLY", 
    #         period: {
    #           end_date: "2026-10-31", 
    #           start_date: "2026-10-01", 
    #         }, 
    #         report_id: "k3x9q0m2v7b1n8z4c6w5ta", 
    #         report_type: "SUMMARY", 
    #         size_in_bytes: 20480, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_publisher_reports({
    #     report_type: "SUMMARY", # accepts SUMMARY, TRENDS
    #     granularity: "WEEKLY", # accepts WEEKLY, MONTHLY
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.reports #=> Array
    #   resp.reports[0].report_id #=> String
    #   resp.reports[0].report_type #=> String, one of "SUMMARY", "TRENDS"
    #   resp.reports[0].granularity #=> String, one of "WEEKLY", "MONTHLY"
    #   resp.reports[0].period.start_date #=> String
    #   resp.reports[0].period.end_date #=> String
    #   resp.reports[0].size_in_bytes #=> Integer
    #   resp.reports[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ListPublisherReports AWS API Documentation
    #
    # @overload list_publisher_reports(params = {})
    # @param [Hash] params ({})
    def list_publisher_reports(params = {}, options = {})
      req = build_request(:list_publisher_reports, params)
      req.send_request(options)
    end

    # List the tags for an Amazon ECR Public resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) that identifies the resource to list
    #   the tags for. Currently, the supported resource is an Amazon ECR
    #   Public repository.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Array&lt;Types::Tag&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "Arn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Array
    #   resp.tags[0].key #=> String
    #   resp.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Creates or updates the image manifest and tags that are associated
    # with an image.
    #
    # When an image is pushed and all new image layers have been uploaded,
    # the PutImage API is called once to create or update the image manifest
    # and the tags that are associated with the image.
    #
    # <note markdown="1"> This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    #
    #  </note>
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the public registry that contains the repository where
    #   the image is put. If you do not specify a registry, the default public
    #   registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository where the image is put.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [required, String] :image_manifest
    #   The image manifest that corresponds to the image to be uploaded.
    #
    # @option params [String] :image_manifest_media_type
    #   The media type of the image manifest. If you push an image manifest
    #   that doesn't contain the `mediaType` field, you must specify the
    #   `imageManifestMediaType` in the request.
    #
    # @option params [String] :image_tag
    #   The tag to associate with the image. This parameter is optional.
    #
    # @option params [String] :image_digest
    #   The image digest of the image manifest that corresponds to the image.
    #
    # @return [Types::PutImageResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutImageResponse#image #image} => Types::Image
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_image({
    #     registry_id: "RegistryIdOrAlias",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     image_manifest: "ImageManifest", # required
    #     image_manifest_media_type: "MediaType",
    #     image_tag: "ImageTag",
    #     image_digest: "ImageDigest",
    #   })
    #
    # @example Response structure
    #
    #   resp.image.registry_id #=> String
    #   resp.image.repository_name #=> String
    #   resp.image.repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.image.image_id.image_digest #=> String
    #   resp.image.image_id.image_tag #=> String
    #   resp.image.image_manifest #=> String
    #   resp.image.image_manifest_media_type #=> String
    #   resp.image.subject_manifest_digest #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutImage AWS API Documentation
    #
    # @overload put_image(params = {})
    # @param [Hash] params ({})
    def put_image(params = {}, options = {})
      req = build_request(:put_image, params)
      req.send_request(options)
    end

    # Updates the catalog data for a premium repository. Fields that you
    # include replace the stored values, and fields that you leave out
    # aren't changed. A premium repository is listed in the Amazon ECR
    # Public Gallery when it's `AVAILABLE` and at least one of its Amazon
    # Web Services Marketplace products is public.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repository. If you do not specify a
    #   registry, the default public registry is assumed. You can specify only
    #   your own account ID. Cross-account access through a repository policy
    #   isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository to create or update the catalog
    #   data for.
    #
    # @option params [required, Types::RepositoryCatalogDataInput] :catalog_data
    #   An object that contains the catalog data to update for the premium
    #   repository. Fields that you leave out aren't changed. To remove the
    #   logo, specify an empty `logoImageBlob`.
    #
    # @return [Types::PutPremiumRepositoryCatalogDataResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutPremiumRepositoryCatalogDataResponse#registry_id #registry_id} => String
    #   * {Types::PutPremiumRepositoryCatalogDataResponse#repository_name #repository_name} => String
    #   * {Types::PutPremiumRepositoryCatalogDataResponse#catalog_data #catalog_data} => Types::RepositoryCatalogData
    #
    #
    # @example Example: To set the catalog data for a premium repository
    #
    #   # This example sets the catalog data for the premium repository my-premium-repository. The new catalog data replaces the
    #   # existing catalog data.
    #
    #   resp = client.put_premium_repository_catalog_data({
    #     catalog_data: {
    #       architectures: [
    #         "x86-64", 
    #         "ARM 64", 
    #       ], 
    #       categories: [
    #         "BASE_IMAGES", 
    #         "SECURITY", 
    #       ], 
    #       description: "Hardened base image with premium support", 
    #       operating_systems: [
    #         "Linux", 
    #       ], 
    #     }, 
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     catalog_data: {
    #       architectures: [
    #         "x86-64", 
    #         "ARM 64", 
    #       ], 
    #       categories: [
    #         "BASE_IMAGES", 
    #         "SECURITY", 
    #       ], 
    #       description: "Hardened base image with premium support", 
    #       operating_systems: [
    #         "Linux", 
    #       ], 
    #     }, 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_premium_repository_catalog_data({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     catalog_data: { # required
    #       description: "RepositoryDescription",
    #       architectures: ["Architecture"],
    #       operating_systems: ["OperatingSystem"],
    #       logo_image_blob: "data",
    #       about_text: "AboutText",
    #       usage_text: "UsageText",
    #       categories: ["BASE_IMAGES"], # accepts BASE_IMAGES, APPLICATION_RUNTIMES, DATABASES, AI_ML, NETWORKING, SECURITY, MONITORING, CI_CD_TOOLS, KUBERNETES_EXTENSIONS, WEB_SERVERS, STREAMING
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.catalog_data.description #=> String
    #   resp.catalog_data.architectures #=> Array
    #   resp.catalog_data.architectures[0] #=> String
    #   resp.catalog_data.operating_systems #=> Array
    #   resp.catalog_data.operating_systems[0] #=> String
    #   resp.catalog_data.logo_url #=> String
    #   resp.catalog_data.about_text #=> String
    #   resp.catalog_data.usage_text #=> String
    #   resp.catalog_data.marketplace_certified #=> Boolean
    #   resp.catalog_data.categories #=> Array
    #   resp.catalog_data.categories[0] #=> String, one of "BASE_IMAGES", "APPLICATION_RUNTIMES", "DATABASES", "AI_ML", "NETWORKING", "SECURITY", "MONITORING", "CI_CD_TOOLS", "KUBERNETES_EXTENSIONS", "WEB_SERVERS", "STREAMING"
    #   resp.catalog_data.badges #=> Array
    #   resp.catalog_data.badges[0] #=> String, one of "FIPS", "STIG", "SIGNED", "SBOM", "CIS"
    #   resp.catalog_data.artifact_types #=> Array
    #   resp.catalog_data.artifact_types[0] #=> String, one of "IMAGE", "HELM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutPremiumRepositoryCatalogData AWS API Documentation
    #
    # @overload put_premium_repository_catalog_data(params = {})
    # @param [Hash] params ({})
    def put_premium_repository_catalog_data(params = {}, options = {})
      req = build_request(:put_premium_repository_catalog_data, params)
      req.send_request(options)
    end

    # Replaces the list of Amazon Web Services Marketplace products for a
    # premium repository. You must specify the full list of products, from
    # one to five. To add a product, include it with the existing products.
    #
    # You can remove a product only while the repository is in the `DRAFT`
    # state. After the repository leaves the `DRAFT` state, you can only add
    # products. A request that leaves out an existing product fails with
    # `InvalidParameterException`.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repository. If you do not specify a
    #   registry, the default public registry is assumed. You can specify only
    #   your own account ID. Cross-account access through a repository policy
    #   isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository to set the products for.
    #
    # @option params [required, Array<String>] :marketplace_products
    #   The full list of Amazon Web Services Marketplace product IDs for the
    #   premium repository. This list replaces the existing list. You can
    #   specify from one to five product IDs. Your account must own each
    #   product, and each product must have an Amazon ECR Public Premium
    #   delivery option. You can't specify the same product ID more than
    #   once.
    #
    # @return [Types::PutPremiumRepositoryProductsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutPremiumRepositoryProductsResponse#registry_id #registry_id} => String
    #   * {Types::PutPremiumRepositoryProductsResponse#repository_name #repository_name} => String
    #   * {Types::PutPremiumRepositoryProductsResponse#marketplace_products #marketplace_products} => Array&lt;String&gt;
    #
    #
    # @example Example: To add a product to a premium repository
    #
    #   # This example adds the AWS Marketplace product prod-9f2EXAMPLE108 to the premium repository my-premium-repository. You
    #   # must provide the full list of products, so the request also includes the existing product prod-ad8EXAMPLE651.
    #
    #   resp = client.put_premium_repository_products({
    #     marketplace_products: [
    #       "prod-ad8EXAMPLE651", 
    #       "prod-9f2EXAMPLE108", 
    #     ], 
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     marketplace_products: [
    #       "prod-ad8EXAMPLE651", 
    #       "prod-9f2EXAMPLE108", 
    #     ], 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_premium_repository_products({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     marketplace_products: ["MarketplaceProductId"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.marketplace_products #=> Array
    #   resp.marketplace_products[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutPremiumRepositoryProducts AWS API Documentation
    #
    # @overload put_premium_repository_products(params = {})
    # @param [Hash] params ({})
    def put_premium_repository_products(params = {}, options = {})
      req = build_request(:put_premium_repository_products, params)
      req.send_request(options)
    end

    # Create or update the catalog data for a public registry.
    #
    # @option params [String] :display_name
    #   The display name for a public registry. The display name is shown as
    #   the repository author in the Amazon ECR Public Gallery.
    #
    #   <note markdown="1"> The registry display name is only publicly visible in the Amazon ECR
    #   Public Gallery for verified accounts.
    #
    #    </note>
    #
    # @option params [String] :description
    #   A description of the public registry. This description is shown in the
    #   Amazon ECR Public Gallery.
    #
    # @option params [String, StringIO, File] :logo_image_blob
    #   The base64-encoded logo image for the public registry. This logo is
    #   shown in the Amazon ECR Public Gallery.
    #
    # @return [Types::PutRegistryCatalogDataResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutRegistryCatalogDataResponse#registry_catalog_data #registry_catalog_data} => Types::RegistryCatalogData
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_registry_catalog_data({
    #     display_name: "RegistryDisplayName",
    #     description: "RegistryDescription",
    #     logo_image_blob: "data",
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_catalog_data.display_name #=> String
    #   resp.registry_catalog_data.description #=> String
    #   resp.registry_catalog_data.logo_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutRegistryCatalogData AWS API Documentation
    #
    # @overload put_registry_catalog_data(params = {})
    # @param [Hash] params ({})
    def put_registry_catalog_data(params = {}, options = {})
      req = build_request(:put_registry_catalog_data, params)
      req.send_request(options)
    end

    # Creates or updates the catalog data for a repository in a public
    # registry.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry the repository is in. If you do not specify a registry, the
    #   default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository to create or update the catalog data for.
    #
    # @option params [required, Types::RepositoryCatalogDataInput] :catalog_data
    #   An object containing the catalog data for a repository. This data is
    #   publicly visible in the Amazon ECR Public Gallery.
    #
    # @return [Types::PutRepositoryCatalogDataResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutRepositoryCatalogDataResponse#catalog_data #catalog_data} => Types::RepositoryCatalogData
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_repository_catalog_data({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     catalog_data: { # required
    #       description: "RepositoryDescription",
    #       architectures: ["Architecture"],
    #       operating_systems: ["OperatingSystem"],
    #       logo_image_blob: "data",
    #       about_text: "AboutText",
    #       usage_text: "UsageText",
    #       categories: ["BASE_IMAGES"], # accepts BASE_IMAGES, APPLICATION_RUNTIMES, DATABASES, AI_ML, NETWORKING, SECURITY, MONITORING, CI_CD_TOOLS, KUBERNETES_EXTENSIONS, WEB_SERVERS, STREAMING
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog_data.description #=> String
    #   resp.catalog_data.architectures #=> Array
    #   resp.catalog_data.architectures[0] #=> String
    #   resp.catalog_data.operating_systems #=> Array
    #   resp.catalog_data.operating_systems[0] #=> String
    #   resp.catalog_data.logo_url #=> String
    #   resp.catalog_data.about_text #=> String
    #   resp.catalog_data.usage_text #=> String
    #   resp.catalog_data.marketplace_certified #=> Boolean
    #   resp.catalog_data.categories #=> Array
    #   resp.catalog_data.categories[0] #=> String, one of "BASE_IMAGES", "APPLICATION_RUNTIMES", "DATABASES", "AI_ML", "NETWORKING", "SECURITY", "MONITORING", "CI_CD_TOOLS", "KUBERNETES_EXTENSIONS", "WEB_SERVERS", "STREAMING"
    #   resp.catalog_data.badges #=> Array
    #   resp.catalog_data.badges[0] #=> String, one of "FIPS", "STIG", "SIGNED", "SBOM", "CIS"
    #   resp.catalog_data.artifact_types #=> Array
    #   resp.catalog_data.artifact_types[0] #=> String, one of "IMAGE", "HELM"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutRepositoryCatalogData AWS API Documentation
    #
    # @overload put_repository_catalog_data(params = {})
    # @param [Hash] params ({})
    def put_repository_catalog_data(params = {}, options = {})
      req = build_request(:put_repository_catalog_data, params)
      req.send_request(options)
    end

    # Sets the status of an image in a premium repository to `ACTIVE` or
    # `DEPRECATED`. When you deprecate an image, Amazon ECR deletes it after
    # the deprecation period ends. You can't use this operation while the
    # repository is in the `DRAFT` state.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the image. If you do not specify a registry,
    #   the default public registry is assumed. You can specify only your own
    #   account ID. Cross-account access through a repository policy isn't
    #   supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository that contains the image.
    #
    # @option params [required, String] :repository_type
    #   The type of the repository. You can set the image status only in a
    #   `PREMIUM` repository.
    #
    # @option params [required, Types::ImageIdentifier] :image_id
    #   The image ID of the image to set the status for. If you specify a tag,
    #   the tag is resolved to the digest of the image that it currently
    #   points to, and the status is set on that image.
    #
    # @option params [required, String] :status
    #   The status to set on the image. Valid values:
    #
    #   * `ACTIVE`: Cancels a pending deletion. You can do this only before
    #     the scheduled deletion time.
    #
    #   * `DEPRECATED`: Schedules the image for deletion after the deprecation
    #     period.
    #
    #   After the scheduled deletion time, you can't change the status of the
    #   image.
    #
    #   If the image is part of a manifest list, Amazon ECR requires that a
    #   manifest list is deleted before the images that it references. To
    #   deprecate an image that a manifest list references, deprecate the
    #   manifest list first, with a scheduled deletion time before the
    #   image's. You can't set a manifest list to `ACTIVE` while it
    #   references deprecated images. Requests that break these rules fail
    #   with `ValidationException`.
    #
    # @option params [Integer] :deprecation_period_days
    #   The number of days that Amazon ECR waits before it deletes the
    #   deprecated image. You can specify a value between 90 and 365. This
    #   parameter is required when you set `status` to `DEPRECATED`. Don't
    #   specify it when you set `status` to `ACTIVE`.
    #
    # @return [Types::SetImageStatusResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SetImageStatusResponse#repository_name #repository_name} => String
    #   * {Types::SetImageStatusResponse#repository_type #repository_type} => String
    #   * {Types::SetImageStatusResponse#image_id #image_id} => Types::ImageIdentifier
    #   * {Types::SetImageStatusResponse#status #status} => String
    #   * {Types::SetImageStatusResponse#scheduled_deletion_at #scheduled_deletion_at} => Time
    #
    #
    # @example Example: To deprecate an image in a premium repository
    #
    #   # This example deprecates an image in the premium repository my-premium-repository with a 90-day deprecation period.
    #   # Amazon ECR deletes the image within 24 hours after the scheduled deletion time.
    #
    #   resp = client.set_image_status({
    #     deprecation_period_days: 90, 
    #     image_id: {
    #       image_digest: "sha256:f5c12bd3e4b8b1a2a3a5d5d0e6c4b3a2f1e0d9c8b7a6f5e4d3c2b1a0f9e8d7c6", 
    #     }, 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #     status: "DEPRECATED", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     image_id: {
    #       image_digest: "sha256:f5c12bd3e4b8b1a2a3a5d5d0e6c4b3a2f1e0d9c8b7a6f5e4d3c2b1a0f9e8d7c6", 
    #     }, 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #     scheduled_deletion_at: Time.parse("2027-02-01T17:42:10Z"), 
    #     status: "DEPRECATED", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.set_image_status({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # required, accepts FREE, PREMIUM
    #     image_id: { # required
    #       image_digest: "ImageDigest",
    #       image_tag: "ImageTag",
    #     },
    #     status: "ACTIVE", # required, accepts ACTIVE, DEPRECATED
    #     deprecation_period_days: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.repository_name #=> String
    #   resp.repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.image_id.image_digest #=> String
    #   resp.image_id.image_tag #=> String
    #   resp.status #=> String, one of "ACTIVE", "DEPRECATED"
    #   resp.scheduled_deletion_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetImageStatus AWS API Documentation
    #
    # @overload set_image_status(params = {})
    # @param [Hash] params ({})
    def set_image_status(params = {}, options = {})
      req = build_request(:set_image_status, params)
      req.send_request(options)
    end

    # Applies a repository policy to the specified premium repository to
    # control access permissions. For more information, see [Amazon ECR
    # repository policies][1] in the *Amazon Elastic Container Registry
    # Public User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the premium repository. If you do not specify a
    #   registry, the default public registry is assumed. You can specify only
    #   your own account ID. Cross-account access through a repository policy
    #   isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the premium repository to receive the policy.
    #
    # @option params [required, String] :policy_text
    #   The JSON repository policy text to apply to the premium repository.
    #   For more information, see [Amazon ECR repository policies][1] in the
    #   *Amazon Elastic Container Registry Public User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html
    #
    # @option params [Boolean] :force
    #   If the policy that you want to set on a premium repository policy
    #   would prevent you from setting another policy in the future, you must
    #   force the `SetPremiumRepositoryPolicy` operation. This prevents
    #   accidental premium repository lockouts.
    #
    # @return [Types::SetPremiumRepositoryPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SetPremiumRepositoryPolicyResponse#registry_id #registry_id} => String
    #   * {Types::SetPremiumRepositoryPolicyResponse#repository_name #repository_name} => String
    #   * {Types::SetPremiumRepositoryPolicyResponse#policy_text #policy_text} => String
    #
    #
    # @example Example: To set the policy of a premium repository
    #
    #   # This example sets a repository policy on the premium repository my-premium-repository.
    #
    #   resp = client.set_premium_repository_policy({
    #     policy_text: "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowDescribe\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::123456789012:role/ExampleRole\"},\"Action\":[\"ecr-public:DescribePremiumRepositories\"]}]}", 
    #     repository_name: "my-premium-repository", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     policy_text: "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowDescribe\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::123456789012:role/ExampleRole\"},\"Action\":[\"ecr-public:DescribePremiumRepositories\"]}]}", 
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.set_premium_repository_policy({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     policy_text: "RepositoryPolicyText", # required
    #     force: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.policy_text #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetPremiumRepositoryPolicy AWS API Documentation
    #
    # @overload set_premium_repository_policy(params = {})
    # @param [Hash] params ({})
    def set_premium_repository_policy(params = {}, options = {})
      req = build_request(:set_premium_repository_policy, params)
      req.send_request(options)
    end

    # Applies a repository policy to the specified public repository to
    # control access permissions. For more information, see [Amazon ECR
    # repository policies][1] in the *Amazon Elastic Container Registry
    # Public User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry that contains the repository. If you do not specify a
    #   registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository to receive the policy.
    #
    # @option params [required, String] :policy_text
    #   The JSON repository policy text to apply to the repository. For more
    #   information, see [Amazon ECR repository policies][1] in the *Amazon
    #   Elastic Container Registry Public User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html
    #
    # @option params [Boolean] :force
    #   If the policy that you want to set on a repository policy would
    #   prevent you from setting another policy in the future, you must force
    #   the `SetRepositoryPolicy` operation. This prevents accidental
    #   repository lockouts.
    #
    # @return [Types::SetRepositoryPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SetRepositoryPolicyResponse#registry_id #registry_id} => String
    #   * {Types::SetRepositoryPolicyResponse#repository_name #repository_name} => String
    #   * {Types::SetRepositoryPolicyResponse#policy_text #policy_text} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.set_repository_policy({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     policy_text: "RepositoryPolicyText", # required
    #     force: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.policy_text #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetRepositoryPolicy AWS API Documentation
    #
    # @overload set_repository_policy(params = {})
    # @param [Hash] params ({})
    def set_repository_policy(params = {}, options = {})
      req = build_request(:set_repository_policy, params)
      req.send_request(options)
    end

    # Sets the state of a premium repository. Use the state to control
    # whether the repository is shown in the Amazon ECR Public Gallery. A
    # premium repository is listed in the Amazon ECR Public Gallery when
    # it's `AVAILABLE` and at least one of its Amazon Web Services
    # Marketplace products is public.
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID that's associated with the public
    #   registry that contains the repository. If you do not specify a
    #   registry, the default public registry is assumed. You can specify only
    #   your own account ID. Cross-account access through a repository policy
    #   isn't supported for this operation.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository to set the state for.
    #
    # @option params [required, String] :repository_type
    #   The type of the repository. Currently, you can set the state only for
    #   a `PREMIUM` repository. `FREE` isn't supported, and the request fails
    #   with `InvalidParameterException`.
    #
    # @option params [required, String] :state
    #   The state to set on the repository. Valid values:
    #
    #   * `AVAILABLE`: Entitled buyers can pull from the repository, and it's
    #     listed in the Amazon ECR Public Gallery when at least one of its
    #     Amazon Web Services Marketplace products is public.
    #
    #   * `HIDDEN`: The repository isn't listed in the Amazon ECR Public
    #     Gallery. Buyers with an active entitlement can still pull from it.
    #
    #   A repository can move from `DRAFT` to `AVAILABLE`, and between
    #   `AVAILABLE` and `HIDDEN`. It can't return to `DRAFT`. Other changes
    #   fail with `InvalidParameterException`. If you specify the current
    #   state, the request succeeds and nothing changes.
    #
    # @return [Types::SetRepositoryStateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SetRepositoryStateResponse#registry_id #registry_id} => String
    #   * {Types::SetRepositoryStateResponse#repository_name #repository_name} => String
    #   * {Types::SetRepositoryStateResponse#repository_type #repository_type} => String
    #   * {Types::SetRepositoryStateResponse#state #state} => String
    #
    #
    # @example Example: To make a premium repository available
    #
    #   # This example moves the premium repository my-premium-repository from the DRAFT state to the AVAILABLE state.
    #
    #   resp = client.set_repository_state({
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #     state: "AVAILABLE", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     registry_id: "123456789012", 
    #     repository_name: "my-premium-repository", 
    #     repository_type: "PREMIUM", 
    #     state: "AVAILABLE", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.set_repository_state({
    #     registry_id: "RegistryId",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # required, accepts FREE, PREMIUM
    #     state: "DRAFT", # required, accepts DRAFT, AVAILABLE, HIDDEN
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.state #=> String, one of "DRAFT", "AVAILABLE", "HIDDEN"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetRepositoryState AWS API Documentation
    #
    # @overload set_repository_state(params = {})
    # @param [Hash] params ({})
    def set_repository_state(params = {}, options = {})
      req = build_request(:set_repository_state, params)
      req.send_request(options)
    end

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource aren't specified in the
    # request parameters, they aren't changed. When a resource is deleted,
    # the tags associated with that resource are also deleted.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to add tags to.
    #   Currently, the supported resource is an Amazon ECR Public repository.
    #
    # @option params [required, Array<Types::Tag>] :tags
    #   The tags to add to the resource. A tag is an array of key-value pairs.
    #   Tag keys can have a maximum character length of 128 characters, and
    #   tag values can have a maximum length of 256 characters.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "Arn", # required
    #     tags: [ # required
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Deletes specified tags from a resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to delete tags from.
    #   Currently, the supported resource is an Amazon ECR Public repository.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to be removed.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "Arn", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Uploads an image layer part to Amazon ECR.
    #
    # When an image is pushed, each new image layer is uploaded in parts.
    # The maximum size of each image layer part can be 20971520 bytes (about
    # 20MB). The UploadLayerPart API is called once for each new image layer
    # part.
    #
    # <note markdown="1"> This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    #
    #  </note>
    #
    # @option params [String] :registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the registry that you're uploading layer parts to. If
    #   you do not specify a registry, the default public registry is assumed.
    #
    # @option params [required, String] :repository_name
    #   The name of the repository that you're uploading layer parts to.
    #
    # @option params [String] :repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #
    # @option params [required, String] :upload_id
    #   The upload ID from a previous `InitiateLayerUpload` operation to
    #   associate with the layer part upload.
    #
    # @option params [required, Integer] :part_first_byte
    #   The position of the first byte of the layer part witin the overall
    #   image layer.
    #
    # @option params [required, Integer] :part_last_byte
    #   The position of the last byte of the layer part within the overall
    #   image layer.
    #
    # @option params [required, String, StringIO, File] :layer_part_blob
    #   The base64-encoded layer part payload.
    #
    # @return [Types::UploadLayerPartResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UploadLayerPartResponse#registry_id #registry_id} => String
    #   * {Types::UploadLayerPartResponse#repository_name #repository_name} => String
    #   * {Types::UploadLayerPartResponse#repository_type #repository_type} => String
    #   * {Types::UploadLayerPartResponse#upload_id #upload_id} => String
    #   * {Types::UploadLayerPartResponse#last_byte_received #last_byte_received} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.upload_layer_part({
    #     registry_id: "RegistryIdOrAlias",
    #     repository_name: "RepositoryName", # required
    #     repository_type: "FREE", # accepts FREE, PREMIUM
    #     upload_id: "UploadId", # required
    #     part_first_byte: 1, # required
    #     part_last_byte: 1, # required
    #     layer_part_blob: "data", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.registry_id #=> String
    #   resp.repository_name #=> String
    #   resp.repository_type #=> String, one of "FREE", "PREMIUM"
    #   resp.upload_id #=> String
    #   resp.last_byte_received #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UploadLayerPart AWS API Documentation
    #
    # @overload upload_layer_part(params = {})
    # @param [Hash] params ({})
    def upload_layer_part(params = {}, options = {})
      req = build_request(:upload_layer_part, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::ECRPublic')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-ecrpublic'
      context[:gem_version] = '1.83.0'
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
    # | waiter_name         | params                                | :delay   | :max_attempts |
    # | ------------------- | ------------------------------------- | -------- | ------------- |
    # | image_scan_complete | {Client#describe_image_scan_findings} | 10       | 30            |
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
        image_scan_complete: Waiters::ImageScanComplete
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
