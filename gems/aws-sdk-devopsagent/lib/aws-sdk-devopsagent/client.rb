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
require 'aws-sdk-core/plugins/event_stream_configuration'

module Aws::DevOpsAgent
  # An API client for DevOpsAgent.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::DevOpsAgent::Client.new(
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

    @identifier = :devopsagent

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
    add_plugin(Aws::Plugins::EventStreamConfiguration)
    add_plugin(Aws::DevOpsAgent::Plugins::Endpoints)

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
    #   @option options [Proc] :event_stream_handler
    #     When an EventStream or Proc object is provided, it will be used as callback for each chunk of event stream response received along the way.
    #
    #   @option options [Boolean] :ignore_configured_endpoint_urls
    #     Setting to true disables use of endpoint URLs provided via environment
    #     variables and the shared configuration file.
    #
    #   @option options [Proc] :input_event_stream_handler
    #     When an EventStream or Proc object is provided, it can be used for sending events for the event stream.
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
    #   @option options [Proc] :output_event_stream_handler
    #     When an EventStream or Proc object is provided, it will be used as callback for each chunk of event stream response received along the way.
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
    #   @option options [Aws::DevOpsAgent::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::DevOpsAgent::EndpointParameters`.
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

    # Adds a specific service association to an AgentSpace. It overwrites
    # the existing association of the same service. Returns 201 Created on
    # success.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [required, String] :service_id
    #   The unique identifier of the service.
    #
    # @option params [required, Types::ServiceConfiguration] :configuration
    #   The configuration that directs how AgentSpace interacts with the given
    #   service.
    #
    # @option params [Hash<String,Types::CapabilityConfiguration>] :capabilities
    #   Enabled capabilities for this association.
    #
    # @option params [Types::NotificationPolicy] :notification_policy
    #   The notification policy to set on the new association. If you omit it,
    #   the association receives every notification.
    #
    # @return [Types::AssociateServiceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateServiceOutput#association #association} => Types::Association
    #   * {Types::AssociateServiceOutput#webhook #webhook} => Types::GenericWebhook
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_service({
    #     agent_space_id: "AgentSpaceId", # required
    #     service_id: "ServiceId", # required
    #     configuration: { # required
    #       source_aws: {
    #         account_id: "SourceAwsConfigurationAccountIdString", # required
    #         account_type: "source", # required, accepts source
    #         assumable_role_arn: "RoleArn", # required
    #         external_id: "String",
    #         agent_elevated_role_arn: "RoleArn",
    #         agent_elevated_role_arn_status: "valid", # accepts valid, invalid, pending-confirmation
    #       },
    #       source_aws_org: {
    #         account_type: "source", # required, accepts source
    #         organizational_unit: { # required
    #           organizational_unit_id: "OrgUnitId", # required
    #           account_ids: ["AwsAccountId"],
    #         },
    #         deployment_state: {
    #           deployed_account_count: 1,
    #           issues: [
    #             {
    #               reason_code: "accountSuspended", # required, accepts accountSuspended, accountNotInScope, managementAccountNotSupported, stackInstanceInoperable, accessDenied, deploymentFailed, secondaryAccountLimitExceeded
    #               account_count: 1, # required
    #               account_ids: ["AwsAccountId"], # required
    #               message: "OrgSourceIssueMessage",
    #             },
    #           ],
    #           last_evaluated_at: Time.now,
    #         },
    #       },
    #       aws: {
    #         assumable_role_arn: "RoleArn", # required
    #         account_id: "AWSConfigurationAccountIdString", # required
    #         account_type: "monitor", # required, accepts monitor
    #         agent_elevated_role_arn: "RoleArn",
    #         agent_elevated_role_arn_status: "valid", # accepts valid, invalid, pending-confirmation
    #         service_management_role_arn: "RoleArn",
    #       },
    #       github: {
    #         repo_name: "String", # required
    #         repo_id: "String", # required
    #         owner: "String", # required
    #         owner_type: "organization", # required, accepts organization, user
    #         instance_identifier: "String",
    #         runtime_role_arn: "RoleArn",
    #         release_management_association_id: "AssociationId",
    #       },
    #       slack: {
    #         workspace_id: "SlackConfigurationWorkspaceIdString", # required
    #         workspace_name: "String", # required
    #         transmission_target: { # required
    #           ops_oncall_target: { # required
    #             channel_name: "String",
    #             channel_id: "SlackChannelChannelIdString", # required
    #           },
    #           ops_sre_target: {
    #             channel_name: "String",
    #             channel_id: "SlackChannelChannelIdString", # required
    #           },
    #         },
    #         bidirectional: {
    #           role_arn: "RoleArn", # required
    #           enabled: false,
    #         },
    #       },
    #       dynatrace: {
    #         env_id: "String", # required
    #         resources: ["String"],
    #       },
    #       servicenow: {
    #         instance_id: "String",
    #         auth_scopes: ["String"],
    #       },
    #       mcpservernewrelic: {
    #         account_id: "MCPServerNewRelicConfigurationAccountIdString", # required
    #         endpoint: "MCPServerNewRelicConfigurationEndpointString", # required
    #       },
    #       mcpserverdatadog: {
    #         enabled_elevated_tools: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       mcpserver: {
    #         tools: ["MCPToolsListMemberString"], # required
    #         tool_details: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       gitlab: {
    #         project_id: "String", # required
    #         project_path: "String", # required
    #         instance_identifier: "String",
    #         runtime_role_arn: "RoleArn",
    #         release_management_association_id: "AssociationId",
    #       },
    #       mcpserversplunk: {
    #       },
    #       event_channel: {
    #       },
    #       azure: {
    #         subscription_id: "String", # required
    #       },
    #       azuredevops: {
    #         organization_name: "String", # required
    #         project_id: "String", # required
    #         project_name: "String", # required
    #       },
    #       mcpservergrafana: {
    #         endpoint: "MCPServerGrafanaConfigurationEndpointString", # required
    #         organization_id: "MCPServerGrafanaConfigurationOrganizationIdString",
    #         tools: ["MCPToolsListMemberString"],
    #         enabled_elevated_tools: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       pagerduty: {
    #         services: ["String"], # required
    #         customer_email: "EmailAddress", # required
    #       },
    #       mcpserversigv4: {
    #         tools: ["MCPToolsListMemberString"], # required
    #         tool_details: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       remoteagent: {
    #       },
    #       remoteagentsigv4: {
    #       },
    #       msteams: {
    #         team_id: "Guid", # required
    #         team_name: "String", # required
    #         transmission_target: { # required
    #           ops_oncall_target: {
    #             channel_name: "String", # required
    #             channel_id: "MSTeamsChannelId", # required
    #           },
    #           ops_sre_target: {
    #             channel_name: "String", # required
    #             channel_id: "MSTeamsChannelId", # required
    #           },
    #         },
    #         bidirectional: {
    #           role_arn: "RoleArn", # required
    #           enabled: false,
    #         },
    #       },
    #       agentspace: {
    #         target_agent_space_arn: "AgentSpaceArn", # required
    #         relationship_type: "lead", # required, accepts lead, member, dependency, consumer
    #         target_agent_space_name: "AgentSpaceName",
    #         target_agent_space_description: "Description",
    #       },
    #       release_management: {
    #         name: "DisplayName", # required
    #         network_access: { # required
    #           private_access: {
    #             private_connection_name: "PrivateConnectionName", # required
    #             runtime_role_arn: "RoleArn", # required
    #           },
    #         },
    #       },
    #     },
    #     capabilities: {
    #       "RELEASE_READINESS_REVIEW" => {
    #         enabled: false,
    #         trigger_filter_groups: [
    #           {
    #             events: ["PULL_REQUEST_READY_FOR_REVIEW"], # accepts PULL_REQUEST_READY_FOR_REVIEW, PULL_REQUEST_DRAFT
    #             target_branches: {
    #               patterns: ["TriggerRegexPattern"], # required
    #             },
    #           },
    #         ],
    #       },
    #     },
    #     notification_policy: {
    #       delivery: "ENABLED", # accepts ENABLED, DISABLED
    #       filter: {
    #         priorities: ["CRITICAL"], # accepts CRITICAL, HIGH, MEDIUM, LOW, MINIMAL
    #         source_association_ids: ["AssociationId"],
    #         excluded_triage_outcomes: ["LINKED"], # accepts LINKED, SKIPPED
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.association.agent_space_id #=> String
    #   resp.association.created_at #=> Time
    #   resp.association.updated_at #=> Time
    #   resp.association.status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.association_id #=> String
    #   resp.association.service_id #=> String
    #   resp.association.configuration.source_aws.account_id #=> String
    #   resp.association.configuration.source_aws.account_type #=> String, one of "source"
    #   resp.association.configuration.source_aws.assumable_role_arn #=> String
    #   resp.association.configuration.source_aws.external_id #=> String
    #   resp.association.configuration.source_aws.agent_elevated_role_arn #=> String
    #   resp.association.configuration.source_aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.configuration.source_aws_org.account_type #=> String, one of "source"
    #   resp.association.configuration.source_aws_org.organizational_unit.organizational_unit_id #=> String
    #   resp.association.configuration.source_aws_org.organizational_unit.account_ids #=> Array
    #   resp.association.configuration.source_aws_org.organizational_unit.account_ids[0] #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.deployed_account_count #=> Integer
    #   resp.association.configuration.source_aws_org.deployment_state.issues #=> Array
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].reason_code #=> String, one of "accountSuspended", "accountNotInScope", "managementAccountNotSupported", "stackInstanceInoperable", "accessDenied", "deploymentFailed", "secondaryAccountLimitExceeded"
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_count #=> Integer
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_ids #=> Array
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_ids[0] #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].message #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.last_evaluated_at #=> Time
    #   resp.association.configuration.aws.assumable_role_arn #=> String
    #   resp.association.configuration.aws.account_id #=> String
    #   resp.association.configuration.aws.account_type #=> String, one of "monitor"
    #   resp.association.configuration.aws.agent_elevated_role_arn #=> String
    #   resp.association.configuration.aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.configuration.aws.service_management_role_arn #=> String
    #   resp.association.configuration.github.repo_name #=> String
    #   resp.association.configuration.github.repo_id #=> String
    #   resp.association.configuration.github.owner #=> String
    #   resp.association.configuration.github.owner_type #=> String, one of "organization", "user"
    #   resp.association.configuration.github.instance_identifier #=> String
    #   resp.association.configuration.github.runtime_role_arn #=> String
    #   resp.association.configuration.github.release_management_association_id #=> String
    #   resp.association.configuration.slack.workspace_id #=> String
    #   resp.association.configuration.slack.workspace_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.association.configuration.slack.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.association.configuration.slack.bidirectional.role_arn #=> String
    #   resp.association.configuration.slack.bidirectional.enabled #=> Boolean
    #   resp.association.configuration.dynatrace.env_id #=> String
    #   resp.association.configuration.dynatrace.resources #=> Array
    #   resp.association.configuration.dynatrace.resources[0] #=> String
    #   resp.association.configuration.servicenow.instance_id #=> String
    #   resp.association.configuration.servicenow.auth_scopes #=> Array
    #   resp.association.configuration.servicenow.auth_scopes[0] #=> String
    #   resp.association.configuration.mcpservernewrelic.account_id #=> String
    #   resp.association.configuration.mcpservernewrelic.endpoint #=> String
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools #=> Array
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools[0].name #=> String
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.mcpserver.tools #=> Array
    #   resp.association.configuration.mcpserver.tools[0] #=> String
    #   resp.association.configuration.mcpserver.tool_details #=> Array
    #   resp.association.configuration.mcpserver.tool_details[0].name #=> String
    #   resp.association.configuration.mcpserver.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.gitlab.project_id #=> String
    #   resp.association.configuration.gitlab.project_path #=> String
    #   resp.association.configuration.gitlab.instance_identifier #=> String
    #   resp.association.configuration.gitlab.runtime_role_arn #=> String
    #   resp.association.configuration.gitlab.release_management_association_id #=> String
    #   resp.association.configuration.azure.subscription_id #=> String
    #   resp.association.configuration.azuredevops.organization_name #=> String
    #   resp.association.configuration.azuredevops.project_id #=> String
    #   resp.association.configuration.azuredevops.project_name #=> String
    #   resp.association.configuration.mcpservergrafana.endpoint #=> String
    #   resp.association.configuration.mcpservergrafana.organization_id #=> String
    #   resp.association.configuration.mcpservergrafana.tools #=> Array
    #   resp.association.configuration.mcpservergrafana.tools[0] #=> String
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools #=> Array
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools[0].name #=> String
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.pagerduty.services #=> Array
    #   resp.association.configuration.pagerduty.services[0] #=> String
    #   resp.association.configuration.pagerduty.customer_email #=> String
    #   resp.association.configuration.mcpserversigv4.tools #=> Array
    #   resp.association.configuration.mcpserversigv4.tools[0] #=> String
    #   resp.association.configuration.mcpserversigv4.tool_details #=> Array
    #   resp.association.configuration.mcpserversigv4.tool_details[0].name #=> String
    #   resp.association.configuration.mcpserversigv4.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.msteams.team_id #=> String
    #   resp.association.configuration.msteams.team_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.association.configuration.msteams.bidirectional.role_arn #=> String
    #   resp.association.configuration.msteams.bidirectional.enabled #=> Boolean
    #   resp.association.configuration.agentspace.target_agent_space_arn #=> String
    #   resp.association.configuration.agentspace.relationship_type #=> String, one of "lead", "member", "dependency", "consumer"
    #   resp.association.configuration.agentspace.target_agent_space_name #=> String
    #   resp.association.configuration.agentspace.target_agent_space_description #=> String
    #   resp.association.configuration.release_management.name #=> String
    #   resp.association.configuration.release_management.network_access.private_access.private_connection_name #=> String
    #   resp.association.configuration.release_management.network_access.private_access.runtime_role_arn #=> String
    #   resp.association.capabilities #=> Hash
    #   resp.association.capabilities["CapabilityType"].enabled #=> Boolean
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].events #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].events[0] #=> String, one of "PULL_REQUEST_READY_FOR_REVIEW", "PULL_REQUEST_DRAFT"
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns[0] #=> String
    #   resp.association.notification_policy.delivery #=> String, one of "ENABLED", "DISABLED"
    #   resp.association.notification_policy.filter.priorities #=> Array
    #   resp.association.notification_policy.filter.priorities[0] #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.association.notification_policy.filter.source_association_ids #=> Array
    #   resp.association.notification_policy.filter.source_association_ids[0] #=> String
    #   resp.association.notification_policy.filter.excluded_triage_outcomes #=> Array
    #   resp.association.notification_policy.filter.excluded_triage_outcomes[0] #=> String, one of "LINKED", "SKIPPED"
    #   resp.webhook.webhook_url #=> String
    #   resp.webhook.webhook_id #=> String
    #   resp.webhook.webhook_type #=> String, one of "hmac", "apikey", "gitlab", "pagerduty"
    #   resp.webhook.webhook_secret #=> String
    #   resp.webhook.api_key #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/AssociateService AWS API Documentation
    #
    # @overload associate_service(params = {})
    # @param [Hash] params ({})
    def associate_service(params = {}, options = {})
      req = build_request(:associate_service, params)
      req.send_request(options)
    end

    # Creates a new AgentSpace with the specified name and description.
    # Duplicate space names are allowed.
    #
    # @option params [required, String] :name
    #   The name of the AgentSpace.
    #
    # @option params [String] :description
    #   The description of the AgentSpace.
    #
    # @option params [String] :locale
    #   The locale for the AgentSpace, which determines the language used in
    #   agent responses.
    #
    # @option params [String] :kms_key_arn
    #   The ARN of the AWS Key Management Service (AWS KMS) customer managed
    #   key that's used to encrypt resources.
    #
    # @option params [String] :client_token
    #   Client-provided token to ensure request idempotency. When the same
    #   token is provided in subsequent calls, the same response is returned
    #   within a 8-hour window.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the AgentSpace at creation time.
    #
    # @option params [Hash<String,Boolean>] :preferences
    #   The preferences to configure on the agent space. Preferences not
    #   provided take their default values.
    #
    # @option params [String] :aws_source_mode
    #   Specifies whether the AgentSpace's Amazon Web Services source
    #   configuration targets an individual Amazon Web Services account or an
    #   Amazon Web Services Organization.
    #
    # @return [Types::CreateAgentSpaceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAgentSpaceOutput#agent_space #agent_space} => Types::AgentSpace
    #   * {Types::CreateAgentSpaceOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_agent_space({
    #     name: "AgentSpaceName", # required
    #     description: "Description",
    #     locale: "Locale",
    #     kms_key_arn: "KmsKeyArn",
    #     client_token: "CreateAgentSpaceInputClientTokenString",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     preferences: {
    #       "elevatedActionsEnabled" => false,
    #     },
    #     aws_source_mode: "standalone", # accepts standalone, organization
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_space.name #=> String
    #   resp.agent_space.description #=> String
    #   resp.agent_space.locale #=> String
    #   resp.agent_space.created_at #=> Time
    #   resp.agent_space.updated_at #=> Time
    #   resp.agent_space.kms_key_arn #=> String
    #   resp.agent_space.agent_space_id #=> String
    #   resp.agent_space.preferences #=> Hash
    #   resp.agent_space.preferences["AgentSpacePreferenceKey"] #=> Boolean
    #   resp.agent_space.aws_source_mode #=> String, one of "standalone", "organization"
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/CreateAgentSpace AWS API Documentation
    #
    # @overload create_agent_space(params = {})
    # @param [Hash] params ({})
    def create_agent_space(params = {}, options = {})
      req = build_request(:create_agent_space, params)
      req.send_request(options)
    end

    # Creates a new asset in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space where the asset will be
    #   created
    #
    # @option params [required, String] :asset_type
    #   The type of asset to create
    #
    # @option params [Hash,Array,String,Numeric,Boolean] :metadata
    #   The metadata describing this asset
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [required, Types::AssetContent] :content
    #   The content for the asset. Provide a single file, a zip bundle, or a
    #   sourceUrl to import from an external source.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier used for idempotent asset creation
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateAssetResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAssetResponse#asset #asset} => Types::Asset
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_asset({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_type: "AssetType", # required
    #     metadata: {
    #     },
    #     content: { # required
    #       file: {
    #         path: "AssetFilePath", # required
    #         body: { # required
    #           bytes: "data",
    #           text: "AssetFileText",
    #         },
    #         metadata: {
    #         },
    #       },
    #       zip: {
    #         zip_file: "data", # required
    #       },
    #       source_url: {
    #         url: "AssetContentUrl", # required
    #       },
    #     },
    #     client_token: "CreateAssetRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.asset.asset_id #=> String
    #   resp.asset.asset_type #=> String
    #   resp.asset.version #=> Integer
    #   resp.asset.created_at #=> Time
    #   resp.asset.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/CreateAsset AWS API Documentation
    #
    # @overload create_asset(params = {})
    # @param [Hash] params ({})
    def create_asset(params = {}, options = {})
      req = build_request(:create_asset, params)
      req.send_request(options)
    end

    # Creates a file in an asset
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset to create the file in
    #
    # @option params [required, String] :path
    #   The path of the file within the asset
    #
    # @option params [required, Types::AssetFileBody] :content
    #   The content of the file to create
    #
    # @option params [Hash,Array,String,Numeric,Boolean] :metadata
    #   Optional metadata describing this file
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier used for idempotent asset file
    #   creation
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateAssetFileResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAssetFileResponse#file #file} => Types::AssetFile
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_asset_file({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     path: "AssetFilePath", # required
    #     content: { # required
    #       bytes: "data",
    #       text: "AssetFileText",
    #     },
    #     metadata: {
    #     },
    #     client_token: "CreateAssetFileRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.file.path #=> String
    #   resp.file.content.bytes #=> String
    #   resp.file.content.text #=> String
    #   resp.file.version #=> Integer
    #   resp.file.created_at #=> Time
    #   resp.file.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/CreateAssetFile AWS API Documentation
    #
    # @overload create_asset_file(params = {})
    # @param [Hash] params ({})
    def create_asset_file(params = {}, options = {})
      req = build_request(:create_asset_file, params)
      req.send_request(options)
    end

    # Creates a new backlog task in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space where the task will be
    #   created
    #
    # @option params [Types::ReferenceInput] :reference
    #   Optional reference information for the task
    #
    # @option params [required, String] :task_type
    #   The type of task being created
    #
    # @option params [required, String] :title
    #   The title of the backlog task
    #
    # @option params [String] :description
    #   Optional detailed description of the task
    #
    # @option params [required, String] :priority
    #   The priority level of the task
    #
    # @option params [String] :client_token
    #   Client-provided token for idempotent operations
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateBacklogTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateBacklogTaskResponse#task #task} => Types::Task
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_backlog_task({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     reference: {
    #       system: "ReferenceInputSystemString", # required
    #       title: "ReferenceInputTitleString",
    #       reference_id: "ResourceId", # required
    #       reference_url: "ReferenceInputReferenceUrlString", # required
    #       association_id: "ResourceId", # required
    #     },
    #     task_type: "INVESTIGATION", # required, accepts INVESTIGATION, EVALUATION, RELEASE_READINESS_REVIEW, RELEASE_TESTING, CODE_CHANGE_RISK_ANALYSIS
    #     title: "BacklogTaskTitle", # required
    #     description: "BacklogTaskDescription",
    #     priority: "CRITICAL", # required, accepts CRITICAL, HIGH, MEDIUM, LOW, MINIMAL
    #     client_token: "CreateBacklogTaskRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.task.agent_space_id #=> String
    #   resp.task.task_id #=> String
    #   resp.task.execution_id #=> String
    #   resp.task.title #=> String
    #   resp.task.description #=> String
    #   resp.task.reference.system #=> String
    #   resp.task.reference.title #=> String
    #   resp.task.reference.reference_id #=> String
    #   resp.task.reference.reference_url #=> String
    #   resp.task.reference.association_id #=> String
    #   resp.task.task_type #=> String, one of "INVESTIGATION", "EVALUATION", "RELEASE_READINESS_REVIEW", "RELEASE_TESTING", "CODE_CHANGE_RISK_ANALYSIS"
    #   resp.task.priority #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.task.status #=> String, one of "PENDING_TRIAGE", "LINKED", "PENDING_START", "IN_PROGRESS", "PENDING_CUSTOMER_APPROVAL", "COMPLETED", "FAILED", "TIMED_OUT", "CANCELED", "SKIPPED", "WAITING"
    #   resp.task.created_at #=> Time
    #   resp.task.updated_at #=> Time
    #   resp.task.version #=> Integer
    #   resp.task.primary_task_id #=> String
    #   resp.task.status_reason #=> String
    #   resp.task.has_linked_tasks #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/CreateBacklogTask AWS API Documentation
    #
    # @overload create_backlog_task(params = {})
    # @param [Hash] params ({})
    def create_backlog_task(params = {}, options = {})
      req = build_request(:create_backlog_task, params)
      req.send_request(options)
    end

    # Creates a new chat execution in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space where the chat will be
    #   created.
    #
    # @option params [String] :user_id
    #   The user identifier for the chat. This field is deprecated and will be
    #   ignored — the service resolves user identity from the authenticated
    #   session.
    #
    # @option params [String] :user_type
    #   The authentication type of the user
    #
    # @return [Types::CreateChatResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateChatResponse#execution_id #execution_id} => String
    #   * {Types::CreateChatResponse#created_at #created_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_chat({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     user_id: "ResourceId",
    #     user_type: "IAM", # accepts IAM, IDC, IDP
    #   })
    #
    # @example Response structure
    #
    #   resp.execution_id #=> String
    #   resp.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/CreateChat AWS API Documentation
    #
    # @overload create_chat(params = {})
    # @param [Hash] params ({})
    def create_chat(params = {}, options = {})
      req = build_request(:create_chat, params)
      req.send_request(options)
    end

    # Creates a Private Connection to a target resource.
    #
    # @option params [required, String] :name
    #   Unique name for this Private Connection within the account.
    #
    # @option params [required, Types::PrivateConnectionMode] :mode
    #   Private Connection mode configuration.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the Private Connection at creation time.
    #
    # @return [Types::CreatePrivateConnectionOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePrivateConnectionOutput#name #name} => String
    #   * {Types::CreatePrivateConnectionOutput#type #type} => String
    #   * {Types::CreatePrivateConnectionOutput#resource_gateway_id #resource_gateway_id} => String
    #   * {Types::CreatePrivateConnectionOutput#host_address #host_address} => String
    #   * {Types::CreatePrivateConnectionOutput#vpc_id #vpc_id} => String
    #   * {Types::CreatePrivateConnectionOutput#resource_configuration_id #resource_configuration_id} => String
    #   * {Types::CreatePrivateConnectionOutput#status #status} => String
    #   * {Types::CreatePrivateConnectionOutput#certificate_expiry_time #certificate_expiry_time} => Time
    #   * {Types::CreatePrivateConnectionOutput#dns_resolution #dns_resolution} => String
    #   * {Types::CreatePrivateConnectionOutput#failure_message #failure_message} => String
    #   * {Types::CreatePrivateConnectionOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_private_connection({
    #     name: "PrivateConnectionName", # required
    #     mode: { # required
    #       service_managed: {
    #         host_address: "IpAddressOrDnsName", # required
    #         vpc_id: "VpcId", # required
    #         subnet_ids: ["SubnetId"], # required
    #         security_group_ids: ["SecurityGroupId"],
    #         ip_address_type: "IPV4", # accepts IPV4, IPV6, DUAL_STACK
    #         ipv4_addresses_per_eni: 1,
    #         port_ranges: ["PortRange"],
    #         certificate: "CertificateString",
    #         dns_resolution: "PUBLIC", # accepts PUBLIC, IN_VPC
    #       },
    #       self_managed: {
    #         resource_configuration_id: "ResourceConfigurationArn", # required
    #         certificate: "CertificateString",
    #       },
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.name #=> String
    #   resp.type #=> String, one of "SELF_MANAGED", "SERVICE_MANAGED"
    #   resp.resource_gateway_id #=> String
    #   resp.host_address #=> String
    #   resp.vpc_id #=> String
    #   resp.resource_configuration_id #=> String
    #   resp.status #=> String, one of "ACTIVE", "CREATE_IN_PROGRESS", "CREATE_FAILED", "DELETE_IN_PROGRESS", "DELETE_FAILED"
    #   resp.certificate_expiry_time #=> Time
    #   resp.dns_resolution #=> String, one of "PUBLIC", "IN_VPC"
    #   resp.failure_message #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/CreatePrivateConnection AWS API Documentation
    #
    # @overload create_private_connection(params = {})
    # @param [Hash] params ({})
    def create_private_connection(params = {}, options = {})
      req = build_request(:create_private_connection, params)
      req.send_request(options)
    end

    # Creates a new Trigger in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space where the Trigger will be
    #   created
    #
    # @option params [required, String] :type
    #   How the new Trigger fires
    #
    # @option params [required, Types::TriggerCondition] :condition
    #   The condition that fires the new Trigger
    #
    # @option params [required, Hash,Array,String,Numeric,Boolean] :action
    #   The action the new Trigger performs when it fires
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [String] :status
    #   The initial status of the Trigger
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier used for idempotent Trigger
    #   creation
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateTriggerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTriggerResponse#trigger #trigger} => Types::Trigger
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_trigger({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     type: "TriggerType", # required
    #     condition: { # required
    #       schedule: {
    #         expression: "ScheduleExpression",
    #         spec: {
    #           cron: {
    #             expression: "ScheduleExpression", # required
    #           },
    #           time_range: {
    #             start_after: "TimeOfDay", # required
    #             start_before: "TimeOfDay", # required
    #             recurrence: { # required
    #               daily: {
    #               },
    #               weekly: {
    #                 day_of_week: "MONDAY", # required, accepts MONDAY, TUESDAY, WEDNESDAY, THURSDAY, FRIDAY, SATURDAY, SUNDAY
    #               },
    #               monthly: {
    #                 day_of_month: 1, # required
    #               },
    #             },
    #           },
    #         },
    #       },
    #     },
    #     action: { # required
    #     },
    #     status: "TriggerStatus",
    #     client_token: "CreateTriggerRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.trigger.trigger_id #=> String
    #   resp.trigger.agent_space_id #=> String
    #   resp.trigger.type #=> String
    #   resp.trigger.condition.schedule.expression #=> String
    #   resp.trigger.condition.schedule.spec.cron.expression #=> String
    #   resp.trigger.condition.schedule.spec.time_range.start_after #=> String
    #   resp.trigger.condition.schedule.spec.time_range.start_before #=> String
    #   resp.trigger.condition.schedule.spec.time_range.recurrence.weekly.day_of_week #=> String, one of "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"
    #   resp.trigger.condition.schedule.spec.time_range.recurrence.monthly.day_of_month #=> Integer
    #   resp.trigger.status #=> String
    #   resp.trigger.created_at #=> Time
    #   resp.trigger.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/CreateTrigger AWS API Documentation
    #
    # @overload create_trigger(params = {})
    # @param [Hash] params ({})
    def create_trigger(params = {}, options = {})
      req = build_request(:create_trigger, params)
      req.send_request(options)
    end

    # Deletes an AgentSpace. This operation is idempotent and returns a 204
    # No Content response on success.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_agent_space({
    #     agent_space_id: "AgentSpaceId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DeleteAgentSpace AWS API Documentation
    #
    # @overload delete_agent_space(params = {})
    # @param [Hash] params ({})
    def delete_agent_space(params = {}, options = {})
      req = build_request(:delete_agent_space, params)
      req.send_request(options)
    end

    # Deletes an asset and all its files from the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset to delete
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_asset({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DeleteAsset AWS API Documentation
    #
    # @overload delete_asset(params = {})
    # @param [Hash] params ({})
    def delete_asset(params = {}, options = {})
      req = build_request(:delete_asset, params)
      req.send_request(options)
    end

    # Deletes a file from an asset
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset containing the file
    #
    # @option params [required, String] :path
    #   The path of the file within the asset to delete
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_asset_file({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     path: "AssetFilePath", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DeleteAssetFile AWS API Documentation
    #
    # @overload delete_asset_file(params = {})
    # @param [Hash] params ({})
    def delete_asset_file(params = {}, options = {})
      req = build_request(:delete_asset_file, params)
      req.send_request(options)
    end

    # Deletes a Private Connection. The deletion is asynchronous and returns
    # DELETE\_IN\_PROGRESS status.
    #
    # @option params [required, String] :name
    #   The name of the Private Connection.
    #
    # @return [Types::DeletePrivateConnectionOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeletePrivateConnectionOutput#name #name} => String
    #   * {Types::DeletePrivateConnectionOutput#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_private_connection({
    #     name: "PrivateConnectionName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.name #=> String
    #   resp.status #=> String, one of "ACTIVE", "CREATE_IN_PROGRESS", "CREATE_FAILED", "DELETE_IN_PROGRESS", "DELETE_FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DeletePrivateConnection AWS API Documentation
    #
    # @overload delete_private_connection(params = {})
    # @param [Hash] params ({})
    def delete_private_connection(params = {}, options = {})
      req = build_request(:delete_private_connection, params)
      req.send_request(options)
    end

    # Deletes a Trigger from the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the Trigger
    #
    # @option params [required, String] :trigger_id
    #   The unique identifier of the Trigger to delete
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_trigger({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     trigger_id: "ResourceId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DeleteTrigger AWS API Documentation
    #
    # @overload delete_trigger(params = {})
    # @param [Hash] params ({})
    def delete_trigger(params = {}, options = {})
      req = build_request(:delete_trigger, params)
      req.send_request(options)
    end

    # Deregister a service
    #
    # @option params [required, String] :service_id
    #   The service id to deregister. A service can only be deregistered if it
    #   is not associated with any AgentSpace.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.deregister_service({
    #     service_id: "ServiceId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DeregisterService AWS API Documentation
    #
    # @overload deregister_service(params = {})
    # @param [Hash] params ({})
    def deregister_service(params = {}, options = {})
      req = build_request(:deregister_service, params)
      req.send_request(options)
    end

    # Retrieves details of an existing Private Connection.
    #
    # @option params [required, String] :name
    #   The name of the Private Connection.
    #
    # @return [Types::DescribePrivateConnectionOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribePrivateConnectionOutput#name #name} => String
    #   * {Types::DescribePrivateConnectionOutput#type #type} => String
    #   * {Types::DescribePrivateConnectionOutput#resource_gateway_id #resource_gateway_id} => String
    #   * {Types::DescribePrivateConnectionOutput#host_address #host_address} => String
    #   * {Types::DescribePrivateConnectionOutput#vpc_id #vpc_id} => String
    #   * {Types::DescribePrivateConnectionOutput#resource_configuration_id #resource_configuration_id} => String
    #   * {Types::DescribePrivateConnectionOutput#status #status} => String
    #   * {Types::DescribePrivateConnectionOutput#certificate_expiry_time #certificate_expiry_time} => Time
    #   * {Types::DescribePrivateConnectionOutput#dns_resolution #dns_resolution} => String
    #   * {Types::DescribePrivateConnectionOutput#failure_message #failure_message} => String
    #   * {Types::DescribePrivateConnectionOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_private_connection({
    #     name: "PrivateConnectionName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.name #=> String
    #   resp.type #=> String, one of "SELF_MANAGED", "SERVICE_MANAGED"
    #   resp.resource_gateway_id #=> String
    #   resp.host_address #=> String
    #   resp.vpc_id #=> String
    #   resp.resource_configuration_id #=> String
    #   resp.status #=> String, one of "ACTIVE", "CREATE_IN_PROGRESS", "CREATE_FAILED", "DELETE_IN_PROGRESS", "DELETE_FAILED"
    #   resp.certificate_expiry_time #=> Time
    #   resp.dns_resolution #=> String, one of "PUBLIC", "IN_VPC"
    #   resp.failure_message #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DescribePrivateConnection AWS API Documentation
    #
    # @overload describe_private_connection(params = {})
    # @param [Hash] params ({})
    def describe_private_connection(params = {}, options = {})
      req = build_request(:describe_private_connection, params)
      req.send_request(options)
    end

    # Disable the Operator App for the specified AgentSpace
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [String] :auth_flow
    #   The authentication flow configured for the operator App. e.g. idc
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disable_operator_app({
    #     agent_space_id: "AgentSpaceId", # required
    #     auth_flow: "iam", # accepts iam, idc, idp
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DisableOperatorApp AWS API Documentation
    #
    # @overload disable_operator_app(params = {})
    # @param [Hash] params ({})
    def disable_operator_app(params = {}, options = {})
      req = build_request(:disable_operator_app, params)
      req.send_request(options)
    end

    # Deletes a specific service association from an AgentSpace. This
    # operation is idempotent and returns a 204 No Content response on
    # success.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [required, String] :association_id
    #   The unique identifier of the given association.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_service({
    #     agent_space_id: "AgentSpaceId", # required
    #     association_id: "AssociationId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/DisassociateService AWS API Documentation
    #
    # @overload disassociate_service(params = {})
    # @param [Hash] params ({})
    def disassociate_service(params = {}, options = {})
      req = build_request(:disassociate_service, params)
      req.send_request(options)
    end

    # Enable the Operator App to access the given AgentSpace
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [required, String] :auth_flow
    #   The authentication flow configured for the operator App. e.g. iam or
    #   idc
    #
    # @option params [required, String] :operator_app_role_arn
    #   The IAM role end users assume to access AIDevOps APIs
    #
    # @option params [String] :idc_instance_arn
    #   The IdC instance Arn used to create an IdC auth application
    #
    # @option params [String] :issuer_url
    #   The OIDC issuer URL of the external Identity Provider
    #
    # @option params [String] :idp_client_id
    #   The OIDC client ID for the IdP application
    #
    # @option params [String] :idp_client_secret
    #   The OIDC client secret for the IdP application
    #
    # @option params [String] :provider
    #   The Identity Provider name (e.g., Entra, Okta, Google)
    #
    # @return [Types::EnableOperatorAppOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::EnableOperatorAppOutput#agent_space_id #agent_space_id} => String
    #   * {Types::EnableOperatorAppOutput#operator_app_url #operator_app_url} => String
    #   * {Types::EnableOperatorAppOutput#iam #iam} => Types::IamAuthConfiguration
    #   * {Types::EnableOperatorAppOutput#idc #idc} => Types::IdcAuthConfiguration
    #   * {Types::EnableOperatorAppOutput#idp #idp} => Types::IdpAuthConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.enable_operator_app({
    #     agent_space_id: "AgentSpaceId", # required
    #     auth_flow: "iam", # required, accepts iam, idc, idp
    #     operator_app_role_arn: "RoleArn", # required
    #     idc_instance_arn: "String",
    #     issuer_url: "String",
    #     idp_client_id: "IdpClientId",
    #     idp_client_secret: "IdpClientSecret",
    #     provider: "String",
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_space_id #=> String
    #   resp.operator_app_url #=> String
    #   resp.iam.operator_app_role_arn #=> String
    #   resp.iam.created_at #=> Time
    #   resp.iam.updated_at #=> Time
    #   resp.idc.operator_app_role_arn #=> String
    #   resp.idc.idc_instance_arn #=> String
    #   resp.idc.idc_application_arn #=> String
    #   resp.idc.created_at #=> Time
    #   resp.idc.updated_at #=> Time
    #   resp.idp.issuer_url #=> String
    #   resp.idp.client_id #=> String
    #   resp.idp.operator_app_role_arn #=> String
    #   resp.idp.provider #=> String
    #   resp.idp.created_at #=> Time
    #   resp.idp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/EnableOperatorApp AWS API Documentation
    #
    # @overload enable_operator_app(params = {})
    # @param [Hash] params ({})
    def enable_operator_app(params = {}, options = {})
      req = build_request(:enable_operator_app, params)
      req.send_request(options)
    end

    # Retrieves monthly account usage metrics and limits for the AWS
    # account.
    #
    # @return [Types::GetAccountUsageOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAccountUsageOutput#monthly_account_investigation_hours #monthly_account_investigation_hours} => Types::UsageMetric
    #   * {Types::GetAccountUsageOutput#monthly_account_evaluation_hours #monthly_account_evaluation_hours} => Types::UsageMetric
    #   * {Types::GetAccountUsageOutput#monthly_account_system_learning_hours #monthly_account_system_learning_hours} => Types::UsageMetric
    #   * {Types::GetAccountUsageOutput#monthly_account_on_demand_hours #monthly_account_on_demand_hours} => Types::UsageMetric
    #   * {Types::GetAccountUsageOutput#monthly_account_grader_hours #monthly_account_grader_hours} => Types::UsageMetric
    #   * {Types::GetAccountUsageOutput#usage_period_start_time #usage_period_start_time} => Time
    #   * {Types::GetAccountUsageOutput#usage_period_end_time #usage_period_end_time} => Time
    #
    # @example Response structure
    #
    #   resp.monthly_account_investigation_hours.limit #=> Integer
    #   resp.monthly_account_investigation_hours.usage #=> Float
    #   resp.monthly_account_evaluation_hours.limit #=> Integer
    #   resp.monthly_account_evaluation_hours.usage #=> Float
    #   resp.monthly_account_system_learning_hours.limit #=> Integer
    #   resp.monthly_account_system_learning_hours.usage #=> Float
    #   resp.monthly_account_on_demand_hours.limit #=> Integer
    #   resp.monthly_account_on_demand_hours.usage #=> Float
    #   resp.monthly_account_grader_hours.limit #=> Integer
    #   resp.monthly_account_grader_hours.usage #=> Float
    #   resp.usage_period_start_time #=> Time
    #   resp.usage_period_end_time #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetAccountUsage AWS API Documentation
    #
    # @overload get_account_usage(params = {})
    # @param [Hash] params ({})
    def get_account_usage(params = {}, options = {})
      req = build_request(:get_account_usage, params)
      req.send_request(options)
    end

    # Retrieves detailed information about a specific AgentSpace.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [String] :included_data
    #   How much data to include in the response.
    #
    # @return [Types::GetAgentSpaceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAgentSpaceOutput#agent_space #agent_space} => Types::AgentSpace
    #   * {Types::GetAgentSpaceOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_agent_space({
    #     agent_space_id: "AgentSpaceId", # required
    #     included_data: "METADATA_ONLY", # accepts METADATA_ONLY, ALL_DATA
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_space.name #=> String
    #   resp.agent_space.description #=> String
    #   resp.agent_space.locale #=> String
    #   resp.agent_space.created_at #=> Time
    #   resp.agent_space.updated_at #=> Time
    #   resp.agent_space.kms_key_arn #=> String
    #   resp.agent_space.agent_space_id #=> String
    #   resp.agent_space.preferences #=> Hash
    #   resp.agent_space.preferences["AgentSpacePreferenceKey"] #=> Boolean
    #   resp.agent_space.aws_source_mode #=> String, one of "standalone", "organization"
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetAgentSpace AWS API Documentation
    #
    # @overload get_agent_space(params = {})
    # @param [Hash] params ({})
    def get_agent_space(params = {}, options = {})
      req = build_request(:get_agent_space, params)
      req.send_request(options)
    end

    # Gets an asset from the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset to retrieve
    #
    # @option params [Integer] :asset_version
    #   The specific version of the asset to retrieve. If omitted, the latest
    #   version is returned.
    #
    # @return [Types::GetAssetResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAssetResponse#asset #asset} => Types::Asset
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_asset({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     asset_version: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.asset.asset_id #=> String
    #   resp.asset.asset_type #=> String
    #   resp.asset.version #=> Integer
    #   resp.asset.created_at #=> Time
    #   resp.asset.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetAsset AWS API Documentation
    #
    # @overload get_asset(params = {})
    # @param [Hash] params ({})
    def get_asset(params = {}, options = {})
      req = build_request(:get_asset, params)
      req.send_request(options)
    end

    # Gets an asset's content as a zip bundle
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset
    #
    # @option params [Integer] :asset_version
    #   The specific asset version to export. If omitted, the latest version
    #   is returned.
    #
    # @return [Types::GetAssetContentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAssetContentResponse#content #content} => Types::AssetZipContent
    #   * {Types::GetAssetContentResponse#version #version} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_asset_content({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     asset_version: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.content.zip_file #=> String
    #   resp.version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetAssetContent AWS API Documentation
    #
    # @overload get_asset_content(params = {})
    # @param [Hash] params ({})
    def get_asset_content(params = {}, options = {})
      req = build_request(:get_asset_content, params)
      req.send_request(options)
    end

    # Gets a file from an asset
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset containing the file
    #
    # @option params [required, String] :path
    #   The path of the file within the asset to retrieve
    #
    # @option params [Integer] :asset_version
    #   The specific asset version to retrieve the file from. If omitted, the
    #   latest version is returned.
    #
    # @return [Types::GetAssetFileResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAssetFileResponse#file #file} => Types::AssetFile
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_asset_file({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     path: "AssetFilePath", # required
    #     asset_version: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.file.path #=> String
    #   resp.file.content.bytes #=> String
    #   resp.file.content.text #=> String
    #   resp.file.version #=> Integer
    #   resp.file.created_at #=> Time
    #   resp.file.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetAssetFile AWS API Documentation
    #
    # @overload get_asset_file(params = {})
    # @param [Hash] params ({})
    def get_asset_file(params = {}, options = {})
      req = build_request(:get_asset_file, params)
      req.send_request(options)
    end

    # Retrieves given associations configured for a specific AgentSpace.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [required, String] :association_id
    #   The unique identifier of the given association.
    #
    # @return [Types::GetAssociationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAssociationOutput#association #association} => Types::Association
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_association({
    #     agent_space_id: "AgentSpaceId", # required
    #     association_id: "AssociationId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.association.agent_space_id #=> String
    #   resp.association.created_at #=> Time
    #   resp.association.updated_at #=> Time
    #   resp.association.status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.association_id #=> String
    #   resp.association.service_id #=> String
    #   resp.association.configuration.source_aws.account_id #=> String
    #   resp.association.configuration.source_aws.account_type #=> String, one of "source"
    #   resp.association.configuration.source_aws.assumable_role_arn #=> String
    #   resp.association.configuration.source_aws.external_id #=> String
    #   resp.association.configuration.source_aws.agent_elevated_role_arn #=> String
    #   resp.association.configuration.source_aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.configuration.source_aws_org.account_type #=> String, one of "source"
    #   resp.association.configuration.source_aws_org.organizational_unit.organizational_unit_id #=> String
    #   resp.association.configuration.source_aws_org.organizational_unit.account_ids #=> Array
    #   resp.association.configuration.source_aws_org.organizational_unit.account_ids[0] #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.deployed_account_count #=> Integer
    #   resp.association.configuration.source_aws_org.deployment_state.issues #=> Array
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].reason_code #=> String, one of "accountSuspended", "accountNotInScope", "managementAccountNotSupported", "stackInstanceInoperable", "accessDenied", "deploymentFailed", "secondaryAccountLimitExceeded"
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_count #=> Integer
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_ids #=> Array
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_ids[0] #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].message #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.last_evaluated_at #=> Time
    #   resp.association.configuration.aws.assumable_role_arn #=> String
    #   resp.association.configuration.aws.account_id #=> String
    #   resp.association.configuration.aws.account_type #=> String, one of "monitor"
    #   resp.association.configuration.aws.agent_elevated_role_arn #=> String
    #   resp.association.configuration.aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.configuration.aws.service_management_role_arn #=> String
    #   resp.association.configuration.github.repo_name #=> String
    #   resp.association.configuration.github.repo_id #=> String
    #   resp.association.configuration.github.owner #=> String
    #   resp.association.configuration.github.owner_type #=> String, one of "organization", "user"
    #   resp.association.configuration.github.instance_identifier #=> String
    #   resp.association.configuration.github.runtime_role_arn #=> String
    #   resp.association.configuration.github.release_management_association_id #=> String
    #   resp.association.configuration.slack.workspace_id #=> String
    #   resp.association.configuration.slack.workspace_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.association.configuration.slack.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.association.configuration.slack.bidirectional.role_arn #=> String
    #   resp.association.configuration.slack.bidirectional.enabled #=> Boolean
    #   resp.association.configuration.dynatrace.env_id #=> String
    #   resp.association.configuration.dynatrace.resources #=> Array
    #   resp.association.configuration.dynatrace.resources[0] #=> String
    #   resp.association.configuration.servicenow.instance_id #=> String
    #   resp.association.configuration.servicenow.auth_scopes #=> Array
    #   resp.association.configuration.servicenow.auth_scopes[0] #=> String
    #   resp.association.configuration.mcpservernewrelic.account_id #=> String
    #   resp.association.configuration.mcpservernewrelic.endpoint #=> String
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools #=> Array
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools[0].name #=> String
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.mcpserver.tools #=> Array
    #   resp.association.configuration.mcpserver.tools[0] #=> String
    #   resp.association.configuration.mcpserver.tool_details #=> Array
    #   resp.association.configuration.mcpserver.tool_details[0].name #=> String
    #   resp.association.configuration.mcpserver.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.gitlab.project_id #=> String
    #   resp.association.configuration.gitlab.project_path #=> String
    #   resp.association.configuration.gitlab.instance_identifier #=> String
    #   resp.association.configuration.gitlab.runtime_role_arn #=> String
    #   resp.association.configuration.gitlab.release_management_association_id #=> String
    #   resp.association.configuration.azure.subscription_id #=> String
    #   resp.association.configuration.azuredevops.organization_name #=> String
    #   resp.association.configuration.azuredevops.project_id #=> String
    #   resp.association.configuration.azuredevops.project_name #=> String
    #   resp.association.configuration.mcpservergrafana.endpoint #=> String
    #   resp.association.configuration.mcpservergrafana.organization_id #=> String
    #   resp.association.configuration.mcpservergrafana.tools #=> Array
    #   resp.association.configuration.mcpservergrafana.tools[0] #=> String
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools #=> Array
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools[0].name #=> String
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.pagerduty.services #=> Array
    #   resp.association.configuration.pagerduty.services[0] #=> String
    #   resp.association.configuration.pagerduty.customer_email #=> String
    #   resp.association.configuration.mcpserversigv4.tools #=> Array
    #   resp.association.configuration.mcpserversigv4.tools[0] #=> String
    #   resp.association.configuration.mcpserversigv4.tool_details #=> Array
    #   resp.association.configuration.mcpserversigv4.tool_details[0].name #=> String
    #   resp.association.configuration.mcpserversigv4.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.msteams.team_id #=> String
    #   resp.association.configuration.msteams.team_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.association.configuration.msteams.bidirectional.role_arn #=> String
    #   resp.association.configuration.msteams.bidirectional.enabled #=> Boolean
    #   resp.association.configuration.agentspace.target_agent_space_arn #=> String
    #   resp.association.configuration.agentspace.relationship_type #=> String, one of "lead", "member", "dependency", "consumer"
    #   resp.association.configuration.agentspace.target_agent_space_name #=> String
    #   resp.association.configuration.agentspace.target_agent_space_description #=> String
    #   resp.association.configuration.release_management.name #=> String
    #   resp.association.configuration.release_management.network_access.private_access.private_connection_name #=> String
    #   resp.association.configuration.release_management.network_access.private_access.runtime_role_arn #=> String
    #   resp.association.capabilities #=> Hash
    #   resp.association.capabilities["CapabilityType"].enabled #=> Boolean
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].events #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].events[0] #=> String, one of "PULL_REQUEST_READY_FOR_REVIEW", "PULL_REQUEST_DRAFT"
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns[0] #=> String
    #   resp.association.notification_policy.delivery #=> String, one of "ENABLED", "DISABLED"
    #   resp.association.notification_policy.filter.priorities #=> Array
    #   resp.association.notification_policy.filter.priorities[0] #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.association.notification_policy.filter.source_association_ids #=> Array
    #   resp.association.notification_policy.filter.source_association_ids[0] #=> String
    #   resp.association.notification_policy.filter.excluded_triage_outcomes #=> Array
    #   resp.association.notification_policy.filter.excluded_triage_outcomes[0] #=> String, one of "LINKED", "SKIPPED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetAssociation AWS API Documentation
    #
    # @overload get_association(params = {})
    # @param [Hash] params ({})
    def get_association(params = {}, options = {})
      req = build_request(:get_association, params)
      req.send_request(options)
    end

    # Gets a backlog task for the specified agent space and task id
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the task
    #
    # @option params [required, String] :task_id
    #   The unique identifier of the task to retrieve
    #
    # @return [Types::GetBacklogTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBacklogTaskResponse#task #task} => Types::Task
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_backlog_task({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     task_id: "ResourceId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.task.agent_space_id #=> String
    #   resp.task.task_id #=> String
    #   resp.task.execution_id #=> String
    #   resp.task.title #=> String
    #   resp.task.description #=> String
    #   resp.task.reference.system #=> String
    #   resp.task.reference.title #=> String
    #   resp.task.reference.reference_id #=> String
    #   resp.task.reference.reference_url #=> String
    #   resp.task.reference.association_id #=> String
    #   resp.task.task_type #=> String, one of "INVESTIGATION", "EVALUATION", "RELEASE_READINESS_REVIEW", "RELEASE_TESTING", "CODE_CHANGE_RISK_ANALYSIS"
    #   resp.task.priority #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.task.status #=> String, one of "PENDING_TRIAGE", "LINKED", "PENDING_START", "IN_PROGRESS", "PENDING_CUSTOMER_APPROVAL", "COMPLETED", "FAILED", "TIMED_OUT", "CANCELED", "SKIPPED", "WAITING"
    #   resp.task.created_at #=> Time
    #   resp.task.updated_at #=> Time
    #   resp.task.version #=> Integer
    #   resp.task.primary_task_id #=> String
    #   resp.task.status_reason #=> String
    #   resp.task.has_linked_tasks #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetBacklogTask AWS API Documentation
    #
    # @overload get_backlog_task(params = {})
    # @param [Hash] params ({})
    def get_backlog_task(params = {}, options = {})
      req = build_request(:get_backlog_task, params)
      req.send_request(options)
    end

    # Retrieves the details of a chat execution, including its execution ID,
    # summary, timestamps, and archive status.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the agent space that contains the chat
    #   execution.
    #
    # @option params [required, String] :execution_id
    #   The unique identifier of the chat execution to retrieve.
    #
    # @return [Types::GetChatResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetChatResponse#execution_id #execution_id} => String
    #   * {Types::GetChatResponse#summary #summary} => String
    #   * {Types::GetChatResponse#created_at #created_at} => Time
    #   * {Types::GetChatResponse#updated_at #updated_at} => Time
    #   * {Types::GetChatResponse#archive_status #archive_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_chat({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     execution_id: "ResourceId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.execution_id #=> String
    #   resp.summary #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.archive_status #=> String, one of "ACTIVE", "ARCHIVED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetChat AWS API Documentation
    #
    # @overload get_chat(params = {})
    # @param [Hash] params ({})
    def get_chat(params = {}, options = {})
      req = build_request(:get_chat, params)
      req.send_request(options)
    end

    # Get the full auth configuration of operator including any enabled auth
    # flow
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @return [Types::GetOperatorAppOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetOperatorAppOutput#operator_app_url #operator_app_url} => String
    #   * {Types::GetOperatorAppOutput#iam #iam} => Types::IamAuthConfiguration
    #   * {Types::GetOperatorAppOutput#idc #idc} => Types::IdcAuthConfiguration
    #   * {Types::GetOperatorAppOutput#idp #idp} => Types::IdpAuthConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_operator_app({
    #     agent_space_id: "AgentSpaceId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.operator_app_url #=> String
    #   resp.iam.operator_app_role_arn #=> String
    #   resp.iam.created_at #=> Time
    #   resp.iam.updated_at #=> Time
    #   resp.idc.operator_app_role_arn #=> String
    #   resp.idc.idc_instance_arn #=> String
    #   resp.idc.idc_application_arn #=> String
    #   resp.idc.created_at #=> Time
    #   resp.idc.updated_at #=> Time
    #   resp.idp.issuer_url #=> String
    #   resp.idp.client_id #=> String
    #   resp.idp.operator_app_role_arn #=> String
    #   resp.idp.provider #=> String
    #   resp.idp.created_at #=> Time
    #   resp.idp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetOperatorApp AWS API Documentation
    #
    # @overload get_operator_app(params = {})
    # @param [Hash] params ({})
    def get_operator_app(params = {}, options = {})
      req = build_request(:get_operator_app, params)
      req.send_request(options)
    end

    # Retrieves a specific recommendation by its ID
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the
    #   recommendation
    #
    # @option params [required, String] :recommendation_id
    #   The unique identifier for the recommendation to retrieve
    #
    # @option params [Integer] :recommendation_version
    #   Specific version of the recommendation to retrieve. If not specified,
    #   returns the latest version.
    #
    # @return [Types::GetRecommendationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRecommendationResponse#recommendation #recommendation} => Types::Recommendation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_recommendation({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     recommendation_id: "ResourceId", # required
    #     recommendation_version: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.recommendation.agent_space_arn #=> String
    #   resp.recommendation.recommendation_id #=> String
    #   resp.recommendation.task_id #=> String
    #   resp.recommendation.goal_id #=> String
    #   resp.recommendation.title #=> String
    #   resp.recommendation.content.summary #=> String
    #   resp.recommendation.content.spec #=> String
    #   resp.recommendation.status #=> String, one of "PROPOSED", "ACCEPTED", "REJECTED", "CLOSED", "COMPLETED", "UPDATE_IN_PROGRESS"
    #   resp.recommendation.priority #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.recommendation.goal_version #=> Integer
    #   resp.recommendation.additional_context #=> String
    #   resp.recommendation.rank_position #=> Integer
    #   resp.recommendation.ranked_at #=> Time
    #   resp.recommendation.created_at #=> Time
    #   resp.recommendation.updated_at #=> Time
    #   resp.recommendation.version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetRecommendation AWS API Documentation
    #
    # @overload get_recommendation(params = {})
    # @param [Hash] params ({})
    def get_recommendation(params = {}, options = {})
      req = build_request(:get_recommendation, params)
      req.send_request(options)
    end

    # Retrieves given service by it's unique identifier
    #
    # @option params [required, String] :service_id
    #   The unique identifier of the given service.
    #
    # @return [Types::GetServiceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetServiceOutput#service #service} => Types::RegisteredService
    #   * {Types::GetServiceOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_service({
    #     service_id: "ServiceId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.service.service_id #=> String
    #   resp.service.service_type #=> String, one of "github", "slack", "azure", "azuredevops", "msteams", "dynatrace", "servicenow", "pagerduty", "gitlab", "eventChannel", "mcpservernewrelic", "mcpservergrafana", "mcpserverdatadog", "mcpserver", "mcpserversplunk", "azureidentity", "mcpserversigv4", "remoteagent", "remoteagentsigv4", "agentspace"
    #   resp.service.name #=> String
    #   resp.service.accessible_resources #=> Array
    #   resp.service.additional_service_details.github.owner #=> String
    #   resp.service.additional_service_details.github.owner_type #=> String, one of "organization", "user"
    #   resp.service.additional_service_details.github.target_url #=> String
    #   resp.service.additional_service_details.slack.team_id #=> String
    #   resp.service.additional_service_details.slack.team_name #=> String
    #   resp.service.additional_service_details.mcpserverdatadog.name #=> String
    #   resp.service.additional_service_details.mcpserverdatadog.endpoint #=> String
    #   resp.service.additional_service_details.mcpserverdatadog.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.service.additional_service_details.mcpserverdatadog.description #=> String
    #   resp.service.additional_service_details.mcpserverdatadog.api_key_header #=> String
    #   resp.service.additional_service_details.mcpserverdatadog.custom_header_names #=> Array
    #   resp.service.additional_service_details.mcpserverdatadog.custom_header_names[0] #=> String
    #   resp.service.additional_service_details.mcpserver.name #=> String
    #   resp.service.additional_service_details.mcpserver.endpoint #=> String
    #   resp.service.additional_service_details.mcpserver.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.service.additional_service_details.mcpserver.description #=> String
    #   resp.service.additional_service_details.mcpserver.api_key_header #=> String
    #   resp.service.additional_service_details.mcpserver.custom_header_names #=> Array
    #   resp.service.additional_service_details.mcpserver.custom_header_names[0] #=> String
    #   resp.service.additional_service_details.servicenow.instance_url #=> String
    #   resp.service.additional_service_details.gitlab.target_url #=> String
    #   resp.service.additional_service_details.gitlab.token_type #=> String, one of "personal", "group"
    #   resp.service.additional_service_details.gitlab.group_id #=> String
    #   resp.service.additional_service_details.mcpserversplunk.name #=> String
    #   resp.service.additional_service_details.mcpserversplunk.endpoint #=> String
    #   resp.service.additional_service_details.mcpserversplunk.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.service.additional_service_details.mcpserversplunk.description #=> String
    #   resp.service.additional_service_details.mcpserversplunk.api_key_header #=> String
    #   resp.service.additional_service_details.mcpserversplunk.custom_header_names #=> Array
    #   resp.service.additional_service_details.mcpserversplunk.custom_header_names[0] #=> String
    #   resp.service.additional_service_details.mcpservernewrelic.account_id #=> String
    #   resp.service.additional_service_details.mcpservernewrelic.region #=> String, one of "US", "EU", "JP"
    #   resp.service.additional_service_details.mcpservernewrelic.description #=> String
    #   resp.service.additional_service_details.azuredevops.organization_name #=> String
    #   resp.service.additional_service_details.azureidentity.tenant_id #=> String
    #   resp.service.additional_service_details.azureidentity.client_id #=> String
    #   resp.service.additional_service_details.azureidentity.web_identity_role_arn #=> String
    #   resp.service.additional_service_details.azureidentity.web_identity_token_audiences #=> Array
    #   resp.service.additional_service_details.azureidentity.web_identity_token_audiences[0] #=> String
    #   resp.service.additional_service_details.mcpservergrafana.endpoint #=> String
    #   resp.service.additional_service_details.mcpservergrafana.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.service.additional_service_details.pagerduty.scopes #=> Array
    #   resp.service.additional_service_details.pagerduty.scopes[0] #=> String
    #   resp.service.additional_service_details.mcpserversigv4.name #=> String
    #   resp.service.additional_service_details.mcpserversigv4.endpoint #=> String
    #   resp.service.additional_service_details.mcpserversigv4.description #=> String
    #   resp.service.additional_service_details.mcpserversigv4.region #=> String
    #   resp.service.additional_service_details.mcpserversigv4.service #=> String
    #   resp.service.additional_service_details.mcpserversigv4.role_arn #=> String
    #   resp.service.additional_service_details.mcpserversigv4.mcp_role_arn #=> String
    #   resp.service.additional_service_details.mcpserversigv4.custom_headers #=> Hash
    #   resp.service.additional_service_details.mcpserversigv4.custom_headers["CustomHeaderName"] #=> String
    #   resp.service.additional_service_details.remoteagent.name #=> String
    #   resp.service.additional_service_details.remoteagent.endpoint #=> String
    #   resp.service.additional_service_details.remoteagent.description #=> String
    #   resp.service.additional_service_details.remoteagent.authorization_method #=> String, one of "oauth-client-credentials", "api-key", "bearer-token"
    #   resp.service.additional_service_details.remoteagent.api_key_header #=> String
    #   resp.service.additional_service_details.remoteagentsigv4.name #=> String
    #   resp.service.additional_service_details.remoteagentsigv4.endpoint #=> String
    #   resp.service.additional_service_details.remoteagentsigv4.description #=> String
    #   resp.service.additional_service_details.remoteagentsigv4.region #=> String
    #   resp.service.additional_service_details.remoteagentsigv4.service #=> String
    #   resp.service.additional_service_details.remoteagentsigv4.role_arn #=> String
    #   resp.service.additional_service_details.agentspace.assumable_role_arn #=> String
    #   resp.service.kms_key_arn #=> String
    #   resp.service.private_connection_name #=> String
    #   resp.service.created_at #=> Time
    #   resp.service.updated_at #=> Time
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetService AWS API Documentation
    #
    # @overload get_service(params = {})
    # @param [Hash] params ({})
    def get_service(params = {}, options = {})
      req = build_request(:get_service, params)
      req.send_request(options)
    end

    # Gets a Trigger from the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the Trigger
    #
    # @option params [required, String] :trigger_id
    #   The unique identifier of the Trigger to retrieve
    #
    # @return [Types::GetTriggerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTriggerResponse#trigger #trigger} => Types::Trigger
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_trigger({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     trigger_id: "ResourceId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.trigger.trigger_id #=> String
    #   resp.trigger.agent_space_id #=> String
    #   resp.trigger.type #=> String
    #   resp.trigger.condition.schedule.expression #=> String
    #   resp.trigger.condition.schedule.spec.cron.expression #=> String
    #   resp.trigger.condition.schedule.spec.time_range.start_after #=> String
    #   resp.trigger.condition.schedule.spec.time_range.start_before #=> String
    #   resp.trigger.condition.schedule.spec.time_range.recurrence.weekly.day_of_week #=> String, one of "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"
    #   resp.trigger.condition.schedule.spec.time_range.recurrence.monthly.day_of_month #=> Integer
    #   resp.trigger.status #=> String
    #   resp.trigger.created_at #=> Time
    #   resp.trigger.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/GetTrigger AWS API Documentation
    #
    # @overload get_trigger(params = {})
    # @param [Hash] params ({})
    def get_trigger(params = {}, options = {})
      req = build_request(:get_trigger, params)
      req.send_request(options)
    end

    # Lists all AgentSpaces with optional pagination.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   Token for the next page of results.
    #
    # @option params [String] :included_data
    #   How much data to include in the response.
    #
    # @return [Types::ListAgentSpacesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAgentSpacesOutput#next_token #next_token} => String
    #   * {Types::ListAgentSpacesOutput#agent_spaces #agent_spaces} => Array&lt;Types::AgentSpace&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_agent_spaces({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     included_data: "METADATA_ONLY", # accepts METADATA_ONLY, ALL_DATA
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.agent_spaces #=> Array
    #   resp.agent_spaces[0].name #=> String
    #   resp.agent_spaces[0].description #=> String
    #   resp.agent_spaces[0].locale #=> String
    #   resp.agent_spaces[0].created_at #=> Time
    #   resp.agent_spaces[0].updated_at #=> Time
    #   resp.agent_spaces[0].kms_key_arn #=> String
    #   resp.agent_spaces[0].agent_space_id #=> String
    #   resp.agent_spaces[0].preferences #=> Hash
    #   resp.agent_spaces[0].preferences["AgentSpacePreferenceKey"] #=> Boolean
    #   resp.agent_spaces[0].aws_source_mode #=> String, one of "standalone", "organization"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListAgentSpaces AWS API Documentation
    #
    # @overload list_agent_spaces(params = {})
    # @param [Hash] params ({})
    def list_agent_spaces(params = {}, options = {})
      req = build_request(:list_agent_spaces, params)
      req.send_request(options)
    end

    # Lists files in an asset
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset whose files to list
    #
    # @option params [Integer] :asset_version
    #   The specific asset version to list files from. If omitted, files from
    #   the latest version are returned.
    #
    # @option params [String] :next_token
    #   Pagination token from a previous response to retrieve the next page of
    #   results
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response
    #
    # @return [Types::ListAssetFilesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssetFilesResponse#items #items} => Array&lt;Types::AssetFileSummary&gt;
    #   * {Types::ListAssetFilesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_asset_files({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     asset_version: 1,
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].path #=> String
    #   resp.items[0].version #=> Integer
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListAssetFiles AWS API Documentation
    #
    # @overload list_asset_files(params = {})
    # @param [Hash] params ({})
    def list_asset_files(params = {}, options = {})
      req = build_request(:list_asset_files, params)
      req.send_request(options)
    end

    # Lists the supported asset types
    #
    # @option params [String] :next_token
    #   Pagination token from a previous response to retrieve the next page of
    #   results
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response
    #
    # @return [Types::ListAssetTypesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssetTypesResponse#items #items} => Array&lt;Types::AssetTypeSummary&gt;
    #   * {Types::ListAssetTypesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_asset_types({
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].asset_type #=> String
    #   resp.items[0].description #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListAssetTypes AWS API Documentation
    #
    # @overload list_asset_types(params = {})
    # @param [Hash] params ({})
    def list_asset_types(params = {}, options = {})
      req = build_request(:list_asset_types, params)
      req.send_request(options)
    end

    # Lists versions of an asset in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset whose versions to list
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response
    #
    # @option params [String] :next_token
    #   Pagination token from a previous response to retrieve the next page of
    #   results
    #
    # @return [Types::ListAssetVersionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssetVersionsResponse#items #items} => Array&lt;Types::AssetVersionMetadata&gt;
    #   * {Types::ListAssetVersionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_asset_versions({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].version #=> Integer
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListAssetVersions AWS API Documentation
    #
    # @overload list_asset_versions(params = {})
    # @param [Hash] params ({})
    def list_asset_versions(params = {}, options = {})
      req = build_request(:list_asset_versions, params)
      req.send_request(options)
    end

    # Lists assets in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space to list assets from
    #
    # @option params [String] :asset_type
    #   Filter results to only assets of this type
    #
    # @option params [Time,DateTime,Date,Integer,String] :updated_after
    #   Filter results to only assets updated after this timestamp
    #
    # @option params [Time,DateTime,Date,Integer,String] :updated_before
    #   Filter results to only assets updated before this timestamp
    #
    # @option params [String] :next_token
    #   Pagination token from a previous response to retrieve the next page of
    #   results
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response
    #
    # @return [Types::ListAssetsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssetsResponse#items #items} => Array&lt;Types::Asset&gt;
    #   * {Types::ListAssetsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_assets({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_type: "AssetType",
    #     updated_after: Time.now,
    #     updated_before: Time.now,
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].asset_id #=> String
    #   resp.items[0].asset_type #=> String
    #   resp.items[0].version #=> Integer
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListAssets AWS API Documentation
    #
    # @overload list_assets(params = {})
    # @param [Hash] params ({})
    def list_assets(params = {}, options = {})
      req = build_request(:list_assets, params)
      req.send_request(options)
    end

    # List all associations for given AgentSpace
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   Token for the next page of results.
    #
    # @option params [String] :filter_service_types
    #   A comma-separated list of service types to filter list associations
    #   output
    #
    # @return [Types::ListAssociationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssociationsOutput#next_token #next_token} => String
    #   * {Types::ListAssociationsOutput#associations #associations} => Array&lt;Types::Association&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_associations({
    #     agent_space_id: "AgentSpaceId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     filter_service_types: "ListAssociationsInputFilterServiceTypesString",
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.associations #=> Array
    #   resp.associations[0].agent_space_id #=> String
    #   resp.associations[0].created_at #=> Time
    #   resp.associations[0].updated_at #=> Time
    #   resp.associations[0].status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.associations[0].association_id #=> String
    #   resp.associations[0].service_id #=> String
    #   resp.associations[0].configuration.source_aws.account_id #=> String
    #   resp.associations[0].configuration.source_aws.account_type #=> String, one of "source"
    #   resp.associations[0].configuration.source_aws.assumable_role_arn #=> String
    #   resp.associations[0].configuration.source_aws.external_id #=> String
    #   resp.associations[0].configuration.source_aws.agent_elevated_role_arn #=> String
    #   resp.associations[0].configuration.source_aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.associations[0].configuration.source_aws_org.account_type #=> String, one of "source"
    #   resp.associations[0].configuration.source_aws_org.organizational_unit.organizational_unit_id #=> String
    #   resp.associations[0].configuration.source_aws_org.organizational_unit.account_ids #=> Array
    #   resp.associations[0].configuration.source_aws_org.organizational_unit.account_ids[0] #=> String
    #   resp.associations[0].configuration.source_aws_org.deployment_state.deployed_account_count #=> Integer
    #   resp.associations[0].configuration.source_aws_org.deployment_state.issues #=> Array
    #   resp.associations[0].configuration.source_aws_org.deployment_state.issues[0].reason_code #=> String, one of "accountSuspended", "accountNotInScope", "managementAccountNotSupported", "stackInstanceInoperable", "accessDenied", "deploymentFailed", "secondaryAccountLimitExceeded"
    #   resp.associations[0].configuration.source_aws_org.deployment_state.issues[0].account_count #=> Integer
    #   resp.associations[0].configuration.source_aws_org.deployment_state.issues[0].account_ids #=> Array
    #   resp.associations[0].configuration.source_aws_org.deployment_state.issues[0].account_ids[0] #=> String
    #   resp.associations[0].configuration.source_aws_org.deployment_state.issues[0].message #=> String
    #   resp.associations[0].configuration.source_aws_org.deployment_state.last_evaluated_at #=> Time
    #   resp.associations[0].configuration.aws.assumable_role_arn #=> String
    #   resp.associations[0].configuration.aws.account_id #=> String
    #   resp.associations[0].configuration.aws.account_type #=> String, one of "monitor"
    #   resp.associations[0].configuration.aws.agent_elevated_role_arn #=> String
    #   resp.associations[0].configuration.aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.associations[0].configuration.aws.service_management_role_arn #=> String
    #   resp.associations[0].configuration.github.repo_name #=> String
    #   resp.associations[0].configuration.github.repo_id #=> String
    #   resp.associations[0].configuration.github.owner #=> String
    #   resp.associations[0].configuration.github.owner_type #=> String, one of "organization", "user"
    #   resp.associations[0].configuration.github.instance_identifier #=> String
    #   resp.associations[0].configuration.github.runtime_role_arn #=> String
    #   resp.associations[0].configuration.github.release_management_association_id #=> String
    #   resp.associations[0].configuration.slack.workspace_id #=> String
    #   resp.associations[0].configuration.slack.workspace_name #=> String
    #   resp.associations[0].configuration.slack.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.associations[0].configuration.slack.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.associations[0].configuration.slack.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.associations[0].configuration.slack.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.associations[0].configuration.slack.bidirectional.role_arn #=> String
    #   resp.associations[0].configuration.slack.bidirectional.enabled #=> Boolean
    #   resp.associations[0].configuration.dynatrace.env_id #=> String
    #   resp.associations[0].configuration.dynatrace.resources #=> Array
    #   resp.associations[0].configuration.dynatrace.resources[0] #=> String
    #   resp.associations[0].configuration.servicenow.instance_id #=> String
    #   resp.associations[0].configuration.servicenow.auth_scopes #=> Array
    #   resp.associations[0].configuration.servicenow.auth_scopes[0] #=> String
    #   resp.associations[0].configuration.mcpservernewrelic.account_id #=> String
    #   resp.associations[0].configuration.mcpservernewrelic.endpoint #=> String
    #   resp.associations[0].configuration.mcpserverdatadog.enabled_elevated_tools #=> Array
    #   resp.associations[0].configuration.mcpserverdatadog.enabled_elevated_tools[0].name #=> String
    #   resp.associations[0].configuration.mcpserverdatadog.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.associations[0].configuration.mcpserver.tools #=> Array
    #   resp.associations[0].configuration.mcpserver.tools[0] #=> String
    #   resp.associations[0].configuration.mcpserver.tool_details #=> Array
    #   resp.associations[0].configuration.mcpserver.tool_details[0].name #=> String
    #   resp.associations[0].configuration.mcpserver.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.associations[0].configuration.gitlab.project_id #=> String
    #   resp.associations[0].configuration.gitlab.project_path #=> String
    #   resp.associations[0].configuration.gitlab.instance_identifier #=> String
    #   resp.associations[0].configuration.gitlab.runtime_role_arn #=> String
    #   resp.associations[0].configuration.gitlab.release_management_association_id #=> String
    #   resp.associations[0].configuration.azure.subscription_id #=> String
    #   resp.associations[0].configuration.azuredevops.organization_name #=> String
    #   resp.associations[0].configuration.azuredevops.project_id #=> String
    #   resp.associations[0].configuration.azuredevops.project_name #=> String
    #   resp.associations[0].configuration.mcpservergrafana.endpoint #=> String
    #   resp.associations[0].configuration.mcpservergrafana.organization_id #=> String
    #   resp.associations[0].configuration.mcpservergrafana.tools #=> Array
    #   resp.associations[0].configuration.mcpservergrafana.tools[0] #=> String
    #   resp.associations[0].configuration.mcpservergrafana.enabled_elevated_tools #=> Array
    #   resp.associations[0].configuration.mcpservergrafana.enabled_elevated_tools[0].name #=> String
    #   resp.associations[0].configuration.mcpservergrafana.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.associations[0].configuration.pagerduty.services #=> Array
    #   resp.associations[0].configuration.pagerduty.services[0] #=> String
    #   resp.associations[0].configuration.pagerduty.customer_email #=> String
    #   resp.associations[0].configuration.mcpserversigv4.tools #=> Array
    #   resp.associations[0].configuration.mcpserversigv4.tools[0] #=> String
    #   resp.associations[0].configuration.mcpserversigv4.tool_details #=> Array
    #   resp.associations[0].configuration.mcpserversigv4.tool_details[0].name #=> String
    #   resp.associations[0].configuration.mcpserversigv4.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.associations[0].configuration.msteams.team_id #=> String
    #   resp.associations[0].configuration.msteams.team_name #=> String
    #   resp.associations[0].configuration.msteams.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.associations[0].configuration.msteams.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.associations[0].configuration.msteams.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.associations[0].configuration.msteams.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.associations[0].configuration.msteams.bidirectional.role_arn #=> String
    #   resp.associations[0].configuration.msteams.bidirectional.enabled #=> Boolean
    #   resp.associations[0].configuration.agentspace.target_agent_space_arn #=> String
    #   resp.associations[0].configuration.agentspace.relationship_type #=> String, one of "lead", "member", "dependency", "consumer"
    #   resp.associations[0].configuration.agentspace.target_agent_space_name #=> String
    #   resp.associations[0].configuration.agentspace.target_agent_space_description #=> String
    #   resp.associations[0].configuration.release_management.name #=> String
    #   resp.associations[0].configuration.release_management.network_access.private_access.private_connection_name #=> String
    #   resp.associations[0].configuration.release_management.network_access.private_access.runtime_role_arn #=> String
    #   resp.associations[0].capabilities #=> Hash
    #   resp.associations[0].capabilities["CapabilityType"].enabled #=> Boolean
    #   resp.associations[0].capabilities["CapabilityType"].trigger_filter_groups #=> Array
    #   resp.associations[0].capabilities["CapabilityType"].trigger_filter_groups[0].events #=> Array
    #   resp.associations[0].capabilities["CapabilityType"].trigger_filter_groups[0].events[0] #=> String, one of "PULL_REQUEST_READY_FOR_REVIEW", "PULL_REQUEST_DRAFT"
    #   resp.associations[0].capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns #=> Array
    #   resp.associations[0].capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns[0] #=> String
    #   resp.associations[0].notification_policy.delivery #=> String, one of "ENABLED", "DISABLED"
    #   resp.associations[0].notification_policy.filter.priorities #=> Array
    #   resp.associations[0].notification_policy.filter.priorities[0] #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.associations[0].notification_policy.filter.source_association_ids #=> Array
    #   resp.associations[0].notification_policy.filter.source_association_ids[0] #=> String
    #   resp.associations[0].notification_policy.filter.excluded_triage_outcomes #=> Array
    #   resp.associations[0].notification_policy.filter.excluded_triage_outcomes[0] #=> String, one of "LINKED", "SKIPPED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListAssociations AWS API Documentation
    #
    # @overload list_associations(params = {})
    # @param [Hash] params ({})
    def list_associations(params = {}, options = {})
      req = build_request(:list_associations, params)
      req.send_request(options)
    end

    # Lists backlog tasks in the specified agent space with optional
    # filtering and sorting
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the tasks
    #
    # @option params [Types::TaskFilter] :filter
    #   Filter criteria to apply when listing tasks Filtering restrictions: -
    #   Each filter field list is limited to a single value - Filtering by
    #   Priority and Status at the same time when not filtering by Type is not
    #   permitted - Timestamp filters (createdAfter, createdBefore) can be
    #   combined with other filters when not sorting by priority
    #
    # @option params [Integer] :limit
    #   Maximum number of tasks to return in a single response (1-1000,
    #   default: 100)
    #
    # @option params [String] :next_token
    #   Token for retrieving the next page of results
    #
    # @option params [String] :sort_field
    #   Field to sort by Sorting restrictions: - Only sorting on createdAt is
    #   supported when using priority or status filters alone. - Sorting by
    #   priority is not supported when using Timestamp filters (createdAfter,
    #   createdBefore)
    #
    # @option params [String] :order
    #   Sort order for the tasks based on sortField (default: DESC)
    #
    # @return [Types::ListBacklogTasksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBacklogTasksResponse#tasks #tasks} => Array&lt;Types::Task&gt;
    #   * {Types::ListBacklogTasksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_backlog_tasks({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     filter: {
    #       created_after: Time.now,
    #       created_before: Time.now,
    #       priority: ["CRITICAL"], # accepts CRITICAL, HIGH, MEDIUM, LOW, MINIMAL
    #       status: ["PENDING_TRIAGE"], # accepts PENDING_TRIAGE, LINKED, PENDING_START, IN_PROGRESS, PENDING_CUSTOMER_APPROVAL, COMPLETED, FAILED, TIMED_OUT, CANCELED, SKIPPED, WAITING
    #       task_type: ["INVESTIGATION"], # accepts INVESTIGATION, EVALUATION, RELEASE_READINESS_REVIEW, RELEASE_TESTING, CODE_CHANGE_RISK_ANALYSIS
    #       primary_task_id: "ResourceId",
    #     },
    #     limit: 1,
    #     next_token: "NextToken",
    #     sort_field: "CREATED_AT", # accepts CREATED_AT, PRIORITY
    #     order: "ASC", # accepts ASC, DESC
    #   })
    #
    # @example Response structure
    #
    #   resp.tasks #=> Array
    #   resp.tasks[0].agent_space_id #=> String
    #   resp.tasks[0].task_id #=> String
    #   resp.tasks[0].execution_id #=> String
    #   resp.tasks[0].title #=> String
    #   resp.tasks[0].description #=> String
    #   resp.tasks[0].reference.system #=> String
    #   resp.tasks[0].reference.title #=> String
    #   resp.tasks[0].reference.reference_id #=> String
    #   resp.tasks[0].reference.reference_url #=> String
    #   resp.tasks[0].reference.association_id #=> String
    #   resp.tasks[0].task_type #=> String, one of "INVESTIGATION", "EVALUATION", "RELEASE_READINESS_REVIEW", "RELEASE_TESTING", "CODE_CHANGE_RISK_ANALYSIS"
    #   resp.tasks[0].priority #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.tasks[0].status #=> String, one of "PENDING_TRIAGE", "LINKED", "PENDING_START", "IN_PROGRESS", "PENDING_CUSTOMER_APPROVAL", "COMPLETED", "FAILED", "TIMED_OUT", "CANCELED", "SKIPPED", "WAITING"
    #   resp.tasks[0].created_at #=> Time
    #   resp.tasks[0].updated_at #=> Time
    #   resp.tasks[0].version #=> Integer
    #   resp.tasks[0].primary_task_id #=> String
    #   resp.tasks[0].status_reason #=> String
    #   resp.tasks[0].has_linked_tasks #=> Boolean
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListBacklogTasks AWS API Documentation
    #
    # @overload list_backlog_tasks(params = {})
    # @param [Hash] params ({})
    def list_backlog_tasks(params = {}, options = {})
      req = build_request(:list_backlog_tasks, params)
      req.send_request(options)
    end

    # Retrieves a paginated list of the user's recent chat executions
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space to list chats from.
    #
    # @option params [String] :user_id
    #   The user identifier to list chats for. This field is deprecated and
    #   will be ignored — the service resolves user identity from the
    #   authenticated session.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return
    #
    # @option params [String] :next_token
    #   Token for pagination
    #
    # @option params [String] :archive_status
    #   The archive status to filter by. Use this parameter to list only
    #   archived chat executions or only active ones.
    #
    # @return [Types::ListChatsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListChatsResponse#executions #executions} => Array&lt;Types::ChatExecution&gt;
    #   * {Types::ListChatsResponse#next_token #next_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_chats({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     user_id: "ResourceId",
    #     max_results: 1,
    #     next_token: "String",
    #     archive_status: "ACTIVE", # accepts ACTIVE, ARCHIVED
    #   })
    #
    # @example Response structure
    #
    #   resp.executions #=> Array
    #   resp.executions[0].execution_id #=> String
    #   resp.executions[0].created_at #=> Time
    #   resp.executions[0].updated_at #=> Time
    #   resp.executions[0].summary #=> String
    #   resp.executions[0].archive_status #=> String, one of "ACTIVE", "ARCHIVED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListChats AWS API Documentation
    #
    # @overload list_chats(params = {})
    # @param [Hash] params ({})
    def list_chats(params = {}, options = {})
      req = build_request(:list_chats, params)
      req.send_request(options)
    end

    # List executions
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space
    #
    # @option params [required, String] :task_id
    #   The unique identifier of the task whose executions to retrieve
    #
    # @option params [Integer] :limit
    #   Maximum number of executions to return
    #
    # @option params [String] :next_token
    #   Token for pagination to retrieve the next set of results
    #
    # @return [Types::ListExecutionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListExecutionsResponse#executions #executions} => Array&lt;Types::Execution&gt;
    #   * {Types::ListExecutionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_executions({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     task_id: "ResourceId", # required
    #     limit: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.executions #=> Array
    #   resp.executions[0].agent_space_id #=> String
    #   resp.executions[0].execution_id #=> String
    #   resp.executions[0].parent_execution_id #=> String
    #   resp.executions[0].agent_sub_task #=> String
    #   resp.executions[0].created_at #=> Time
    #   resp.executions[0].updated_at #=> Time
    #   resp.executions[0].execution_status #=> String, one of "FAILED", "RUNNING", "STOPPED", "CANCELED", "TIMED_OUT", "WAITING"
    #   resp.executions[0].agent_type #=> String
    #   resp.executions[0].uid #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListExecutions AWS API Documentation
    #
    # @overload list_executions(params = {})
    # @param [Hash] params ({})
    def list_executions(params = {}, options = {})
      req = build_request(:list_executions, params)
      req.send_request(options)
    end

    # Lists goals in the specified agent space with optional filtering
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space
    #
    # @option params [String] :status
    #   Filter goals by goal status
    #
    # @option params [String] :goal_type
    #   Filter goals by goal type
    #
    # @option params [Integer] :limit
    #   Maximum number of goals to return
    #
    # @option params [String] :next_token
    #   Pagination token for the next set of results
    #
    # @return [Types::ListGoalsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListGoalsResponse#goals #goals} => Array&lt;Types::Goal&gt;
    #   * {Types::ListGoalsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_goals({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     status: "ACTIVE", # accepts ACTIVE, PAUSED, COMPLETE
    #     goal_type: "CUSTOMER_DEFINED", # accepts CUSTOMER_DEFINED, ONCALL_REPORT
    #     limit: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.goals #=> Array
    #   resp.goals[0].agent_space_arn #=> String
    #   resp.goals[0].goal_id #=> String
    #   resp.goals[0].title #=> String
    #   resp.goals[0].content.description #=> String
    #   resp.goals[0].content.objectives #=> String
    #   resp.goals[0].status #=> String, one of "ACTIVE", "PAUSED", "COMPLETE"
    #   resp.goals[0].goal_type #=> String, one of "CUSTOMER_DEFINED", "ONCALL_REPORT"
    #   resp.goals[0].created_at #=> Time
    #   resp.goals[0].updated_at #=> Time
    #   resp.goals[0].last_evaluated_at #=> Time
    #   resp.goals[0].last_task_id #=> String
    #   resp.goals[0].last_successful_task_id #=> String
    #   resp.goals[0].version #=> Integer
    #   resp.goals[0].evaluation_schedule.state #=> String, one of "ENABLED", "DISABLED"
    #   resp.goals[0].evaluation_schedule.expression #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListGoals AWS API Documentation
    #
    # @overload list_goals(params = {})
    # @param [Hash] params ({})
    def list_goals(params = {}, options = {})
      req = build_request(:list_goals, params)
      req.send_request(options)
    end

    # List journal records for a specific execution
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the execution
    #
    # @option params [required, String] :execution_id
    #   The unique identifier of the execution whose journal records to
    #   retrieve
    #
    # @option params [Integer] :limit
    #   Maximum number of records to return in a single response (1-100,
    #   default: 100)
    #
    # @option params [String] :next_token
    #   Token for retrieving the next page of results
    #
    # @option params [String] :record_type
    #   Filter records by type (empty string returns all types)
    #
    # @option params [String] :order
    #   Sort order for the records based on timestamp (default: DESC)
    #
    # @return [Types::ListJournalRecordsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListJournalRecordsResponse#records #records} => Array&lt;Types::JournalRecord&gt;
    #   * {Types::ListJournalRecordsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_journal_records({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     execution_id: "ResourceId", # required
    #     limit: 1,
    #     next_token: "NextToken",
    #     record_type: "String",
    #     order: "ASC", # accepts ASC, DESC
    #   })
    #
    # @example Response structure
    #
    #   resp.records #=> Array
    #   resp.records[0].agent_space_id #=> String
    #   resp.records[0].execution_id #=> String
    #   resp.records[0].record_id #=> String
    #   resp.records[0].created_at #=> Time
    #   resp.records[0].record_type #=> String
    #   resp.records[0].user_reference.user_id #=> String
    #   resp.records[0].user_reference.user_type #=> String, one of "IAM", "IDC", "IDP"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListJournalRecords AWS API Documentation
    #
    # @overload list_journal_records(params = {})
    # @param [Hash] params ({})
    def list_journal_records(params = {}, options = {})
      req = build_request(:list_journal_records, params)
      req.send_request(options)
    end

    # List pending messages for a specific execution.
    #
    # @option params [required, String] :agent_space_id
    #   Unique identifier for an agent space (allows alphanumeric characters
    #   and hyphens; 1-64 characters)
    #
    # @option params [required, String] :execution_id
    #   The unique identifier of the execution whose journal records to
    #   retrieve
    #
    # @return [Types::ListPendingMessagesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPendingMessagesResponse#agent_space_id #agent_space_id} => String
    #   * {Types::ListPendingMessagesResponse#execution_id #execution_id} => String
    #   * {Types::ListPendingMessagesResponse#messages #messages} => Array&lt;Types::PendingMessage&gt;
    #   * {Types::ListPendingMessagesResponse#created_at #created_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_pending_messages({
    #     agent_space_id: "AgentSpaceId", # required
    #     execution_id: "ResourceId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_space_id #=> String
    #   resp.execution_id #=> String
    #   resp.messages #=> Array
    #   resp.messages[0].message_id #=> String
    #   resp.messages[0].message.user_message #=> Array
    #   resp.messages[0].message.user_message[0].text #=> String
    #   resp.messages[0].message.assistant_message #=> Array
    #   resp.messages[0].message.assistant_message[0].text #=> String
    #   resp.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListPendingMessages AWS API Documentation
    #
    # @overload list_pending_messages(params = {})
    # @param [Hash] params ({})
    def list_pending_messages(params = {}, options = {})
      req = build_request(:list_pending_messages, params)
      req.send_request(options)
    end

    # Lists all Private Connections in the caller's account.
    #
    # @return [Types::ListPrivateConnectionsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPrivateConnectionsOutput#private_connections #private_connections} => Array&lt;Types::PrivateConnectionSummary&gt;
    #
    # @example Response structure
    #
    #   resp.private_connections #=> Array
    #   resp.private_connections[0].name #=> String
    #   resp.private_connections[0].type #=> String, one of "SELF_MANAGED", "SERVICE_MANAGED"
    #   resp.private_connections[0].resource_gateway_id #=> String
    #   resp.private_connections[0].host_address #=> String
    #   resp.private_connections[0].vpc_id #=> String
    #   resp.private_connections[0].resource_configuration_id #=> String
    #   resp.private_connections[0].status #=> String, one of "ACTIVE", "CREATE_IN_PROGRESS", "CREATE_FAILED", "DELETE_IN_PROGRESS", "DELETE_FAILED"
    #   resp.private_connections[0].certificate_expiry_time #=> Time
    #   resp.private_connections[0].dns_resolution #=> String, one of "PUBLIC", "IN_VPC"
    #   resp.private_connections[0].failure_message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListPrivateConnections AWS API Documentation
    #
    # @overload list_private_connections(params = {})
    # @param [Hash] params ({})
    def list_private_connections(params = {}, options = {})
      req = build_request(:list_private_connections, params)
      req.send_request(options)
    end

    # Lists recommendations for the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the
    #   recommendations
    #
    # @option params [String] :task_id
    #   Optional task ID to filter recommendations by specific task
    #
    # @option params [String] :goal_id
    #   Optional goal ID to filter recommendations by specific goal
    #
    # @option params [String] :status
    #   Optional status to filter recommendations by their current status
    #
    # @option params [String] :priority
    #   Optional priority to filter recommendations by priority level
    #
    # @option params [Integer] :limit
    #   Maximum number of recommendations to return in a single response
    #
    # @option params [String] :next_token
    #   Token for retrieving the next page of results
    #
    # @return [Types::ListRecommendationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRecommendationsResponse#recommendations #recommendations} => Array&lt;Types::Recommendation&gt;
    #   * {Types::ListRecommendationsResponse#next_token #next_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_recommendations({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     task_id: "ResourceId",
    #     goal_id: "ResourceId",
    #     status: "PROPOSED", # accepts PROPOSED, ACCEPTED, REJECTED, CLOSED, COMPLETED, UPDATE_IN_PROGRESS
    #     priority: "HIGH", # accepts HIGH, MEDIUM, LOW
    #     limit: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.recommendations #=> Array
    #   resp.recommendations[0].agent_space_arn #=> String
    #   resp.recommendations[0].recommendation_id #=> String
    #   resp.recommendations[0].task_id #=> String
    #   resp.recommendations[0].goal_id #=> String
    #   resp.recommendations[0].title #=> String
    #   resp.recommendations[0].content.summary #=> String
    #   resp.recommendations[0].content.spec #=> String
    #   resp.recommendations[0].status #=> String, one of "PROPOSED", "ACCEPTED", "REJECTED", "CLOSED", "COMPLETED", "UPDATE_IN_PROGRESS"
    #   resp.recommendations[0].priority #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.recommendations[0].goal_version #=> Integer
    #   resp.recommendations[0].additional_context #=> String
    #   resp.recommendations[0].rank_position #=> Integer
    #   resp.recommendations[0].ranked_at #=> Time
    #   resp.recommendations[0].created_at #=> Time
    #   resp.recommendations[0].updated_at #=> Time
    #   resp.recommendations[0].version #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListRecommendations AWS API Documentation
    #
    # @overload list_recommendations(params = {})
    # @param [Hash] params ({})
    def list_recommendations(params = {}, options = {})
      req = build_request(:list_recommendations, params)
      req.send_request(options)
    end

    # List a list of registered service on the account level.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return in a single call.
    #
    # @option params [String] :next_token
    #   Token for the next page of results.
    #
    # @option params [String] :filter_service_type
    #   Optional filter to list only services of a specific type.
    #
    # @return [Types::ListServicesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListServicesOutput#next_token #next_token} => String
    #   * {Types::ListServicesOutput#services #services} => Array&lt;Types::RegisteredService&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_services({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     filter_service_type: "github", # accepts github, slack, azure, azuredevops, msteams, dynatrace, servicenow, pagerduty, gitlab, eventChannel, mcpservernewrelic, mcpservergrafana, mcpserverdatadog, mcpserver, mcpserversplunk, azureidentity, mcpserversigv4, remoteagent, remoteagentsigv4, agentspace
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.services #=> Array
    #   resp.services[0].service_id #=> String
    #   resp.services[0].service_type #=> String, one of "github", "slack", "azure", "azuredevops", "msteams", "dynatrace", "servicenow", "pagerduty", "gitlab", "eventChannel", "mcpservernewrelic", "mcpservergrafana", "mcpserverdatadog", "mcpserver", "mcpserversplunk", "azureidentity", "mcpserversigv4", "remoteagent", "remoteagentsigv4", "agentspace"
    #   resp.services[0].name #=> String
    #   resp.services[0].accessible_resources #=> Array
    #   resp.services[0].additional_service_details.github.owner #=> String
    #   resp.services[0].additional_service_details.github.owner_type #=> String, one of "organization", "user"
    #   resp.services[0].additional_service_details.github.target_url #=> String
    #   resp.services[0].additional_service_details.slack.team_id #=> String
    #   resp.services[0].additional_service_details.slack.team_name #=> String
    #   resp.services[0].additional_service_details.mcpserverdatadog.name #=> String
    #   resp.services[0].additional_service_details.mcpserverdatadog.endpoint #=> String
    #   resp.services[0].additional_service_details.mcpserverdatadog.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.services[0].additional_service_details.mcpserverdatadog.description #=> String
    #   resp.services[0].additional_service_details.mcpserverdatadog.api_key_header #=> String
    #   resp.services[0].additional_service_details.mcpserverdatadog.custom_header_names #=> Array
    #   resp.services[0].additional_service_details.mcpserverdatadog.custom_header_names[0] #=> String
    #   resp.services[0].additional_service_details.mcpserver.name #=> String
    #   resp.services[0].additional_service_details.mcpserver.endpoint #=> String
    #   resp.services[0].additional_service_details.mcpserver.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.services[0].additional_service_details.mcpserver.description #=> String
    #   resp.services[0].additional_service_details.mcpserver.api_key_header #=> String
    #   resp.services[0].additional_service_details.mcpserver.custom_header_names #=> Array
    #   resp.services[0].additional_service_details.mcpserver.custom_header_names[0] #=> String
    #   resp.services[0].additional_service_details.servicenow.instance_url #=> String
    #   resp.services[0].additional_service_details.gitlab.target_url #=> String
    #   resp.services[0].additional_service_details.gitlab.token_type #=> String, one of "personal", "group"
    #   resp.services[0].additional_service_details.gitlab.group_id #=> String
    #   resp.services[0].additional_service_details.mcpserversplunk.name #=> String
    #   resp.services[0].additional_service_details.mcpserversplunk.endpoint #=> String
    #   resp.services[0].additional_service_details.mcpserversplunk.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.services[0].additional_service_details.mcpserversplunk.description #=> String
    #   resp.services[0].additional_service_details.mcpserversplunk.api_key_header #=> String
    #   resp.services[0].additional_service_details.mcpserversplunk.custom_header_names #=> Array
    #   resp.services[0].additional_service_details.mcpserversplunk.custom_header_names[0] #=> String
    #   resp.services[0].additional_service_details.mcpservernewrelic.account_id #=> String
    #   resp.services[0].additional_service_details.mcpservernewrelic.region #=> String, one of "US", "EU", "JP"
    #   resp.services[0].additional_service_details.mcpservernewrelic.description #=> String
    #   resp.services[0].additional_service_details.azuredevops.organization_name #=> String
    #   resp.services[0].additional_service_details.azureidentity.tenant_id #=> String
    #   resp.services[0].additional_service_details.azureidentity.client_id #=> String
    #   resp.services[0].additional_service_details.azureidentity.web_identity_role_arn #=> String
    #   resp.services[0].additional_service_details.azureidentity.web_identity_token_audiences #=> Array
    #   resp.services[0].additional_service_details.azureidentity.web_identity_token_audiences[0] #=> String
    #   resp.services[0].additional_service_details.mcpservergrafana.endpoint #=> String
    #   resp.services[0].additional_service_details.mcpservergrafana.authorization_method #=> String, one of "oauth-client-credentials", "oauth-3lo", "api-key", "bearer-token", "custom-headers"
    #   resp.services[0].additional_service_details.pagerduty.scopes #=> Array
    #   resp.services[0].additional_service_details.pagerduty.scopes[0] #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.name #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.endpoint #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.description #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.region #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.service #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.role_arn #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.mcp_role_arn #=> String
    #   resp.services[0].additional_service_details.mcpserversigv4.custom_headers #=> Hash
    #   resp.services[0].additional_service_details.mcpserversigv4.custom_headers["CustomHeaderName"] #=> String
    #   resp.services[0].additional_service_details.remoteagent.name #=> String
    #   resp.services[0].additional_service_details.remoteagent.endpoint #=> String
    #   resp.services[0].additional_service_details.remoteagent.description #=> String
    #   resp.services[0].additional_service_details.remoteagent.authorization_method #=> String, one of "oauth-client-credentials", "api-key", "bearer-token"
    #   resp.services[0].additional_service_details.remoteagent.api_key_header #=> String
    #   resp.services[0].additional_service_details.remoteagentsigv4.name #=> String
    #   resp.services[0].additional_service_details.remoteagentsigv4.endpoint #=> String
    #   resp.services[0].additional_service_details.remoteagentsigv4.description #=> String
    #   resp.services[0].additional_service_details.remoteagentsigv4.region #=> String
    #   resp.services[0].additional_service_details.remoteagentsigv4.service #=> String
    #   resp.services[0].additional_service_details.remoteagentsigv4.role_arn #=> String
    #   resp.services[0].additional_service_details.agentspace.assumable_role_arn #=> String
    #   resp.services[0].kms_key_arn #=> String
    #   resp.services[0].private_connection_name #=> String
    #   resp.services[0].created_at #=> Time
    #   resp.services[0].updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListServices AWS API Documentation
    #
    # @overload list_services(params = {})
    # @param [Hash] params ({})
    def list_services(params = {}, options = {})
      req = build_request(:list_services, params)
      req.send_request(options)
    end

    # Lists tags for the specified AWS DevOps Agent resource.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "ListTagsForResourceRequestResourceArnString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Lists Triggers in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space whose Triggers should be
    #   listed
    #
    # @option params [String] :status
    #   Filter results to Triggers in this status
    #
    # @option params [String] :next_token
    #   Pagination token from a previous response to retrieve the next page of
    #   results
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single response
    #
    # @return [Types::ListTriggersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTriggersResponse#items #items} => Array&lt;Types::Trigger&gt;
    #   * {Types::ListTriggersResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_triggers({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     status: "TriggerStatus",
    #     next_token: "NextToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].trigger_id #=> String
    #   resp.items[0].agent_space_id #=> String
    #   resp.items[0].type #=> String
    #   resp.items[0].condition.schedule.expression #=> String
    #   resp.items[0].condition.schedule.spec.cron.expression #=> String
    #   resp.items[0].condition.schedule.spec.time_range.start_after #=> String
    #   resp.items[0].condition.schedule.spec.time_range.start_before #=> String
    #   resp.items[0].condition.schedule.spec.time_range.recurrence.weekly.day_of_week #=> String, one of "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"
    #   resp.items[0].condition.schedule.spec.time_range.recurrence.monthly.day_of_month #=> Integer
    #   resp.items[0].status #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListTriggers AWS API Documentation
    #
    # @overload list_triggers(params = {})
    # @param [Hash] params ({})
    def list_triggers(params = {}, options = {})
      req = build_request(:list_triggers, params)
      req.send_request(options)
    end

    # List all webhooks for given Association
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [required, String] :association_id
    #   The unique identifier of the given association.
    #
    # @return [Types::ListWebhooksOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListWebhooksOutput#webhooks #webhooks} => Array&lt;Types::Webhook&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_webhooks({
    #     agent_space_id: "AgentSpaceId", # required
    #     association_id: "AssociationId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.webhooks #=> Array
    #   resp.webhooks[0].webhook_url #=> String
    #   resp.webhooks[0].webhook_type #=> String, one of "hmac", "apikey", "gitlab", "pagerduty"
    #   resp.webhooks[0].webhook_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ListWebhooks AWS API Documentation
    #
    # @overload list_webhooks(params = {})
    # @param [Hash] params ({})
    def list_webhooks(params = {}, options = {})
      req = build_request(:list_webhooks, params)
      req.send_request(options)
    end

    # This operation registers the specified service
    #
    # @option params [required, String] :service
    #   Services that can be registered via the post-registration API
    #   (excludes OAuth 3LO services).
    #
    # @option params [required, Types::ServiceDetails] :service_details
    #   Service-specific authorization configuration parameters
    #
    # @option params [String] :kms_key_arn
    #   The ARN of the AWS Key Management Service (AWS KMS) customer managed
    #   key that's used to encrypt resources.
    #
    # @option params [String] :private_connection_name
    #   The name of the private connection to use for VPC connectivity.
    #
    # @option params [String] :target_url_private_connection_name
    #   The name of the private connection to use for API calls (target URL)
    #   only. Cannot be specified when privateConnectionName is provided.
    #
    # @option params [String] :exchange_url_private_connection_name
    #   The name of the private connection to use for OAuth token exchange
    #   requests only. Cannot be specified when privateConnectionName is
    #   provided.
    #
    # @option params [String] :name
    #   The display name for the service registration.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the Service at registration time.
    #
    # @return [Types::RegisterServiceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RegisterServiceOutput#service_id #service_id} => String
    #   * {Types::RegisterServiceOutput#additional_step #additional_step} => Types::AdditionalServiceRegistrationStep
    #   * {Types::RegisterServiceOutput#kms_key_arn #kms_key_arn} => String
    #   * {Types::RegisterServiceOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.register_service({
    #     service: "dynatrace", # required, accepts dynatrace, servicenow, pagerduty, gitlab, eventChannel, mcpservernewrelic, mcpservergrafana, mcpserverdatadog, mcpserver, mcpserversplunk, azureidentity, mcpserversigv4, remoteagent, remoteagentsigv4, agentspace
    #     service_details: { # required
    #       dynatrace: {
    #         account_urn: "DynatraceServiceDetailsAccountUrnString", # required
    #         authorization_config: {
    #           o_auth_client_credentials: {
    #             client_name: "DynatraceOAuthClientCredentialsConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             client_secret: "ClientSecret", # required
    #           },
    #         },
    #       },
    #       servicenow: {
    #         instance_url: "ServiceNowInstanceUrl", # required
    #         authorization_config: {
    #           o_auth_client_credentials: {
    #             client_name: "ServiceNowOAuthClientCredentialsConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             client_secret: "ClientSecret", # required
    #           },
    #         },
    #       },
    #       mcpserverdatadog: {
    #         name: "MCPServerName", # required
    #         endpoint: "MCPServerEndpoint", # required
    #         description: "DatadogServiceDetailsDescriptionString",
    #         authorization_config: { # required
    #           authorization_discovery: {
    #             return_to_endpoint: "MCPServerAuthorizationDiscoveryConfigReturnToEndpointString", # required
    #           },
    #         },
    #       },
    #       mcpserver: {
    #         name: "MCPServerName", # required
    #         endpoint: "MCPServerEndpoint", # required
    #         description: "MCPServerDetailsDescriptionString",
    #         authorization_config: { # required
    #           o_auth_client_credentials: {
    #             client_name: "MCPServerOAuthClientCredentialsConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             client_secret: "ClientSecret", # required
    #             exchange_url: "MCPServerOAuthClientCredentialsConfigExchangeUrlString", # required
    #             scopes: ["OAuthScope"],
    #           },
    #           o_auth_3_lo: {
    #             client_name: "MCPServerOAuth3LOConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             return_to_endpoint: "MCPServerOAuth3LOConfigReturnToEndpointString", # required
    #             authorization_url: "MCPServerOAuth3LOConfigAuthorizationUrlString", # required
    #             exchange_url: "MCPServerOAuth3LOConfigExchangeUrlString", # required
    #             client_secret: "MCPServerOAuth3LOConfigClientSecretString",
    #             support_code_challenge: false,
    #             scopes: ["OAuthScope"],
    #           },
    #           api_key: {
    #             api_key_name: "MCPServerAPIKeyConfigApiKeyNameString", # required
    #             api_key_value: "MCPServerAPIKeyConfigApiKeyValueString", # required
    #             api_key_header: "MCPServerAPIKeyConfigApiKeyHeaderString", # required
    #           },
    #           bearer_token: {
    #             token_name: "MCPServerBearerTokenConfigTokenNameString", # required
    #             token_value: "MCPServerBearerTokenConfigTokenValueString", # required
    #             authorization_header: "MCPServerBearerTokenConfigAuthorizationHeaderString",
    #           },
    #           custom_headers: {
    #             headers: { # required
    #               "CustomHeaderName" => "CustomHeaderValue",
    #             },
    #           },
    #           authorization_discovery: {
    #             return_to_endpoint: "MCPServerAuthorizationDiscoveryConfigReturnToEndpointString", # required
    #           },
    #         },
    #       },
    #       gitlab: {
    #         target_url: "GitLabDetailsTargetUrlString", # required
    #         token_type: "personal", # required, accepts personal, group
    #         token_value: "GitLabTokenValue", # required
    #         group_id: "String",
    #       },
    #       mcpserversplunk: {
    #         name: "MCPServerName", # required
    #         endpoint: "MCPServerEndpoint", # required
    #         description: "MCPServerDetailsDescriptionString",
    #         authorization_config: { # required
    #           o_auth_client_credentials: {
    #             client_name: "MCPServerOAuthClientCredentialsConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             client_secret: "ClientSecret", # required
    #             exchange_url: "MCPServerOAuthClientCredentialsConfigExchangeUrlString", # required
    #             scopes: ["OAuthScope"],
    #           },
    #           o_auth_3_lo: {
    #             client_name: "MCPServerOAuth3LOConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             return_to_endpoint: "MCPServerOAuth3LOConfigReturnToEndpointString", # required
    #             authorization_url: "MCPServerOAuth3LOConfigAuthorizationUrlString", # required
    #             exchange_url: "MCPServerOAuth3LOConfigExchangeUrlString", # required
    #             client_secret: "MCPServerOAuth3LOConfigClientSecretString",
    #             support_code_challenge: false,
    #             scopes: ["OAuthScope"],
    #           },
    #           api_key: {
    #             api_key_name: "MCPServerAPIKeyConfigApiKeyNameString", # required
    #             api_key_value: "MCPServerAPIKeyConfigApiKeyValueString", # required
    #             api_key_header: "MCPServerAPIKeyConfigApiKeyHeaderString", # required
    #           },
    #           bearer_token: {
    #             token_name: "MCPServerBearerTokenConfigTokenNameString", # required
    #             token_value: "MCPServerBearerTokenConfigTokenValueString", # required
    #             authorization_header: "MCPServerBearerTokenConfigAuthorizationHeaderString",
    #           },
    #           custom_headers: {
    #             headers: { # required
    #               "CustomHeaderName" => "CustomHeaderValue",
    #             },
    #           },
    #           authorization_discovery: {
    #             return_to_endpoint: "MCPServerAuthorizationDiscoveryConfigReturnToEndpointString", # required
    #           },
    #         },
    #       },
    #       mcpservernewrelic: {
    #         authorization_config: { # required
    #           api_key: {
    #             api_key: "NewRelicApiKey", # required
    #             account_id: "NewRelicApiKeyConfigAccountIdString", # required
    #             region: "US", # required, accepts US, EU, JP
    #             application_ids: ["NewRelicApplicationIdsMemberString"],
    #             entity_guids: ["NewRelicEntityGuidsMemberString"],
    #             alert_policy_ids: ["NewRelicAlertPolicyIdsMemberString"],
    #           },
    #         },
    #       },
    #       event_channel: {
    #         type: "webhook", # accepts webhook
    #       },
    #       mcpservergrafana: {
    #         name: "MCPServerName", # required
    #         endpoint: "MCPServerEndpoint", # required
    #         description: "GrafanaServiceDetailsDescriptionString",
    #         authorization_config: { # required
    #           o_auth_client_credentials: {
    #             client_name: "MCPServerOAuthClientCredentialsConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             client_secret: "ClientSecret", # required
    #             exchange_url: "MCPServerOAuthClientCredentialsConfigExchangeUrlString", # required
    #             scopes: ["OAuthScope"],
    #           },
    #           o_auth_3_lo: {
    #             client_name: "MCPServerOAuth3LOConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             return_to_endpoint: "MCPServerOAuth3LOConfigReturnToEndpointString", # required
    #             authorization_url: "MCPServerOAuth3LOConfigAuthorizationUrlString", # required
    #             exchange_url: "MCPServerOAuth3LOConfigExchangeUrlString", # required
    #             client_secret: "MCPServerOAuth3LOConfigClientSecretString",
    #             support_code_challenge: false,
    #             scopes: ["OAuthScope"],
    #           },
    #           api_key: {
    #             api_key_name: "MCPServerAPIKeyConfigApiKeyNameString", # required
    #             api_key_value: "MCPServerAPIKeyConfigApiKeyValueString", # required
    #             api_key_header: "MCPServerAPIKeyConfigApiKeyHeaderString", # required
    #           },
    #           bearer_token: {
    #             token_name: "MCPServerBearerTokenConfigTokenNameString", # required
    #             token_value: "MCPServerBearerTokenConfigTokenValueString", # required
    #             authorization_header: "MCPServerBearerTokenConfigAuthorizationHeaderString",
    #           },
    #           custom_headers: {
    #             headers: { # required
    #               "CustomHeaderName" => "CustomHeaderValue",
    #             },
    #           },
    #           authorization_discovery: {
    #             return_to_endpoint: "MCPServerAuthorizationDiscoveryConfigReturnToEndpointString", # required
    #           },
    #         },
    #       },
    #       pagerduty: {
    #         scopes: ["String"], # required
    #         authorization_config: { # required
    #           o_auth_client_credentials: {
    #             client_name: "PagerDutyOAuthClientCredentialsConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             client_secret: "ClientSecret", # required
    #           },
    #         },
    #       },
    #       azureidentity: {
    #         tenant_id: "Guid", # required
    #         client_id: "Guid", # required
    #         web_identity_role_arn: "RoleArn", # required
    #         web_identity_token_audiences: ["String"], # required
    #       },
    #       mcpserversigv4: {
    #         name: "MCPServerName", # required
    #         endpoint: "MCPServerEndpoint", # required
    #         description: "MCPServerSigV4ServiceDetailsDescriptionString",
    #         authorization_config: { # required
    #           region: "SigV4Region", # required
    #           service: "MCPServerSigV4AuthorizationConfigServiceString", # required
    #           role_arn: "MCPServerSigV4AuthorizationConfigRoleArnString",
    #           mcp_role_arn: "RoleArn",
    #           custom_headers: {
    #             "CustomHeaderName" => "CustomHeaderValue",
    #           },
    #         },
    #       },
    #       remoteagent: {
    #         name: "RemoteAgentName", # required
    #         endpoint: "RemoteAgentEndpoint", # required
    #         description: "RemoteAgentServiceDetailsDescriptionString",
    #         authorization_config: { # required
    #           api_key: {
    #             api_key_name: "RemoteAgentAPIKeyConfigApiKeyNameString", # required
    #             api_key_value: "RemoteAgentAPIKeyConfigApiKeyValueString", # required
    #             api_key_header: "RemoteAgentAPIKeyConfigApiKeyHeaderString", # required
    #           },
    #           o_auth_client_credentials: {
    #             client_name: "RemoteAgentOAuthClientCredentialsConfigClientNameString",
    #             client_id: "ClientId", # required
    #             exchange_parameters: {
    #               "String" => "ExchangeParameterValue",
    #             },
    #             client_secret: "ClientSecret", # required
    #             exchange_url: "RemoteAgentOAuthClientCredentialsConfigExchangeUrlString", # required
    #             scopes: ["OAuthScope"],
    #           },
    #           bearer_token: {
    #             token_name: "RemoteAgentBearerTokenConfigTokenNameString", # required
    #             token_value: "RemoteAgentBearerTokenConfigTokenValueString", # required
    #             authorization_header: "RemoteAgentBearerTokenConfigAuthorizationHeaderString",
    #           },
    #         },
    #       },
    #       remoteagentsigv4: {
    #         name: "RemoteAgentName", # required
    #         endpoint: "RemoteAgentEndpoint", # required
    #         description: "RemoteAgentSigV4ServiceDetailsDescriptionString",
    #         authorization_config: { # required
    #           region: "SigV4Region", # required
    #           service: "RemoteAgentSigV4AuthorizationConfigServiceString", # required
    #           role_arn: "RoleArn",
    #         },
    #       },
    #       agentspace: {
    #         assumable_role_arn: "RoleArn", # required
    #       },
    #     },
    #     kms_key_arn: "KmsKeyArn",
    #     private_connection_name: "PrivateConnectionName",
    #     target_url_private_connection_name: "PrivateConnectionName",
    #     exchange_url_private_connection_name: "PrivateConnectionName",
    #     name: "ServiceNameInput",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.service_id #=> String
    #   resp.additional_step.oauth.authorization_url #=> String
    #   resp.kms_key_arn #=> String
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/RegisterService AWS API Documentation
    #
    # @overload register_service(params = {})
    # @param [Hash] params ({})
    def register_service(params = {}, options = {})
      req = build_request(:register_service, params)
      req.send_request(options)
    end

    # Sends a chat message and streams the response for the specified agent
    # space execution
    #
    # @option params [required, String] :agent_space_id
    #   The agent space identifier
    #
    # @option params [required, String] :execution_id
    #   The execution identifier for the chat session
    #
    # @option params [required, String] :content
    #   The user message content
    #
    # @option params [Types::SendMessageContext] :context
    #   Optional context for the message
    #
    # @option params [String] :user_id
    #   User identifier. This field is deprecated and will be ignored — the
    #   service resolves user identity from the authenticated session.
    #
    # @option params [Array<String>] :asset_ids
    #   Optional list of asset identifiers to attach to the message
    #
    # @option params [String] :model_tier
    #   Optional model tier selection. Valid values: smart, balanced, fast.
    #   Absent or unrecognized values default to balanced.
    #
    # @return [Types::SendMessageResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SendMessageResponse#events #events} => Types::SendMessageEvents
    #
    # @example EventStream Operation Example
    #
    #   # You can process the event once it arrives immediately, or wait until the
    #   # full response is complete and iterate through the eventstream enumerator.
    #
    #   # To interact with event immediately, you need to register send_message
    #   # with callbacks. Callbacks can be registered for specific events or for all
    #   # events, including error events.
    #
    #   # Callbacks can be passed into the `:event_stream_handler` option or within a
    #   # block statement attached to the #send_message call directly. Hybrid
    #   # pattern of both is also supported.
    #
    #   # `:event_stream_handler` option takes in either a Proc object or
    #   # Aws::DevOpsAgent::EventStreams::SendMessageEvents object.
    #
    #   # Usage pattern a): Callbacks with a block attached to #send_message
    #   # Example for registering callbacks for all event types and an error event
    #   client.send_message(
    #     # params input
    #   ) do |stream|
    #     stream.on_error_event do |event|
    #       # catch unmodeled error event in the stream
    #       raise event
    #       # => Aws::Errors::EventError
    #       # event.event_type => :error
    #       # event.error_code => String
    #       # event.error_message => String
    #     end
    #
    #     stream.on_event do |event|
    #       # process all events arrive
    #       puts event.event_type
    #       # ...
    #     end
    #   end
    #
    #   # Usage pattern b): Pass in `:event_stream_handler` for #send_message
    #   #  1) Create a Aws::DevOpsAgent::EventStreams::SendMessageEvents object
    #   #  Example for registering callbacks with specific events
    #
    #   handler = Aws::DevOpsAgent::EventStreams::SendMessageEvents.new
    #   handler.on_response_created_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseCreated
    #   end
    #   handler.on_response_in_progress_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseInProgress
    #   end
    #   handler.on_response_completed_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseCompleted
    #   end
    #   handler.on_response_failed_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseFailed
    #   end
    #   handler.on_summary_event do |event|
    #     event # => Aws::DevOpsAgent::Types::summary
    #   end
    #   handler.on_heartbeat_event do |event|
    #     event # => Aws::DevOpsAgent::Types::heartbeat
    #   end
    #   handler.on_content_block_start_event do |event|
    #     event # => Aws::DevOpsAgent::Types::contentBlockStart
    #   end
    #   handler.on_content_block_delta_event do |event|
    #     event # => Aws::DevOpsAgent::Types::contentBlockDelta
    #   end
    #   handler.on_content_block_stop_event do |event|
    #     event # => Aws::DevOpsAgent::Types::contentBlockStop
    #   end
    #
    #   client.send_message(
    #     # params inputs
    #     event_stream_handler: handler
    #   )
    #
    #   #  2) Use a Ruby Proc object
    #   #  Example for registering callbacks with specific events
    #   handler = Proc.new do |stream|
    #     stream.on_response_created_event do |event|
    #       event # => Aws::DevOpsAgent::Types::responseCreated
    #     end
    #     stream.on_response_in_progress_event do |event|
    #       event # => Aws::DevOpsAgent::Types::responseInProgress
    #     end
    #     stream.on_response_completed_event do |event|
    #       event # => Aws::DevOpsAgent::Types::responseCompleted
    #     end
    #     stream.on_response_failed_event do |event|
    #       event # => Aws::DevOpsAgent::Types::responseFailed
    #     end
    #     stream.on_summary_event do |event|
    #       event # => Aws::DevOpsAgent::Types::summary
    #     end
    #     stream.on_heartbeat_event do |event|
    #       event # => Aws::DevOpsAgent::Types::heartbeat
    #     end
    #     stream.on_content_block_start_event do |event|
    #       event # => Aws::DevOpsAgent::Types::contentBlockStart
    #     end
    #     stream.on_content_block_delta_event do |event|
    #       event # => Aws::DevOpsAgent::Types::contentBlockDelta
    #     end
    #     stream.on_content_block_stop_event do |event|
    #       event # => Aws::DevOpsAgent::Types::contentBlockStop
    #     end
    #   end
    #
    #   client.send_message(
    #     # params inputs
    #     event_stream_handler: handler
    #   )
    #
    #   #  Usage pattern c): Hybrid pattern of a) and b)
    #   handler = Aws::DevOpsAgent::EventStreams::SendMessageEvents.new
    #   handler.on_response_created_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseCreated
    #   end
    #   handler.on_response_in_progress_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseInProgress
    #   end
    #   handler.on_response_completed_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseCompleted
    #   end
    #   handler.on_response_failed_event do |event|
    #     event # => Aws::DevOpsAgent::Types::responseFailed
    #   end
    #   handler.on_summary_event do |event|
    #     event # => Aws::DevOpsAgent::Types::summary
    #   end
    #   handler.on_heartbeat_event do |event|
    #     event # => Aws::DevOpsAgent::Types::heartbeat
    #   end
    #   handler.on_content_block_start_event do |event|
    #     event # => Aws::DevOpsAgent::Types::contentBlockStart
    #   end
    #   handler.on_content_block_delta_event do |event|
    #     event # => Aws::DevOpsAgent::Types::contentBlockDelta
    #   end
    #   handler.on_content_block_stop_event do |event|
    #     event # => Aws::DevOpsAgent::Types::contentBlockStop
    #   end
    #
    #   client.send_message(
    #     # params input
    #     event_stream_handler: handler
    #   ) do |stream|
    #     stream.on_error_event do |event|
    #       # catch unmodeled error event in the stream
    #       raise event
    #       # => Aws::Errors::EventError
    #       # event.event_type => :error
    #       # event.error_code => String
    #       # event.error_message => String
    #     end
    #   end
    #
    #   # You can also iterate through events after the response complete.
    #   # Events are available at
    #   resp.events # => Enumerator
    #   # For parameter input example, please refer to following request syntax.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.send_message({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     execution_id: "ChatExecutionId", # required
    #     content: "MessageContent", # required
    #     context: {
    #       current_page: "String",
    #       last_message: "String",
    #       user_action_response: "String",
    #       approval_action: {
    #         tool_use_id: "ToolUseId",
    #         interrupt_id: "InterruptId",
    #         approval_id: "ApprovalId",
    #         button_text: "ButtonText",
    #         action: "APPROVED", # accepts APPROVED, REJECTED
    #       },
    #     },
    #     user_id: "ResourceId",
    #     asset_ids: ["String"],
    #     model_tier: "String",
    #   })
    #
    # @example Response structure
    #
    #   # All events are available at resp.events:
    #   resp.events #=> Enumerator
    #   resp.events.event_types #=> [:response_created, :response_in_progress, :response_completed, :response_failed, :summary, :heartbeat, :content_block_start, :content_block_delta, :content_block_stop]
    #
    #   # For :response_created event available at #on_response_created_event callback and response eventstream enumerator:
    #   event.response_id #=> String
    #   event.sequence_number #=> Integer
    #
    #   # For :response_in_progress event available at #on_response_in_progress_event callback and response eventstream enumerator:
    #   event.response_id #=> String
    #   event.sequence_number #=> Integer
    #
    #   # For :response_completed event available at #on_response_completed_event callback and response eventstream enumerator:
    #   event.response_id #=> String
    #   event.usage.input_tokens #=> Integer
    #   event.usage.output_tokens #=> Integer
    #   event.usage.total_tokens #=> Integer
    #   event.sequence_number #=> Integer
    #
    #   # For :response_failed event available at #on_response_failed_event callback and response eventstream enumerator:
    #   event.response_id #=> String
    #   event.error_code #=> String
    #   event.error_message #=> String
    #   event.sequence_number #=> Integer
    #
    #   # For :summary event available at #on_summary_event callback and response eventstream enumerator:
    #   event.content #=> String
    #   event.sequence_number #=> Integer
    #
    #   # For :heartbeat event available at #on_heartbeat_event callback and response eventstream enumerator:
    #    #=> EmptyStruct
    #   # For :content_block_start event available at #on_content_block_start_event callback and response eventstream enumerator:
    #   event.index #=> Integer
    #   event.type #=> String
    #   event.id #=> String
    #   event.parent_id #=> String
    #   event.sequence_number #=> Integer
    #
    #   # For :content_block_delta event available at #on_content_block_delta_event callback and response eventstream enumerator:
    #   event.index #=> Integer
    #   event.delta.text_delta.text #=> String
    #   event.delta.json_delta.partial_json #=> String
    #   event.sequence_number #=> Integer
    #
    #   # For :content_block_stop event available at #on_content_block_stop_event callback and response eventstream enumerator:
    #   event.index #=> Integer
    #   event.type #=> String
    #   event.text #=> String
    #   event.last #=> Boolean
    #   event.sequence_number #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/SendMessage AWS API Documentation
    #
    # @overload send_message(params = {})
    # @param [Hash] params ({})
    def send_message(params = {}, options = {}, &block)
      params = params.dup
      event_stream_handler = case handler = params.delete(:event_stream_handler)
        when EventStreams::SendMessageEvents then handler
        when Proc then EventStreams::SendMessageEvents.new.tap(&handler)
        when nil then EventStreams::SendMessageEvents.new
        else
          msg = "expected :event_stream_handler to be a block or "\
                "instance of Aws::DevOpsAgent::EventStreams::SendMessageEvents"\
                ", got `#{handler.inspect}` instead"
          raise ArgumentError, msg
        end

      yield(event_stream_handler) if block_given?

      req = build_request(:send_message, params)

      req.context[:event_stream_handler] = event_stream_handler
      req.handlers.add(Aws::Binary::DecodeHandler, priority: 95)

      req.send_request(options, &block)
    end

    # Adds or overwrites tags for the specified AWS DevOps Agent resource.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to tag.
    #
    # @option params [required, Hash<String,String>] :tags
    #   Tags to add to the resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "TagResourceRequestResourceArnString", # required
    #     tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes tags from the specified AWS DevOps Agent resource.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to untag.
    #
    # @option params [required, Array<String>] :tag_keys
    #   Tag keys to remove.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "UntagResourceRequestResourceArnString", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the information of an existing AgentSpace.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [String] :name
    #   The updated name of the AgentSpace.
    #
    # @option params [String] :description
    #   The updated description of the AgentSpace.
    #
    # @option params [String] :locale
    #   The updated locale for the AgentSpace, which determines the language
    #   used in agent responses.
    #
    # @option params [Hash<String,Boolean>] :preferences
    #   The preferences to configure on the agent space. When provided, this
    #   replaces the full set of configured preferences; preferences not
    #   included revert to their default values. When omitted, the current
    #   preferences are left unchanged.
    #
    # @option params [String] :aws_source_mode
    #   Specifies whether the AgentSpace's Amazon Web Services source
    #   configuration targets an individual Amazon Web Services account or an
    #   Amazon Web Services Organization. Use this parameter to switch an
    #   existing AgentSpace between source modes.
    #
    # @return [Types::UpdateAgentSpaceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAgentSpaceOutput#agent_space #agent_space} => Types::AgentSpace
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_agent_space({
    #     agent_space_id: "AgentSpaceId", # required
    #     name: "AgentSpaceName",
    #     description: "Description",
    #     locale: "Locale",
    #     preferences: {
    #       "elevatedActionsEnabled" => false,
    #     },
    #     aws_source_mode: "standalone", # accepts standalone, organization
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_space.name #=> String
    #   resp.agent_space.description #=> String
    #   resp.agent_space.locale #=> String
    #   resp.agent_space.created_at #=> Time
    #   resp.agent_space.updated_at #=> Time
    #   resp.agent_space.kms_key_arn #=> String
    #   resp.agent_space.agent_space_id #=> String
    #   resp.agent_space.preferences #=> Hash
    #   resp.agent_space.preferences["AgentSpacePreferenceKey"] #=> Boolean
    #   resp.agent_space.aws_source_mode #=> String, one of "standalone", "organization"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateAgentSpace AWS API Documentation
    #
    # @overload update_agent_space(params = {})
    # @param [Hash] params ({})
    def update_agent_space(params = {}, options = {})
      req = build_request(:update_agent_space, params)
      req.send_request(options)
    end

    # Updates an approval request with the terminal decision (APPROVED or
    # REJECTED). A single operation handles both verbs via the action enum.
    #
    # @option params [required, String] :agent_space_id
    #   The agent space identifier — multi-tenant workspace scope. Bound from
    #   the request URI.
    #
    # @option params [required, String] :approval_id
    #   Identifier of the approval request being resolved. A UUID. Bound from
    #   the request URI.
    #
    # @option params [required, String] :action
    #   The action to take on the approval request — APPROVED or REJECTED.
    #
    # @option params [Types::ApprovalPattern] :final_pattern
    #   The finalized pattern (tool + argumentPins) that scopes the approval.
    #   Required when `action` is APPROVED; must be absent when `action`
    #   is REJECTED. The pattern narrows, and must not widen, the invocation
    #   originally requested by the agent. This cross-field invariant is
    #   enforced by service-side validation.
    #
    # @option params [String] :reason
    #   Optional free-text rationale for the decision. Permitted when
    #   `action` is REJECTED; ignored when `action` is APPROVED.
    #
    # @option params [Integer] :ttl_seconds
    #   Approval lifetime in seconds, starting from when the decision is
    #   submitted. Required when `action` is APPROVED AND `singleUse` is
    #   false; must be absent when `action` is REJECTED or when
    #   `singleUse` is true (a single-use approval backs one executed action
    #   and the redemption window collapses). Cross-field invariants are
    #   enforced by service-side validation; the @range bound here is the
    #   operation-boundary check that always applies (a maximum of 4 hours).
    #
    # @option params [Boolean] :single_use
    #   Whether the approved action backs a single executed tool call (true)
    #   or is reusable within ttlSeconds (false). Required when `action` is
    #   APPROVED; must be absent when `action` is REJECTED. When true,
    #   ttlSeconds must be absent (the redemption window collapses to the
    #   single use). When false, ttlSeconds is required and bounds the reuse
    #   window. Cross-field invariants are enforced by service-side
    #   validation.
    #
    # @return [Types::UpdateApprovalActionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateApprovalActionResponse#approval_id #approval_id} => String
    #   * {Types::UpdateApprovalActionResponse#status #status} => String
    #   * {Types::UpdateApprovalActionResponse#expires_at #expires_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_approval_action({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     approval_id: "ApprovalId", # required
    #     action: "APPROVED", # required, accepts APPROVED, REJECTED
    #     final_pattern: {
    #       tool: "ToolIdentifier", # required
    #       argument_pins: { # required
    #         "ApprovalPinKey" => "ApprovalPinValue",
    #       },
    #     },
    #     reason: "ApprovalReason",
    #     ttl_seconds: 1,
    #     single_use: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.approval_id #=> String
    #   resp.status #=> String, one of "PENDING", "APPROVED", "REJECTED", "REVOKED", "REDEEMED"
    #   resp.expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateApprovalAction AWS API Documentation
    #
    # @overload update_approval_action(params = {})
    # @param [Hash] params ({})
    def update_approval_action(params = {}, options = {})
      req = build_request(:update_approval_action, params)
      req.send_request(options)
    end

    # Updates an asset in the specified agent space
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset to update
    #
    # @option params [Hash,Array,String,Numeric,Boolean] :metadata
    #   Metadata fields to update. Only the fields present in this document
    #   are updated. Omitted fields retain their current values.
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [Types::AssetContent] :content
    #   Optional content update. A single file adds or replaces one file; a
    #   zip replaces all files; a sourceUrl re-syncs from the original source.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier used for idempotent asset update
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateAssetResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAssetResponse#asset #asset} => Types::Asset
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_asset({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     metadata: {
    #     },
    #     content: {
    #       file: {
    #         path: "AssetFilePath", # required
    #         body: { # required
    #           bytes: "data",
    #           text: "AssetFileText",
    #         },
    #         metadata: {
    #         },
    #       },
    #       zip: {
    #         zip_file: "data", # required
    #       },
    #       source_url: {
    #         url: "AssetContentUrl", # required
    #       },
    #     },
    #     client_token: "UpdateAssetRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.asset.asset_id #=> String
    #   resp.asset.asset_type #=> String
    #   resp.asset.version #=> Integer
    #   resp.asset.created_at #=> Time
    #   resp.asset.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateAsset AWS API Documentation
    #
    # @overload update_asset(params = {})
    # @param [Hash] params ({})
    def update_asset(params = {}, options = {})
      req = build_request(:update_asset, params)
      req.send_request(options)
    end

    # Updates a file in an asset
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the asset
    #
    # @option params [required, String] :asset_id
    #   The unique identifier of the asset containing the file
    #
    # @option params [required, String] :path
    #   The path of the file within the asset to update
    #
    # @option params [Types::AssetFileBody] :content
    #   Updated file content. If omitted, the existing content is unchanged.
    #
    # @option params [Hash,Array,String,Numeric,Boolean] :metadata
    #   Metadata fields to update. Only the fields present in this document
    #   are updated. Omitted fields retain their current values.
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier used for idempotent asset file
    #   update
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateAssetFileResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAssetFileResponse#file #file} => Types::AssetFile
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_asset_file({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     asset_id: "ResourceId", # required
    #     path: "AssetFilePath", # required
    #     content: {
    #       bytes: "data",
    #       text: "AssetFileText",
    #     },
    #     metadata: {
    #     },
    #     client_token: "UpdateAssetFileRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.file.path #=> String
    #   resp.file.content.bytes #=> String
    #   resp.file.content.text #=> String
    #   resp.file.version #=> Integer
    #   resp.file.created_at #=> Time
    #   resp.file.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateAssetFile AWS API Documentation
    #
    # @overload update_asset_file(params = {})
    # @param [Hash] params ({})
    def update_asset_file(params = {}, options = {})
      req = build_request(:update_asset_file, params)
      req.send_request(options)
    end

    # Partially updates the configuration of an existing service association
    # for an AgentSpace. Present fields are fully replaced; absent fields
    # are left unchanged. Returns 200 OK on success.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [required, String] :association_id
    #   The unique identifier of the given association.
    #
    # @option params [required, Types::ServiceConfiguration] :configuration
    #   The configuration that directs how AgentSpace interacts with the given
    #   service. The entire configuration is replaced on update.
    #
    # @option params [Hash<String,Types::CapabilityConfiguration>] :capabilities
    #   Enabled capabilities for this association.
    #
    # @option params [Types::NotificationPolicy] :notification_policy
    #   The notification policy to set on the association. It replaces the
    #   stored policy: a policy without `delivery` turns notifications on, and
    #   one without `filter` removes the filter. If you omit this field, the
    #   stored policy doesn't change.
    #
    # @return [Types::UpdateAssociationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAssociationOutput#association #association} => Types::Association
    #   * {Types::UpdateAssociationOutput#webhook #webhook} => Types::GenericWebhook
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_association({
    #     agent_space_id: "AgentSpaceId", # required
    #     association_id: "AssociationId", # required
    #     configuration: { # required
    #       source_aws: {
    #         account_id: "SourceAwsConfigurationAccountIdString", # required
    #         account_type: "source", # required, accepts source
    #         assumable_role_arn: "RoleArn", # required
    #         external_id: "String",
    #         agent_elevated_role_arn: "RoleArn",
    #         agent_elevated_role_arn_status: "valid", # accepts valid, invalid, pending-confirmation
    #       },
    #       source_aws_org: {
    #         account_type: "source", # required, accepts source
    #         organizational_unit: { # required
    #           organizational_unit_id: "OrgUnitId", # required
    #           account_ids: ["AwsAccountId"],
    #         },
    #         deployment_state: {
    #           deployed_account_count: 1,
    #           issues: [
    #             {
    #               reason_code: "accountSuspended", # required, accepts accountSuspended, accountNotInScope, managementAccountNotSupported, stackInstanceInoperable, accessDenied, deploymentFailed, secondaryAccountLimitExceeded
    #               account_count: 1, # required
    #               account_ids: ["AwsAccountId"], # required
    #               message: "OrgSourceIssueMessage",
    #             },
    #           ],
    #           last_evaluated_at: Time.now,
    #         },
    #       },
    #       aws: {
    #         assumable_role_arn: "RoleArn", # required
    #         account_id: "AWSConfigurationAccountIdString", # required
    #         account_type: "monitor", # required, accepts monitor
    #         agent_elevated_role_arn: "RoleArn",
    #         agent_elevated_role_arn_status: "valid", # accepts valid, invalid, pending-confirmation
    #         service_management_role_arn: "RoleArn",
    #       },
    #       github: {
    #         repo_name: "String", # required
    #         repo_id: "String", # required
    #         owner: "String", # required
    #         owner_type: "organization", # required, accepts organization, user
    #         instance_identifier: "String",
    #         runtime_role_arn: "RoleArn",
    #         release_management_association_id: "AssociationId",
    #       },
    #       slack: {
    #         workspace_id: "SlackConfigurationWorkspaceIdString", # required
    #         workspace_name: "String", # required
    #         transmission_target: { # required
    #           ops_oncall_target: { # required
    #             channel_name: "String",
    #             channel_id: "SlackChannelChannelIdString", # required
    #           },
    #           ops_sre_target: {
    #             channel_name: "String",
    #             channel_id: "SlackChannelChannelIdString", # required
    #           },
    #         },
    #         bidirectional: {
    #           role_arn: "RoleArn", # required
    #           enabled: false,
    #         },
    #       },
    #       dynatrace: {
    #         env_id: "String", # required
    #         resources: ["String"],
    #       },
    #       servicenow: {
    #         instance_id: "String",
    #         auth_scopes: ["String"],
    #       },
    #       mcpservernewrelic: {
    #         account_id: "MCPServerNewRelicConfigurationAccountIdString", # required
    #         endpoint: "MCPServerNewRelicConfigurationEndpointString", # required
    #       },
    #       mcpserverdatadog: {
    #         enabled_elevated_tools: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       mcpserver: {
    #         tools: ["MCPToolsListMemberString"], # required
    #         tool_details: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       gitlab: {
    #         project_id: "String", # required
    #         project_path: "String", # required
    #         instance_identifier: "String",
    #         runtime_role_arn: "RoleArn",
    #         release_management_association_id: "AssociationId",
    #       },
    #       mcpserversplunk: {
    #       },
    #       event_channel: {
    #       },
    #       azure: {
    #         subscription_id: "String", # required
    #       },
    #       azuredevops: {
    #         organization_name: "String", # required
    #         project_id: "String", # required
    #         project_name: "String", # required
    #       },
    #       mcpservergrafana: {
    #         endpoint: "MCPServerGrafanaConfigurationEndpointString", # required
    #         organization_id: "MCPServerGrafanaConfigurationOrganizationIdString",
    #         tools: ["MCPToolsListMemberString"],
    #         enabled_elevated_tools: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       pagerduty: {
    #         services: ["String"], # required
    #         customer_email: "EmailAddress", # required
    #       },
    #       mcpserversigv4: {
    #         tools: ["MCPToolsListMemberString"], # required
    #         tool_details: [
    #           {
    #             name: "MCPToolDetailNameString", # required
    #             tool_classification: "READ_ONLY", # accepts READ_ONLY, MUTATIVE, DESTRUCTIVE
    #           },
    #         ],
    #       },
    #       remoteagent: {
    #       },
    #       remoteagentsigv4: {
    #       },
    #       msteams: {
    #         team_id: "Guid", # required
    #         team_name: "String", # required
    #         transmission_target: { # required
    #           ops_oncall_target: {
    #             channel_name: "String", # required
    #             channel_id: "MSTeamsChannelId", # required
    #           },
    #           ops_sre_target: {
    #             channel_name: "String", # required
    #             channel_id: "MSTeamsChannelId", # required
    #           },
    #         },
    #         bidirectional: {
    #           role_arn: "RoleArn", # required
    #           enabled: false,
    #         },
    #       },
    #       agentspace: {
    #         target_agent_space_arn: "AgentSpaceArn", # required
    #         relationship_type: "lead", # required, accepts lead, member, dependency, consumer
    #         target_agent_space_name: "AgentSpaceName",
    #         target_agent_space_description: "Description",
    #       },
    #       release_management: {
    #         name: "DisplayName", # required
    #         network_access: { # required
    #           private_access: {
    #             private_connection_name: "PrivateConnectionName", # required
    #             runtime_role_arn: "RoleArn", # required
    #           },
    #         },
    #       },
    #     },
    #     capabilities: {
    #       "RELEASE_READINESS_REVIEW" => {
    #         enabled: false,
    #         trigger_filter_groups: [
    #           {
    #             events: ["PULL_REQUEST_READY_FOR_REVIEW"], # accepts PULL_REQUEST_READY_FOR_REVIEW, PULL_REQUEST_DRAFT
    #             target_branches: {
    #               patterns: ["TriggerRegexPattern"], # required
    #             },
    #           },
    #         ],
    #       },
    #     },
    #     notification_policy: {
    #       delivery: "ENABLED", # accepts ENABLED, DISABLED
    #       filter: {
    #         priorities: ["CRITICAL"], # accepts CRITICAL, HIGH, MEDIUM, LOW, MINIMAL
    #         source_association_ids: ["AssociationId"],
    #         excluded_triage_outcomes: ["LINKED"], # accepts LINKED, SKIPPED
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.association.agent_space_id #=> String
    #   resp.association.created_at #=> Time
    #   resp.association.updated_at #=> Time
    #   resp.association.status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.association_id #=> String
    #   resp.association.service_id #=> String
    #   resp.association.configuration.source_aws.account_id #=> String
    #   resp.association.configuration.source_aws.account_type #=> String, one of "source"
    #   resp.association.configuration.source_aws.assumable_role_arn #=> String
    #   resp.association.configuration.source_aws.external_id #=> String
    #   resp.association.configuration.source_aws.agent_elevated_role_arn #=> String
    #   resp.association.configuration.source_aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.configuration.source_aws_org.account_type #=> String, one of "source"
    #   resp.association.configuration.source_aws_org.organizational_unit.organizational_unit_id #=> String
    #   resp.association.configuration.source_aws_org.organizational_unit.account_ids #=> Array
    #   resp.association.configuration.source_aws_org.organizational_unit.account_ids[0] #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.deployed_account_count #=> Integer
    #   resp.association.configuration.source_aws_org.deployment_state.issues #=> Array
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].reason_code #=> String, one of "accountSuspended", "accountNotInScope", "managementAccountNotSupported", "stackInstanceInoperable", "accessDenied", "deploymentFailed", "secondaryAccountLimitExceeded"
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_count #=> Integer
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_ids #=> Array
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].account_ids[0] #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.issues[0].message #=> String
    #   resp.association.configuration.source_aws_org.deployment_state.last_evaluated_at #=> Time
    #   resp.association.configuration.aws.assumable_role_arn #=> String
    #   resp.association.configuration.aws.account_id #=> String
    #   resp.association.configuration.aws.account_type #=> String, one of "monitor"
    #   resp.association.configuration.aws.agent_elevated_role_arn #=> String
    #   resp.association.configuration.aws.agent_elevated_role_arn_status #=> String, one of "valid", "invalid", "pending-confirmation"
    #   resp.association.configuration.aws.service_management_role_arn #=> String
    #   resp.association.configuration.github.repo_name #=> String
    #   resp.association.configuration.github.repo_id #=> String
    #   resp.association.configuration.github.owner #=> String
    #   resp.association.configuration.github.owner_type #=> String, one of "organization", "user"
    #   resp.association.configuration.github.instance_identifier #=> String
    #   resp.association.configuration.github.runtime_role_arn #=> String
    #   resp.association.configuration.github.release_management_association_id #=> String
    #   resp.association.configuration.slack.workspace_id #=> String
    #   resp.association.configuration.slack.workspace_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.association.configuration.slack.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.association.configuration.slack.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.association.configuration.slack.bidirectional.role_arn #=> String
    #   resp.association.configuration.slack.bidirectional.enabled #=> Boolean
    #   resp.association.configuration.dynatrace.env_id #=> String
    #   resp.association.configuration.dynatrace.resources #=> Array
    #   resp.association.configuration.dynatrace.resources[0] #=> String
    #   resp.association.configuration.servicenow.instance_id #=> String
    #   resp.association.configuration.servicenow.auth_scopes #=> Array
    #   resp.association.configuration.servicenow.auth_scopes[0] #=> String
    #   resp.association.configuration.mcpservernewrelic.account_id #=> String
    #   resp.association.configuration.mcpservernewrelic.endpoint #=> String
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools #=> Array
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools[0].name #=> String
    #   resp.association.configuration.mcpserverdatadog.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.mcpserver.tools #=> Array
    #   resp.association.configuration.mcpserver.tools[0] #=> String
    #   resp.association.configuration.mcpserver.tool_details #=> Array
    #   resp.association.configuration.mcpserver.tool_details[0].name #=> String
    #   resp.association.configuration.mcpserver.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.gitlab.project_id #=> String
    #   resp.association.configuration.gitlab.project_path #=> String
    #   resp.association.configuration.gitlab.instance_identifier #=> String
    #   resp.association.configuration.gitlab.runtime_role_arn #=> String
    #   resp.association.configuration.gitlab.release_management_association_id #=> String
    #   resp.association.configuration.azure.subscription_id #=> String
    #   resp.association.configuration.azuredevops.organization_name #=> String
    #   resp.association.configuration.azuredevops.project_id #=> String
    #   resp.association.configuration.azuredevops.project_name #=> String
    #   resp.association.configuration.mcpservergrafana.endpoint #=> String
    #   resp.association.configuration.mcpservergrafana.organization_id #=> String
    #   resp.association.configuration.mcpservergrafana.tools #=> Array
    #   resp.association.configuration.mcpservergrafana.tools[0] #=> String
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools #=> Array
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools[0].name #=> String
    #   resp.association.configuration.mcpservergrafana.enabled_elevated_tools[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.pagerduty.services #=> Array
    #   resp.association.configuration.pagerduty.services[0] #=> String
    #   resp.association.configuration.pagerduty.customer_email #=> String
    #   resp.association.configuration.mcpserversigv4.tools #=> Array
    #   resp.association.configuration.mcpserversigv4.tools[0] #=> String
    #   resp.association.configuration.mcpserversigv4.tool_details #=> Array
    #   resp.association.configuration.mcpserversigv4.tool_details[0].name #=> String
    #   resp.association.configuration.mcpserversigv4.tool_details[0].tool_classification #=> String, one of "READ_ONLY", "MUTATIVE", "DESTRUCTIVE"
    #   resp.association.configuration.msteams.team_id #=> String
    #   resp.association.configuration.msteams.team_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_oncall_target.channel_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_oncall_target.channel_id #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_sre_target.channel_name #=> String
    #   resp.association.configuration.msteams.transmission_target.ops_sre_target.channel_id #=> String
    #   resp.association.configuration.msteams.bidirectional.role_arn #=> String
    #   resp.association.configuration.msteams.bidirectional.enabled #=> Boolean
    #   resp.association.configuration.agentspace.target_agent_space_arn #=> String
    #   resp.association.configuration.agentspace.relationship_type #=> String, one of "lead", "member", "dependency", "consumer"
    #   resp.association.configuration.agentspace.target_agent_space_name #=> String
    #   resp.association.configuration.agentspace.target_agent_space_description #=> String
    #   resp.association.configuration.release_management.name #=> String
    #   resp.association.configuration.release_management.network_access.private_access.private_connection_name #=> String
    #   resp.association.configuration.release_management.network_access.private_access.runtime_role_arn #=> String
    #   resp.association.capabilities #=> Hash
    #   resp.association.capabilities["CapabilityType"].enabled #=> Boolean
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].events #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].events[0] #=> String, one of "PULL_REQUEST_READY_FOR_REVIEW", "PULL_REQUEST_DRAFT"
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns #=> Array
    #   resp.association.capabilities["CapabilityType"].trigger_filter_groups[0].target_branches.patterns[0] #=> String
    #   resp.association.notification_policy.delivery #=> String, one of "ENABLED", "DISABLED"
    #   resp.association.notification_policy.filter.priorities #=> Array
    #   resp.association.notification_policy.filter.priorities[0] #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.association.notification_policy.filter.source_association_ids #=> Array
    #   resp.association.notification_policy.filter.source_association_ids[0] #=> String
    #   resp.association.notification_policy.filter.excluded_triage_outcomes #=> Array
    #   resp.association.notification_policy.filter.excluded_triage_outcomes[0] #=> String, one of "LINKED", "SKIPPED"
    #   resp.webhook.webhook_url #=> String
    #   resp.webhook.webhook_id #=> String
    #   resp.webhook.webhook_type #=> String, one of "hmac", "apikey", "gitlab", "pagerduty"
    #   resp.webhook.webhook_secret #=> String
    #   resp.webhook.api_key #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateAssociation AWS API Documentation
    #
    # @overload update_association(params = {})
    # @param [Hash] params ({})
    def update_association(params = {}, options = {})
      req = build_request(:update_association, params)
      req.send_request(options)
    end

    # Update an existing backlog task.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the task
    #
    # @option params [required, String] :task_id
    #   The unique identifier of the task to update
    #
    # @option params [String] :task_status
    #   Updated task status
    #
    # @option params [String] :client_token
    #   Client-provided token for idempotent operations
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateBacklogTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateBacklogTaskResponse#task #task} => Types::Task
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_backlog_task({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     task_id: "ResourceId", # required
    #     task_status: "PENDING_TRIAGE", # accepts PENDING_TRIAGE, LINKED, PENDING_START, IN_PROGRESS, PENDING_CUSTOMER_APPROVAL, COMPLETED, FAILED, TIMED_OUT, CANCELED, SKIPPED, WAITING
    #     client_token: "UpdateBacklogTaskRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.task.agent_space_id #=> String
    #   resp.task.task_id #=> String
    #   resp.task.execution_id #=> String
    #   resp.task.title #=> String
    #   resp.task.description #=> String
    #   resp.task.reference.system #=> String
    #   resp.task.reference.title #=> String
    #   resp.task.reference.reference_id #=> String
    #   resp.task.reference.reference_url #=> String
    #   resp.task.reference.association_id #=> String
    #   resp.task.task_type #=> String, one of "INVESTIGATION", "EVALUATION", "RELEASE_READINESS_REVIEW", "RELEASE_TESTING", "CODE_CHANGE_RISK_ANALYSIS"
    #   resp.task.priority #=> String, one of "CRITICAL", "HIGH", "MEDIUM", "LOW", "MINIMAL"
    #   resp.task.status #=> String, one of "PENDING_TRIAGE", "LINKED", "PENDING_START", "IN_PROGRESS", "PENDING_CUSTOMER_APPROVAL", "COMPLETED", "FAILED", "TIMED_OUT", "CANCELED", "SKIPPED", "WAITING"
    #   resp.task.created_at #=> Time
    #   resp.task.updated_at #=> Time
    #   resp.task.version #=> Integer
    #   resp.task.primary_task_id #=> String
    #   resp.task.status_reason #=> String
    #   resp.task.has_linked_tasks #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateBacklogTask AWS API Documentation
    #
    # @overload update_backlog_task(params = {})
    # @param [Hash] params ({})
    def update_backlog_task(params = {}, options = {})
      req = build_request(:update_backlog_task, params)
      req.send_request(options)
    end

    # Updates a chat execution. You can use this operation to change the
    # chat execution's summary or to archive or unarchive it.
    #
    # Archiving a chat execution hides it from the default chat list.
    # Unarchiving a chat execution restores it to the default chat list.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the agent space that contains the chat
    #   execution to update.
    #
    # @option params [required, String] :execution_id
    #   The unique identifier of the chat execution to update.
    #
    # @option params [String] :summary
    #   The new summary to set for the chat execution.
    #
    # @option params [String] :archive_status
    #   The archive status to set for the chat execution. Use this parameter
    #   to archive the chat execution, hiding it from the default chat list,
    #   or to unarchive it, restoring it to the default chat list.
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
    # @return [Types::UpdateChatResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateChatResponse#execution_id #execution_id} => String
    #   * {Types::UpdateChatResponse#summary #summary} => String
    #   * {Types::UpdateChatResponse#updated_at #updated_at} => Time
    #   * {Types::UpdateChatResponse#archive_status #archive_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_chat({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     execution_id: "ResourceId", # required
    #     summary: "UpdateChatRequestSummaryString",
    #     archive_status: "ACTIVE", # accepts ACTIVE, ARCHIVED
    #     client_token: "UpdateChatRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.execution_id #=> String
    #   resp.summary #=> String
    #   resp.updated_at #=> Time
    #   resp.archive_status #=> String, one of "ACTIVE", "ARCHIVED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateChat AWS API Documentation
    #
    # @overload update_chat(params = {})
    # @param [Hash] params ({})
    def update_chat(params = {}, options = {})
      req = build_request(:update_chat, params)
      req.send_request(options)
    end

    # Update an existing goal
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the goal
    #
    # @option params [required, String] :goal_id
    #   The unique identifier of the goal to update
    #
    # @option params [Types::GoalScheduleInput] :evaluation_schedule
    #   Update goal schedule state
    #
    # @option params [String] :client_token
    #   Client-provided token for idempotent operations
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateGoalResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateGoalResponse#goal #goal} => Types::Goal
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_goal({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     goal_id: "String", # required
    #     evaluation_schedule: {
    #       state: "ENABLED", # required, accepts ENABLED, DISABLED
    #     },
    #     client_token: "UpdateGoalRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.goal.agent_space_arn #=> String
    #   resp.goal.goal_id #=> String
    #   resp.goal.title #=> String
    #   resp.goal.content.description #=> String
    #   resp.goal.content.objectives #=> String
    #   resp.goal.status #=> String, one of "ACTIVE", "PAUSED", "COMPLETE"
    #   resp.goal.goal_type #=> String, one of "CUSTOMER_DEFINED", "ONCALL_REPORT"
    #   resp.goal.created_at #=> Time
    #   resp.goal.updated_at #=> Time
    #   resp.goal.last_evaluated_at #=> Time
    #   resp.goal.last_task_id #=> String
    #   resp.goal.last_successful_task_id #=> String
    #   resp.goal.version #=> Integer
    #   resp.goal.evaluation_schedule.state #=> String, one of "ENABLED", "DISABLED"
    #   resp.goal.evaluation_schedule.expression #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateGoal AWS API Documentation
    #
    # @overload update_goal(params = {})
    # @param [Hash] params ({})
    def update_goal(params = {}, options = {})
      req = build_request(:update_goal, params)
      req.send_request(options)
    end

    # Update the external Identity Provider configuration for the Operator
    # App
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @option params [String] :idp_client_secret
    #   The OIDC client secret for the IdP application
    #
    # @return [Types::UpdateOperatorAppIdpConfigOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateOperatorAppIdpConfigOutput#agent_space_id #agent_space_id} => String
    #   * {Types::UpdateOperatorAppIdpConfigOutput#idp #idp} => Types::IdpAuthConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_operator_app_idp_config({
    #     agent_space_id: "AgentSpaceId", # required
    #     idp_client_secret: "IdpClientSecret",
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_space_id #=> String
    #   resp.idp.issuer_url #=> String
    #   resp.idp.client_id #=> String
    #   resp.idp.operator_app_role_arn #=> String
    #   resp.idp.provider #=> String
    #   resp.idp.created_at #=> Time
    #   resp.idp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateOperatorAppIdpConfig AWS API Documentation
    #
    # @overload update_operator_app_idp_config(params = {})
    # @param [Hash] params ({})
    def update_operator_app_idp_config(params = {}, options = {})
      req = build_request(:update_operator_app_idp_config, params)
      req.send_request(options)
    end

    # Updates the certificate associated with a Private Connection.
    #
    # @option params [required, String] :name
    #   The name of the Private Connection.
    #
    # @option params [required, String] :certificate
    #   The new certificate for the Private Connection.
    #
    # @return [Types::UpdatePrivateConnectionCertificateOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdatePrivateConnectionCertificateOutput#name #name} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#type #type} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#resource_gateway_id #resource_gateway_id} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#host_address #host_address} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#vpc_id #vpc_id} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#resource_configuration_id #resource_configuration_id} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#status #status} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#certificate_expiry_time #certificate_expiry_time} => Time
    #   * {Types::UpdatePrivateConnectionCertificateOutput#dns_resolution #dns_resolution} => String
    #   * {Types::UpdatePrivateConnectionCertificateOutput#failure_message #failure_message} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_private_connection_certificate({
    #     name: "PrivateConnectionName", # required
    #     certificate: "CertificateString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.name #=> String
    #   resp.type #=> String, one of "SELF_MANAGED", "SERVICE_MANAGED"
    #   resp.resource_gateway_id #=> String
    #   resp.host_address #=> String
    #   resp.vpc_id #=> String
    #   resp.resource_configuration_id #=> String
    #   resp.status #=> String, one of "ACTIVE", "CREATE_IN_PROGRESS", "CREATE_FAILED", "DELETE_IN_PROGRESS", "DELETE_FAILED"
    #   resp.certificate_expiry_time #=> Time
    #   resp.dns_resolution #=> String, one of "PUBLIC", "IN_VPC"
    #   resp.failure_message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdatePrivateConnectionCertificate AWS API Documentation
    #
    # @overload update_private_connection_certificate(params = {})
    # @param [Hash] params ({})
    def update_private_connection_certificate(params = {}, options = {})
      req = build_request(:update_private_connection_certificate, params)
      req.send_request(options)
    end

    # Updates an existing recommendation with new content, status, or
    # metadata
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the
    #   recommendation
    #
    # @option params [required, String] :recommendation_id
    #   The unique identifier for the recommendation to update
    #
    # @option params [String] :status
    #   Current status of the recommendation
    #
    # @option params [String] :additional_context
    #   Additional context for recommendation
    #
    # @option params [String] :client_token
    #   A unique token that ensures idempotency of the request
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateRecommendationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateRecommendationResponse#recommendation #recommendation} => Types::Recommendation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_recommendation({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     recommendation_id: "ResourceId", # required
    #     status: "PROPOSED", # accepts PROPOSED, ACCEPTED, REJECTED, CLOSED, COMPLETED, UPDATE_IN_PROGRESS
    #     additional_context: "String",
    #     client_token: "UpdateRecommendationRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.recommendation.agent_space_arn #=> String
    #   resp.recommendation.recommendation_id #=> String
    #   resp.recommendation.task_id #=> String
    #   resp.recommendation.goal_id #=> String
    #   resp.recommendation.title #=> String
    #   resp.recommendation.content.summary #=> String
    #   resp.recommendation.content.spec #=> String
    #   resp.recommendation.status #=> String, one of "PROPOSED", "ACCEPTED", "REJECTED", "CLOSED", "COMPLETED", "UPDATE_IN_PROGRESS"
    #   resp.recommendation.priority #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.recommendation.goal_version #=> Integer
    #   resp.recommendation.additional_context #=> String
    #   resp.recommendation.rank_position #=> Integer
    #   resp.recommendation.ranked_at #=> Time
    #   resp.recommendation.created_at #=> Time
    #   resp.recommendation.updated_at #=> Time
    #   resp.recommendation.version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateRecommendation AWS API Documentation
    #
    # @overload update_recommendation(params = {})
    # @param [Hash] params ({})
    def update_recommendation(params = {}, options = {})
      req = build_request(:update_recommendation, params)
      req.send_request(options)
    end

    # Updates the status of an existing Trigger
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier for the agent space containing the Trigger
    #
    # @option params [required, String] :trigger_id
    #   The unique identifier of the Trigger to update
    #
    # @option params [String] :status
    #   The new status for the Trigger
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier used for idempotent Trigger update
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateTriggerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateTriggerResponse#trigger #trigger} => Types::Trigger
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_trigger({
    #     agent_space_id: "AgentSpaceIdentifier", # required
    #     trigger_id: "ResourceId", # required
    #     status: "TriggerStatus",
    #     client_token: "UpdateTriggerRequestClientTokenString",
    #   })
    #
    # @example Response structure
    #
    #   resp.trigger.trigger_id #=> String
    #   resp.trigger.agent_space_id #=> String
    #   resp.trigger.type #=> String
    #   resp.trigger.condition.schedule.expression #=> String
    #   resp.trigger.condition.schedule.spec.cron.expression #=> String
    #   resp.trigger.condition.schedule.spec.time_range.start_after #=> String
    #   resp.trigger.condition.schedule.spec.time_range.start_before #=> String
    #   resp.trigger.condition.schedule.spec.time_range.recurrence.weekly.day_of_week #=> String, one of "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"
    #   resp.trigger.condition.schedule.spec.time_range.recurrence.monthly.day_of_month #=> Integer
    #   resp.trigger.status #=> String
    #   resp.trigger.created_at #=> Time
    #   resp.trigger.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/UpdateTrigger AWS API Documentation
    #
    # @overload update_trigger(params = {})
    # @param [Hash] params ({})
    def update_trigger(params = {}, options = {})
      req = build_request(:update_trigger, params)
      req.send_request(options)
    end

    # Validates an aws association and set status and returns a 204 No
    # Content response on success.
    #
    # @option params [required, String] :agent_space_id
    #   The unique identifier of the AgentSpace
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.validate_aws_associations({
    #     agent_space_id: "AgentSpaceId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/devops-agent-2026-01-01/ValidateAwsAssociations AWS API Documentation
    #
    # @overload validate_aws_associations(params = {})
    # @param [Hash] params ({})
    def validate_aws_associations(params = {}, options = {})
      req = build_request(:validate_aws_associations, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::DevOpsAgent')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-devopsagent'
      context[:gem_version] = '1.37.0'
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
