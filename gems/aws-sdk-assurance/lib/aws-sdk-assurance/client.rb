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
require 'aws-sdk-core/plugins/protocols/rpc_v2'
require 'aws-sdk-core/plugins/event_stream_configuration'

module Aws::Assurance
  # An API client for Assurance.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::Assurance::Client.new(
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

    @identifier = :assurance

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
    add_plugin(Aws::Plugins::Protocols::RpcV2)
    add_plugin(Aws::Plugins::EventStreamConfiguration)
    add_plugin(Aws::Assurance::Plugins::Endpoints)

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
    #   @option options [Aws::Assurance::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::Assurance::EndpointParameters`.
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

    # Accepts a pending invitation to connect your account to an
    # environment. To use this operation, you must have permission to call
    # `iam:CreateServiceLinkedRole`.
    #
    # The invitation becomes ACTIVE when AWS Assurance can assume its
    # service-linked role in your account. If AWS Assurance can't create or
    # assume the role, the request fails and the invitation stays PENDING.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment that sent the invitation. At most one
    #   active or pending invitation exists for a given account and
    #   environment at a time.
    #
    # @return [Types::AcceptInvitationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptInvitationOutput#status #status} => String
    #
    #
    # @example Example: Accept an invitation
    #
    #   # Accepts the invitation to connect the payments team's member account to the governance environment with the AWS
    #   # Assurance service-linked role.
    #
    #   resp = client.accept_invitation({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     status: "ACTIVE", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_invitation({
    #     environment_arn: "EnvironmentArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "PENDING", "ACTIVE", "REJECTED", "REVOKED", "EXPIRED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AcceptInvitation AWS API Documentation
    #
    # @overload accept_invitation(params = {})
    # @param [Hash] params ({})
    def accept_invitation(params = {}, options = {})
      req = build_request(:accept_invitation, params)
      req.send_request(options)
    end

    # Assigns a permission set to a principal with optional scopes.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :principal_type
    #   The type of principal the permission set is assigned to.
    #
    # @option params [required, String] :principal_id
    #   The unique identifier of the principal the permission set is assigned
    #   to.
    #
    # @option params [required, String] :permission_set_id
    #   The identifier of the permission set.
    #
    # @option params [Array<Types::AssignmentScope>] :scopes
    #   The scopes the assignment applies to.
    #
    # @return [Types::AssignPermissionSetOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssignPermissionSetOutput#assignment_ids #assignment_ids} => Array&lt;String&gt;
    #
    #
    # @example Example: Assign a permission set
    #
    #   # Assigns the payments auditor permission set to an auditor's IAM Identity Center user, scoped to the payments-prod
    #   # project.
    #
    #   resp = client.assign_permission_set({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #     principal_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE12345", 
    #     principal_type: "USER", 
    #     scopes: [
    #       {
    #         type: "PROJECT", 
    #         id: "payments-prod", 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assignment_ids: [
    #       "a1b2c3d4-5678-90ab-cdef-EXAMPLE99999", 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.assign_permission_set({
    #     environment_arn: "EnvironmentArn", # required
    #     principal_type: "USER", # required, accepts USER, GROUP
    #     principal_id: "PrincipalId", # required
    #     permission_set_id: "PermissionSetId", # required
    #     scopes: [
    #       {
    #         type: "ENVIRONMENT", # required, accepts ENVIRONMENT, PROJECT
    #         id: "ScopeId", # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.assignment_ids #=> Array
    #   resp.assignment_ids[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssignPermissionSet AWS API Documentation
    #
    # @overload assign_permission_set(params = {})
    # @param [Hash] params ({})
    def assign_permission_set(params = {}, options = {})
      req = build_request(:assign_permission_set, params)
      req.send_request(options)
    end

    # Retrieves multiple comments in a single request. Use it instead of
    # calling `GetComment` for each comment. If the operation can't return
    # a comment, it lists the comment in `errors` and still succeeds.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, Array<Types::CommentKey>] :keys
    #   The comments to retrieve, 1 to 100 per request. Keys must be unique
    #   within a request.
    #
    # @return [Types::BatchGetCommentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetCommentOutput#comments #comments} => Array&lt;Types::Comment&gt;
    #   * {Types::BatchGetCommentOutput#errors #errors} => Array&lt;Types::BatchGetCommentError&gt;
    #
    #
    # @example Example: Batch get comments on a control
    #
    #   # Retrieves several comments on a control in one request during the PCI DSS review.
    #
    #   resp = client.batch_get_comment({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     keys: [
    #       {
    #         comment_id: "1773484200000", 
    #         control_id: "8.2.1", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #       }, 
    #     ], 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     errors: [
    #     ], 
    #     comments: [
    #       {
    #         added_by: "arn:aws:iam::111122223333:role/AssuranceAuditor", 
    #         comment_id: "1773484200000", 
    #         content: "Evidence attached; the Q1 cardholder data environment scan is complete.", 
    #         control_id: "8.2.1", 
    #         created_at: Time.parse("2026-03-14T10:30:00Z"), 
    #         environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         project: "payments-prod", 
    #         task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #         updated_at: Time.parse("2026-03-14T11:15:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_comment({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     keys: [ # required
    #       {
    #         framework: "FrameworkName", # required
    #         framework_version: "FrameworkVersion", # required
    #         control_id: "ControlID", # required
    #         comment_id: "CommentId", # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.comments #=> Array
    #   resp.comments[0].environment #=> String
    #   resp.comments[0].project #=> String
    #   resp.comments[0].framework #=> String
    #   resp.comments[0].framework_version #=> String
    #   resp.comments[0].control_id #=> String
    #   resp.comments[0].task_id #=> String
    #   resp.comments[0].comment_id #=> String
    #   resp.comments[0].content #=> String
    #   resp.comments[0].added_by #=> String
    #   resp.comments[0].created_at #=> Time
    #   resp.comments[0].updated_at #=> Time
    #   resp.errors #=> Array
    #   resp.errors[0].key.framework #=> String
    #   resp.errors[0].key.framework_version #=> String
    #   resp.errors[0].key.control_id #=> String
    #   resp.errors[0].key.comment_id #=> String
    #   resp.errors[0].code #=> String
    #   resp.errors[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetComment AWS API Documentation
    #
    # @overload batch_get_comment(params = {})
    # @param [Hash] params ({})
    def batch_get_comment(params = {}, options = {})
      req = build_request(:batch_get_comment, params)
      req.send_request(options)
    end

    # Retrieves multiple controls in a single request. Use it instead of
    # calling `GetControl` for each control. If the operation can't return
    # a control, it lists the control in `errors` and still succeeds.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, Array<Types::ControlKey>] :keys
    #   The controls to retrieve, 1 to 100 per request. Keys must be unique
    #   within a request.
    #
    # @return [Types::BatchGetControlOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetControlOutput#controls #controls} => Array&lt;Types::Control&gt;
    #   * {Types::BatchGetControlOutput#errors #errors} => Array&lt;Types::BatchGetControlError&gt;
    #
    #
    # @example Example: Batch get controls
    #
    #   # Retrieves several PCI DSS controls in one request while scoping the payments-prod assessment, with any control that
    #   # could not be returned reported per item.
    #
    #   resp = client.batch_get_control({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     keys: [
    #       {
    #         control_id: "8.2.1", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #       }, 
    #       {
    #         control_id: "99.1.1", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     errors: [
    #       {
    #         key: {
    #           control_id: "99.1.1", 
    #           framework: "AWS:PCI-DSS", 
    #           framework_version: "4", 
    #         }, 
    #         code: "NOT_FOUND", 
    #         message: "No control was found for the requested key in this framework version.", 
    #       }, 
    #     ], 
    #     controls: [
    #       {
    #         type: "MANAGED", 
    #         control_id: "8.2.1", 
    #         control_intents: [
    #           "identityAuthenticationConfiguration", 
    #         ], 
    #         description: "All users are assigned a unique ID before access to system components or cardholder data is allowed. Applicability Notes This requirement is not intended to apply to user accounts within point-of-sale terminals that have access to only one card number at a time to facilitate a single transaction (such as IDs used by cashiers on point-of-sale terminals).\n\nPurpose:\nThe ability to trace actions performed on a computer system to an individual establishes accountability and traceability and is fundamental to establishing effective access controls. By ensuring each user is uniquely identified, instead of using one ID for several employees, an organization can maintain individual responsibility for actions and an effective record in the audit log per employee. In addition, this will assist with issue resolution and containment when misuse or malicious intent occurs.", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         group_id: "8.", 
    #         requirements: [
    #           {
    #             description: "Each user with access to system components or cardholder data is assigned a unique ID that is not shared with any other user. (This does not apply to user accounts within point-of-sale terminals that have access to only one card number at a time to facilitate a single transaction.)", 
    #             id: "8.2.1-R1", 
    #           }, 
    #           {
    #             description: "A unique user ID is assigned to each user before that user is permitted access to system components or cardholder data.", 
    #             id: "8.2.1-R2", 
    #           }, 
    #         ], 
    #         status: "ACTIVE", 
    #         title: "User identification and related accounts for users and administrators are strictly managed throughout an accounts lifecycle.", 
    #         workflow_type: "automated-scan", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_control({
    #     environment_arn: "EnvironmentArn", # required
    #     keys: [ # required
    #       {
    #         framework: "FrameworkName", # required
    #         framework_version: "FrameworkVersion", # required
    #         control_id: "ControlID", # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.controls #=> Array
    #   resp.controls[0].type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.controls[0].framework #=> String
    #   resp.controls[0].control_id #=> String
    #   resp.controls[0].framework_version #=> String
    #   resp.controls[0].group_id #=> String
    #   resp.controls[0].title #=> String
    #   resp.controls[0].description #=> String
    #   resp.controls[0].requirements #=> Array
    #   resp.controls[0].requirements[0].id #=> String
    #   resp.controls[0].requirements[0].description #=> String
    #   resp.controls[0].control_intents #=> Array
    #   resp.controls[0].control_intents[0] #=> String
    #   resp.controls[0].workflow_type #=> String, one of "automated-scan", "document", "hybrid"
    #   resp.controls[0].status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.controls[0].created_at #=> Time
    #   resp.controls[0].updated_at #=> Time
    #   resp.errors #=> Array
    #   resp.errors[0].key.framework #=> String
    #   resp.errors[0].key.framework_version #=> String
    #   resp.errors[0].key.control_id #=> String
    #   resp.errors[0].code #=> String
    #   resp.errors[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetControl AWS API Documentation
    #
    # @overload batch_get_control(params = {})
    # @param [Hash] params ({})
    def batch_get_control(params = {}, options = {})
      req = build_request(:batch_get_control, params)
      req.send_request(options)
    end

    # Retrieves multiple tasks in a single request. Use it instead of
    # calling `GetTask` for each task. If the operation can't return a
    # task, it lists the task in `errors` and still succeeds.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, Array<Types::TaskKey>] :keys
    #   The tasks to retrieve, 1 to 100 per request. Keys must be unique
    #   within a request.
    #
    # @return [Types::BatchGetTaskOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::BatchGetTaskOutput#tasks #tasks} => Array&lt;Types::Task&gt;
    #   * {Types::BatchGetTaskOutput#errors #errors} => Array&lt;Types::BatchGetTaskError&gt;
    #
    #
    # @example Example: Get multiple tasks
    #
    #   # Retrieves several payments-prod PCI-DSS remediation tasks in one request instead of calling GetTask for each.
    #
    #   resp = client.batch_get_task({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     keys: [
    #       {
    #         control_id: "8.2.1", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #       }, 
    #       {
    #         control_id: "8.2.1", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #       }, 
    #     ], 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     errors: [
    #     ], 
    #     tasks: [
    #       {
    #         control_id: "8.2.1", 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         created_by: "Assurance", 
    #         description: "Replace the shared payments-prod database account with per-user IDs so every user is assigned a unique ID before access is granted.", 
    #         due_at: Time.parse("2026-03-21T09:30:00Z"), 
    #         environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         priority: "HIGH", 
    #         project: "payments-prod", 
    #         status: "COMPLETED", 
    #         task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #         title: "Assign unique user IDs for payments-prod database access", 
    #         updated_at: Time.parse("2026-03-15T14:45:00Z"), 
    #       }, 
    #       {
    #         control_id: "8.2.1", 
    #         created_at: Time.parse("2026-03-14T09:35:00Z"), 
    #         created_by: "Assurance", 
    #         description: "Document the payments-prod unique user ID standard so the PCI-DSS control has supporting evidence.", 
    #         due_at: Time.parse("2026-03-28T09:30:00Z"), 
    #         environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         priority: "MEDIUM", 
    #         project: "payments-prod", 
    #         status: "OPEN", 
    #         task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #         title: "Document the payments-prod unique user ID standard for PCI-DSS 8.2.1", 
    #         updated_at: Time.parse("2026-03-14T09:35:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.batch_get_task({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     keys: [ # required
    #       {
    #         framework: "FrameworkName", # required
    #         framework_version: "FrameworkVersion", # required
    #         control_id: "ControlID", # required
    #         task_id: "TaskId", # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.tasks #=> Array
    #   resp.tasks[0].environment #=> String
    #   resp.tasks[0].project #=> String
    #   resp.tasks[0].framework #=> String
    #   resp.tasks[0].framework_version #=> String
    #   resp.tasks[0].control_id #=> String
    #   resp.tasks[0].task_id #=> String
    #   resp.tasks[0].title #=> String
    #   resp.tasks[0].description #=> String
    #   resp.tasks[0].status #=> String, one of "OPEN", "PENDING", "COMPLETED", "CANCELLED"
    #   resp.tasks[0].created_by #=> String
    #   resp.tasks[0].due_at #=> Time
    #   resp.tasks[0].priority #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.tasks[0].created_at #=> Time
    #   resp.tasks[0].updated_at #=> Time
    #   resp.errors #=> Array
    #   resp.errors[0].key.framework #=> String
    #   resp.errors[0].key.framework_version #=> String
    #   resp.errors[0].key.control_id #=> String
    #   resp.errors[0].key.task_id #=> String
    #   resp.errors[0].code #=> String
    #   resp.errors[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetTask AWS API Documentation
    #
    # @overload batch_get_task(params = {})
    # @param [Hash] params ({})
    def batch_get_task(params = {}, options = {})
      req = build_request(:batch_get_task, params)
      req.send_request(options)
    end

    # Starts a streaming chat turn with the AWS Assurance agent. Returns an
    # event stream of chat events, including chunks, tool calls, and errors.
    #
    # @option params [required, String] :message
    #   The chat message to send to the AWS Assurance agent.
    #
    # @option params [String] :session_id
    #   The session to continue. Pass the `sessionId` returned by a previous
    #   `Chat` call to continue that session. If you omit it, AWS Assurance
    #   starts a new session. If the session doesn't exist or has expired,
    #   the operation returns `ResourceNotFoundException`. If the format
    #   isn't valid, the operation returns `ValidationException`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Integer] :expected_sequence_number
    #   The sequence number of the last message you received. If the service
    #   detects a more recent sequence number, the request fails with
    #   `ConflictException`, indicating a concurrent update.
    #
    # @return [Types::ChatOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ChatOutput#event_stream #event_stream} => Types::ChatEventStream
    #   * {Types::ChatOutput#session_id #session_id} => String
    #   * {Types::ChatOutput#sequence_number #sequence_number} => Integer
    #
    # @example EventStream Operation Example
    #
    #   # You can process the event once it arrives immediately, or wait until the
    #   # full response is complete and iterate through the eventstream enumerator.
    #
    #   # To interact with event immediately, you need to register chat
    #   # with callbacks. Callbacks can be registered for specific events or for all
    #   # events, including error events.
    #
    #   # Callbacks can be passed into the `:event_stream_handler` option or within a
    #   # block statement attached to the #chat call directly. Hybrid
    #   # pattern of both is also supported.
    #
    #   # `:event_stream_handler` option takes in either a Proc object or
    #   # Aws::Assurance::EventStreams::ChatEventStream object.
    #
    #   # Usage pattern a): Callbacks with a block attached to #chat
    #   # Example for registering callbacks for all event types and an error event
    #   client.chat(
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
    #   # Usage pattern b): Pass in `:event_stream_handler` for #chat
    #   #  1) Create a Aws::Assurance::EventStreams::ChatEventStream object
    #   #  Example for registering callbacks with specific events
    #
    #   handler = Aws::Assurance::EventStreams::ChatEventStream.new
    #   handler.on_chunk_event do |event|
    #     event # => Aws::Assurance::Types::chunk
    #   end
    #   handler.on_tool_call_event do |event|
    #     event # => Aws::Assurance::Types::toolCall
    #   end
    #   handler.on_response_event do |event|
    #     event # => Aws::Assurance::Types::response
    #   end
    #   handler.on_chat_error_event do |event|
    #     event # => Aws::Assurance::Types::chatError
    #   end
    #
    #   client.chat(
    #     # params inputs
    #     event_stream_handler: handler
    #   )
    #
    #   #  2) Use a Ruby Proc object
    #   #  Example for registering callbacks with specific events
    #   handler = Proc.new do |stream|
    #     stream.on_chunk_event do |event|
    #       event # => Aws::Assurance::Types::chunk
    #     end
    #     stream.on_tool_call_event do |event|
    #       event # => Aws::Assurance::Types::toolCall
    #     end
    #     stream.on_response_event do |event|
    #       event # => Aws::Assurance::Types::response
    #     end
    #     stream.on_chat_error_event do |event|
    #       event # => Aws::Assurance::Types::chatError
    #     end
    #   end
    #
    #   client.chat(
    #     # params inputs
    #     event_stream_handler: handler
    #   )
    #
    #   #  Usage pattern c): Hybrid pattern of a) and b)
    #   handler = Aws::Assurance::EventStreams::ChatEventStream.new
    #   handler.on_chunk_event do |event|
    #     event # => Aws::Assurance::Types::chunk
    #   end
    #   handler.on_tool_call_event do |event|
    #     event # => Aws::Assurance::Types::toolCall
    #   end
    #   handler.on_response_event do |event|
    #     event # => Aws::Assurance::Types::response
    #   end
    #   handler.on_chat_error_event do |event|
    #     event # => Aws::Assurance::Types::chatError
    #   end
    #
    #   client.chat(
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
    #   resp.event_stream # => Enumerator
    #   # For parameter input example, please refer to following request syntax.
    #
    #
    # @example Example: Continue a chat session
    #
    #   # Sends a follow-up question to the AWS Assurance agent to review the open controls in a PCI-DSS assessment.
    #
    #   resp = client.chat({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     expected_sequence_number: 2, 
    #     message: "Summarize the open controls in my PCI-DSS assessment.", 
    #     session_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     event_stream: {
    #       chunk: {
    #         message: "Your payments-prod assessment has 3 open controls awaiting evidence.", 
    #       }, 
    #     }, 
    #     sequence_number: 3, 
    #     session_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.chat({
    #     message: "ChatInputContent", # required
    #     session_id: "ChatSessionId",
    #     environment_arn: "EnvironmentArn", # required
    #     expected_sequence_number: 1,
    #   })
    #
    # @example Response structure
    #
    #   # All events are available at resp.event_stream:
    #   resp.event_stream #=> Enumerator
    #   resp.event_stream.event_types #=> [:chunk, :tool_call, :response, :chat_error]
    #
    #   # For :chunk event available at #on_chunk_event callback and response eventstream enumerator:
    #   event.message #=> String
    #
    #   # For :tool_call event available at #on_tool_call_event callback and response eventstream enumerator:
    #   event.message #=> String
    #   event.event_description #=> String
    #
    #   # For :response event available at #on_response_event callback and response eventstream enumerator:
    #    #=> EmptyStruct
    #   # For :chat_error event available at #on_chat_error_event callback and response eventstream enumerator:
    #   event.message #=> String
    #
    #   resp.session_id #=> String
    #   resp.sequence_number #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Chat AWS API Documentation
    #
    # @overload chat(params = {})
    # @param [Hash] params ({})
    def chat(params = {}, options = {})
      params = params.dup
      event_stream_handler = case handler = params.delete(:event_stream_handler)
        when EventStreams::ChatEventStream then handler
        when Proc then EventStreams::ChatEventStream.new.tap(&handler)
        when nil then EventStreams::ChatEventStream.new
        else
          msg = "expected :event_stream_handler to be a block or "\
                "instance of Aws::Assurance::EventStreams::ChatEventStream"\
                ", got `#{handler.inspect}` instead"
          raise ArgumentError, msg
        end

      yield(event_stream_handler) if block_given?

      req = build_request(:chat, params)

      req.context[:event_stream_handler] = event_stream_handler
      req.handlers.add(Aws::Binary::DecodeHandler, priority: 95)

      req.send_request(options)
    end

    # Adds a new comment to a specific control.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [String] :task_id
    #   The identifier of the task to scope the comment to. Optional.
    #
    # @option params [String] :content
    #   The free-text content of the comment.
    #
    # @return [Types::CreateCommentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCommentOutput#comment_id #comment_id} => String
    #
    #
    # @example Example: Add a comment to a control
    #
    #   # Adds a reviewer note to a control in the payments-prod project's PCI DSS assessment.
    #
    #   resp = client.create_comment({
    #     content: "Attach the Q1 cardholder data environment scan as evidence for this control.", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #     task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     comment_id: "1773484200000", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_comment({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     task_id: "TaskId",
    #     content: "CommentContent",
    #   })
    #
    # @example Response structure
    #
    #   resp.comment_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateComment AWS API Documentation
    #
    # @overload create_comment(params = {})
    # @param [Hash] params ({})
    def create_comment(params = {}, options = {})
      req = build_request(:create_comment, params)
      req.send_request(options)
    end

    # Creates a leaf control, which is a control with no child controls, in
    # a custom framework.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :parent_control_id
    #   The identifier of the parent control group.
    #
    # @option params [required, String] :title
    #   The display name for the control.
    #
    # @option params [String] :description
    #   A description of the control.
    #
    # @option params [Array<Types::Requirement>] :requirements
    #   The individual checks an assessment scores for this control. Assign
    #   each one an `id` that findings, assessment results, and remediation
    #   tasks reference.
    #
    # @option params [Integer] :display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #
    # @option params [Array<String>] :control_intents
    #   The technical control intents that classify how an assessment
    #   evaluates this leaf control. Supplying at least one intent makes the
    #   control eligible for automated scanning. Leaf controls only.
    #
    # @option params [String] :workflow_type
    #   The optional evaluation workflow type. When omitted and controlIntents
    #   are present, the service defaults this to automated-scan. Leaf
    #   controls only.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Create a control
    #
    #   # Creates a leaf control in the payments team's custom framework while it is still a draft, with a requirement the
    #   # payments-prod assessment will score.
    #
    #   resp = client.create_control({
    #     control_id: "PAY-1.1", 
    #     control_intents: [
    #       "storageEncryptionConfiguration", 
    #     ], 
    #     description: "Requires that stored cardholder data is encrypted with a customer-managed key.", 
    #     display_order: 1, 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #     parent_control_id: "PAY-1", 
    #     requirements: [
    #       {
    #         description: "Confirm that storage holding cardholder data has encryption enabled.", 
    #         id: "PAY-1.1-R1", 
    #       }, 
    #     ], 
    #     title: "Encrypt cardholder data at rest", 
    #     workflow_type: "automated-scan", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_control({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     parent_control_id: "ControlID", # required
    #     title: "ControlTitle", # required
    #     description: "ControlDescription",
    #     requirements: [
    #       {
    #         id: "RequirementId", # required
    #         description: "RequirementDescription", # required
    #       },
    #     ],
    #     display_order: 1,
    #     control_intents: ["ControlIntent"],
    #     workflow_type: "automated-scan", # accepts automated-scan, document, hybrid
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateControl AWS API Documentation
    #
    # @overload create_control(params = {})
    # @param [Hash] params ({})
    def create_control(params = {}, options = {})
      req = build_request(:create_control, params)
      req.send_request(options)
    end

    # Creates a control group within a custom framework.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control group ID (for example, "A.1").
    #
    # @option params [required, String] :title
    #   The display name for the control group.
    #
    # @option params [String] :description
    #   A description of the control group.
    #
    # @option params [Integer] :display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Create a control group
    #
    #   # Creates a control group in the payments team's custom framework while it is still a draft, to organize the controls it
    #   # will track for payments-prod alongside PCI DSS.
    #
    #   resp = client.create_control_group({
    #     control_id: "PAY-1", 
    #     description: "Custom controls the payments team tracks for cardholder data handling.", 
    #     display_order: 1, 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #     title: "Payments data protection", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_control_group({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     title: "ControlTitle", # required
    #     description: "ControlDescription",
    #     display_order: 1,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateControlGroup AWS API Documentation
    #
    # @overload create_control_group(params = {})
    # @param [Hash] params ({})
    def create_control_group(params = {}, options = {})
      req = build_request(:create_control_group, params)
      req.send_request(options)
    end

    # Creates a new governance environment with the specified name and
    # service role. If you provide `identityStore`, AWS Assurance creates an
    # IAM Identity Center managed application for the environment.
    #
    # @option params [required, String] :environment_name
    #   The name of the environment.
    #
    # @option params [String] :description
    #   A description of the environment.
    #
    # @option params [String] :domain_prefix
    #   The optional custom domain prefix for the environment portal URL. The
    #   prefix must be unique within the AWS Region. If you don't specify a
    #   prefix, AWS Assurance uses the environment ID. You can't change the
    #   prefix after you create the environment.
    #
    # @option params [String] :operator_role
    #   The AWS Identity and Access Management (IAM) role that AWS Assurance
    #   assumes to issue temporary credentials to operators who use your
    #   application. You must specify this role to support operator sessions.
    #   The role's trust policy must allow the AWS Assurance service
    #   principal to call `sts:AssumeRole`.
    #
    # @option params [Types::IdentityStoreConfig] :identity_store
    #   The identity store configuration.
    #
    # @option params [String] :kms_key_arn
    #   The ARN of an optional AWS KMS key that encrypts evidence. The AWS
    #   Assurance service role must have `kms:Decrypt` and
    #   `kms:GenerateDataKey` permissions on this key.
    #
    # @option params [Array<String>] :regions
    #   The AWS Regions to evaluate across. When empty or omitted, the
    #   environment evaluates all generally available Regions in the
    #   partition. Applies to all accounts in scope.
    #
    # @option params [String] :environment_scope
    #   The set of AWS accounts that the new environment evaluates. If you
    #   omit the scope, AWS Assurance uses `SINGLE_ACCOUNT`. Valid values:
    #
    #   * `ORGANIZATION` – Evaluates the member accounts in your organization
    #     in AWS Organizations. Call this operation from the management
    #     account or a delegated administrator account, with trusted access
    #     for AWS Assurance turned on.
    #
    #   * `SINGLE_ACCOUNT` – Evaluates only the account where you create the
    #     environment.
    #
    # @option params [Array<String>] :organizational_unit_ids
    #   The organizational units to scope the organization environment's
    #   evaluation to. Only valid when the environment scope is ORGANIZATION.
    #   When omitted, the entire organization is in scope. Must contain at
    #   least one OU when provided. Accounts in nested OUs under a listed OU
    #   are included.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags attached to the resource, as key-value pairs.
    #
    # @return [Types::CreateEnvironmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateEnvironmentOutput#environment_arn #environment_arn} => String
    #
    #
    # @example Example: Create a governance environment
    #
    #   # Creates a single-account governance environment for the payments team to run its PCI-DSS assessment.
    #
    #   resp = client.create_environment({
    #     description: "Governance environment for the payments team's PCI-DSS assessment.", 
    #     domain_prefix: "payments-prod", 
    #     environment_name: "payments-governance", 
    #     environment_scope: "SINGLE_ACCOUNT", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_environment({
    #     environment_name: "EnvironmentName", # required
    #     description: "EnvironmentDescription",
    #     domain_prefix: "DomainPrefix",
    #     operator_role: "IamRoleArn",
    #     identity_store: {
    #       instance_arn: "IdentityCenterInstanceArn", # required
    #       identity_center_role: "IamRoleArn", # required
    #     },
    #     kms_key_arn: "KmsKeyArn",
    #     regions: ["AwsRegion"],
    #     environment_scope: "ORGANIZATION", # accepts ORGANIZATION, SINGLE_ACCOUNT
    #     organizational_unit_ids: ["OrganizationalUnitId"],
    #     tags: [
    #       {
    #         key: "TagKey", # required
    #         value: "TagValue", # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateEnvironment AWS API Documentation
    #
    # @overload create_environment(params = {})
    # @param [Hash] params ({})
    def create_environment(params = {}, options = {})
      req = build_request(:create_environment, params)
      req.send_request(options)
    end

    # Creates a connection between a governance environment and an evidence
    # source. Specify the source in `providerConfig`.
    #
    # If you call this operation again for a source that is already
    # connected, AWS Assurance returns the current status of the connection
    # and doesn't create a second one.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, Types::ConnectionProviderConfig] :provider_config
    #   The evidence source to connect. Set exactly one member.
    #
    # @return [Types::CreateEnvironmentConnectionOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateEnvironmentConnectionOutput#status #status} => String
    #   * {Types::CreateEnvironmentConnectionOutput#authorization_url #authorization_url} => String
    #
    #
    # @example Example: Create an S3 evidence connection
    #
    #   # Creates an Amazon S3 connection so the payments team can collect PCI-DSS evidence from a bucket into the governance
    #   # environment.
    #
    #   resp = client.create_environment_connection({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     provider_config: {
    #       s3: {
    #         expected_bucket_owner: "111122223333", 
    #         source_uri: "s3://payments-prod-evidence/pci-dss/", 
    #       }, 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     status: "ACTIVE", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_environment_connection({
    #     environment_arn: "EnvironmentArn", # required
    #     provider_config: { # required
    #       s3: {
    #         source_uri: "SourceUri", # required
    #         expected_bucket_owner: "ExpectedBucketOwner",
    #       },
    #       github: {
    #         account: "GitHubAccount",
    #       },
    #       sharepoint: {
    #         tenant_id: "EntraTenantId",
    #         sites: ["SiteUrl"], # required
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "ACTIVE", "PENDING"
    #   resp.authorization_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateEnvironmentConnection AWS API Documentation
    #
    # @overload create_environment_connection(params = {})
    # @param [Hash] params ({})
    def create_environment_connection(params = {}, options = {})
      req = build_request(:create_environment_connection, params)
      req.send_request(options)
    end

    # Creates a custom framework. The framework name must not start with
    # `AWS:`. New frameworks are created in `PENDING` status. Use
    # `PublishFramework` to make them `ACTIVE`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the framework. The name must not start with `AWS:`.
    #
    # @option params [required, String] :framework_version
    #   The version that you assign to the framework.
    #
    # @option params [String] :title
    #   The human-readable title of the framework.
    #
    # @option params [String] :description
    #   A description of the framework.
    #
    # @return [Types::CreateFrameworkOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateFrameworkOutput#framework #framework} => Types::Framework
    #
    #
    # @example Example: Create a custom framework
    #
    #   # Creates a custom PCI-DSS framework in a governance environment for the payments team assessment.
    #
    #   resp = client.create_framework({
    #     description: "Custom control framework for the payments team PCI-DSS v4 assessment.", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #     title: "Payments PCI-DSS v4 Framework", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     framework: {
    #       type: "CUSTOM", 
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       description: "Custom control framework for the payments team PCI-DSS v4 assessment.", 
    #       environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       framework_name: "payments-pci-dss", 
    #       framework_version: "1.0", 
    #       status: "PENDING", 
    #       title: "Payments PCI-DSS v4 Framework", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_framework({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     title: "FrameworkTitle",
    #     description: "FrameworkDescription",
    #   })
    #
    # @example Response structure
    #
    #   resp.framework.type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.framework.framework_name #=> String
    #   resp.framework.environment #=> String
    #   resp.framework.framework_version #=> String
    #   resp.framework.title #=> String
    #   resp.framework.description #=> String
    #   resp.framework.status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.framework.created_at #=> Time
    #   resp.framework.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateFramework AWS API Documentation
    #
    # @overload create_framework(params = {})
    # @param [Hash] params ({})
    def create_framework(params = {}, options = {})
      req = build_request(:create_framework, params)
      req.send_request(options)
    end

    # Creates a pending invitation for a customer account to connect to an
    # environment. Call this operation from the account that owns the
    # environment.
    #
    # At most one non-terminal (PENDING or ACTIVE) invitation can exist per
    # `(environment, inviteeAccountId)` pair. If you call this operation
    # when a non-terminal invitation already exists, the service returns
    # `ConflictException`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :invitee_account_id
    #   The ID of the invited AWS account.
    #
    # @return [Types::CreateInvitationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateInvitationOutput#status #status} => String
    #   * {Types::CreateInvitationOutput#expires_at #expires_at} => Time
    #
    #
    # @example Example: Invite an account to an environment
    #
    #   # Invites the payments team's member account to connect to the governance environment running the PCI-DSS assessment.
    #
    #   resp = client.create_invitation({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     invitee_account_id: "444455556666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     expires_at: Time.parse("2026-03-21T09:30:00Z"), 
    #     status: "PENDING", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_invitation({
    #     environment_arn: "EnvironmentArn", # required
    #     invitee_account_id: "InviteeAccountId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "PENDING", "ACTIVE", "REJECTED", "REVOKED", "EXPIRED"
    #   resp.expires_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateInvitation AWS API Documentation
    #
    # @overload create_invitation(params = {})
    # @param [Hash] params ({})
    def create_invitation(params = {}, options = {})
      req = build_request(:create_invitation, params)
      req.send_request(options)
    end

    # Creates a new permission set in the environment. Returns the
    # identifier the service assigned to it; retrieve its attributes with
    # GetPermissionSet.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :name
    #   The name of the permission set.
    #
    # @option params [String] :description
    #   A description of the permission set.
    #
    # @option params [required, Array<String>] :permissions
    #   The permissions granted by the permission set.
    #
    # @return [Types::CreatePermissionSetOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePermissionSetOutput#permission_set_id #permission_set_id} => String
    #
    #
    # @example Example: Create a permission set
    #
    #   # Creates a permission set for the payments compliance team running a PCI-DSS assessment.
    #
    #   resp = client.create_permission_set({
    #     name: "Payments Auditor", 
    #     description: "Access for the payments compliance team to review the PCI-DSS assessment and manage its projects.", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     permissions: [
    #       "view_assessments", 
    #       "manage_projects", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_permission_set({
    #     environment_arn: "EnvironmentArn", # required
    #     name: "PermissionSetName", # required
    #     description: "PermissionSetDescription",
    #     permissions: ["Permission"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.permission_set_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreatePermissionSet AWS API Documentation
    #
    # @overload create_permission_set(params = {})
    # @param [Hash] params ({})
    def create_permission_set(params = {}, options = {})
      req = build_request(:create_permission_set, params)
      req.send_request(options)
    end

    # Creates a new project with a list of resources in a governance
    # environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [Array<String>] :resource_filters
    #   The filters that determine which resources are in scope.
    #
    # @return [Types::CreateProjectOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateProjectOutput#project #project} => String
    #   * {Types::CreateProjectOutput#resource_filters #resource_filters} => Array&lt;String&gt;
    #
    #
    # @example Example: Create a project
    #
    #   # Creates the payments-prod project scoped to the account's payment-processing resources so a PCI-DSS assessment can track
    #   # them.
    #
    #   resp = client.create_project({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #     resource_filters: [
    #       "tag:app=payments-prod", 
    #       "region:us-east-1 resourcetype:rds:db", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     project: "payments-prod", 
    #     resource_filters: [
    #       "tag:app=payments-prod", 
    #       "region:us-east-1 resourcetype:rds:db", 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_project({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     resource_filters: ["ResourceFilter"],
    #   })
    #
    # @example Response structure
    #
    #   resp.project #=> String
    #   resp.resource_filters #=> Array
    #   resp.resource_filters[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateProject AWS API Documentation
    #
    # @overload create_project(params = {})
    # @param [Hash] params ({})
    def create_project(params = {}, options = {})
      req = build_request(:create_project, params)
      req.send_request(options)
    end

    # Deletes a specific comment by its identifying fields.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :comment_id
    #   The unique identifier of the comment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a comment from a control
    #
    #   # Removes a comment from a control once its review note is no longer needed.
    #
    #   resp = client.delete_comment({
    #     comment_id: "1773484200000", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_comment({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     comment_id: "CommentId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteComment AWS API Documentation
    #
    # @overload delete_comment(params = {})
    # @param [Hash] params ({})
    def delete_comment(params = {}, options = {})
      req = build_request(:delete_comment, params)
      req.send_request(options)
    end

    # Deletes a custom control. The operation also removes any associated
    # evaluation metadata (control intents and workflow type).
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a control
    #
    #   # Deletes a custom control from the payments team's draft framework, before it is published, once it no longer applies to
    #   # the payments-prod assessment.
    #
    #   resp = client.delete_control({
    #     control_id: "PAY-1.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_control({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteControl AWS API Documentation
    #
    # @overload delete_control(params = {})
    # @param [Hash] params ({})
    def delete_control(params = {}, options = {})
      req = build_request(:delete_control, params)
      req.send_request(options)
    end

    # Deletes a control group. The group must be empty (no child controls)
    # before you delete it.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a control group
    #
    #   # Deletes an empty control group from the payments team's draft custom framework, before it is published, once its
    #   # controls are no longer planned for payments-prod.
    #
    #   resp = client.delete_control_group({
    #     control_id: "PAY-1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_control_group({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteControlGroup AWS API Documentation
    #
    # @overload delete_control_group(params = {})
    # @param [Hash] params ({})
    def delete_control_group(params = {}, options = {})
      req = build_request(:delete_control_group, params)
      req.send_request(options)
    end

    # Deletes a governance environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a governance environment
    #
    #   # Deletes the payments team's governance environment once its PCI-DSS assessment is complete.
    #
    #   resp = client.delete_environment({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_environment({
    #     environment_arn: "EnvironmentArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEnvironment AWS API Documentation
    #
    # @overload delete_environment(params = {})
    # @param [Hash] params ({})
    def delete_environment(params = {}, options = {})
      req = build_request(:delete_environment, params)
      req.send_request(options)
    end

    # Deletes a connection from a governance environment. Specify the
    # connection in `providerConfig`. Deleting a connection doesn't delete
    # any evidence.
    #
    # If the connection doesn't exist, the operation succeeds without
    # returning an error.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [String] :connection_id
    #   The ID of the GitHub or SharePoint connection to delete, as returned
    #   by `ListEnvironmentConnections`. An Amazon S3 connection has no ID. To
    #   delete one, use `providerConfig`.
    #
    #   Specify either `connectionId` or `providerConfig`, but not both.
    #
    # @option params [Types::ConnectionProviderKey] :provider_config
    #   The connection to delete, identified by the source that it connects
    #   to.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete an S3 evidence connection
    #
    #   # Removes the Amazon S3 evidence connection from the payments team's governance environment.
    #
    #   resp = client.delete_environment_connection({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     provider_config: {
    #       s3: {
    #         source_uri: "s3://payments-prod-evidence/pci-dss/", 
    #       }, 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_environment_connection({
    #     environment_arn: "EnvironmentArn", # required
    #     connection_id: "ConnectionId",
    #     provider_config: {
    #       s3: {
    #         source_uri: "SourceUri", # required
    #       },
    #       github: {
    #         account: "GitHubAccount", # required
    #       },
    #       sharepoint: {
    #         tenant_id: "EntraTenantId", # required
    #       },
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEnvironmentConnection AWS API Documentation
    #
    # @overload delete_environment_connection(params = {})
    # @param [Hash] params ({})
    def delete_environment_connection(params = {}, options = {})
      req = build_request(:delete_environment_connection, params)
      req.send_request(options)
    end

    # Removes an evidence item.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :evidence_id
    #   The unique identifier of the evidence item.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete an evidence item
    #
    #   # Removes the user access review evidence from the payments-prod project.
    #
    #   resp = client.delete_evidence({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_evidence({
    #     environment_arn: "EnvironmentArn", # required
    #     evidence_id: "String", # required
    #     project: "ProjectName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEvidence AWS API Documentation
    #
    # @overload delete_evidence(params = {})
    # @param [Hash] params ({})
    def delete_evidence(params = {}, options = {})
      req = build_request(:delete_evidence, params)
      req.send_request(options)
    end

    # Deletes a custom framework that you no longer need. You can delete
    # only custom frameworks. Managed frameworks are read-only. Before you
    # delete a framework, you must disable it in every project where it is
    # enabled. Otherwise, you receive a `ConflictException`.
    #
    # A framework in `PENDING` status must be empty (no control groups or
    # controls) before you delete it. Otherwise, you receive a
    # `ConflictException`. When you delete an `ACTIVE` (published)
    # framework, AWS Assurance also deletes its control groups and controls.
    #
    # In every project, AWS Assurance also deletes your data for this
    # framework version:
    #
    # * Assessments and their results
    #
    # * Annotations
    #
    # * Tasks, task history, and comments
    #
    # * Decisions that mark a control or requirement as not applicable, and
    #   their justifications
    #
    # Consider this data permanently deleted as soon as the operation
    # succeeds. Your evidence remains available, but it is no longer linked
    # to the framework's controls.
    #
    # To keep an assessment report, export it before you disable the
    # framework. First, call `StartAssessmentReportExport`. Then wait until
    # `GetAssessmentReportExport` reports `COMPLETED`. Finally, get the
    # report with `GetAssessmentReportContent`.
    #
    # The deletion can continue after the operation returns and might take
    # some time. For example, the deletion might take longer while an
    # assessment that uses the framework is still running. Until the
    # deletion completes, creating a framework with the same name and
    # version returns a `ConflictException`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a custom framework
    #
    #   # Deletes a published custom PCI-DSS framework that is no longer enabled for any project, together with its control groups
    #   # and controls.
    #
    #   resp = client.delete_framework({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_framework({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteFramework AWS API Documentation
    #
    # @overload delete_framework(params = {})
    # @param [Hash] params ({})
    def delete_framework(params = {}, options = {})
      req = build_request(:delete_framework, params)
      req.send_request(options)
    end

    # Deletes an invitation or unlinks a connected account for an
    # environment. Call this operation from the environment owner account.
    # This operation is idempotent—deleting an already-removed invitation or
    # connection has no effect.
    #
    # Withdraws a pending invitation or removes an active connection, in any
    # state. After you remove the connection, AWS Assurance no longer
    # evaluates that account.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :invitee_account_id
    #   The invited or connected account whose invitation or connection to
    #   delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete an invitation or unlink an account
    #
    #   # Unlinks the payments team's member account from the governance environment after the PCI-DSS assessment concludes.
    #
    #   resp = client.delete_invitation({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     invitee_account_id: "444455556666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_invitation({
    #     environment_arn: "EnvironmentArn", # required
    #     invitee_account_id: "InviteeAccountId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteInvitation AWS API Documentation
    #
    # @overload delete_invitation(params = {})
    # @param [Hash] params ({})
    def delete_invitation(params = {}, options = {})
      req = build_request(:delete_invitation, params)
      req.send_request(options)
    end

    # Deletes a permission set.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :permission_set_id
    #   The identifier of the permission set.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a permission set
    #
    #   # Deletes the payments auditor permission set after the PCI-DSS assessment is complete.
    #
    #   resp = client.delete_permission_set({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_permission_set({
    #     environment_arn: "EnvironmentArn", # required
    #     permission_set_id: "PermissionSetId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeletePermissionSet AWS API Documentation
    #
    # @overload delete_permission_set(params = {})
    # @param [Hash] params ({})
    def delete_permission_set(params = {}, options = {})
      req = build_request(:delete_permission_set, params)
      req.send_request(options)
    end

    # Deletes a project and all its associated resources.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @return [Types::DeleteProjectOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteProjectOutput#message #message} => String
    #
    #
    # @example Example: Delete a project
    #
    #   # Deletes the payments-prod project and all of its associated resources after the PCI-DSS assessment is complete.
    #
    #   resp = client.delete_project({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     message: "Project deleted: payments-prod", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_project({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteProject AWS API Documentation
    #
    # @overload delete_project(params = {})
    # @param [Hash] params ({})
    def delete_project(params = {}, options = {})
      req = build_request(:delete_project, params)
      req.send_request(options)
    end

    # Removes the delegated administrator for AWS Assurance from your
    # organization. The account that was the delegated administrator can no
    # longer manage organization-scoped environments. The management account
    # keeps ownership of any resources that the delegated administrator
    # created.
    #
    # Only the management account of the organization can call this
    # operation.
    #
    # @option params [required, String] :account_id
    #   The 12-digit AWS account ID of the delegated administrator to
    #   deregister. Must currently be registered as a delegated administrator
    #   for AWS Assurance in the caller's organization.
    #
    # @return [Types::DeregisterOrganizationDelegatedAdminOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeregisterOrganizationDelegatedAdminOutput#account_id #account_id} => String
    #   * {Types::DeregisterOrganizationDelegatedAdminOutput#organization_id #organization_id} => String
    #
    #
    # @example Example: Deregister the delegated administrator
    #
    #   # Removes the delegated administrator for AWS Assurance after the payments team's PCI-DSS assessment is complete,
    #   # returning administration to the management account.
    #
    #   resp = client.deregister_organization_delegated_admin({
    #     account_id: "444455556666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     account_id: "444455556666", 
    #     organization_id: "o-example12345", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.deregister_organization_delegated_admin({
    #     account_id: "AwsAccountId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.account_id #=> String
    #   resp.organization_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeregisterOrganizationDelegatedAdmin AWS API Documentation
    #
    # @overload deregister_organization_delegated_admin(params = {})
    # @param [Hash] params ({})
    def deregister_organization_delegated_admin(params = {}, options = {})
      req = build_request(:deregister_organization_delegated_admin, params)
      req.send_request(options)
    end

    # Disables a previously enabled framework for a specific project.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @return [Types::DisableFrameworkOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisableFrameworkOutput#environment #environment} => String
    #   * {Types::DisableFrameworkOutput#framework #framework} => String
    #   * {Types::DisableFrameworkOutput#project #project} => String
    #
    #
    # @example Example: Disable a framework for a project
    #
    #   # Disables the PCI-DSS framework for the payments-prod project once the assessment is complete, so its controls are no
    #   # longer evaluated.
    #
    #   resp = client.disable_framework({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     project: "payments-prod", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disable_framework({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     project: "ProjectName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.environment #=> String
    #   resp.framework #=> String
    #   resp.project #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DisableFramework AWS API Documentation
    #
    # @overload disable_framework(params = {})
    # @param [Hash] params ({})
    def disable_framework(params = {}, options = {})
      req = build_request(:disable_framework, params)
      req.send_request(options)
    end

    # Enables a compliance framework for a project in a governance
    # environment. AWS Assurance then assesses the project's resources
    # against the framework's controls.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [String] :assessment_mode
    #   The way that assessments run for the framework. The default is
    #   `SCHEDULED`.
    #
    #   * `CONTINUOUS` – Runs assessments when a relevant change occurs.
    #
    #   * `SCHEDULED` – Runs assessments on a recurring schedule.
    #
    # @return [Types::EnableFrameworkOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::EnableFrameworkOutput#environment #environment} => String
    #   * {Types::EnableFrameworkOutput#framework #framework} => String
    #   * {Types::EnableFrameworkOutput#framework_version #framework_version} => String
    #   * {Types::EnableFrameworkOutput#project #project} => String
    #   * {Types::EnableFrameworkOutput#type #type} => String
    #   * {Types::EnableFrameworkOutput#assessment_mode #assessment_mode} => String
    #
    #
    # @example Example: Enable a framework for a project
    #
    #   # Enables the PCI-DSS framework for the payments-prod project so its controls are assessed in the governance environment.
    #
    #   resp = client.enable_framework({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     type: "MANAGED", 
    #     environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.enable_framework({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     project: "ProjectName", # required
    #     framework_version: "FrameworkVersion",
    #     assessment_mode: "SCHEDULED", # accepts SCHEDULED, CONTINUOUS
    #   })
    #
    # @example Response structure
    #
    #   resp.environment #=> String
    #   resp.framework #=> String
    #   resp.framework_version #=> String
    #   resp.project #=> String
    #   resp.type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.assessment_mode #=> String, one of "SCHEDULED", "CONTINUOUS"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnableFramework AWS API Documentation
    #
    # @overload enable_framework(params = {})
    # @param [Hash] params ({})
    def enable_framework(params = {}, options = {})
      req = build_request(:enable_framework, params)
      req.send_request(options)
    end

    # Retrieves the annotation for a specific piece of evidence.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :assessment_id
    #   The identifier of the assessment.
    #
    # @option params [required, String] :evidence_id
    #   The identifier of the evidence the annotation applies to.
    #
    # @option params [required, Integer] :evidence_version
    #   The version number of the evidence the annotation applies to.
    #
    # @return [Types::GetAnnotationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAnnotationOutput#environment_arn #environment_arn} => String
    #   * {Types::GetAnnotationOutput#project #project} => String
    #   * {Types::GetAnnotationOutput#framework #framework} => String
    #   * {Types::GetAnnotationOutput#framework_version #framework_version} => String
    #   * {Types::GetAnnotationOutput#control_id #control_id} => String
    #   * {Types::GetAnnotationOutput#assessment_id #assessment_id} => String
    #   * {Types::GetAnnotationOutput#evidence_id #evidence_id} => String
    #   * {Types::GetAnnotationOutput#evidence_version #evidence_version} => Integer
    #   * {Types::GetAnnotationOutput#notes #notes} => String
    #   * {Types::GetAnnotationOutput#created_at #created_at} => Time
    #
    #
    # @example Example: Get an annotation
    #
    #   # Retrieves the reviewer note attached to a specific evidence version while auditing a PCI-DSS control.
    #
    #   resp = client.get_annotation({
    #     assessment_id: "1773480600000", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     evidence_version: 1, 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assessment_id: "1773480600000", 
    #     control_id: "8.2.1", 
    #     created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     evidence_version: 1, 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     notes: "Confirmed every payments-prod database user has a unique ID; this evidence satisfies the control.", 
    #     project: "payments-prod", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_annotation({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     assessment_id: "AssessmentId", # required
    #     evidence_id: "String", # required
    #     evidence_version: 1, # required
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_arn #=> String
    #   resp.project #=> String
    #   resp.framework #=> String
    #   resp.framework_version #=> String
    #   resp.control_id #=> String
    #   resp.assessment_id #=> String
    #   resp.evidence_id #=> String
    #   resp.evidence_version #=> Integer
    #   resp.notes #=> String
    #   resp.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAnnotation AWS API Documentation
    #
    # @overload get_annotation(params = {})
    # @param [Hash] params ({})
    def get_annotation(params = {}, options = {})
      req = build_request(:get_annotation, params)
      req.send_request(options)
    end

    # Retrieves a single assessment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :assessment_id
    #   The identifier of the assessment.
    #
    # @return [Types::GetAssessmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAssessmentOutput#assessment_id #assessment_id} => String
    #   * {Types::GetAssessmentOutput#environment #environment} => String
    #   * {Types::GetAssessmentOutput#framework #framework} => String
    #   * {Types::GetAssessmentOutput#framework_version #framework_version} => String
    #   * {Types::GetAssessmentOutput#control_id #control_id} => String
    #   * {Types::GetAssessmentOutput#project #project} => String
    #   * {Types::GetAssessmentOutput#status #status} => String
    #   * {Types::GetAssessmentOutput#result #result} => String
    #   * {Types::GetAssessmentOutput#outcome_percentage #outcome_percentage} => Float
    #   * {Types::GetAssessmentOutput#context #context} => String
    #   * {Types::GetAssessmentOutput#created_at #created_at} => Time
    #   * {Types::GetAssessmentOutput#updated_at #updated_at} => Time
    #   * {Types::GetAssessmentOutput#organization_summary #organization_summary} => Types::OrganizationSummary
    #   * {Types::GetAssessmentOutput#trigger #trigger} => String
    #
    #
    # @example Example: Get an assessment
    #
    #   # Retrieves the current status and score of a PCI-DSS assessment in the payments-prod project.
    #
    #   resp = client.get_assessment({
    #     assessment_id: "1773480600000", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assessment_id: "1773480600000", 
    #     control_id: "8.2.1", 
    #     created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #     environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     outcome_percentage: 75.0, 
    #     project: "payments-prod", 
    #     result: "1 of 2 requirements met, 1 partially met; one open remediation task remains.", 
    #     status: "NEEDS_ATTENTION", 
    #     updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_assessment({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     project: "ProjectName", # required
    #     assessment_id: "AssessmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.assessment_id #=> String
    #   resp.environment #=> String
    #   resp.framework #=> String
    #   resp.framework_version #=> String
    #   resp.control_id #=> String
    #   resp.project #=> String
    #   resp.status #=> String, one of "SCHEDULED", "IN_PROGRESS", "NEEDS_ATTENTION", "FINISHED", "NOT_APPLICABLE", "ERROR", "USER_ERROR"
    #   resp.result #=> String
    #   resp.outcome_percentage #=> Float
    #   resp.context #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.organization_summary.total_accounts #=> Integer
    #   resp.organization_summary.evaluated_accounts #=> Integer
    #   resp.organization_summary.passed_count #=> Integer
    #   resp.organization_summary.failed_count #=> Integer
    #   resp.organization_summary.partially_passed_count #=> Integer
    #   resp.organization_summary.not_applicable_count #=> Integer
    #   resp.organization_summary.failed_run_count #=> Integer
    #   resp.organization_summary.lowest_scoring_accounts #=> Array
    #   resp.organization_summary.lowest_scoring_accounts[0].account_id #=> String
    #   resp.organization_summary.lowest_scoring_accounts[0].outcome_percentage #=> Float
    #   resp.organization_summary.lowest_scoring_accounts[0].findings_summary #=> String
    #   resp.trigger #=> String, one of "SCHEDULE", "DETECTED_CHANGE", "USER_ACTION"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessment AWS API Documentation
    #
    # @overload get_assessment(params = {})
    # @param [Hash] params ({})
    def get_assessment(params = {}, options = {})
      req = build_request(:get_assessment, params)
      req.send_request(options)
    end

    # Returns an assessment report. The export must have the status
    # `COMPLETED`.
    #
    # A completed report stays available for at least 12 hours after the
    # export starts. If the report is no longer available, start a new
    # export.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment.
    #
    # @option params [required, String] :project
    #   The project the export belongs to.
    #
    # @option params [required, String] :export_id
    #   The identifier of an export that has the status `COMPLETED`.
    #
    # @return [Types::GetAssessmentReportContentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAssessmentReportContentOutput#content #content} => String
    #   * {Types::GetAssessmentReportContentOutput#content_type #content_type} => String
    #
    #
    # @example Example: Get the content of a finished assessment report
    #
    #   resp = client.get_assessment_report_content({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     export_id: "a3f29c1d4b5e4a7c8d9e1a2b3c4d5e6f", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     content: "JVBERi0xLjQK", 
    #     content_type: "application/pdf", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_assessment_report_content({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     export_id: "ExportId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.content #=> String
    #   resp.content_type #=> String, one of "application/pdf"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentReportContent AWS API Documentation
    #
    # @overload get_assessment_report_content(params = {})
    # @param [Hash] params ({})
    def get_assessment_report_content(params = {}, options = {})
      req = build_request(:get_assessment_report_content, params)
      req.send_request(options)
    end

    # Gets the status of an assessment report export.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment.
    #
    # @option params [required, String] :project
    #   The project the export belongs to.
    #
    # @option params [required, String] :export_id
    #   The identifier of the export.
    #
    # @return [Types::GetAssessmentReportExportOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAssessmentReportExportOutput#export_id #export_id} => String
    #   * {Types::GetAssessmentReportExportOutput#status #status} => String
    #   * {Types::GetAssessmentReportExportOutput#framework #framework} => String
    #   * {Types::GetAssessmentReportExportOutput#framework_version #framework_version} => String
    #   * {Types::GetAssessmentReportExportOutput#created_at #created_at} => Time
    #   * {Types::GetAssessmentReportExportOutput#updated_at #updated_at} => Time
    #   * {Types::GetAssessmentReportExportOutput#control_ids #control_ids} => Array&lt;String&gt;
    #   * {Types::GetAssessmentReportExportOutput#failure_reason #failure_reason} => String
    #   * {Types::GetAssessmentReportExportOutput#failure_message #failure_message} => String
    #
    #
    # @example Example: Get an assessment report export
    #
    #   resp = client.get_assessment_report_export({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     export_id: "a3f29c1d4b5e4a7c8d9e1a2b3c4d5e6f", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     control_ids: [
    #       "8.2.1", 
    #     ], 
    #     created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #     export_id: "a3f29c1d4b5e4a7c8d9e1a2b3c4d5e6f", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     status: "COMPLETED", 
    #     updated_at: Time.parse("2026-03-14T09:35:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_assessment_report_export({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     export_id: "ExportId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.export_id #=> String
    #   resp.status #=> String, one of "QUEUED", "IN_PROGRESS", "COMPLETED", "FAILED"
    #   resp.framework #=> String
    #   resp.framework_version #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.control_ids #=> Array
    #   resp.control_ids[0] #=> String
    #   resp.failure_reason #=> String, one of "SYSTEM_ERROR", "ENCRYPTED_CONTENT_UNREADABLE"
    #   resp.failure_message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentReportExport AWS API Documentation
    #
    # @overload get_assessment_report_export(params = {})
    # @param [Hash] params ({})
    def get_assessment_report_export(params = {}, options = {})
      req = build_request(:get_assessment_report_export, params)
      req.send_request(options)
    end

    # Gets messages for a chat session in chronological order.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :session_id
    #   The identifier of the chat session.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::GetChatMessagesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetChatMessagesOutput#messages #messages} => Array&lt;Types::ChatMessage&gt;
    #   * {Types::GetChatMessagesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Get chat session messages
    #
    #   # Retrieves the messages in a chat session in chronological order to review a PCI-DSS assessment conversation.
    #
    #   resp = client.get_chat_messages({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     session_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     messages: [
    #       {
    #         author: "user", 
    #         content: "Summarize the open controls in my PCI-DSS assessment.", 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         sequence_number: 3, 
    #       }, 
    #       {
    #         author: "agent", 
    #         content: "Your payments-prod assessment has 3 open controls awaiting evidence.", 
    #         created_at: Time.parse("2026-03-14T09:30:05Z"), 
    #         sequence_number: 3, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_chat_messages({
    #     environment_arn: "EnvironmentArn", # required
    #     session_id: "ChatSessionId", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.messages #=> Array
    #   resp.messages[0].author #=> String, one of "user", "agent"
    #   resp.messages[0].content #=> String
    #   resp.messages[0].created_at #=> Time
    #   resp.messages[0].sequence_number #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetChatMessages AWS API Documentation
    #
    # @overload get_chat_messages(params = {})
    # @param [Hash] params ({})
    def get_chat_messages(params = {}, options = {})
      req = build_request(:get_chat_messages, params)
      req.send_request(options)
    end

    # Retrieves a specific comment by its identifying fields.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :comment_id
    #   The unique identifier of the comment.
    #
    # @return [Types::GetCommentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCommentOutput#comment #comment} => Types::Comment
    #
    #
    # @example Example: Get a comment on a control
    #
    #   # Retrieves a single comment on a control in the payments-prod PCI DSS assessment.
    #
    #   resp = client.get_comment({
    #     comment_id: "1773484200000", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     comment: {
    #       added_by: "arn:aws:iam::111122223333:role/AssuranceAuditor", 
    #       comment_id: "1773484200000", 
    #       content: "Evidence attached; the Q1 cardholder data environment scan is complete.", 
    #       control_id: "8.2.1", 
    #       created_at: Time.parse("2026-03-14T10:30:00Z"), 
    #       environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       framework: "AWS:PCI-DSS", 
    #       framework_version: "4", 
    #       project: "payments-prod", 
    #       task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #       updated_at: Time.parse("2026-03-14T11:15:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_comment({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     comment_id: "CommentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.comment.environment #=> String
    #   resp.comment.project #=> String
    #   resp.comment.framework #=> String
    #   resp.comment.framework_version #=> String
    #   resp.comment.control_id #=> String
    #   resp.comment.task_id #=> String
    #   resp.comment.comment_id #=> String
    #   resp.comment.content #=> String
    #   resp.comment.added_by #=> String
    #   resp.comment.created_at #=> Time
    #   resp.comment.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetComment AWS API Documentation
    #
    # @overload get_comment(params = {})
    # @param [Hash] params ({})
    def get_comment(params = {}, options = {})
      req = build_request(:get_comment, params)
      req.send_request(options)
    end

    # Retrieves a single leaf control within a framework version, including
    # its title, description, and requirements.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @return [Types::GetControlOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetControlOutput#control #control} => Types::Control
    #
    #
    # @example Example: Get a PCI DSS control
    #
    #   # Retrieves one control from the PCI DSS framework so the payments team can review its requirements before assessing
    #   # payments-prod.
    #
    #   resp = client.get_control({
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     control: {
    #       type: "MANAGED", 
    #       control_id: "8.2.1", 
    #       control_intents: [
    #         "identityAuthenticationConfiguration", 
    #       ], 
    #       description: "All users are assigned a unique ID before access to system components or cardholder data is allowed. Applicability Notes This requirement is not intended to apply to user accounts within point-of-sale terminals that have access to only one card number at a time to facilitate a single transaction (such as IDs used by cashiers on point-of-sale terminals).\n\nPurpose:\nThe ability to trace actions performed on a computer system to an individual establishes accountability and traceability and is fundamental to establishing effective access controls. By ensuring each user is uniquely identified, instead of using one ID for several employees, an organization can maintain individual responsibility for actions and an effective record in the audit log per employee. In addition, this will assist with issue resolution and containment when misuse or malicious intent occurs.", 
    #       framework: "AWS:PCI-DSS", 
    #       framework_version: "4", 
    #       group_id: "8.", 
    #       requirements: [
    #         {
    #           description: "Each user with access to system components or cardholder data is assigned a unique ID that is not shared with any other user. (This does not apply to user accounts within point-of-sale terminals that have access to only one card number at a time to facilitate a single transaction.)", 
    #           id: "8.2.1-R1", 
    #         }, 
    #         {
    #           description: "A unique user ID is assigned to each user before that user is permitted access to system components or cardholder data.", 
    #           id: "8.2.1-R2", 
    #         }, 
    #       ], 
    #       status: "ACTIVE", 
    #       title: "User identification and related accounts for users and administrators are strictly managed throughout an accounts lifecycle.", 
    #       workflow_type: "automated-scan", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_control({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     control_id: "ControlID", # required
    #     framework_version: "FrameworkVersion", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.control.type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.control.framework #=> String
    #   resp.control.control_id #=> String
    #   resp.control.framework_version #=> String
    #   resp.control.group_id #=> String
    #   resp.control.title #=> String
    #   resp.control.description #=> String
    #   resp.control.requirements #=> Array
    #   resp.control.requirements[0].id #=> String
    #   resp.control.requirements[0].description #=> String
    #   resp.control.control_intents #=> Array
    #   resp.control.control_intents[0] #=> String
    #   resp.control.workflow_type #=> String, one of "automated-scan", "document", "hybrid"
    #   resp.control.status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.control.created_at #=> Time
    #   resp.control.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControl AWS API Documentation
    #
    # @overload get_control(params = {})
    # @param [Hash] params ({})
    def get_control(params = {}, options = {})
      req = build_request(:get_control, params)
      req.send_request(options)
    end

    # Retrieves a single control group's own attributes (title,
    # description, status) within a framework version. Use ListControls with
    # the group's controlId to retrieve the leaf controls within it.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @return [Types::GetControlGroupOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetControlGroupOutput#control_group #control_group} => Types::ControlGroup
    #
    #
    # @example Example: Get a control group
    #
    #   # Retrieves the authentication control group in the PCI DSS framework so the payments team can see its title and
    #   # description before listing its controls.
    #
    #   resp = client.get_control_group({
    #     control_id: "8.", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     control_group: {
    #       type: "MANAGED", 
    #       control_id: "8.", 
    #       description: "Implement Strong Access Control Measures", 
    #       framework: "AWS:PCI-DSS", 
    #       framework_version: "4", 
    #       title: "Identify Users and Authenticate Access to System Components", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_control_group({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     control_id: "ControlID", # required
    #     framework_version: "FrameworkVersion", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.control_group.type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.control_group.framework #=> String
    #   resp.control_group.control_id #=> String
    #   resp.control_group.framework_version #=> String
    #   resp.control_group.title #=> String
    #   resp.control_group.description #=> String
    #   resp.control_group.status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlGroup AWS API Documentation
    #
    # @overload get_control_group(params = {})
    # @param [Hash] params ({})
    def get_control_group(params = {}, options = {})
      req = build_request(:get_control_group, params)
      req.send_request(options)
    end

    # Retrieves the effective compliance status of a control in a project.
    # The status combines the most recent assessment of the control with the
    # not-applicable decisions that you declare on the control or its
    # requirements. The framework version must be enabled in the project.
    #
    # @option params [required, String] :environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The identifier of the control. The control must exist in the framework
    #   version.
    #
    # @return [Types::GetControlStatusOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetControlStatusOutput#control_id #control_id} => String
    #   * {Types::GetControlStatusOutput#control_group_id #control_group_id} => String
    #   * {Types::GetControlStatusOutput#status #status} => String
    #   * {Types::GetControlStatusOutput#outcome_percentage #outcome_percentage} => Float
    #   * {Types::GetControlStatusOutput#applicable_requirement_count #applicable_requirement_count} => Integer
    #   * {Types::GetControlStatusOutput#excluded_requirement_count #excluded_requirement_count} => Integer
    #   * {Types::GetControlStatusOutput#status_override #status_override} => Types::StatusOverride
    #   * {Types::GetControlStatusOutput#last_assessment_id #last_assessment_id} => String
    #   * {Types::GetControlStatusOutput#last_assessed_at #last_assessed_at} => Time
    #   * {Types::GetControlStatusOutput#last_assessment_status #last_assessment_status} => String
    #   * {Types::GetControlStatusOutput#requirement_statuses #requirement_statuses} => Array&lt;Types::RequirementStatus&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_control_status({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.control_id #=> String
    #   resp.control_group_id #=> String
    #   resp.status #=> String, one of "COMPLIANT", "NEEDS_ATTENTION", "NOT_APPLICABLE", "NOT_ASSESSED"
    #   resp.outcome_percentage #=> Float
    #   resp.applicable_requirement_count #=> Integer
    #   resp.excluded_requirement_count #=> Integer
    #   resp.status_override.type #=> String, one of "NOT_APPLICABLE", "NONE"
    #   resp.status_override.justification #=> String
    #   resp.status_override.declared_by #=> String
    #   resp.status_override.declared_at #=> Time
    #   resp.last_assessment_id #=> String
    #   resp.last_assessed_at #=> Time
    #   resp.last_assessment_status #=> String, one of "SCHEDULED", "IN_PROGRESS", "NEEDS_ATTENTION", "FINISHED", "NOT_APPLICABLE", "ERROR", "USER_ERROR"
    #   resp.requirement_statuses #=> Array
    #   resp.requirement_statuses[0].requirement_id #=> String
    #   resp.requirement_statuses[0].description #=> String
    #   resp.requirement_statuses[0].status #=> String, one of "met", "partial", "not_met", "not_applicable", "unable_to_assess"
    #   resp.requirement_statuses[0].status_override.type #=> String, one of "NOT_APPLICABLE", "NONE"
    #   resp.requirement_statuses[0].status_override.justification #=> String
    #   resp.requirement_statuses[0].status_override.declared_by #=> String
    #   resp.requirement_statuses[0].status_override.declared_at #=> Time
    #   resp.requirement_statuses[0].rationale #=> String
    #   resp.requirement_statuses[0].task_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlStatus AWS API Documentation
    #
    # @overload get_control_status(params = {})
    # @param [Hash] params ({})
    def get_control_status(params = {}, options = {})
      req = build_request(:get_control_status, params)
      req.send_request(options)
    end

    # Retrieves a governance environment by ARN or domain. Provide exactly
    # one of `environmentArn` or `domain`.
    #
    # @option params [required, Types::EnvironmentLookup] :lookup
    #   The lookup criteria used to resolve the item.
    #
    # @return [Types::GetEnvironmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEnvironmentOutput#environment #environment} => Types::Environment
    #
    #
    # @example Example: Get a governance environment
    #
    #   # Retrieves the payments team's governance environment by ARN to review its PCI-DSS assessment configuration.
    #
    #   resp = client.get_environment({
    #     lookup: {
    #       environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     environment: {
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       description: "Governance environment for the payments team's PCI-DSS assessment (Q1 scope).", 
    #       environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       environment_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       environment_name: "payments-governance", 
    #       environment_scope: "SINGLE_ACCOUNT", 
    #       status: "CREATED", 
    #       updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_environment({
    #     lookup: { # required
    #       environment_arn: "EnvironmentArn",
    #       domain: "DomainIdentifier",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.environment.environment_id #=> String
    #   resp.environment.environment_name #=> String
    #   resp.environment.environment_arn #=> String
    #   resp.environment.description #=> String
    #   resp.environment.identity_store.application_arn #=> String
    #   resp.environment.identity_store.instance_arn #=> String
    #   resp.environment.identity_store.region #=> String
    #   resp.environment.identity_store.identity_center_role #=> String
    #   resp.environment.domain_prefix #=> String
    #   resp.environment.service_role #=> String
    #   resp.environment.operator_role #=> String
    #   resp.environment.kms_key_arn #=> String
    #   resp.environment.status #=> String, one of "CREATED"
    #   resp.environment.regions #=> Array
    #   resp.environment.regions[0] #=> String
    #   resp.environment.environment_scope #=> String, one of "ORGANIZATION", "SINGLE_ACCOUNT"
    #   resp.environment.organizational_unit_ids #=> Array
    #   resp.environment.organizational_unit_ids[0] #=> String
    #   resp.environment.evidence_location #=> String
    #   resp.environment.tags #=> Array
    #   resp.environment.tags[0].key #=> String
    #   resp.environment.tags[0].value #=> String
    #   resp.environment.created_at #=> Time
    #   resp.environment.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEnvironment AWS API Documentation
    #
    # @overload get_environment(params = {})
    # @param [Hash] params ({})
    def get_environment(params = {}, options = {})
      req = build_request(:get_environment, params)
      req.send_request(options)
    end

    # Retrieves metadata for an evidence item.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :evidence_id
    #   The unique identifier of the evidence item.
    #
    # @option params [Integer] :evidence_version
    #   Specifies the version. Omit to get the latest version.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @return [Types::GetEvidenceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEvidenceOutput#evidence_id #evidence_id} => String
    #   * {Types::GetEvidenceOutput#version #version} => Integer
    #   * {Types::GetEvidenceOutput#title #title} => String
    #   * {Types::GetEvidenceOutput#description #description} => String
    #   * {Types::GetEvidenceOutput#created_at #created_at} => Time
    #   * {Types::GetEvidenceOutput#updated_at #updated_at} => Time
    #   * {Types::GetEvidenceOutput#status #status} => String
    #   * {Types::GetEvidenceOutput#checksum #checksum} => String
    #   * {Types::GetEvidenceOutput#reference #reference} => String
    #   * {Types::GetEvidenceOutput#linked_controls #linked_controls} => Array&lt;Types::ControlReferenceDetail&gt;
    #   * {Types::GetEvidenceOutput#uploaded_by #uploaded_by} => String
    #   * {Types::GetEvidenceOutput#link_mode #link_mode} => String
    #   * {Types::GetEvidenceOutput#purpose #purpose} => String
    #   * {Types::GetEvidenceOutput#last_auto_analysis_started_at #last_auto_analysis_started_at} => Time
    #
    #
    # @example Example: Get evidence metadata
    #
    #   # Retrieves metadata for the user access review evidence in the payments-prod project.
    #
    #   resp = client.get_evidence({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     version: 1, 
    #     created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     status: "VALID", 
    #     title: "PCI-DSS user access review.pdf", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_evidence({
    #     environment_arn: "EnvironmentArn", # required
    #     evidence_id: "String", # required
    #     evidence_version: 1,
    #     project: "ProjectName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.evidence_id #=> String
    #   resp.version #=> Integer
    #   resp.title #=> String
    #   resp.description #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.status #=> String, one of "VALID", "SCANNING", "QUARANTINED", "SCAN_FAILED", "NOT_AUTO_ANALYZED", "VALID_AUTO_ANALYZED"
    #   resp.checksum #=> String
    #   resp.reference #=> String
    #   resp.linked_controls #=> Array
    #   resp.linked_controls[0].framework #=> String
    #   resp.linked_controls[0].framework_version #=> String
    #   resp.linked_controls[0].control_id #=> String
    #   resp.linked_controls[0].link_source #=> String, one of "AUTO", "MANUAL"
    #   resp.uploaded_by #=> String
    #   resp.link_mode #=> String, one of "AUTO", "MANUAL", "DISABLED"
    #   resp.purpose #=> String, one of "CONTROL_EVIDENCE", "SCAN_EVIDENCE", "FRAMEWORK_SOURCE"
    #   resp.last_auto_analysis_started_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEvidence AWS API Documentation
    #
    # @overload get_evidence(params = {})
    # @param [Hash] params ({})
    def get_evidence(params = {}, options = {})
      req = build_request(:get_evidence, params)
      req.send_request(options)
    end

    # Returns the content of an evidence item.
    #
    # @option params [required, String] :environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #
    # @option params [required, String] :evidence_id
    #   The unique identifier of the evidence item.
    #
    # @option params [Integer] :evidence_version
    #   The version of the evidence to get. To get the latest version, omit
    #   this parameter.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @return [Types::GetEvidenceContentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEvidenceContentOutput#content #content} => String
    #   * {Types::GetEvidenceContentOutput#content_type #content_type} => String
    #   * {Types::GetEvidenceContentOutput#title #title} => String
    #   * {Types::GetEvidenceContentOutput#checksum #checksum} => String
    #   * {Types::GetEvidenceContentOutput#version #version} => Integer
    #
    #
    # @example Example: Get evidence content
    #
    #   # Gets the file content of the user access review evidence for offline review.
    #
    #   resp = client.get_evidence_content({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     version: 1, 
    #     checksum: "e5c62df5dab5c87b6a015ef3d43597074d1eec433b15f51aec63b8582d0e4ab4", 
    #     content: "JVBERi0xLjQK", 
    #     content_type: "application/pdf", 
    #     title: "PCI-DSS user access review.pdf", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_evidence_content({
    #     environment_arn: "EnvironmentArn", # required
    #     evidence_id: "String", # required
    #     evidence_version: 1,
    #     project: "ProjectName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.content #=> String
    #   resp.content_type #=> String
    #   resp.title #=> String
    #   resp.checksum #=> String
    #   resp.version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEvidenceContent AWS API Documentation
    #
    # @overload get_evidence_content(params = {})
    # @param [Hash] params ({})
    def get_evidence_content(params = {}, options = {})
      req = build_request(:get_evidence_content, params)
      req.send_request(options)
    end

    # Retrieves a framework resource by type and key fields.
    #
    # @option params [required, String] :framework
    #   The framework name.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework_version
    #   The framework version.
    #
    # @return [Types::GetFrameworkOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetFrameworkOutput#framework #framework} => Types::Framework
    #
    #
    # @example Example: Get a framework
    #
    #   # Retrieves a custom PCI-DSS framework by name and version so an auditor can review its details.
    #
    #   resp = client.get_framework({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     framework: {
    #       type: "CUSTOM", 
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       description: "Custom control framework for the payments team PCI-DSS v4 assessment.", 
    #       environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       framework_name: "payments-pci-dss", 
    #       framework_version: "1.0", 
    #       status: "ACTIVE", 
    #       title: "Payments PCI-DSS v4 Framework", 
    #       updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_framework({
    #     framework: "FrameworkName", # required
    #     environment_arn: "EnvironmentArn", # required
    #     framework_version: "FrameworkVersion", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.framework.type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.framework.framework_name #=> String
    #   resp.framework.environment #=> String
    #   resp.framework.framework_version #=> String
    #   resp.framework.title #=> String
    #   resp.framework.description #=> String
    #   resp.framework.status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.framework.created_at #=> Time
    #   resp.framework.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetFramework AWS API Documentation
    #
    # @overload get_framework(params = {})
    # @param [Hash] params ({})
    def get_framework(params = {}, options = {})
      req = build_request(:get_framework, params)
      req.send_request(options)
    end

    # Retrieves a single invitation, identified by `environmentArn` and
    # `inviteeAccountId`. You can call this operation from the account that
    # owns the environment or from the invited account.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment the invitation is for.
    #
    # @option params [String] :invitee_account_id
    #   The AWS account ID of the invited account. Supply this value when you
    #   are the environment owner reading a specific invitee's invitation.
    #   Omit it when you are the invited account reading your own invitation
    #   for the environment.
    #
    # @return [Types::GetInvitationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetInvitationOutput#environment_arn #environment_arn} => String
    #   * {Types::GetInvitationOutput#invitee_account_id #invitee_account_id} => String
    #   * {Types::GetInvitationOutput#status #status} => String
    #   * {Types::GetInvitationOutput#role_arn #role_arn} => String
    #   * {Types::GetInvitationOutput#created_at #created_at} => Time
    #   * {Types::GetInvitationOutput#expires_at #expires_at} => Time
    #   * {Types::GetInvitationOutput#updated_at #updated_at} => Time
    #
    #
    # @example Example: Retrieve an invitation
    #
    #   # Retrieves the invitation extended to the payments team's member account for the governance environment running the
    #   # PCI-DSS assessment.
    #
    #   resp = client.get_invitation({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     invitee_account_id: "444455556666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     invitee_account_id: "444455556666", 
    #     role_arn: "arn:aws:iam::444455556666:role/aws-service-role/assurance.amazonaws.com/AWSServiceRoleForAssurance", 
    #     status: "ACTIVE", 
    #     updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_invitation({
    #     environment_arn: "EnvironmentArn", # required
    #     invitee_account_id: "InviteeAccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.environment_arn #=> String
    #   resp.invitee_account_id #=> String
    #   resp.status #=> String, one of "PENDING", "ACTIVE", "REJECTED", "REVOKED", "EXPIRED"
    #   resp.role_arn #=> String
    #   resp.created_at #=> Time
    #   resp.expires_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetInvitation AWS API Documentation
    #
    # @overload get_invitation(params = {})
    # @param [Hash] params ({})
    def get_invitation(params = {}, options = {})
      req = build_request(:get_invitation, params)
      req.send_request(options)
    end

    # Retrieves a permission set by ID.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :permission_set_id
    #   The identifier of the permission set.
    #
    # @return [Types::GetPermissionSetOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPermissionSetOutput#permission_set #permission_set} => Types::PermissionSetDetail
    #
    #
    # @example Example: Get a permission set
    #
    #   # Retrieves the payments auditor permission set to confirm the permissions it grants before assigning it.
    #
    #   resp = client.get_permission_set({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     permission_set: {
    #       name: "Payments Auditor", 
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       description: "Access for the payments compliance team to review the PCI-DSS assessment and manage its projects.", 
    #       permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #       permissions: [
    #         "view_assessments", 
    #         "manage_projects", 
    #       ], 
    #       updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_permission_set({
    #     environment_arn: "EnvironmentArn", # required
    #     permission_set_id: "PermissionSetId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.permission_set.permission_set_id #=> String
    #   resp.permission_set.name #=> String
    #   resp.permission_set.description #=> String
    #   resp.permission_set.permissions #=> Array
    #   resp.permission_set.permissions[0] #=> String
    #   resp.permission_set.created_at #=> Time
    #   resp.permission_set.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetPermissionSet AWS API Documentation
    #
    # @overload get_permission_set(params = {})
    # @param [Hash] params ({})
    def get_permission_set(params = {}, options = {})
      req = build_request(:get_permission_set, params)
      req.send_request(options)
    end

    # Retrieves a project and all its associated resources.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @return [Types::GetProjectOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetProjectOutput#project #project} => String
    #   * {Types::GetProjectOutput#resource_filters #resource_filters} => Array&lt;String&gt;
    #
    #
    # @example Example: Get a project
    #
    #   # Retrieves the payments-prod project with its resource filters.
    #
    #   resp = client.get_project({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     project: "payments-prod", 
    #     resource_filters: [
    #       "tag:app=payments-prod", 
    #       "region:us-east-1 resourcetype:rds:db", 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_project({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.project #=> String
    #   resp.resource_filters #=> Array
    #   resp.resource_filters[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetProject AWS API Documentation
    #
    # @overload get_project(params = {})
    # @param [Hash] params ({})
    def get_project(params = {}, options = {})
      req = build_request(:get_project, params)
      req.send_request(options)
    end

    # Gets the status of a query that `StartResourceActivitiesQuery`
    # started, and one page of its results. To get the next page, pass the
    # `nextToken` value from the response in your next request.
    #
    # Call this operation until `status` is `COMPLETE`, `FAILED`, or
    # `EXPIRED`. The response includes results and a pagination token only
    # when `status` is `COMPLETE`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment that the query ran in.
    #
    # @option params [required, String] :project
    #   The project that the query ran in.
    #
    # @option params [required, String] :query_id
    #   The ID of the query, as returned by `StartResourceActivitiesQuery`.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request for the same
    #   `queryId`. Use it to retrieve the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return on one page. The default is
    #   50. If more results are available, use the `nextToken` value from the
    #   response to get the next page.
    #
    # @return [Types::GetResourceActivitiesQueryResultsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetResourceActivitiesQueryResultsOutput#status #status} => String
    #   * {Types::GetResourceActivitiesQueryResultsOutput#entries #data.entries} => Array&lt;Types::ResourceActivitiesEntry&gt; (This method conflicts with a method on Response, call it through the data member)
    #   * {Types::GetResourceActivitiesQueryResultsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_resource_activities_query_results({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     query_id: "ResourceActivitiesQueryId", # required
    #     next_token: "PaginationToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "RUNNING", "COMPLETE", "FAILED", "EXPIRED"
    #   resp.data.entries #=> Array
    #   resp.data.entries[0].action_detail.service #=> String
    #   resp.data.entries[0].action_detail.api #=> String
    #   resp.data.entries[0].action_detail.success_count #=> Integer
    #   resp.data.entries[0].action_detail.failure_count #=> Integer
    #   resp.data.entries[0].resource_detail.resource_type #=> String
    #   resp.data.entries[0].resource_detail.arn #=> String
    #   resp.data.entries[0].resource_detail.access_type #=> String, one of "WRITE", "READ"
    #   resp.data.entries[0].resource_detail.success_count #=> Integer
    #   resp.data.entries[0].resource_detail.failure_count #=> Integer
    #   resp.data.entries[0].session_detail.session_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetResourceActivitiesQueryResults AWS API Documentation
    #
    # @overload get_resource_activities_query_results(params = {})
    # @param [Hash] params ({})
    def get_resource_activities_query_results(params = {}, options = {})
      req = build_request(:get_resource_activities_query_results, params)
      req.send_request(options)
    end

    # Retrieves a specific task by its identifying fields.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :task_id
    #   The identifier of the task.
    #
    # @return [Types::GetTaskOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTaskOutput#task #task} => Types::Task
    #
    #
    # @example Example: Get a task
    #
    #   # Retrieves the unique-user-ID task and its current status for the payments-prod PCI-DSS assessment.
    #
    #   resp = client.get_task({
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #     task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     task: {
    #       control_id: "8.2.1", 
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       created_by: "Assurance", 
    #       description: "Replace the shared payments-prod database account with per-user IDs so every user is assigned a unique ID before access is granted.", 
    #       due_at: Time.parse("2026-03-21T09:30:00Z"), 
    #       environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       framework: "AWS:PCI-DSS", 
    #       framework_version: "4", 
    #       priority: "HIGH", 
    #       project: "payments-prod", 
    #       status: "OPEN", 
    #       task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #       title: "Assign unique user IDs for payments-prod database access", 
    #       updated_at: Time.parse("2026-03-14T09:30:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_task({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     task_id: "TaskId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.task.environment #=> String
    #   resp.task.project #=> String
    #   resp.task.framework #=> String
    #   resp.task.framework_version #=> String
    #   resp.task.control_id #=> String
    #   resp.task.task_id #=> String
    #   resp.task.title #=> String
    #   resp.task.description #=> String
    #   resp.task.status #=> String, one of "OPEN", "PENDING", "COMPLETED", "CANCELLED"
    #   resp.task.created_by #=> String
    #   resp.task.due_at #=> Time
    #   resp.task.priority #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.task.created_at #=> Time
    #   resp.task.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetTask AWS API Documentation
    #
    # @overload get_task(params = {})
    # @param [Hash] params ({})
    def get_task(params = {}, options = {})
      req = build_request(:get_task, params)
      req.send_request(options)
    end

    # Lists the annotations on one assessment, paginated.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The project the assessment belongs to.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :assessment_id
    #   The assessment whose annotations are listed.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListAssessmentAnnotationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssessmentAnnotationsOutput#annotations #annotations} => Array&lt;Types::AnnotationSummary&gt;
    #   * {Types::ListAssessmentAnnotationsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List annotations for an assessment
    #
    #   # Lists every reviewer note recorded for a control in the payments-prod PCI-DSS assessment.
    #
    #   resp = client.list_assessment_annotations({
    #     assessment_id: "1773480600000", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     annotations: [
    #       {
    #         assessment_id: "1773480600000", 
    #         control_id: "8.2.1", 
    #         environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #         evidence_version: 1, 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         project: "payments-prod", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_assessment_annotations({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     assessment_id: "AssessmentId", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.annotations #=> Array
    #   resp.annotations[0].environment #=> String
    #   resp.annotations[0].evidence_id #=> String
    #   resp.annotations[0].evidence_version #=> Integer
    #   resp.annotations[0].project #=> String
    #   resp.annotations[0].framework #=> String
    #   resp.annotations[0].framework_version #=> String
    #   resp.annotations[0].control_id #=> String
    #   resp.annotations[0].assessment_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentAnnotations AWS API Documentation
    #
    # @overload list_assessment_annotations(params = {})
    # @param [Hash] params ({})
    def list_assessment_annotations(params = {}, options = {})
      req = build_request(:list_assessment_annotations, params)
      req.send_request(options)
    end

    # Lists assessment journal records, paginated.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :assessment_id
    #   The identifier of the assessment.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @return [Types::ListAssessmentJournalRecordsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssessmentJournalRecordsOutput#records #records} => Array&lt;Types::AssessmentJournalRecord&gt;
    #   * {Types::ListAssessmentJournalRecordsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List assessment journal records
    #
    #   # Lists the audit journal records produced during a PCI-DSS assessment run so an auditor can review each phase of the
    #   # evaluation for the payments-prod project.
    #
    #   resp = client.list_assessment_journal_records({
    #     assessment_id: "1773480600000", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     records: [
    #       {
    #         content: "{\"type\":\"conclusion\",\"node\":\"evaluating\",\"text\":\"Evaluated the payments-prod cardholder data environment against the control's requirements.\"}", 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         invocation_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE99999", 
    #         phase: "evaluating", 
    #         record_id: "00mmq4k4w0k4m2xq", 
    #         record_type: "narrative", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_assessment_journal_records({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     assessment_id: "AssessmentId", # required
    #     next_token: "PaginationToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.records #=> Array
    #   resp.records[0].record_id #=> String
    #   resp.records[0].record_type #=> String, one of "phase_start", "narrative", "thinking", "tool_start", "tool_result", "executed_scan_plan", "error"
    #   resp.records[0].phase #=> String, one of "gathering_context", "evaluating", "auditor", "finalising", "needs_input", "failed"
    #   resp.records[0].created_at #=> Time
    #   resp.records[0].content #=> String
    #   resp.records[0].invocation_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentJournalRecords AWS API Documentation
    #
    # @overload list_assessment_journal_records(params = {})
    # @param [Hash] params ({})
    def list_assessment_journal_records(params = {}, options = {})
      req = build_request(:list_assessment_journal_records, params)
      req.send_request(options)
    end

    # Returns the compliance score of a framework in a project over a time
    # range. You can narrow the score to one control, one resource, or one
    # control on one resource. You can also get one score per control for a
    # resource.
    #
    # The operation returns either the current score or a history of scores,
    # depending on whether you specify a time range.
    #
    # * Current score. If you don't specify `startTime` or `endTime`, and
    #   you use the default `LAST` statistic, the operation returns the most
    #   recent score as a single data point. Its `timestamp` is the time of
    #   the assessment that produced the score. This option isn't available
    #   when you get one score per control.
    #
    # * History. If you specify `startTime`, `endTime`, or both, or you
    #   specify the `MAX`, `MIN`, or `AVG` statistic, the operation divides
    #   the time range into buckets of one hour or one day (set by
    #   `period`). It returns one data point for each bucket that has a
    #   score, newest first. Buckets with no score are left out, so match
    #   each data point to its bucket by `timestamp`.
    #
    # Specify times in UTC. The time range includes `startTime` and excludes
    # `endTime`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment.
    #
    # @option params [required, String] :project
    #   The project the request is scoped to.
    #
    # @option params [required, String] :framework
    #   The name of the framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the framework.
    #
    # @option params [String] :control_id
    #   Narrows the series to one control's score over time. Omit for the
    #   whole framework's score over time.
    #
    # @option params [String] :resource_identifier
    #   Use this parameter to narrow the series to one resource. Specify the
    #   resource identifier that `ListDiscoveredResources` returns, which is
    #   its ARN if one exists, or its AWS Config resource type and resource ID
    #   (separated by a slash) otherwise. If you omit this parameter, the
    #   series reports the score for the whole project.
    #
    # @option params [String] :aggregation_level
    #   The level of the scores in each point. Specify one of the following
    #   values:
    #
    #   * `FRAMEWORK` – One score for the framework. This is the default.
    #
    #   * `CONTROL` – One score for each control that has a score in the
    #     bucket. The controls can differ from one point to the next. Specify
    #     a window with `startTime` and `endTime`, or use the `MAX`, `MIN`, or
    #     `AVG` statistic.
    #
    #   You can specify this parameter only together with
    #   `resourceIdentifier`, and not together with `controlId`.
    #
    # @option params [Time,DateTime,Date,Integer,String] :start_time
    #   The start of the window, inclusive, in UTC. The default is 7 days
    #   before `endTime`. To get the most recent score instead of a series,
    #   omit both `startTime` and `endTime`.
    #
    # @option params [Time,DateTime,Date,Integer,String] :end_time
    #   The end of the window, exclusive, in UTC. The default is the time of
    #   the request. `endTime` must be later than `startTime`. To get the most
    #   recent score instead of a series, omit both `startTime` and `endTime`.
    #
    # @option params [String] :period
    #   The width of each time bucket. Valid values are `ONE_HOUR` and
    #   `ONE_DAY`. The default is `ONE_DAY`. This parameter has no effect when
    #   the response is the most recent score.
    #
    # @option params [String] :statistic
    #   How AWS Assurance combines the scores of the assessments in a bucket.
    #   Specify one of the following values:
    #
    #   * `LAST` – The score of the most recent assessment in the bucket. If
    #     that assessment has no score, the bucket is left out. This is the
    #     default.
    #
    #   * `MAX` – The highest score in the bucket.
    #
    #   * `MIN` – The lowest score in the bucket.
    #
    #   * `AVG` – The average score in the bucket. Each assessment counts
    #     once, so assessments that run more often carry more weight.
    #
    #   At `CONTROL` aggregation, the statistic is applied to each control
    #   separately.
    #
    # @option params [Integer] :max_results
    #   The maximum number of points to return on one page. If you omit it,
    #   the operation uses its default page size.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @return [Types::ListAssessmentOutcomesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssessmentOutcomesOutput#assessment_outcomes #assessment_outcomes} => Array&lt;Types::AssessmentOutcomeDataPoint&gt;
    #   * {Types::ListAssessmentOutcomesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Daily score history for one control on one S3 bucket
    #
    #   # Lists how a PCI DSS control has scored a payments bucket day by day, so the team can see whether a remediation took
    #   # effect.
    #
    #   resp = client.list_assessment_outcomes({
    #     control_id: "8.2.1", 
    #     end_time: Time.parse("2026-03-15T00:00:00Z"), 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     period: "ONE_DAY", 
    #     project: "payments-prod", 
    #     resource_identifier: "arn:aws:s3:::payments-prod-transaction-logs", 
    #     start_time: Time.parse("2026-03-12T00:00:00Z"), 
    #     statistic: "LAST", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assessment_outcomes: [
    #       {
    #         outcomes: [
    #           {
    #             outcome_percentage: 100.0, 
    #           }, 
    #         ], 
    #         timestamp: Time.parse("2026-03-14T00:00:00Z"), 
    #       }, 
    #       {
    #         outcomes: [
    #           {
    #             outcome_percentage: 50.0, 
    #           }, 
    #         ], 
    #         timestamp: Time.parse("2026-03-13T00:00:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Example: The current score for a project, with no window named
    #
    #   # Reads the score the most recent assessment produced, for a dashboard tile that shows where the project stands now.
    #
    #   resp = client.list_assessment_outcomes({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assessment_outcomes: [
    #       {
    #         outcomes: [
    #           {
    #             outcome_percentage: 100.0, 
    #           }, 
    #         ], 
    #         timestamp: Time.parse("2026-03-14T18:22:05Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_assessment_outcomes({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID",
    #     resource_identifier: "ResourceIdentifier",
    #     aggregation_level: "FRAMEWORK", # accepts FRAMEWORK, CONTROL
    #     start_time: Time.now,
    #     end_time: Time.now,
    #     period: "ONE_HOUR", # accepts ONE_HOUR, ONE_DAY
    #     statistic: "LAST", # accepts LAST, MAX, MIN, AVG
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.assessment_outcomes #=> Array
    #   resp.assessment_outcomes[0].timestamp #=> Time
    #   resp.assessment_outcomes[0].outcomes #=> Array
    #   resp.assessment_outcomes[0].outcomes[0].control_id #=> String
    #   resp.assessment_outcomes[0].outcomes[0].outcome_percentage #=> Float
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentOutcomes AWS API Documentation
    #
    # @overload list_assessment_outcomes(params = {})
    # @param [Hash] params ({})
    def list_assessment_outcomes(params = {}, options = {})
      req = build_request(:list_assessment_outcomes, params)
      req.send_request(options)
    end

    # Lists assessments, paginated.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The project to list assessments for. Each request is scoped to one
    #   project.
    #
    # @option params [Array<Types::AssessmentFilter>] :filters
    #   The response filter criteria. Optional. See `AssessmentFilterName` for
    #   the filterable attributes. A result must match every attribute you
    #   name, and matches if it equals any of the values you give for that
    #   attribute. Omitting `filters` returns every assessment in the project.
    #
    #   Each criterion is matched against response attributes for exact
    #   equality. Criteria are independent, so `control-id` is valid without
    #   `framework`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListAssessmentsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAssessmentsOutput#assessments #assessments} => Array&lt;Types::AssessmentSummary&gt;
    #   * {Types::ListAssessmentsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List assessments for a project
    #
    #   # Lists the PCI-DSS assessments recorded for the payments-prod project.
    #
    #   resp = client.list_assessments({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assessments: [
    #       {
    #         assessment_id: "1773480600000", 
    #         control_id: "8.2.1", 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         outcome_percentage: 75.0, 
    #         project: "payments-prod", 
    #         status: "NEEDS_ATTENTION", 
    #         updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_assessments({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     filters: [
    #       {
    #         name: "framework", # required, accepts framework, framework-version, control-id, assessment-id, status
    #         values: ["FilterValue"], # required
    #       },
    #     ],
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.assessments #=> Array
    #   resp.assessments[0].assessment_id #=> String
    #   resp.assessments[0].framework #=> String
    #   resp.assessments[0].framework_version #=> String
    #   resp.assessments[0].control_id #=> String
    #   resp.assessments[0].project #=> String
    #   resp.assessments[0].status #=> String, one of "SCHEDULED", "IN_PROGRESS", "NEEDS_ATTENTION", "FINISHED", "NOT_APPLICABLE", "ERROR", "USER_ERROR"
    #   resp.assessments[0].outcome_percentage #=> Float
    #   resp.assessments[0].created_at #=> Time
    #   resp.assessments[0].updated_at #=> Time
    #   resp.assessments[0].trigger #=> String, one of "SCHEDULE", "DETECTED_CHANGE", "USER_ACTION"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessments AWS API Documentation
    #
    # @overload list_assessments(params = {})
    # @param [Hash] params ({})
    def list_assessments(params = {}, options = {})
      req = build_request(:list_assessments, params)
      req.send_request(options)
    end

    # Lists chat sessions for you in a governance environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListChatSessionsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListChatSessionsOutput#sessions #sessions} => Array&lt;Types::ChatSessionSummary&gt;
    #   * {Types::ListChatSessionsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List chat sessions
    #
    #   # Lists the caller's chat sessions with the AWS Assurance agent in a governance environment.
    #
    #   resp = client.list_chat_sessions({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sessions: [
    #       {
    #         last_message_at: Time.parse("2026-03-14T09:30:05Z"), 
    #         sequence_number: 3, 
    #         session_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_chat_sessions({
    #     environment_arn: "EnvironmentArn", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.sessions #=> Array
    #   resp.sessions[0].session_id #=> String
    #   resp.sessions[0].last_message_at #=> Time
    #   resp.sessions[0].sequence_number #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListChatSessions AWS API Documentation
    #
    # @overload list_chat_sessions(params = {})
    # @param [Hash] params ({})
    def list_chat_sessions(params = {}, options = {})
      req = build_request(:list_chat_sessions, params)
      req.send_request(options)
    end

    # Lists the comments on a specific control, optionally narrowed to a
    # task.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [Array<Types::CommentFilter>] :filters
    #   The response filter criteria. Optional. See `CommentFilterName` for
    #   the filterable attributes. A result must match every attribute you
    #   name, and matches if it equals any of the values you give for that
    #   attribute. Omitting `filters` returns every comment in the control.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListCommentsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCommentsOutput#comments #comments} => Array&lt;Types::CommentSummary&gt;
    #   * {Types::ListCommentsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List comments on a control
    #
    #   # Lists the comments on a control, narrowed to a specific task in the PCI DSS assessment.
    #
    #   resp = client.list_comments({
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     filters: [
    #       {
    #         name: "task-id", 
    #         values: [
    #           "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #         ], 
    #       }, 
    #     ], 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     comments: [
    #       {
    #         comment_id: "1773484200000", 
    #         control_id: "8.2.1", 
    #         environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         project: "payments-prod", 
    #         task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_comments({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     filters: [
    #       {
    #         name: "task-id", # required, accepts task-id
    #         values: ["FilterValue"], # required
    #       },
    #     ],
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.comments #=> Array
    #   resp.comments[0].environment #=> String
    #   resp.comments[0].project #=> String
    #   resp.comments[0].framework #=> String
    #   resp.comments[0].framework_version #=> String
    #   resp.comments[0].control_id #=> String
    #   resp.comments[0].task_id #=> String
    #   resp.comments[0].comment_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListComments AWS API Documentation
    #
    # @overload list_comments(params = {})
    # @param [Hash] params ({})
    def list_comments(params = {}, options = {})
      req = build_request(:list_comments, params)
      req.send_request(options)
    end

    # Lists the items that a connection can access, one level at a time, to
    # help you find a document without knowing its URL. The list contains
    # only items that the connection is authorized to access. If more
    # results are available, the response includes `nextToken`. To get the
    # next page, call this operation again with that token.
    #
    # To list the top level, omit `parentId`. To list the contents of an
    # item, such as a repository, site, library, or folder, specify its
    # `id`. You can't list the contents of a `FILE`.
    #
    # @option params [required, String] :environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #
    # @option params [String] :connection_id
    #   The ID of the GitHub or SharePoint connection to browse, as returned
    #   by `ListEnvironmentConnections`. An Amazon S3 connection has no ID. To
    #   browse one, use `providerConfig`.
    #
    #   Specify either `connectionId` or `providerConfig`, but not both.
    #
    # @option params [Types::ConnectionProviderKey] :provider_config
    #   The connection to browse, identified by what it connects to.
    #
    # @option params [String] :parent_id
    #   The ID of the item whose contents you want to list. To list the top
    #   level, omit this parameter.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to return on one page. If you omit it, the
    #   operation uses its default page size.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @return [Types::ListConnectionItemsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListConnectionItemsOutput#items #items} => Array&lt;Types::ConnectionItem&gt;
    #   * {Types::ListConnectionItemsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Browse an S3 connection
    #
    #   # Lists the prefixes and objects at the top of an S3 connection, named by its source URI.
    #
    #   resp = client.list_connection_items({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     provider_config: {
    #       s3: {
    #         source_uri: "s3://payments-prod-evidence/pci-dss/", 
    #       }, 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "2026", 
    #         id: "eyJsZXZlbCI6ImZvbGRlciJ9", 
    #         kind: "FOLDER", 
    #       }, 
    #       {
    #         name: "scan-report.xml", 
    #         id: "eyJsZXZlbCI6ImZpbGUifQ", 
    #         kind: "FILE", 
    #         size_bytes: 810, 
    #         url: "s3://payments-prod-evidence/pci-dss/scan-report.xml", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_connection_items({
    #     environment_arn: "EnvironmentArn", # required
    #     connection_id: "ConnectionId",
    #     provider_config: {
    #       s3: {
    #         source_uri: "SourceUri", # required
    #       },
    #       github: {
    #         account: "GitHubAccount", # required
    #       },
    #       sharepoint: {
    #         tenant_id: "EntraTenantId", # required
    #       },
    #     },
    #     parent_id: "ConnectionItemId",
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].kind #=> String, one of "REPOSITORY", "SITE", "LIBRARY", "FOLDER", "FILE"
    #   resp.items[0].name #=> String
    #   resp.items[0].url #=> String
    #   resp.items[0].size_bytes #=> Integer
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListConnectionItems AWS API Documentation
    #
    # @overload list_connection_items(params = {})
    # @param [Hash] params ({})
    def list_connection_items(params = {}, options = {})
      req = build_request(:list_connection_items, params)
      req.send_request(options)
    end

    # Lists the control groups in a framework version. Each entry is a
    # summary without the group's child controls. To get the controls in a
    # group, call `ListControls` with the group's `controlId`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListControlGroupsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListControlGroupsOutput#control_groups #control_groups} => Array&lt;Types::ControlGroupSummary&gt;
    #   * {Types::ListControlGroupsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List control groups in a framework
    #
    #   # Lists the top-level control groups in the PCI DSS framework so the payments team can navigate the framework while
    #   # scoping its payments-prod assessment.
    #
    #   resp = client.list_control_groups({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     control_groups: [
    #       {
    #         type: "MANAGED", 
    #         control_id: "8.", 
    #         description: "Implement Strong Access Control Measures", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         title: "Identify Users and Authenticate Access to System Components", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_control_groups({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.control_groups #=> Array
    #   resp.control_groups[0].type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.control_groups[0].control_id #=> String
    #   resp.control_groups[0].framework #=> String
    #   resp.control_groups[0].framework_version #=> String
    #   resp.control_groups[0].title #=> String
    #   resp.control_groups[0].description #=> String
    #   resp.control_groups[0].status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlGroups AWS API Documentation
    #
    # @overload list_control_groups(params = {})
    # @param [Hash] params ({})
    def list_control_groups(params = {}, options = {})
      req = build_request(:list_control_groups, params)
      req.send_request(options)
    end

    # Lists the resources that are in scope for the automated evaluation of
    # a control. If no resource types apply to the control, the list is
    # empty.
    #
    # @option params [required, String] :environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The identifier of the control.
    #
    # @option params [String] :project
    #   Optional project scope. When provided, only resources that match the
    #   project's resource filters are considered. When omitted, all of the
    #   environment's resources are considered.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return on one page. The default is
    #   50. If more results are available, use the `nextToken` value from the
    #   response to get the next page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results.
    #
    # @return [Types::ListControlResourcesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListControlResourcesOutput#resources #resources} => Array&lt;Types::DiscoveredResource&gt;
    #   * {Types::ListControlResourcesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List resources in scope for a control
    #
    #   # Lists the resources discovered for the payments-prod project that a PCI DSS control is evaluated against during an
    #   # automated scan.
    #
    #   resp = client.list_control_resources({
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     resources: [
    #       {
    #         account_id: "111122223333", 
    #         region: "global", 
    #         resource_identifier: "arn:aws:iam::111122223333:user/payments-operator", 
    #         resource_type: "iam:user", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_control_resources({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     project: "ProjectName",
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.resources #=> Array
    #   resp.resources[0].resource_identifier #=> String
    #   resp.resources[0].resource_type #=> String
    #   resp.resources[0].account_id #=> String
    #   resp.resources[0].region #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlResources AWS API Documentation
    #
    # @overload list_control_resources(params = {})
    # @param [Hash] params ({})
    def list_control_resources(params = {}, options = {})
      req = build_request(:list_control_resources, params)
      req.send_request(options)
    end

    # Lists the leaf controls within a single control group in a framework
    # version. Supports pagination through maxResults and nextToken.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_group_id
    #   The control group whose controls the operation returns.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListControlsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListControlsOutput#controls #controls} => Array&lt;Types::ControlSummary&gt;
    #   * {Types::ListControlsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List controls in a group
    #
    #   # Lists the leaf controls in the authentication group of the PCI DSS framework so the payments team can select which
    #   # controls apply to payments-prod.
    #
    #   resp = client.list_controls({
    #     control_group_id: "8.", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     controls: [
    #       {
    #         type: "MANAGED", 
    #         control_id: "8.2.1", 
    #         description: "All users are assigned a unique ID before access to system components or cardholder data is allowed. Applicability Notes This requirement is not intended to apply to user accounts within point-of-sale terminals that have access to only one card number at a time to facilitate a single transaction (such as IDs used by cashiers on point-of-sale terminals).\n\nPurpose:\nThe ability to trace actions performed on a computer system to an individual establishes accountability and traceability and is fundamental to establishing effective access controls. By ensuring each user is uniquely identified, instead of using one ID for several employees, an organization can maintain individual responsibility for actions and an effective record in the audit log per employee. In addition, this will assist with issue resolution and containment when misuse or malicious intent occurs.", 
    #         status: "ACTIVE", 
    #         title: "User identification and related accounts for users and administrators are strictly managed throughout an accounts lifecycle.", 
    #         workflow_type: "automated-scan", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_controls({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_group_id: "ControlID", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.controls #=> Array
    #   resp.controls[0].type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.controls[0].control_id #=> String
    #   resp.controls[0].title #=> String
    #   resp.controls[0].description #=> String
    #   resp.controls[0].workflow_type #=> String, one of "automated-scan", "document", "hybrid"
    #   resp.controls[0].status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControls AWS API Documentation
    #
    # @overload list_controls(params = {})
    # @param [Hash] params ({})
    def list_controls(params = {}, options = {})
      req = build_request(:list_controls, params)
      req.send_request(options)
    end

    # Lists the resources that are in scope for an environment or project.
    # Results are paginated. If more results are available, use the
    # `nextToken` value returned in the response to retrieve the next page.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [String] :project
    #   The name of the project.
    #
    # @option params [String] :account_id
    #   The AWS account whose resources the operation returns. When set, the
    #   operation returns only resources owned by this account.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListDiscoveredResourcesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDiscoveredResourcesOutput#resource_identifiers #resource_identifiers} => Array&lt;Types::DiscoveredResource&gt;
    #   * {Types::ListDiscoveredResourcesOutput#coverage #coverage} => String
    #   * {Types::ListDiscoveredResourcesOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List discovered resources
    #
    #   # Lists the resources found in the payments-prod project so the team can confirm PCI-DSS assessment scope.
    #
    #   resp = client.list_discovered_resources({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     resource_identifiers: [
    #       {
    #         account_id: "111122223333", 
    #         region: "us-east-1", 
    #         resource_identifier: "arn:aws:s3:::payments-prod-transaction-logs", 
    #         resource_type: "s3:bucket", 
    #       }, 
    #       {
    #         account_id: "111122223333", 
    #         region: "us-east-1", 
    #         resource_identifier: "arn:aws:dynamodb:us-east-1:111122223333:table/payments-prod-ledger", 
    #         resource_type: "dynamodb:table", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_discovered_resources({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName",
    #     account_id: "AwsAccountId",
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_identifiers #=> Array
    #   resp.resource_identifiers[0].resource_identifier #=> String
    #   resp.resource_identifiers[0].resource_type #=> String
    #   resp.resource_identifiers[0].account_id #=> String
    #   resp.resource_identifiers[0].region #=> String
    #   resp.coverage #=> String, one of "COMPLETE", "PARTIAL"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListDiscoveredResources AWS API Documentation
    #
    # @overload list_discovered_resources(params = {})
    # @param [Hash] params ({})
    def list_discovered_resources(params = {}, options = {})
      req = build_request(:list_discovered_resources, params)
      req.send_request(options)
    end

    # Lists the frameworks enabled in a governance environment, optionally
    # narrowed by `filters`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [String] :project
    #   The project to list enabled frameworks for. Each request is scoped to
    #   one project.
    #
    # @option params [Array<Types::EnabledFrameworkFilter>] :filters
    #   The response filter criteria. Optional. See
    #   `EnabledFrameworkFilterName` for the filterable attributes. A result
    #   must match every attribute you name, and matches if it equals any of
    #   the values you give for that attribute. Omitting `filters` returns
    #   every enabled framework in the environment.
    #
    #   A criterion whose value matches nothing returns an empty page.
    #
    #   When you supply a single-valued `project` criterion alongside the
    #   `project` parameter, both values must match. If they differ, the
    #   response is empty.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListEnabledFrameworksOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEnabledFrameworksOutput#enabled_frameworks #enabled_frameworks} => Array&lt;Types::EnabledFrameworkSummary&gt;
    #   * {Types::ListEnabledFrameworksOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List enabled frameworks for a project
    #
    #   # Lists the frameworks enabled for the payments-prod project to confirm PCI-DSS is active before starting an assessment.
    #
    #   resp = client.list_enabled_frameworks({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     enabled_frameworks: [
    #       {
    #         type: "MANAGED", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         project: "payments-prod", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_enabled_frameworks({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName",
    #     filters: [
    #       {
    #         name: "framework", # required, accepts framework, framework-version, project, type
    #         values: ["FilterValue"], # required
    #       },
    #     ],
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.enabled_frameworks #=> Array
    #   resp.enabled_frameworks[0].framework #=> String
    #   resp.enabled_frameworks[0].framework_version #=> String
    #   resp.enabled_frameworks[0].assessment_mode #=> String, one of "SCHEDULED", "CONTINUOUS"
    #   resp.enabled_frameworks[0].project #=> String
    #   resp.enabled_frameworks[0].type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.enabled_frameworks[0].created_at #=> Time
    #   resp.enabled_frameworks[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnabledFrameworks AWS API Documentation
    #
    # @overload list_enabled_frameworks(params = {})
    # @param [Hash] params ({})
    def list_enabled_frameworks(params = {}, options = {})
      req = build_request(:list_enabled_frameworks, params)
      req.send_request(options)
    end

    # Lists the connections for a governance environment. To return only
    # some connections, specify `filters`.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Array<Types::ConnectionFilter>] :filters
    #   The criteria to filter connections by. Criteria for different
    #   attributes are combined with AND, and values within one criterion are
    #   combined with OR. If you omit this parameter, the response includes
    #   every connection in the environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListEnvironmentConnectionsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEnvironmentConnectionsOutput#items #items} => Array&lt;Types::EnvironmentConnectionSummary&gt;
    #   * {Types::ListEnvironmentConnectionsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List all connections
    #
    #   # Lists all connections configured for the payments team's governance environment.
    #
    #   resp = client.list_environment_connections({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         connection_type: "s3", 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         s3: {
    #           source_uri: "s3://payments-prod-evidence/pci-dss/", 
    #         }, 
    #         status: "ACTIVE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Example: List S3 connections only
    #
    #   # Lists only Amazon S3 connections by filtering on connection-type.
    #
    #   resp = client.list_environment_connections({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     filters: [
    #       {
    #         name: "connection-type", 
    #         values: [
    #           "s3", 
    #         ], 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         connection_type: "s3", 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         s3: {
    #           source_uri: "s3://payments-prod-evidence/pci-dss/", 
    #         }, 
    #         status: "ACTIVE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_environment_connections({
    #     environment_arn: "EnvironmentArn", # required
    #     filters: [
    #       {
    #         name: "connection-type", # required, accepts connection-type
    #         values: ["FilterValue"], # required
    #       },
    #     ],
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].connection_type #=> String, one of "s3", "github", "sharepoint"
    #   resp.items[0].status #=> String, one of "ACTIVE", "PENDING"
    #   resp.items[0].connection_id #=> String
    #   resp.items[0].s3.source_uri #=> String
    #   resp.items[0].s3.expected_bucket_owner #=> String
    #   resp.items[0].github.account #=> String
    #   resp.items[0].sharepoint.tenant_id #=> String
    #   resp.items[0].sharepoint.site_url #=> String
    #   resp.items[0].sharepoint.sites #=> Array
    #   resp.items[0].sharepoint.sites[0] #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnvironmentConnections AWS API Documentation
    #
    # @overload list_environment_connections(params = {})
    # @param [Hash] params ({})
    def list_environment_connections(params = {}, options = {})
      req = build_request(:list_environment_connections, params)
      req.send_request(options)
    end

    # Lists your governance environments. If more results are available, the
    # response includes a `nextToken` value. To get the next page, pass that
    # value in your next request.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListEnvironmentsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEnvironmentsOutput#environments #environments} => Array&lt;Types::EnvironmentSummary&gt;
    #   * {Types::ListEnvironmentsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List governance environments
    #
    #   # Lists the governance environments in the account so the payments team can find the one hosting its PCI-DSS assessment.
    #
    #   resp = client.list_environments({
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     environments: [
    #       {
    #         environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         environment_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         environment_name: "payments-governance", 
    #         status: "CREATED", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_environments({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.environments #=> Array
    #   resp.environments[0].environment_id #=> String
    #   resp.environments[0].environment_name #=> String
    #   resp.environments[0].environment_arn #=> String
    #   resp.environments[0].status #=> String, one of "CREATED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnvironments AWS API Documentation
    #
    # @overload list_environments(params = {})
    # @param [Hash] params ({})
    def list_environments(params = {}, options = {})
      req = build_request(:list_environments, params)
      req.send_request(options)
    end

    # Lists evidence items (paginated).
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @option params [required, String] :project
    #   The project to list evidence for. Each request is scoped to one
    #   project.
    #
    # @option params [Array<Types::EvidenceFilter>] :filters
    #   The response filter criteria. Optional. See `EvidenceFilterName` for
    #   the filterable attributes. A result must match every attribute you
    #   name, and matches if it equals any of the values you give for that
    #   attribute. Omitting `filters` returns every evidence item in scope.
    #
    #   The `framework`, `framework-version`, and `control-id` filters match
    #   an evidence item when one of its linked controls matches all of them.
    #
    # @return [Types::ListEvidenceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEvidenceOutput#evidence #evidence} => Array&lt;Types::EvidenceSummary&gt;
    #   * {Types::ListEvidenceOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List evidence for a project
    #
    #   # Lists the valid evidence items collected for the payments-prod PCI-DSS assessment.
    #
    #   resp = client.list_evidence({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     filters: [
    #       {
    #         name: "status", 
    #         values: [
    #           "VALID", 
    #         ], 
    #       }, 
    #     ], 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     evidence: [
    #       {
    #         version: 1, 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #         linked_controls: [
    #           {
    #             control_id: "8.2.1", 
    #             framework: "AWS:PCI-DSS", 
    #             framework_version: "4", 
    #             link_source: "AUTO", 
    #           }, 
    #         ], 
    #         project: "payments-prod", 
    #         status: "VALID", 
    #         title: "PCI-DSS user access review.pdf", 
    #         updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_evidence({
    #     environment_arn: "EnvironmentArn", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #     project: "ProjectName", # required
    #     filters: [
    #       {
    #         name: "evidence-id", # required, accepts evidence-id, status, framework, framework-version, control-id, purpose, connection-type
    #         values: ["FilterValue"], # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.evidence #=> Array
    #   resp.evidence[0].evidence_id #=> String
    #   resp.evidence[0].version #=> Integer
    #   resp.evidence[0].title #=> String
    #   resp.evidence[0].project #=> String
    #   resp.evidence[0].created_at #=> Time
    #   resp.evidence[0].updated_at #=> Time
    #   resp.evidence[0].status #=> String, one of "VALID", "SCANNING", "QUARANTINED", "SCAN_FAILED", "NOT_AUTO_ANALYZED", "VALID_AUTO_ANALYZED"
    #   resp.evidence[0].linked_controls #=> Array
    #   resp.evidence[0].linked_controls[0].framework #=> String
    #   resp.evidence[0].linked_controls[0].framework_version #=> String
    #   resp.evidence[0].linked_controls[0].control_id #=> String
    #   resp.evidence[0].linked_controls[0].link_source #=> String, one of "AUTO", "MANUAL"
    #   resp.evidence[0].uploaded_by #=> String
    #   resp.evidence[0].connection_type #=> String, one of "s3", "github", "sharepoint"
    #   resp.evidence[0].link_mode #=> String, one of "AUTO", "MANUAL", "DISABLED"
    #   resp.evidence[0].purpose #=> String, one of "CONTROL_EVIDENCE", "SCAN_EVIDENCE", "FRAMEWORK_SOURCE"
    #   resp.evidence[0].last_auto_analysis_started_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEvidence AWS API Documentation
    #
    # @overload list_evidence(params = {})
    # @param [Hash] params ({})
    def list_evidence(params = {}, options = {})
      req = build_request(:list_evidence, params)
      req.send_request(options)
    end

    # Lists the annotations on one version of a piece of evidence within a
    # project, paginated.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The project scope for the annotation list. Each request is scoped to
    #   one project.
    #
    # @option params [required, String] :evidence_id
    #   The identifier of the evidence whose annotations are listed.
    #
    # @option params [required, Integer] :evidence_version
    #   The version number of the evidence whose annotations are listed.
    #   Required. The operation returns annotations for exactly one version.
    #   To retrieve annotations across all versions, call `ListEvidence` to
    #   get the available versions, then call this operation once for each
    #   version.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListEvidenceAnnotationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEvidenceAnnotationsOutput#annotations #annotations} => Array&lt;Types::AnnotationSummary&gt;
    #   * {Types::ListEvidenceAnnotationsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List annotations for an evidence version
    #
    #   # Lists the reviewer notes attached to one version of an evidence item during a PCI-DSS review.
    #
    #   resp = client.list_evidence_annotations({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     evidence_version: 1, 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     annotations: [
    #       {
    #         assessment_id: "1773480600000", 
    #         control_id: "8.2.1", 
    #         environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #         evidence_version: 1, 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         project: "payments-prod", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_evidence_annotations({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     evidence_id: "String", # required
    #     evidence_version: 1, # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.annotations #=> Array
    #   resp.annotations[0].environment #=> String
    #   resp.annotations[0].evidence_id #=> String
    #   resp.annotations[0].evidence_version #=> Integer
    #   resp.annotations[0].project #=> String
    #   resp.annotations[0].framework #=> String
    #   resp.annotations[0].framework_version #=> String
    #   resp.annotations[0].control_id #=> String
    #   resp.annotations[0].assessment_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEvidenceAnnotations AWS API Documentation
    #
    # @overload list_evidence_annotations(params = {})
    # @param [Hash] params ({})
    def list_evidence_annotations(params = {}, options = {})
      req = build_request(:list_evidence_annotations, params)
      req.send_request(options)
    end

    # Lists frameworks by type, with optional pagination. When `type` is
    # omitted, the operation returns both MANAGED and CUSTOM frameworks.
    #
    # @option params [String] :type
    #   The optional filter. Values are MANAGED, CUSTOM, or omit for both.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListFrameworksOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListFrameworksOutput#frameworks #frameworks} => Array&lt;Types::FrameworkSummary&gt;
    #   * {Types::ListFrameworksOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the managed frameworks in an environment
    #
    #   # Lists the AWS-managed frameworks available in a governance environment before starting an assessment. Omit the type
    #   # filter to page through custom frameworks as well.
    #
    #   resp = client.list_frameworks({
    #     type: "MANAGED", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     frameworks: [
    #       {
    #         type: "MANAGED", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         status: "ACTIVE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_frameworks({
    #     type: "MANAGED", # accepts MANAGED, CUSTOM
    #     environment_arn: "EnvironmentArn", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.frameworks #=> Array
    #   resp.frameworks[0].type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.frameworks[0].framework #=> String
    #   resp.frameworks[0].environment #=> String
    #   resp.frameworks[0].framework_version #=> String
    #   resp.frameworks[0].title #=> String
    #   resp.frameworks[0].status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListFrameworks AWS API Documentation
    #
    # @overload list_frameworks(params = {})
    # @param [Hash] params ({})
    def list_frameworks(params = {}, options = {})
      req = build_request(:list_frameworks, params)
      req.send_request(options)
    end

    # Lists the invitations addressed to your account, across all
    # environments. This operation returns only the invitations sent to you.
    # You can optionally filter by status.
    #
    # @option params [String] :status
    #   The lifecycle state to filter results by. When specified, the
    #   operation returns only invitations in this state.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListInboundInvitationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListInboundInvitationsOutput#invitation_summaries #invitation_summaries} => Array&lt;Types::InboundInvitationSummary&gt;
    #   * {Types::ListInboundInvitationsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List invitations addressed to your account
    #
    #   # Lists pending invitations addressed to the payments team's member account across all governance environments.
    #
    #   resp = client.list_inbound_invitations({
    #     status: "PENDING", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     invitation_summaries: [
    #       {
    #         environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         expires_at: Time.parse("2026-03-21T09:30:00Z"), 
    #         status: "PENDING", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_inbound_invitations({
    #     status: "PENDING", # accepts PENDING, ACTIVE, REJECTED, REVOKED, EXPIRED
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.invitation_summaries #=> Array
    #   resp.invitation_summaries[0].environment_arn #=> String
    #   resp.invitation_summaries[0].status #=> String, one of "PENDING", "ACTIVE", "REJECTED", "REVOKED", "EXPIRED"
    #   resp.invitation_summaries[0].expires_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListInboundInvitations AWS API Documentation
    #
    # @overload list_inbound_invitations(params = {})
    # @param [Hash] params ({})
    def list_inbound_invitations(params = {}, options = {})
      req = build_request(:list_inbound_invitations, params)
      req.send_request(options)
    end

    # Lists the invitations that you extended from an environment you own.
    # Supports pagination and an optional status filter.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [String] :status
    #   The lifecycle state to filter results by. When specified, the
    #   operation returns only invitations in this state.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListOutboundInvitationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListOutboundInvitationsOutput#invitation_summaries #invitation_summaries} => Array&lt;Types::InvitationSummary&gt;
    #   * {Types::ListOutboundInvitationsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List invitations from an owned environment
    #
    #   # Lists the invitations the payments team extended from its governance environment to customer accounts.
    #
    #   resp = client.list_outbound_invitations({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     status: "ACTIVE", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     invitation_summaries: [
    #       {
    #         invitee_account_id: "444455556666", 
    #         status: "ACTIVE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_outbound_invitations({
    #     environment_arn: "EnvironmentArn", # required
    #     status: "PENDING", # accepts PENDING, ACTIVE, REJECTED, REVOKED, EXPIRED
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.invitation_summaries #=> Array
    #   resp.invitation_summaries[0].invitee_account_id #=> String
    #   resp.invitation_summaries[0].status #=> String, one of "PENDING", "ACTIVE", "REJECTED", "REVOKED", "EXPIRED"
    #   resp.invitation_summaries[0].expires_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListOutboundInvitations AWS API Documentation
    #
    # @overload list_outbound_invitations(params = {})
    # @param [Hash] params ({})
    def list_outbound_invitations(params = {}, options = {})
      req = build_request(:list_outbound_invitations, params)
      req.send_request(options)
    end

    # Lists permission set assignments for an environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListPermissionSetAssignmentsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPermissionSetAssignmentsOutput#assignments #assignments} => Array&lt;Types::PermissionSetAssignment&gt;
    #   * {Types::ListPermissionSetAssignmentsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List permission set assignments
    #
    #   # Lists the permission set assignments in the environment to audit who has access to the payments-prod project during the
    #   # PCI-DSS assessment.
    #
    #   resp = client.list_permission_set_assignments({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assignments: [
    #       {
    #         assignment_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE99999", 
    #         created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #         permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #         principal_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE12345", 
    #         principal_type: "USER", 
    #         scope_id: "payments-prod", 
    #         scope_type: "PROJECT", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_permission_set_assignments({
    #     environment_arn: "EnvironmentArn", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.assignments #=> Array
    #   resp.assignments[0].assignment_id #=> String
    #   resp.assignments[0].principal_type #=> String, one of "USER", "GROUP"
    #   resp.assignments[0].principal_id #=> String
    #   resp.assignments[0].permission_set_id #=> String
    #   resp.assignments[0].scope_type #=> String, one of "ENVIRONMENT", "PROJECT"
    #   resp.assignments[0].scope_id #=> String
    #   resp.assignments[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListPermissionSetAssignments AWS API Documentation
    #
    # @overload list_permission_set_assignments(params = {})
    # @param [Hash] params ({})
    def list_permission_set_assignments(params = {}, options = {})
      req = build_request(:list_permission_set_assignments, params)
      req.send_request(options)
    end

    # Lists permission sets for an environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListPermissionSetsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPermissionSetsOutput#permission_sets #permission_sets} => Array&lt;Types::PermissionSetSummary&gt;
    #   * {Types::ListPermissionSetsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List permission sets
    #
    #   # Lists the permission sets defined in the environment to review who can be granted access during the PCI-DSS assessment.
    #
    #   resp = client.list_permission_sets({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     permission_sets: [
    #       {
    #         name: "Payments Auditor", 
    #         permission_count: 2, 
    #         permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_permission_sets({
    #     environment_arn: "EnvironmentArn", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.permission_sets #=> Array
    #   resp.permission_sets[0].permission_set_id #=> String
    #   resp.permission_sets[0].name #=> String
    #   resp.permission_sets[0].permission_count #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListPermissionSets AWS API Documentation
    #
    # @overload list_permission_sets(params = {})
    # @param [Hash] params ({})
    def list_permission_sets(params = {}, options = {})
      req = build_request(:list_permission_sets, params)
      req.send_request(options)
    end

    # Lists all projects within a governance environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListProjectsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListProjectsOutput#projects #projects} => Array&lt;Types::ProjectSummary&gt;
    #   * {Types::ListProjectsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List projects
    #
    #   # Lists the projects in the governance environment so the payments team can find its payments-prod project.
    #
    #   resp = client.list_projects({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     max_results: 25, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     projects: [
    #       {
    #         project: "payments-prod", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_projects({
    #     environment_arn: "EnvironmentArn", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.projects #=> Array
    #   resp.projects[0].project #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListProjects AWS API Documentation
    #
    # @overload list_projects(params = {})
    # @param [Hash] params ({})
    def list_projects(params = {}, options = {})
      req = build_request(:list_projects, params)
      req.send_request(options)
    end

    # Lists tags for a resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @return [Types::ListTagsForResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceOutput#tags #tags} => Array&lt;Types::Tag&gt;
    #
    #
    # @example Example: List tags for a governance environment
    #
    #   # Lists the tags currently applied to the governance environment.
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     tags: [
    #       {
    #         key: "compliance-program", 
    #         value: "pci-dss", 
    #       }, 
    #       {
    #         key: "team", 
    #         value: "payments", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Array
    #   resp.tags[0].key #=> String
    #   resp.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Lists task history across assessments for a given task, ordered by
    # most recent first.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :task_id
    #   The identifier of the task.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListTaskHistoryOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTaskHistoryOutput#history #history} => Array&lt;Types::TaskHistoryEntry&gt;
    #   * {Types::ListTaskHistoryOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List a task's history
    #
    #   # Lists the history of the unique-user-ID task to show how it progressed across the payments-prod PCI-DSS assessments.
    #
    #   resp = client.list_task_history({
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #     task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     history: [
    #       {
    #         comment: "Updated fields: status", 
    #         modified_by: "Customer", 
    #         updated_at: Time.parse("2026-03-15T14:45:00Z"), 
    #       }, 
    #       {
    #         comment: "Created task: Assign unique user IDs for payments-prod database access", 
    #         modified_by: "Assessment 1773480600000", 
    #         updated_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_task_history({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     task_id: "TaskId", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.history #=> Array
    #   resp.history[0].comment #=> String
    #   resp.history[0].modified_by #=> String
    #   resp.history[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTaskHistory AWS API Documentation
    #
    # @overload list_task_history(params = {})
    # @param [Hash] params ({})
    def list_task_history(params = {}, options = {})
      req = build_request(:list_task_history, params)
      req.send_request(options)
    end

    # Lists all tasks within a governance environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The project to list tasks for. Each request is scoped to one project.
    #
    # @option params [Array<Types::TaskFilter>] :filters
    #   The response filter criteria. Optional. See `TaskFilterName` for the
    #   filterable attributes. A result must match every attribute you name,
    #   and matches if it equals any of the values you give for that
    #   attribute. Omitting `filters` returns every task in the project.
    #
    #   A single-valued criterion for `framework`, `framework-version`, or
    #   `control-id` narrows the results when every broader component is also
    #   supplied. When a broader component is absent, the criterion is applied
    #   to the returned results.
    #
    #   An `assessment-id` criterion returns the task history for that
    #   assessment. It accepts one value and requires single-valued
    #   `framework`, `framework-version`, and `control-id` criteria alongside
    #   it.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the next
    #   page.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are no
    #   more results to return.
    #
    # @return [Types::ListTasksOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTasksOutput#tasks #tasks} => Array&lt;Types::TaskSummary&gt;
    #   * {Types::ListTasksOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List open tasks in a project
    #
    #   # Lists the open tasks in the payments-prod project so the team can see the remaining PCI-DSS remediation work.
    #
    #   resp = client.list_tasks({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     filters: [
    #       {
    #         name: "status", 
    #         values: [
    #           "OPEN", 
    #         ], 
    #       }, 
    #     ], 
    #     max_results: 20, 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     tasks: [
    #       {
    #         control_id: "8.2.1", 
    #         created_by: "Assurance", 
    #         due_at: Time.parse("2026-03-21T09:30:00Z"), 
    #         environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #         priority: "HIGH", 
    #         project: "payments-prod", 
    #         status: "OPEN", 
    #         task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #         title: "Assign unique user IDs for payments-prod database access", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tasks({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     filters: [
    #       {
    #         name: "framework", # required, accepts framework, framework-version, control-id, task-id, status, priority, assessment-id
    #         values: ["FilterValue"], # required
    #       },
    #     ],
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.tasks #=> Array
    #   resp.tasks[0].environment #=> String
    #   resp.tasks[0].project #=> String
    #   resp.tasks[0].framework #=> String
    #   resp.tasks[0].framework_version #=> String
    #   resp.tasks[0].control_id #=> String
    #   resp.tasks[0].task_id #=> String
    #   resp.tasks[0].title #=> String
    #   resp.tasks[0].status #=> String, one of "OPEN", "PENDING", "COMPLETED", "CANCELLED"
    #   resp.tasks[0].created_by #=> String
    #   resp.tasks[0].assessment_id #=> String
    #   resp.tasks[0].due_at #=> Time
    #   resp.tasks[0].priority #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTasks AWS API Documentation
    #
    # @overload list_tasks(params = {})
    # @param [Hash] params ({})
    def list_tasks(params = {}, options = {})
      req = build_request(:list_tasks, params)
      req.send_request(options)
    end

    # Publishes a custom framework, transitioning its status from PENDING to
    # ACTIVE. You can enable only ACTIVE frameworks on an environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @return [Types::PublishFrameworkOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PublishFrameworkOutput#framework #framework} => Types::Framework
    #
    #
    # @example Example: Publish a custom framework
    #
    #   # Publishes a custom PCI-DSS framework so it can be enabled on the governance environment.
    #
    #   resp = client.publish_framework({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     framework: {
    #       type: "CUSTOM", 
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       description: "Custom control framework for the payments team PCI-DSS v4 assessment.", 
    #       environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       framework_name: "payments-pci-dss", 
    #       framework_version: "1.0", 
    #       status: "ACTIVE", 
    #       title: "Payments PCI-DSS v4 Framework", 
    #       updated_at: Time.parse("2026-03-14T10:15:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.publish_framework({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.framework.type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.framework.framework_name #=> String
    #   resp.framework.environment #=> String
    #   resp.framework.framework_version #=> String
    #   resp.framework.title #=> String
    #   resp.framework.description #=> String
    #   resp.framework.status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.framework.created_at #=> Time
    #   resp.framework.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PublishFramework AWS API Documentation
    #
    # @overload publish_framework(params = {})
    # @param [Hash] params ({})
    def publish_framework(params = {}, options = {})
      req = build_request(:publish_framework, params)
      req.send_request(options)
    end

    # Marks a control, or one of its requirements, as not applicable to a
    # project, or makes it applicable again. The decision applies only to
    # the specified project and framework version, which must be enabled in
    # the project.
    #
    # <note markdown="1"> Marking a control or requirement not applicable cancels its open
    # remediation tasks. Making it applicable again doesn't reopen them.
    #
    #  </note>
    #
    # If another request changes the same control at the same time, you
    # receive a `ConflictException`. Call `GetControlStatus` before you
    # retry.
    #
    # @option params [required, String] :environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The identifier of the control. The control must exist in the framework
    #   version.
    #
    # @option params [String] :requirement_id
    #   The identifier of a requirement of the control. Specify it to declare
    #   or remove a decision on that requirement only. Omit it to apply the
    #   decision to the whole control. If the requirement doesn't belong to
    #   the control, AWS Assurance returns a `ValidationException`.
    #
    # @option params [required, String] :type
    #   The decision to declare. Specify one of the following values:
    #
    #   * `NOT_APPLICABLE` – Excludes the control or requirement from the
    #     project's outcome. Requires a `justification`. If a decision
    #     already exists, the new justification replaces it, and AWS Assurance
    #     updates `declaredBy` and `declaredAt`.
    #
    #   * `NONE` – Removes the current decision on the specified control or
    #     requirement. If you remove the decision on a control, the decisions
    #     on its individual requirements stay in place. A requirement stays
    #     not applicable while its control is not applicable.
    #
    # @option params [String] :justification
    #   The reason that the control or requirement doesn't apply to the
    #   project. AWS Assurance keeps it as evidence for the decision. Required
    #   when `type` is `NOT_APPLICABLE`, and must contain 1–1,024 characters
    #   that aren't all whitespace. Omit it when `type` is `NONE`.
    #
    # @return [Types::PutControlStatusOverrideOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutControlStatusOverrideOutput#status_override #status_override} => Types::StatusOverride
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_control_status_override({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     requirement_id: "RequirementId",
    #     type: "NOT_APPLICABLE", # required, accepts NOT_APPLICABLE, NONE
    #     justification: "Justification",
    #   })
    #
    # @example Response structure
    #
    #   resp.status_override.type #=> String, one of "NOT_APPLICABLE", "NONE"
    #   resp.status_override.justification #=> String
    #   resp.status_override.declared_by #=> String
    #   resp.status_override.declared_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PutControlStatusOverride AWS API Documentation
    #
    # @overload put_control_status_override(params = {})
    # @param [Hash] params ({})
    def put_control_status_override(params = {}, options = {})
      req = build_request(:put_control_status_override, params)
      req.send_request(options)
    end

    # Adds evidence to support a compliance assessment. To add a new version
    # of existing evidence, specify `evidenceId`.
    #
    # Provide either the file content in `content` or a link to the document
    # in `reference`, but not both.
    #
    # @option params [required, String] :environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #
    # @option params [String, StringIO, File] :content
    #   The file content. Required for a direct upload. You can't specify
    #   both `content` and `reference`.
    #
    # @option params [String] :title
    #   The title of the evidence. When you create new evidence, AWS Assurance
    #   derives the evidence ID from the title, in the form
    #   `assurance://{sanitized-title}`.
    #
    #   Required when you specify `content`. Optional when you specify
    #   `reference`. If you omit it, AWS Assurance uses the name of the
    #   referenced document.
    #
    # @option params [String] :description
    #   The optional description of the evidence.
    #
    # @option params [String] :evidence_id
    #   The ID of existing evidence. Specify it to add a new version of that
    #   evidence. Omit it to create new evidence.
    #
    # @option params [String] :content_mime_type
    #   The declared Multipurpose Internet Mail Extensions (MIME) type of the
    #   file, for example `application/pdf`. AWS Assurance checks the declared
    #   type against the actual file content. For the list of registered
    #   types, see [Media Types][1] on the IANA website.
    #
    #
    #
    #   [1]: https://www.iana.org/assignments/media-types/media-types.xhtml
    #
    # @option params [required, String] :project
    #   Project scope for the evidence.
    #
    # @option params [String] :reference
    #   A link to the document. You can't specify both `reference` and
    #   `content`. Supported formats:
    #
    #   * For a file in GitHub, a link in the form
    #     https://github.com/\{owner}/\{repo}/blob/\{ref}/\{path}.
    #
    #   * For a document in SharePoint, any link to the document in the form
    #     https://\{tenant}.sharepoint.com/\{path}, including a sharing link.
    #
    #   * For an object in Amazon S3, a URI in the form s3://\{bucket}/\{key}.
    #     The bucket must be the evidence bucket configured for the
    #     environment.
    #
    # @option params [String] :connection_id
    #   The ID of the connection to read `reference` through, as returned by
    #   `ListEnvironmentConnections`. Each new version of the document uses
    #   this connection too.
    #
    #   Use this parameter only with `reference`.
    #
    #   If you omit this parameter, the operation uses the single connection
    #   that can read the document. If the environment has more than one
    #   connection to the same provider, specify this parameter.
    #
    # @option params [Array<Types::ControlReference>] :control_references
    #   The controls to link the evidence to when you add it. You can specify
    #   control links only when `purpose` is `CONTROL_EVIDENCE`.
    #
    # @option params [String] :link_mode
    #   Specifies whether AWS Assurance analyzes the evidence and links it to
    #   relevant controls. A link shows that the evidence is relevant to a
    #   control, not that you meet the control. An assessment determines
    #   whether you meet the control. Specify one of the following values:
    #
    #   * `AUTO` – AWS Assurance analyzes the evidence and adds control links.
    #
    #   * `MANUAL` – AWS Assurance doesn't analyze the evidence. You add
    #     control links yourself.
    #
    #   Automatic linking is available only to some accounts during the
    #   preview. If you omit this parameter, the default is `AUTO` for those
    #   accounts and `MANUAL` for all other accounts. Evidence whose `purpose`
    #   isn't `CONTROL_EVIDENCE` always has the mode `DISABLED`, which means
    #   that it can't be linked to controls. You can't specify `AUTO` for
    #   that evidence.
    #
    # @option params [String] :purpose
    #   What the evidence is for. Specify one of the following values:
    #
    #   * `CONTROL_EVIDENCE` – Evidence that supports controls.
    #
    #   * `FRAMEWORK_SOURCE` – The document that you create a custom framework
    #     from. AWS Assurance never links this evidence to controls.
    #
    #   You can't specify `SCAN_EVIDENCE`. If you omit this parameter, a new
    #   version keeps the purpose of the existing evidence, and new evidence
    #   uses `CONTROL_EVIDENCE`. You can't change the purpose in a new
    #   version.
    #
    # @return [Types::PutEvidenceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutEvidenceOutput#evidence_id #evidence_id} => String
    #   * {Types::PutEvidenceOutput#version #version} => Integer
    #
    #
    # @example Example: Add evidence for an assessment
    #
    #   # Adds a user access review as evidence for the payments-prod PCI-DSS assessment.
    #
    #   resp = client.put_evidence({
    #     content: "JVBERi0xLjQK", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #     title: "PCI-DSS user access review.pdf", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     version: 1, 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_evidence({
    #     environment_arn: "EnvironmentArn", # required
    #     content: "data",
    #     title: "EvidenceTitle",
    #     description: "EvidenceDescription",
    #     evidence_id: "String",
    #     content_mime_type: "String",
    #     project: "ProjectName", # required
    #     reference: "EvidenceReference",
    #     connection_id: "ConnectionId",
    #     control_references: [
    #       {
    #         framework: "FrameworkName", # required
    #         framework_version: "FrameworkVersion", # required
    #         control_id: "ControlID", # required
    #       },
    #     ],
    #     link_mode: "AUTO", # accepts AUTO, MANUAL, DISABLED
    #     purpose: "CONTROL_EVIDENCE", # accepts CONTROL_EVIDENCE, SCAN_EVIDENCE, FRAMEWORK_SOURCE
    #   })
    #
    # @example Response structure
    #
    #   resp.evidence_id #=> String
    #   resp.version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PutEvidence AWS API Documentation
    #
    # @overload put_evidence(params = {})
    # @param [Hash] params ({})
    def put_evidence(params = {}, options = {})
      req = build_request(:put_evidence, params)
      req.send_request(options)
    end

    # Registers a member account of your organization as the delegated
    # administrator for AWS Assurance. The delegated administrator can then
    # manage organization-scoped environments together with the management
    # account.
    #
    # Only the management account of the organization can call this
    # operation.
    #
    # @option params [required, String] :account_id
    #   The 12-digit AWS account ID of the member account to register as the
    #   delegated administrator. The account must be an active member of the
    #   caller's organization.
    #
    # @return [Types::RegisterOrganizationDelegatedAdminOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RegisterOrganizationDelegatedAdminOutput#account_id #account_id} => String
    #   * {Types::RegisterOrganizationDelegatedAdminOutput#organization_id #organization_id} => String
    #
    #
    # @example Example: Register a delegated administrator
    #
    #   # Registers a member account as the AWS Assurance delegated administrator so it can help run the payments team's PCI-DSS
    #   # assessment across the organization.
    #
    #   resp = client.register_organization_delegated_admin({
    #     account_id: "444455556666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     account_id: "444455556666", 
    #     organization_id: "o-example12345", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.register_organization_delegated_admin({
    #     account_id: "AwsAccountId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.account_id #=> String
    #   resp.organization_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RegisterOrganizationDelegatedAdmin AWS API Documentation
    #
    # @overload register_organization_delegated_admin(params = {})
    # @param [Hash] params ({})
    def register_organization_delegated_admin(params = {}, options = {})
      req = build_request(:register_organization_delegated_admin, params)
      req.send_request(options)
    end

    # Rejects (declines) a pending invitation. Call this operation from the
    # invited account. This operation is idempotent—re-rejecting an already
    # REJECTED invitation has no effect.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment that sent the invitation.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Reject an invitation
    #
    #   # Declines a pending invitation to connect the account to the governance environment running the PCI-DSS assessment.
    #
    #   resp = client.reject_invitation({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reject_invitation({
    #     environment_arn: "EnvironmentArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RejectInvitation AWS API Documentation
    #
    # @overload reject_invitation(params = {})
    # @param [Hash] params ({})
    def reject_invitation(params = {}, options = {})
      req = build_request(:reject_invitation, params)
      req.send_request(options)
    end

    # Revokes a permission set assignment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :assignment_id
    #   The unique identifier of the permission set assignment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Revoke a permission set assignment
    #
    #   # Revokes the auditor's permission set assignment on the payments-prod project once the PCI-DSS assessment work is done.
    #
    #   resp = client.revoke_permission_set({
    #     assignment_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE99999", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.revoke_permission_set({
    #     environment_arn: "EnvironmentArn", # required
    #     assignment_id: "AssignmentId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RevokePermissionSet AWS API Documentation
    #
    # @overload revoke_permission_set(params = {})
    # @param [Hash] params ({})
    def revoke_permission_set(params = {}, options = {})
      req = build_request(:revoke_permission_set, params)
      req.send_request(options)
    end

    # Begins a new assessment for a control or framework.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [String] :context
    #   The optional user-provided context or guidance for the assessment
    #   evaluation.
    #
    # @return [Types::StartAssessmentOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartAssessmentOutput#assessment_id #assessment_id} => String
    #
    #
    # @example Example: Start a PCI-DSS assessment
    #
    #   # Begins a PCI-DSS 4.0 assessment for a control in the payments-prod project.
    #
    #   resp = client.start_assessment({
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     assessment_id: "1773480600000", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_assessment({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID",
    #     project: "ProjectName", # required
    #     context: "StartAssessmentInputContextString",
    #   })
    #
    # @example Response structure
    #
    #   resp.assessment_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartAssessment AWS API Documentation
    #
    # @overload start_assessment(params = {})
    # @param [Hash] params ({})
    def start_assessment(params = {}, options = {})
      req = build_request(:start_assessment, params)
      req.send_request(options)
    end

    # Starts preparing an assessment report for a framework in a project. To
    # check progress, call `GetAssessmentReportExport` until the export
    # status is `COMPLETED`. Then call `GetAssessmentReportContent` to get
    # the report.
    #
    # If an export for the same scope is already in progress, this operation
    # returns the identifier of that export instead of starting a new one.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment.
    #
    # @option params [required, String] :project
    #   The project the request is scoped to.
    #
    # @option params [required, String] :framework
    #   The name of the framework to report on.
    #
    # @option params [required, String] :framework_version
    #   The version of the framework.
    #
    # @option params [Array<String>] :control_ids
    #   The control to include in the report. To report on the whole
    #   framework, omit this parameter.
    #
    # @return [Types::StartAssessmentReportExportOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartAssessmentReportExportOutput#export_id #export_id} => String
    #
    #
    # @example Example: Start an assessment report export
    #
    #   resp = client.start_assessment_report_export({
    #     control_ids: [
    #       "8.2.1", 
    #     ], 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     export_id: "a3f29c1d4b5e4a7c8d9e1a2b3c4d5e6f", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_assessment_report_export({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_ids: ["ControlID"],
    #   })
    #
    # @example Response structure
    #
    #   resp.export_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartAssessmentReportExport AWS API Documentation
    #
    # @overload start_assessment_report_export(params = {})
    # @param [Hash] params ({})
    def start_assessment_report_export(params = {}, options = {})
      req = build_request(:start_assessment_report_export, params)
      req.send_request(options)
    end

    # Starts a query of the AWS API calls that an artificial intelligence
    # (AI) agent on Amazon Bedrock AgentCore Runtime made. Use the results
    # to audit which resources the agent touched in your account. Returns a
    # query ID. To check the status of the query and get its results, call
    # `GetResourceActivitiesQueryResults`.
    #
    # The agent runtime that you query must be in your AWS account.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of the environment to query in.
    #
    # @option params [required, String] :project
    #   The project to query in.
    #
    # @option params [required, String] :actor_arn
    #   The ARN of the agent runtime whose activity to query. The agent
    #   runtime must be in your AWS account.
    #
    # @option params [Time,DateTime,Date,Integer,String] :start_time
    #   The start of the time range to query, inclusive. The default is 24
    #   hours before the request.
    #
    # @option params [Time,DateTime,Date,Integer,String] :end_time
    #   The end of the time range to query, exclusive. The default is the time
    #   of the request.
    #
    # @option params [Array<String>] :aggregation_levels
    #   The ways to group the results. By default, the results include every
    #   grouping. Valid values:
    #
    #   * `ACTION` – Call counts for each AWS service and API action.
    #
    #   * `RESOURCE` – Call counts for each resource.
    #
    #   * `SESSION` – The agent sessions in the time range.
    #
    # @option params [Array<Types::ResourceActivitiesFilter>] :filters
    #   The filters to apply to the results. A result must match every filter.
    #   Within one filter, a result must match at least one of the values. If
    #   you don't specify any filters, the query returns all activity in the
    #   time range.
    #
    # @return [Types::StartResourceActivitiesQueryOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartResourceActivitiesQueryOutput#query_id #query_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_resource_activities_query({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     actor_arn: "ResourceArn", # required
    #     start_time: Time.now,
    #     end_time: Time.now,
    #     aggregation_levels: ["ACTION"], # accepts ACTION, RESOURCE, SESSION
    #     filters: [
    #       {
    #         name: "sessionId", # required, accepts sessionId
    #         values: ["AgentSessionId"], # required
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.query_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartResourceActivitiesQuery AWS API Documentation
    #
    # @overload start_resource_activities_query(params = {})
    # @param [Hash] params ({})
    def start_resource_activities_query(params = {}, options = {})
      req = build_request(:start_resource_activities_query, params)
      req.send_request(options)
    end

    # Adds or overwrites tags on a resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Array<Types::Tag>] :tags
    #   The tags attached to the resource, as key-value pairs.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Tag a governance environment
    #
    #   # Applies compliance-program and team tags to the governance environment so the payments team can track it alongside their
    #   # other resources.
    #
    #   resp = client.tag_resource({
    #     resource_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     tags: [
    #       {
    #         key: "compliance-program", 
    #         value: "pci-dss", 
    #       }, 
    #       {
    #         key: "team", 
    #         value: "payments", 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "ResourceArn", # required
    #     tags: [ # required
    #       {
    #         key: "TagKey", # required
    #         value: "TagValue", # required
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes tags from a resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to remove from the resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Remove a tag from a governance environment
    #
    #   # Removes the team tag from the governance environment when ownership of the environment changes.
    #
    #   resp = client.untag_resource({
    #     resource_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     tag_keys: [
    #       "team", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     resource_arn: "ResourceArn", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Modifies the content of an existing comment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [required, String] :comment_id
    #   The unique identifier of the comment.
    #
    # @option params [String] :content
    #   The replacement free-text content of the comment.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Update a comment on a control
    #
    #   # Revises an existing reviewer note on a control after the requested evidence is attached.
    #
    #   resp = client.update_comment({
    #     comment_id: "1773484200000", 
    #     content: "Evidence attached; the Q1 cardholder data environment scan is complete.", 
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_comment({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     comment_id: "CommentId", # required
    #     content: "CommentContent",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateComment AWS API Documentation
    #
    # @overload update_comment(params = {})
    # @param [Hash] params ({})
    def update_comment(params = {}, options = {})
      req = build_request(:update_comment, params)
      req.send_request(options)
    end

    # Updates a custom control. Supply only the fields you want to change;
    # the operation leaves omitted fields unchanged.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [String] :parent_control_id
    #   The identifier of the parent control group.
    #
    # @option params [String] :title
    #   The new display name for the control. Omit to leave it unchanged.
    #
    # @option params [String] :description
    #   The new description for the control. Omit to leave it unchanged.
    #
    # @option params [Array<Types::Requirement>] :requirements
    #   The replacement set of requirements. Supplying this replaces the
    #   control's existing requirements in full; omit to leave them
    #   unchanged.
    #
    # @option params [Integer] :display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #
    # @option params [Array<String>] :control_intents
    #   The technical control intents that classify how an assessment
    #   evaluates this leaf control. Supplying at least one intent makes the
    #   control eligible for automated scanning. Leaf controls only.
    #
    # @option params [String] :workflow_type
    #   The optional evaluation workflow type. When omitted and controlIntents
    #   are present, the service defaults this to automated-scan. Leaf
    #   controls only.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Update a control
    #
    #   # Revises the description of a custom control in the payments team's draft framework, before it is published, to clarify
    #   # what the payments-prod assessment will check for.
    #
    #   resp = client.update_control({
    #     control_id: "PAY-1.1", 
    #     description: "Requires cardholder data at rest to be encrypted with a customer-managed KMS key.", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_control({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     parent_control_id: "ControlID",
    #     title: "ControlTitle",
    #     description: "ControlDescription",
    #     requirements: [
    #       {
    #         id: "RequirementId", # required
    #         description: "RequirementDescription", # required
    #       },
    #     ],
    #     display_order: 1,
    #     control_intents: ["ControlIntent"],
    #     workflow_type: "automated-scan", # accepts automated-scan, document, hybrid
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateControl AWS API Documentation
    #
    # @overload update_control(params = {})
    # @param [Hash] params ({})
    def update_control(params = {}, options = {})
      req = build_request(:update_control, params)
      req.send_request(options)
    end

    # Updates a control group.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [String] :title
    #   The new display name for the control group. Omit to leave it
    #   unchanged.
    #
    # @option params [String] :description
    #   The new description for the control group. Omit to leave it unchanged.
    #
    # @option params [Integer] :display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Update a control group
    #
    #   # Renames a control group in the payments team's draft custom framework, before it is published, so its title reflects the
    #   # payments-prod scope.
    #
    #   resp = client.update_control_group({
    #     control_id: "PAY-1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #     title: "Payments data protection (payments-prod)", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_control_group({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     title: "ControlTitle",
    #     description: "ControlDescription",
    #     display_order: 1,
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateControlGroup AWS API Documentation
    #
    # @overload update_control_group(params = {})
    # @param [Hash] params ({})
    def update_control_group(params = {}, options = {})
      req = build_request(:update_control_group, params)
      req.send_request(options)
    end

    # Updates a governance environment.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [String] :description
    #   A description of the environment.
    #
    # @option params [Types::IdentityStoreUpdate] :identity_store
    #   The update to the identity store configuration. You can provide a new
    #   configuration or disable the identity store.
    #
    # @option params [String] :operator_role
    #   The IAM role that AWS Assurance assumes to issue temporary credentials
    #   to operators who use your application. The role's trust policy must
    #   allow the AWS Assurance service principal to call `sts:AssumeRole`.
    #
    # @option params [String] :kms_key_arn
    #   The ARN of the AWS KMS key that encrypts evidence. To change the key,
    #   specify a new ARN. To remove the key, specify an empty string.
    #
    # @option params [Array<String>] :regions
    #   The AWS Regions to evaluate across. Replaces existing list. Send empty
    #   list to revert to all generally available Regions in the partition.
    #
    # @option params [String] :environment_scope
    #   The set of AWS accounts this environment evaluates.
    #
    #   ORGANIZATION: convert the environment into an organization
    #   environment. Only valid when the environment is owned by the
    #   organization's management account and AWS Organizations trusted
    #   access for AWS Assurance is enabled; you must be in that organization.
    #   Idempotent when the scope is already ORGANIZATION.
    #
    #   SINGLE\_ACCOUNT: revert the environment to evaluating only its own
    #   account. This operation is idempotent when the scope is already
    #   SINGLE\_ACCOUNT. After this change, the environment no longer
    #   evaluates organization member accounts.
    #
    #   null or omitted: leaves the environment's scope unchanged.
    #
    # @option params [Types::OrganizationalUnitIdsUpdate] :organizational_unit_ids
    #   The replacement organizational unit scope for the environment. Provide
    #   a replacement list of organizational units, or set cleared to evaluate
    #   the entire organization. Only valid on an organization environment, or
    #   together with a scope change to ORGANIZATION. Null or omitted leaves
    #   organizational unit scoping unchanged.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Update a governance environment
    #
    #   # Updates the description of the payments team's governance environment.
    #
    #   resp = client.update_environment({
    #     description: "Governance environment for the payments team's PCI-DSS assessment (Q1 scope).", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_environment({
    #     environment_arn: "EnvironmentArn", # required
    #     description: "EnvironmentDescription",
    #     identity_store: {
    #       config: {
    #         instance_arn: "IdentityCenterInstanceArn", # required
    #         identity_center_role: "IamRoleArn", # required
    #       },
    #       disabled: false,
    #     },
    #     operator_role: "IamRoleArn",
    #     kms_key_arn: "OptionalKmsKeyArn",
    #     regions: ["AwsRegion"],
    #     environment_scope: "ORGANIZATION", # accepts ORGANIZATION, SINGLE_ACCOUNT
    #     organizational_unit_ids: {
    #       organizational_unit_ids: ["OrganizationalUnitId"],
    #       cleared: false,
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateEnvironment AWS API Documentation
    #
    # @overload update_environment(params = {})
    # @param [Hash] params ({})
    def update_environment(params = {}, options = {})
      req = build_request(:update_environment, params)
      req.send_request(options)
    end

    # Updates evidence metadata and manages control links (add or remove)
    # and re-analysis without creating a new evidence version.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :evidence_id
    #   The unique identifier of the evidence item.
    #
    # @option params [String] :title
    #   The optional new title.
    #
    # @option params [String] :description
    #   The optional new description.
    #
    # @option params [Array<Types::ControlReference>] :add_control_reference_links
    #   The control links to add.
    #
    # @option params [Array<Types::ControlReference>] :remove_control_reference_links
    #   The control links to remove. AWS Assurance doesn't suggest removed
    #   links again.
    #
    # @option params [String] :link_mode
    #   Controls whether AWS Assurance analyzes the latest version of the
    #   evidence again and suggests new control links. Specify one of the
    #   following values:
    #
    #   * `AUTO` – Starts an analysis. The analysis only adds links. It keeps
    #     existing links, and it doesn't suggest links that you removed.
    #
    #   * `MANUAL` – Doesn't run an analysis. This is the default if you omit
    #     this parameter.
    #
    #   You can't specify `DISABLED`. If an analysis that started less than
    #   10 minutes ago is still running, AWS Assurance returns a
    #   `ConflictException`. Other changes in the same request might already
    #   be applied, so it's safe to retry.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Link evidence to a control
    #
    #   # Links the user access review evidence to a PCI-DSS control in the payments-prod project.
    #
    #   resp = client.update_evidence({
    #     add_control_reference_links: [
    #       {
    #         control_id: "8.2.1", 
    #         framework: "AWS:PCI-DSS", 
    #         framework_version: "4", 
    #       }, 
    #     ], 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     evidence_id: "assurance://PCI-DSS-user-access-review.pdf", 
    #     project: "payments-prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_evidence({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     evidence_id: "UpdateEvidenceInputEvidenceIdString", # required
    #     title: "EvidenceTitle",
    #     description: "EvidenceDescription",
    #     add_control_reference_links: [
    #       {
    #         framework: "FrameworkName", # required
    #         framework_version: "FrameworkVersion", # required
    #         control_id: "ControlID", # required
    #       },
    #     ],
    #     remove_control_reference_links: [
    #       {
    #         framework: "FrameworkName", # required
    #         framework_version: "FrameworkVersion", # required
    #         control_id: "ControlID", # required
    #       },
    #     ],
    #     link_mode: "AUTO", # accepts AUTO, MANUAL, DISABLED
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateEvidence AWS API Documentation
    #
    # @overload update_evidence(params = {})
    # @param [Hash] params ({})
    def update_evidence(params = {}, options = {})
      req = build_request(:update_evidence, params)
      req.send_request(options)
    end

    # Updates the title or description of a custom framework. You cannot
    # change its name or version. You can update only custom frameworks;
    # managed frameworks are read-only.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [String] :title
    #   The human-readable title of the framework.
    #
    # @option params [String] :description
    #   A description of the framework.
    #
    # @return [Types::UpdateFrameworkOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateFrameworkOutput#framework #framework} => Types::Framework
    #
    #
    # @example Example: Update a custom framework
    #
    #   # Updates the title and description of a custom PCI-DSS framework.
    #
    #   resp = client.update_framework({
    #     description: "Updated custom control framework for the payments team PCI-DSS v4 assessment.", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "payments-pci-dss", 
    #     framework_version: "1.0", 
    #     title: "Payments PCI-DSS v4 Framework (2026)", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     framework: {
    #       type: "CUSTOM", 
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       description: "Updated custom control framework for the payments team PCI-DSS v4 assessment.", 
    #       environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       framework_name: "payments-pci-dss", 
    #       framework_version: "1.0", 
    #       status: "ACTIVE", 
    #       title: "Payments PCI-DSS v4 Framework (2026)", 
    #       updated_at: Time.parse("2026-03-14T11:00:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_framework({
    #     environment_arn: "EnvironmentArn", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     title: "FrameworkTitle",
    #     description: "FrameworkDescription",
    #   })
    #
    # @example Response structure
    #
    #   resp.framework.type #=> String, one of "MANAGED", "CUSTOM"
    #   resp.framework.framework_name #=> String
    #   resp.framework.environment #=> String
    #   resp.framework.framework_version #=> String
    #   resp.framework.title #=> String
    #   resp.framework.description #=> String
    #   resp.framework.status #=> String, one of "ACTIVE", "PENDING", "PRE_PROD"
    #   resp.framework.created_at #=> Time
    #   resp.framework.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateFramework AWS API Documentation
    #
    # @overload update_framework(params = {})
    # @param [Hash] params ({})
    def update_framework(params = {}, options = {})
      req = build_request(:update_framework, params)
      req.send_request(options)
    end

    # Updates an existing permission set. Omitted fields are left unchanged.
    # Returns no content; retrieve the updated attributes with
    # GetPermissionSet.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :permission_set_id
    #   The identifier of the permission set.
    #
    # @option params [String] :name
    #   The name of the permission set.
    #
    # @option params [String] :description
    #   A description of the permission set.
    #
    # @option params [Array<String>] :permissions
    #   The permissions granted by the permission set.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Update a permission set
    #
    #   # Upgrades the payments auditor permission set from reviewing assessments to running them.
    #
    #   resp = client.update_permission_set({
    #     description: "Access for the payments compliance team to run the PCI-DSS assessment and manage its projects.", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     permission_set_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE88888", 
    #     permissions: [
    #       "run_assessments", 
    #       "manage_projects", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_permission_set({
    #     environment_arn: "EnvironmentArn", # required
    #     permission_set_id: "PermissionSetId", # required
    #     name: "PermissionSetName",
    #     description: "PermissionSetDescription",
    #     permissions: ["Permission"],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdatePermissionSet AWS API Documentation
    #
    # @overload update_permission_set(params = {})
    # @param [Hash] params ({})
    def update_permission_set(params = {}, options = {})
      req = build_request(:update_permission_set, params)
      req.send_request(options)
    end

    # Updates an existing project. Omit any field to leave it unchanged.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [Array<String>] :resource_filters
    #   The filters that determine which resources are in scope.
    #
    # @return [Types::UpdateProjectOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateProjectOutput#project #project} => String
    #   * {Types::UpdateProjectOutput#resource_filters #resource_filters} => Array&lt;String&gt;
    #
    #
    # @example Example: Update a project
    #
    #   # Broadens the payments-prod project's scope to also include the account's S3 buckets during the PCI-DSS assessment.
    #
    #   resp = client.update_project({
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     project: "payments-prod", 
    #     resource_filters: [
    #       "tag:app=payments-prod", 
    #       "region:us-east-1 resourcetype:rds:db", 
    #       "region:us-east-1 resourcetype:s3:bucket", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     project: "payments-prod", 
    #     resource_filters: [
    #       "tag:app=payments-prod", 
    #       "region:us-east-1 resourcetype:rds:db", 
    #       "region:us-east-1 resourcetype:s3:bucket", 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_project({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     resource_filters: ["ResourceFilter"],
    #   })
    #
    # @example Response structure
    #
    #   resp.project #=> String
    #   resp.resource_filters #=> Array
    #   resp.resource_filters[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateProject AWS API Documentation
    #
    # @overload update_project(params = {})
    # @param [Hash] params ({})
    def update_project(params = {}, options = {})
      req = build_request(:update_project, params)
      req.send_request(options)
    end

    # Updates an existing task.
    #
    # @option params [required, String] :environment_arn
    #   The ARN of this governance environment.
    #
    # @option params [required, String] :project
    #   The name of the project.
    #
    # @option params [required, String] :framework
    #   The name of the compliance framework.
    #
    # @option params [required, String] :framework_version
    #   The version of the compliance framework.
    #
    # @option params [required, String] :control_id
    #   The control identifier. Optional. If omitted, the operation applies to
    #   the full framework.
    #
    # @option params [String] :assessment_id
    #   The identifier of the assessment.
    #
    # @option params [required, String] :task_id
    #   The identifier of the task.
    #
    # @option params [String] :status
    #   The lifecycle state to set on the task.
    #
    # @option params [Time,DateTime,Date,Integer,String] :due_at
    #   The new deadline for the task.
    #
    # @option params [String] :priority
    #   The relative priority of the item.
    #
    # @return [Types::UpdateTaskOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateTaskOutput#task #task} => Types::Task
    #
    #
    # @example Example: Mark a task complete
    #
    #   # Marks the task complete after the payments team replaces the shared database account with per-user IDs.
    #
    #   resp = client.update_task({
    #     control_id: "8.2.1", 
    #     environment_arn: "arn:aws:assurance:us-east-1:111122223333:environment/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     framework: "AWS:PCI-DSS", 
    #     framework_version: "4", 
    #     project: "payments-prod", 
    #     status: "COMPLETED", 
    #     task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     task: {
    #       control_id: "8.2.1", 
    #       created_at: Time.parse("2026-03-14T09:30:00Z"), 
    #       created_by: "Assurance", 
    #       description: "Replace the shared payments-prod database account with per-user IDs so every user is assigned a unique ID before access is granted.", 
    #       due_at: Time.parse("2026-03-21T09:30:00Z"), 
    #       environment: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #       framework: "AWS:PCI-DSS", 
    #       framework_version: "4", 
    #       priority: "HIGH", 
    #       project: "payments-prod", 
    #       status: "COMPLETED", 
    #       task_id: "a1b2c3d4-5678-90ab-cdef-EXAMPLE66666", 
    #       title: "Assign unique user IDs for payments-prod database access", 
    #       updated_at: Time.parse("2026-03-15T14:45:00Z"), 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_task({
    #     environment_arn: "EnvironmentArn", # required
    #     project: "ProjectName", # required
    #     framework: "FrameworkName", # required
    #     framework_version: "FrameworkVersion", # required
    #     control_id: "ControlID", # required
    #     assessment_id: "AssessmentId",
    #     task_id: "TaskId", # required
    #     status: "OPEN", # accepts OPEN, PENDING, COMPLETED, CANCELLED
    #     due_at: Time.now,
    #     priority: "HIGH", # accepts HIGH, MEDIUM, LOW
    #   })
    #
    # @example Response structure
    #
    #   resp.task.environment #=> String
    #   resp.task.project #=> String
    #   resp.task.framework #=> String
    #   resp.task.framework_version #=> String
    #   resp.task.control_id #=> String
    #   resp.task.task_id #=> String
    #   resp.task.title #=> String
    #   resp.task.description #=> String
    #   resp.task.status #=> String, one of "OPEN", "PENDING", "COMPLETED", "CANCELLED"
    #   resp.task.created_by #=> String
    #   resp.task.due_at #=> Time
    #   resp.task.priority #=> String, one of "HIGH", "MEDIUM", "LOW"
    #   resp.task.created_at #=> Time
    #   resp.task.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateTask AWS API Documentation
    #
    # @overload update_task(params = {})
    # @param [Hash] params ({})
    def update_task(params = {}, options = {})
      req = build_request(:update_task, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::Assurance')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-assurance'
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
