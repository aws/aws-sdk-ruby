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

module Aws::BackupExternal
  # An API client for BackupExternal.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::BackupExternal::Client.new(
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

    @identifier = :backupexternal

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
    add_plugin(Aws::BackupExternal::Plugins::Endpoints)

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
    #   @option options [Aws::BackupExternal::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::BackupExternal::EndpointParameters`.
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

    # Associates a disk with the specified appliance node for data or
    # metadata storage.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [required, String] :node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #
    # @option params [required, String] :disk_identifier
    #   The identifier of the disk attached to the appliance node.
    #
    # @option params [required, String] :disk_type
    #   The type of storage provided by the disk.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_disk({
    #     appliance_arn: "ApplianceArn", # required
    #     node_arn: "NodeArn", # required
    #     disk_identifier: "String", # required
    #     disk_type: "DATA", # required, accepts DATA, METADATA
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/AssociateDisk AWS API Documentation
    #
    # @overload associate_disk(params = {})
    # @param [Hash] params ({})
    def associate_disk(params = {}, options = {})
      req = build_request(:associate_disk, params)
      req.send_request(options)
    end

    # Creates an appliance with the specified network configuration and
    # returns its activation information.
    #
    # @option params [required, String] :appliance_name
    #   The name of the appliance.
    #
    # @option params [required, String] :environment_type
    #   The environment in which the appliance runs.
    #
    # @option params [required, String] :appliance_iam_role_arn
    #   The Amazon Resource Name (ARN) of the AWS Identity and Access
    #   Management (IAM) role used by the appliance.
    #
    # @option params [required, Integer] :node_fault_tolerance
    #   The number of node failures that the appliance can tolerate.
    #
    # @option params [required, Types::ApplianceNetworkConfigurationForCreate] :network_configuration
    #   The network configuration of the appliance.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the request is idempotent.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to associate with the appliance.
    #
    # @return [Types::CreateApplianceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateApplianceOutput#appliance_arn #appliance_arn} => String
    #   * {Types::CreateApplianceOutput#created_at #created_at} => Time
    #   * {Types::CreateApplianceOutput#image #image} => String
    #   * {Types::CreateApplianceOutput#aws_ova_image_root_certificate_download_url #aws_ova_image_root_certificate_download_url} => String
    #   * {Types::CreateApplianceOutput#activation_token #activation_token} => String
    #   * {Types::CreateApplianceOutput#activation_token_expires_at #activation_token_expires_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_appliance({
    #     appliance_name: "String", # required
    #     environment_type: "EC2", # required, accepts EC2, VMWARE
    #     appliance_iam_role_arn: "RoleArn", # required
    #     node_fault_tolerance: 1, # required
    #     network_configuration: { # required
    #       subnet_gateway: "String", # required
    #       subnet_mask: "String", # required
    #       dns_servers: ["String"], # required
    #       ntp_servers: ["String"], # required
    #       domain_name: "String",
    #       search_domains: ["String"],
    #     },
    #     client_token: "ClientToken",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.appliance_arn #=> String
    #   resp.created_at #=> Time
    #   resp.image #=> String
    #   resp.aws_ova_image_root_certificate_download_url #=> String
    #   resp.activation_token #=> String
    #   resp.activation_token_expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/CreateAppliance AWS API Documentation
    #
    # @overload create_appliance(params = {})
    # @param [Hash] params ({})
    def create_appliance(params = {}, options = {})
      req = build_request(:create_appliance, params)
      req.send_request(options)
    end

    # Creates a resource provider on the specified appliance with
    # configuration for the provider and its resource targets.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the request is idempotent.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :name
    #   The name of the resource provider.
    #
    # @option params [required, Types::ResourceProviderConfiguration] :provider_configuration
    #   The configuration of the resource provider.
    #
    # @option params [required, String] :provider_type
    #   The type of resource provider.
    #
    # @option params [String] :secret_configuration_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret used
    #   to access the resource provider.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to associate with the resource provider.
    #
    # @option params [required, Types::ResourceTargetConfigurations] :target_configuration
    #   The default backup configurations for the resource provider's
    #   resource targets, by target type.
    #
    # @option params [Hash<String,String>] :target_tags_on_create
    #   The tags to apply when the resource provider's resource targets are
    #   created.
    #
    # @option params [Array<String>] :target_tag_keys_to_sync
    #   The tag keys whose values are synchronized from external resources to
    #   their resource targets.
    #
    # @option params [Integer] :auto_delete_not_found_targets_after_days
    #   The number of days after which resource targets with a status of
    #   `NOT_FOUND` are automatically deleted.
    #
    # @return [Types::CreateResourceProviderOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateResourceProviderOutput#arn #arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_resource_provider({
    #     appliance_arn: "ApplianceArn", # required
    #     client_token: "ClientToken",
    #     name: "ResourceName",
    #     provider_configuration: { # required
    #       mssql_server: {
    #         endpoint: "Endpoint", # required
    #       },
    #       nas_share: {
    #         share_path: "ResourceProviderConfigurationForNasShareSharePathString", # required
    #         protocol: "NFS_3", # required, accepts NFS_3, NFS_4_1, SMB
    #       },
    #       oracledb_server: {
    #         endpoint: "Endpoint", # required
    #       },
    #       oracledb_cluster: {
    #         alternative_endpoint: "Endpoint",
    #         endpoint: "Endpoint", # required
    #       },
    #       server_host: {
    #         endpoint: "Endpoint", # required
    #       },
    #       vmware_esxi: {
    #         endpoint: "Endpoint", # required
    #         max_concurrent_streams_per_datastore: 1,
    #         min_free_datastore_space_for_backup_percentage: 1.0,
    #         min_free_datastore_space_for_backup_gb: 1.0,
    #       },
    #       vmware_vcenter: {
    #         endpoint: "Endpoint", # required
    #         max_concurrent_streams_per_datastore: 1,
    #         min_free_datastore_space_for_backup_percentage: 1.0,
    #         min_free_datastore_space_for_backup_gb: 1.0,
    #         max_concurrent_vm_backups: 1,
    #       },
    #     },
    #     provider_type: "MSSQL_SERVER", # required, accepts MSSQL_SERVER, NAS_SHARE, ORACLEDB_SERVER, ORACLEDB_CLUSTER, SERVER_HOST, VMWARE_ESXI, VMWARE_VCENTER
    #     secret_configuration_arn: "SecretConfigurationArn",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     target_configuration: { # required
    #       mssql_database: {
    #         full_backup_after_days: 1, # required
    #         full_backup_after_schedule_expression: "ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterScheduleExpressionString",
    #         backup_stream_count: 1,
    #         is_copy_only_full: false, # required
    #         log_backup_frequency_in_minutes: 1,
    #       },
    #       nas_filesystem: {
    #         allow_unencrypted_data_transfer: false, # required
    #       },
    #       oracledb_database: {
    #         full_backup_after_days: 1, # required
    #         full_backup_after_schedule_expression: "ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterScheduleExpressionString",
    #         backup_channel_count: 1,
    #         backup_node_host_name: "HostName",
    #         log_backup_frequency_in_minutes: 1,
    #         log_retention_on_host_in_hours: 1,
    #       },
    #       server_filesystem: {
    #         backup_consistency: "NON_CONSISTENT", # accepts NON_CONSISTENT, CRASH_CONSISTENT, CRASH_CONSISTENT_FALLBACK_TO_NON_CONSISTENT
    #         post_backup_script: {
    #           script_params: "StringMax256",
    #           script_path: "ServerFilesystemBackupScriptPath", # required
    #           timeout_in_minutes: 1,
    #         },
    #         pre_backup_script: {
    #           continue_backup_on_script_failure: false, # required
    #           script_params: "StringMax256",
    #           script_path: "ServerFilesystemBackupScriptPath", # required
    #           timeout_in_minutes: 1,
    #         },
    #       },
    #       vmware_vm: {
    #         backup_consistency: "APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT", # accepts APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT, APP_CONSISTENT, CRASH_CONSISTENT
    #       },
    #     },
    #     target_tags_on_create: {
    #       "TagKey" => "TagValue",
    #     },
    #     target_tag_keys_to_sync: ["ResourceTargetTagKeyToSync"],
    #     auto_delete_not_found_targets_after_days: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/CreateResourceProvider AWS API Documentation
    #
    # @overload create_resource_provider(params = {})
    # @param [Hash] params ({})
    def create_resource_provider(params = {}, options = {})
      req = build_request(:create_resource_provider, params)
      req.send_request(options)
    end

    # Deletes the specified appliance.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [Boolean] :force
    #   Specifies whether to delete the appliance without waiting for the
    #   appliance to confirm the deletion. You can force deletion only when
    #   the appliance management status is `DISCONNECTED` or `DELETE_FAILED`.
    #
    # @return [Types::DeleteApplianceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteApplianceOutput#appliance_arn #appliance_arn} => String
    #   * {Types::DeleteApplianceOutput#appliance_management_status #appliance_management_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_appliance({
    #     appliance_arn: "ApplianceArn", # required
    #     force: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.appliance_arn #=> String
    #   resp.appliance_management_status #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED", "UPDATING", "DELETE_FAILED", "DISCONNECTED", "SUSPENDED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteAppliance AWS API Documentation
    #
    # @overload delete_appliance(params = {})
    # @param [Hash] params ({})
    def delete_appliance(params = {}, options = {})
      req = build_request(:delete_appliance, params)
      req.send_request(options)
    end

    # Deletes the specified node from an appliance.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [required, String] :node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #
    # @return [Types::DeleteNodeOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteNodeOutput#appliance_arn #appliance_arn} => String
    #   * {Types::DeleteNodeOutput#node_arn #node_arn} => String
    #   * {Types::DeleteNodeOutput#node_management_status #node_management_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_node({
    #     appliance_arn: "ApplianceArn", # required
    #     node_arn: "NodeArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.appliance_arn #=> String
    #   resp.node_arn #=> String
    #   resp.node_management_status #=> String, one of "PENDING_VERIFICATION", "PENDING_NODE_ADDITION", "AVAILABLE", "FAILED", "UPDATING", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteNode AWS API Documentation
    #
    # @overload delete_node(params = {})
    # @param [Hash] params ({})
    def delete_node(params = {}, options = {})
      req = build_request(:delete_node, params)
      req.send_request(options)
    end

    # Deletes the specified resource provider.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_resource_provider({
    #     arn: "ResourceProviderArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteResourceProvider AWS API Documentation
    #
    # @overload delete_resource_provider(params = {})
    # @param [Hash] params ({})
    def delete_resource_provider(params = {}, options = {})
      req = build_request(:delete_resource_provider, params)
      req.send_request(options)
    end

    # Deletes the specified resource target.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_resource_target({
    #     arn: "ResourceTargetArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteResourceTarget AWS API Documentation
    #
    # @overload delete_resource_target(params = {})
    # @param [Hash] params ({})
    def delete_resource_target(params = {}, options = {})
      req = build_request(:delete_resource_target, params)
      req.send_request(options)
    end

    # Returns activation credentials and image information for the specified
    # appliance.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @return [Types::GetActivationCredentialsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetActivationCredentialsOutput#image #image} => String
    #   * {Types::GetActivationCredentialsOutput#aws_ova_image_root_certificate_download_url #aws_ova_image_root_certificate_download_url} => String
    #   * {Types::GetActivationCredentialsOutput#activation_token_expires_at #activation_token_expires_at} => Time
    #   * {Types::GetActivationCredentialsOutput#activation_token #activation_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_activation_credentials({
    #     appliance_arn: "ApplianceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.image #=> String
    #   resp.aws_ova_image_root_certificate_download_url #=> String
    #   resp.activation_token_expires_at #=> Time
    #   resp.activation_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetActivationCredentials AWS API Documentation
    #
    # @overload get_activation_credentials(params = {})
    # @param [Hash] params ({})
    def get_activation_credentials(params = {}, options = {})
      req = build_request(:get_activation_credentials, params)
      req.send_request(options)
    end

    # Returns the agent installer download URL and version for the specified
    # appliance and platform.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [required, String] :platform
    #   The platform and installation format for the agent download.
    #
    # @return [Types::GetAgentDownloadOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAgentDownloadOutput#agent_download_url #agent_download_url} => String
    #   * {Types::GetAgentDownloadOutput#agent_version #agent_version} => String
    #   * {Types::GetAgentDownloadOutput#signing_certificate_download_url #signing_certificate_download_url} => String
    #   * {Types::GetAgentDownloadOutput#agent_certificate_bundle_download_url #agent_certificate_bundle_download_url} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_agent_download({
    #     appliance_arn: "ApplianceArn", # required
    #     platform: "WINDOWS", # required, accepts WINDOWS, LINUX_RPM, LINUX_SUSE_RPM, LINUX_DEB, LINUX_SCRIPT
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_download_url #=> String
    #   resp.agent_version #=> String
    #   resp.signing_certificate_download_url #=> String
    #   resp.agent_certificate_bundle_download_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetAgentDownload AWS API Documentation
    #
    # @overload get_agent_download(params = {})
    # @param [Hash] params ({})
    def get_agent_download(params = {}, options = {})
      req = build_request(:get_agent_download, params)
      req.send_request(options)
    end

    # Retrieves the current auto-upgrade settings for an appliance.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @return [Types::GetAgentUpgradeSettingsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAgentUpgradeSettingsOutput#enable_auto_upgrade #enable_auto_upgrade} => Boolean
    #   * {Types::GetAgentUpgradeSettingsOutput#start_hour_utc #start_hour_utc} => Integer
    #   * {Types::GetAgentUpgradeSettingsOutput#end_hour_utc #end_hour_utc} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_agent_upgrade_settings({
    #     appliance_arn: "ApplianceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.enable_auto_upgrade #=> Boolean
    #   resp.start_hour_utc #=> Integer
    #   resp.end_hour_utc #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetAgentUpgradeSettings AWS API Documentation
    #
    # @overload get_agent_upgrade_settings(params = {})
    # @param [Hash] params ({})
    def get_agent_upgrade_settings(params = {}, options = {})
      req = build_request(:get_agent_upgrade_settings, params)
      req.send_request(options)
    end

    # Returns the configuration and status of the specified appliance. To
    # retrieve the nodes belonging to the appliance, use ListNodes.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @return [Types::GetApplianceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetApplianceOutput#appliance_arn #appliance_arn} => String
    #   * {Types::GetApplianceOutput#appliance_name #appliance_name} => String
    #   * {Types::GetApplianceOutput#environment_type #environment_type} => String
    #   * {Types::GetApplianceOutput#appliance_iam_role_arn #appliance_iam_role_arn} => String
    #   * {Types::GetApplianceOutput#node_fault_tolerance #node_fault_tolerance} => Integer
    #   * {Types::GetApplianceOutput#network_configuration #network_configuration} => Types::ApplianceNetworkConfigurationForGetAppliance
    #   * {Types::GetApplianceOutput#appliance_management_status #appliance_management_status} => String
    #   * {Types::GetApplianceOutput#appliance_operation_mode #appliance_operation_mode} => String
    #   * {Types::GetApplianceOutput#health_status #health_status} => String
    #   * {Types::GetApplianceOutput#notifications #notifications} => Array&lt;Types::Notification&gt;
    #   * {Types::GetApplianceOutput#created_at #created_at} => Time
    #   * {Types::GetApplianceOutput#deleted_at #deleted_at} => Time
    #   * {Types::GetApplianceOutput#patched_at #patched_at} => Time
    #   * {Types::GetApplianceOutput#software_version #software_version} => String
    #   * {Types::GetApplianceOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_appliance({
    #     appliance_arn: "ApplianceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.appliance_arn #=> String
    #   resp.appliance_name #=> String
    #   resp.environment_type #=> String, one of "EC2", "VMWARE"
    #   resp.appliance_iam_role_arn #=> String
    #   resp.node_fault_tolerance #=> Integer
    #   resp.network_configuration.domain_name #=> String
    #   resp.network_configuration.search_domains #=> Array
    #   resp.network_configuration.search_domains[0] #=> String
    #   resp.network_configuration.dns_servers #=> Array
    #   resp.network_configuration.dns_servers[0] #=> String
    #   resp.network_configuration.ntp_servers #=> Array
    #   resp.network_configuration.ntp_servers[0] #=> String
    #   resp.network_configuration.subnet_gateway #=> String
    #   resp.network_configuration.subnet_mask #=> String
    #   resp.appliance_management_status #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED", "UPDATING", "DELETE_FAILED", "DISCONNECTED", "SUSPENDED"
    #   resp.appliance_operation_mode #=> String, one of "PENDING", "RUNNING", "PAUSED"
    #   resp.health_status #=> String, one of "UNKNOWN", "HEALTHY", "WARNING", "CRITICAL"
    #   resp.notifications #=> Array
    #   resp.notifications[0].message #=> String
    #   resp.created_at #=> Time
    #   resp.deleted_at #=> Time
    #   resp.patched_at #=> Time
    #   resp.software_version #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetAppliance AWS API Documentation
    #
    # @overload get_appliance(params = {})
    # @param [Hash] params ({})
    def get_appliance(params = {}, options = {})
      req = build_request(:get_appliance, params)
      req.send_request(options)
    end

    # Returns appliance sizing recommendations for the specified workloads
    # and projection period.
    #
    # @option params [required, Array<Types::SizingWorkload>] :workloads
    #   The workloads for which to calculate appliance sizing recommendations.
    #
    # @option params [required, Integer] :projection_years
    #   The number of years for which to calculate appliance sizing
    #   projections.
    #
    # @option params [Integer] :node_fault_tolerance
    #   The number of node failures that the appliance can tolerate.
    #
    # @option params [required, String] :node_type
    #   The type of appliance node to use in the sizing calculation.
    #
    # @return [Types::GetApplianceSizingRecommendationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetApplianceSizingRecommendationOutput#projections #projections} => Array&lt;Types::SizingProjection&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_appliance_sizing_recommendation({
    #     workloads: [ # required
    #       {
    #         initial_size_ti_b: 1.0, # required
    #         change_rate_percent: 1.0, # required
    #         annual_growth_rate_percent: 1.0, # required
    #         completion_window_minutes: 1,
    #         enable_copy_to_cloud: false,
    #         backup_configuration: { # required
    #           vmware_vm: {
    #             backup_rules: [ # required
    #               {
    #                 frequency: 1,
    #                 frequency_unit: "HOURS", # accepts HOURS, DAYS, WEEKS, MONTHS, YEARS
    #                 delete_after_days: 1,
    #                 enable_continuous_backup: false,
    #                 log_backup_frequency_in_minutes: 1,
    #               },
    #             ],
    #           },
    #           mssql_database: {
    #             backup_rules: [ # required
    #               {
    #                 frequency: 1,
    #                 frequency_unit: "HOURS", # accepts HOURS, DAYS, WEEKS, MONTHS, YEARS
    #                 delete_after_days: 1,
    #                 enable_continuous_backup: false,
    #                 log_backup_frequency_in_minutes: 1,
    #               },
    #             ],
    #             full_backup_after_days: 1, # required
    #             log_change_rate_percent: 1.0,
    #           },
    #           oracle_database: {
    #             backup_rules: [ # required
    #               {
    #                 frequency: 1,
    #                 frequency_unit: "HOURS", # accepts HOURS, DAYS, WEEKS, MONTHS, YEARS
    #                 delete_after_days: 1,
    #                 enable_continuous_backup: false,
    #                 log_backup_frequency_in_minutes: 1,
    #               },
    #             ],
    #             full_backup_after_days: 1, # required
    #             log_change_rate_percent: 1.0,
    #           },
    #           nas: {
    #             data_profile: "STANDARD", # required, accepts STANDARD, STRUCTURED, NON_DEDUPABLE
    #             initial_file_count_in_millions: 1.0, # required
    #             backup_rules: [ # required
    #               {
    #                 frequency: 1,
    #                 frequency_unit: "HOURS", # accepts HOURS, DAYS, WEEKS, MONTHS, YEARS
    #                 delete_after_days: 1,
    #                 enable_continuous_backup: false,
    #                 log_backup_frequency_in_minutes: 1,
    #               },
    #             ],
    #           },
    #           physical_server: {
    #             backup_rules: [ # required
    #               {
    #                 frequency: 1,
    #                 frequency_unit: "HOURS", # accepts HOURS, DAYS, WEEKS, MONTHS, YEARS
    #                 delete_after_days: 1,
    #                 enable_continuous_backup: false,
    #                 log_backup_frequency_in_minutes: 1,
    #               },
    #             ],
    #           },
    #         },
    #       },
    #     ],
    #     projection_years: 1, # required
    #     node_fault_tolerance: 1,
    #     node_type: "EC2", # required, accepts EC2, VMWARE
    #   })
    #
    # @example Response structure
    #
    #   resp.projections #=> Array
    #   resp.projections[0].year #=> Integer
    #   resp.projections[0].required_node_count #=> Integer
    #   resp.projections[0].data_storage_size_ti_b_per_node #=> Float
    #   resp.projections[0].metadata_storage_size_ti_b_per_node #=> Float
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetApplianceSizingRecommendation AWS API Documentation
    #
    # @overload get_appliance_sizing_recommendation(params = {})
    # @param [Hash] params ({})
    def get_appliance_sizing_recommendation(params = {}, options = {})
      req = build_request(:get_appliance_sizing_recommendation, params)
      req.send_request(options)
    end

    # Returns information about the specified appliance node.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [required, String] :node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #
    # @return [Types::GetNodeOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNodeOutput#appliance_arn #appliance_arn} => String
    #   * {Types::GetNodeOutput#node_arn #node_arn} => String
    #   * {Types::GetNodeOutput#ip_address #ip_address} => String
    #   * {Types::GetNodeOutput#environment_type #environment_type} => String
    #   * {Types::GetNodeOutput#node_management_status #node_management_status} => String
    #   * {Types::GetNodeOutput#health_status #health_status} => String
    #   * {Types::GetNodeOutput#notifications #notifications} => Array&lt;Types::Notification&gt;
    #   * {Types::GetNodeOutput#created_at #created_at} => Time
    #   * {Types::GetNodeOutput#deleted_at #deleted_at} => Time
    #   * {Types::GetNodeOutput#software_version #software_version} => String
    #   * {Types::GetNodeOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_node({
    #     appliance_arn: "ApplianceArn", # required
    #     node_arn: "NodeArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.appliance_arn #=> String
    #   resp.node_arn #=> String
    #   resp.ip_address #=> String
    #   resp.environment_type #=> String, one of "EC2", "VMWARE"
    #   resp.node_management_status #=> String, one of "PENDING_VERIFICATION", "PENDING_NODE_ADDITION", "AVAILABLE", "FAILED", "UPDATING", "DELETING", "DELETED"
    #   resp.health_status #=> String, one of "UNKNOWN", "HEALTHY", "WARNING", "CRITICAL"
    #   resp.notifications #=> Array
    #   resp.notifications[0].message #=> String
    #   resp.created_at #=> Time
    #   resp.deleted_at #=> Time
    #   resp.software_version #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetNode AWS API Documentation
    #
    # @overload get_node(params = {})
    # @param [Hash] params ({})
    def get_node(params = {}, options = {})
      req = build_request(:get_node, params)
      req.send_request(options)
    end

    # Returns configuration, metadata, and status information for the
    # specified resource provider.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #
    # @return [Types::GetResourceProviderOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetResourceProviderOutput#agent_compliance_status #agent_compliance_status} => String
    #   * {Types::GetResourceProviderOutput#agent_upgrade_status #agent_upgrade_status} => String
    #   * {Types::GetResourceProviderOutput#agent_upgrade_status_message #agent_upgrade_status_message} => String
    #   * {Types::GetResourceProviderOutput#agent_version_current #agent_version_current} => String
    #   * {Types::GetResourceProviderOutput#agent_version_latest #agent_version_latest} => String
    #   * {Types::GetResourceProviderOutput#appliance_arn #appliance_arn} => String
    #   * {Types::GetResourceProviderOutput#arn #arn} => String
    #   * {Types::GetResourceProviderOutput#created_at #created_at} => Time
    #   * {Types::GetResourceProviderOutput#last_sync_started_at #last_sync_started_at} => Time
    #   * {Types::GetResourceProviderOutput#last_sync_completed_at #last_sync_completed_at} => Time
    #   * {Types::GetResourceProviderOutput#name #name} => String
    #   * {Types::GetResourceProviderOutput#provider_configuration #provider_configuration} => Types::ResourceProviderConfiguration
    #   * {Types::GetResourceProviderOutput#provider_metadata #provider_metadata} => Types::ResourceProviderMetadata
    #   * {Types::GetResourceProviderOutput#provider_type #provider_type} => String
    #   * {Types::GetResourceProviderOutput#secret_configuration_arn #secret_configuration_arn} => String
    #   * {Types::GetResourceProviderOutput#status #status} => String
    #   * {Types::GetResourceProviderOutput#status_message #status_message} => String
    #   * {Types::GetResourceProviderOutput#target_configuration #target_configuration} => Types::ResourceTargetConfigurations
    #   * {Types::GetResourceProviderOutput#target_tags_on_create #target_tags_on_create} => Hash&lt;String,String&gt;
    #   * {Types::GetResourceProviderOutput#target_tag_keys_to_sync #target_tag_keys_to_sync} => Array&lt;String&gt;
    #   * {Types::GetResourceProviderOutput#auto_delete_not_found_targets_after_days #auto_delete_not_found_targets_after_days} => Integer
    #   * {Types::GetResourceProviderOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_resource_provider({
    #     arn: "ResourceProviderArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_compliance_status #=> String, one of "NON_COMPLIANT", "UP_TO_DATE", "UPGRADE_AVAILABLE"
    #   resp.agent_upgrade_status #=> String, one of "PENDING", "RUNNING", "COMPLETED", "FAILED"
    #   resp.agent_upgrade_status_message #=> String
    #   resp.agent_version_current #=> String
    #   resp.agent_version_latest #=> String
    #   resp.appliance_arn #=> String
    #   resp.arn #=> String
    #   resp.created_at #=> Time
    #   resp.last_sync_started_at #=> Time
    #   resp.last_sync_completed_at #=> Time
    #   resp.name #=> String
    #   resp.provider_configuration.mssql_server.endpoint #=> String
    #   resp.provider_configuration.nas_share.share_path #=> String
    #   resp.provider_configuration.nas_share.protocol #=> String, one of "NFS_3", "NFS_4_1", "SMB"
    #   resp.provider_configuration.oracledb_server.endpoint #=> String
    #   resp.provider_configuration.oracledb_cluster.alternative_endpoint #=> String
    #   resp.provider_configuration.oracledb_cluster.endpoint #=> String
    #   resp.provider_configuration.server_host.endpoint #=> String
    #   resp.provider_configuration.vmware_esxi.endpoint #=> String
    #   resp.provider_configuration.vmware_esxi.max_concurrent_streams_per_datastore #=> Integer
    #   resp.provider_configuration.vmware_esxi.min_free_datastore_space_for_backup_percentage #=> Float
    #   resp.provider_configuration.vmware_esxi.min_free_datastore_space_for_backup_gb #=> Float
    #   resp.provider_configuration.vmware_vcenter.endpoint #=> String
    #   resp.provider_configuration.vmware_vcenter.max_concurrent_streams_per_datastore #=> Integer
    #   resp.provider_configuration.vmware_vcenter.min_free_datastore_space_for_backup_percentage #=> Float
    #   resp.provider_configuration.vmware_vcenter.min_free_datastore_space_for_backup_gb #=> Float
    #   resp.provider_configuration.vmware_vcenter.max_concurrent_vm_backups #=> Integer
    #   resp.provider_metadata.mssql_server.database_count #=> Integer
    #   resp.provider_metadata.mssql_server.instance_count #=> Integer
    #   resp.provider_metadata.mssql_server.os_name #=> String
    #   resp.provider_metadata.mssql_server.os_type #=> String
    #   resp.provider_metadata.oracledb_server.database_count #=> Integer
    #   resp.provider_metadata.oracledb_server.os_name #=> String
    #   resp.provider_metadata.oracledb_server.software_version #=> String
    #   resp.provider_metadata.oracledb_cluster.cluster_node_count #=> Integer
    #   resp.provider_metadata.oracledb_cluster.database_count #=> Integer
    #   resp.provider_metadata.server_host.logical_size_in_bytes #=> Integer
    #   resp.provider_metadata.server_host.os_name #=> String
    #   resp.provider_metadata.server_host.os_type #=> String
    #   resp.provider_type #=> String, one of "MSSQL_SERVER", "NAS_SHARE", "ORACLEDB_SERVER", "ORACLEDB_CLUSTER", "SERVER_HOST", "VMWARE_ESXI", "VMWARE_VCENTER"
    #   resp.secret_configuration_arn #=> String
    #   resp.status #=> String, one of "DELETING", "DELETION_FAILED", "MIGRATING", "MIGRATION_FAILED", "SYNCING", "SYNC_COMPLETED", "SYNC_FAILED"
    #   resp.status_message #=> String
    #   resp.target_configuration.mssql_database.full_backup_after_days #=> Integer
    #   resp.target_configuration.mssql_database.full_backup_after_schedule_expression #=> String
    #   resp.target_configuration.mssql_database.backup_stream_count #=> Integer
    #   resp.target_configuration.mssql_database.is_copy_only_full #=> Boolean
    #   resp.target_configuration.mssql_database.log_backup_frequency_in_minutes #=> Integer
    #   resp.target_configuration.nas_filesystem.allow_unencrypted_data_transfer #=> Boolean
    #   resp.target_configuration.oracledb_database.full_backup_after_days #=> Integer
    #   resp.target_configuration.oracledb_database.full_backup_after_schedule_expression #=> String
    #   resp.target_configuration.oracledb_database.backup_channel_count #=> Integer
    #   resp.target_configuration.oracledb_database.backup_node_host_name #=> String
    #   resp.target_configuration.oracledb_database.log_backup_frequency_in_minutes #=> Integer
    #   resp.target_configuration.oracledb_database.log_retention_on_host_in_hours #=> Integer
    #   resp.target_configuration.server_filesystem.backup_consistency #=> String, one of "NON_CONSISTENT", "CRASH_CONSISTENT", "CRASH_CONSISTENT_FALLBACK_TO_NON_CONSISTENT"
    #   resp.target_configuration.server_filesystem.post_backup_script.script_params #=> String
    #   resp.target_configuration.server_filesystem.post_backup_script.script_path #=> String
    #   resp.target_configuration.server_filesystem.post_backup_script.timeout_in_minutes #=> Integer
    #   resp.target_configuration.server_filesystem.pre_backup_script.continue_backup_on_script_failure #=> Boolean
    #   resp.target_configuration.server_filesystem.pre_backup_script.script_params #=> String
    #   resp.target_configuration.server_filesystem.pre_backup_script.script_path #=> String
    #   resp.target_configuration.server_filesystem.pre_backup_script.timeout_in_minutes #=> Integer
    #   resp.target_configuration.vmware_vm.backup_consistency #=> String, one of "APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT", "APP_CONSISTENT", "CRASH_CONSISTENT"
    #   resp.target_tags_on_create #=> Hash
    #   resp.target_tags_on_create["TagKey"] #=> String
    #   resp.target_tag_keys_to_sync #=> Array
    #   resp.target_tag_keys_to_sync[0] #=> String
    #   resp.auto_delete_not_found_targets_after_days #=> Integer
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetResourceProvider AWS API Documentation
    #
    # @overload get_resource_provider(params = {})
    # @param [Hash] params ({})
    def get_resource_provider(params = {}, options = {})
      req = build_request(:get_resource_provider, params)
      req.send_request(options)
    end

    # Returns configuration, metadata, and status information for the
    # specified resource target.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #
    # @return [Types::GetResourceTargetOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetResourceTargetOutput#arn #arn} => String
    #   * {Types::GetResourceTargetOutput#created_at #created_at} => Time
    #   * {Types::GetResourceTargetOutput#external_identifier #external_identifier} => String
    #   * {Types::GetResourceTargetOutput#external_name #external_name} => String
    #   * {Types::GetResourceTargetOutput#last_synced_at #last_synced_at} => Time
    #   * {Types::GetResourceTargetOutput#name #name} => String
    #   * {Types::GetResourceTargetOutput#provider_arn #provider_arn} => String
    #   * {Types::GetResourceTargetOutput#provider_type #provider_type} => String
    #   * {Types::GetResourceTargetOutput#status #status} => String
    #   * {Types::GetResourceTargetOutput#status_message #status_message} => String
    #   * {Types::GetResourceTargetOutput#target_configuration #target_configuration} => Types::ResourceTargetConfiguration
    #   * {Types::GetResourceTargetOutput#target_configuration_source #target_configuration_source} => String
    #   * {Types::GetResourceTargetOutput#target_metadata #target_metadata} => Types::ResourceTargetMetadata
    #   * {Types::GetResourceTargetOutput#target_type #target_type} => String
    #   * {Types::GetResourceTargetOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_resource_target({
    #     arn: "ResourceTargetArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.created_at #=> Time
    #   resp.external_identifier #=> String
    #   resp.external_name #=> String
    #   resp.last_synced_at #=> Time
    #   resp.name #=> String
    #   resp.provider_arn #=> String
    #   resp.provider_type #=> String, one of "MSSQL_SERVER", "NAS_SHARE", "ORACLEDB_SERVER", "ORACLEDB_CLUSTER", "SERVER_HOST", "VMWARE_ESXI", "VMWARE_VCENTER"
    #   resp.status #=> String, one of "AVAILABLE", "UNAVAILABLE", "NOT_FOUND", "DELETING", "MIGRATING"
    #   resp.status_message #=> String
    #   resp.target_configuration.mssql_database.full_backup_after_days #=> Integer
    #   resp.target_configuration.mssql_database.full_backup_after_schedule_expression #=> String
    #   resp.target_configuration.mssql_database.backup_stream_count #=> Integer
    #   resp.target_configuration.mssql_database.is_copy_only_full #=> Boolean
    #   resp.target_configuration.mssql_database.log_backup_frequency_in_minutes #=> Integer
    #   resp.target_configuration.nas_filesystem.allow_unencrypted_data_transfer #=> Boolean
    #   resp.target_configuration.oracledb_database.full_backup_after_days #=> Integer
    #   resp.target_configuration.oracledb_database.full_backup_after_schedule_expression #=> String
    #   resp.target_configuration.oracledb_database.backup_channel_count #=> Integer
    #   resp.target_configuration.oracledb_database.backup_node_host_name #=> String
    #   resp.target_configuration.oracledb_database.log_backup_frequency_in_minutes #=> Integer
    #   resp.target_configuration.oracledb_database.log_retention_on_host_in_hours #=> Integer
    #   resp.target_configuration.server_filesystem.backup_consistency #=> String, one of "NON_CONSISTENT", "CRASH_CONSISTENT", "CRASH_CONSISTENT_FALLBACK_TO_NON_CONSISTENT"
    #   resp.target_configuration.server_filesystem.post_backup_script.script_params #=> String
    #   resp.target_configuration.server_filesystem.post_backup_script.script_path #=> String
    #   resp.target_configuration.server_filesystem.post_backup_script.timeout_in_minutes #=> Integer
    #   resp.target_configuration.server_filesystem.pre_backup_script.continue_backup_on_script_failure #=> Boolean
    #   resp.target_configuration.server_filesystem.pre_backup_script.script_params #=> String
    #   resp.target_configuration.server_filesystem.pre_backup_script.script_path #=> String
    #   resp.target_configuration.server_filesystem.pre_backup_script.timeout_in_minutes #=> Integer
    #   resp.target_configuration.vmware_vm.backup_consistency #=> String, one of "APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT", "APP_CONSISTENT", "CRASH_CONSISTENT"
    #   resp.target_configuration_source #=> String, one of "PROVIDER", "TARGET"
    #   resp.target_metadata.mssql_database.compatibility_level #=> String
    #   resp.target_metadata.mssql_database.database_name #=> String
    #   resp.target_metadata.mssql_database.database_identifier #=> String
    #   resp.target_metadata.mssql_database.filestream_status #=> String
    #   resp.target_metadata.mssql_database.instance_name #=> String
    #   resp.target_metadata.mssql_database.is_system_db #=> Boolean
    #   resp.target_metadata.mssql_database.logical_size_in_bytes #=> Integer
    #   resp.target_metadata.mssql_database.recovery_model #=> String, one of "SIMPLE", "FULL", "BULK_LOGGED"
    #   resp.target_metadata.mssql_database.software_version #=> String
    #   resp.target_metadata.mssql_database.transparent_data_encryption_enabled #=> Boolean
    #   resp.target_metadata.oracledb_database.database_name #=> String
    #   resp.target_metadata.oracledb_database.database_identifier #=> String
    #   resp.target_metadata.oracledb_database.logical_size_in_bytes #=> Integer
    #   resp.target_metadata.oracledb_database.software_version #=> String
    #   resp.target_metadata.oracledb_database.transparent_data_encryption_enabled #=> Boolean
    #   resp.target_metadata.vmware_vm.guest_os_type #=> String
    #   resp.target_metadata.vmware_vm.ip_address #=> String
    #   resp.target_metadata.vmware_vm.logical_size_in_bytes #=> Integer
    #   resp.target_metadata.vmware_vm.resource_pool_path #=> String
    #   resp.target_metadata.vmware_vm.virtual_hardware_version #=> String
    #   resp.target_metadata.vmware_vm.vm_folder_path #=> String
    #   resp.target_metadata.vmware_vm.vm_name #=> String
    #   resp.target_metadata.vmware_vm.vm_mo_id #=> String
    #   resp.target_metadata.vmware_vm.vmware_tools_status #=> String
    #   resp.target_type #=> String, one of "MSSQL_DATABASE", "NAS_FILESYSTEM", "ORACLEDB_DATABASE", "SERVER_FILESYSTEM", "VMWARE_VM"
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetResourceTarget AWS API Documentation
    #
    # @overload get_resource_target(params = {})
    # @param [Hash] params ({})
    def get_resource_target(params = {}, options = {})
      req = build_request(:get_resource_target, params)
      req.send_request(options)
    end

    # Returns a list of appliances. Use the pagination token to retrieve
    # additional results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #
    # @return [Types::ListAppliancesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAppliancesOutput#appliances #appliances} => Array&lt;Types::ApplianceListMember&gt;
    #   * {Types::ListAppliancesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_appliances({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.appliances #=> Array
    #   resp.appliances[0].appliance_arn #=> String
    #   resp.appliances[0].appliance_name #=> String
    #   resp.appliances[0].environment_type #=> String, one of "EC2", "VMWARE"
    #   resp.appliances[0].appliance_management_status #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED", "UPDATING", "DELETE_FAILED", "DISCONNECTED", "SUSPENDED"
    #   resp.appliances[0].appliance_operation_mode #=> String, one of "PENDING", "RUNNING", "PAUSED"
    #   resp.appliances[0].health_status #=> String, one of "UNKNOWN", "HEALTHY", "WARNING", "CRITICAL"
    #   resp.appliances[0].notifications #=> Array
    #   resp.appliances[0].notifications[0].message #=> String
    #   resp.appliances[0].created_at #=> Time
    #   resp.appliances[0].deleted_at #=> Time
    #   resp.appliances[0].patched_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListAppliances AWS API Documentation
    #
    # @overload list_appliances(params = {})
    # @param [Hash] params ({})
    def list_appliances(params = {}, options = {})
      req = build_request(:list_appliances, params)
      req.send_request(options)
    end

    # Returns a list of disks attached to the specified appliance node. Use
    # the pagination token to retrieve additional results.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [required, String] :node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #
    # @return [Types::ListDisksOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDisksOutput#disks #disks} => Array&lt;Types::ListDisksDiskSummary&gt;
    #   * {Types::ListDisksOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_disks({
    #     appliance_arn: "ApplianceArn", # required
    #     node_arn: "NodeArn", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.disks #=> Array
    #   resp.disks[0].disk_identifier #=> String
    #   resp.disks[0].device_path #=> String
    #   resp.disks[0].size_in_bytes #=> Integer
    #   resp.disks[0].status #=> String, one of "AVAILABLE", "ASSOCIATED"
    #   resp.disks[0].associated_at #=> Time
    #   resp.disks[0].disk_type #=> String, one of "DATA", "METADATA"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListDisks AWS API Documentation
    #
    # @overload list_disks(params = {})
    # @param [Hash] params ({})
    def list_disks(params = {}, options = {})
      req = build_request(:list_disks, params)
      req.send_request(options)
    end

    # Returns a list of nodes belonging to the specified appliance. Use the
    # pagination token to retrieve additional results.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #
    # @return [Types::ListNodesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNodesOutput#nodes #nodes} => Array&lt;Types::ApplianceNodeListMember&gt;
    #   * {Types::ListNodesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_nodes({
    #     appliance_arn: "ApplianceArn", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.nodes #=> Array
    #   resp.nodes[0].appliance_arn #=> String
    #   resp.nodes[0].node_arn #=> String
    #   resp.nodes[0].ip_address #=> String
    #   resp.nodes[0].environment_type #=> String, one of "EC2", "VMWARE"
    #   resp.nodes[0].node_management_status #=> String, one of "PENDING_VERIFICATION", "PENDING_NODE_ADDITION", "AVAILABLE", "FAILED", "UPDATING", "DELETING", "DELETED"
    #   resp.nodes[0].health_status #=> String, one of "UNKNOWN", "HEALTHY", "WARNING", "CRITICAL"
    #   resp.nodes[0].notifications #=> Array
    #   resp.nodes[0].notifications[0].message #=> String
    #   resp.nodes[0].created_at #=> Time
    #   resp.nodes[0].deleted_at #=> Time
    #   resp.nodes[0].software_version #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListNodes AWS API Documentation
    #
    # @overload list_nodes(params = {})
    # @param [Hash] params ({})
    def list_nodes(params = {}, options = {})
      req = build_request(:list_nodes, params)
      req.send_request(options)
    end

    # Returns a list of resource providers, optionally filtered by appliance
    # or provider type. Use the pagination token to retrieve additional
    # results.
    #
    # @option params [String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance by which to filter the
    #   results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #
    # @option params [String] :resource_provider_type
    #   The resource provider type by which to filter the results.
    #
    # @return [Types::ListResourceProvidersOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListResourceProvidersOutput#next_token #next_token} => String
    #   * {Types::ListResourceProvidersOutput#items #items} => Array&lt;Types::ResourceProviderListItem&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_resource_providers({
    #     appliance_arn: "ApplianceArn",
    #     max_results: 1,
    #     next_token: "NextToken",
    #     resource_provider_type: "MSSQL_SERVER", # accepts MSSQL_SERVER, NAS_SHARE, ORACLEDB_SERVER, ORACLEDB_CLUSTER, SERVER_HOST, VMWARE_ESXI, VMWARE_VCENTER
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.items #=> Array
    #   resp.items[0].agent_compliance_status #=> String, one of "NON_COMPLIANT", "UP_TO_DATE", "UPGRADE_AVAILABLE"
    #   resp.items[0].agent_upgrade_status #=> String, one of "PENDING", "RUNNING", "COMPLETED", "FAILED"
    #   resp.items[0].agent_upgrade_status_message #=> String
    #   resp.items[0].agent_version_current #=> String
    #   resp.items[0].agent_version_latest #=> String
    #   resp.items[0].appliance_arn #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].last_sync_started_at #=> Time
    #   resp.items[0].last_sync_completed_at #=> Time
    #   resp.items[0].name #=> String
    #   resp.items[0].provider_type #=> String, one of "MSSQL_SERVER", "NAS_SHARE", "ORACLEDB_SERVER", "ORACLEDB_CLUSTER", "SERVER_HOST", "VMWARE_ESXI", "VMWARE_VCENTER"
    #   resp.items[0].secret_configuration_arn #=> String
    #   resp.items[0].status #=> String, one of "DELETING", "DELETION_FAILED", "MIGRATING", "MIGRATION_FAILED", "SYNCING", "SYNC_COMPLETED", "SYNC_FAILED"
    #   resp.items[0].status_message #=> String
    #   resp.items[0].updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListResourceProviders AWS API Documentation
    #
    # @overload list_resource_providers(params = {})
    # @param [Hash] params ({})
    def list_resource_providers(params = {}, options = {})
      req = build_request(:list_resource_providers, params)
      req.send_request(options)
    end

    # Returns a list of resource targets, optionally filtered by resource
    # provider or target type. Use the pagination token to retrieve
    # additional results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response.
    #
    # @option params [String] :next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #
    # @option params [String] :resource_provider_arn
    #   The Amazon Resource Name (ARN) of the resource provider by which to
    #   filter the results.
    #
    # @option params [String] :resource_target_type
    #   The resource target type by which to filter the results.
    #
    # @return [Types::ListResourceTargetsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListResourceTargetsOutput#items #items} => Array&lt;Types::ResourceTargetListItem&gt;
    #   * {Types::ListResourceTargetsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_resource_targets({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     resource_provider_arn: "ResourceProviderArn",
    #     resource_target_type: "MSSQL_DATABASE", # accepts MSSQL_DATABASE, NAS_FILESYSTEM, ORACLEDB_DATABASE, SERVER_FILESYSTEM, VMWARE_VM
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].arn #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].external_identifier #=> String
    #   resp.items[0].external_name #=> String
    #   resp.items[0].last_synced_at #=> Time
    #   resp.items[0].name #=> String
    #   resp.items[0].provider_arn #=> String
    #   resp.items[0].provider_type #=> String, one of "MSSQL_SERVER", "NAS_SHARE", "ORACLEDB_SERVER", "ORACLEDB_CLUSTER", "SERVER_HOST", "VMWARE_ESXI", "VMWARE_VCENTER"
    #   resp.items[0].status #=> String, one of "AVAILABLE", "UNAVAILABLE", "NOT_FOUND", "DELETING", "MIGRATING"
    #   resp.items[0].status_message #=> String
    #   resp.items[0].target_type #=> String, one of "MSSQL_DATABASE", "NAS_FILESYSTEM", "ORACLEDB_DATABASE", "SERVER_FILESYSTEM", "VMWARE_VM"
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListResourceTargets AWS API Documentation
    #
    # @overload list_resource_targets(params = {})
    # @param [Hash] params ({})
    def list_resource_targets(params = {}, options = {})
      req = build_request(:list_resource_targets, params)
      req.send_request(options)
    end

    # Returns the tags associated with the specified resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @return [Types::ListTagsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags({
    #     resource_arn: "TaggableResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListTags AWS API Documentation
    #
    # @overload list_tags(params = {})
    # @param [Hash] params ({})
    def list_tags(params = {}, options = {})
      req = build_request(:list_tags, params)
      req.send_request(options)
    end

    # Configures per-appliance daily auto-upgrade settings.
    #
    # When `EnableAutoUpgrade` is true, `StartHourUtc` and `EndHourUtc` are
    # required and define the daily UTC window during which the appliance
    # may be upgraded automatically. The upgrade fires once daily at a
    # random time within the configured window.
    #
    # Validation rules:
    #
    # * If EnableAutoUpgrade=true, StartHourUtc and EndHourUtc MUST both be
    #   provided.
    # * If EnableAutoUpgrade=false, StartHourUtc and EndHourUtc are ignored.
    # * Wrap-around is supported (e.g., StartHourUtc=22, EndHourUtc=4 means
    #   10pm-4am UTC).
    # * Window must be ≥1 hour (StartHourUtc != EndHourUtc).
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [required, Boolean] :enable_auto_upgrade
    #   Specifies whether automatic agent upgrades are enabled for the
    #   appliance.
    #
    # @option params [Integer] :start_hour_utc
    #   Hour of day in UTC (0-23 inclusive).
    #
    # @option params [Integer] :end_hour_utc
    #   Hour of day in UTC (0-23 inclusive).
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_agent_upgrade_settings({
    #     appliance_arn: "ApplianceArn", # required
    #     enable_auto_upgrade: false, # required
    #     start_hour_utc: 1,
    #     end_hour_utc: 1,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/PutAgentUpgradeSettings AWS API Documentation
    #
    # @overload put_agent_upgrade_settings(params = {})
    # @param [Hash] params ({})
    def put_agent_upgrade_settings(params = {}, options = {})
      req = build_request(:put_agent_upgrade_settings, params)
      req.send_request(options)
    end

    # Starts an agent upgrade for the specified resource provider. Returns
    # the date and time that the upgrade started.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #
    # @return [Types::StartResourceProviderAgentUpgradeOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartResourceProviderAgentUpgradeOutput#upgrade_started_at #upgrade_started_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_resource_provider_agent_upgrade({
    #     arn: "ResourceProviderArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.upgrade_started_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderAgentUpgrade AWS API Documentation
    #
    # @overload start_resource_provider_agent_upgrade(params = {})
    # @param [Hash] params ({})
    def start_resource_provider_agent_upgrade(params = {}, options = {})
      req = build_request(:start_resource_provider_agent_upgrade, params)
      req.send_request(options)
    end

    # Starts migration of the specified resource provider to another
    # appliance. Returns the date and time that migration started.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #
    # @option params [required, String] :destination_appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance to which the resource
    #   provider is migrated.
    #
    # @return [Types::StartResourceProviderMigrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartResourceProviderMigrationOutput#migration_started_at #migration_started_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_resource_provider_migration({
    #     arn: "ResourceProviderArn", # required
    #     destination_appliance_arn: "ApplianceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.migration_started_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderMigration AWS API Documentation
    #
    # @overload start_resource_provider_migration(params = {})
    # @param [Hash] params ({})
    def start_resource_provider_migration(params = {}, options = {})
      req = build_request(:start_resource_provider_migration, params)
      req.send_request(options)
    end

    # Starts synchronization of the resource targets for the specified
    # resource provider. Returns the date and time that synchronization
    # started.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #
    # @return [Types::StartResourceProviderSyncOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartResourceProviderSyncOutput#sync_started_at #sync_started_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_resource_provider_sync({
    #     arn: "ResourceProviderArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.sync_started_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderSync AWS API Documentation
    #
    # @overload start_resource_provider_sync(params = {})
    # @param [Hash] params ({})
    def start_resource_provider_sync(params = {}, options = {})
      req = build_request(:start_resource_provider_sync, params)
      req.send_request(options)
    end

    # Adds or updates tags on the specified resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The tags to add or update on the resource.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/TagResource AWS API Documentation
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
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to remove from the resource.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the name, configuration, or operation mode of the specified
    # appliance.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [String] :appliance_name
    #   The name of the appliance.
    #
    # @option params [String] :appliance_iam_role_arn
    #   The Amazon Resource Name (ARN) of the AWS Identity and Access
    #   Management (IAM) role used by the appliance.
    #
    # @option params [Integer] :node_fault_tolerance
    #   The number of node failures that the appliance can tolerate.
    #
    # @option params [Types::ApplianceNetworkConfigurationForUpdate] :network_configuration
    #   The network configuration of the appliance.
    #
    # @option params [String] :appliance_operation_mode
    #   The operation mode of the appliance.
    #
    # @return [Types::UpdateApplianceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateApplianceOutput#appliance_arn #appliance_arn} => String
    #   * {Types::UpdateApplianceOutput#appliance_name #appliance_name} => String
    #   * {Types::UpdateApplianceOutput#appliance_operation_mode #appliance_operation_mode} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_appliance({
    #     appliance_arn: "ApplianceArn", # required
    #     appliance_name: "String",
    #     appliance_iam_role_arn: "RoleArn",
    #     node_fault_tolerance: 1,
    #     network_configuration: {
    #       domain_name: "String",
    #       search_domains: ["String"],
    #       dns_servers: ["String"],
    #       ntp_servers: ["String"],
    #     },
    #     appliance_operation_mode: "RUNNING", # accepts RUNNING, PAUSED
    #   })
    #
    # @example Response structure
    #
    #   resp.appliance_arn #=> String
    #   resp.appliance_name #=> String
    #   resp.appliance_operation_mode #=> String, one of "PENDING", "RUNNING", "PAUSED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateAppliance AWS API Documentation
    #
    # @overload update_appliance(params = {})
    # @param [Hash] params ({})
    def update_appliance(params = {}, options = {})
      req = build_request(:update_appliance, params)
      req.send_request(options)
    end

    # Updates the configuration of the specified resource provider.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #
    # @option params [String] :name
    #   The name of the resource provider.
    #
    # @option params [Types::ResourceProviderConfiguration] :provider_configuration
    #   The configuration of the resource provider.
    #
    # @option params [String] :secret_configuration_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret used
    #   to access the resource provider.
    #
    # @option params [Types::ResourceTargetConfigurations] :target_configuration
    #   The default backup configurations for the resource provider's
    #   resource targets, by target type.
    #
    # @option params [Hash<String,String>] :target_tags_on_create
    #   The tags to apply when the resource provider's resource targets are
    #   created.
    #
    # @option params [Array<String>] :target_tag_keys_to_sync
    #   The tag keys whose values are synchronized from external resources to
    #   their resource targets.
    #
    # @option params [Integer] :auto_delete_not_found_targets_after_days
    #   The number of days after which resource targets with a status of
    #   `NOT_FOUND` are automatically deleted. Specify `-1` to disable
    #   automatic deletion.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_resource_provider({
    #     arn: "ResourceProviderArn", # required
    #     name: "ResourceName",
    #     provider_configuration: {
    #       mssql_server: {
    #         endpoint: "Endpoint", # required
    #       },
    #       nas_share: {
    #         share_path: "ResourceProviderConfigurationForNasShareSharePathString", # required
    #         protocol: "NFS_3", # required, accepts NFS_3, NFS_4_1, SMB
    #       },
    #       oracledb_server: {
    #         endpoint: "Endpoint", # required
    #       },
    #       oracledb_cluster: {
    #         alternative_endpoint: "Endpoint",
    #         endpoint: "Endpoint", # required
    #       },
    #       server_host: {
    #         endpoint: "Endpoint", # required
    #       },
    #       vmware_esxi: {
    #         endpoint: "Endpoint", # required
    #         max_concurrent_streams_per_datastore: 1,
    #         min_free_datastore_space_for_backup_percentage: 1.0,
    #         min_free_datastore_space_for_backup_gb: 1.0,
    #       },
    #       vmware_vcenter: {
    #         endpoint: "Endpoint", # required
    #         max_concurrent_streams_per_datastore: 1,
    #         min_free_datastore_space_for_backup_percentage: 1.0,
    #         min_free_datastore_space_for_backup_gb: 1.0,
    #         max_concurrent_vm_backups: 1,
    #       },
    #     },
    #     secret_configuration_arn: "SecretConfigurationArn",
    #     target_configuration: {
    #       mssql_database: {
    #         full_backup_after_days: 1, # required
    #         full_backup_after_schedule_expression: "ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterScheduleExpressionString",
    #         backup_stream_count: 1,
    #         is_copy_only_full: false, # required
    #         log_backup_frequency_in_minutes: 1,
    #       },
    #       nas_filesystem: {
    #         allow_unencrypted_data_transfer: false, # required
    #       },
    #       oracledb_database: {
    #         full_backup_after_days: 1, # required
    #         full_backup_after_schedule_expression: "ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterScheduleExpressionString",
    #         backup_channel_count: 1,
    #         backup_node_host_name: "HostName",
    #         log_backup_frequency_in_minutes: 1,
    #         log_retention_on_host_in_hours: 1,
    #       },
    #       server_filesystem: {
    #         backup_consistency: "NON_CONSISTENT", # accepts NON_CONSISTENT, CRASH_CONSISTENT, CRASH_CONSISTENT_FALLBACK_TO_NON_CONSISTENT
    #         post_backup_script: {
    #           script_params: "StringMax256",
    #           script_path: "ServerFilesystemBackupScriptPath", # required
    #           timeout_in_minutes: 1,
    #         },
    #         pre_backup_script: {
    #           continue_backup_on_script_failure: false, # required
    #           script_params: "StringMax256",
    #           script_path: "ServerFilesystemBackupScriptPath", # required
    #           timeout_in_minutes: 1,
    #         },
    #       },
    #       vmware_vm: {
    #         backup_consistency: "APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT", # accepts APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT, APP_CONSISTENT, CRASH_CONSISTENT
    #       },
    #     },
    #     target_tags_on_create: {
    #       "TagKey" => "TagValue",
    #     },
    #     target_tag_keys_to_sync: ["ResourceTargetTagKeyToSync"],
    #     auto_delete_not_found_targets_after_days: 1,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateResourceProvider AWS API Documentation
    #
    # @overload update_resource_provider(params = {})
    # @param [Hash] params ({})
    def update_resource_provider(params = {}, options = {})
      req = build_request(:update_resource_provider, params)
      req.send_request(options)
    end

    # Updates the name or backup configuration of the specified resource
    # target.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #
    # @option params [String] :name
    #   The name of the resource target.
    #
    # @option params [Types::ResourceTargetConfiguration] :target_configuration
    #   The backup configuration for the resource target.
    #
    # @option params [String] :target_configuration_source
    #   The source of the resource target's backup configuration.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_resource_target({
    #     arn: "ResourceTargetArn", # required
    #     name: "ResourceName",
    #     target_configuration: {
    #       mssql_database: {
    #         full_backup_after_days: 1, # required
    #         full_backup_after_schedule_expression: "ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterScheduleExpressionString",
    #         backup_stream_count: 1,
    #         is_copy_only_full: false, # required
    #         log_backup_frequency_in_minutes: 1,
    #       },
    #       nas_filesystem: {
    #         allow_unencrypted_data_transfer: false, # required
    #       },
    #       oracledb_database: {
    #         full_backup_after_days: 1, # required
    #         full_backup_after_schedule_expression: "ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterScheduleExpressionString",
    #         backup_channel_count: 1,
    #         backup_node_host_name: "HostName",
    #         log_backup_frequency_in_minutes: 1,
    #         log_retention_on_host_in_hours: 1,
    #       },
    #       server_filesystem: {
    #         backup_consistency: "NON_CONSISTENT", # accepts NON_CONSISTENT, CRASH_CONSISTENT, CRASH_CONSISTENT_FALLBACK_TO_NON_CONSISTENT
    #         post_backup_script: {
    #           script_params: "StringMax256",
    #           script_path: "ServerFilesystemBackupScriptPath", # required
    #           timeout_in_minutes: 1,
    #         },
    #         pre_backup_script: {
    #           continue_backup_on_script_failure: false, # required
    #           script_params: "StringMax256",
    #           script_path: "ServerFilesystemBackupScriptPath", # required
    #           timeout_in_minutes: 1,
    #         },
    #       },
    #       vmware_vm: {
    #         backup_consistency: "APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT", # accepts APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT, APP_CONSISTENT, CRASH_CONSISTENT
    #       },
    #     },
    #     target_configuration_source: "PROVIDER", # accepts PROVIDER, TARGET
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateResourceTarget AWS API Documentation
    #
    # @overload update_resource_target(params = {})
    # @param [Hash] params ({})
    def update_resource_target(params = {}, options = {})
      req = build_request(:update_resource_target, params)
      req.send_request(options)
    end

    # Verifies the specified nodes, which must have a status of
    # `PENDING_VERIFICATION`, so that they can be added to the appliance.
    # Returns the updated management status of each node.
    #
    # @option params [required, String] :appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #
    # @option params [required, Array<String>] :node_arns
    #   The Amazon Resource Names (ARNs) of the appliance nodes to verify.
    #
    # @return [Types::VerifyNodesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::VerifyNodesOutput#verified_nodes #verified_nodes} => Array&lt;Types::VerifiedApplianceNodeListMember&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.verify_nodes({
    #     appliance_arn: "ApplianceArn", # required
    #     node_arns: ["NodeArn"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.verified_nodes #=> Array
    #   resp.verified_nodes[0].node_arn #=> String
    #   resp.verified_nodes[0].node_management_status #=> String, one of "PENDING_VERIFICATION", "PENDING_NODE_ADDITION", "AVAILABLE", "FAILED", "UPDATING", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/VerifyNodes AWS API Documentation
    #
    # @overload verify_nodes(params = {})
    # @param [Hash] params ({})
    def verify_nodes(params = {}, options = {})
      req = build_request(:verify_nodes, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::BackupExternal')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-backupexternal'
      context[:gem_version] = '1.1.0'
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
