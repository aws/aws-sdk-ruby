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

module Aws::ObservabilityAdmin
  # An API client for ObservabilityAdmin.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::ObservabilityAdmin::Client.new(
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

    @identifier = :observabilityadmin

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
    add_plugin(Aws::ObservabilityAdmin::Plugins::Endpoints)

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
    #   @option options [Aws::ObservabilityAdmin::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::ObservabilityAdmin::EndpointParameters`.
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

    # Creates a centralization rule that applies across an Amazon Web
    # Services Organization. This operation can only be called by the
    # organization's management account or a delegated administrator
    # account.
    #
    # @option params [required, String] :rule_name
    #   A unique name for the organization-wide centralization rule being
    #   created.
    #
    # @option params [required, Types::CentralizationRule] :rule
    #   The configuration details for the organization-wide centralization
    #   rule, including the source configuration and the destination
    #   configuration to centralize telemetry data across the organization.
    #
    # @option params [Hash<String,String>] :tags
    #   The key-value pairs to associate with the organization telemetry rule
    #   resource for categorization and management purposes.
    #
    # @return [Types::CreateCentralizationRuleForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCentralizationRuleForOrganizationOutput#rule_arn #rule_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_centralization_rule_for_organization({
    #     rule_name: "RuleName", # required
    #     rule: { # required
    #       source: { # required
    #         regions: ["Region"], # required
    #         scope: "SourceFilterString",
    #         source_logs_configuration: {
    #           log_group_selection_criteria: "LogsFilterString",
    #           data_source_selection_criteria: "DataSourceFilterString",
    #           encrypted_log_group_strategy: "ALLOW", # required, accepts ALLOW, SKIP
    #           centralize_with_data_protection: "ENABLED", # accepts ENABLED, DISABLED
    #         },
    #         source_metrics_configuration: {
    #           metrics_selection_criteria: "MetricsFilterString",
    #         },
    #         source_profiles_configuration: {
    #           profiles_selection_criteria: "ProfilesFilterString",
    #         },
    #         source_context_graph_configuration: {
    #         },
    #       },
    #       destination: { # required
    #         region: "Region", # required
    #         account: "AccountIdentifier",
    #         destination_logs_configuration: {
    #           logs_encryption_configuration: {
    #             encryption_strategy: "CUSTOMER_MANAGED", # required, accepts CUSTOMER_MANAGED, AWS_OWNED
    #             kms_key_arn: "ResourceArn",
    #             encryption_conflict_resolution_strategy: "ALLOW", # accepts ALLOW, SKIP
    #             encryption_scope: "ENCRYPTED_SOURCE_ONLY", # accepts ENCRYPTED_SOURCE_ONLY, NEW_DESTINATION_LOG_GROUPS
    #           },
    #           backup_configuration: {
    #             region: "Region", # required
    #             kms_key_arn: "ResourceArn",
    #           },
    #           log_group_name_configuration: {
    #             log_group_name_pattern: "LogGroupNamePattern", # required
    #           },
    #           tag_propagation_configuration: {
    #             destination_role_arn: "IamRoleArn", # required
    #             tag_conflict_resolution_strategy: "IN_SYNC", # accepts IN_SYNC, ADD_ONLY, UPDATE_SYNC
    #           },
    #           log_group_deletion_protection: "ENABLED", # accepts ENABLED
    #         },
    #         destination_metrics_configuration: {
    #           backup_configuration: {
    #             region: "Region", # required
    #           },
    #         },
    #         destination_profiles_configuration: {
    #           backup_configuration: {
    #             region: "Region", # required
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
    #   resp.rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateCentralizationRuleForOrganization AWS API Documentation
    #
    # @overload create_centralization_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def create_centralization_rule_for_organization(params = {}, options = {})
      req = build_request(:create_centralization_rule_for_organization, params)
      req.send_request(options)
    end

    # Creates a connector to a third-party cloud provider. With a connector,
    # you can discover resources in the provider and collect their
    # telemetry. Currently, Microsoft Azure is the only supported provider.
    #
    # @option params [required, Types::ConnectorConfiguration] :connector_configuration
    #   The configuration for connecting to the third-party cloud provider.
    #
    # @option params [required, String] :role_arn
    #   The Amazon Resource Name (ARN) of the Amazon Web Services Identity and
    #   Access Management (IAM) role that CloudWatch assumes to get
    #   credentials for the third-party cloud provider. The role must trust
    #   the Amazon CloudWatch Observability Admin service principal,
    #   `observabilityadmin.amazonaws.com`. The role must also allow
    #   `sts:GetWebIdentityToken` for the provider's token exchange audience.
    #
    # @option params [required, String] :name
    #   The name of the connector. The name must be unique in the account and
    #   Region (case-sensitive). If another connector already uses the name,
    #   the request fails with a `ConflictException`.
    #
    #   The name can contain letters, digits, hyphens (-), underscores (\_)
    #   and periods (.), and must start with a letter.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags that you want to apply to the connector.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   operation completes no more than one time. If you use an Amazon Web
    #   Services SDK, the SDK generates this value and reuses it on retries.
    #   If this token matches a previous request with the same parameters, the
    #   service returns the connector from the first request without an error.
    #   If you use the same token with different parameters, including
    #   different tags, the service returns a `ValidationException`. This
    #   operation is idempotent when you use the same token and parameters.
    #
    # @return [Types::CreateConnectorOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateConnectorOutput#connector #connector} => Types::Connector
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_connector({
    #     connector_configuration: { # required
    #       azure: {
    #         tenant_identifier: "AzureTenantIdentifier", # required
    #         client_identifier: "AzureClientIdentifier", # required
    #       },
    #     },
    #     role_arn: "RoleArn", # required
    #     name: "ConnectorName", # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.connector.arn #=> String
    #   resp.connector.provider #=> String, one of "AZURE"
    #   resp.connector.connector_configuration.azure.tenant_identifier #=> String
    #   resp.connector.connector_configuration.azure.client_identifier #=> String
    #   resp.connector.role_arn #=> String
    #   resp.connector.name #=> String
    #   resp.connector.created_time_stamp #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateConnector AWS API Documentation
    #
    # @overload create_connector(params = {})
    # @param [Hash] params ({})
    def create_connector(params = {}, options = {})
      req = build_request(:create_connector, params)
      req.send_request(options)
    end

    # Creates a dataset integration for the caller's account in the current
    # region and returns its ARN.
    #
    # To use this operation, you must have permission to access the dataset
    # integration resources through the IAM role specified in the `RoleArn`
    # parameter.
    #
    # If a dataset integration already exists for the account, this
    # operation fails with a `ConflictException`.
    #
    # @option params [required, String] :role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    #   CloudWatch permission to access the resources needed for the dataset
    #   integration.
    #
    # @option params [Hash<String,String>] :tags
    #   The key-value pairs to associate with the dataset integration resource
    #   for categorization and management purposes.
    #
    # @return [Types::CreateDatasetIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateDatasetIntegrationOutput#arn #arn} => String
    #   * {Types::CreateDatasetIntegrationOutput#role_arn #role_arn} => String
    #   * {Types::CreateDatasetIntegrationOutput#created_at #created_at} => Time
    #   * {Types::CreateDatasetIntegrationOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_dataset_integration({
    #     role_arn: "ResourceArn", # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateDatasetIntegration AWS API Documentation
    #
    # @overload create_dataset_integration(params = {})
    # @param [Hash] params ({})
    def create_dataset_integration(params = {}, options = {})
      req = build_request(:create_dataset_integration, params)
      req.send_request(options)
    end

    # Creates an integration between CloudWatch and S3 Tables for analytics.
    # This integration enables querying CloudWatch telemetry data using
    # analytics engines like Amazon Athena, Amazon Redshift, and Apache
    # Spark.
    #
    # @option params [required, Types::Encryption] :encryption
    #   The encryption configuration for the S3 Table integration, including
    #   the encryption algorithm and KMS key settings.
    #
    # @option params [required, String] :role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that grants permissions
    #   for the S3 Table integration to access necessary resources.
    #
    # @option params [Hash<String,String>] :tags
    #   The key-value pairs to associate with the S3 Table integration
    #   resource for categorization and management purposes.
    #
    # @return [Types::CreateS3TableIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateS3TableIntegrationOutput#arn #arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_s3_table_integration({
    #     encryption: { # required
    #       sse_algorithm: "aws:kms", # required, accepts aws:kms, AES256
    #       kms_key_arn: "ResourceArn",
    #     },
    #     role_arn: "ResourceArn", # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateS3TableIntegration AWS API Documentation
    #
    # @overload create_s3_table_integration(params = {})
    # @param [Hash] params ({})
    def create_s3_table_integration(params = {}, options = {})
      req = build_request(:create_s3_table_integration, params)
      req.send_request(options)
    end

    # Creates a telemetry pipeline for processing and transforming telemetry
    # data. The pipeline defines how data flows from sources through
    # processors to destinations, enabling data transformation and
    # delivering capabilities.
    #
    # @option params [required, String] :name
    #   The name of the telemetry pipeline to create. The name must be unique
    #   within your account.
    #
    # @option params [required, Types::TelemetryPipelineConfiguration] :configuration
    #   The configuration that defines how the telemetry pipeline processes
    #   data, including sources, processors, and destinations. For more
    #   information about pipeline components, see the [Amazon CloudWatch User
    #   Guide][1]
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/pipeline-components-reference.html
    #
    # @option params [Hash<String,String>] :tags
    #   The key-value pairs to associate with the telemetry pipeline resource
    #   for categorization and management purposes.
    #
    # @return [Types::CreateTelemetryPipelineOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTelemetryPipelineOutput#arn #arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_telemetry_pipeline({
    #     name: "TelemetryPipelineName", # required
    #     configuration: { # required
    #       body: "TelemetryPipelineConfigurationBody", # required
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryPipeline AWS API Documentation
    #
    # @overload create_telemetry_pipeline(params = {})
    # @param [Hash] params ({})
    def create_telemetry_pipeline(params = {}, options = {})
      req = build_request(:create_telemetry_pipeline, params)
      req.send_request(options)
    end

    # Creates a telemetry rule that defines how telemetry should be
    # configured for Amazon Web Services resources in your account. The rule
    # specifies which resources should have telemetry enabled and how that
    # telemetry data should be collected based on resource type, telemetry
    # type, and selection criteria.
    #
    # @option params [required, String] :rule_name
    #   A unique name for the telemetry rule being created.
    #
    # @option params [required, Types::TelemetryRule] :rule
    #   The configuration details for the telemetry rule, including the
    #   resource type, telemetry type, destination configuration, and
    #   selection criteria for which resources the rule applies to.
    #
    # @option params [Hash<String,String>] :tags
    #   The key-value pairs to associate with the telemetry rule resource for
    #   categorization and management purposes.
    #
    # @return [Types::CreateTelemetryRuleOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTelemetryRuleOutput#rule_arn #rule_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_telemetry_rule({
    #     rule_name: "RuleName", # required
    #     rule: { # required
    #       resource_type: "AWS::EC2::Instance", # accepts AWS::EC2::Instance, AWS::EC2::VPC, AWS::Lambda::Function, AWS::CloudTrail, AWS::EKS::Cluster, AWS::WAFv2::WebACL, AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Route53Resolver::ResolverEndpoint, AWS::BedrockAgentCore::Runtime, AWS::BedrockAgentCore::Browser, AWS::BedrockAgentCore::CodeInterpreter, AWS::BedrockAgentCore::Gateway, AWS::BedrockAgentCore::Memory, AWS::BedrockAgentCore::WorkloadIdentity, AWS::BedrockAgentCore::PaymentManager, AWS::SecurityHub::Hub, AWS::CloudFront::Distribution, AWS::SecurityHub::HubV2, AWS::CloudWatch::OTelEnrichment, AWS::MSK::Cluster, AWS::S3::Bucket, AWS::Bedrock::KnowledgeBase, AWS::XRay::TransactionSearchConfig, AWS::CloudWatchOmni, AWS::NetworkFirewall::Firewall, AWS::Config::ConfigurationRecorder
    #       telemetry_type: "Logs", # required, accepts Logs, Metrics, Traces, Insights
    #       telemetry_source_types: ["VPC_FLOW_LOGS"], # accepts VPC_FLOW_LOGS, ROUTE53_RESOLVER_QUERY_LOGS, EKS_AUDIT_LOGS, EKS_AUTHENTICATOR_LOGS, EKS_CONTROLLER_MANAGER_LOGS, EKS_SCHEDULER_LOGS, EKS_API_LOGS
    #       destination_configuration: {
    #         destination_type: "cloud-watch-logs", # accepts cloud-watch-logs
    #         destination_pattern: "String",
    #         retention_in_days: 1,
    #         vpc_flow_log_parameters: {
    #           log_format: "String",
    #           traffic_type: "String",
    #           max_aggregation_interval: 1,
    #           tag_field_specifications: [
    #             {
    #               resource_type: "network-interface", # required, accepts network-interface, instance, auto-scaling-group
    #               tag_keys: ["VPCFlowLogTagKey"], # required
    #             },
    #           ],
    #         },
    #         cloudtrail_parameters: {
    #           advanced_event_selectors: [ # required
    #             {
    #               name: "String",
    #               field_selectors: [ # required
    #                 {
    #                   field: "String", # required
    #                   equals: ["String"],
    #                   starts_with: ["String"],
    #                   ends_with: ["String"],
    #                   not_equals: ["String"],
    #                   not_starts_with: ["String"],
    #                   not_ends_with: ["String"],
    #                 },
    #               ],
    #             },
    #           ],
    #         },
    #         elb_load_balancer_logging_parameters: {
    #           output_format: "plain", # accepts plain, json
    #           field_delimiter: "String",
    #         },
    #         waf_logging_parameters: {
    #           redacted_fields: [
    #             {
    #               single_header: {
    #                 name: "SingleHeaderNameString",
    #               },
    #               uri_path: "String",
    #               query_string: "String",
    #               method: "String",
    #             },
    #           ],
    #           logging_filter: {
    #             filters: [
    #               {
    #                 behavior: "KEEP", # accepts KEEP, DROP
    #                 requirement: "MEETS_ALL", # accepts MEETS_ALL, MEETS_ANY
    #                 conditions: [
    #                   {
    #                     action_condition: {
    #                       action: "ALLOW", # accepts ALLOW, BLOCK, COUNT, CAPTCHA, CHALLENGE, EXCLUDED_AS_COUNT
    #                     },
    #                     label_name_condition: {
    #                       label_name: "LabelNameConditionLabelNameString",
    #                     },
    #                   },
    #                 ],
    #               },
    #             ],
    #             default_behavior: "KEEP", # accepts KEEP, DROP
    #           },
    #           log_type: "WAF_LOGS", # accepts WAF_LOGS
    #         },
    #         log_delivery_parameters: {
    #           log_types: ["APPLICATION_LOGS"], # accepts APPLICATION_LOGS, USAGE_LOGS, SECURITY_FINDING_LOGS, ACCESS_LOGS, CONNECTION_LOGS, S3_SERVER_ACCESS_LOGS, ALB_ACCESS_LOGS, ALB_CONNECTION_LOGS, ALB_HEALTH_CHECK_LOGS, FLOW_LOGS, ALERT_LOGS, TLS_LOGS, AWS_CONFIG_CONFIGURATION_ITEM_LOGS
    #         },
    #         msk_monitoring_parameters: {
    #           enhanced_monitoring: "DEFAULT", # accepts DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, PER_TOPIC_PER_PARTITION
    #         },
    #         kms_key_arn: "KmsKeyArn",
    #       },
    #       scope: "String",
    #       selection_criteria: "String",
    #       allow_field_updates: false,
    #       regions: ["Region"],
    #       all_regions: false,
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryRule AWS API Documentation
    #
    # @overload create_telemetry_rule(params = {})
    # @param [Hash] params ({})
    def create_telemetry_rule(params = {}, options = {})
      req = build_request(:create_telemetry_rule, params)
      req.send_request(options)
    end

    # Creates a telemetry rule that applies across an Amazon Web Services
    # Organization. This operation can only be called by the organization's
    # management account or a delegated administrator account.
    #
    # @option params [required, String] :rule_name
    #   A unique name for the organization-wide telemetry rule being created.
    #
    # @option params [required, Types::TelemetryRule] :rule
    #   The configuration details for the organization-wide telemetry rule,
    #   including the resource type, telemetry type, destination
    #   configuration, and selection criteria for which resources the rule
    #   applies to across the organization.
    #
    # @option params [Hash<String,String>] :tags
    #   The key-value pairs to associate with the organization telemetry rule
    #   resource for categorization and management purposes.
    #
    # @return [Types::CreateTelemetryRuleForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTelemetryRuleForOrganizationOutput#rule_arn #rule_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_telemetry_rule_for_organization({
    #     rule_name: "RuleName", # required
    #     rule: { # required
    #       resource_type: "AWS::EC2::Instance", # accepts AWS::EC2::Instance, AWS::EC2::VPC, AWS::Lambda::Function, AWS::CloudTrail, AWS::EKS::Cluster, AWS::WAFv2::WebACL, AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Route53Resolver::ResolverEndpoint, AWS::BedrockAgentCore::Runtime, AWS::BedrockAgentCore::Browser, AWS::BedrockAgentCore::CodeInterpreter, AWS::BedrockAgentCore::Gateway, AWS::BedrockAgentCore::Memory, AWS::BedrockAgentCore::WorkloadIdentity, AWS::BedrockAgentCore::PaymentManager, AWS::SecurityHub::Hub, AWS::CloudFront::Distribution, AWS::SecurityHub::HubV2, AWS::CloudWatch::OTelEnrichment, AWS::MSK::Cluster, AWS::S3::Bucket, AWS::Bedrock::KnowledgeBase, AWS::XRay::TransactionSearchConfig, AWS::CloudWatchOmni, AWS::NetworkFirewall::Firewall, AWS::Config::ConfigurationRecorder
    #       telemetry_type: "Logs", # required, accepts Logs, Metrics, Traces, Insights
    #       telemetry_source_types: ["VPC_FLOW_LOGS"], # accepts VPC_FLOW_LOGS, ROUTE53_RESOLVER_QUERY_LOGS, EKS_AUDIT_LOGS, EKS_AUTHENTICATOR_LOGS, EKS_CONTROLLER_MANAGER_LOGS, EKS_SCHEDULER_LOGS, EKS_API_LOGS
    #       destination_configuration: {
    #         destination_type: "cloud-watch-logs", # accepts cloud-watch-logs
    #         destination_pattern: "String",
    #         retention_in_days: 1,
    #         vpc_flow_log_parameters: {
    #           log_format: "String",
    #           traffic_type: "String",
    #           max_aggregation_interval: 1,
    #           tag_field_specifications: [
    #             {
    #               resource_type: "network-interface", # required, accepts network-interface, instance, auto-scaling-group
    #               tag_keys: ["VPCFlowLogTagKey"], # required
    #             },
    #           ],
    #         },
    #         cloudtrail_parameters: {
    #           advanced_event_selectors: [ # required
    #             {
    #               name: "String",
    #               field_selectors: [ # required
    #                 {
    #                   field: "String", # required
    #                   equals: ["String"],
    #                   starts_with: ["String"],
    #                   ends_with: ["String"],
    #                   not_equals: ["String"],
    #                   not_starts_with: ["String"],
    #                   not_ends_with: ["String"],
    #                 },
    #               ],
    #             },
    #           ],
    #         },
    #         elb_load_balancer_logging_parameters: {
    #           output_format: "plain", # accepts plain, json
    #           field_delimiter: "String",
    #         },
    #         waf_logging_parameters: {
    #           redacted_fields: [
    #             {
    #               single_header: {
    #                 name: "SingleHeaderNameString",
    #               },
    #               uri_path: "String",
    #               query_string: "String",
    #               method: "String",
    #             },
    #           ],
    #           logging_filter: {
    #             filters: [
    #               {
    #                 behavior: "KEEP", # accepts KEEP, DROP
    #                 requirement: "MEETS_ALL", # accepts MEETS_ALL, MEETS_ANY
    #                 conditions: [
    #                   {
    #                     action_condition: {
    #                       action: "ALLOW", # accepts ALLOW, BLOCK, COUNT, CAPTCHA, CHALLENGE, EXCLUDED_AS_COUNT
    #                     },
    #                     label_name_condition: {
    #                       label_name: "LabelNameConditionLabelNameString",
    #                     },
    #                   },
    #                 ],
    #               },
    #             ],
    #             default_behavior: "KEEP", # accepts KEEP, DROP
    #           },
    #           log_type: "WAF_LOGS", # accepts WAF_LOGS
    #         },
    #         log_delivery_parameters: {
    #           log_types: ["APPLICATION_LOGS"], # accepts APPLICATION_LOGS, USAGE_LOGS, SECURITY_FINDING_LOGS, ACCESS_LOGS, CONNECTION_LOGS, S3_SERVER_ACCESS_LOGS, ALB_ACCESS_LOGS, ALB_CONNECTION_LOGS, ALB_HEALTH_CHECK_LOGS, FLOW_LOGS, ALERT_LOGS, TLS_LOGS, AWS_CONFIG_CONFIGURATION_ITEM_LOGS
    #         },
    #         msk_monitoring_parameters: {
    #           enhanced_monitoring: "DEFAULT", # accepts DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, PER_TOPIC_PER_PARTITION
    #         },
    #         kms_key_arn: "KmsKeyArn",
    #       },
    #       scope: "String",
    #       selection_criteria: "String",
    #       allow_field_updates: false,
    #       regions: ["Region"],
    #       all_regions: false,
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryRuleForOrganization AWS API Documentation
    #
    # @overload create_telemetry_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def create_telemetry_rule_for_organization(params = {}, options = {})
      req = build_request(:create_telemetry_rule_for_organization, params)
      req.send_request(options)
    end

    # Deletes an organization-wide centralization rule. This operation can
    # only be called by the organization's management account or a
    # delegated administrator account.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the organization centralization rule
    #   to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_centralization_rule_for_organization({
    #     rule_identifier: "RuleIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteCentralizationRuleForOrganization AWS API Documentation
    #
    # @overload delete_centralization_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def delete_centralization_rule_for_organization(params = {}, options = {})
      req = build_request(:delete_centralization_rule_for_organization, params)
      req.send_request(options)
    end

    # Deletes a connector and its telemetry manifest.
    #
    # @option params [required, String] :connector_identifier
    #   The connector to delete. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_connector({
    #     connector_identifier: "ConnectorIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteConnector AWS API Documentation
    #
    # @overload delete_connector(params = {})
    # @param [Hash] params ({})
    def delete_connector(params = {}, options = {})
      req = build_request(:delete_connector, params)
      req.send_request(options)
    end

    # Deletes a dataset integration for the caller's account in the current
    # region. This operation is idempotent; if you submit the same delete
    # more than once, each call succeeds.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the dataset integration to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_dataset_integration({
    #     arn: "ResourceArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteDatasetIntegration AWS API Documentation
    #
    # @overload delete_dataset_integration(params = {})
    # @param [Hash] params ({})
    def delete_dataset_integration(params = {}, options = {})
      req = build_request(:delete_dataset_integration, params)
      req.send_request(options)
    end

    # Deletes an S3 Table integration and its associated data. This
    # operation removes the connection between CloudWatch Observability
    # Admin and S3 Tables.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the S3 Table integration to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_s3_table_integration({
    #     arn: "ResourceArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteS3TableIntegration AWS API Documentation
    #
    # @overload delete_s3_table_integration(params = {})
    # @param [Hash] params ({})
    def delete_s3_table_integration(params = {}, options = {})
      req = build_request(:delete_s3_table_integration, params)
      req.send_request(options)
    end

    # Deletes a telemetry pipeline and its associated resources. This
    # operation stops data processing and removes the pipeline
    # configuration.
    #
    # @option params [required, String] :pipeline_identifier
    #   The ARN of the telemetry pipeline to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_telemetry_pipeline({
    #     pipeline_identifier: "TelemetryPipelineIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteTelemetryPipeline AWS API Documentation
    #
    # @overload delete_telemetry_pipeline(params = {})
    # @param [Hash] params ({})
    def delete_telemetry_pipeline(params = {}, options = {})
      req = build_request(:delete_telemetry_pipeline, params)
      req.send_request(options)
    end

    # Deletes a telemetry rule from your account. Any telemetry
    # configurations previously created by the rule will remain but no new
    # resources will be configured by this rule.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the telemetry rule to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_telemetry_rule({
    #     rule_identifier: "RuleIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteTelemetryRule AWS API Documentation
    #
    # @overload delete_telemetry_rule(params = {})
    # @param [Hash] params ({})
    def delete_telemetry_rule(params = {}, options = {})
      req = build_request(:delete_telemetry_rule, params)
      req.send_request(options)
    end

    # Deletes an organization-wide telemetry rule. This operation can only
    # be called by the organization's management account or a delegated
    # administrator account.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the organization telemetry rule to
    #   delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_telemetry_rule_for_organization({
    #     rule_identifier: "RuleIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteTelemetryRuleForOrganization AWS API Documentation
    #
    # @overload delete_telemetry_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def delete_telemetry_rule_for_organization(params = {}, options = {})
      req = build_request(:delete_telemetry_rule_for_organization, params)
      req.send_request(options)
    end

    # Retrieves the details of a specific organization centralization rule.
    # This operation can only be called by the organization's management
    # account or a delegated administrator account.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the organization centralization rule
    #   to retrieve.
    #
    # @return [Types::GetCentralizationRuleForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCentralizationRuleForOrganizationOutput#rule_name #rule_name} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#rule_arn #rule_arn} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#creator_account_id #creator_account_id} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#created_time_stamp #created_time_stamp} => Integer
    #   * {Types::GetCentralizationRuleForOrganizationOutput#created_region #created_region} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#last_update_time_stamp #last_update_time_stamp} => Integer
    #   * {Types::GetCentralizationRuleForOrganizationOutput#rule_health #rule_health} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#failure_reason #failure_reason} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#tag_propagation_status #tag_propagation_status} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#tag_propagation_failure_reason #tag_propagation_failure_reason} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#context_graph_status #context_graph_status} => String
    #   * {Types::GetCentralizationRuleForOrganizationOutput#centralization_rule #centralization_rule} => Types::CentralizationRule
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_centralization_rule_for_organization({
    #     rule_identifier: "RuleIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_name #=> String
    #   resp.rule_arn #=> String
    #   resp.creator_account_id #=> String
    #   resp.created_time_stamp #=> Integer
    #   resp.created_region #=> String
    #   resp.last_update_time_stamp #=> Integer
    #   resp.rule_health #=> String, one of "Healthy", "Unhealthy", "Provisioning"
    #   resp.failure_reason #=> String, one of "TRUSTED_ACCESS_NOT_ENABLED", "DESTINATION_ACCOUNT_NOT_IN_ORGANIZATION", "INTERNAL_SERVER_ERROR"
    #   resp.tag_propagation_status #=> String, one of "Healthy", "Unhealthy"
    #   resp.tag_propagation_failure_reason #=> String, one of "RoleNotAssumable", "RoleLacksPermissions"
    #   resp.context_graph_status #=> String, one of "Healthy", "Unhealthy", "Provisioning"
    #   resp.centralization_rule.source.regions #=> Array
    #   resp.centralization_rule.source.regions[0] #=> String
    #   resp.centralization_rule.source.scope #=> String
    #   resp.centralization_rule.source.source_logs_configuration.log_group_selection_criteria #=> String
    #   resp.centralization_rule.source.source_logs_configuration.data_source_selection_criteria #=> String
    #   resp.centralization_rule.source.source_logs_configuration.encrypted_log_group_strategy #=> String, one of "ALLOW", "SKIP"
    #   resp.centralization_rule.source.source_logs_configuration.centralize_with_data_protection #=> String, one of "ENABLED", "DISABLED"
    #   resp.centralization_rule.source.source_metrics_configuration.metrics_selection_criteria #=> String
    #   resp.centralization_rule.source.source_profiles_configuration.profiles_selection_criteria #=> String
    #   resp.centralization_rule.destination.region #=> String
    #   resp.centralization_rule.destination.account #=> String
    #   resp.centralization_rule.destination.destination_logs_configuration.logs_encryption_configuration.encryption_strategy #=> String, one of "CUSTOMER_MANAGED", "AWS_OWNED"
    #   resp.centralization_rule.destination.destination_logs_configuration.logs_encryption_configuration.kms_key_arn #=> String
    #   resp.centralization_rule.destination.destination_logs_configuration.logs_encryption_configuration.encryption_conflict_resolution_strategy #=> String, one of "ALLOW", "SKIP"
    #   resp.centralization_rule.destination.destination_logs_configuration.logs_encryption_configuration.encryption_scope #=> String, one of "ENCRYPTED_SOURCE_ONLY", "NEW_DESTINATION_LOG_GROUPS"
    #   resp.centralization_rule.destination.destination_logs_configuration.backup_configuration.region #=> String
    #   resp.centralization_rule.destination.destination_logs_configuration.backup_configuration.kms_key_arn #=> String
    #   resp.centralization_rule.destination.destination_logs_configuration.log_group_name_configuration.log_group_name_pattern #=> String
    #   resp.centralization_rule.destination.destination_logs_configuration.tag_propagation_configuration.destination_role_arn #=> String
    #   resp.centralization_rule.destination.destination_logs_configuration.tag_propagation_configuration.tag_conflict_resolution_strategy #=> String, one of "IN_SYNC", "ADD_ONLY", "UPDATE_SYNC"
    #   resp.centralization_rule.destination.destination_logs_configuration.log_group_deletion_protection #=> String, one of "ENABLED"
    #   resp.centralization_rule.destination.destination_metrics_configuration.backup_configuration.region #=> String
    #   resp.centralization_rule.destination.destination_profiles_configuration.backup_configuration.region #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetCentralizationRuleForOrganization AWS API Documentation
    #
    # @overload get_centralization_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def get_centralization_rule_for_organization(params = {}, options = {})
      req = build_request(:get_centralization_rule_for_organization, params)
      req.send_request(options)
    end

    # Retrieves the details of a connector.
    #
    # @option params [required, String] :connector_identifier
    #   The connector. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #
    # @return [Types::GetConnectorOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectorOutput#connector #connector} => Types::Connector
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connector({
    #     connector_identifier: "ConnectorIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connector.arn #=> String
    #   resp.connector.provider #=> String, one of "AZURE"
    #   resp.connector.connector_configuration.azure.tenant_identifier #=> String
    #   resp.connector.connector_configuration.azure.client_identifier #=> String
    #   resp.connector.role_arn #=> String
    #   resp.connector.name #=> String
    #   resp.connector.created_time_stamp #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnector AWS API Documentation
    #
    # @overload get_connector(params = {})
    # @param [Hash] params ({})
    def get_connector(params = {}, options = {})
      req = build_request(:get_connector, params)
      req.send_request(options)
    end

    # Retrieves the telemetry manifest of a connector and its current
    # version. If the connector has no telemetry manifest, this operation
    # returns a `ResourceNotFoundException`.
    #
    # @option params [required, String] :connector_identifier
    #   The connector. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #
    # @return [Types::GetConnectorTelemetryManifestOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectorTelemetryManifestOutput#manifest #manifest} => Types::TelemetryManifest
    #   * {Types::GetConnectorTelemetryManifestOutput#version #version} => Integer
    #   * {Types::GetConnectorTelemetryManifestOutput#last_update_time_stamp #last_update_time_stamp} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connector_telemetry_manifest({
    #     connector_identifier: "ConnectorIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.manifest.source.azure #=> Array
    #   resp.manifest.source.azure[0].telemetry_types #=> Array
    #   resp.manifest.source.azure[0].telemetry_types[0] #=> String, one of "ResourceLogs", "Metrics", "FlowLogs"
    #   resp.manifest.source.azure[0].scope.subscriptions.ids #=> Array
    #   resp.manifest.source.azure[0].scope.subscriptions.ids[0] #=> String
    #   resp.manifest.source.azure[0].scope.regions #=> Array
    #   resp.manifest.source.azure[0].scope.regions[0] #=> String
    #   resp.manifest.source.azure[0].scope.resource_types #=> Array
    #   resp.manifest.source.azure[0].scope.resource_types[0] #=> String
    #   resp.manifest.source.azure[0].scope.tag_filters #=> Array
    #   resp.manifest.source.azure[0].scope.tag_filters[0].key #=> String
    #   resp.manifest.source.azure[0].scope.tag_filters[0].values #=> Array
    #   resp.manifest.source.azure[0].scope.tag_filters[0].values[0] #=> String
    #   resp.manifest.source.azure[0].scope.resources #=> Array
    #   resp.manifest.source.azure[0].scope.resources[0].region #=> String
    #   resp.manifest.source.azure[0].scope.resources[0].resource_ids #=> Array
    #   resp.manifest.source.azure[0].scope.resources[0].resource_ids[0] #=> String
    #   resp.manifest.infrastructure.azure.subscription_id #=> String
    #   resp.manifest.infrastructure.azure.event_hubs #=> Array
    #   resp.manifest.infrastructure.azure.event_hubs[0].tier #=> String, one of "Standard", "Premium"
    #   resp.manifest.infrastructure.azure.event_hubs[0].partition_count #=> Integer
    #   resp.manifest.infrastructure.azure.flow_logs.customer_managed.storage_accounts #=> Array
    #   resp.manifest.infrastructure.azure.flow_logs.customer_managed.storage_accounts[0].region #=> String
    #   resp.manifest.infrastructure.azure.flow_logs.customer_managed.storage_accounts[0].storage_account_ids #=> Array
    #   resp.manifest.infrastructure.azure.flow_logs.customer_managed.storage_accounts[0].storage_account_ids[0] #=> String
    #   resp.manifest.infrastructure.azure.flow_logs.aws_managed.retention_days #=> Integer
    #   resp.version #=> Integer
    #   resp.last_update_time_stamp #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorTelemetryManifest AWS API Documentation
    #
    # @overload get_connector_telemetry_manifest(params = {})
    # @param [Hash] params ({})
    def get_connector_telemetry_manifest(params = {}, options = {})
      req = build_request(:get_connector_telemetry_manifest, params)
      req.send_request(options)
    end

    # Generates the artifacts that you use to create the infrastructure in
    # your cloud provider that delivers the telemetry declared in the
    # connector's telemetry manifest. This operation doesn't change any
    # resources in your cloud provider or in Amazon Web Services.
    #
    # @option params [required, String] :connector_identifier
    #   The connector whose telemetry manifest you want to generate the setup
    #   from. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #
    # @option params [String] :format
    #   The format of the setup artifacts. If you omit this value, the service
    #   uses the default format for the connector's provider (`BICEP` for an
    #   Azure connector). If the provider doesn't support the format, the
    #   service returns a `ValidationException`.
    #
    # @return [Types::GetConnectorTelemetrySetupOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectorTelemetrySetupOutput#artifacts #artifacts} => Array&lt;Types::SetupArtifact&gt;
    #   * {Types::GetConnectorTelemetrySetupOutput#required_permissions_to_apply #required_permissions_to_apply} => Array&lt;String&gt;
    #   * {Types::GetConnectorTelemetrySetupOutput#format #format} => String
    #   * {Types::GetConnectorTelemetrySetupOutput#provider #provider} => String
    #   * {Types::GetConnectorTelemetrySetupOutput#manifest_version #manifest_version} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connector_telemetry_setup({
    #     connector_identifier: "ConnectorIdentifier", # required
    #     format: "BICEP", # accepts BICEP
    #   })
    #
    # @example Response structure
    #
    #   resp.artifacts #=> Array
    #   resp.artifacts[0].file_name #=> String
    #   resp.artifacts[0].content #=> String
    #   resp.artifacts[0].format #=> String, one of "BICEP"
    #   resp.artifacts[0].content_type #=> String
    #   resp.required_permissions_to_apply #=> Array
    #   resp.required_permissions_to_apply[0] #=> String
    #   resp.format #=> String, one of "BICEP"
    #   resp.provider #=> String, one of "AZURE"
    #   resp.manifest_version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorTelemetrySetup AWS API Documentation
    #
    # @overload get_connector_telemetry_setup(params = {})
    # @param [Hash] params ({})
    def get_connector_telemetry_setup(params = {}, options = {})
      req = build_request(:get_connector_telemetry_setup, params)
      req.send_request(options)
    end

    # Returns the dataset integration for the caller's account in the
    # current region.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the dataset integration to retrieve.
    #
    # @return [Types::GetDatasetIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDatasetIntegrationOutput#arn #arn} => String
    #   * {Types::GetDatasetIntegrationOutput#role_arn #role_arn} => String
    #   * {Types::GetDatasetIntegrationOutput#created_at #created_at} => Time
    #   * {Types::GetDatasetIntegrationOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_dataset_integration({
    #     arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetDatasetIntegration AWS API Documentation
    #
    # @overload get_dataset_integration(params = {})
    # @param [Hash] params ({})
    def get_dataset_integration(params = {}, options = {})
      req = build_request(:get_dataset_integration, params)
      req.send_request(options)
    end

    # Retrieves information about a specific S3 Table integration, including
    # its configuration, status, and metadata.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the S3 Table integration to
    #   retrieve.
    #
    # @return [Types::GetS3TableIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetS3TableIntegrationOutput#arn #arn} => String
    #   * {Types::GetS3TableIntegrationOutput#role_arn #role_arn} => String
    #   * {Types::GetS3TableIntegrationOutput#status #status} => String
    #   * {Types::GetS3TableIntegrationOutput#encryption #encryption} => Types::Encryption
    #   * {Types::GetS3TableIntegrationOutput#destination_table_bucket_arn #destination_table_bucket_arn} => String
    #   * {Types::GetS3TableIntegrationOutput#created_time_stamp #created_time_stamp} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_s3_table_integration({
    #     arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.role_arn #=> String
    #   resp.status #=> String, one of "ACTIVE", "DELETING"
    #   resp.encryption.sse_algorithm #=> String, one of "aws:kms", "AES256"
    #   resp.encryption.kms_key_arn #=> String
    #   resp.destination_table_bucket_arn #=> String
    #   resp.created_time_stamp #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetS3TableIntegration AWS API Documentation
    #
    # @overload get_s3_table_integration(params = {})
    # @param [Hash] params ({})
    def get_s3_table_integration(params = {}, options = {})
      req = build_request(:get_s3_table_integration, params)
      req.send_request(options)
    end

    # Returns the current status of the resource tags for telemetry feature,
    # which enhances telemetry data with additional resource metadata from
    # Resource Explorer.
    #
    # @return [Types::GetTelemetryEnrichmentStatusOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTelemetryEnrichmentStatusOutput#status #status} => String
    #   * {Types::GetTelemetryEnrichmentStatusOutput#aws_resource_explorer_managed_view_arn #aws_resource_explorer_managed_view_arn} => String
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "Running", "Stopped", "Impaired"
    #   resp.aws_resource_explorer_managed_view_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryEnrichmentStatus AWS API Documentation
    #
    # @overload get_telemetry_enrichment_status(params = {})
    # @param [Hash] params ({})
    def get_telemetry_enrichment_status(params = {}, options = {})
      req = build_request(:get_telemetry_enrichment_status, params)
      req.send_request(options)
    end

    # Returns the current onboarding status of the telemetry config feature,
    # including the status of the feature and reason the feature failed to
    # start or stop.
    #
    # @return [Types::GetTelemetryEvaluationStatusOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTelemetryEvaluationStatusOutput#status #status} => String
    #   * {Types::GetTelemetryEvaluationStatusOutput#failure_reason #failure_reason} => String
    #   * {Types::GetTelemetryEvaluationStatusOutput#home_region #home_region} => String
    #   * {Types::GetTelemetryEvaluationStatusOutput#region_statuses #region_statuses} => Array&lt;Types::RegionStatus&gt;
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "NOT_STARTED", "STARTING", "FAILED_START", "RUNNING", "STOPPING", "FAILED_STOP", "STOPPED"
    #   resp.failure_reason #=> String
    #   resp.home_region #=> String
    #   resp.region_statuses #=> Array
    #   resp.region_statuses[0].region #=> String
    #   resp.region_statuses[0].status #=> String
    #   resp.region_statuses[0].failure_reason #=> String
    #   resp.region_statuses[0].rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryEvaluationStatus AWS API Documentation
    #
    # @overload get_telemetry_evaluation_status(params = {})
    # @param [Hash] params ({})
    def get_telemetry_evaluation_status(params = {}, options = {})
      req = build_request(:get_telemetry_evaluation_status, params)
      req.send_request(options)
    end

    # This returns the onboarding status of the telemetry configuration
    # feature for the organization. It can only be called by a Management
    # Account of an Amazon Web Services Organization or an assigned
    # Delegated Admin Account of Amazon CloudWatch telemetry config.
    #
    # @return [Types::GetTelemetryEvaluationStatusForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTelemetryEvaluationStatusForOrganizationOutput#status #status} => String
    #   * {Types::GetTelemetryEvaluationStatusForOrganizationOutput#failure_reason #failure_reason} => String
    #   * {Types::GetTelemetryEvaluationStatusForOrganizationOutput#home_region #home_region} => String
    #   * {Types::GetTelemetryEvaluationStatusForOrganizationOutput#region_statuses #region_statuses} => Array&lt;Types::RegionStatus&gt;
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "NOT_STARTED", "STARTING", "FAILED_START", "RUNNING", "STOPPING", "FAILED_STOP", "STOPPED"
    #   resp.failure_reason #=> String
    #   resp.home_region #=> String
    #   resp.region_statuses #=> Array
    #   resp.region_statuses[0].region #=> String
    #   resp.region_statuses[0].status #=> String
    #   resp.region_statuses[0].failure_reason #=> String
    #   resp.region_statuses[0].rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryEvaluationStatusForOrganization AWS API Documentation
    #
    # @overload get_telemetry_evaluation_status_for_organization(params = {})
    # @param [Hash] params ({})
    def get_telemetry_evaluation_status_for_organization(params = {}, options = {})
      req = build_request(:get_telemetry_evaluation_status_for_organization, params)
      req.send_request(options)
    end

    # Retrieves information about a specific telemetry pipeline, including
    # its configuration, status, and metadata.
    #
    # @option params [required, String] :pipeline_identifier
    #   The identifier (name or ARN) of the telemetry pipeline to retrieve.
    #
    # @return [Types::GetTelemetryPipelineOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTelemetryPipelineOutput#pipeline #pipeline} => Types::TelemetryPipeline
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_telemetry_pipeline({
    #     pipeline_identifier: "TelemetryPipelineIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.pipeline.created_time_stamp #=> Integer
    #   resp.pipeline.last_update_time_stamp #=> Integer
    #   resp.pipeline.arn #=> String
    #   resp.pipeline.name #=> String
    #   resp.pipeline.configuration.body #=> String
    #   resp.pipeline.status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED"
    #   resp.pipeline.status_reason.description #=> String
    #   resp.pipeline.tags #=> Hash
    #   resp.pipeline.tags["String"] #=> String
    #   resp.pipeline.last_refresh_time_stamp #=> Integer
    #   resp.pipeline.source_progress.active #=> Integer
    #   resp.pipeline.source_progress.total #=> Integer
    #   resp.pipeline.configuration_summary.sources #=> Array
    #   resp.pipeline.configuration_summary.sources[0].type #=> String
    #   resp.pipeline.configuration_summary.data_sources #=> Array
    #   resp.pipeline.configuration_summary.data_sources[0].name #=> String
    #   resp.pipeline.configuration_summary.data_sources[0].type #=> String
    #   resp.pipeline.configuration_summary.processors #=> Array
    #   resp.pipeline.configuration_summary.processors[0] #=> String
    #   resp.pipeline.configuration_summary.processor_count #=> Integer
    #   resp.pipeline.configuration_summary.sinks #=> Array
    #   resp.pipeline.configuration_summary.sinks[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryPipeline AWS API Documentation
    #
    # @overload get_telemetry_pipeline(params = {})
    # @param [Hash] params ({})
    def get_telemetry_pipeline(params = {}, options = {})
      req = build_request(:get_telemetry_pipeline, params)
      req.send_request(options)
    end

    # Retrieves the details of a specific telemetry rule in your account.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the telemetry rule to retrieve.
    #
    # @return [Types::GetTelemetryRuleOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTelemetryRuleOutput#rule_name #rule_name} => String
    #   * {Types::GetTelemetryRuleOutput#rule_arn #rule_arn} => String
    #   * {Types::GetTelemetryRuleOutput#created_time_stamp #created_time_stamp} => Integer
    #   * {Types::GetTelemetryRuleOutput#last_update_time_stamp #last_update_time_stamp} => Integer
    #   * {Types::GetTelemetryRuleOutput#telemetry_rule #telemetry_rule} => Types::TelemetryRule
    #   * {Types::GetTelemetryRuleOutput#home_region #home_region} => String
    #   * {Types::GetTelemetryRuleOutput#is_replicated #is_replicated} => Boolean
    #   * {Types::GetTelemetryRuleOutput#region_statuses #region_statuses} => Array&lt;Types::RegionStatus&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_telemetry_rule({
    #     rule_identifier: "RuleIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_name #=> String
    #   resp.rule_arn #=> String
    #   resp.created_time_stamp #=> Integer
    #   resp.last_update_time_stamp #=> Integer
    #   resp.telemetry_rule.resource_type #=> String, one of "AWS::EC2::Instance", "AWS::EC2::VPC", "AWS::Lambda::Function", "AWS::CloudTrail", "AWS::EKS::Cluster", "AWS::WAFv2::WebACL", "AWS::ElasticLoadBalancingV2::LoadBalancer", "AWS::Route53Resolver::ResolverEndpoint", "AWS::BedrockAgentCore::Runtime", "AWS::BedrockAgentCore::Browser", "AWS::BedrockAgentCore::CodeInterpreter", "AWS::BedrockAgentCore::Gateway", "AWS::BedrockAgentCore::Memory", "AWS::BedrockAgentCore::WorkloadIdentity", "AWS::BedrockAgentCore::PaymentManager", "AWS::SecurityHub::Hub", "AWS::CloudFront::Distribution", "AWS::SecurityHub::HubV2", "AWS::CloudWatch::OTelEnrichment", "AWS::MSK::Cluster", "AWS::S3::Bucket", "AWS::Bedrock::KnowledgeBase", "AWS::XRay::TransactionSearchConfig", "AWS::CloudWatchOmni", "AWS::NetworkFirewall::Firewall", "AWS::Config::ConfigurationRecorder"
    #   resp.telemetry_rule.telemetry_type #=> String, one of "Logs", "Metrics", "Traces", "Insights"
    #   resp.telemetry_rule.telemetry_source_types #=> Array
    #   resp.telemetry_rule.telemetry_source_types[0] #=> String, one of "VPC_FLOW_LOGS", "ROUTE53_RESOLVER_QUERY_LOGS", "EKS_AUDIT_LOGS", "EKS_AUTHENTICATOR_LOGS", "EKS_CONTROLLER_MANAGER_LOGS", "EKS_SCHEDULER_LOGS", "EKS_API_LOGS"
    #   resp.telemetry_rule.destination_configuration.destination_type #=> String, one of "cloud-watch-logs"
    #   resp.telemetry_rule.destination_configuration.destination_pattern #=> String
    #   resp.telemetry_rule.destination_configuration.retention_in_days #=> Integer
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.log_format #=> String
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.traffic_type #=> String
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.max_aggregation_interval #=> Integer
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications #=> Array
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications[0].resource_type #=> String, one of "network-interface", "instance", "auto-scaling-group"
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications[0].tag_keys #=> Array
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications[0].tag_keys[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].name #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].field #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].equals #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].equals[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].starts_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].starts_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].ends_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].ends_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_equals #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_equals[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_starts_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_starts_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_ends_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_ends_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.elb_load_balancer_logging_parameters.output_format #=> String, one of "plain", "json"
    #   resp.telemetry_rule.destination_configuration.elb_load_balancer_logging_parameters.field_delimiter #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields #=> Array
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].single_header.name #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].uri_path #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].query_string #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].method #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters #=> Array
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].behavior #=> String, one of "KEEP", "DROP"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].requirement #=> String, one of "MEETS_ALL", "MEETS_ANY"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].conditions #=> Array
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].conditions[0].action_condition.action #=> String, one of "ALLOW", "BLOCK", "COUNT", "CAPTCHA", "CHALLENGE", "EXCLUDED_AS_COUNT"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].conditions[0].label_name_condition.label_name #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.default_behavior #=> String, one of "KEEP", "DROP"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.log_type #=> String, one of "WAF_LOGS"
    #   resp.telemetry_rule.destination_configuration.log_delivery_parameters.log_types #=> Array
    #   resp.telemetry_rule.destination_configuration.log_delivery_parameters.log_types[0] #=> String, one of "APPLICATION_LOGS", "USAGE_LOGS", "SECURITY_FINDING_LOGS", "ACCESS_LOGS", "CONNECTION_LOGS", "S3_SERVER_ACCESS_LOGS", "ALB_ACCESS_LOGS", "ALB_CONNECTION_LOGS", "ALB_HEALTH_CHECK_LOGS", "FLOW_LOGS", "ALERT_LOGS", "TLS_LOGS", "AWS_CONFIG_CONFIGURATION_ITEM_LOGS"
    #   resp.telemetry_rule.destination_configuration.msk_monitoring_parameters.enhanced_monitoring #=> String, one of "DEFAULT", "PER_BROKER", "PER_TOPIC_PER_BROKER", "PER_TOPIC_PER_PARTITION"
    #   resp.telemetry_rule.destination_configuration.kms_key_arn #=> String
    #   resp.telemetry_rule.scope #=> String
    #   resp.telemetry_rule.selection_criteria #=> String
    #   resp.telemetry_rule.allow_field_updates #=> Boolean
    #   resp.telemetry_rule.regions #=> Array
    #   resp.telemetry_rule.regions[0] #=> String
    #   resp.telemetry_rule.all_regions #=> Boolean
    #   resp.home_region #=> String
    #   resp.is_replicated #=> Boolean
    #   resp.region_statuses #=> Array
    #   resp.region_statuses[0].region #=> String
    #   resp.region_statuses[0].status #=> String
    #   resp.region_statuses[0].failure_reason #=> String
    #   resp.region_statuses[0].rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryRule AWS API Documentation
    #
    # @overload get_telemetry_rule(params = {})
    # @param [Hash] params ({})
    def get_telemetry_rule(params = {}, options = {})
      req = build_request(:get_telemetry_rule, params)
      req.send_request(options)
    end

    # Retrieves the details of a specific organization telemetry rule. This
    # operation can only be called by the organization's management account
    # or a delegated administrator account.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the organization telemetry rule to
    #   retrieve.
    #
    # @return [Types::GetTelemetryRuleForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTelemetryRuleForOrganizationOutput#rule_name #rule_name} => String
    #   * {Types::GetTelemetryRuleForOrganizationOutput#rule_arn #rule_arn} => String
    #   * {Types::GetTelemetryRuleForOrganizationOutput#created_time_stamp #created_time_stamp} => Integer
    #   * {Types::GetTelemetryRuleForOrganizationOutput#last_update_time_stamp #last_update_time_stamp} => Integer
    #   * {Types::GetTelemetryRuleForOrganizationOutput#telemetry_rule #telemetry_rule} => Types::TelemetryRule
    #   * {Types::GetTelemetryRuleForOrganizationOutput#home_region #home_region} => String
    #   * {Types::GetTelemetryRuleForOrganizationOutput#is_replicated #is_replicated} => Boolean
    #   * {Types::GetTelemetryRuleForOrganizationOutput#region_statuses #region_statuses} => Array&lt;Types::RegionStatus&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_telemetry_rule_for_organization({
    #     rule_identifier: "RuleIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_name #=> String
    #   resp.rule_arn #=> String
    #   resp.created_time_stamp #=> Integer
    #   resp.last_update_time_stamp #=> Integer
    #   resp.telemetry_rule.resource_type #=> String, one of "AWS::EC2::Instance", "AWS::EC2::VPC", "AWS::Lambda::Function", "AWS::CloudTrail", "AWS::EKS::Cluster", "AWS::WAFv2::WebACL", "AWS::ElasticLoadBalancingV2::LoadBalancer", "AWS::Route53Resolver::ResolverEndpoint", "AWS::BedrockAgentCore::Runtime", "AWS::BedrockAgentCore::Browser", "AWS::BedrockAgentCore::CodeInterpreter", "AWS::BedrockAgentCore::Gateway", "AWS::BedrockAgentCore::Memory", "AWS::BedrockAgentCore::WorkloadIdentity", "AWS::BedrockAgentCore::PaymentManager", "AWS::SecurityHub::Hub", "AWS::CloudFront::Distribution", "AWS::SecurityHub::HubV2", "AWS::CloudWatch::OTelEnrichment", "AWS::MSK::Cluster", "AWS::S3::Bucket", "AWS::Bedrock::KnowledgeBase", "AWS::XRay::TransactionSearchConfig", "AWS::CloudWatchOmni", "AWS::NetworkFirewall::Firewall", "AWS::Config::ConfigurationRecorder"
    #   resp.telemetry_rule.telemetry_type #=> String, one of "Logs", "Metrics", "Traces", "Insights"
    #   resp.telemetry_rule.telemetry_source_types #=> Array
    #   resp.telemetry_rule.telemetry_source_types[0] #=> String, one of "VPC_FLOW_LOGS", "ROUTE53_RESOLVER_QUERY_LOGS", "EKS_AUDIT_LOGS", "EKS_AUTHENTICATOR_LOGS", "EKS_CONTROLLER_MANAGER_LOGS", "EKS_SCHEDULER_LOGS", "EKS_API_LOGS"
    #   resp.telemetry_rule.destination_configuration.destination_type #=> String, one of "cloud-watch-logs"
    #   resp.telemetry_rule.destination_configuration.destination_pattern #=> String
    #   resp.telemetry_rule.destination_configuration.retention_in_days #=> Integer
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.log_format #=> String
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.traffic_type #=> String
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.max_aggregation_interval #=> Integer
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications #=> Array
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications[0].resource_type #=> String, one of "network-interface", "instance", "auto-scaling-group"
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications[0].tag_keys #=> Array
    #   resp.telemetry_rule.destination_configuration.vpc_flow_log_parameters.tag_field_specifications[0].tag_keys[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].name #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].field #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].equals #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].equals[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].starts_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].starts_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].ends_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].ends_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_equals #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_equals[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_starts_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_starts_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_ends_with #=> Array
    #   resp.telemetry_rule.destination_configuration.cloudtrail_parameters.advanced_event_selectors[0].field_selectors[0].not_ends_with[0] #=> String
    #   resp.telemetry_rule.destination_configuration.elb_load_balancer_logging_parameters.output_format #=> String, one of "plain", "json"
    #   resp.telemetry_rule.destination_configuration.elb_load_balancer_logging_parameters.field_delimiter #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields #=> Array
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].single_header.name #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].uri_path #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].query_string #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.redacted_fields[0].method #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters #=> Array
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].behavior #=> String, one of "KEEP", "DROP"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].requirement #=> String, one of "MEETS_ALL", "MEETS_ANY"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].conditions #=> Array
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].conditions[0].action_condition.action #=> String, one of "ALLOW", "BLOCK", "COUNT", "CAPTCHA", "CHALLENGE", "EXCLUDED_AS_COUNT"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.filters[0].conditions[0].label_name_condition.label_name #=> String
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.logging_filter.default_behavior #=> String, one of "KEEP", "DROP"
    #   resp.telemetry_rule.destination_configuration.waf_logging_parameters.log_type #=> String, one of "WAF_LOGS"
    #   resp.telemetry_rule.destination_configuration.log_delivery_parameters.log_types #=> Array
    #   resp.telemetry_rule.destination_configuration.log_delivery_parameters.log_types[0] #=> String, one of "APPLICATION_LOGS", "USAGE_LOGS", "SECURITY_FINDING_LOGS", "ACCESS_LOGS", "CONNECTION_LOGS", "S3_SERVER_ACCESS_LOGS", "ALB_ACCESS_LOGS", "ALB_CONNECTION_LOGS", "ALB_HEALTH_CHECK_LOGS", "FLOW_LOGS", "ALERT_LOGS", "TLS_LOGS", "AWS_CONFIG_CONFIGURATION_ITEM_LOGS"
    #   resp.telemetry_rule.destination_configuration.msk_monitoring_parameters.enhanced_monitoring #=> String, one of "DEFAULT", "PER_BROKER", "PER_TOPIC_PER_BROKER", "PER_TOPIC_PER_PARTITION"
    #   resp.telemetry_rule.destination_configuration.kms_key_arn #=> String
    #   resp.telemetry_rule.scope #=> String
    #   resp.telemetry_rule.selection_criteria #=> String
    #   resp.telemetry_rule.allow_field_updates #=> Boolean
    #   resp.telemetry_rule.regions #=> Array
    #   resp.telemetry_rule.regions[0] #=> String
    #   resp.telemetry_rule.all_regions #=> Boolean
    #   resp.home_region #=> String
    #   resp.is_replicated #=> Boolean
    #   resp.region_statuses #=> Array
    #   resp.region_statuses[0].region #=> String
    #   resp.region_statuses[0].status #=> String
    #   resp.region_statuses[0].failure_reason #=> String
    #   resp.region_statuses[0].rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryRuleForOrganization AWS API Documentation
    #
    # @overload get_telemetry_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def get_telemetry_rule_for_organization(params = {}, options = {})
      req = build_request(:get_telemetry_rule_for_organization, params)
      req.send_request(options)
    end

    # Returns the details of a third-party telemetry enrichment, including
    # its status and source configuration.
    #
    # @option params [required, String] :telemetry_enrichment_identifier
    #   The identifier of the enrichment to return. You can specify one of the
    #   following:
    #
    #   * The name of the enrichment.
    #
    #   * The Amazon Resource Name (ARN) of the enrichment.
    #
    # @return [Types::GetThirdPartyTelemetryEnrichmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetThirdPartyTelemetryEnrichmentOutput#arn #arn} => String
    #   * {Types::GetThirdPartyTelemetryEnrichmentOutput#name #name} => String
    #   * {Types::GetThirdPartyTelemetryEnrichmentOutput#status #status} => String
    #   * {Types::GetThirdPartyTelemetryEnrichmentOutput#status_reason #status_reason} => String
    #   * {Types::GetThirdPartyTelemetryEnrichmentOutput#telemetry_source_configuration #telemetry_source_configuration} => Types::TelemetrySourceConfigurationOutput
    #   * {Types::GetThirdPartyTelemetryEnrichmentOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_third_party_telemetry_enrichment({
    #     telemetry_enrichment_identifier: "ThirdPartyTelemetryEnrichmentIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.status #=> String, one of "Initializing", "Running", "Stopped", "Impaired"
    #   resp.status_reason #=> String
    #   resp.telemetry_source_configuration.azure.aws_config_connector_arn #=> String
    #   resp.telemetry_source_configuration.azure.service_linked_recorder_arn #=> String
    #   resp.tags #=> Hash
    #   resp.tags["String"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetThirdPartyTelemetryEnrichment AWS API Documentation
    #
    # @overload get_third_party_telemetry_enrichment(params = {})
    # @param [Hash] params ({})
    def get_third_party_telemetry_enrichment(params = {}, options = {})
      req = build_request(:get_third_party_telemetry_enrichment, params)
      req.send_request(options)
    end

    # Lists all centralization rules in your organization. This operation
    # can only be called by the organization's management account or a
    # delegated administrator account.
    #
    # @option params [String] :rule_name_prefix
    #   A string to filter organization centralization rules whose names begin
    #   with the specified prefix.
    #
    # @option params [Boolean] :all_regions
    #   A flag determining whether to return organization centralization rules
    #   from all regions or only the current region.
    #
    # @option params [Integer] :max_results
    #   The maximum number of organization centralization rules to return in a
    #   single call.
    #
    # @option params [String] :next_token
    #   The token for the next set of results. A previous call generates this
    #   token.
    #
    # @return [Types::ListCentralizationRulesForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCentralizationRulesForOrganizationOutput#centralization_rule_summaries #centralization_rule_summaries} => Array&lt;Types::CentralizationRuleSummary&gt;
    #   * {Types::ListCentralizationRulesForOrganizationOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_centralization_rules_for_organization({
    #     rule_name_prefix: "ListCentralizationRulesForOrganizationInputRuleNamePrefixString",
    #     all_regions: false,
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.centralization_rule_summaries #=> Array
    #   resp.centralization_rule_summaries[0].rule_name #=> String
    #   resp.centralization_rule_summaries[0].rule_arn #=> String
    #   resp.centralization_rule_summaries[0].creator_account_id #=> String
    #   resp.centralization_rule_summaries[0].created_time_stamp #=> Integer
    #   resp.centralization_rule_summaries[0].created_region #=> String
    #   resp.centralization_rule_summaries[0].last_update_time_stamp #=> Integer
    #   resp.centralization_rule_summaries[0].rule_health #=> String, one of "Healthy", "Unhealthy", "Provisioning"
    #   resp.centralization_rule_summaries[0].failure_reason #=> String, one of "TRUSTED_ACCESS_NOT_ENABLED", "DESTINATION_ACCOUNT_NOT_IN_ORGANIZATION", "INTERNAL_SERVER_ERROR"
    #   resp.centralization_rule_summaries[0].tag_propagation_status #=> String, one of "Healthy", "Unhealthy"
    #   resp.centralization_rule_summaries[0].tag_propagation_failure_reason #=> String, one of "RoleNotAssumable", "RoleLacksPermissions"
    #   resp.centralization_rule_summaries[0].context_graph_status #=> String, one of "Healthy", "Unhealthy", "Provisioning"
    #   resp.centralization_rule_summaries[0].destination_account_id #=> String
    #   resp.centralization_rule_summaries[0].destination_region #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListCentralizationRulesForOrganization AWS API Documentation
    #
    # @overload list_centralization_rules_for_organization(params = {})
    # @param [Hash] params ({})
    def list_centralization_rules_for_organization(params = {}, options = {})
      req = build_request(:list_centralization_rules_for_organization, params)
      req.send_request(options)
    end

    # Lists the connectors in the account and Region. This operation returns
    # results in pages. To get the next page, pass the returned `NextToken`
    # in the next call. We recommend that you use pagination to ensure that
    # the operation returns quickly and successfully.
    #
    # @option params [Integer] :max_results
    #   The maximum number of connectors to return in one call. The default is
    #   100.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, returned by a previous call.
    #
    # @return [Types::ListConnectorsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListConnectorsOutput#connector_summaries #connector_summaries} => Array&lt;Types::ConnectorSummary&gt;
    #   * {Types::ListConnectorsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_connectors({
    #     max_results: 1,
    #     next_token: "ConnectorNextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.connector_summaries #=> Array
    #   resp.connector_summaries[0].arn #=> String
    #   resp.connector_summaries[0].provider #=> String, one of "AZURE"
    #   resp.connector_summaries[0].name #=> String
    #   resp.connector_summaries[0].created_time_stamp #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListConnectors AWS API Documentation
    #
    # @overload list_connectors(params = {})
    # @param [Hash] params ({})
    def list_connectors(params = {}, options = {})
      req = build_request(:list_connectors, params)
      req.send_request(options)
    end

    # Returns the dataset integrations in your account.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next set of results. A previous call generates this
    #   token.
    #
    # @return [Types::ListDatasetIntegrationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDatasetIntegrationsOutput#dataset_integration_summaries #dataset_integration_summaries} => Array&lt;Types::DatasetIntegrationSummary&gt;
    #   * {Types::ListDatasetIntegrationsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_dataset_integrations({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.dataset_integration_summaries #=> Array
    #   resp.dataset_integration_summaries[0].arn #=> String
    #   resp.dataset_integration_summaries[0].role_arn #=> String
    #   resp.dataset_integration_summaries[0].created_at #=> Time
    #   resp.dataset_integration_summaries[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListDatasetIntegrations AWS API Documentation
    #
    # @overload list_dataset_integrations(params = {})
    # @param [Hash] params ({})
    def list_dataset_integrations(params = {}, options = {})
      req = build_request(:list_dataset_integrations, params)
      req.send_request(options)
    end

    # Returns a list of telemetry configurations for Amazon Web Services
    # resources supported by telemetry config. For more information, see
    # [Auditing CloudWatch telemetry configurations][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/telemetry-config-cloudwatch.html
    #
    # @option params [String] :resource_identifier_prefix
    #   A string used to filter resources which have a `ResourceIdentifier`
    #   starting with the `ResourceIdentifierPrefix`.
    #
    # @option params [Array<String>] :resource_types
    #   A list of resource types used to filter resources supported by
    #   telemetry config. If this parameter is provided, the service returns
    #   the resources in the same order as specified in the request. Currently
    #   supported resource types for discovery are:
    #
    #   * `AWS::EC2::Instance`
    #
    #   * `AWS::EC2::VPC`
    #
    #   * `AWS::Lambda::Function`
    #
    #   * `AWS::EKS::Cluster`
    #
    #   * `AWS::WAFv2::WebACL`
    #
    #   * `AWS::ElasticLoadBalancingV2::LoadBalancer` (Network Load Balancers
    #     only)
    #
    # @option params [Hash<String,String>] :telemetry_configuration_state
    #   A key-value pair to filter resources based on the telemetry type and
    #   the state of the telemetry configuration. The key is the telemetry
    #   type and the value is the state.
    #
    # @option params [Hash<String,String>] :resource_tags
    #   A key-value pair to filter resources based on tags associated with the
    #   resource. For more information about tags, see [What are tags?][1]
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/what-are-tags.html
    #
    # @option params [Integer] :max_results
    #   A number field used to limit the number of results within the returned
    #   list.
    #
    # @option params [String] :next_token
    #   The token for the next set of items to return. A previous call
    #   generates this token.
    #
    # @return [Types::ListResourceTelemetryOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListResourceTelemetryOutput#telemetry_configurations #telemetry_configurations} => Array&lt;Types::TelemetryConfiguration&gt;
    #   * {Types::ListResourceTelemetryOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_resource_telemetry({
    #     resource_identifier_prefix: "ResourceIdentifierPrefix",
    #     resource_types: ["AWS::EC2::Instance"], # accepts AWS::EC2::Instance, AWS::EC2::VPC, AWS::Lambda::Function, AWS::CloudTrail, AWS::EKS::Cluster, AWS::WAFv2::WebACL, AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Route53Resolver::ResolverEndpoint, AWS::BedrockAgentCore::Runtime, AWS::BedrockAgentCore::Browser, AWS::BedrockAgentCore::CodeInterpreter, AWS::BedrockAgentCore::Gateway, AWS::BedrockAgentCore::Memory, AWS::BedrockAgentCore::WorkloadIdentity, AWS::BedrockAgentCore::PaymentManager, AWS::SecurityHub::Hub, AWS::CloudFront::Distribution, AWS::SecurityHub::HubV2, AWS::CloudWatch::OTelEnrichment, AWS::MSK::Cluster, AWS::S3::Bucket, AWS::Bedrock::KnowledgeBase, AWS::XRay::TransactionSearchConfig, AWS::CloudWatchOmni, AWS::NetworkFirewall::Firewall, AWS::Config::ConfigurationRecorder
    #     telemetry_configuration_state: {
    #       "Logs" => "Enabled", # accepts Enabled, Disabled, NotApplicable
    #     },
    #     resource_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.telemetry_configurations #=> Array
    #   resp.telemetry_configurations[0].account_identifier #=> String
    #   resp.telemetry_configurations[0].telemetry_configuration_state #=> Hash
    #   resp.telemetry_configurations[0].telemetry_configuration_state["TelemetryType"] #=> String, one of "Enabled", "Disabled", "NotApplicable"
    #   resp.telemetry_configurations[0].resource_type #=> String, one of "AWS::EC2::Instance", "AWS::EC2::VPC", "AWS::Lambda::Function", "AWS::CloudTrail", "AWS::EKS::Cluster", "AWS::WAFv2::WebACL", "AWS::ElasticLoadBalancingV2::LoadBalancer", "AWS::Route53Resolver::ResolverEndpoint", "AWS::BedrockAgentCore::Runtime", "AWS::BedrockAgentCore::Browser", "AWS::BedrockAgentCore::CodeInterpreter", "AWS::BedrockAgentCore::Gateway", "AWS::BedrockAgentCore::Memory", "AWS::BedrockAgentCore::WorkloadIdentity", "AWS::BedrockAgentCore::PaymentManager", "AWS::SecurityHub::Hub", "AWS::CloudFront::Distribution", "AWS::SecurityHub::HubV2", "AWS::CloudWatch::OTelEnrichment", "AWS::MSK::Cluster", "AWS::S3::Bucket", "AWS::Bedrock::KnowledgeBase", "AWS::XRay::TransactionSearchConfig", "AWS::CloudWatchOmni", "AWS::NetworkFirewall::Firewall", "AWS::Config::ConfigurationRecorder"
    #   resp.telemetry_configurations[0].resource_identifier #=> String
    #   resp.telemetry_configurations[0].resource_tags #=> Hash
    #   resp.telemetry_configurations[0].resource_tags["String"] #=> String
    #   resp.telemetry_configurations[0].last_update_time_stamp #=> Integer
    #   resp.telemetry_configurations[0].telemetry_source_type #=> String, one of "VPC_FLOW_LOGS", "ROUTE53_RESOLVER_QUERY_LOGS", "EKS_AUDIT_LOGS", "EKS_AUTHENTICATOR_LOGS", "EKS_CONTROLLER_MANAGER_LOGS", "EKS_SCHEDULER_LOGS", "EKS_API_LOGS"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourceTelemetry AWS API Documentation
    #
    # @overload list_resource_telemetry(params = {})
    # @param [Hash] params ({})
    def list_resource_telemetry(params = {}, options = {})
      req = build_request(:list_resource_telemetry, params)
      req.send_request(options)
    end

    # Returns a list of telemetry configurations for Amazon Web Services
    # resources supported by telemetry config in the organization.
    #
    # @option params [Array<String>] :account_identifiers
    #   A list of Amazon Web Services accounts used to filter the resources to
    #   those associated with the specified accounts.
    #
    # @option params [String] :resource_identifier_prefix
    #   A string used to filter resources in the organization which have a
    #   `ResourceIdentifier` starting with the `ResourceIdentifierPrefix`.
    #
    # @option params [Array<String>] :resource_types
    #   A list of resource types used to filter resources in the organization.
    #   If this parameter is provided, the service returns the resources in
    #   the same order as specified in the request. Currently supported
    #   resource types for discovery are:
    #
    #   * `AWS::EC2::Instance`
    #
    #   * `AWS::EC2::VPC`
    #
    #   * `AWS::Lambda::Function`
    #
    #   * `AWS::EKS::Cluster`
    #
    #   * `AWS::WAFv2::WebACL`
    #
    #   * `AWS::ElasticLoadBalancingV2::LoadBalancer` (Network Load Balancers
    #     only)
    #
    # @option params [Hash<String,String>] :telemetry_configuration_state
    #   A key-value pair to filter resources in the organization based on the
    #   telemetry type and the state of the telemetry configuration. The key
    #   is the telemetry type and the value is the state.
    #
    # @option params [Hash<String,String>] :resource_tags
    #   A key-value pair to filter resources in the organization based on tags
    #   associated with the resource. Fore more information about tags, see
    #   [What are tags?][1]
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/what-are-tags.html
    #
    # @option params [Integer] :max_results
    #   A number field used to limit the number of results within the returned
    #   list.
    #
    # @option params [String] :next_token
    #   The token for the next set of items to return. A previous call
    #   provides this token.
    #
    # @return [Types::ListResourceTelemetryForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListResourceTelemetryForOrganizationOutput#telemetry_configurations #telemetry_configurations} => Array&lt;Types::TelemetryConfiguration&gt;
    #   * {Types::ListResourceTelemetryForOrganizationOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_resource_telemetry_for_organization({
    #     account_identifiers: ["AccountIdentifier"],
    #     resource_identifier_prefix: "ResourceIdentifierPrefix",
    #     resource_types: ["AWS::EC2::Instance"], # accepts AWS::EC2::Instance, AWS::EC2::VPC, AWS::Lambda::Function, AWS::CloudTrail, AWS::EKS::Cluster, AWS::WAFv2::WebACL, AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Route53Resolver::ResolverEndpoint, AWS::BedrockAgentCore::Runtime, AWS::BedrockAgentCore::Browser, AWS::BedrockAgentCore::CodeInterpreter, AWS::BedrockAgentCore::Gateway, AWS::BedrockAgentCore::Memory, AWS::BedrockAgentCore::WorkloadIdentity, AWS::BedrockAgentCore::PaymentManager, AWS::SecurityHub::Hub, AWS::CloudFront::Distribution, AWS::SecurityHub::HubV2, AWS::CloudWatch::OTelEnrichment, AWS::MSK::Cluster, AWS::S3::Bucket, AWS::Bedrock::KnowledgeBase, AWS::XRay::TransactionSearchConfig, AWS::CloudWatchOmni, AWS::NetworkFirewall::Firewall, AWS::Config::ConfigurationRecorder
    #     telemetry_configuration_state: {
    #       "Logs" => "Enabled", # accepts Enabled, Disabled, NotApplicable
    #     },
    #     resource_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.telemetry_configurations #=> Array
    #   resp.telemetry_configurations[0].account_identifier #=> String
    #   resp.telemetry_configurations[0].telemetry_configuration_state #=> Hash
    #   resp.telemetry_configurations[0].telemetry_configuration_state["TelemetryType"] #=> String, one of "Enabled", "Disabled", "NotApplicable"
    #   resp.telemetry_configurations[0].resource_type #=> String, one of "AWS::EC2::Instance", "AWS::EC2::VPC", "AWS::Lambda::Function", "AWS::CloudTrail", "AWS::EKS::Cluster", "AWS::WAFv2::WebACL", "AWS::ElasticLoadBalancingV2::LoadBalancer", "AWS::Route53Resolver::ResolverEndpoint", "AWS::BedrockAgentCore::Runtime", "AWS::BedrockAgentCore::Browser", "AWS::BedrockAgentCore::CodeInterpreter", "AWS::BedrockAgentCore::Gateway", "AWS::BedrockAgentCore::Memory", "AWS::BedrockAgentCore::WorkloadIdentity", "AWS::BedrockAgentCore::PaymentManager", "AWS::SecurityHub::Hub", "AWS::CloudFront::Distribution", "AWS::SecurityHub::HubV2", "AWS::CloudWatch::OTelEnrichment", "AWS::MSK::Cluster", "AWS::S3::Bucket", "AWS::Bedrock::KnowledgeBase", "AWS::XRay::TransactionSearchConfig", "AWS::CloudWatchOmni", "AWS::NetworkFirewall::Firewall", "AWS::Config::ConfigurationRecorder"
    #   resp.telemetry_configurations[0].resource_identifier #=> String
    #   resp.telemetry_configurations[0].resource_tags #=> Hash
    #   resp.telemetry_configurations[0].resource_tags["String"] #=> String
    #   resp.telemetry_configurations[0].last_update_time_stamp #=> Integer
    #   resp.telemetry_configurations[0].telemetry_source_type #=> String, one of "VPC_FLOW_LOGS", "ROUTE53_RESOLVER_QUERY_LOGS", "EKS_AUDIT_LOGS", "EKS_AUTHENTICATOR_LOGS", "EKS_CONTROLLER_MANAGER_LOGS", "EKS_SCHEDULER_LOGS", "EKS_API_LOGS"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourceTelemetryForOrganization AWS API Documentation
    #
    # @overload list_resource_telemetry_for_organization(params = {})
    # @param [Hash] params ({})
    def list_resource_telemetry_for_organization(params = {}, options = {})
      req = build_request(:list_resource_telemetry_for_organization, params)
      req.send_request(options)
    end

    # Lists resources in your cloud provider that the connector can access,
    # such as management groups, subscriptions, resource types, Regions,
    # resources, and Event Hubs. Use the results to build a telemetry
    # manifest. This operation returns results in pages. To get the next
    # page, pass the returned `NextToken` in the next call. We recommend
    # that you use pagination to ensure that the operation returns quickly
    # and successfully.
    #
    # @option params [required, String] :connector_identifier
    #   The connector to use for the query. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #
    # @option params [required, Types::ConnectorQuery] :selector
    #   What to list: one cloud provider, and one type of resource in that
    #   provider.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one call. For an
    #   `EventHubs` query, a page can contain more results than this value.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, returned by a previous call.
    #
    # @return [Types::ListResourcesByConnectorOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListResourcesByConnectorOutput#results #results} => Types::ConnectorQueryResults
    #   * {Types::ListResourcesByConnectorOutput#next_token #next_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_resources_by_connector({
    #     connector_identifier: "ConnectorIdentifier", # required
    #     selector: { # required
    #       azure: {
    #         management_groups: {
    #           parent_management_group_id: "AzureManagementGroupId",
    #         },
    #         subscriptions: {
    #           management_group_id: "AzureManagementGroupId",
    #         },
    #         resource_types: {
    #           scope: {
    #             management_group_id: "AzureManagementGroupId",
    #             subscription_ids: ["AzureSubscriptionId"],
    #           },
    #         },
    #         regions: {
    #           scope: {
    #             management_group_id: "AzureManagementGroupId",
    #             subscription_ids: ["AzureSubscriptionId"],
    #           },
    #         },
    #         resource_ids: {
    #           scope: {
    #             management_group_id: "AzureManagementGroupId",
    #             subscription_ids: ["AzureSubscriptionId"],
    #           },
    #           resource_type: "AzureResourceType",
    #           region: "AzureRegion",
    #           tag_filters: [
    #             {
    #               key: "TagFilterKey", # required
    #               values: ["TagFilterValue"], # required
    #             },
    #           ],
    #         },
    #         event_hubs: {
    #           scope: {
    #             management_group_id: "AzureManagementGroupId",
    #             subscription_ids: ["AzureSubscriptionId"],
    #           },
    #           namespace_name: "AzureEventHubNamespaceName",
    #           region: "AzureRegion",
    #         },
    #       },
    #     },
    #     max_results: 1,
    #     next_token: "ConnectorNextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.results.azure.management_groups #=> Array
    #   resp.results.azure.management_groups[0].id #=> String
    #   resp.results.azure.management_groups[0].name #=> String
    #   resp.results.azure.management_groups[0].display_name #=> String
    #   resp.results.azure.subscriptions #=> Array
    #   resp.results.azure.subscriptions[0].subscription_id #=> String
    #   resp.results.azure.subscriptions[0].display_name #=> String
    #   resp.results.azure.subscriptions[0].state #=> String
    #   resp.results.azure.subscriptions[0].management_group_id #=> String
    #   resp.results.azure.resource_types #=> Array
    #   resp.results.azure.resource_types[0] #=> String
    #   resp.results.azure.regions #=> Array
    #   resp.results.azure.regions[0] #=> String
    #   resp.results.azure.resource_ids #=> Array
    #   resp.results.azure.resource_ids[0].resource_id #=> String
    #   resp.results.azure.resource_ids[0].resource_type #=> String
    #   resp.results.azure.resource_ids[0].region #=> String
    #   resp.results.azure.resource_ids[0].subscription_id #=> String
    #   resp.results.azure.resource_ids[0].tags #=> Hash
    #   resp.results.azure.resource_ids[0].tags["AzureResourceTagKey"] #=> String
    #   resp.results.azure.event_hubs #=> Array
    #   resp.results.azure.event_hubs[0].resource_id #=> String
    #   resp.results.azure.event_hubs[0].event_hub_name #=> String
    #   resp.results.azure.event_hubs[0].namespace_name #=> String
    #   resp.results.azure.event_hubs[0].fully_qualified_namespace #=> String
    #   resp.results.azure.event_hubs[0].region #=> String
    #   resp.results.azure.event_hubs[0].subscription_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourcesByConnector AWS API Documentation
    #
    # @overload list_resources_by_connector(params = {})
    # @param [Hash] params ({})
    def list_resources_by_connector(params = {}, options = {})
      req = build_request(:list_resources_by_connector, params)
      req.send_request(options)
    end

    # Lists all S3 Table integrations in your account. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    #
    # @option params [Integer] :max_results
    #   The maximum number of S3 Table integrations to return in a single
    #   call.
    #
    # @option params [String] :next_token
    #   The token for the next set of results. A previous call generates this
    #   token.
    #
    # @return [Types::ListS3TableIntegrationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListS3TableIntegrationsOutput#integration_summaries #integration_summaries} => Array&lt;Types::IntegrationSummary&gt;
    #   * {Types::ListS3TableIntegrationsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_s3_table_integrations({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.integration_summaries #=> Array
    #   resp.integration_summaries[0].arn #=> String
    #   resp.integration_summaries[0].status #=> String, one of "ACTIVE", "DELETING"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListS3TableIntegrations AWS API Documentation
    #
    # @overload list_s3_table_integrations(params = {})
    # @param [Hash] params ({})
    def list_s3_table_integrations(params = {}, options = {})
      req = build_request(:list_s3_table_integrations, params)
      req.send_request(options)
    end

    # Lists all tags attached to the specified resource. Supports telemetry
    # rule resources, telemetry pipeline resources, and third-party
    # telemetry enrichment resources.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule resource whose
    #   tags you want to list.
    #
    # @return [Types::ListTagsForResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceOutput#tags #tags} => Hash&lt;String,String&gt;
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
    #   resp.tags["String"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Returns a list of telemetry pipelines in your account. Returns up to
    # 100 results. If more than 100 telemetry pipelines exist, include the
    # `NextToken` value from the response to retrieve the next set of
    # results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of telemetry pipelines to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next set of results. A previous call generates this
    #   token.
    #
    # @return [Types::ListTelemetryPipelinesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTelemetryPipelinesOutput#pipeline_summaries #pipeline_summaries} => Array&lt;Types::TelemetryPipelineSummary&gt;
    #   * {Types::ListTelemetryPipelinesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_telemetry_pipelines({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.pipeline_summaries #=> Array
    #   resp.pipeline_summaries[0].created_time_stamp #=> Integer
    #   resp.pipeline_summaries[0].last_update_time_stamp #=> Integer
    #   resp.pipeline_summaries[0].arn #=> String
    #   resp.pipeline_summaries[0].name #=> String
    #   resp.pipeline_summaries[0].status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "CREATE_FAILED", "UPDATE_FAILED"
    #   resp.pipeline_summaries[0].tags #=> Hash
    #   resp.pipeline_summaries[0].tags["String"] #=> String
    #   resp.pipeline_summaries[0].configuration_summary.sources #=> Array
    #   resp.pipeline_summaries[0].configuration_summary.sources[0].type #=> String
    #   resp.pipeline_summaries[0].configuration_summary.data_sources #=> Array
    #   resp.pipeline_summaries[0].configuration_summary.data_sources[0].name #=> String
    #   resp.pipeline_summaries[0].configuration_summary.data_sources[0].type #=> String
    #   resp.pipeline_summaries[0].configuration_summary.processors #=> Array
    #   resp.pipeline_summaries[0].configuration_summary.processors[0] #=> String
    #   resp.pipeline_summaries[0].configuration_summary.processor_count #=> Integer
    #   resp.pipeline_summaries[0].configuration_summary.sinks #=> Array
    #   resp.pipeline_summaries[0].configuration_summary.sinks[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryPipelines AWS API Documentation
    #
    # @overload list_telemetry_pipelines(params = {})
    # @param [Hash] params ({})
    def list_telemetry_pipelines(params = {}, options = {})
      req = build_request(:list_telemetry_pipelines, params)
      req.send_request(options)
    end

    # Lists all telemetry rules in your account. You can filter the results
    # by specifying a rule name prefix.
    #
    # @option params [String] :rule_name_prefix
    #   A string to filter telemetry rules whose names begin with the
    #   specified prefix.
    #
    # @option params [Integer] :max_results
    #   The maximum number of telemetry rules to return in a single call.
    #
    # @option params [String] :next_token
    #   The token for the next set of results. A previous call generates this
    #   token.
    #
    # @return [Types::ListTelemetryRulesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTelemetryRulesOutput#telemetry_rule_summaries #telemetry_rule_summaries} => Array&lt;Types::TelemetryRuleSummary&gt;
    #   * {Types::ListTelemetryRulesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_telemetry_rules({
    #     rule_name_prefix: "String",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.telemetry_rule_summaries #=> Array
    #   resp.telemetry_rule_summaries[0].rule_name #=> String
    #   resp.telemetry_rule_summaries[0].rule_arn #=> String
    #   resp.telemetry_rule_summaries[0].created_time_stamp #=> Integer
    #   resp.telemetry_rule_summaries[0].last_update_time_stamp #=> Integer
    #   resp.telemetry_rule_summaries[0].resource_type #=> String, one of "AWS::EC2::Instance", "AWS::EC2::VPC", "AWS::Lambda::Function", "AWS::CloudTrail", "AWS::EKS::Cluster", "AWS::WAFv2::WebACL", "AWS::ElasticLoadBalancingV2::LoadBalancer", "AWS::Route53Resolver::ResolverEndpoint", "AWS::BedrockAgentCore::Runtime", "AWS::BedrockAgentCore::Browser", "AWS::BedrockAgentCore::CodeInterpreter", "AWS::BedrockAgentCore::Gateway", "AWS::BedrockAgentCore::Memory", "AWS::BedrockAgentCore::WorkloadIdentity", "AWS::BedrockAgentCore::PaymentManager", "AWS::SecurityHub::Hub", "AWS::CloudFront::Distribution", "AWS::SecurityHub::HubV2", "AWS::CloudWatch::OTelEnrichment", "AWS::MSK::Cluster", "AWS::S3::Bucket", "AWS::Bedrock::KnowledgeBase", "AWS::XRay::TransactionSearchConfig", "AWS::CloudWatchOmni", "AWS::NetworkFirewall::Firewall", "AWS::Config::ConfigurationRecorder"
    #   resp.telemetry_rule_summaries[0].telemetry_type #=> String, one of "Logs", "Metrics", "Traces", "Insights"
    #   resp.telemetry_rule_summaries[0].telemetry_source_types #=> Array
    #   resp.telemetry_rule_summaries[0].telemetry_source_types[0] #=> String, one of "VPC_FLOW_LOGS", "ROUTE53_RESOLVER_QUERY_LOGS", "EKS_AUDIT_LOGS", "EKS_AUTHENTICATOR_LOGS", "EKS_CONTROLLER_MANAGER_LOGS", "EKS_SCHEDULER_LOGS", "EKS_API_LOGS"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryRules AWS API Documentation
    #
    # @overload list_telemetry_rules(params = {})
    # @param [Hash] params ({})
    def list_telemetry_rules(params = {}, options = {})
      req = build_request(:list_telemetry_rules, params)
      req.send_request(options)
    end

    # Lists all telemetry rules in your organization. This operation can
    # only be called by the organization's management account or a
    # delegated administrator account.
    #
    # @option params [String] :rule_name_prefix
    #   A string to filter organization telemetry rules whose names begin with
    #   the specified prefix.
    #
    # @option params [Array<String>] :source_account_ids
    #   The list of account IDs to filter organization telemetry rules by
    #   their source accounts.
    #
    # @option params [Array<String>] :source_organization_unit_ids
    #   The list of organizational unit IDs to filter organization telemetry
    #   rules by their source organizational units.
    #
    # @option params [Integer] :max_results
    #   The maximum number of organization telemetry rules to return in a
    #   single call.
    #
    # @option params [String] :next_token
    #   The token for the next set of results. A previous call generates this
    #   token.
    #
    # @return [Types::ListTelemetryRulesForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTelemetryRulesForOrganizationOutput#telemetry_rule_summaries #telemetry_rule_summaries} => Array&lt;Types::TelemetryRuleSummary&gt;
    #   * {Types::ListTelemetryRulesForOrganizationOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_telemetry_rules_for_organization({
    #     rule_name_prefix: "String",
    #     source_account_ids: ["AccountIdentifier"],
    #     source_organization_unit_ids: ["OrganizationUnitIdentifier"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.telemetry_rule_summaries #=> Array
    #   resp.telemetry_rule_summaries[0].rule_name #=> String
    #   resp.telemetry_rule_summaries[0].rule_arn #=> String
    #   resp.telemetry_rule_summaries[0].created_time_stamp #=> Integer
    #   resp.telemetry_rule_summaries[0].last_update_time_stamp #=> Integer
    #   resp.telemetry_rule_summaries[0].resource_type #=> String, one of "AWS::EC2::Instance", "AWS::EC2::VPC", "AWS::Lambda::Function", "AWS::CloudTrail", "AWS::EKS::Cluster", "AWS::WAFv2::WebACL", "AWS::ElasticLoadBalancingV2::LoadBalancer", "AWS::Route53Resolver::ResolverEndpoint", "AWS::BedrockAgentCore::Runtime", "AWS::BedrockAgentCore::Browser", "AWS::BedrockAgentCore::CodeInterpreter", "AWS::BedrockAgentCore::Gateway", "AWS::BedrockAgentCore::Memory", "AWS::BedrockAgentCore::WorkloadIdentity", "AWS::BedrockAgentCore::PaymentManager", "AWS::SecurityHub::Hub", "AWS::CloudFront::Distribution", "AWS::SecurityHub::HubV2", "AWS::CloudWatch::OTelEnrichment", "AWS::MSK::Cluster", "AWS::S3::Bucket", "AWS::Bedrock::KnowledgeBase", "AWS::XRay::TransactionSearchConfig", "AWS::CloudWatchOmni", "AWS::NetworkFirewall::Firewall", "AWS::Config::ConfigurationRecorder"
    #   resp.telemetry_rule_summaries[0].telemetry_type #=> String, one of "Logs", "Metrics", "Traces", "Insights"
    #   resp.telemetry_rule_summaries[0].telemetry_source_types #=> Array
    #   resp.telemetry_rule_summaries[0].telemetry_source_types[0] #=> String, one of "VPC_FLOW_LOGS", "ROUTE53_RESOLVER_QUERY_LOGS", "EKS_AUDIT_LOGS", "EKS_AUTHENTICATOR_LOGS", "EKS_CONTROLLER_MANAGER_LOGS", "EKS_SCHEDULER_LOGS", "EKS_API_LOGS"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryRulesForOrganization AWS API Documentation
    #
    # @overload list_telemetry_rules_for_organization(params = {})
    # @param [Hash] params ({})
    def list_telemetry_rules_for_organization(params = {}, options = {})
      req = build_request(:list_telemetry_rules_for_organization, params)
      req.send_request(options)
    end

    # Returns a summary of each third-party telemetry enrichment in your
    # account and Region. To get the full configuration of an enrichment,
    # use `GetThirdPartyTelemetryEnrichment`. The results are paginated. To
    # get the next page of results, use `NextToken`.
    #
    # @option params [String] :status
    #   Returns only the enrichments that have this status. Valid values:
    #
    #   * `Initializing` - CloudWatch is setting up the enrichment. Some
    #     telemetry can be enriched before setup completes.
    #
    #   * `Running` - The enrichment is active.
    #
    #   * `Stopped` - The enrichment is stopped.
    #
    #   * `Impaired` - The enrichment has a problem. `StatusReason` describes
    #     the problem.
    #
    # @option params [String] :telemetry_source
    #   Returns only the enrichments for this third-party telemetry source.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single call. If you omit
    #   this parameter, the operation returns up to 100 results.
    #
    # @option params [String] :next_token
    #   The token for the next set of results. A previous call generates this
    #   token. If you omit this parameter, the operation returns the first
    #   page of results.
    #
    # @return [Types::ListThirdPartyTelemetryEnrichmentsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListThirdPartyTelemetryEnrichmentsOutput#telemetry_enrichments #telemetry_enrichments} => Array&lt;Types::ThirdPartyTelemetryEnrichmentSummary&gt;
    #   * {Types::ListThirdPartyTelemetryEnrichmentsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_third_party_telemetry_enrichments({
    #     status: "Initializing", # accepts Initializing, Running, Stopped, Impaired
    #     telemetry_source: "Azure", # accepts Azure
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.telemetry_enrichments #=> Array
    #   resp.telemetry_enrichments[0].name #=> String
    #   resp.telemetry_enrichments[0].telemetry_source #=> String, one of "Azure"
    #   resp.telemetry_enrichments[0].status #=> String, one of "Initializing", "Running", "Stopped", "Impaired"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListThirdPartyTelemetryEnrichments AWS API Documentation
    #
    # @overload list_third_party_telemetry_enrichments(params = {})
    # @param [Hash] params ({})
    def list_third_party_telemetry_enrichments(params = {}, options = {})
      req = build_request(:list_third_party_telemetry_enrichments, params)
      req.send_request(options)
    end

    # Creates or replaces the telemetry manifest of a connector. The
    # telemetry manifest declares which resources in your cloud provider to
    # collect telemetry from and which telemetry types to collect. To avoid
    # overwriting changes made by another caller, specify `ExpectedVersion`.
    #
    # @option params [required, String] :connector_identifier
    #   The connector. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #
    # @option params [required, Types::TelemetryManifest] :manifest
    #   The telemetry manifest.
    #
    # @option params [Integer] :expected_version
    #   The version of the telemetry manifest that you expect to replace, as
    #   returned by `GetConnectorTelemetryManifest`. Omit this value when you
    #   create the first telemetry manifest. If the value doesn't match the
    #   current version, the request fails with a `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   operation completes no more than one time. If you use an Amazon Web
    #   Services SDK, the SDK generates this value and reuses it on retries.
    #   If this token matches a previous request with the same telemetry
    #   manifest, the service returns the stored version without an error. If
    #   you use the same token with a different telemetry manifest, the
    #   service returns a `ValidationException`. This operation is idempotent
    #   when you use the same token and parameters.
    #
    # @return [Types::PutConnectorTelemetryManifestOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutConnectorTelemetryManifestOutput#version #version} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_connector_telemetry_manifest({
    #     connector_identifier: "ConnectorIdentifier", # required
    #     manifest: { # required
    #       source: { # required
    #         azure: [
    #           {
    #             telemetry_types: ["ResourceLogs"], # required, accepts ResourceLogs, Metrics, FlowLogs
    #             scope: { # required
    #               subscriptions: {
    #                 all: {
    #                 },
    #                 ids: ["AzureSubscriptionId"],
    #               },
    #               regions: ["AzureRegion"],
    #               resource_types: ["AzureResourceType"],
    #               tag_filters: [
    #                 {
    #                   key: "TagFilterKey", # required
    #                   values: ["TagFilterValue"], # required
    #                 },
    #               ],
    #               resources: [
    #                 {
    #                   region: "AzureRegion", # required
    #                   resource_ids: ["ManifestAzureResourceId"], # required
    #                 },
    #               ],
    #             },
    #           },
    #         ],
    #       },
    #       infrastructure: {
    #         azure: {
    #           subscription_id: "AzureSubscriptionId",
    #           event_hubs: [
    #             {
    #               tier: "Standard", # required, accepts Standard, Premium
    #               partition_count: 1, # required
    #             },
    #           ],
    #           flow_logs: {
    #             customer_managed: {
    #               storage_accounts: [ # required
    #                 {
    #                   region: "AzureRegion", # required
    #                   storage_account_ids: ["AzureStorageAccountId"], # required
    #                 },
    #               ],
    #             },
    #             aws_managed: {
    #               retention_days: 1, # required
    #             },
    #           },
    #         },
    #       },
    #     },
    #     expected_version: 1,
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/PutConnectorTelemetryManifest AWS API Documentation
    #
    # @overload put_connector_telemetry_manifest(params = {})
    # @param [Hash] params ({})
    def put_connector_telemetry_manifest(params = {}, options = {})
      req = build_request(:put_connector_telemetry_manifest, params)
      req.send_request(options)
    end

    # Enables the resource tags for telemetry feature for your account,
    # which enhances telemetry data with additional resource metadata from
    # Resource Explorer to provide richer context for monitoring and
    # observability.
    #
    # @return [Types::StartTelemetryEnrichmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartTelemetryEnrichmentOutput#status #status} => String
    #   * {Types::StartTelemetryEnrichmentOutput#aws_resource_explorer_managed_view_arn #aws_resource_explorer_managed_view_arn} => String
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "Running", "Stopped", "Impaired"
    #   resp.aws_resource_explorer_managed_view_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryEnrichment AWS API Documentation
    #
    # @overload start_telemetry_enrichment(params = {})
    # @param [Hash] params ({})
    def start_telemetry_enrichment(params = {}, options = {})
      req = build_request(:start_telemetry_enrichment, params)
      req.send_request(options)
    end

    # This action begins onboarding the caller Amazon Web Services account
    # to the telemetry config feature.
    #
    # @option params [Array<String>] :regions
    #   An optional list of Amazon Web Services Regions to include in
    #   multi-region telemetry evaluation. The current region is always
    #   implicitly included and must not be specified in this list. When
    #   provided, telemetry evaluation starts in the current region and
    #   propagates to all specified regions. Mutually exclusive with
    #   `AllRegions`. If neither `Regions` nor `AllRegions` is provided, the
    #   operation applies only to the current region.
    #
    # @option params [Boolean] :all_regions
    #   If set to `true`, telemetry evaluation starts in all Amazon Web
    #   Services Regions where Amazon CloudWatch Observability Admin is
    #   available in the current partition. The current region becomes the
    #   home region for managing multi-region evaluation. When new regions
    #   become available, evaluation automatically expands to include them.
    #   Mutually exclusive with `Regions`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_telemetry_evaluation({
    #     regions: ["Region"],
    #     all_regions: false,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryEvaluation AWS API Documentation
    #
    # @overload start_telemetry_evaluation(params = {})
    # @param [Hash] params ({})
    def start_telemetry_evaluation(params = {}, options = {})
      req = build_request(:start_telemetry_evaluation, params)
      req.send_request(options)
    end

    # This actions begins onboarding the organization and all member
    # accounts to the telemetry config feature.
    #
    # @option params [Array<String>] :regions
    #   An optional list of Amazon Web Services Regions to include in
    #   multi-region telemetry evaluation for the organization. The current
    #   region is always implicitly included and must not be specified in this
    #   list. When provided, telemetry evaluation starts in the current region
    #   and propagates to all specified regions for the organization. Mutually
    #   exclusive with `AllRegions`. If neither `Regions` nor `AllRegions` is
    #   provided, the operation applies only to the current region.
    #
    # @option params [Boolean] :all_regions
    #   If set to `true`, telemetry evaluation for the organization starts in
    #   all Amazon Web Services Regions where Amazon CloudWatch Observability
    #   Admin is available in the current partition. The current region
    #   becomes the home region for managing multi-region evaluation for the
    #   organization. When new regions become available, evaluation
    #   automatically expands to include them. Mutually exclusive with
    #   `Regions`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_telemetry_evaluation_for_organization({
    #     regions: ["Region"],
    #     all_regions: false,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryEvaluationForOrganization AWS API Documentation
    #
    # @overload start_telemetry_evaluation_for_organization(params = {})
    # @param [Hash] params ({})
    def start_telemetry_evaluation_for_organization(params = {}, options = {})
      req = build_request(:start_telemetry_evaluation_for_organization, params)
      req.send_request(options)
    end

    # Starts a refresh of an external-cloud telemetry pipeline. The refresh
    # re-reads the connector's telemetry manifest and re-discovers the
    # sources in scope.
    #
    # The pipeline must be in the `ACTIVE` or `UPDATE_FAILED` state, with no
    # refresh already running. You can use `GetTelemetryPipeline` to track
    # the refresh.
    #
    # @option params [required, String] :pipeline_identifier
    #   The Amazon Resource Name (ARN) of the telemetry pipeline to refresh.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_telemetry_pipeline_refresh({
    #     pipeline_identifier: "TelemetryPipelineIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryPipelineRefresh AWS API Documentation
    #
    # @overload start_telemetry_pipeline_refresh(params = {})
    # @param [Hash] params ({})
    def start_telemetry_pipeline_refresh(params = {}, options = {})
      req = build_request(:start_telemetry_pipeline_refresh, params)
      req.send_request(options)
    end

    # Starts a third-party telemetry enrichment. An enrichment adds resource
    # metadata, such as tags, from a third-party telemetry source to the
    # telemetry that CloudWatch receives from the resources of that source.
    #
    # You specify an Amazon Web Services Config connector for your
    # third-party environment, such as a Microsoft Azure tenant. You can use
    # each connector for only one enrichment.
    #
    # To use this operation, you must have the
    # `config:PutThirdPartyServiceLinkedConfigurationRecorder` permission.
    # If the Amazon Web Services Config service-linked role does not exist
    # in your account, you must also have the `iam:CreateServiceLinkedRole`
    # permission.
    #
    # @option params [required, String] :name
    #   A name for the enrichment. The name must be unique in your account and
    #   Region. You can use the name instead of the ARN to identify the
    #   enrichment in other operations.
    #
    # @option params [required, Types::TelemetrySourceConfigurationInput] :telemetry_source_configuration
    #   The third-party telemetry source to collect resource metadata from.
    #   Specify exactly one telemetry source.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to associate with the enrichment resource.
    #
    # @return [Types::StartThirdPartyTelemetryEnrichmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartThirdPartyTelemetryEnrichmentOutput#arn #arn} => String
    #   * {Types::StartThirdPartyTelemetryEnrichmentOutput#name #name} => String
    #   * {Types::StartThirdPartyTelemetryEnrichmentOutput#status #status} => String
    #   * {Types::StartThirdPartyTelemetryEnrichmentOutput#status_reason #status_reason} => String
    #   * {Types::StartThirdPartyTelemetryEnrichmentOutput#telemetry_source_configuration #telemetry_source_configuration} => Types::TelemetrySourceConfigurationOutput
    #   * {Types::StartThirdPartyTelemetryEnrichmentOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_third_party_telemetry_enrichment({
    #     name: "ThirdPartyTelemetryEnrichmentName", # required
    #     telemetry_source_configuration: { # required
    #       azure: {
    #         aws_config_connector_arn: "AwsConfigConnectorArn", # required
    #       },
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.status #=> String, one of "Initializing", "Running", "Stopped", "Impaired"
    #   resp.status_reason #=> String
    #   resp.telemetry_source_configuration.azure.aws_config_connector_arn #=> String
    #   resp.telemetry_source_configuration.azure.service_linked_recorder_arn #=> String
    #   resp.tags #=> Hash
    #   resp.tags["String"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartThirdPartyTelemetryEnrichment AWS API Documentation
    #
    # @overload start_third_party_telemetry_enrichment(params = {})
    # @param [Hash] params ({})
    def start_third_party_telemetry_enrichment(params = {}, options = {})
      req = build_request(:start_third_party_telemetry_enrichment, params)
      req.send_request(options)
    end

    # Disables the resource tags for telemetry feature for your account,
    # stopping the enhancement of telemetry data with additional resource
    # metadata.
    #
    # @return [Types::StopTelemetryEnrichmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StopTelemetryEnrichmentOutput#status #status} => String
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "Running", "Stopped", "Impaired"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StopTelemetryEnrichment AWS API Documentation
    #
    # @overload stop_telemetry_enrichment(params = {})
    # @param [Hash] params ({})
    def stop_telemetry_enrichment(params = {}, options = {})
      req = build_request(:stop_telemetry_enrichment, params)
      req.send_request(options)
    end

    # This action begins offboarding the caller Amazon Web Services account
    # from the telemetry config feature.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StopTelemetryEvaluation AWS API Documentation
    #
    # @overload stop_telemetry_evaluation(params = {})
    # @param [Hash] params ({})
    def stop_telemetry_evaluation(params = {}, options = {})
      req = build_request(:stop_telemetry_evaluation, params)
      req.send_request(options)
    end

    # This action offboards the Organization of the caller Amazon Web
    # Services account from the telemetry config feature.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StopTelemetryEvaluationForOrganization AWS API Documentation
    #
    # @overload stop_telemetry_evaluation_for_organization(params = {})
    # @param [Hash] params ({})
    def stop_telemetry_evaluation_for_organization(params = {}, options = {})
      req = build_request(:stop_telemetry_evaluation_for_organization, params)
      req.send_request(options)
    end

    # Stops a third-party telemetry enrichment. CloudWatch stops adding
    # resource metadata from the third-party telemetry source to your
    # telemetry.
    #
    # To use this operation, you must have the
    # `config:DeleteServiceLinkedConfigurationRecorder` permission.
    #
    # @option params [required, String] :telemetry_enrichment_identifier
    #   The identifier of the enrichment to stop. You can specify one of the
    #   following:
    #
    #   * The name of the enrichment.
    #
    #   * The Amazon Resource Name (ARN) of the enrichment.
    #
    # @return [Types::StopThirdPartyTelemetryEnrichmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StopThirdPartyTelemetryEnrichmentOutput#name #name} => String
    #   * {Types::StopThirdPartyTelemetryEnrichmentOutput#telemetry_source #telemetry_source} => String
    #   * {Types::StopThirdPartyTelemetryEnrichmentOutput#status #status} => String
    #   * {Types::StopThirdPartyTelemetryEnrichmentOutput#status_reason #status_reason} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.stop_third_party_telemetry_enrichment({
    #     telemetry_enrichment_identifier: "ThirdPartyTelemetryEnrichmentIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.name #=> String
    #   resp.telemetry_source #=> String, one of "Azure"
    #   resp.status #=> String, one of "Initializing", "Running", "Stopped", "Impaired"
    #   resp.status_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StopThirdPartyTelemetryEnrichment AWS API Documentation
    #
    # @overload stop_third_party_telemetry_enrichment(params = {})
    # @param [Hash] params ({})
    def stop_third_party_telemetry_enrichment(params = {}, options = {})
      req = build_request(:stop_third_party_telemetry_enrichment, params)
      req.send_request(options)
    end

    # Adds or updates tags for a resource. Supports telemetry rule
    # resources, telemetry pipeline resources, and third-party telemetry
    # enrichment resources.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule resource to tag.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The key-value pairs to add or update for the telemetry rule resource.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Tests a pipeline configuration with sample records to validate data
    # processing before deployment. This operation helps ensure your
    # pipeline configuration works as expected.
    #
    # @option params [required, Array<Types::Record>] :records
    #   The sample records to process through the pipeline configuration for
    #   testing purposes.
    #
    # @option params [required, Types::TelemetryPipelineConfiguration] :configuration
    #   The pipeline configuration to test with the provided sample records.
    #
    # @option params [String] :signal_type
    #   The type of telemetry signal to test. If not specified, defaults to
    #   log processing.
    #
    # @return [Types::TestTelemetryPipelineOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::TestTelemetryPipelineOutput#results #results} => Array&lt;Types::PipelineOutput&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.test_telemetry_pipeline({
    #     records: [ # required
    #       {
    #         data: "String",
    #         type: "STRING", # accepts STRING, JSON
    #       },
    #     ],
    #     configuration: { # required
    #       body: "TelemetryPipelineConfigurationBody", # required
    #     },
    #     signal_type: "LOG", # accepts LOG, METRIC
    #   })
    #
    # @example Response structure
    #
    #   resp.results #=> Array
    #   resp.results[0].record.data #=> String
    #   resp.results[0].record.type #=> String, one of "STRING", "JSON"
    #   resp.results[0].error.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TestTelemetryPipeline AWS API Documentation
    #
    # @overload test_telemetry_pipeline(params = {})
    # @param [Hash] params ({})
    def test_telemetry_pipeline(params = {}, options = {})
      req = build_request(:test_telemetry_pipeline, params)
      req.send_request(options)
    end

    # Removes tags from a resource. Supports telemetry rule resources,
    # telemetry pipeline resources, and third-party telemetry enrichment
    # resources.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule resource to
    #   remove tags from.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The list of tag keys to remove from the telemetry rule resource.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates an existing centralization rule that applies across an Amazon
    # Web Services Organization. This operation can only be called by the
    # organization's management account or a delegated administrator
    # account.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the organization centralization rule
    #   to update.
    #
    # @option params [required, Types::CentralizationRule] :rule
    #   The configuration details for the organization-wide centralization
    #   rule, including the source configuration and the destination
    #   configuration to centralize telemetry data across the organization.
    #
    # @return [Types::UpdateCentralizationRuleForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateCentralizationRuleForOrganizationOutput#rule_arn #rule_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_centralization_rule_for_organization({
    #     rule_identifier: "RuleIdentifier", # required
    #     rule: { # required
    #       source: { # required
    #         regions: ["Region"], # required
    #         scope: "SourceFilterString",
    #         source_logs_configuration: {
    #           log_group_selection_criteria: "LogsFilterString",
    #           data_source_selection_criteria: "DataSourceFilterString",
    #           encrypted_log_group_strategy: "ALLOW", # required, accepts ALLOW, SKIP
    #           centralize_with_data_protection: "ENABLED", # accepts ENABLED, DISABLED
    #         },
    #         source_metrics_configuration: {
    #           metrics_selection_criteria: "MetricsFilterString",
    #         },
    #         source_profiles_configuration: {
    #           profiles_selection_criteria: "ProfilesFilterString",
    #         },
    #         source_context_graph_configuration: {
    #         },
    #       },
    #       destination: { # required
    #         region: "Region", # required
    #         account: "AccountIdentifier",
    #         destination_logs_configuration: {
    #           logs_encryption_configuration: {
    #             encryption_strategy: "CUSTOMER_MANAGED", # required, accepts CUSTOMER_MANAGED, AWS_OWNED
    #             kms_key_arn: "ResourceArn",
    #             encryption_conflict_resolution_strategy: "ALLOW", # accepts ALLOW, SKIP
    #             encryption_scope: "ENCRYPTED_SOURCE_ONLY", # accepts ENCRYPTED_SOURCE_ONLY, NEW_DESTINATION_LOG_GROUPS
    #           },
    #           backup_configuration: {
    #             region: "Region", # required
    #             kms_key_arn: "ResourceArn",
    #           },
    #           log_group_name_configuration: {
    #             log_group_name_pattern: "LogGroupNamePattern", # required
    #           },
    #           tag_propagation_configuration: {
    #             destination_role_arn: "IamRoleArn", # required
    #             tag_conflict_resolution_strategy: "IN_SYNC", # accepts IN_SYNC, ADD_ONLY, UPDATE_SYNC
    #           },
    #           log_group_deletion_protection: "ENABLED", # accepts ENABLED
    #         },
    #         destination_metrics_configuration: {
    #           backup_configuration: {
    #             region: "Region", # required
    #           },
    #         },
    #         destination_profiles_configuration: {
    #           backup_configuration: {
    #             region: "Region", # required
    #           },
    #         },
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateCentralizationRuleForOrganization AWS API Documentation
    #
    # @overload update_centralization_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def update_centralization_rule_for_organization(params = {}, options = {})
      req = build_request(:update_centralization_rule_for_organization, params)
      req.send_request(options)
    end

    # Updates a dataset integration for the caller's account in the current
    # region. This operation is idempotent; if you submit the same update
    # more than once, each call succeeds.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the dataset integration to update.
    #
    # @option params [required, String] :role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to associate with the
    #   dataset integration.
    #
    # @return [Types::UpdateDatasetIntegrationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateDatasetIntegrationOutput#arn #arn} => String
    #   * {Types::UpdateDatasetIntegrationOutput#role_arn #role_arn} => String
    #   * {Types::UpdateDatasetIntegrationOutput#created_at #created_at} => Time
    #   * {Types::UpdateDatasetIntegrationOutput#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_dataset_integration({
    #     arn: "ResourceArn", # required
    #     role_arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateDatasetIntegration AWS API Documentation
    #
    # @overload update_dataset_integration(params = {})
    # @param [Hash] params ({})
    def update_dataset_integration(params = {}, options = {})
      req = build_request(:update_dataset_integration, params)
      req.send_request(options)
    end

    # Updates the configuration of an existing telemetry pipeline.
    #
    # <note markdown="1"> The following attributes cannot be updated after pipeline creation:
    #
    #  * **Pipeline name** - The pipeline name is immutable
    #
    # * **Pipeline ARN** - The ARN is automatically generated and cannot be
    #   changed
    #
    # * **Source type** - Once a pipeline is created with a specific source
    #   type (such as S3, CloudWatch Logs, GitHub, or third-party sources),
    #   it cannot be changed to a different source type
    #
    #  Processors can be added, removed, or modified. However, some
    # processors are not supported for third-party pipelines and cannot be
    # added through updates.
    #
    #  </note>
    #
    # **Source-Specific Update Rules**
    #
    # CloudWatch Logs Sources (Vended and Custom)
    #
    # : **Updatable:** `sts_role_arn`
    #
    #   **Fixed:** `data_source_name`, `data_source_type`, sink (must remain
    #   `@original`)
    #
    # S3 Sources (Crowdstrike, Zscaler, SentinelOne, Custom)
    #
    # : **Updatable:** All SQS configuration parameters, `sts_role_arn`,
    #   codec settings, compression type, bucket ownership settings, sink
    #   log group
    #
    #   **Fixed:** `notification_type`, `aws.region`
    #
    # GitHub Audit Logs
    #
    # : **Updatable:** All Amazon Web Services Secrets Manager attributes,
    #   `scope` (can switch between ORGANIZATION/ENTERPRISE), `organization`
    #   or `enterprise` name, `range`, authentication credentials (PAT or
    #   GitHub App)
    #
    # Microsoft Sources (Entra ID, Office365, Windows)
    #
    # : **Updatable:** All Amazon Web Services Secrets Manager attributes,
    #   `tenant_id`, `workspace_id` (Windows only), OAuth2 credentials
    #   (`client_id`, `client_secret`)
    #
    # Okta Sources (SSO, Auth0)
    #
    # : **Updatable:** All Amazon Web Services Secrets Manager attributes,
    #   `domain`, `range`, OAuth2 credentials (`client_id`, `client_secret`)
    #
    # Palo Alto Networks
    #
    # : **Updatable:** All Amazon Web Services Secrets Manager attributes,
    #   `hostname`, basic authentication credentials (`username`,
    #   `password`)
    #
    # ServiceNow CMDB
    #
    # : **Updatable:** All Amazon Web Services Secrets Manager attributes,
    #   `instance_url`, `range`, OAuth2 credentials (`client_id`,
    #   `client_secret`)
    #
    # Wiz CNAPP
    #
    # : **Updatable:** All Amazon Web Services Secrets Manager attributes,
    #   `region`, `range`, OAuth2 credentials (`client_id`, `client_secret`)
    #
    # @option params [required, String] :pipeline_identifier
    #   The ARN of the telemetry pipeline to update.
    #
    # @option params [required, Types::TelemetryPipelineConfiguration] :configuration
    #   The new configuration for the telemetry pipeline, including updated
    #   sources, processors, and destinations.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_telemetry_pipeline({
    #     pipeline_identifier: "TelemetryPipelineIdentifier", # required
    #     configuration: { # required
    #       body: "TelemetryPipelineConfigurationBody", # required
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryPipeline AWS API Documentation
    #
    # @overload update_telemetry_pipeline(params = {})
    # @param [Hash] params ({})
    def update_telemetry_pipeline(params = {}, options = {})
      req = build_request(:update_telemetry_pipeline, params)
      req.send_request(options)
    end

    # Updates an existing telemetry rule in your account. If multiple users
    # attempt to modify the same telemetry rule simultaneously, a
    # ConflictException is returned to provide specific error information
    # for concurrent modification scenarios.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the telemetry rule to update.
    #
    # @option params [required, Types::TelemetryRule] :rule
    #   The new configuration details for the telemetry rule.
    #
    # @return [Types::UpdateTelemetryRuleOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateTelemetryRuleOutput#rule_arn #rule_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_telemetry_rule({
    #     rule_identifier: "RuleIdentifier", # required
    #     rule: { # required
    #       resource_type: "AWS::EC2::Instance", # accepts AWS::EC2::Instance, AWS::EC2::VPC, AWS::Lambda::Function, AWS::CloudTrail, AWS::EKS::Cluster, AWS::WAFv2::WebACL, AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Route53Resolver::ResolverEndpoint, AWS::BedrockAgentCore::Runtime, AWS::BedrockAgentCore::Browser, AWS::BedrockAgentCore::CodeInterpreter, AWS::BedrockAgentCore::Gateway, AWS::BedrockAgentCore::Memory, AWS::BedrockAgentCore::WorkloadIdentity, AWS::BedrockAgentCore::PaymentManager, AWS::SecurityHub::Hub, AWS::CloudFront::Distribution, AWS::SecurityHub::HubV2, AWS::CloudWatch::OTelEnrichment, AWS::MSK::Cluster, AWS::S3::Bucket, AWS::Bedrock::KnowledgeBase, AWS::XRay::TransactionSearchConfig, AWS::CloudWatchOmni, AWS::NetworkFirewall::Firewall, AWS::Config::ConfigurationRecorder
    #       telemetry_type: "Logs", # required, accepts Logs, Metrics, Traces, Insights
    #       telemetry_source_types: ["VPC_FLOW_LOGS"], # accepts VPC_FLOW_LOGS, ROUTE53_RESOLVER_QUERY_LOGS, EKS_AUDIT_LOGS, EKS_AUTHENTICATOR_LOGS, EKS_CONTROLLER_MANAGER_LOGS, EKS_SCHEDULER_LOGS, EKS_API_LOGS
    #       destination_configuration: {
    #         destination_type: "cloud-watch-logs", # accepts cloud-watch-logs
    #         destination_pattern: "String",
    #         retention_in_days: 1,
    #         vpc_flow_log_parameters: {
    #           log_format: "String",
    #           traffic_type: "String",
    #           max_aggregation_interval: 1,
    #           tag_field_specifications: [
    #             {
    #               resource_type: "network-interface", # required, accepts network-interface, instance, auto-scaling-group
    #               tag_keys: ["VPCFlowLogTagKey"], # required
    #             },
    #           ],
    #         },
    #         cloudtrail_parameters: {
    #           advanced_event_selectors: [ # required
    #             {
    #               name: "String",
    #               field_selectors: [ # required
    #                 {
    #                   field: "String", # required
    #                   equals: ["String"],
    #                   starts_with: ["String"],
    #                   ends_with: ["String"],
    #                   not_equals: ["String"],
    #                   not_starts_with: ["String"],
    #                   not_ends_with: ["String"],
    #                 },
    #               ],
    #             },
    #           ],
    #         },
    #         elb_load_balancer_logging_parameters: {
    #           output_format: "plain", # accepts plain, json
    #           field_delimiter: "String",
    #         },
    #         waf_logging_parameters: {
    #           redacted_fields: [
    #             {
    #               single_header: {
    #                 name: "SingleHeaderNameString",
    #               },
    #               uri_path: "String",
    #               query_string: "String",
    #               method: "String",
    #             },
    #           ],
    #           logging_filter: {
    #             filters: [
    #               {
    #                 behavior: "KEEP", # accepts KEEP, DROP
    #                 requirement: "MEETS_ALL", # accepts MEETS_ALL, MEETS_ANY
    #                 conditions: [
    #                   {
    #                     action_condition: {
    #                       action: "ALLOW", # accepts ALLOW, BLOCK, COUNT, CAPTCHA, CHALLENGE, EXCLUDED_AS_COUNT
    #                     },
    #                     label_name_condition: {
    #                       label_name: "LabelNameConditionLabelNameString",
    #                     },
    #                   },
    #                 ],
    #               },
    #             ],
    #             default_behavior: "KEEP", # accepts KEEP, DROP
    #           },
    #           log_type: "WAF_LOGS", # accepts WAF_LOGS
    #         },
    #         log_delivery_parameters: {
    #           log_types: ["APPLICATION_LOGS"], # accepts APPLICATION_LOGS, USAGE_LOGS, SECURITY_FINDING_LOGS, ACCESS_LOGS, CONNECTION_LOGS, S3_SERVER_ACCESS_LOGS, ALB_ACCESS_LOGS, ALB_CONNECTION_LOGS, ALB_HEALTH_CHECK_LOGS, FLOW_LOGS, ALERT_LOGS, TLS_LOGS, AWS_CONFIG_CONFIGURATION_ITEM_LOGS
    #         },
    #         msk_monitoring_parameters: {
    #           enhanced_monitoring: "DEFAULT", # accepts DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, PER_TOPIC_PER_PARTITION
    #         },
    #         kms_key_arn: "KmsKeyArn",
    #       },
    #       scope: "String",
    #       selection_criteria: "String",
    #       allow_field_updates: false,
    #       regions: ["Region"],
    #       all_regions: false,
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryRule AWS API Documentation
    #
    # @overload update_telemetry_rule(params = {})
    # @param [Hash] params ({})
    def update_telemetry_rule(params = {}, options = {})
      req = build_request(:update_telemetry_rule, params)
      req.send_request(options)
    end

    # Updates an existing telemetry rule that applies across an Amazon Web
    # Services Organization. This operation can only be called by the
    # organization's management account or a delegated administrator
    # account.
    #
    # @option params [required, String] :rule_identifier
    #   The identifier (name or ARN) of the organization telemetry rule to
    #   update.
    #
    # @option params [required, Types::TelemetryRule] :rule
    #   The new configuration details for the organization telemetry rule,
    #   including resource type, telemetry type, and destination
    #   configuration.
    #
    # @return [Types::UpdateTelemetryRuleForOrganizationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateTelemetryRuleForOrganizationOutput#rule_arn #rule_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_telemetry_rule_for_organization({
    #     rule_identifier: "RuleIdentifier", # required
    #     rule: { # required
    #       resource_type: "AWS::EC2::Instance", # accepts AWS::EC2::Instance, AWS::EC2::VPC, AWS::Lambda::Function, AWS::CloudTrail, AWS::EKS::Cluster, AWS::WAFv2::WebACL, AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Route53Resolver::ResolverEndpoint, AWS::BedrockAgentCore::Runtime, AWS::BedrockAgentCore::Browser, AWS::BedrockAgentCore::CodeInterpreter, AWS::BedrockAgentCore::Gateway, AWS::BedrockAgentCore::Memory, AWS::BedrockAgentCore::WorkloadIdentity, AWS::BedrockAgentCore::PaymentManager, AWS::SecurityHub::Hub, AWS::CloudFront::Distribution, AWS::SecurityHub::HubV2, AWS::CloudWatch::OTelEnrichment, AWS::MSK::Cluster, AWS::S3::Bucket, AWS::Bedrock::KnowledgeBase, AWS::XRay::TransactionSearchConfig, AWS::CloudWatchOmni, AWS::NetworkFirewall::Firewall, AWS::Config::ConfigurationRecorder
    #       telemetry_type: "Logs", # required, accepts Logs, Metrics, Traces, Insights
    #       telemetry_source_types: ["VPC_FLOW_LOGS"], # accepts VPC_FLOW_LOGS, ROUTE53_RESOLVER_QUERY_LOGS, EKS_AUDIT_LOGS, EKS_AUTHENTICATOR_LOGS, EKS_CONTROLLER_MANAGER_LOGS, EKS_SCHEDULER_LOGS, EKS_API_LOGS
    #       destination_configuration: {
    #         destination_type: "cloud-watch-logs", # accepts cloud-watch-logs
    #         destination_pattern: "String",
    #         retention_in_days: 1,
    #         vpc_flow_log_parameters: {
    #           log_format: "String",
    #           traffic_type: "String",
    #           max_aggregation_interval: 1,
    #           tag_field_specifications: [
    #             {
    #               resource_type: "network-interface", # required, accepts network-interface, instance, auto-scaling-group
    #               tag_keys: ["VPCFlowLogTagKey"], # required
    #             },
    #           ],
    #         },
    #         cloudtrail_parameters: {
    #           advanced_event_selectors: [ # required
    #             {
    #               name: "String",
    #               field_selectors: [ # required
    #                 {
    #                   field: "String", # required
    #                   equals: ["String"],
    #                   starts_with: ["String"],
    #                   ends_with: ["String"],
    #                   not_equals: ["String"],
    #                   not_starts_with: ["String"],
    #                   not_ends_with: ["String"],
    #                 },
    #               ],
    #             },
    #           ],
    #         },
    #         elb_load_balancer_logging_parameters: {
    #           output_format: "plain", # accepts plain, json
    #           field_delimiter: "String",
    #         },
    #         waf_logging_parameters: {
    #           redacted_fields: [
    #             {
    #               single_header: {
    #                 name: "SingleHeaderNameString",
    #               },
    #               uri_path: "String",
    #               query_string: "String",
    #               method: "String",
    #             },
    #           ],
    #           logging_filter: {
    #             filters: [
    #               {
    #                 behavior: "KEEP", # accepts KEEP, DROP
    #                 requirement: "MEETS_ALL", # accepts MEETS_ALL, MEETS_ANY
    #                 conditions: [
    #                   {
    #                     action_condition: {
    #                       action: "ALLOW", # accepts ALLOW, BLOCK, COUNT, CAPTCHA, CHALLENGE, EXCLUDED_AS_COUNT
    #                     },
    #                     label_name_condition: {
    #                       label_name: "LabelNameConditionLabelNameString",
    #                     },
    #                   },
    #                 ],
    #               },
    #             ],
    #             default_behavior: "KEEP", # accepts KEEP, DROP
    #           },
    #           log_type: "WAF_LOGS", # accepts WAF_LOGS
    #         },
    #         log_delivery_parameters: {
    #           log_types: ["APPLICATION_LOGS"], # accepts APPLICATION_LOGS, USAGE_LOGS, SECURITY_FINDING_LOGS, ACCESS_LOGS, CONNECTION_LOGS, S3_SERVER_ACCESS_LOGS, ALB_ACCESS_LOGS, ALB_CONNECTION_LOGS, ALB_HEALTH_CHECK_LOGS, FLOW_LOGS, ALERT_LOGS, TLS_LOGS, AWS_CONFIG_CONFIGURATION_ITEM_LOGS
    #         },
    #         msk_monitoring_parameters: {
    #           enhanced_monitoring: "DEFAULT", # accepts DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, PER_TOPIC_PER_PARTITION
    #         },
    #         kms_key_arn: "KmsKeyArn",
    #       },
    #       scope: "String",
    #       selection_criteria: "String",
    #       allow_field_updates: false,
    #       regions: ["Region"],
    #       all_regions: false,
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.rule_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryRuleForOrganization AWS API Documentation
    #
    # @overload update_telemetry_rule_for_organization(params = {})
    # @param [Hash] params ({})
    def update_telemetry_rule_for_organization(params = {}, options = {})
      req = build_request(:update_telemetry_rule_for_organization, params)
      req.send_request(options)
    end

    # Validates a pipeline configuration without creating the pipeline. This
    # operation checks the configuration for syntax errors and compatibility
    # issues.
    #
    # @option params [required, Types::TelemetryPipelineConfiguration] :configuration
    #   The pipeline configuration to validate for syntax and compatibility.
    #
    # @return [Types::ValidateTelemetryPipelineConfigurationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ValidateTelemetryPipelineConfigurationOutput#errors #errors} => Array&lt;Types::ValidationError&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.validate_telemetry_pipeline_configuration({
    #     configuration: { # required
    #       body: "TelemetryPipelineConfigurationBody", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.errors #=> Array
    #   resp.errors[0].message #=> String
    #   resp.errors[0].reason #=> String
    #   resp.errors[0].field_map #=> Hash
    #   resp.errors[0].field_map["String"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ValidateTelemetryPipelineConfiguration AWS API Documentation
    #
    # @overload validate_telemetry_pipeline_configuration(params = {})
    # @param [Hash] params ({})
    def validate_telemetry_pipeline_configuration(params = {}, options = {})
      req = build_request(:validate_telemetry_pipeline_configuration, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::ObservabilityAdmin')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-observabilityadmin'
      context[:gem_version] = '1.61.0'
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
