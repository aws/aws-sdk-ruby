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

module Aws::Context
  # An API client for Context.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::Context::Client.new(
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

    @identifier = :context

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
    add_plugin(Aws::Context::Plugins::Endpoints)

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
    #   @option options [Aws::Context::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::Context::EndpointParameters`.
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

    # Accepts a curation proposal and applies its change to the agent
    # context.
    #
    # @option params [required, String] :curation_proposal_id
    #   The ID of the proposal to accept.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context that the proposal belongs to, by its ID or ARN. If
    #   the proposal belongs to another agent context, the request fails with
    #   `ResourceNotFoundException`.
    #
    # @option params [required, String] :revision_id
    #   The revisionId the curator observed. A mismatch means a stale view.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. For 8 hours, a retry with the same token returns
    #   the proposal's current state, and the same token used with another
    #   proposal returns a `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::AcceptCurationProposalResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptCurationProposalResponse#change_set_id #change_set_id} => String
    #   * {Types::AcceptCurationProposalResponse#title #title} => String
    #   * {Types::AcceptCurationProposalResponse#generated_by #generated_by} => String
    #   * {Types::AcceptCurationProposalResponse#revision_id #revision_id} => String
    #   * {Types::AcceptCurationProposalResponse#status #status} => String
    #   * {Types::AcceptCurationProposalResponse#status_reason_code #status_reason_code} => String
    #   * {Types::AcceptCurationProposalResponse#access_control #access_control} => String
    #   * {Types::AcceptCurationProposalResponse#agent_context_id #agent_context_id} => String
    #   * {Types::AcceptCurationProposalResponse#expires_at #expires_at} => Time
    #   * {Types::AcceptCurationProposalResponse#created_at #created_at} => Time
    #   * {Types::AcceptCurationProposalResponse#updated_at #updated_at} => Time
    #   * {Types::AcceptCurationProposalResponse#status_reason #status_reason} => Types::StatusReason
    #   * {Types::AcceptCurationProposalResponse#id #id} => String
    #   * {Types::AcceptCurationProposalResponse#triggering_policies #triggering_policies} => Array&lt;Types::TriggeringPolicy&gt;
    #
    #
    # @example Example: Accept a curation proposal
    #
    #   # The following example accepts a curation proposal that is waiting for review, using the revisionId from
    #   # GetCurationProposal, so AWS Context applies its change set to the agent context.
    #
    #   resp = client.accept_curation_proposal({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     client_token: "5e2b8d14-6c3a-4f7e-9b1d-0a4c6e8f2b3d", 
    #     curation_proposal_id: "cp-dc0af01d4ca5847e27d63a3e30a0c9c6", 
    #     revision_id: "7f3c2a1e-9b4d-4e6f-8a0c-2d5e7b9f1a3c", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     access_control: "NO_ACL", 
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_id: "cs-8e1f3a5c7b9d4e2f6a0c1b3d5e7f9a2b", 
    #     created_at: Time.parse("2026-11-18T14:05:13Z"), 
    #     generated_by: "DATA_SOURCE_INGESTION", 
    #     id: "cp-dc0af01d4ca5847e27d63a3e30a0c9c6", 
    #     revision_id: "a9d1f3b5-7c2e-4a6b-8d0f-3e5a7c9b1d4f", 
    #     status: "APPROVED", 
    #     title: "Update 'orders' and 2 more entities, and 3 relationships", 
    #     triggering_policies: [
    #       {
    #         policy_id: "pol-6b8d0f2a4c1e4b7d9a3c5e7f1b3d5a8c", 
    #       }, 
    #     ], 
    #     updated_at: Time.parse("2026-11-19T09:30:41Z"), 
    #   }
    #
    # @example Example: Accept a curation proposal with a stale revision, which fails with ConflictException
    #
    #   # The following example fails with a ConflictException because the proposal changed after the caller read it, so the
    #   # revisionId in the request is no longer current.
    #
    #   resp = client.accept_curation_proposal({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     curation_proposal_id: "cp-dc0af01d4ca5847e27d63a3e30a0c9c6", 
    #     revision_id: "0b2d4f6a-8c1e-4b3d-a5f7-9c1e3a5b7d9f", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_curation_proposal({
    #     curation_proposal_id: "CurationProposalId", # required
    #     agent_context_id: "AgentContextIdentifier", # required
    #     revision_id: "CurationProposalRevision", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.change_set_id #=> String
    #   resp.title #=> String
    #   resp.generated_by #=> String, one of "DATA_SOURCE_EXTRACTION", "DATA_SOURCE_INGESTION", "ENTITY_RESOLUTION", "ONTOLOGY_GROUNDING", "TRACE_ANALYSIS", "IMPORT_DATA_DICTIONARY_TASK", "IMPORT_VERIFIED_QUERIES_TASK", "IMPORT_ONTOLOGY_TASK", "DIRECT_MODIFICATION"
    #   resp.revision_id #=> String
    #   resp.status #=> String, one of "PENDING_REVIEW", "APPROVED", "REJECTED", "SUPERSEDED", "FAILED", "PUBLISHING", "ARCHIVED"
    #   resp.status_reason_code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.agent_context_id #=> String
    #   resp.expires_at #=> Time
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.status_reason.code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.status_reason.message #=> String
    #   resp.id #=> String
    #   resp.triggering_policies #=> Array
    #   resp.triggering_policies[0].policy_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AcceptCurationProposal AWS API Documentation
    #
    # @overload accept_curation_proposal(params = {})
    # @param [Hash] params ({})
    def accept_curation_proposal(params = {}, options = {})
      req = build_request(:accept_curation_proposal, params)
      req.send_request(options)
    end

    # Retrieves ranked context from an agent context for a natural-language
    # question, in a single response. Send the question as a user message in
    # `messages` and read the ranked `retrievedContext`. AWS Context
    # searches and traverses the agent context for you until it has gathered
    # enough context or reaches `maxIterations`. Prefer this over
    # SearchAgentContext when finding the context needs more than one search
    # or hop. To stream progress and receive a generated answer, use
    # AgenticRetrieveStream.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to retrieve from, by its ID or ARN.
    #
    # @option params [required, Array<Types::Message>] :messages
    #   The conversation, as an ordered list of turns. A single-question
    #   caller sends one user message. The list carries multi-turn history so
    #   a follow-up resolves against earlier turns.
    #
    # @option params [String] :session_id
    #   Optional. A key that you supply to group related calls, for example
    #   the turns of one conversation, for trace storage and analysis.
    #   Grouping is per account, across agent contexts, so use a value that is
    #   unique to each conversation.
    #
    # @option params [Types::AnalysisConfiguration] :analysis_configuration
    #   Optional controls for post-call analysis of the retrieval: whether its
    #   trace is stored for analysis.
    #
    # @option params [Types::RetrievalConfiguration] :retrieval_configuration
    #   Optional bounds and configuration for the agent loop.
    #
    # @return [Types::AgenticRetrieveResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AgenticRetrieveResponse#retrieved_context #retrieved_context} => Array&lt;Types::RetrievedContext&gt;
    #   * {Types::AgenticRetrieveResponse#answer #answer} => String
    #   * {Types::AgenticRetrieveResponse#citations #citations} => Array&lt;Types::Citation&gt;
    #   * {Types::AgenticRetrieveResponse#authorization_required #authorization_required} => Types::AuthorizationRequired
    #
    #
    # @example Example: Retrieve context for a question about an agent context
    #
    #   # The following example asks which table holds customer orders and returns the retrieved context in a single response.
    #
    #   resp = client.agentic_retrieve({
    #     agent_context_id: "ac-0123456789abcdef0123456789abcdef", 
    #     messages: [
    #       {
    #         content: "Which table holds customer order data?", 
    #         role: "USER", 
    #       }, 
    #     ], 
    #     retrieval_configuration: {
    #       max_iterations: 10, 
    #     }, 
    #     session_id: "sales-analytics-chat-0001", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     retrieved_context: [
    #       {
    #         entity_type: "NODE", 
    #         node_id: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #         properties: {
    #           "name" => {
    #             string_value: "orders", 
    #           }, 
    #           "aws:context:connection-arns" => {
    #             string_value: "[\"arn:aws:context:us-east-1:111122223333:connection/conn-0123456789abcdef0123456789abcdef\"]", 
    #           }, 
    #           "createdAt" => {
    #             string_value: "2026-10-14T09:12:41Z", 
    #           }, 
    #           "databaseName" => {
    #             string_value: "sales_analytics", 
    #           }, 
    #           "nodeType" => {
    #             string_value: "AWS::CONTEXT::TABLE", 
    #           }, 
    #           "tableArn" => {
    #             string_value: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #           }, 
    #           "updatedAt" => {
    #             string_value: "2026-10-14T09:12:41Z", 
    #           }, 
    #         }, 
    #         summary: "AWS Glue table orders in the sales_analytics database.", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.agentic_retrieve({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     messages: [ # required
    #       {
    #         role: "USER", # required, accepts USER, ASSISTANT
    #         content: "MessageContent", # required
    #       },
    #     ],
    #     session_id: "SessionId",
    #     analysis_configuration: {
    #       emit_trace: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #     retrieval_configuration: {
    #       max_iterations: 1,
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.retrieved_context #=> Array
    #   resp.retrieved_context[0].node_id #=> String
    #   resp.retrieved_context[0].edge_id.from #=> String
    #   resp.retrieved_context[0].edge_id.to #=> String
    #   resp.retrieved_context[0].document_id #=> String
    #   resp.retrieved_context[0].entity_type #=> String, one of "NODE", "EDGE", "DOCUMENT"
    #   resp.retrieved_context[0].summary #=> String
    #   resp.retrieved_context[0].content.byte_content #=> String
    #   resp.retrieved_context[0].content.text #=> String
    #   resp.retrieved_context[0].content.mime_type #=> String
    #   resp.retrieved_context[0].properties #=> Hash
    #   resp.retrieved_context[0].properties["MetadataKey"].string_value #=> String
    #   resp.retrieved_context[0].properties["MetadataKey"].int_value #=> Integer
    #   resp.retrieved_context[0].properties["MetadataKey"].long_value #=> Integer
    #   resp.retrieved_context[0].properties["MetadataKey"].bool_value #=> Boolean
    #   resp.retrieved_context[0].properties["MetadataKey"].float_value #=> Float
    #   resp.retrieved_context[0].properties["MetadataKey"].double_value #=> Float
    #   resp.retrieved_context[0].properties["MetadataKey"].string_list_value #=> Array
    #   resp.retrieved_context[0].properties["MetadataKey"].string_list_value[0] #=> String
    #   resp.retrieved_context[0].properties["MetadataKey"].int_list_value #=> Array
    #   resp.retrieved_context[0].properties["MetadataKey"].int_list_value[0] #=> Integer
    #   resp.retrieved_context[0].properties["MetadataKey"].long_list_value #=> Array
    #   resp.retrieved_context[0].properties["MetadataKey"].long_list_value[0] #=> Integer
    #   resp.retrieved_context[0].properties["MetadataKey"].float_list_value #=> Array
    #   resp.retrieved_context[0].properties["MetadataKey"].float_list_value[0] #=> Float
    #   resp.retrieved_context[0].properties["MetadataKey"].double_list_value #=> Array
    #   resp.retrieved_context[0].properties["MetadataKey"].double_list_value[0] #=> Float
    #   resp.retrieved_context[0].properties["MetadataKey"].bool_list_value #=> Array
    #   resp.retrieved_context[0].properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   resp.answer #=> String
    #   resp.citations #=> Array
    #   resp.citations[0].start_index #=> Integer
    #   resp.citations[0].end_index #=> Integer
    #   resp.citations[0].references #=> Array
    #   resp.citations[0].references[0].node_id #=> String
    #   resp.citations[0].references[0].edge_id.from #=> String
    #   resp.citations[0].references[0].edge_id.to #=> String
    #   resp.citations[0].references[0].document_id #=> String
    #   resp.authorization_required.authorization_url #=> String
    #   resp.authorization_required.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieve AWS API Documentation
    #
    # @overload agentic_retrieve(params = {})
    # @param [Hash] params ({})
    def agentic_retrieve(params = {}, options = {})
      req = build_request(:agentic_retrieve, params)
      req.send_request(options)
    end

    # Answers a natural-language question against an agent context and
    # streams the work as it happens. The response is an event stream that
    # contains progress events while AWS Context searches the agent context,
    # the answer in chunks as it is generated, and a final result. The final
    # result contains the answer and the ranked retrieved context.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to retrieve from, by its ID or ARN.
    #
    # @option params [required, Array<Types::Message>] :messages
    #   The conversation, as an ordered list of turns. A single-question
    #   caller sends one user message. The list carries multi-turn history so
    #   a follow-up resolves against earlier turns.
    #
    # @option params [String] :session_id
    #   Optional. A key that you supply to group related calls, for example
    #   the turns of one conversation, for trace storage and analysis.
    #   Grouping is per account, across agent contexts, so use a value that is
    #   unique to each conversation.
    #
    # @option params [Types::AnalysisConfiguration] :analysis_configuration
    #   Optional controls for post-call analysis of the retrieval: whether its
    #   trace is stored for analysis. Trace events are streamed either way.
    #
    # @option params [Types::StreamRetrievalConfiguration] :retrieval_configuration
    #   Optional bounds and configuration for the agent loop.
    #
    # @return [Types::AgenticRetrieveStreamResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AgenticRetrieveStreamResponse#stream #stream} => Types::AgenticRetrieveStreamOutput
    #
    # @example EventStream Operation Example
    #
    #   # You can process the event once it arrives immediately, or wait until the
    #   # full response is complete and iterate through the eventstream enumerator.
    #
    #   # To interact with event immediately, you need to register agentic_retrieve_stream
    #   # with callbacks. Callbacks can be registered for specific events or for all
    #   # events, including error events.
    #
    #   # Callbacks can be passed into the `:event_stream_handler` option or within a
    #   # block statement attached to the #agentic_retrieve_stream call directly. Hybrid
    #   # pattern of both is also supported.
    #
    #   # `:event_stream_handler` option takes in either a Proc object or
    #   # Aws::Context::EventStreams::AgenticRetrieveStreamOutput object.
    #
    #   # Usage pattern a): Callbacks with a block attached to #agentic_retrieve_stream
    #   # Example for registering callbacks for all event types and an error event
    #   client.agentic_retrieve_stream(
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
    #   # Usage pattern b): Pass in `:event_stream_handler` for #agentic_retrieve_stream
    #   #  1) Create a Aws::Context::EventStreams::AgenticRetrieveStreamOutput object
    #   #  Example for registering callbacks with specific events
    #
    #   handler = Aws::Context::EventStreams::AgenticRetrieveStreamOutput.new
    #   handler.on_trace_event_event do |event|
    #     event # => Aws::Context::Types::traceEvent
    #   end
    #   handler.on_response_event_event do |event|
    #     event # => Aws::Context::Types::responseEvent
    #   end
    #   handler.on_result_event do |event|
    #     event # => Aws::Context::Types::result
    #   end
    #   handler.on_access_denied_exception_event do |event|
    #     event # => Aws::Context::Types::accessDeniedException
    #   end
    #   handler.on_resource_not_found_exception_event do |event|
    #     event # => Aws::Context::Types::resourceNotFoundException
    #   end
    #   handler.on_internal_server_exception_event do |event|
    #     event # => Aws::Context::Types::internalServerException
    #   end
    #
    #   client.agentic_retrieve_stream(
    #     # params inputs
    #     event_stream_handler: handler
    #   )
    #
    #   #  2) Use a Ruby Proc object
    #   #  Example for registering callbacks with specific events
    #   handler = Proc.new do |stream|
    #     stream.on_trace_event_event do |event|
    #       event # => Aws::Context::Types::traceEvent
    #     end
    #     stream.on_response_event_event do |event|
    #       event # => Aws::Context::Types::responseEvent
    #     end
    #     stream.on_result_event do |event|
    #       event # => Aws::Context::Types::result
    #     end
    #     stream.on_access_denied_exception_event do |event|
    #       event # => Aws::Context::Types::accessDeniedException
    #     end
    #     stream.on_resource_not_found_exception_event do |event|
    #       event # => Aws::Context::Types::resourceNotFoundException
    #     end
    #     stream.on_internal_server_exception_event do |event|
    #       event # => Aws::Context::Types::internalServerException
    #     end
    #   end
    #
    #   client.agentic_retrieve_stream(
    #     # params inputs
    #     event_stream_handler: handler
    #   )
    #
    #   #  Usage pattern c): Hybrid pattern of a) and b)
    #   handler = Aws::Context::EventStreams::AgenticRetrieveStreamOutput.new
    #   handler.on_trace_event_event do |event|
    #     event # => Aws::Context::Types::traceEvent
    #   end
    #   handler.on_response_event_event do |event|
    #     event # => Aws::Context::Types::responseEvent
    #   end
    #   handler.on_result_event do |event|
    #     event # => Aws::Context::Types::result
    #   end
    #   handler.on_access_denied_exception_event do |event|
    #     event # => Aws::Context::Types::accessDeniedException
    #   end
    #   handler.on_resource_not_found_exception_event do |event|
    #     event # => Aws::Context::Types::resourceNotFoundException
    #   end
    #   handler.on_internal_server_exception_event do |event|
    #     event # => Aws::Context::Types::internalServerException
    #   end
    #
    #   client.agentic_retrieve_stream(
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
    #   resp.stream # => Enumerator
    #   # For parameter input example, please refer to following request syntax.
    #
    #
    # @example Example: Ask a question about an agent context
    #
    #   # The following example asks which table holds customer orders. The response is an event stream; this example shows only
    #   # its final result event, which carries the answer, the retrieved context, and a citation.
    #
    #   resp = client.agentic_retrieve_stream({
    #     agent_context_id: "ac-0123456789abcdef0123456789abcdef", 
    #     messages: [
    #       {
    #         content: "Which table holds customer order data?", 
    #         role: "USER", 
    #       }, 
    #     ], 
    #     retrieval_configuration: {
    #       max_iterations: 10, 
    #     }, 
    #     session_id: "sales-analytics-chat-0001", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     stream: {
    #       result: {
    #         answer: "Customer order data is in the orders table in the sales_analytics database. Each row records an order_id, a customer_id, an order_date, and an order_total.", 
    #         citations: [
    #           {
    #             end_index: 74, 
    #             references: [
    #               {
    #                 node_id: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #               }, 
    #             ], 
    #             start_index: 26, 
    #           }, 
    #         ], 
    #         retrieved_context: [
    #           {
    #             entity_type: "NODE", 
    #             node_id: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #             properties: {
    #               "name" => {
    #                 string_value: "orders", 
    #               }, 
    #               "aws:context:connection-arns" => {
    #                 string_value: "[\"arn:aws:context:us-east-1:111122223333:connection/conn-0123456789abcdef0123456789abcdef\"]", 
    #               }, 
    #               "createdAt" => {
    #                 string_value: "2026-10-14T09:12:41Z", 
    #               }, 
    #               "databaseName" => {
    #                 string_value: "sales_analytics", 
    #               }, 
    #               "nodeType" => {
    #                 string_value: "AWS::CONTEXT::TABLE", 
    #               }, 
    #               "tableArn" => {
    #                 string_value: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #               }, 
    #               "updatedAt" => {
    #                 string_value: "2026-10-14T09:12:41Z", 
    #               }, 
    #             }, 
    #             summary: "AWS Glue table orders in the sales_analytics database.", 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.agentic_retrieve_stream({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     messages: [ # required
    #       {
    #         role: "USER", # required, accepts USER, ASSISTANT
    #         content: "MessageContent", # required
    #       },
    #     ],
    #     session_id: "SessionId",
    #     analysis_configuration: {
    #       emit_trace: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #     retrieval_configuration: {
    #       max_iterations: 1,
    #     },
    #   })
    #
    # @example Response structure
    #
    #   # All events are available at resp.stream:
    #   resp.stream #=> Enumerator
    #   resp.stream.event_types #=> [:trace_event, :response_event, :result, :access_denied_exception, :resource_not_found_exception, :internal_server_exception]
    #
    #   # For :trace_event event available at #on_trace_event_event callback and response eventstream enumerator:
    #   event.id #=> String
    #   event.occurred_at #=> Time
    #   event.attributes.step #=> String, one of "Planning", "Retrieval"
    #   event.attributes.status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED"
    #   event.attributes.message #=> String
    #   event.attributes.actions #=> Array
    #   event.attributes.actions[0].input_query #=> String
    #   event.attributes.actions[0].source_retrievers #=> Array
    #   event.attributes.actions[0].source_retrievers[0].identifier #=> String
    #   event.attributes.warnings #=> Array
    #   event.attributes.warnings[0].message #=> String
    #   event.attributes.failures #=> Array
    #   event.attributes.failures[0].message #=> String
    #
    #   # For :response_event event available at #on_response_event_event callback and response eventstream enumerator:
    #   event.text #=> String
    #
    #   # For :result event available at #on_result_event callback and response eventstream enumerator:
    #   event.retrieved_context #=> Array
    #   event.retrieved_context[0].node_id #=> String
    #   event.retrieved_context[0].edge_id.from #=> String
    #   event.retrieved_context[0].edge_id.to #=> String
    #   event.retrieved_context[0].document_id #=> String
    #   event.retrieved_context[0].entity_type #=> String, one of "NODE", "EDGE", "DOCUMENT"
    #   event.retrieved_context[0].summary #=> String
    #   event.retrieved_context[0].content.byte_content #=> String
    #   event.retrieved_context[0].content.text #=> String
    #   event.retrieved_context[0].content.mime_type #=> String
    #   event.retrieved_context[0].properties #=> Hash
    #   event.retrieved_context[0].properties["MetadataKey"].string_value #=> String
    #   event.retrieved_context[0].properties["MetadataKey"].int_value #=> Integer
    #   event.retrieved_context[0].properties["MetadataKey"].long_value #=> Integer
    #   event.retrieved_context[0].properties["MetadataKey"].bool_value #=> Boolean
    #   event.retrieved_context[0].properties["MetadataKey"].float_value #=> Float
    #   event.retrieved_context[0].properties["MetadataKey"].double_value #=> Float
    #   event.retrieved_context[0].properties["MetadataKey"].string_list_value #=> Array
    #   event.retrieved_context[0].properties["MetadataKey"].string_list_value[0] #=> String
    #   event.retrieved_context[0].properties["MetadataKey"].int_list_value #=> Array
    #   event.retrieved_context[0].properties["MetadataKey"].int_list_value[0] #=> Integer
    #   event.retrieved_context[0].properties["MetadataKey"].long_list_value #=> Array
    #   event.retrieved_context[0].properties["MetadataKey"].long_list_value[0] #=> Integer
    #   event.retrieved_context[0].properties["MetadataKey"].float_list_value #=> Array
    #   event.retrieved_context[0].properties["MetadataKey"].float_list_value[0] #=> Float
    #   event.retrieved_context[0].properties["MetadataKey"].double_list_value #=> Array
    #   event.retrieved_context[0].properties["MetadataKey"].double_list_value[0] #=> Float
    #   event.retrieved_context[0].properties["MetadataKey"].bool_list_value #=> Array
    #   event.retrieved_context[0].properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   event.answer #=> String
    #   event.citations #=> Array
    #   event.citations[0].start_index #=> Integer
    #   event.citations[0].end_index #=> Integer
    #   event.citations[0].references #=> Array
    #   event.citations[0].references[0].node_id #=> String
    #   event.citations[0].references[0].edge_id.from #=> String
    #   event.citations[0].references[0].edge_id.to #=> String
    #   event.citations[0].references[0].document_id #=> String
    #
    #   # For :access_denied_exception event available at #on_access_denied_exception_event callback and response eventstream enumerator:
    #   event.message #=> String
    #
    #   # For :resource_not_found_exception event available at #on_resource_not_found_exception_event callback and response eventstream enumerator:
    #   event.message #=> String
    #   event.resource_id #=> String
    #   event.resource_type #=> String, one of "agent-context", "connection", "curation-policy", "evaluation", "ontology", "ontology-induction", "resource-policy"
    #
    #   # For :internal_server_exception event available at #on_internal_server_exception_event callback and response eventstream enumerator:
    #   event.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveStream AWS API Documentation
    #
    # @overload agentic_retrieve_stream(params = {})
    # @param [Hash] params ({})
    def agentic_retrieve_stream(params = {}, options = {})
      params = params.dup
      event_stream_handler = case handler = params.delete(:event_stream_handler)
        when EventStreams::AgenticRetrieveStreamOutput then handler
        when Proc then EventStreams::AgenticRetrieveStreamOutput.new.tap(&handler)
        when nil then EventStreams::AgenticRetrieveStreamOutput.new
        else
          msg = "expected :event_stream_handler to be a block or "\
                "instance of Aws::Context::EventStreams::AgenticRetrieveStreamOutput"\
                ", got `#{handler.inspect}` instead"
          raise ArgumentError, msg
        end

      yield(event_stream_handler) if block_given?

      req = build_request(:agentic_retrieve_stream, params)

      req.context[:event_stream_handler] = event_stream_handler
      req.handlers.add(Aws::Binary::DecodeHandler, priority: 95)

      req.send_request(options)
    end

    # Associates a curation policy with an agent context. The agent context
    # enforces the policy's latest published version, including versions
    # published later. Returns the association.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context, by its ID or ARN.
    #
    # @option params [required, String] :curation_policy_id
    #   The ID of the curation policy to associate with the agent context. If
    #   the policy doesn't exist in your account, the request fails with
    #   `ResourceNotFoundException`. If it was deleted, the request fails with
    #   `ConflictException`.
    #
    # @return [Types::AssociateCurationPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateCurationPolicyResponse#agent_context_id #agent_context_id} => String
    #   * {Types::AssociateCurationPolicyResponse#curation_policy_id #curation_policy_id} => String
    #
    #
    # @example Example: Associate a curation policy with an agent context
    #
    #   # The following example associates a curation policy with an agent context, which then enforces the policy's latest
    #   # published version.
    #
    #   resp = client.associate_curation_policy({
    #     agent_context_id: "ac-a1b2c3d4e5f64a7b8c9d0e1f2a3b4c5d", 
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     agent_context_id: "ac-a1b2c3d4e5f64a7b8c9d0e1f2a3b4c5d", 
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_curation_policy({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     curation_policy_id: "CurationPolicyId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_context_id #=> String
    #   resp.curation_policy_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AssociateCurationPolicy AWS API Documentation
    #
    # @overload associate_curation_policy(params = {})
    # @param [Hash] params ({})
    def associate_curation_policy(params = {}, options = {})
      req = build_request(:associate_curation_policy, params)
      req.send_request(options)
    end

    # Cancels an ontology induction that is still `INDUCING`. The
    # induction's status changes to `CANCELLED`, and no ontology is
    # created.
    #
    # @option params [required, String] :ontology_induction_id
    #   The ID or Amazon Resource Name (ARN) of the ontology induction to
    #   cancel.
    #
    # @return [Types::CancelOntologyInductionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelOntologyInductionResponse#id #id} => String
    #   * {Types::CancelOntologyInductionResponse#arn #arn} => String
    #   * {Types::CancelOntologyInductionResponse#status #status} => String
    #
    #
    # @example Example: Cancel an ontology induction
    #
    #   # The following example cancels an ontology induction that is still INDUCING, so no ontology is created.
    #
    #   resp = client.cancel_ontology_induction({
    #     ontology_induction_id: "oi-9e8d7c6b5a4f4e3d8c2b1a0f9e8d7c6b", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:context:us-east-1:111122223333:ontology-induction/oi-9e8d7c6b5a4f4e3d8c2b1a0f9e8d7c6b", 
    #     id: "oi-9e8d7c6b5a4f4e3d8c2b1a0f9e8d7c6b", 
    #     status: "CANCELLED", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_ontology_induction({
    #     ontology_induction_id: "OntologyInductionIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.status #=> String, one of "INDUCING", "DRAFT", "FAILED", "CANCELLED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CancelOntologyInduction AWS API Documentation
    #
    # @overload cancel_ontology_induction(params = {})
    # @param [Hash] params ({})
    def cancel_ontology_induction(params = {}, options = {})
      req = build_request(:cancel_ontology_induction, params)
      req.send_request(options)
    end

    # Cancels a task that is `PENDING` or `IN_PROGRESS`. The task moves to
    # `CANCELLING`, and then to `CANCELLED` when it stops. AWS Context keeps
    # the change sets that the task already created. Canceling a `CANCELLED`
    # task returns it unchanged. Canceling a `CANCELLING` task returns it
    # unchanged, unless the task's work has already stopped, in which case
    # the cancel completes and the task is returned as `CANCELLED`.
    # Canceling a `COMPLETED` or `FAILED` task fails with
    # `ConflictException`.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context, as an ID or ARN.
    #
    # @option params [required, String] :task_id
    #   The ID of the task to cancel.
    #
    # @return [Types::CancelTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelTaskResponse#id #id} => String
    #   * {Types::CancelTaskResponse#arn #arn} => String
    #   * {Types::CancelTaskResponse#agent_context_id #agent_context_id} => String
    #   * {Types::CancelTaskResponse#type #type} => String
    #   * {Types::CancelTaskResponse#status #status} => String
    #   * {Types::CancelTaskResponse#description #description} => String
    #   * {Types::CancelTaskResponse#created_at #created_at} => Time
    #   * {Types::CancelTaskResponse#updated_at #updated_at} => Time
    #   * {Types::CancelTaskResponse#status_reason_code #status_reason_code} => String
    #   * {Types::CancelTaskResponse#status_message #status_message} => String
    #   * {Types::CancelTaskResponse#statistics #statistics} => Types::TaskStatistics
    #   * {Types::CancelTaskResponse#input_configuration #input_configuration} => Types::TaskInputConfigurationSummary
    #   * {Types::CancelTaskResponse#outputs #outputs} => Array&lt;Types::TaskOutput&gt;
    #
    #
    # @example Example: Cancel a running task
    #
    #   # The following example cancels a verified queries import task that is in progress, which moves it to CANCELLING.
    #
    #   resp = client.cancel_task({
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     task_id: "task-2c7f5e9a1d3b4a68b4e2f0c9d8a7e153", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     type: "IMPORT_VERIFIED_QUERIES", 
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53/task/task-2c7f5e9a1d3b4a68b4e2f0c9d8a7e153", 
    #     created_at: Time.parse("2026-11-22T14:03:11Z"), 
    #     description: "Import verified sales queries", 
    #     id: "task-2c7f5e9a1d3b4a68b4e2f0c9d8a7e153", 
    #     input_configuration: {
    #       import_verified_queries: {
    #         documents: [
    #           {
    #             name: "verified-sales-queries.sql", 
    #             content_type: "SQL", 
    #             size_bytes: 18432, 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #     statistics: {
    #       number_of_change_sets_auto_approved: 0, 
    #       number_of_change_sets_created: 1, 
    #     }, 
    #     status: "CANCELLING", 
    #     updated_at: Time.parse("2026-11-22T14:05:47Z"), 
    #   }
    #
    # @example Example: Cancel a task that has already completed, which fails with ConflictException
    #
    #   # The following example tries to cancel a task that is COMPLETED, which fails with ConflictException.
    #
    #   resp = client.cancel_task({
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     task_id: "task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_task({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     task_id: "TaskId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.agent_context_id #=> String
    #   resp.type #=> String, one of "IMPORT_DATA_DICTIONARY", "IMPORT_VERIFIED_QUERIES", "IMPORT_ONTOLOGY"
    #   resp.status #=> String, one of "PENDING", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.description #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.status_reason_code #=> String, one of "GRAPH_NOT_ACTIVE", "ONTOLOGY_INVALID", "ONTOLOGY_IMPORT_UNAVAILABLE", "ONTOLOGY_ALREADY_IMPORTED"
    #   resp.status_message #=> String
    #   resp.statistics.number_of_documents_analyzed #=> Integer
    #   resp.statistics.number_of_change_sets_created #=> Integer
    #   resp.statistics.number_of_change_sets_auto_approved #=> Integer
    #   resp.input_configuration.import_data_dictionary.documents #=> Array
    #   resp.input_configuration.import_data_dictionary.documents[0].name #=> String
    #   resp.input_configuration.import_data_dictionary.documents[0].size_bytes #=> Integer
    #   resp.input_configuration.import_data_dictionary.documents[0].content_type #=> String, one of "CSV", "JSON", "YAML", "MARKDOWN", "SQL", "TXT"
    #   resp.input_configuration.import_verified_queries.documents #=> Array
    #   resp.input_configuration.import_verified_queries.documents[0].name #=> String
    #   resp.input_configuration.import_verified_queries.documents[0].size_bytes #=> Integer
    #   resp.input_configuration.import_verified_queries.documents[0].content_type #=> String, one of "CSV", "JSON", "YAML", "MARKDOWN", "SQL", "TXT"
    #   resp.input_configuration.import_ontology.ontologies #=> Array
    #   resp.input_configuration.import_ontology.ontologies[0].ontology_arn #=> String
    #   resp.input_configuration.import_ontology.ontologies[0].ontology_version #=> String
    #   resp.outputs #=> Array
    #   resp.outputs[0].change_set.change_set_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CancelTask AWS API Documentation
    #
    # @overload cancel_task(params = {})
    # @param [Hash] params ({})
    def cancel_task(params = {}, options = {})
      req = build_request(:cancel_task, params)
      req.send_request(options)
    end

    # Creates an agent context over one or more connections. Creation is
    # asynchronous. GetAgentContext returns its status.
    #
    # @option params [String] :client_token
    #   Client idempotency token. The AWS SDKs generate one when it is absent.
    #   An identical request with the same token returns the existing agent
    #   context. The same token with a different request returns
    #   ValidationException. `trustedIdentitySources` with the same entries in
    #   another order is the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :name
    #   Optional. The name of the agent context. If you omit it, the name is
    #   `default`. You can change it later with UpdateAgentContext.
    #
    # @option params [String] :description
    #   Optional human-readable description of the agent context. An empty
    #   string is the same as none.
    #
    # @option params [required, Array<Types::ConnectionMapping>] :connection_mappings
    #   The connection mappings for this agent context, up to 20.
    #   CreateAgentContext requires at least one: an empty list returns
    #   `ValidationException`. Each entry binds a connection to one or more
    #   ontologies, optionally scoped by a data filter, extraction depth, and
    #   path segments. Each referenced connection must exist, be owned by your
    #   account, and be `ACTIVE`. Order is significant. When several
    #   connections reach the same AWS Glue Data Catalog table, AWS Context
    #   tries the connection mapped first, with its own access, and then the
    #   next.
    #
    # @option params [Types::TraceAnalysisConfig] :trace_analysis_config
    #   The agent context's trace analysis settings. Optional. You can change
    #   it with UpdateAgentContext.
    #
    # @option params [Types::WorkforceSignInConfig] :workforce_sign_in_config
    #   Optional workforce sign-in settings. A config with `signInUrl` turns
    #   sign-in on (`status` defaults to ENABLED). `status` ENABLED without
    #   `signInUrl` is a ValidationException. You can change it with
    #   UpdateAgentContext.
    #
    # @option params [Types::EntityResolutionConfig] :entity_resolution_config
    #   Optional entity resolution settings. When the config or its `status`
    #   is absent, `status` reads ENABLED. You can change it with
    #   UpdateAgentContext.
    #
    # @option params [Array<Types::TrustedIdentitySource>] :trusted_identity_sources
    #   Optional identity sources to trust in addition to your account. At
    #   most 100 unique entries, each with exactly one member. Order is not
    #   significant. An empty list and an absent member are the same value:
    #   only your account is trusted. You can change it with
    #   UpdateAgentContext.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the agent context when you create it: up to 200 in the
    #   request, of which at most 50 can be user tags. Keys can't start with
    #   `aws:`. To add tags, you also need `context:TagResource` permission on
    #   the new agent context. If you specify more than 50 user tags, the
    #   request fails with `ServiceQuotaExceededException`, as on TagResource.
    #   If an AWS Organizations tag policy refuses a tag, the request fails
    #   with `ValidationException`.
    #
    # @option params [Array<String>] :curation_policy_ids
    #   Curation policies to associate with the new agent context, as IDs or
    #   ARNs, instead of the default curation policies. If you omit it or the
    #   list is empty, AWS Context associates the default curation policies.
    #   Each policy must be `ACTIVE` and owned by your account, and you need
    #   `context:AssociateCurationPolicy` permission on each. AWS Context
    #   checks both again on a `clientToken` retry. If a policy doesn't
    #   exist, the request fails with `ResourceNotFoundException`. If one has
    #   been deleted, it fails with `ConflictException`. Change the policies
    #   later with AssociateCurationPolicy and DisassociateCurationPolicy.
    #
    # @return [Types::CreateAgentContextResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAgentContextResponse#id #id} => String
    #   * {Types::CreateAgentContextResponse#arn #arn} => String
    #   * {Types::CreateAgentContextResponse#name #name} => String
    #   * {Types::CreateAgentContextResponse#description #description} => String
    #   * {Types::CreateAgentContextResponse#status #status} => String
    #   * {Types::CreateAgentContextResponse#created_at #created_at} => Time
    #   * {Types::CreateAgentContextResponse#updated_at #updated_at} => Time
    #   * {Types::CreateAgentContextResponse#connection_mappings #connection_mappings} => Array&lt;Types::ConnectionMapping&gt;
    #   * {Types::CreateAgentContextResponse#encryption_config #encryption_config} => Types::EncryptionConfig
    #   * {Types::CreateAgentContextResponse#trace_analysis_config #trace_analysis_config} => Types::TraceAnalysisConfig
    #   * {Types::CreateAgentContextResponse#workforce_sign_in_config #workforce_sign_in_config} => Types::WorkforceSignInConfig
    #   * {Types::CreateAgentContextResponse#entity_resolution_config #entity_resolution_config} => Types::EntityResolutionConfig
    #   * {Types::CreateAgentContextResponse#mcp_server_url #mcp_server_url} => String
    #   * {Types::CreateAgentContextResponse#trusted_identity_sources #trusted_identity_sources} => Array&lt;Types::TrustedIdentitySource&gt;
    #
    #
    # @example Example: Create an agent context
    #
    #   # The following example creates an agent context over one AWS Glue Data Catalog connection, scoped to the sales database
    #   # and mapped to the AWS managed Data ontology.
    #
    #   resp = client.create_agent_context({
    #     name: "sales-analytics", 
    #     client_token: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     connection_mappings: [
    #       {
    #         connection_id: "conn-7b1e4d9a2c6f4b08a3e5d1c9f2a6b4e7", 
    #         ontology_mappings: [
    #           {
    #             ontology_id: "arn:aws:context:us-east-1::ontology/data", 
    #           }, 
    #         ], 
    #         path_segments: [
    #           {
    #             id: "sales", 
    #             level: "glueDatabase", 
    #           }, 
    #         ], 
    #       }, 
    #     ], 
    #     description: "Sales pipeline and revenue tables for the analytics agents.", 
    #     tags: {
    #       "team" => "sales-analytics", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "sales-analytics", 
    #     arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     connection_mappings: [
    #       {
    #         type: "GLUE_DATA_CATALOG", 
    #         connection_id: "arn:aws:context:us-east-1:111122223333:connection/conn-7b1e4d9a2c6f4b08a3e5d1c9f2a6b4e7", 
    #         ontology_mappings: [
    #           {
    #             ontology_id: "arn:aws:context:us-east-1::ontology/data", 
    #           }, 
    #         ], 
    #         path_segments: [
    #           {
    #             id: "sales", 
    #             level: "glueDatabase", 
    #           }, 
    #         ], 
    #       }, 
    #     ], 
    #     created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #     description: "Sales pipeline and revenue tables for the analytics agents.", 
    #     encryption_config: {
    #       encryption_mode: "AWS_OWNED", 
    #     }, 
    #     entity_resolution_config: {
    #       status: "ENABLED", 
    #     }, 
    #     id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     status: "CREATING", 
    #     trace_analysis_config: {
    #       include_context_agent_traces: "ENABLED", 
    #       status: "DISABLED", 
    #     }, 
    #     updated_at: Time.parse("2026-11-02T17:30:00Z"), 
    #     workforce_sign_in_config: {
    #       status: "DISABLED", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_agent_context({
    #     client_token: "ClientToken",
    #     name: "ResourceName",
    #     description: "UserDefinedString",
    #     connection_mappings: [ # required
    #       {
    #         connection_id: "ConnectionIdentifier", # required
    #         ontology_mappings: [ # required
    #           {
    #             ontology_id: "OntologyIdentifier", # required
    #           },
    #         ],
    #         data_filter: {
    #           filters: [
    #             {
    #               file_type: "FileType",
    #               exclude_tags: ["TagString"],
    #               include_tags: ["TagString"],
    #               updated_after: Time.now,
    #               created_after: Time.now,
    #               max_document_size_bytes: 1,
    #             },
    #           ],
    #         },
    #         extraction_depth: "ExtractionDepth",
    #         path_segments: [
    #           {
    #             level: "PathSegmentValue", # required
    #             id: "PathSegmentIdValue", # required
    #           },
    #         ],
    #         type: "GLUE_DATA_CATALOG", # accepts GLUE_DATA_CATALOG, BEDROCK_KNOWLEDGE_BASE, DATABRICKS, SNOWFLAKE
    #       },
    #     ],
    #     trace_analysis_config: {
    #       status: "ENABLED", # accepts ENABLED, DISABLED
    #       trace_analysis_role: "RoleArn",
    #       include_context_agent_traces: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #     workforce_sign_in_config: {
    #       status: "ENABLED", # accepts ENABLED, DISABLED
    #       sign_in_url: "SignInUrl",
    #     },
    #     entity_resolution_config: {
    #       status: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #     trusted_identity_sources: [
    #       {
    #         identity_store_arn: "IdentityStoreArn",
    #         identity_provider_arn: "IamIdentityProviderArn",
    #       },
    #     ],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     curation_policy_ids: ["CurationPolicyIdentifier"],
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.connection_mappings #=> Array
    #   resp.connection_mappings[0].connection_id #=> String
    #   resp.connection_mappings[0].ontology_mappings #=> Array
    #   resp.connection_mappings[0].ontology_mappings[0].ontology_id #=> String
    #   resp.connection_mappings[0].data_filter.filters #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].file_type #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].exclude_tags #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].exclude_tags[0] #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].include_tags #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].include_tags[0] #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].updated_after #=> Time
    #   resp.connection_mappings[0].data_filter.filters[0].created_after #=> Time
    #   resp.connection_mappings[0].data_filter.filters[0].max_document_size_bytes #=> Integer
    #   resp.connection_mappings[0].extraction_depth #=> String
    #   resp.connection_mappings[0].path_segments #=> Array
    #   resp.connection_mappings[0].path_segments[0].level #=> String
    #   resp.connection_mappings[0].path_segments[0].id #=> String
    #   resp.connection_mappings[0].type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.encryption_config.encryption_mode #=> String, one of "AWS_OWNED", "CUSTOMER_MANAGED"
    #   resp.encryption_config.key_arn #=> String
    #   resp.trace_analysis_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.trace_analysis_config.trace_analysis_role #=> String
    #   resp.trace_analysis_config.include_context_agent_traces #=> String, one of "ENABLED", "DISABLED"
    #   resp.workforce_sign_in_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.workforce_sign_in_config.sign_in_url #=> String
    #   resp.entity_resolution_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.mcp_server_url #=> String
    #   resp.trusted_identity_sources #=> Array
    #   resp.trusted_identity_sources[0].identity_store_arn #=> String
    #   resp.trusted_identity_sources[0].identity_provider_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateAgentContext AWS API Documentation
    #
    # @overload create_agent_context(params = {})
    # @param [Hash] params ({})
    def create_agent_context(params = {}, options = {})
      req = build_request(:create_agent_context, params)
      req.send_request(options)
    end

    # Proposes a change to an agent context, as ChangeSetOperation items
    # (the same items that ListChangeSetOperations returns), each setting
    # one of `put`, `update`, or `delete`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. A retry with the same token returns the same
    #   change set.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Types::AccessControlConfig] :access_control_config
    #   Who can read the nodes that this change set writes. AWS Context
    #   refuses it on a change set that only deletes. If you omit it, every
    #   reader of the agent context can read a node that the change creates,
    #   and every other node keeps its access control. If you specify it, it
    #   replaces the access control of every node that the change set writes,
    #   and an absent or empty `accessControlList` lets nobody read them.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to change, by its ID or ARN.
    #
    # @option params [required, Array<Types::ChangeSetOperation>] :operations
    #   The operations to write, each a `ChangeSetOperation`, from 1 to 1,000.
    #   If the list is empty or names the same entity twice, the request fails
    #   with `ValidationException`.
    #
    # @return [Types::CreateChangeSetResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateChangeSetResponse#status #status} => String
    #   * {Types::CreateChangeSetResponse#access_control #access_control} => String
    #   * {Types::CreateChangeSetResponse#id #id} => String
    #
    #
    # @example Example: Create or replace the retrieval instructions
    #
    #   # The following example creates or replaces the retrieval instructions of an agent context with one update operation on
    #   # the fixed instructions node. No curation policy holds direct changes, so AWS Context applies the change set right away.
    #
    #   resp = client.create_change_set({
    #     operations: [
    #       {
    #         update: {
    #           entity: {
    #             node_id: "https://ontology.context.aws.dev/retrievalInstruction:default", 
    #           }, 
    #           properties: {
    #             "nodeType" => {
    #               string_value: "AWS::CONTEXT::RETRIEVAL_INSTRUCTION", 
    #             }, 
    #             "retrievalInstructionId" => {
    #               string_value: "default", 
    #             }, 
    #             "retrievalInstructionText" => {
    #               string_value: "# Rules for every query\n- If two sources disagree, use the most recent one.", 
    #             }, 
    #           }, 
    #         }, 
    #       }, 
    #     ], 
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     client_token: "3d5f7a9c-1e2b-4d6f-8a0c-4e6b8d0f2a5c", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     access_control: "NO_ACL", 
    #     id: "cs-5a7c9e1b3d5f7a9c0e2b4d6f8a0c2e4b", 
    #     status: "PUBLISHED", 
    #   }
    #
    # @example Example: Create a relationship in a change set that only one group can read
    #
    #   # The following example adds a relationship between two existing concepts. Because the request specifies
    #   # accessControlConfig, only members of the group can read the change set's operations, and the change set is
    #   # ACL_RESTRICTED. The relationship itself is visible to anyone who can read both concepts. AWS Context applies the change
    #   # set right away because no curation policy holds it.
    #
    #   resp = client.create_change_set({
    #     operations: [
    #       {
    #         put: {
    #           entity: {
    #             edge_id: {
    #               from: "concept:forecast-margin", 
    #               to: "concept:gross-margin", 
    #             }, 
    #           }, 
    #           properties: {
    #             "edgeType" => {
    #               string_value: "AWS::CONTEXT::RELATED_TO", 
    #             }, 
    #           }, 
    #         }, 
    #       }, 
    #     ], 
    #     access_control_config: {
    #       access_control_list: [
    #         {
    #           access: "ALLOW", 
    #           principal_id: "94a8f4e8-60d1-70a4-b2c3-1f5e9d7c3a20", 
    #           principal_type: "GROUP", 
    #         }, 
    #       ], 
    #     }, 
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     client_token: "6f8b0d2a-4c6e-4a8b-9d1f-5b7d9f1a3c6e", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     access_control: "ACL_RESTRICTED", 
    #     id: "cs-7b9d1f3a5c6e4a8b0d2f4a6c8e0b1d3f", 
    #     status: "PUBLISHED", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_change_set({
    #     client_token: "ClientToken",
    #     access_control_config: {
    #       access_control_list: [
    #         {
    #           access: "ALLOW", # required, accepts ALLOW, DENY
    #           principal_id: "PrincipalId", # required
    #           principal_type: "USER", # accepts USER, GROUP
    #         },
    #       ],
    #     },
    #     agent_context_id: "AgentContextIdentifier", # required
    #     operations: [ # required
    #       {
    #         put: {
    #           entity: {
    #             node_id: "GenericNodeId",
    #             edge_id: {
    #               from: "GenericNodeId", # required
    #               to: "GenericNodeId", # required
    #             },
    #           },
    #           properties: { # required
    #             "MetadataKey" => {
    #               string_value: "MetadataStringValue",
    #               int_value: 1,
    #               long_value: 1,
    #               bool_value: false,
    #               float_value: 1.0,
    #               double_value: 1.0,
    #               string_list_value: ["MetadataStringValue"],
    #               int_list_value: [1],
    #               long_list_value: [1],
    #               float_list_value: [1.0],
    #               double_list_value: [1.0],
    #               bool_list_value: [false],
    #             },
    #           },
    #         },
    #         update: {
    #           entity: { # required
    #             node_id: "GenericNodeId",
    #             edge_id: {
    #               from: "GenericNodeId", # required
    #               to: "GenericNodeId", # required
    #             },
    #           },
    #           properties: { # required
    #             "MetadataKey" => {
    #               string_value: "MetadataStringValue",
    #               int_value: 1,
    #               long_value: 1,
    #               bool_value: false,
    #               float_value: 1.0,
    #               double_value: 1.0,
    #               string_list_value: ["MetadataStringValue"],
    #               int_list_value: [1],
    #               long_list_value: [1],
    #               float_list_value: [1.0],
    #               double_list_value: [1.0],
    #               bool_list_value: [false],
    #             },
    #           },
    #         },
    #         delete: {
    #           entity: { # required
    #             node_id: "GenericNodeId",
    #             edge_id: {
    #               from: "GenericNodeId", # required
    #               to: "GenericNodeId", # required
    #             },
    #           },
    #           properties: {
    #             "MetadataKey" => {
    #               string_value: "MetadataStringValue",
    #               int_value: 1,
    #               long_value: 1,
    #               bool_value: false,
    #               float_value: 1.0,
    #               double_value: 1.0,
    #               string_list_value: ["MetadataStringValue"],
    #               int_list_value: [1],
    #               long_list_value: [1],
    #               float_list_value: [1.0],
    #               double_list_value: [1.0],
    #               bool_list_value: [false],
    #             },
    #           },
    #         },
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "DRAFT", "PENDING", "AUTHORIZED", "SUPPRESSED", "PUBLISHED", "FAILED"
    #   resp.access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateChangeSet AWS API Documentation
    #
    # @overload create_change_set(params = {})
    # @param [Hash] params ({})
    def create_change_set(params = {}, options = {})
      req = build_request(:create_change_set, params)
      req.send_request(options)
    end

    # Creates a connection to a data source, such as an AWS Glue Data
    # Catalog, an Amazon Bedrock knowledge base, or a third-party data
    # catalog through an AWS Glue connection. GetConnection returns the
    # connection's status.
    #
    # @option params [String] :client_token
    #   A client idempotency token. It is optional, so the AWS SDKs can
    #   generate it automatically and reuse it on retries. A retry with an
    #   identical request returns the original connection. A different request
    #   returns `ValidationException`. `acknowledgements`, `tags` and, once
    #   the connection is `ACTIVE`, `publish` are not compared with the
    #   original request. A create refused for a missing acknowledgement
    #   records no token.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the connection. Required. You can change it later with
    #   UpdateConnection. Starts with a letter and contains 3–63 ASCII
    #   letters, digits, and hyphens.
    #
    # @option params [required, Types::DataSourceReference] :data_source
    #   The external data source that this connection binds to: its `type` and
    #   `location.arn`. The ARN must be in your account, except for
    #   `GLUE_DATA_CATALOG`, where it can name a catalog or an AWS Glue
    #   connection in another account.
    #
    #   * `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog ARN (`:catalog` or
    #     `:catalog/<path>`), or the ARN of an existing AWS Glue connection
    #     (`:connection/<name>`) for a federated AWS data source such as
    #     Amazon Redshift or Amazon RDS. The AWS Glue connection must be a
    #     unified connection (ConnectionSchemaVersion 2) in your partition and
    #     Region that you can read. You can't specify `scope` with an AWS
    #     Glue connection ARN. While AWS Glue is still validating the
    #     connection, the request fails with `ConflictException`. If its
    #     validation failed, the request fails with `AccessDeniedException`.
    #
    #   * `DATABRICKS` or `SNOWFLAKE` - The ARN of an existing AWS Glue
    #     connection whose AWS Glue ConnectionType matches `type`. AWS Context
    #     validates its Credential Broker settings, if present, and doesn't
    #     store them.
    #
    # @option params [Types::DataSourceScope] :scope
    #   Optional hierarchical subset of the data source to ingest. Absent
    #   means the whole source. A DATABRICKS scope names at most one
    #   `databricksCatalog`, and a SNOWFLAKE scope one `snowflakeDatabase`. A
    #   GLUE\_DATA\_CATALOG scope can select by service with a `glueService`
    #   segment (see `DataSourceScope`). An unknown service name, a repeated
    #   or misplaced `glueService` segment, a later level of another service,
    #   or `glueService` on another connection type returns
    #   ValidationException.
    #
    # @option params [Types::AccessConfig] :access_config
    #   The access configuration for the data source, which names the AWS
    #   Identity and Access Management (IAM) role for data access. Optional.
    #
    #   For `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`, `iamRole` is the
    #   IAM role that AWS Context assumes to read the source and the AWS Glue
    #   connections in `glueConnectionMappings`. If you omit `accessConfig` or
    #   set no variant, AWS Context reads them with your own credentials. This
    #   applies whether the source is in your account or another account. For
    #   a source in another account, AWS Context checks when it creates the
    #   connection that `iamRole` can read the source, and the request fails
    #   if it can't. A source in another account with no `iamRole` isn't
    #   checked when the connection is created. An `accessConfig` with no
    #   variant is stored as absent and is not returned on the connection.
    #
    #   For `DATABRICKS` and `SNOWFLAKE`, AWS Glue reads the source with the
    #   `ROLE_ARN` of the AWS Glue connection in `dataSource`, not with
    #   `accessConfig`. For these types, `accessConfig` is reserved for other
    #   roles.
    #
    # @option params [Types::SyncSchedule] :sync_schedule
    #   How often AWS Context re-syncs a `DATABRICKS` or `SNOWFLAKE` source.
    #   If you omit it, the default is `DAILY`. Not accepted for
    #   `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections. You can
    #   change it with UpdateConnection.
    #
    # @option params [required, Types::IngestionConfig] :ingestion_config
    #   The ingestion configuration: the IAM role that a data producer (AWS
    #   Glue Data Catalog or Amazon Bedrock knowledge base) assumes to push
    #   data into this connection's agent contexts. It is separate from
    #   `accessConfig`, which names the role that AWS Context assumes to read
    #   the source. Required, because a connection can't ingest data without
    #   a role that its data producer can assume. You must have `iam:PassRole`
    #   permission to pass this role to the data producer, and the role must
    #   be in your account.
    #
    # @option params [Array<Types::GlueConnectionMapping>] :glue_connection_mappings
    #   The AWS Glue connection to use for each `redshiftNamespace`, each
    #   `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    #   `scope`, keyed by `path`. Optional. You can specify 0–20 entries. The
    #   following rules apply:
    #
    #   * Once an entry names a level, every resource of that level in `scope`
    #     needs an entry. While an entry names `rdsInstance`, every selector
    #     that names an `rdsInstance` must also name its `rdsDatabase`.
    #
    #   * `redshiftNamespace` and `rdsInstance` entries require `dataSource`
    #     to be an AWS Glue Data Catalog ARN. `accessConfig.iamRole` is
    #     optional.
    #
    #   * `snowflakeDatabase` entries require `dataSource` to be an AWS Glue
    #     connection ARN.
    #
    #   * While any entry is present, `scope` cannot contain a selector that
    #     names only a catalog or a `glueService`, because such a selector
    #     covers every resource of the catalog or service. Otherwise, a
    #     selector with a `glueService` segment follows these rules as it
    #     would without that segment. An entry's `path` never names
    #     `glueService`.
    #
    #   * A selector that names only `glueService` `REDSHIFT` or `RDS`, with
    #     no namespace or instance, cannot be combined with any entry. Such a
    #     connection reads only the service's metadata, and you cannot query
    #     its data.
    #
    # @option params [Boolean] :publish
    #   Specifies whether to configure catalog synchronization and wait for it
    #   to be provisioned during this call. If you omit it, the default is
    #   `true`. For a `DATABRICKS` or `SNOWFLAKE` connection, `false`
    #   validates only the AWS Glue connection. The connection is returned as
    #   `CREATING` with `subStatus` `GLUE_CONNECTION_VALIDATED`, and you
    #   publish it later by calling UpdateConnection with `publish` set to
    #   `true`. Ignored for `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`
    #   connections, which have no sync job.
    #
    # @option params [Array<String>] :acknowledgements
    #   The conditions that you acknowledge AWS Context can't honor. Specify
    #   `CUSTOMER_MANAGED_KEY` when the knowledge base is encrypted with an
    #   AWS KMS customer managed key and you accept that AWS Context stores
    #   the ingested data under AWS owned keys. If you omit it, creating a
    #   connection to such a knowledge base fails with `ValidationException`.
    #   An unknown or repeated value also fails with `ValidationException`.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the connection when you create it: up to 200 in the
    #   request, of which at most 50 can be user tags. Keys can't start with
    #   `aws:`. To add tags, you also need `context:TagResource` permission on
    #   the new connection. If you specify more than 50 user tags, the request
    #   fails with `ServiceQuotaExceededException`, as on TagResource. If an
    #   AWS Organizations tag policy refuses a tag, the request fails with
    #   `ValidationException`.
    #
    # @return [Types::CreateConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateConnectionResponse#id #id} => String
    #   * {Types::CreateConnectionResponse#arn #arn} => String
    #   * {Types::CreateConnectionResponse#name #name} => String
    #   * {Types::CreateConnectionResponse#data_source #data_source} => Types::DataSourceReference
    #   * {Types::CreateConnectionResponse#scope #scope} => Types::DataSourceScope
    #   * {Types::CreateConnectionResponse#access_config #access_config} => Types::AccessConfig
    #   * {Types::CreateConnectionResponse#sync_schedule #sync_schedule} => Types::SyncSchedule
    #   * {Types::CreateConnectionResponse#ingestion_config #ingestion_config} => Types::IngestionConfig
    #   * {Types::CreateConnectionResponse#glue_connection_mappings #glue_connection_mappings} => Array&lt;Types::GlueConnectionMapping&gt;
    #   * {Types::CreateConnectionResponse#status #status} => String
    #   * {Types::CreateConnectionResponse#failure #failure} => Types::ConnectionFailure
    #   * {Types::CreateConnectionResponse#sub_status #sub_status} => String
    #   * {Types::CreateConnectionResponse#created_at #created_at} => Time
    #   * {Types::CreateConnectionResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Create a connection to an AWS Glue Data Catalog
    #
    #   # The following example creates a connection to the sales_db database in the AWS Glue Data Catalog of account
    #   # 111122223333, with a role that AWS Context assumes to read the catalog and a role that the data producer assumes to push
    #   # data. An AWS Glue Data Catalog connection is ACTIVE as soon as CreateConnection returns.
    #
    #   resp = client.create_connection({
    #     name: "sales-analytics", 
    #     access_config: {
    #       iam_role: {
    #         role_arn: "arn:aws:iam::111122223333:role/ContextGlueReadRole", 
    #       }, 
    #     }, 
    #     data_source: {
    #       type: "GLUE_DATA_CATALOG", 
    #       location: {
    #         arn: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #       }, 
    #     }, 
    #     ingestion_config: {
    #       role_arn: "arn:aws:iam::111122223333:role/ContextIngestionRole", 
    #     }, 
    #     scope: {
    #       selectors: [
    #         {
    #           path: [
    #             {
    #               id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #               level: "glueCatalog", 
    #             }, 
    #             {
    #               id: "sales_db", 
    #               level: "glueDatabase", 
    #             }, 
    #           ], 
    #         }, 
    #       ], 
    #     }, 
    #     tags: {
    #       "team" => "sales-analytics", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "sales-analytics", 
    #     access_config: {
    #       iam_role: {
    #         role_arn: "arn:aws:iam::111122223333:role/ContextGlueReadRole", 
    #       }, 
    #     }, 
    #     arn: "arn:aws:context:us-east-1:111122223333:connection/conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #     created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #     data_source: {
    #       type: "GLUE_DATA_CATALOG", 
    #       location: {
    #         arn: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #       }, 
    #     }, 
    #     id: "conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #     ingestion_config: {
    #       role_arn: "arn:aws:iam::111122223333:role/ContextIngestionRole", 
    #     }, 
    #     scope: {
    #       selectors: [
    #         {
    #           path: [
    #             {
    #               id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #               level: "glueCatalog", 
    #             }, 
    #             {
    #               id: "sales_db", 
    #               level: "glueDatabase", 
    #             }, 
    #           ], 
    #         }, 
    #       ], 
    #     }, 
    #     status: "ACTIVE", 
    #     updated_at: Time.parse("2026-11-02T17:30:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_connection({
    #     client_token: "ClientToken",
    #     name: "ResourceName", # required
    #     data_source: { # required
    #       type: "GLUE_DATA_CATALOG", # required, accepts GLUE_DATA_CATALOG, BEDROCK_KNOWLEDGE_BASE, DATABRICKS, SNOWFLAKE
    #       location: { # required
    #         arn: "ArnString", # required
    #       },
    #     },
    #     scope: {
    #       selectors: [
    #         {
    #           path: [ # required
    #             {
    #               level: "PathSegmentValue", # required
    #               id: "PathSegmentIdValue", # required
    #             },
    #           ],
    #         },
    #       ],
    #     },
    #     access_config: {
    #       iam_role: {
    #         role_arn: "RoleArn", # required
    #       },
    #     },
    #     sync_schedule: {
    #       frequency: "HOURLY", # accepts HOURLY, DAILY, WEEKLY, MONTHLY
    #       cron_expression: "CronExpression",
    #     },
    #     ingestion_config: { # required
    #       role_arn: "RoleArn", # required
    #     },
    #     glue_connection_mappings: [
    #       {
    #         path: [ # required
    #           {
    #             level: "PathSegmentValue", # required
    #             id: "PathSegmentIdValue", # required
    #           },
    #         ],
    #         glue_connection_arn: "ArnString", # required
    #       },
    #     ],
    #     publish: false,
    #     acknowledgements: ["AcknowledgementType"],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.data_source.type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.data_source.location.arn #=> String
    #   resp.scope.selectors #=> Array
    #   resp.scope.selectors[0].path #=> Array
    #   resp.scope.selectors[0].path[0].level #=> String
    #   resp.scope.selectors[0].path[0].id #=> String
    #   resp.access_config.iam_role.role_arn #=> String
    #   resp.sync_schedule.frequency #=> String, one of "HOURLY", "DAILY", "WEEKLY", "MONTHLY"
    #   resp.sync_schedule.cron_expression #=> String
    #   resp.ingestion_config.role_arn #=> String
    #   resp.glue_connection_mappings #=> Array
    #   resp.glue_connection_mappings[0].path #=> Array
    #   resp.glue_connection_mappings[0].path[0].level #=> String
    #   resp.glue_connection_mappings[0].path[0].id #=> String
    #   resp.glue_connection_mappings[0].glue_connection_arn #=> String
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.failure.code #=> String, one of "GLUE_CONNECTION_UNAVAILABLE"
    #   resp.failure.message #=> String
    #   resp.sub_status #=> String, one of "GLUE_CONNECTION_CREATED", "GLUE_CONNECTION_VALIDATED", "SYNC_JOB_CREATED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateConnection AWS API Documentation
    #
    # @overload create_connection(params = {})
    # @param [Hash] params ({})
    def create_connection(params = {}, options = {})
      req = build_request(:create_connection, params)
      req.send_request(options)
    end

    # Creates a curation policy, which decides which changes to an agent
    # context are held for review as curation proposals instead of applied
    # automatically. The policy starts as an unpublished draft. The agent
    # contexts associated with it enforce it once
    # CreateCurationPolicyVersion publishes it.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. A retry with the same token and the same
    #   parameters returns the curation policy that the first request created.
    #   If you don't specify one, the AWS SDKs generate one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the curation policy. 3 to 63 characters: it must start
    #   with a letter and can contain only ASCII letters, digits, and hyphens.
    #
    # @option params [String] :description
    #   A description of the curation policy. Up to 1,024 characters, with no
    #   control characters.
    #
    # @option params [required, String] :policy_document
    #   The policy's rules, as a Cedar policy document.
    #
    # @option params [Integer] :auto_reject_after_seconds
    #   The number of seconds that a curation proposal held for review under
    #   this policy can wait for a decision before it is rejected
    #   automatically. Valid range: 86,400 (1 day) to 15,552,000 (180 days).
    #   If you omit it, proposals held under this policy are never rejected
    #   automatically.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the curation policy when you create it: up to 200 in
    #   the request, of which at most 50 can be user tags. Keys can't start
    #   with `aws:`. To add tags, you also need `context:TagResource`
    #   permission on the new curation policy. If you specify more than 50
    #   user tags, the request fails with `ServiceQuotaExceededException`, as
    #   on TagResource. If an AWS Organizations tag policy refuses a tag, the
    #   request fails with `ValidationException`.
    #
    # @return [Types::CreateCurationPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCurationPolicyResponse#id #id} => String
    #   * {Types::CreateCurationPolicyResponse#arn #arn} => String
    #   * {Types::CreateCurationPolicyResponse#name #name} => String
    #   * {Types::CreateCurationPolicyResponse#last_published_version #last_published_version} => String
    #   * {Types::CreateCurationPolicyResponse#revision_id #revision_id} => String
    #   * {Types::CreateCurationPolicyResponse#created_at #created_at} => Time
    #   * {Types::CreateCurationPolicyResponse#updated_at #updated_at} => Time
    #   * {Types::CreateCurationPolicyResponse#auto_reject_after_seconds #auto_reject_after_seconds} => Integer
    #   * {Types::CreateCurationPolicyResponse#description #description} => String
    #   * {Types::CreateCurationPolicyResponse#policy_document #policy_document} => String
    #   * {Types::CreateCurationPolicyResponse#status #status} => String
    #
    #
    # @example Example: Create a curation policy
    #
    #   # The following example creates a curation policy that holds change sets that trace analysis generates for review, and
    #   # rejects a held proposal after 7 days without a decision.
    #
    #   resp = client.create_curation_policy({
    #     name: "hold-trace-analysis-changes", 
    #     auto_reject_after_seconds: 604800, 
    #     description: "Holds changes that trace analysis generates for review before they are applied.", 
    #     policy_document: "forbid (\n    principal,\n    action == AWS::Context::Action::\"PublishChangeSet\",\n    resource is AWS::Context::ChangeSet\n)\nwhen { resource has generatedBy && resource.generatedBy == AWS::Context::Activity::\"TRACE_ANALYSIS\" };", 
    #     tags: {
    #       "team" => "sales-analytics", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "hold-trace-analysis-changes", 
    #     arn: "arn:aws:context:us-east-1:111122223333:curation-policy/pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     auto_reject_after_seconds: 604800, 
    #     created_at: Time.parse("2026-03-10T16:20:00Z"), 
    #     description: "Holds changes that trace analysis generates for review before they are applied.", 
    #     id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     policy_document: "forbid (\n    principal,\n    action == AWS::Context::Action::\"PublishChangeSet\",\n    resource is AWS::Context::ChangeSet\n)\nwhen { resource has generatedBy && resource.generatedBy == AWS::Context::Activity::\"TRACE_ANALYSIS\" };", 
    #     revision_id: "8f14e45f-ceea-4e7a-9b1d-2c3a4b5c6d7e", 
    #     status: "DRAFT", 
    #     updated_at: Time.parse("2026-03-10T16:20:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_curation_policy({
    #     client_token: "ClientToken",
    #     name: "ResourceName", # required
    #     description: "UserDefinedString",
    #     policy_document: "PolicyText", # required
    #     auto_reject_after_seconds: 1,
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.last_published_version #=> String
    #   resp.revision_id #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.auto_reject_after_seconds #=> Integer
    #   resp.description #=> String
    #   resp.policy_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateCurationPolicy AWS API Documentation
    #
    # @overload create_curation_policy(params = {})
    # @param [Hash] params ({})
    def create_curation_policy(params = {}, options = {})
      req = build_request(:create_curation_policy, params)
      req.send_request(options)
    end

    # Publishes a curation policy's working copy as a new, immutable
    # version. The agent contexts associated with the policy start enforcing
    # the new version. Returns the updated policy.
    #
    # @option params [String] :client_token
    #   A token that makes a retry safe. A retry with the same token and the
    #   same parameters returns the current policy instead of creating another
    #   version. A token used with different parameters is a
    #   ValidationException, checked first, and a retry with the same
    #   parameters after the policy was deleted is a ConflictException.
    #   Required at run time. The AWS SDKs generate one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :curation_policy_id
    #   The ID of the curation policy to publish a new version of.
    #
    # @option params [required, String] :revision_id
    #   The `revisionId` of the working copy to publish, as last read. A
    #   working copy whose revision has since advanced is a ConflictException.
    #
    # @return [Types::CreateCurationPolicyVersionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCurationPolicyVersionResponse#id #id} => String
    #   * {Types::CreateCurationPolicyVersionResponse#arn #arn} => String
    #   * {Types::CreateCurationPolicyVersionResponse#name #name} => String
    #   * {Types::CreateCurationPolicyVersionResponse#last_published_version #last_published_version} => String
    #   * {Types::CreateCurationPolicyVersionResponse#revision_id #revision_id} => String
    #   * {Types::CreateCurationPolicyVersionResponse#created_at #created_at} => Time
    #   * {Types::CreateCurationPolicyVersionResponse#updated_at #updated_at} => Time
    #   * {Types::CreateCurationPolicyVersionResponse#auto_reject_after_seconds #auto_reject_after_seconds} => Integer
    #   * {Types::CreateCurationPolicyVersionResponse#description #description} => String
    #   * {Types::CreateCurationPolicyVersionResponse#policy_document #policy_document} => String
    #   * {Types::CreateCurationPolicyVersionResponse#status #status} => String
    #
    #
    # @example Example: Publish a curation policy
    #
    #   # The following example publishes the working copy of a draft curation policy as version 1, so the agent contexts
    #   # associated with the policy start enforcing it.
    #
    #   resp = client.create_curation_policy_version({
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     revision_id: "8f14e45f-ceea-4e7a-9b1d-2c3a4b5c6d7e", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "hold-trace-analysis-changes", 
    #     arn: "arn:aws:context:us-east-1:111122223333:curation-policy/pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     auto_reject_after_seconds: 604800, 
    #     created_at: Time.parse("2026-03-10T16:20:00Z"), 
    #     description: "Holds changes that trace analysis generates for review before they are applied.", 
    #     id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     last_published_version: "1", 
    #     policy_document: "forbid (\n    principal,\n    action == AWS::Context::Action::\"PublishChangeSet\",\n    resource is AWS::Context::ChangeSet\n)\nwhen { resource has generatedBy && resource.generatedBy == AWS::Context::Activity::\"TRACE_ANALYSIS\" };", 
    #     revision_id: "e3a5c7b9-1d4f-4b6a-8c2e-9f0b1d3a5c7e", 
    #     status: "ACTIVE", 
    #     updated_at: Time.parse("2026-03-10T16:45:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_curation_policy_version({
    #     client_token: "ClientToken",
    #     curation_policy_id: "CurationPolicyId", # required
    #     revision_id: "CurationPolicyRevision", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.last_published_version #=> String
    #   resp.revision_id #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.auto_reject_after_seconds #=> Integer
    #   resp.description #=> String
    #   resp.policy_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateCurationPolicyVersion AWS API Documentation
    #
    # @overload create_curation_policy_version(params = {})
    # @param [Hash] params ({})
    def create_curation_policy_version(params = {}, options = {})
      req = build_request(:create_curation_policy_version, params)
      req.send_request(options)
    end

    # Creates an ontology from an OWL ontology document. An ontology defines
    # the types of nodes and edges in an agent context. Returns the new
    # ontology's ID and ARN.
    #
    # @option params [String] :client_token
    #   Client idempotency token. A reused token with an identical request
    #   returns the existing ontology with no second write. A reused token
    #   with a different request (any member differs, for example `name`,
    #   `description`, `sourceFormat`, or `source`) is a ValidationException
    #   naming `clientToken`, never a ConflictException. The AWS SDKs generate
    #   the token automatically. A request that arrives without a token is a
    #   ValidationException.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   Friendly display name for the ontology (for example, "Sales Org").
    #   AWS Context assigns the ontology its opaque ID. This name is a
    #   non-unique label. You can rename the ontology in the AWS Context
    #   console.
    #
    # @option params [String] :description
    #   Optional description of the ontology. Part of the idempotency
    #   comparison on a replay.
    #
    # @option params [required, String] :source_format
    #   The format of `source`. The only supported value is `TURTLE`.
    #
    # @option params [required, String] :source
    #   An OWL ontology to derive the template from, in `sourceFormat`.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the ontology when you create it: up to 200 in the
    #   request, of which at most 50 can be user tags. Keys can't start with
    #   `aws:`. To add tags, you also need `context:TagResource` permission on
    #   the new ontology. If you specify more than 50 user tags, the request
    #   fails with `ServiceQuotaExceededException`, as on TagResource. If an
    #   AWS Organizations tag policy refuses a tag, the request fails with
    #   `ValidationException`.
    #
    # @return [Types::CreateOntologyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateOntologyResponse#id #id} => String
    #   * {Types::CreateOntologyResponse#arn #arn} => String
    #   * {Types::CreateOntologyResponse#updated_at #updated_at} => Time
    #   * {Types::CreateOntologyResponse#name #name} => String
    #   * {Types::CreateOntologyResponse#description #description} => String
    #   * {Types::CreateOntologyResponse#version #version} => String
    #   * {Types::CreateOntologyResponse#validation_issues #validation_issues} => Array&lt;Types::OntologyValidationIssue&gt;
    #
    #
    # @example Example: Create an ontology
    #
    #   # The following example creates an ontology from a Turtle (OWL) document that defines customers, orders, and the
    #   # relationship between them.
    #
    #   resp = client.create_ontology({
    #     name: "sales-analytics", 
    #     client_token: "3f1c9a2e-5b7d-4e8f-9a0b-1c2d3e4f5a6b", 
    #     description: "Customers and the orders they place.", 
    #     source: "@prefix ex: <http://example.com/sales#> .\n@prefix owl: <http://www.w3.org/2002/07/owl#> .\n@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .\n@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .\n\n<http://example.com/sales> a owl:Ontology .\n\nex:Customer a owl:Class ;\n  rdfs:label \"Customer\" ;\n  rdfs:comment \"A person or company that places orders.\" .\n\nex:Order a owl:Class ;\n  rdfs:label \"Order\" ;\n  rdfs:comment \"A purchase that a customer places.\" .\n\nex:customerId a owl:DatatypeProperty ;\n  rdfs:domain ex:Customer ;\n  rdfs:range xsd:string .\n\nex:orderId a owl:DatatypeProperty ;\n  rdfs:domain ex:Order ;\n  rdfs:range xsd:string .\n\nex:placedOrder a owl:ObjectProperty ;\n  rdfs:label \"placed order\" ;\n  rdfs:domain ex:Customer ;\n  rdfs:range ex:Order .\n", 
    #     source_format: "TURTLE", 
    #     tags: {
    #       "team" => "analytics", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     version: "1.0.0", 
    #     name: "sales-analytics", 
    #     arn: "arn:aws:context:us-east-1:111122223333:ontology/ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #     description: "Customers and the orders they place.", 
    #     id: "ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #     updated_at: Time.parse("2026-11-02T17:45:10Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_ontology({
    #     client_token: "ClientToken",
    #     name: "OntologyName", # required
    #     description: "UserDefinedString",
    #     source_format: "TURTLE", # required, accepts TURTLE
    #     source: "OntologySource", # required
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.updated_at #=> Time
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.version #=> String
    #   resp.validation_issues #=> Array
    #   resp.validation_issues[0].code #=> String
    #   resp.validation_issues[0].message #=> String
    #   resp.validation_issues[0].line #=> Integer
    #   resp.validation_issues[0].subject #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateOntology AWS API Documentation
    #
    # @overload create_ontology(params = {})
    # @param [Hash] params ({})
    def create_ontology(params = {}, options = {})
      req = build_request(:create_ontology, params)
      req.send_request(options)
    end

    # Deletes an agent context. Deletion is asynchronous. An agent context
    # that does not exist or is already being deleted returns
    # ResourceNotFoundException.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to delete, by its ID or ARN.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete an agent context
    #
    #   # The following example deletes the agent context ac-8d2b6f1e4a9c4e37b5d0a2c8f6e1b394; deletion is asynchronous, and the
    #   # agent context no longer appears in GetAgentContext or ListAgentContexts as soon as deletion starts.
    #
    #   resp = client.delete_agent_context({
    #     agent_context_id: "ac-8d2b6f1e4a9c4e37b5d0a2c8f6e1b394", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_agent_context({
    #     agent_context_id: "AgentContextIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteAgentContext AWS API Documentation
    #
    # @overload delete_agent_context(params = {})
    # @param [Hash] params ({})
    def delete_agent_context(params = {}, options = {})
      req = build_request(:delete_agent_context, params)
      req.send_request(options)
    end

    # Deletes a connection. While any agent context still uses the
    # connection, the request fails with `ConflictException`. Remove the
    # connection from each agent context with UpdateAgentContext, and wait
    # until AWS Context has removed the connection's data from the agent
    # context, before you retry. For a `DATABRICKS` or `SNOWFLAKE`
    # connection, `deletionMode` specifies whether AWS Context also deletes
    # the AWS Glue connection. If the connection stays `DELETING`, call
    # DeleteConnection again to finish the cleanup. Deleting a connection
    # that doesn't exist or is already being deleted succeeds, so you can
    # safely retry.
    #
    # @option params [required, String] :connection_id
    #   The connection to delete, by its ID (which starts with `conn-`) or its
    #   ARN.
    #
    # @option params [String] :deletion_mode
    #   Specifies what happens to the connectivity resources behind the
    #   connection: the AWS Glue connection, whether AWS Context created it or
    #   you specified an existing one. AWS Context keeps the AWS Glue
    #   connections named in `glueConnectionMappings`. This member doesn't
    #   affect agent context content. To remove the connection's content from
    #   an agent context, remove the connection from the agent context with
    #   UpdateAgentContext. AWS Context never changes your source data. If you
    #   omit it, the default is `RETAIN`. It has no effect on
    #   `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a connection
    #
    #   # The following example deletes the connection conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b, which no agent context uses.
    #
    #   resp = client.delete_connection({
    #     connection_id: "conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_connection({
    #     connection_id: "ConnectionIdentifier", # required
    #     deletion_mode: "RETAIN", # accepts RETAIN, DELETE
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteConnection AWS API Documentation
    #
    # @overload delete_connection(params = {})
    # @param [Hash] params ({})
    def delete_connection(params = {}, options = {})
      req = build_request(:delete_connection, params)
      req.send_request(options)
    end

    # Deletes a curation policy. While the policy is associated with any
    # agent context, the request fails with `ConflictException`.
    # Disassociate it with DisassociateCurationPolicy first. You can't
    # delete a default policy that AWS Context created in your account: the
    # request fails with `ConflictException`. Disassociate it instead. After
    # the delete, GetCurationPolicy returns the policy with status
    # `DELETED`, and ListCurationPolicies doesn't return it. Deleting a
    # policy that is already deleted succeeds.
    #
    # @option params [required, String] :curation_policy_id
    #   The ID of the curation policy to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete a curation policy
    #
    #   # The following example deletes a curation policy that isn't associated with any agent context.
    #
    #   resp = client.delete_curation_policy({
    #     curation_policy_id: "pol-9b2d4f6a8c0e4b1d3f5a7c9e1b3d5f7a", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Example: Delete a curation policy that is still associated with an agent context, which fails with ConflictException
    #
    #   # The following example fails because the curation policy is still associated with an agent context; disassociate it with
    #   # DisassociateCurationPolicy first.
    #
    #   resp = client.delete_curation_policy({
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_curation_policy({
    #     curation_policy_id: "CurationPolicyId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteCurationPolicy AWS API Documentation
    #
    # @overload delete_curation_policy(params = {})
    # @param [Hash] params ({})
    def delete_curation_policy(params = {}, options = {})
      req = build_request(:delete_curation_policy, params)
      req.send_request(options)
    end

    # Deletes an ontology that you own and all of its versions. You can't
    # delete an AWS managed ontology. While an agent context maps the
    # ontology, the request fails with `ConflictException`. Remove the
    # ontology from the agent context's connection mappings with
    # UpdateAgentContext first. If an agent context mapped the ontology in
    # the last 5 minutes, the request also fails with `ConflictException`,
    # and you can retry later. A `DRAFT` ontology that an induction created
    # is deleted together with its induction. Deleting an ontology that is
    # already deleted succeeds. AWS Context never reuses the ID of a deleted
    # ontology.
    #
    # @option params [required, String] :ontology_id
    #   The ontology to delete, by its ID or ARN. ListOntologies and
    #   GetOntology return its ARN.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete an ontology
    #
    #   # The following example deletes an ontology and all of its versions.
    #
    #   resp = client.delete_ontology({
    #     ontology_id: "ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Example: Delete an ontology that an agent context maps, which fails with ConflictException
    #
    #   # The following example fails with ConflictException because an agent context still maps the ontology; remove the ontology
    #   # from the agent context's connection mappings with UpdateAgentContext, then retry.
    #
    #   resp = client.delete_ontology({
    #     ontology_id: "ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_ontology({
    #     ontology_id: "OntologyIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteOntology AWS API Documentation
    #
    # @overload delete_ontology(params = {})
    # @param [Hash] params ({})
    def delete_ontology(params = {}, options = {})
      req = build_request(:delete_ontology, params)
      req.send_request(options)
    end

    # Deletes an ontology induction. You can delete a `FAILED` or
    # `CANCELLED` induction, or one whose ontology is `PUBLISHED` or was
    # deleted after it was published. While the induction is `INDUCING`, or
    # while its ontology is still a `DRAFT`, the request fails with
    # `ConflictException`. To stop a running induction, call
    # CancelOntologyInduction first. To delete a draft ontology and its
    # induction together, call DeleteOntology. Deleting an induction
    # doesn't change its published ontology.
    #
    # @option params [required, String] :ontology_induction_id
    #   The ID or Amazon Resource Name (ARN) of the ontology induction to
    #   delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete an ontology induction
    #
    #   # The following example deletes a CANCELLED ontology induction.
    #
    #   resp = client.delete_ontology_induction({
    #     ontology_induction_id: "oi-9e8d7c6b5a4f4e3d8c2b1a0f9e8d7c6b", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Example: Delete an ontology induction whose ontology is a draft, which fails with ConflictException
    #
    #   # The following example fails with ConflictException because the induction's ontology is still a DRAFT; to delete the
    #   # draft ontology and its induction together, call DeleteOntology.
    #
    #   resp = client.delete_ontology_induction({
    #     ontology_induction_id: "oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_ontology_induction({
    #     ontology_induction_id: "OntologyInductionIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteOntologyInduction AWS API Documentation
    #
    # @overload delete_ontology_induction(params = {})
    # @param [Hash] params ({})
    def delete_ontology_induction(params = {}, options = {})
      req = build_request(:delete_ontology_induction, params)
      req.send_request(options)
    end

    # Removes the resource-based policy from an agent context.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the agent context.
    #
    # @option params [String] :expected_revision_id
    #   The revision that you last read. The delete succeeds only if it
    #   matches the stored revision.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Remove the resource-based policy from an agent context
    #
    #   # The following example removes the resource-based policy from an agent context, only if the stored policy is still at the
    #   # given revision.
    #
    #   resp = client.delete_resource_policy({
    #     expected_revision_id: "9a4f2c6e-1d8b-4b3a-a7e5-0c2d6f8b1e49", 
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_resource_policy({
    #     resource_arn: "ResourcePolicyResourceArn", # required
    #     expected_revision_id: "RevisionId",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteResourcePolicy AWS API Documentation
    #
    # @overload delete_resource_policy(params = {})
    # @param [Hash] params ({})
    def delete_resource_policy(params = {}, options = {})
      req = build_request(:delete_resource_policy, params)
      req.send_request(options)
    end

    # Disassociates a curation policy from an agent context, so the agent
    # context stops enforcing it.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to unlink the policy from, by its ID or ARN.
    #
    # @option params [required, String] :curation_policy_id
    #   The ID of the curation policy to disassociate from the agent context.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Disassociate a curation policy from an agent context
    #
    #   # The following example disassociates a curation policy from an agent context, so the agent context stops enforcing it.
    #
    #   resp = client.disassociate_curation_policy({
    #     agent_context_id: "ac-a1b2c3d4e5f64a7b8c9d0e1f2a3b4c5d", 
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_curation_policy({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     curation_policy_id: "CurationPolicyId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DisassociateCurationPolicy AWS API Documentation
    #
    # @overload disassociate_curation_policy(params = {})
    # @param [Hash] params ({})
    def disassociate_curation_policy(params = {}, options = {})
      req = build_request(:disassociate_curation_policy, params)
      req.send_request(options)
    end

    # Runs one read-only SQL query over the tables of a connection in an
    # agent context, and returns the result as typed columns and rows. Use
    # this to read structured data directly when you can write the query
    # yourself. If the result's rows are larger than 5 MiB, the call fails
    # with `ValidationException`. Add a `LIMIT` clause or select fewer
    # columns.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context that owns the connection, by ID or full ARN.
    #
    # @option params [required, String] :connection_id
    #   The connection to run against. Must be a GLUE\_DATA\_CATALOG
    #   connection linked to the agent context. Its access configuration
    #   (`accessConfig`) determines how AWS Context reads the tables.
    #
    # @option params [required, Types::SqlDataQuery] :query
    #   The query to run: a SQL statement and the AWS Glue tables that it
    #   reads. For the SQL rules and limits, see `SqlQuery`.
    #
    # @return [Types::ExecuteSqlResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ExecuteSqlResponse#column_metadata #column_metadata} => Array&lt;Types::SqlColumnMetadata&gt;
    #   * {Types::ExecuteSqlResponse#rows #rows} => Array&lt;Types::SqlRow&gt;
    #
    #
    # @example Example: Run a SQL query
    #
    #   # The following example totals order value by sales region from an AWS Glue table that a connection in the agent context
    #   # links, and returns the top three sales regions.
    #
    #   resp = client.execute_sql({
    #     agent_context_id: "ac-0123456789abcdef0123456789abcdef", 
    #     connection_id: "conn-0123456789abcdef0123456789abcdef", 
    #     query: {
    #       sql: {
    #         statement: "SELECT \"sales_region\", SUM(\"order_total\") AS \"total_sales\" FROM \"arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders\" GROUP BY \"sales_region\" ORDER BY \"total_sales\" DESC LIMIT 3", 
    #         tables: [
    #           {
    #             glue_table_arn: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     column_metadata: [
    #       {
    #         name: "sales_region", 
    #         type: "VARCHAR", 
    #         nullable: true, 
    #         type_name: "Utf8", 
    #       }, 
    #       {
    #         name: "total_sales", 
    #         type: "DECIMAL", 
    #         nullable: true, 
    #         precision: 22, 
    #         scale: 2, 
    #         type_name: "Decimal(22, 2, 128)", 
    #       }, 
    #     ], 
    #     rows: [
    #       {
    #         values: [
    #           {
    #             string_value: "West", 
    #           }, 
    #           {
    #             string_value: "1284503.75", 
    #           }, 
    #         ], 
    #       }, 
    #       {
    #         values: [
    #           {
    #             string_value: "East", 
    #           }, 
    #           {
    #             string_value: "1176220.40", 
    #           }, 
    #         ], 
    #       }, 
    #       {
    #         values: [
    #           {
    #             string_value: "Central Europe", 
    #           }, 
    #           {
    #             string_value: "843019.12", 
    #           }, 
    #         ], 
    #       }, 
    #     ], 
    #   }
    #
    # @example Example: Run a SQL query on a connection that isn't linked, which fails with ResourceNotFoundException
    #
    #   # The following example fails with ResourceNotFoundException because the connection isn't linked to the agent context.
    #
    #   resp = client.execute_sql({
    #     agent_context_id: "ac-0123456789abcdef0123456789abcdef", 
    #     connection_id: "conn-fedcba9876543210fedcba9876543210", 
    #     query: {
    #       sql: {
    #         statement: "SELECT \"order_id\" FROM \"arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders\" LIMIT 10", 
    #         tables: [
    #           {
    #             glue_table_arn: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.execute_sql({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     connection_id: "ConnectionIdentifier", # required
    #     query: { # required
    #       sql: {
    #         statement: "SqlStatement", # required
    #         tables: [ # required
    #           {
    #             glue_table_arn: "GlueTableArn",
    #           },
    #         ],
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.column_metadata #=> Array
    #   resp.column_metadata[0].name #=> String
    #   resp.column_metadata[0].type #=> String, one of "BOOLEAN", "TINYINT", "SMALLINT", "INTEGER", "BIGINT", "REAL", "DOUBLE", "DECIMAL", "VARCHAR", "VARBINARY", "DATE", "TIME", "TIMESTAMP", "INTERVAL", "ARRAY", "STRUCT", "MAP", "UNKNOWN"
    #   resp.column_metadata[0].type_name #=> String
    #   resp.column_metadata[0].nullable #=> Boolean
    #   resp.column_metadata[0].precision #=> Integer
    #   resp.column_metadata[0].scale #=> Integer
    #   resp.column_metadata[0].time_zone #=> String
    #   resp.rows #=> Array
    #   resp.rows[0].values #=> Array
    #   resp.rows[0].values[0].null_value #=> Boolean
    #   resp.rows[0].values[0].boolean_value #=> Boolean
    #   resp.rows[0].values[0].long_value #=> Integer
    #   resp.rows[0].values[0].double_value #=> Float
    #   resp.rows[0].values[0].string_value #=> String
    #   resp.rows[0].values[0].blob_value #=> String
    #   resp.rows[0].values[0].json_value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ExecuteSql AWS API Documentation
    #
    # @overload execute_sql(params = {})
    # @param [Hash] params ({})
    def execute_sql(params = {}, options = {})
      req = build_request(:execute_sql, params)
      req.send_request(options)
    end

    # Returns an agent context's configuration and status.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to return, by its ID or ARN.
    #
    # @return [Types::GetAgentContextResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAgentContextResponse#id #id} => String
    #   * {Types::GetAgentContextResponse#arn #arn} => String
    #   * {Types::GetAgentContextResponse#name #name} => String
    #   * {Types::GetAgentContextResponse#description #description} => String
    #   * {Types::GetAgentContextResponse#status #status} => String
    #   * {Types::GetAgentContextResponse#created_at #created_at} => Time
    #   * {Types::GetAgentContextResponse#updated_at #updated_at} => Time
    #   * {Types::GetAgentContextResponse#connection_mappings #connection_mappings} => Array&lt;Types::ConnectionMapping&gt;
    #   * {Types::GetAgentContextResponse#encryption_config #encryption_config} => Types::EncryptionConfig
    #   * {Types::GetAgentContextResponse#trace_analysis_config #trace_analysis_config} => Types::TraceAnalysisConfig
    #   * {Types::GetAgentContextResponse#workforce_sign_in_config #workforce_sign_in_config} => Types::WorkforceSignInConfig
    #   * {Types::GetAgentContextResponse#entity_resolution_config #entity_resolution_config} => Types::EntityResolutionConfig
    #   * {Types::GetAgentContextResponse#mcp_server_url #mcp_server_url} => String
    #   * {Types::GetAgentContextResponse#trusted_identity_sources #trusted_identity_sources} => Array&lt;Types::TrustedIdentitySource&gt;
    #
    #
    # @example Example: Get an agent context
    #
    #   # The following example returns the configuration and status of the agent context ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53.
    #
    #   resp = client.get_agent_context({
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "sales-analytics", 
    #     arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     connection_mappings: [
    #       {
    #         type: "GLUE_DATA_CATALOG", 
    #         connection_id: "arn:aws:context:us-east-1:111122223333:connection/conn-7b1e4d9a2c6f4b08a3e5d1c9f2a6b4e7", 
    #         ontology_mappings: [
    #           {
    #             ontology_id: "arn:aws:context:us-east-1::ontology/data", 
    #           }, 
    #         ], 
    #         path_segments: [
    #           {
    #             id: "sales", 
    #             level: "glueDatabase", 
    #           }, 
    #         ], 
    #       }, 
    #     ], 
    #     created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #     description: "Sales pipeline and revenue tables for the analytics agents.", 
    #     encryption_config: {
    #       encryption_mode: "AWS_OWNED", 
    #     }, 
    #     entity_resolution_config: {
    #       status: "ENABLED", 
    #     }, 
    #     id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     status: "ACTIVE", 
    #     trace_analysis_config: {
    #       include_context_agent_traces: "ENABLED", 
    #       status: "DISABLED", 
    #     }, 
    #     updated_at: Time.parse("2026-11-02T17:42:15Z"), 
    #     workforce_sign_in_config: {
    #       status: "DISABLED", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_agent_context({
    #     agent_context_id: "AgentContextIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.connection_mappings #=> Array
    #   resp.connection_mappings[0].connection_id #=> String
    #   resp.connection_mappings[0].ontology_mappings #=> Array
    #   resp.connection_mappings[0].ontology_mappings[0].ontology_id #=> String
    #   resp.connection_mappings[0].data_filter.filters #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].file_type #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].exclude_tags #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].exclude_tags[0] #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].include_tags #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].include_tags[0] #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].updated_after #=> Time
    #   resp.connection_mappings[0].data_filter.filters[0].created_after #=> Time
    #   resp.connection_mappings[0].data_filter.filters[0].max_document_size_bytes #=> Integer
    #   resp.connection_mappings[0].extraction_depth #=> String
    #   resp.connection_mappings[0].path_segments #=> Array
    #   resp.connection_mappings[0].path_segments[0].level #=> String
    #   resp.connection_mappings[0].path_segments[0].id #=> String
    #   resp.connection_mappings[0].type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.encryption_config.encryption_mode #=> String, one of "AWS_OWNED", "CUSTOMER_MANAGED"
    #   resp.encryption_config.key_arn #=> String
    #   resp.trace_analysis_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.trace_analysis_config.trace_analysis_role #=> String
    #   resp.trace_analysis_config.include_context_agent_traces #=> String, one of "ENABLED", "DISABLED"
    #   resp.workforce_sign_in_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.workforce_sign_in_config.sign_in_url #=> String
    #   resp.entity_resolution_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.mcp_server_url #=> String
    #   resp.trusted_identity_sources #=> Array
    #   resp.trusted_identity_sources[0].identity_store_arn #=> String
    #   resp.trusted_identity_sources[0].identity_provider_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetAgentContext AWS API Documentation
    #
    # @overload get_agent_context(params = {})
    # @param [Hash] params ({})
    def get_agent_context(params = {}, options = {})
      req = build_request(:get_agent_context, params)
      req.send_request(options)
    end

    # Returns one change set's metadata: its `status` and the other fields
    # of the change set, without its operations. To see what the change set
    # wrote, list its operations with ListChangeSetOperations. For
    # `changeSetId`, pass a change set's `id` from ListChangeSets.
    #
    # @option params [required, String] :change_set_id
    #   The change set to fetch, by its opaque instance ID.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context that owns the change set, by its ID or ARN.
    #
    # @return [Types::GetChangeSetResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetChangeSetResponse#agent_context_id #agent_context_id} => String
    #   * {Types::GetChangeSetResponse#status #status} => String
    #   * {Types::GetChangeSetResponse#created_at #created_at} => Time
    #   * {Types::GetChangeSetResponse#updated_at #updated_at} => Time
    #   * {Types::GetChangeSetResponse#access_control #access_control} => String
    #   * {Types::GetChangeSetResponse#generated_by #generated_by} => String
    #   * {Types::GetChangeSetResponse#status_reason #status_reason} => Types::StatusReason
    #   * {Types::GetChangeSetResponse#id #id} => String
    #   * {Types::GetChangeSetResponse#change_set_version #change_set_version} => Integer
    #   * {Types::GetChangeSetResponse#connection_arn #connection_arn} => String
    #
    #
    # @example Example: Get a change set
    #
    #   # The following example returns the metadata of a change set that ontology grounding produced and that a curation policy
    #   # holds for review, including the changeSetVersion to pass to UpdateChangeSet.
    #
    #   resp = client.get_change_set({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_id: "cs-6d8f0b2c4e1a4c7d9f3b5e7a9c1d3f5b", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     access_control: "NO_ACL", 
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_version: 1, 
    #     created_at: Time.parse("2026-11-18T14:05:12Z"), 
    #     generated_by: "ONTOLOGY_GROUNDING", 
    #     id: "cs-6d8f0b2c4e1a4c7d9f3b5e7a9c1d3f5b", 
    #     status: "PENDING", 
    #     updated_at: Time.parse("2026-11-18T14:05:12Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_change_set({
    #     change_set_id: "ChangeSetId", # required
    #     agent_context_id: "AgentContextIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_context_id #=> String
    #   resp.status #=> String, one of "DRAFT", "PENDING", "AUTHORIZED", "SUPPRESSED", "PUBLISHED", "FAILED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.generated_by #=> String, one of "DATA_SOURCE_EXTRACTION", "DATA_SOURCE_INGESTION", "ENTITY_RESOLUTION", "ONTOLOGY_GROUNDING", "TRACE_ANALYSIS", "IMPORT_DATA_DICTIONARY_TASK", "IMPORT_VERIFIED_QUERIES_TASK", "IMPORT_ONTOLOGY_TASK", "DIRECT_MODIFICATION"
    #   resp.status_reason.code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.status_reason.message #=> String
    #   resp.id #=> String
    #   resp.change_set_version #=> Integer
    #   resp.connection_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetChangeSet AWS API Documentation
    #
    # @overload get_change_set(params = {})
    # @param [Hash] params ({})
    def get_change_set(params = {}, options = {})
      req = build_request(:get_change_set, params)
      req.send_request(options)
    end

    # Returns a connection's configuration and status.
    #
    # @option params [required, String] :connection_id
    #   The connection to return, by its ID (which starts with `conn-`) or its
    #   ARN.
    #
    # @return [Types::GetConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectionResponse#id #id} => String
    #   * {Types::GetConnectionResponse#arn #arn} => String
    #   * {Types::GetConnectionResponse#name #name} => String
    #   * {Types::GetConnectionResponse#data_source #data_source} => Types::DataSourceReference
    #   * {Types::GetConnectionResponse#scope #scope} => Types::DataSourceScope
    #   * {Types::GetConnectionResponse#access_config #access_config} => Types::AccessConfig
    #   * {Types::GetConnectionResponse#sync_schedule #sync_schedule} => Types::SyncSchedule
    #   * {Types::GetConnectionResponse#ingestion_config #ingestion_config} => Types::IngestionConfig
    #   * {Types::GetConnectionResponse#glue_connection_mappings #glue_connection_mappings} => Array&lt;Types::GlueConnectionMapping&gt;
    #   * {Types::GetConnectionResponse#status #status} => String
    #   * {Types::GetConnectionResponse#failure #failure} => Types::ConnectionFailure
    #   * {Types::GetConnectionResponse#sub_status #sub_status} => String
    #   * {Types::GetConnectionResponse#created_at #created_at} => Time
    #   * {Types::GetConnectionResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Get a connection
    #
    #   # The following example returns the configuration and status of the connection conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b.
    #
    #   resp = client.get_connection({
    #     connection_id: "conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "sales-analytics", 
    #     access_config: {
    #       iam_role: {
    #         role_arn: "arn:aws:iam::111122223333:role/ContextGlueReadRole", 
    #       }, 
    #     }, 
    #     arn: "arn:aws:context:us-east-1:111122223333:connection/conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #     created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #     data_source: {
    #       type: "GLUE_DATA_CATALOG", 
    #       location: {
    #         arn: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #       }, 
    #     }, 
    #     id: "conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #     ingestion_config: {
    #       role_arn: "arn:aws:iam::111122223333:role/ContextIngestionRole", 
    #     }, 
    #     scope: {
    #       selectors: [
    #         {
    #           path: [
    #             {
    #               id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #               level: "glueCatalog", 
    #             }, 
    #             {
    #               id: "sales_db", 
    #               level: "glueDatabase", 
    #             }, 
    #           ], 
    #         }, 
    #       ], 
    #     }, 
    #     status: "ACTIVE", 
    #     updated_at: Time.parse("2026-11-02T17:30:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connection({
    #     connection_id: "ConnectionIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.data_source.type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.data_source.location.arn #=> String
    #   resp.scope.selectors #=> Array
    #   resp.scope.selectors[0].path #=> Array
    #   resp.scope.selectors[0].path[0].level #=> String
    #   resp.scope.selectors[0].path[0].id #=> String
    #   resp.access_config.iam_role.role_arn #=> String
    #   resp.sync_schedule.frequency #=> String, one of "HOURLY", "DAILY", "WEEKLY", "MONTHLY"
    #   resp.sync_schedule.cron_expression #=> String
    #   resp.ingestion_config.role_arn #=> String
    #   resp.glue_connection_mappings #=> Array
    #   resp.glue_connection_mappings[0].path #=> Array
    #   resp.glue_connection_mappings[0].path[0].level #=> String
    #   resp.glue_connection_mappings[0].path[0].id #=> String
    #   resp.glue_connection_mappings[0].glue_connection_arn #=> String
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.failure.code #=> String, one of "GLUE_CONNECTION_UNAVAILABLE"
    #   resp.failure.message #=> String
    #   resp.sub_status #=> String, one of "GLUE_CONNECTION_CREATED", "GLUE_CONNECTION_VALIDATED", "SYNC_JOB_CREATED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetConnection AWS API Documentation
    #
    # @overload get_connection(params = {})
    # @param [Hash] params ({})
    def get_connection(params = {}, options = {})
      req = build_request(:get_connection, params)
      req.send_request(options)
    end

    # Returns a curation policy's configuration, status, and policy
    # document.
    #
    # @option params [required, String] :curation_policy_id
    #   The ID of the curation policy to return.
    #
    # @option params [String] :version
    #   The version to return: `DRAFT` for the working copy, or a published
    #   version number. If you omit it, AWS Context returns the working copy.
    #
    # @return [Types::GetCurationPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCurationPolicyResponse#id #id} => String
    #   * {Types::GetCurationPolicyResponse#arn #arn} => String
    #   * {Types::GetCurationPolicyResponse#name #name} => String
    #   * {Types::GetCurationPolicyResponse#last_published_version #last_published_version} => String
    #   * {Types::GetCurationPolicyResponse#revision_id #revision_id} => String
    #   * {Types::GetCurationPolicyResponse#created_at #created_at} => Time
    #   * {Types::GetCurationPolicyResponse#updated_at #updated_at} => Time
    #   * {Types::GetCurationPolicyResponse#auto_reject_after_seconds #auto_reject_after_seconds} => Integer
    #   * {Types::GetCurationPolicyResponse#description #description} => String
    #   * {Types::GetCurationPolicyResponse#policy_document #policy_document} => String
    #   * {Types::GetCurationPolicyResponse#status #status} => String
    #
    #
    # @example Example: Get a published version of a curation policy
    #
    #   # The following example returns version 1 of a curation policy, including the Cedar policy document that the associated
    #   # agent contexts enforce.
    #
    #   resp = client.get_curation_policy({
    #     version: "1", 
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "hold-trace-analysis-changes", 
    #     arn: "arn:aws:context:us-east-1:111122223333:curation-policy/pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     auto_reject_after_seconds: 604800, 
    #     created_at: Time.parse("2026-03-10T16:20:00Z"), 
    #     description: "Holds changes that trace analysis generates for review before they are applied.", 
    #     id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     last_published_version: "1", 
    #     policy_document: "forbid (\n    principal,\n    action == AWS::Context::Action::\"PublishChangeSet\",\n    resource is AWS::Context::ChangeSet\n)\nwhen { resource has generatedBy && resource.generatedBy == AWS::Context::Activity::\"TRACE_ANALYSIS\" };", 
    #     revision_id: "e3a5c7b9-1d4f-4b6a-8c2e-9f0b1d3a5c7e", 
    #     status: "ACTIVE", 
    #     updated_at: Time.parse("2026-03-10T16:45:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_curation_policy({
    #     curation_policy_id: "CurationPolicyId", # required
    #     version: "CurationPolicyVersion",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.last_published_version #=> String
    #   resp.revision_id #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.auto_reject_after_seconds #=> Integer
    #   resp.description #=> String
    #   resp.policy_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetCurationPolicy AWS API Documentation
    #
    # @overload get_curation_policy(params = {})
    # @param [Hash] params ({})
    def get_curation_policy(params = {}, options = {})
      req = build_request(:get_curation_policy, params)
      req.send_request(options)
    end

    # Returns a curation proposal and a summary of the change that it holds
    # for review. ListChangeSetOperations returns the change's individual
    # operations.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context that the proposal belongs to, by its ID or ARN. If
    #   the proposal belongs to another agent context, the request fails with
    #   `ResourceNotFoundException`.
    #
    # @option params [required, String] :curation_proposal_id
    #   The proposal to fetch, by its opaque instance ID.
    #
    # @return [Types::GetCurationProposalResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCurationProposalResponse#change_set_id #change_set_id} => String
    #   * {Types::GetCurationProposalResponse#title #title} => String
    #   * {Types::GetCurationProposalResponse#generated_by #generated_by} => String
    #   * {Types::GetCurationProposalResponse#revision_id #revision_id} => String
    #   * {Types::GetCurationProposalResponse#status #status} => String
    #   * {Types::GetCurationProposalResponse#status_reason_code #status_reason_code} => String
    #   * {Types::GetCurationProposalResponse#access_control #access_control} => String
    #   * {Types::GetCurationProposalResponse#agent_context_id #agent_context_id} => String
    #   * {Types::GetCurationProposalResponse#expires_at #expires_at} => Time
    #   * {Types::GetCurationProposalResponse#created_at #created_at} => Time
    #   * {Types::GetCurationProposalResponse#updated_at #updated_at} => Time
    #   * {Types::GetCurationProposalResponse#status_reason #status_reason} => Types::StatusReason
    #   * {Types::GetCurationProposalResponse#id #id} => String
    #   * {Types::GetCurationProposalResponse#triggering_policies #triggering_policies} => Array&lt;Types::TriggeringPolicy&gt;
    #
    #
    # @example Example: Get a curation proposal
    #
    #   # The following example returns a curation proposal that a curation policy held for review, including the revisionId to
    #   # pass when you accept or reject it.
    #
    #   resp = client.get_curation_proposal({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     curation_proposal_id: "cp-dc0af01d4ca5847e27d63a3e30a0c9c6", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     access_control: "NO_ACL", 
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_id: "cs-8e1f3a5c7b9d4e2f6a0c1b3d5e7f9a2b", 
    #     created_at: Time.parse("2026-11-18T14:05:13Z"), 
    #     expires_at: Time.parse("2026-11-25T14:05:13Z"), 
    #     generated_by: "DATA_SOURCE_INGESTION", 
    #     id: "cp-dc0af01d4ca5847e27d63a3e30a0c9c6", 
    #     revision_id: "7f3c2a1e-9b4d-4e6f-8a0c-2d5e7b9f1a3c", 
    #     status: "PENDING_REVIEW", 
    #     title: "Update 'orders' and 2 more entities, and 3 relationships", 
    #     triggering_policies: [
    #       {
    #         policy_id: "pol-6b8d0f2a4c1e4b7d9a3c5e7f1b3d5a8c", 
    #       }, 
    #     ], 
    #     updated_at: Time.parse("2026-11-18T14:05:13Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_curation_proposal({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     curation_proposal_id: "CurationProposalId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.change_set_id #=> String
    #   resp.title #=> String
    #   resp.generated_by #=> String, one of "DATA_SOURCE_EXTRACTION", "DATA_SOURCE_INGESTION", "ENTITY_RESOLUTION", "ONTOLOGY_GROUNDING", "TRACE_ANALYSIS", "IMPORT_DATA_DICTIONARY_TASK", "IMPORT_VERIFIED_QUERIES_TASK", "IMPORT_ONTOLOGY_TASK", "DIRECT_MODIFICATION"
    #   resp.revision_id #=> String
    #   resp.status #=> String, one of "PENDING_REVIEW", "APPROVED", "REJECTED", "SUPERSEDED", "FAILED", "PUBLISHING", "ARCHIVED"
    #   resp.status_reason_code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.agent_context_id #=> String
    #   resp.expires_at #=> Time
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.status_reason.code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.status_reason.message #=> String
    #   resp.id #=> String
    #   resp.triggering_policies #=> Array
    #   resp.triggering_policies[0].policy_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetCurationProposal AWS API Documentation
    #
    # @overload get_curation_proposal(params = {})
    # @param [Hash] params ({})
    def get_curation_proposal(params = {}, options = {})
      req = build_request(:get_curation_proposal, params)
      req.send_request(options)
    end

    # Returns an ontology's status and one of its versions.
    #
    # @option params [required, String] :ontology_id
    #   The ontology to return, by its ID or ARN (see `OntologyIdentifier`).
    #
    # @option params [String] :version
    #   The version to return, in MAJOR.MINOR.PATCH form, for example `1.0.0`.
    #   If you omit it, GetOntology returns the current default version.
    #
    # @option params [String] :source_format
    #   Return the version's source document in `source`, in this format, in
    #   place of the template. The response then has no `template`. The format
    #   must be the version's `sourceFormat`. On a `DRAFT` ontology,
    #   GetOntology returns the draft, with or without `version` (its only
    #   version is 1.0.0). If the ontology is AWS managed, whose source is
    #   never returned, or the version has no source document, the request
    #   fails with `ValidationException`. If you omit it, the response has the
    #   template and no source.
    #
    # @return [Types::GetOntologyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetOntologyResponse#arn #arn} => String
    #   * {Types::GetOntologyResponse#version #version} => String
    #   * {Types::GetOntologyResponse#template #template} => String
    #   * {Types::GetOntologyResponse#created_at #created_at} => Time
    #   * {Types::GetOntologyResponse#published_at #published_at} => Time
    #   * {Types::GetOntologyResponse#name #name} => String
    #   * {Types::GetOntologyResponse#description #description} => String
    #   * {Types::GetOntologyResponse#derivation_version #derivation_version} => String
    #   * {Types::GetOntologyResponse#id #id} => String
    #   * {Types::GetOntologyResponse#status #status} => String
    #   * {Types::GetOntologyResponse#updated_at #updated_at} => Time
    #   * {Types::GetOntologyResponse#ontology_induction_id #ontology_induction_id} => String
    #   * {Types::GetOntologyResponse#source #source} => String
    #   * {Types::GetOntologyResponse#source_format #source_format} => String
    #   * {Types::GetOntologyResponse#revision_id #revision_id} => String
    #   * {Types::GetOntologyResponse#validation_issues #validation_issues} => Array&lt;Types::OntologyValidationIssue&gt;
    #
    #
    # @example Example: Get an ontology and its source document
    #
    #   # The following example returns the current default version of an ontology, with its Turtle source document in place of
    #   # the template.
    #
    #   resp = client.get_ontology({
    #     ontology_id: "ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #     source_format: "TURTLE", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     version: "1.0.0", 
    #     name: "sales-analytics", 
    #     arn: "arn:aws:context:us-east-1:111122223333:ontology/ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #     created_at: Time.parse("2026-11-02T17:45:10Z"), 
    #     derivation_version: "owl-derivation-3", 
    #     description: "Customers and the orders they place.", 
    #     id: "ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #     published_at: Time.parse("2026-11-02T17:45:10Z"), 
    #     source: "@prefix ex: <http://example.com/sales#> .\n@prefix owl: <http://www.w3.org/2002/07/owl#> .\n@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .\n@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .\n\n<http://example.com/sales> a owl:Ontology .\n\nex:Customer a owl:Class ;\n  rdfs:label \"Customer\" ;\n  rdfs:comment \"A person or company that places orders.\" .\n\nex:Order a owl:Class ;\n  rdfs:label \"Order\" ;\n  rdfs:comment \"A purchase that a customer places.\" .\n\nex:customerId a owl:DatatypeProperty ;\n  rdfs:domain ex:Customer ;\n  rdfs:range xsd:string .\n\nex:orderId a owl:DatatypeProperty ;\n  rdfs:domain ex:Order ;\n  rdfs:range xsd:string .\n\nex:placedOrder a owl:ObjectProperty ;\n  rdfs:label \"placed order\" ;\n  rdfs:domain ex:Customer ;\n  rdfs:range ex:Order .\n", 
    #     source_format: "TURTLE", 
    #     status: "PUBLISHED", 
    #     updated_at: Time.parse("2026-11-02T17:45:10Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_ontology({
    #     ontology_id: "OntologyIdentifier", # required
    #     version: "OntologyVersionString",
    #     source_format: "TURTLE", # accepts TURTLE
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.version #=> String
    #   resp.template #=> String
    #   resp.created_at #=> Time
    #   resp.published_at #=> Time
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.derivation_version #=> String
    #   resp.id #=> String
    #   resp.status #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.updated_at #=> Time
    #   resp.ontology_induction_id #=> String
    #   resp.source #=> String
    #   resp.source_format #=> String, one of "TURTLE"
    #   resp.revision_id #=> String
    #   resp.validation_issues #=> Array
    #   resp.validation_issues[0].code #=> String
    #   resp.validation_issues[0].message #=> String
    #   resp.validation_issues[0].line #=> Integer
    #   resp.validation_issues[0].subject #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetOntology AWS API Documentation
    #
    # @overload get_ontology(params = {})
    # @param [Hash] params ({})
    def get_ontology(params = {}, options = {})
      req = build_request(:get_ontology, params)
      req.send_request(options)
    end

    # Returns an ontology induction's status, and, once it is a draft, the
    # ontology it created.
    #
    # @option params [required, String] :ontology_induction_id
    #   The ID or Amazon Resource Name (ARN) of the ontology induction to
    #   return.
    #
    # @return [Types::GetOntologyInductionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetOntologyInductionResponse#id #id} => String
    #   * {Types::GetOntologyInductionResponse#arn #arn} => String
    #   * {Types::GetOntologyInductionResponse#status #status} => String
    #   * {Types::GetOntologyInductionResponse#failure #failure} => Types::OntologyInductionFailure
    #   * {Types::GetOntologyInductionResponse#ontology_name #ontology_name} => String
    #   * {Types::GetOntologyInductionResponse#ontology_description #ontology_description} => String
    #   * {Types::GetOntologyInductionResponse#ontology_id #ontology_id} => String
    #   * {Types::GetOntologyInductionResponse#ontology_arn #ontology_arn} => String
    #   * {Types::GetOntologyInductionResponse#created_at #created_at} => Time
    #   * {Types::GetOntologyInductionResponse#updated_at #updated_at} => Time
    #   * {Types::GetOntologyInductionResponse#seed_ontology_id #seed_ontology_id} => String
    #   * {Types::GetOntologyInductionResponse#prompt #prompt} => String
    #   * {Types::GetOntologyInductionResponse#input_config #input_config} => Types::OntologyInductionInputConfigSummary
    #
    #
    # @example Example: Get an ontology induction
    #
    #   # The following example returns an ontology induction that has finished and created a DRAFT ontology.
    #
    #   resp = client.get_ontology_induction({
    #     ontology_induction_id: "oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:context:us-east-1:111122223333:ontology-induction/oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #     created_at: Time.parse("2026-11-04T16:20:05Z"), 
    #     id: "oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #     input_config: {
    #       documents: [
    #         {
    #           name: "catalog-overview.md", 
    #           content_type: "MARKDOWN", 
    #           size_bytes: 143, 
    #         }, 
    #       ], 
    #     }, 
    #     ontology_arn: "arn:aws:context:us-east-1:111122223333:ontology/ont-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #     ontology_description: "Books, authors, members, and loans for a lending library.", 
    #     ontology_id: "ont-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #     ontology_name: "library-catalog", 
    #     prompt: "Model books, authors, library members, and loans. Give every type a stable identifier.", 
    #     status: "DRAFT", 
    #     updated_at: Time.parse("2026-11-04T16:23:41Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_ontology_induction({
    #     ontology_induction_id: "OntologyInductionIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.status #=> String, one of "INDUCING", "DRAFT", "FAILED", "CANCELLED"
    #   resp.failure.code #=> String
    #   resp.failure.message #=> String
    #   resp.ontology_name #=> String
    #   resp.ontology_description #=> String
    #   resp.ontology_id #=> String
    #   resp.ontology_arn #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.seed_ontology_id #=> String
    #   resp.prompt #=> String
    #   resp.input_config.documents #=> Array
    #   resp.input_config.documents[0].name #=> String
    #   resp.input_config.documents[0].size_bytes #=> Integer
    #   resp.input_config.documents[0].content_type #=> String, one of "PDF", "TXT", "MARKDOWN", "CSV", "JSON", "YAML", "DOC", "DOCX", "HTML"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetOntologyInduction AWS API Documentation
    #
    # @overload get_ontology_induction(params = {})
    # @param [Hash] params ({})
    def get_ontology_induction(params = {}, options = {})
      req = build_request(:get_ontology_induction, params)
      req.send_request(options)
    end

    # Returns the resource-based policy attached to an agent context, with
    # its revision ID.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the agent context.
    #
    # @return [Types::GetResourcePolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetResourcePolicyResponse#resource_arn #resource_arn} => String
    #   * {Types::GetResourcePolicyResponse#policy #policy} => String
    #   * {Types::GetResourcePolicyResponse#revision_id #revision_id} => String
    #
    #
    # @example Example: Get the resource-based policy of an agent context
    #
    #   # The following example returns the resource-based policy attached to an agent context, with the revision ID to pass to
    #   # PutResourcePolicy or DeleteResourcePolicy.
    #
    #   resp = client.get_resource_policy({
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     policy: "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowAnalyticsAccountRead\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::444455556666:root\"},\"Action\":[\"context:SearchAgentContext\",\"context:TraverseAgentContext\"],\"Resource\":\"arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53\"}]}", 
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     revision_id: "3c7e1a9f-2b4d-4e6a-8f0c-5d9b1e3a7c2f", 
    #   }
    #
    # @example Example: Get the policy of an agent context that has none, which fails with ResourceNotFoundException
    #
    #   # The following example shows the ResourceNotFoundException returned when no resource-based policy is attached to the
    #   # agent context.
    #
    #   resp = client.get_resource_policy({
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-8d2b6f1e4a9c4e37b5d0a2c8f6e1b394", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_resource_policy({
    #     resource_arn: "ResourcePolicyResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_arn #=> String
    #   resp.policy #=> String
    #   resp.revision_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetResourcePolicy AWS API Documentation
    #
    # @overload get_resource_policy(params = {})
    # @param [Hash] params ({})
    def get_resource_policy(params = {}, options = {})
      req = build_request(:get_resource_policy, params)
      req.send_request(options)
    end

    # Returns a task's configuration, status, and results.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context, as an ID or ARN.
    #
    # @option params [required, String] :task_id
    #   The ID of the task to return.
    #
    # @return [Types::GetTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTaskResponse#id #id} => String
    #   * {Types::GetTaskResponse#arn #arn} => String
    #   * {Types::GetTaskResponse#agent_context_id #agent_context_id} => String
    #   * {Types::GetTaskResponse#type #type} => String
    #   * {Types::GetTaskResponse#status #status} => String
    #   * {Types::GetTaskResponse#description #description} => String
    #   * {Types::GetTaskResponse#created_at #created_at} => Time
    #   * {Types::GetTaskResponse#updated_at #updated_at} => Time
    #   * {Types::GetTaskResponse#status_reason_code #status_reason_code} => String
    #   * {Types::GetTaskResponse#status_message #status_message} => String
    #   * {Types::GetTaskResponse#statistics #statistics} => Types::TaskStatistics
    #   * {Types::GetTaskResponse#input_configuration #input_configuration} => Types::TaskInputConfigurationSummary
    #   * {Types::GetTaskResponse#outputs #outputs} => Array&lt;Types::TaskOutput&gt;
    #
    #
    # @example Example: Get a completed task
    #
    #   # The following example gets a data dictionary import task that has completed and lists the change sets that it created.
    #
    #   resp = client.get_task({
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     task_id: "task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     type: "IMPORT_DATA_DICTIONARY", 
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53/task/task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #     created_at: Time.parse("2026-11-20T17:42:05Z"), 
    #     description: "Import the sales data dictionary", 
    #     id: "task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #     input_configuration: {
    #       import_data_dictionary: {
    #         documents: [
    #           {
    #             name: "sales-columns.csv", 
    #             content_type: "CSV", 
    #             size_bytes: 140, 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #     outputs: [
    #       {
    #         change_set: {
    #           change_set_id: "cs-8a1f3d5c7e9b4f2a6c0d8e4b1a9f7c35", 
    #         }, 
    #       }, 
    #       {
    #         change_set: {
    #           change_set_id: "cs-4d9e2b7a5c1f4e83a7b6d0c3f9e2a518", 
    #         }, 
    #       }, 
    #     ], 
    #     statistics: {
    #       number_of_change_sets_auto_approved: 0, 
    #       number_of_change_sets_created: 2, 
    #     }, 
    #     status: "COMPLETED", 
    #     updated_at: Time.parse("2026-11-20T17:48:51Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_task({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     task_id: "TaskId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.agent_context_id #=> String
    #   resp.type #=> String, one of "IMPORT_DATA_DICTIONARY", "IMPORT_VERIFIED_QUERIES", "IMPORT_ONTOLOGY"
    #   resp.status #=> String, one of "PENDING", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.description #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.status_reason_code #=> String, one of "GRAPH_NOT_ACTIVE", "ONTOLOGY_INVALID", "ONTOLOGY_IMPORT_UNAVAILABLE", "ONTOLOGY_ALREADY_IMPORTED"
    #   resp.status_message #=> String
    #   resp.statistics.number_of_documents_analyzed #=> Integer
    #   resp.statistics.number_of_change_sets_created #=> Integer
    #   resp.statistics.number_of_change_sets_auto_approved #=> Integer
    #   resp.input_configuration.import_data_dictionary.documents #=> Array
    #   resp.input_configuration.import_data_dictionary.documents[0].name #=> String
    #   resp.input_configuration.import_data_dictionary.documents[0].size_bytes #=> Integer
    #   resp.input_configuration.import_data_dictionary.documents[0].content_type #=> String, one of "CSV", "JSON", "YAML", "MARKDOWN", "SQL", "TXT"
    #   resp.input_configuration.import_verified_queries.documents #=> Array
    #   resp.input_configuration.import_verified_queries.documents[0].name #=> String
    #   resp.input_configuration.import_verified_queries.documents[0].size_bytes #=> Integer
    #   resp.input_configuration.import_verified_queries.documents[0].content_type #=> String, one of "CSV", "JSON", "YAML", "MARKDOWN", "SQL", "TXT"
    #   resp.input_configuration.import_ontology.ontologies #=> Array
    #   resp.input_configuration.import_ontology.ontologies[0].ontology_arn #=> String
    #   resp.input_configuration.import_ontology.ontologies[0].ontology_version #=> String
    #   resp.outputs #=> Array
    #   resp.outputs[0].change_set.change_set_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetTask AWS API Documentation
    #
    # @overload get_task(params = {})
    # @param [Hash] params ({})
    def get_task(params = {}, options = {})
      req = build_request(:get_task, params)
      req.send_request(options)
    end

    # Lists the agent contexts in your account. A page can hold fewer items
    # than `maxResults`, or none, and still return a `nextToken`. Keep
    # paging until `nextToken` is absent.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results per page (upper bound, not a target).
    #   Defaults to 50 when absent. The service might return fewer items.
    #
    # @option params [String] :next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #
    # @return [Types::ListAgentContextsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAgentContextsResponse#items #items} => Array&lt;Types::AgentContextSummary&gt;
    #   * {Types::ListAgentContextsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List agent contexts
    #
    #   # The following example lists the agent contexts in the account.
    #
    #   resp = client.list_agent_contexts({
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "sales-analytics", 
    #         arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #         created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #         description: "Sales pipeline and revenue tables for the analytics agents.", 
    #         id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #         status: "ACTIVE", 
    #         updated_at: Time.parse("2026-11-02T17:42:15Z"), 
    #         workforce_sign_in_config: {
    #           status: "DISABLED", 
    #         }, 
    #       }, 
    #       {
    #         name: "support-knowledge", 
    #         arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-8d2b6f1e4a9c4e37b5d0a2c8f6e1b394", 
    #         created_at: Time.parse("2026-10-20T09:15:00Z"), 
    #         id: "ac-8d2b6f1e4a9c4e37b5d0a2c8f6e1b394", 
    #         status: "ACTIVE", 
    #         updated_at: Time.parse("2026-10-28T14:05:30Z"), 
    #         workforce_sign_in_config: {
    #           status: "DISABLED", 
    #         }, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_agent_contexts({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].workforce_sign_in_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.items[0].workforce_sign_in_config.sign_in_url #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListAgentContexts AWS API Documentation
    #
    # @overload list_agent_contexts(params = {})
    # @param [Hash] params ({})
    def list_agent_contexts(params = {}, options = {})
      req = build_request(:list_agent_contexts, params)
      req.send_request(options)
    end

    # Returns what one change set wrote: every operation it holds (the nodes
    # and relationships it adds, updates, or deletes), one page at a time,
    # in order. This is the only read that returns a change set's contents.
    #
    # @option params [required, String] :change_set_id
    #   The change set whose operations to page through, by its opaque
    #   instance ID.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context that owns the change set, as an ID or ARN.
    #   Authorization is on this agent context's ARN, and a change set of
    #   another agent context is a ResourceNotFoundException.
    #
    # @option params [Integer] :max_results
    #   Maximum number of operations per page (upper bound, not a target).
    #   Defaults to 50. A value outside 1–100 fails with
    #   `ValidationException`.
    #
    # @option params [String] :next_token
    #   The pagination token from a previous response. Omit it for the first
    #   page.
    #
    #   The request fails with `ValidationException`, and you must start again
    #   without a token, in these cases:
    #
    #   * The token was issued before an `UpdateChangeSet` edit, and the
    #     change set is still `PENDING`.
    #
    #   * The token was issued while an edited change set was `PENDING`, and
    #     the change set's status has since changed.
    #
    #   * The token was issued to another end user or for another change set.
    #
    #   On an `ACL_RESTRICTED` change set, AWS Context checks access before it
    #   reads the token, so a caller without access gets
    #   `AccessDeniedException` whatever token it sends. For an allowed end
    #   user, the token also carries the access decision, which expires after
    #   a few minutes. AWS Context then checks access again before it returns
    #   the page.
    #
    # @return [Types::ListChangeSetOperationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListChangeSetOperationsResponse#items #items} => Array&lt;Types::ChangeSetOperation&gt;
    #   * {Types::ListChangeSetOperationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the operations in a change set
    #
    #   # The following example returns the operations in a change set that ontology grounding produced for one table: a link from
    #   # the table to an ontology class, and a link from each of two columns to an ontology property.
    #
    #   resp = client.list_change_set_operations({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_id: "cs-6d8f0b2c4e1a4c7d9f3b5e7a9c1d3f5b", 
    #     max_results: 25, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         put: {
    #           entity: {
    #             edge_id: {
    #               from: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_db%2Forders", 
    #               to: "iri:https://example.com/ontology/sales%23Order", 
    #             }, 
    #           }, 
    #           properties: {
    #             "edgeType" => {
    #               string_value: "MAPPED_TO", 
    #             }, 
    #           }, 
    #         }, 
    #       }, 
    #       {
    #         put: {
    #           entity: {
    #             edge_id: {
    #               from: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_db%252Forders:order_total", 
    #               to: "iri:https://example.com/ontology/sales%23orderTotal", 
    #             }, 
    #           }, 
    #           properties: {
    #             "edgeType" => {
    #               string_value: "MAPPED_TO", 
    #             }, 
    #           }, 
    #         }, 
    #       }, 
    #       {
    #         put: {
    #           entity: {
    #             edge_id: {
    #               from: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_db%252Forders:region_code", 
    #               to: "iri:https://example.com/ontology/sales%23salesRegion", 
    #             }, 
    #           }, 
    #           properties: {
    #             "edgeType" => {
    #               string_value: "MAPPED_TO", 
    #             }, 
    #           }, 
    #         }, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_change_set_operations({
    #     change_set_id: "ChangeSetId", # required
    #     agent_context_id: "AgentContextIdentifier", # required
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].put.entity.node_id #=> String
    #   resp.items[0].put.entity.edge_id.from #=> String
    #   resp.items[0].put.entity.edge_id.to #=> String
    #   resp.items[0].put.properties #=> Hash
    #   resp.items[0].put.properties["MetadataKey"].string_value #=> String
    #   resp.items[0].put.properties["MetadataKey"].int_value #=> Integer
    #   resp.items[0].put.properties["MetadataKey"].long_value #=> Integer
    #   resp.items[0].put.properties["MetadataKey"].bool_value #=> Boolean
    #   resp.items[0].put.properties["MetadataKey"].float_value #=> Float
    #   resp.items[0].put.properties["MetadataKey"].double_value #=> Float
    #   resp.items[0].put.properties["MetadataKey"].string_list_value #=> Array
    #   resp.items[0].put.properties["MetadataKey"].string_list_value[0] #=> String
    #   resp.items[0].put.properties["MetadataKey"].int_list_value #=> Array
    #   resp.items[0].put.properties["MetadataKey"].int_list_value[0] #=> Integer
    #   resp.items[0].put.properties["MetadataKey"].long_list_value #=> Array
    #   resp.items[0].put.properties["MetadataKey"].long_list_value[0] #=> Integer
    #   resp.items[0].put.properties["MetadataKey"].float_list_value #=> Array
    #   resp.items[0].put.properties["MetadataKey"].float_list_value[0] #=> Float
    #   resp.items[0].put.properties["MetadataKey"].double_list_value #=> Array
    #   resp.items[0].put.properties["MetadataKey"].double_list_value[0] #=> Float
    #   resp.items[0].put.properties["MetadataKey"].bool_list_value #=> Array
    #   resp.items[0].put.properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   resp.items[0].update.entity.node_id #=> String
    #   resp.items[0].update.entity.edge_id.from #=> String
    #   resp.items[0].update.entity.edge_id.to #=> String
    #   resp.items[0].update.properties #=> Hash
    #   resp.items[0].update.properties["MetadataKey"].string_value #=> String
    #   resp.items[0].update.properties["MetadataKey"].int_value #=> Integer
    #   resp.items[0].update.properties["MetadataKey"].long_value #=> Integer
    #   resp.items[0].update.properties["MetadataKey"].bool_value #=> Boolean
    #   resp.items[0].update.properties["MetadataKey"].float_value #=> Float
    #   resp.items[0].update.properties["MetadataKey"].double_value #=> Float
    #   resp.items[0].update.properties["MetadataKey"].string_list_value #=> Array
    #   resp.items[0].update.properties["MetadataKey"].string_list_value[0] #=> String
    #   resp.items[0].update.properties["MetadataKey"].int_list_value #=> Array
    #   resp.items[0].update.properties["MetadataKey"].int_list_value[0] #=> Integer
    #   resp.items[0].update.properties["MetadataKey"].long_list_value #=> Array
    #   resp.items[0].update.properties["MetadataKey"].long_list_value[0] #=> Integer
    #   resp.items[0].update.properties["MetadataKey"].float_list_value #=> Array
    #   resp.items[0].update.properties["MetadataKey"].float_list_value[0] #=> Float
    #   resp.items[0].update.properties["MetadataKey"].double_list_value #=> Array
    #   resp.items[0].update.properties["MetadataKey"].double_list_value[0] #=> Float
    #   resp.items[0].update.properties["MetadataKey"].bool_list_value #=> Array
    #   resp.items[0].update.properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   resp.items[0].delete.entity.node_id #=> String
    #   resp.items[0].delete.entity.edge_id.from #=> String
    #   resp.items[0].delete.entity.edge_id.to #=> String
    #   resp.items[0].delete.properties #=> Hash
    #   resp.items[0].delete.properties["MetadataKey"].string_value #=> String
    #   resp.items[0].delete.properties["MetadataKey"].int_value #=> Integer
    #   resp.items[0].delete.properties["MetadataKey"].long_value #=> Integer
    #   resp.items[0].delete.properties["MetadataKey"].bool_value #=> Boolean
    #   resp.items[0].delete.properties["MetadataKey"].float_value #=> Float
    #   resp.items[0].delete.properties["MetadataKey"].double_value #=> Float
    #   resp.items[0].delete.properties["MetadataKey"].string_list_value #=> Array
    #   resp.items[0].delete.properties["MetadataKey"].string_list_value[0] #=> String
    #   resp.items[0].delete.properties["MetadataKey"].int_list_value #=> Array
    #   resp.items[0].delete.properties["MetadataKey"].int_list_value[0] #=> Integer
    #   resp.items[0].delete.properties["MetadataKey"].long_list_value #=> Array
    #   resp.items[0].delete.properties["MetadataKey"].long_list_value[0] #=> Integer
    #   resp.items[0].delete.properties["MetadataKey"].float_list_value #=> Array
    #   resp.items[0].delete.properties["MetadataKey"].float_list_value[0] #=> Float
    #   resp.items[0].delete.properties["MetadataKey"].double_list_value #=> Array
    #   resp.items[0].delete.properties["MetadataKey"].double_list_value[0] #=> Float
    #   resp.items[0].delete.properties["MetadataKey"].bool_list_value #=> Array
    #   resp.items[0].delete.properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListChangeSetOperations AWS API Documentation
    #
    # @overload list_change_set_operations(params = {})
    # @param [Hash] params ({})
    def list_change_set_operations(params = {}, options = {})
      req = build_request(:list_change_set_operations, params)
      req.send_request(options)
    end

    # Lists an agent context's change sets that have the specified
    # `status`, newest first. Each item is a summary of the change set,
    # without its operations. To see what a change set wrote, call
    # ListChangeSetOperations with its `id` as `changeSetId`.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context whose change sets you want to list, by its ID or
    #   ARN.
    #
    # @option params [required, String] :status
    #   The status of the change sets to list, for example `PUBLISHED`.
    #   Required. A request lists one status, so to list several statuses,
    #   make one request for each. If you specify a value that isn't listed,
    #   the request fails with `ValidationException`.
    #
    # @option params [String] :access_control
    #   The `accessControl` value to list change sets for. If you omit it,
    #   every change set in the status is listed, each with its
    #   `accessControl`. If you specify a value that isn't listed, the
    #   request fails with `ValidationException`.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every caller
    #     can read its metadata, and its proposal's `title` names no nodes or
    #     edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #
    # @option params [String] :generated_by
    #   The activity that generated the change sets to list, for example
    #   `ENTITY_RESOLUTION`. If you omit it, change sets from every activity
    #   are listed. If you specify a value that isn't listed, the request
    #   fails with `ValidationException`. A change set without a
    #   `generatedBy`, for example one that AWS Context wrote when it loaded
    #   an ontology's schema, matches no value.
    #
    #   Valid values:
    #
    #   * `DATA_SOURCE_EXTRACTION` - AWS Context extracted the content from a
    #     connected data source with a model, for example from the documents
    #     of an Amazon Bedrock knowledge base.
    #
    #   * `DATA_SOURCE_INGESTION` - AWS Context ingested content from a
    #     connected data source as a repeatable projection of the source, such
    #     as an AWS Glue Data Catalog sync.
    #
    #   * `ENTITY_RESOLUTION` - AWS Context merged duplicate entities into one
    #     canonical entity.
    #
    #   * `ONTOLOGY_GROUNDING` - AWS Context linked an ontology class to the
    #     data entities that instantiate it.
    #
    #   * `TRACE_ANALYSIS` - AWS Context derived skills and instructions from
    #     recorded agent sessions.
    #
    #   * `IMPORT_DATA_DICTIONARY_TASK` - An `IMPORT_DATA_DICTIONARY` task
    #     wrote the content. Change sets from earlier
    #     `IMPORT_VERIFIED_QUERIES` tasks can also carry this value.
    #
    #   * `IMPORT_VERIFIED_QUERIES_TASK` - An `IMPORT_VERIFIED_QUERIES` task
    #     wrote the content.
    #
    #   * `IMPORT_ONTOLOGY_TASK` - An `IMPORT_ONTOLOGY` task imported an
    #     ontology.
    #
    #   * `DIRECT_MODIFICATION` - A person, an agent, or an application called
    #     `CreateChangeSet` directly.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results per page (upper bound, not a target). The
    #   service might return fewer.
    #
    # @option params [String] :next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #
    # @return [Types::ListChangeSetsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListChangeSetsResponse#items #items} => Array&lt;Types::ChangeSetSummary&gt;
    #   * {Types::ListChangeSetsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List published change sets
    #
    #   # The following example lists an agent context's published change sets, newest first, two per page.
    #
    #   resp = client.list_change_sets({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     max_results: 2, 
    #     status: "PUBLISHED", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         access_control: "NO_ACL", 
    #         agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #         created_at: Time.parse("2026-11-20T16:02:55Z"), 
    #         generated_by: "DATA_SOURCE_INGESTION", 
    #         id: "cs-9c1e3a5b7d0f4b2d6e8a0c2f4b6d8e1a", 
    #         status: "PUBLISHED", 
    #         updated_at: Time.parse("2026-11-20T16:02:56Z"), 
    #       }, 
    #       {
    #         access_control: "ACL_RESTRICTED", 
    #         agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #         created_at: Time.parse("2026-11-16T03:00:04Z"), 
    #         generated_by: "DIRECT_MODIFICATION", 
    #         id: "cs-7b9d1f3a5c6e4a8b0d2f4a6c8e0b1d3f", 
    #         status: "PUBLISHED", 
    #         updated_at: Time.parse("2026-11-16T03:00:06Z"), 
    #       }, 
    #     ], 
    #     next_token: "AgV4EXAMPLEnextTokenListChangeSets0001", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_change_sets({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     status: "DRAFT", # required, accepts DRAFT, PENDING, AUTHORIZED, SUPPRESSED, PUBLISHED, FAILED
    #     access_control: "ACL_RESTRICTED", # accepts ACL_RESTRICTED, NO_ACL
    #     generated_by: "DATA_SOURCE_EXTRACTION", # accepts DATA_SOURCE_EXTRACTION, DATA_SOURCE_INGESTION, ENTITY_RESOLUTION, ONTOLOGY_GROUNDING, TRACE_ANALYSIS, IMPORT_DATA_DICTIONARY_TASK, IMPORT_VERIFIED_QUERIES_TASK, IMPORT_ONTOLOGY_TASK, DIRECT_MODIFICATION
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].agent_context_id #=> String
    #   resp.items[0].status #=> String, one of "DRAFT", "PENDING", "AUTHORIZED", "SUPPRESSED", "PUBLISHED", "FAILED"
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.items[0].generated_by #=> String, one of "DATA_SOURCE_EXTRACTION", "DATA_SOURCE_INGESTION", "ENTITY_RESOLUTION", "ONTOLOGY_GROUNDING", "TRACE_ANALYSIS", "IMPORT_DATA_DICTIONARY_TASK", "IMPORT_VERIFIED_QUERIES_TASK", "IMPORT_ONTOLOGY_TASK", "DIRECT_MODIFICATION"
    #   resp.items[0].status_reason.code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.items[0].status_reason.message #=> String
    #   resp.items[0].id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListChangeSets AWS API Documentation
    #
    # @overload list_change_sets(params = {})
    # @param [Hash] params ({})
    def list_change_sets(params = {}, options = {})
      req = build_request(:list_change_sets, params)
      req.send_request(options)
    end

    # Lists the connections in your account, most recently updated first.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results per page (upper bound, not a target).
    #   Defaults to 50 when absent. The service might return fewer items.
    #
    # @option params [String] :next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #
    # @return [Types::ListConnectionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListConnectionsResponse#items #items} => Array&lt;Types::ConnectionSummary&gt;
    #   * {Types::ListConnectionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List connections
    #
    #   # The following example lists the connections in the account, most recently updated first.
    #
    #   resp = client.list_connections({
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "sales-analytics", 
    #         type: "GLUE_DATA_CATALOG", 
    #         arn: "arn:aws:context:us-east-1:111122223333:connection/conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #         created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #         data_source: {
    #           type: "GLUE_DATA_CATALOG", 
    #           location: {
    #             arn: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #           }, 
    #         }, 
    #         id: "conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #         scope: {
    #           selectors: [
    #             {
    #               path: [
    #                 {
    #                   id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #                   level: "glueCatalog", 
    #                 }, 
    #                 {
    #                   id: "sales_db", 
    #                   level: "glueDatabase", 
    #                 }, 
    #               ], 
    #             }, 
    #           ], 
    #         }, 
    #         status: "ACTIVE", 
    #         updated_at: Time.parse("2026-11-02T17:30:00Z"), 
    #       }, 
    #       {
    #         name: "support-knowledge-base", 
    #         type: "BEDROCK_KNOWLEDGE_BASE", 
    #         arn: "arn:aws:context:us-east-1:111122223333:connection/conn-c9d0e1f2a3b44c5d9e6f7a8b9c0d1e2f", 
    #         created_at: Time.parse("2026-10-20T09:15:00Z"), 
    #         data_source: {
    #           type: "BEDROCK_KNOWLEDGE_BASE", 
    #           location: {
    #             arn: "arn:aws:bedrock:us-east-1:111122223333:knowledge-base/KBEXAMPLE1", 
    #           }, 
    #         }, 
    #         id: "conn-c9d0e1f2a3b44c5d9e6f7a8b9c0d1e2f", 
    #         status: "ACTIVE", 
    #         updated_at: Time.parse("2026-10-20T09:15:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_connections({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.items[0].status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].data_source.type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.items[0].data_source.location.arn #=> String
    #   resp.items[0].scope.selectors #=> Array
    #   resp.items[0].scope.selectors[0].path #=> Array
    #   resp.items[0].scope.selectors[0].path[0].level #=> String
    #   resp.items[0].scope.selectors[0].path[0].id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListConnections AWS API Documentation
    #
    # @overload list_connections(params = {})
    # @param [Hash] params ({})
    def list_connections(params = {}, options = {})
      req = build_request(:list_connections, params)
      req.send_request(options)
    end

    # Lists the curation policies in your account, or the ones associated
    # with an agent context. Each item is a summary without the policy
    # document. GetCurationPolicy returns the document. If `agentContextId`
    # doesn't name an agent context in your account, the operation returns
    # an empty page instead of an error.
    #
    # @option params [String] :agent_context_id
    #   The agent context whose associated policies you want to list, by its
    #   ID or ARN. If you omit it, every policy in your account is listed.
    #
    # @option params [String] :status
    #   Return only policies with this status. If you omit it, policies in
    #   both statuses are returned.
    #
    #   Valid values:
    #
    #   * `DRAFT` - Policies that have never been published.
    #
    #   * `ACTIVE` - Policies with a published version.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results per page (upper bound, not a target). The
    #   service might return fewer. Defaults to 50. A value outside 1–100
    #   fails with `ValidationException`.
    #
    # @option params [String] :next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #
    # @return [Types::ListCurationPoliciesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCurationPoliciesResponse#items #items} => Array&lt;Types::CurationPolicySummary&gt;
    #   * {Types::ListCurationPoliciesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the curation policies in your account
    #
    #   # The following example lists the curation policies in the account, one published and one still a draft.
    #
    #   resp = client.list_curation_policies({
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "hold-trace-analysis-changes", 
    #         arn: "arn:aws:context:us-east-1:111122223333:curation-policy/pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #         auto_reject_after_seconds: 604800, 
    #         created_at: Time.parse("2026-03-10T16:20:00Z"), 
    #         id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #         last_published_version: "1", 
    #         revision_id: "e3a5c7b9-1d4f-4b6a-8c2e-9f0b1d3a5c7e", 
    #         status: "ACTIVE", 
    #         updated_at: Time.parse("2026-03-10T16:45:00Z"), 
    #       }, 
    #       {
    #         name: "hold-ontology-changes", 
    #         arn: "arn:aws:context:us-east-1:111122223333:curation-policy/pol-9b2d4f6a8c0e4b1d3f5a7c9e1b3d5f7a", 
    #         created_at: Time.parse("2026-02-02T11:05:00Z"), 
    #         id: "pol-9b2d4f6a8c0e4b1d3f5a7c9e1b3d5f7a", 
    #         revision_id: "2c9b7e1a-4d3f-4a8b-b6c5-1e0f9d8c7b6a", 
    #         status: "DRAFT", 
    #         updated_at: Time.parse("2026-02-02T11:05:00Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_curation_policies({
    #     agent_context_id: "AgentContextIdentifier",
    #     status: "DRAFT", # accepts DRAFT, ACTIVE
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].last_published_version #=> String
    #   resp.items[0].revision_id #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].auto_reject_after_seconds #=> Integer
    #   resp.items[0].status #=> String, one of "DRAFT", "ACTIVE", "DELETED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListCurationPolicies AWS API Documentation
    #
    # @overload list_curation_policies(params = {})
    # @param [Hash] params ({})
    def list_curation_policies(params = {}, options = {})
      req = build_request(:list_curation_policies, params)
      req.send_request(options)
    end

    # Lists an agent context's curation proposals, newest first. A curation
    # proposal holds a change to the agent context for review.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context whose proposals you want to list, by its ID or ARN.
    #
    # @option params [required, String] :status
    #   The status to scope the queue to, for example, PENDING\_REVIEW for the
    #   review queue. Required: a request lists one status, so list each
    #   status you want in its own request.
    #
    #   Valid values:
    #
    #   * `PENDING_REVIEW` - Waiting for a curator's decision. The only
    #     status Accept and Reject act on.
    #
    #   * `APPROVED` - A curator accepted it. Its change set is published or
    #     publishing.
    #
    #   * `REJECTED` - Closed without applying its change set: a curator
    #     rejected it, or the service did when a holding policy's review
    #     window passed with no decision (`statusReasonCode`
    #     REQUEST\_EXPIRED).
    #
    #   * `SUPERSEDED` - A newer proposal for the same document replaced it.
    #
    #   * `FAILED` - The proposal was accepted, but publishing its change set
    #     failed. This status is final. To apply the change, submit it again.
    #
    #   * `PUBLISHING` - Accepted and publishing asynchronously (an
    #     ontology-schema publish). The status then changes to APPROVED or
    #     FAILED.
    #
    #   * `ARCHIVED` - The connection that produced it was removed from the
    #     agent context. `statusReason.code` is CONNECTION\_REMOVED.
    #
    # @option params [String] :access_control
    #   The `accessControl` value to list proposals for. If you omit it, every
    #   proposal in the status is listed, each with its `accessControl`. If
    #   you specify a value that isn't listed, the request fails with
    #   `ValidationException`.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every caller
    #     can read its metadata, and its proposal's `title` names no nodes or
    #     edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results per page (upper bound, not a target). The
    #   service might return fewer. Defaults to 50. A value outside 1–100
    #   fails with `ValidationException`.
    #
    # @option params [String] :next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #
    # @return [Types::ListCurationProposalsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCurationProposalsResponse#items #items} => Array&lt;Types::CurationProposalSummary&gt;
    #   * {Types::ListCurationProposalsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the curation proposals waiting for review
    #
    #   # The following example lists the curation proposals of an agent context that are waiting for a curator's decision, newest
    #   # first.
    #
    #   resp = client.list_curation_proposals({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     max_results: 25, 
    #     status: "PENDING_REVIEW", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         access_control: "NO_ACL", 
    #         agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #         change_set_id: "cs-8e1f3a5c7b9d4e2f6a0c1b3d5e7f9a2b", 
    #         created_at: Time.parse("2026-11-18T14:05:13Z"), 
    #         expires_at: Time.parse("2026-11-25T14:05:13Z"), 
    #         generated_by: "DATA_SOURCE_INGESTION", 
    #         id: "cp-dc0af01d4ca5847e27d63a3e30a0c9c6", 
    #         revision_id: "7f3c2a1e-9b4d-4e6f-8a0c-2d5e7b9f1a3c", 
    #         status: "PENDING_REVIEW", 
    #         title: "Update 'orders' and 2 more entities, and 3 relationships", 
    #         updated_at: Time.parse("2026-11-18T14:05:13Z"), 
    #       }, 
    #       {
    #         access_control: "NO_ACL", 
    #         agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #         change_set_id: "cs-2d4f6a8c0e1b3d5f7a9c1e3b5d7f9a0c", 
    #         created_at: Time.parse("2026-11-17T22:41:31Z"), 
    #         expires_at: Time.parse("2026-11-24T22:41:31Z"), 
    #         generated_by: "DATA_SOURCE_INGESTION", 
    #         id: "cp-1331654b3cbad6b265e09a4588a4e32f", 
    #         revision_id: "c4e6a8b0-2d1f-4a3c-9e5b-7d9f1b3a5c7e", 
    #         status: "PENDING_REVIEW", 
    #         title: "Update 'customers' and 1 more entity, and 1 relationship", 
    #         updated_at: Time.parse("2026-11-17T22:41:31Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_curation_proposals({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     status: "PENDING_REVIEW", # required, accepts PENDING_REVIEW, APPROVED, REJECTED, SUPERSEDED, FAILED, PUBLISHING, ARCHIVED
    #     access_control: "ACL_RESTRICTED", # accepts ACL_RESTRICTED, NO_ACL
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].change_set_id #=> String
    #   resp.items[0].title #=> String
    #   resp.items[0].generated_by #=> String, one of "DATA_SOURCE_EXTRACTION", "DATA_SOURCE_INGESTION", "ENTITY_RESOLUTION", "ONTOLOGY_GROUNDING", "TRACE_ANALYSIS", "IMPORT_DATA_DICTIONARY_TASK", "IMPORT_VERIFIED_QUERIES_TASK", "IMPORT_ONTOLOGY_TASK", "DIRECT_MODIFICATION"
    #   resp.items[0].revision_id #=> String
    #   resp.items[0].status #=> String, one of "PENDING_REVIEW", "APPROVED", "REJECTED", "SUPERSEDED", "FAILED", "PUBLISHING", "ARCHIVED"
    #   resp.items[0].status_reason_code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.items[0].access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.items[0].agent_context_id #=> String
    #   resp.items[0].expires_at #=> Time
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].status_reason.code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.items[0].status_reason.message #=> String
    #   resp.items[0].id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListCurationProposals AWS API Documentation
    #
    # @overload list_curation_proposals(params = {})
    # @param [Hash] params ({})
    def list_curation_proposals(params = {}, options = {})
      req = build_request(:list_curation_proposals, params)
      req.send_request(options)
    end

    # Lists the ontologies in your account, with the status of each.
    #
    # @option params [Integer] :max_results
    #   The maximum number of ontology summaries to return in one page, 1–100.
    #   Defaults to 50. A value outside this range fails with
    #   ValidationException. AWS Context doesn't clamp it.
    #
    # @option params [String] :next_token
    #   Opaque continuation token from a prior response's nextToken. Omit on
    #   the first page.
    #
    # @return [Types::ListOntologiesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListOntologiesResponse#items #items} => Array&lt;Types::OntologySummary&gt;
    #   * {Types::ListOntologiesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List ontologies
    #
    #   # The following example lists the ontologies in the account: one created with CreateOntology and one created by an
    #   # ontology induction and then published.
    #
    #   resp = client.list_ontologies({
    #     max_results: 50, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         name: "product-catalog", 
    #         arn: "arn:aws:context:us-east-1:111122223333:ontology/ont-2c4e6a8b0d1f4a3c5e7a9b1d3f5a7c9e", 
    #         default_version: "1.0.0", 
    #         edge_type_count: 3, 
    #         id: "ont-2c4e6a8b0d1f4a3c5e7a9b1d3f5a7c9e", 
    #         node_type_count: 4, 
    #         ontology_induction_id: "oi-2c4e6a8b0d1f4a3c5e7a9b1d3f5a7c9e", 
    #         published_at: Time.parse("2026-11-01T08:30:00Z"), 
    #         status: "PUBLISHED", 
    #         updated_at: Time.parse("2026-11-01T08:30:00Z"), 
    #       }, 
    #       {
    #         name: "sales-analytics", 
    #         arn: "arn:aws:context:us-east-1:111122223333:ontology/ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #         default_version: "1.0.0", 
    #         description: "Customers and the orders they place.", 
    #         edge_type_count: 1, 
    #         id: "ont-7d3e9a1c5b2f4e8a9c0d1e2f3a4b5c6d", 
    #         node_type_count: 2, 
    #         published_at: Time.parse("2026-11-02T17:45:10Z"), 
    #         status: "PUBLISHED", 
    #         updated_at: Time.parse("2026-11-02T17:45:10Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_ontologies({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].name #=> String
    #   resp.items[0].description #=> String
    #   resp.items[0].status #=> String, one of "DRAFT", "PUBLISHED"
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].ontology_induction_id #=> String
    #   resp.items[0].default_version #=> String
    #   resp.items[0].published_at #=> Time
    #   resp.items[0].node_type_count #=> Integer
    #   resp.items[0].edge_type_count #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListOntologies AWS API Documentation
    #
    # @overload list_ontologies(params = {})
    # @param [Hash] params ({})
    def list_ontologies(params = {}, options = {})
      req = build_request(:list_ontologies, params)
      req.send_request(options)
    end

    # Lists the ontology inductions in your account.
    #
    # @option params [Integer] :max_results
    #   The maximum number of inductions to return in one page, from 1 to 100.
    #   Defaults to 50.
    #
    # @option params [String] :next_token
    #   Opaque continuation token from a prior response's nextToken. Omit on
    #   the first page.
    #
    # @return [Types::ListOntologyInductionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListOntologyInductionsResponse#items #items} => Array&lt;Types::OntologyInductionSummary&gt;
    #   * {Types::ListOntologyInductionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List ontology inductions
    #
    #   # The following example lists the ontology inductions in the account: one that created a DRAFT ontology and one that was
    #   # cancelled.
    #
    #   resp = client.list_ontology_inductions({
    #     max_results: 50, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         arn: "arn:aws:context:us-east-1:111122223333:ontology-induction/oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #         created_at: Time.parse("2026-11-04T16:20:05Z"), 
    #         id: "oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #         ontology_arn: "arn:aws:context:us-east-1:111122223333:ontology/ont-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #         ontology_description: "Books, authors, members, and loans for a lending library.", 
    #         ontology_id: "ont-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #         ontology_name: "library-catalog", 
    #         status: "DRAFT", 
    #         updated_at: Time.parse("2026-11-04T16:23:41Z"), 
    #       }, 
    #       {
    #         arn: "arn:aws:context:us-east-1:111122223333:ontology-induction/oi-9e8d7c6b5a4f4e3d8c2b1a0f9e8d7c6b", 
    #         created_at: Time.parse("2026-11-03T09:12:44Z"), 
    #         id: "oi-9e8d7c6b5a4f4e3d8c2b1a0f9e8d7c6b", 
    #         ontology_name: "support-tickets", 
    #         status: "CANCELLED", 
    #         updated_at: Time.parse("2026-11-03T09:13:44Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_ontology_inductions({
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].ontology_name #=> String
    #   resp.items[0].ontology_description #=> String
    #   resp.items[0].ontology_id #=> String
    #   resp.items[0].ontology_arn #=> String
    #   resp.items[0].status #=> String, one of "INDUCING", "DRAFT", "FAILED", "CANCELLED"
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListOntologyInductions AWS API Documentation
    #
    # @overload list_ontology_inductions(params = {})
    # @param [Hash] params ({})
    def list_ontology_inductions(params = {}, options = {})
      req = build_request(:list_ontology_inductions, params)
      req.send_request(options)
    end

    # Returns the tags on an agent context, connection, curation policy,
    # customer-owned ontology, or ontology induction.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource whose tags you want to list.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Hash&lt;String,String&gt;
    #
    #
    # @example Example: List the tags on an agent context
    #
    #   # The following example lists the tags on the agent context ac-a1b2c3d4e5f64a7b8c9d0e1f2a3b4c5d.
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-a1b2c3d4e5f64a7b8c9d0e1f2a3b4c5d", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     tags: {
    #       "environment" => "production", 
    #       "team" => "sales-analytics", 
    #     }, 
    #   }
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Lists an agent context's tasks, newest first.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context, as an ID or ARN.
    #
    # @option params [String] :status
    #   Specify a status to list only the tasks with that status.
    #
    # @option params [String] :type
    #   Specify a type to list only the tasks of that type.
    #
    # @option params [Integer] :max_results
    #   The maximum number of tasks to return in one page, from 1–100. The
    #   service can return fewer. Defaults to 20. A value outside 1–100 fails
    #   with `ValidationException`.
    #
    # @option params [String] :next_token
    #   The pagination token from a previous ListTasks response. Omit it for
    #   the first page, and keep the `status` and `type` filters the same on
    #   every page.
    #
    # @return [Types::ListTasksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTasksResponse#items #items} => Array&lt;Types::TaskSummary&gt;
    #   * {Types::ListTasksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the tasks of an agent context
    #
    #   # The following example lists the tasks of an agent context, newest first.
    #
    #   resp = client.list_tasks({
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         type: "IMPORT_ONTOLOGY", 
    #         agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #         arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53/task/task-91d4a7e2c3b84f6a9e1d5c7b2a8f0e46", 
    #         created_at: Time.parse("2026-11-21T09:15:30Z"), 
    #         id: "task-91d4a7e2c3b84f6a9e1d5c7b2a8f0e46", 
    #         statistics: {
    #           number_of_change_sets_auto_approved: 0, 
    #           number_of_change_sets_created: 0, 
    #         }, 
    #         status: "FAILED", 
    #         status_message: "Imported 0 of 1 ontologies. Failed: arn:aws:context:us-east-1:111122223333:ontology/ont-5b8e1f4a9c2d4e7fb3a6c0d9e8f1a274 (this ontology version is already imported into the graph)", 
    #         status_reason_code: "ONTOLOGY_ALREADY_IMPORTED", 
    #         updated_at: Time.parse("2026-11-21T09:16:02Z"), 
    #       }, 
    #       {
    #         type: "IMPORT_DATA_DICTIONARY", 
    #         agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #         arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53/task/task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #         created_at: Time.parse("2026-11-20T17:42:05Z"), 
    #         description: "Import the sales data dictionary", 
    #         id: "task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #         statistics: {
    #           number_of_change_sets_auto_approved: 0, 
    #           number_of_change_sets_created: 2, 
    #         }, 
    #         status: "COMPLETED", 
    #         updated_at: Time.parse("2026-11-20T17:48:51Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tasks({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     status: "PENDING", # accepts PENDING, IN_PROGRESS, COMPLETED, FAILED, CANCELLING, CANCELLED
    #     type: "IMPORT_DATA_DICTIONARY", # accepts IMPORT_DATA_DICTIONARY, IMPORT_VERIFIED_QUERIES, IMPORT_ONTOLOGY
    #     max_results: 1,
    #     next_token: "PaginationToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].id #=> String
    #   resp.items[0].arn #=> String
    #   resp.items[0].agent_context_id #=> String
    #   resp.items[0].type #=> String, one of "IMPORT_DATA_DICTIONARY", "IMPORT_VERIFIED_QUERIES", "IMPORT_ONTOLOGY"
    #   resp.items[0].status #=> String, one of "PENDING", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.items[0].description #=> String
    #   resp.items[0].created_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].status_reason_code #=> String, one of "GRAPH_NOT_ACTIVE", "ONTOLOGY_INVALID", "ONTOLOGY_IMPORT_UNAVAILABLE", "ONTOLOGY_ALREADY_IMPORTED"
    #   resp.items[0].status_message #=> String
    #   resp.items[0].statistics.number_of_documents_analyzed #=> Integer
    #   resp.items[0].statistics.number_of_change_sets_created #=> Integer
    #   resp.items[0].statistics.number_of_change_sets_auto_approved #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListTasks AWS API Documentation
    #
    # @overload list_tasks(params = {})
    # @param [Hash] params ({})
    def list_tasks(params = {}, options = {})
      req = build_request(:list_tasks, params)
      req.send_request(options)
    end

    # Attaches a resource-based policy to an agent context, or replaces the
    # one it has. The policy controls which other accounts can call
    # operations on the agent context. Returns the policy's revision ID.
    #
    # @option params [required, String] :resource_arn
    #   ARN of the agent context to attach the policy to.
    #
    # @option params [required, String] :policy
    #   The resource-based policy document.
    #
    #   **SDK automatically handles json encoding and base64 encoding for you
    #   when the required value (Hash, Array, etc.) is provided according to
    #   the description.**
    #
    # @option params [String] :expected_revision_id
    #   The revision that you last read. The write succeeds only if it matches
    #   the stored revision.
    #
    # @return [Types::PutResourcePolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutResourcePolicyResponse#resource_arn #resource_arn} => String
    #   * {Types::PutResourcePolicyResponse#revision_id #revision_id} => String
    #
    #
    # @example Example: Attach a resource-based policy to an agent context
    #
    #   # The following example lets account 444455556666 also get an agent context, in addition to searching and traversing it,
    #   # replacing the policy at the revision that GetResourcePolicy returned.
    #
    #   resp = client.put_resource_policy({
    #     expected_revision_id: "3c7e1a9f-2b4d-4e6a-8f0c-5d9b1e3a7c2f", 
    #     policy: "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowAnalyticsAccountRead\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::444455556666:root\"},\"Action\":[\"context:GetAgentContext\",\"context:SearchAgentContext\",\"context:TraverseAgentContext\"],\"Resource\":\"arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53\"}]}", 
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     revision_id: "9a4f2c6e-1d8b-4b3a-a7e5-0c2d6f8b1e49", 
    #   }
    #
    # @example Example: Put a policy with a stale revision ID, which fails with ConflictException
    #
    #   # The following example shows the ConflictException returned when expectedRevisionId doesn't match the stored revision
    #   # because another writer changed the policy first.
    #
    #   resp = client.put_resource_policy({
    #     expected_revision_id: "3c7e1a9f-2b4d-4e6a-8f0c-5d9b1e3a7c2f", 
    #     policy: "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowAnalyticsAccountRead\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::444455556666:root\"},\"Action\":[\"context:SearchAgentContext\",\"context:TraverseAgentContext\"],\"Resource\":\"arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53\"}]}", 
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_resource_policy({
    #     resource_arn: "ResourcePolicyResourceArn", # required
    #     policy: "ResourcePolicy", # required
    #     expected_revision_id: "RevisionId",
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_arn #=> String
    #   resp.revision_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PutResourcePolicy AWS API Documentation
    #
    # @overload put_resource_policy(params = {})
    # @param [Hash] params ({})
    def put_resource_policy(params = {}, options = {})
      req = build_request(:put_resource_policy, params)
      req.send_request(options)
    end

    # Submits an agent's execution traces so that AWS Context can extract
    # reusable knowledge and skills from them. Call it when an agent
    # finishes a task or session that is worth learning from. In
    # `agentContextArns`, name the agent contexts that the traces are about.
    # AWS Context analyzes the traces for each of them.
    #
    # Each `traceDocuments` entry is one raw trace document in the trace
    # schema that `format` selects. You can send 1–100 documents per call.
    # Each document can be up to 5 MiB before encoding. If you use an AWS
    # SDK, pass each document's raw bytes. If you call PutTrace through the
    # agent context's MCP server or another JSON client, send each document
    # as a base64-encoded string. To send a larger trace, split it across
    # calls that share a `sessionId`.
    #
    # `sessionId` groups related calls into one session. If you omit it, AWS
    # Context generates one and returns it in the response so that you can
    # reuse it.
    #
    # Each agent context can hold up to 100,000 trace documents. If a
    # request would exceed this quota, it fails with
    # `ServiceQuotaExceededException`, and AWS Context stores no documents.
    # If a request fails for any other reason, AWS Context might have stored
    # some of its documents. To store the rest without duplicates, retry
    # with the same `clientToken`.
    #
    # @option params [String] :session_id
    #   The agent session this trace belongs to and the grouping key: multiple
    #   PutTrace calls with the same `sessionId` are one session. Optional. If
    #   you omit it, the service generates one and returns it in the response.
    #   It is not the `traceId`: an OTLP batch carries many trace\_ids under
    #   one session.
    #
    # @option params [String] :client_token
    #   Makes the call idempotent. A retry with the same token and the same
    #   request returns the same `sessionId` and does not write the traces
    #   again. Reusing the token fails with `ValidationException` if the
    #   request is different, or if another caller reuses it when
    #   `accessControlConfig` names no entries. A token is honored for 8 hours
    #   after its first use. When `accessControlConfig` names no entries and
    #   the caller's end user cannot be resolved at the time of the retry,
    #   the retry fails with `ValidationException` even if the first attempt
    #   stored traces. To complete them, resend with explicit entries under a
    #   new token.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :format
    #   The format of the documents in `traceDocuments`. Valid values:
    #
    #   * `OTEL` - OpenTelemetry traces in OTLP/JSON.
    #
    #   * `ANTHROPIC` - Claude Code session logs, one log line per document.
    #
    #   * `BEDROCK_CONVERSE` - Amazon Bedrock Converse messages, one message
    #     (`role` and `content`) per document, in conversation order.
    #
    #   * `KIRO` - Kiro IDE or Kiro CLI session logs.
    #
    # @option params [required, Array<String, StringIO, File>] :trace_documents
    #   The raw trace documents, in the trace schema that `format` selects.
    #   You can send 1–100 documents per call, and each document can be up to
    #   5 MiB (5,242,880 bytes) before encoding. If you use an AWS SDK, pass
    #   each document's raw bytes. If you call PutTrace through the agent
    #   context's MCP server or another JSON client, send each document as a
    #   base64-encoded string.
    #
    # @option params [required, Array<String>] :agent_context_arns
    #   The ARNs of the agent contexts that the traces are about: 1–10
    #   `agent-context/` ARNs that name at most 5 distinct agent contexts, in
    #   this Region and partition, all in your account. If you name more, the
    #   request fails with `ValidationException`. AWS Context authorizes
    #   `context:PutTrace` once for each agent context. If any authorization
    #   is denied, the whole call fails with `AccessDeniedException`, and
    #   nothing is stored. After authorization, if trace analysis is disabled
    #   for an agent context, the call fails with `ValidationException`, and
    #   nothing is stored.
    #
    # @option params [Hash<String,String>] :trace_metadata
    #   Client-supplied key-value pairs, stored with the traces as-is. The key
    #   `analysisMode` is reserved. A request that sets it fails with
    #   `AccessDeniedException`.
    #
    # @option params [Types::AccessControlConfig] :access_control_config
    #   The principals who can see the insights that AWS Context generates
    #   from the traces. If you provide entries, the caller is not included
    #   unless an entry names it.
    #
    #   If you provide no entries (`accessControlConfig` absent, or
    #   `accessControlList` absent or empty), only the end user that the
    #   caller's trusted identity propagation session names can see the
    #   insights. If the session names no end user, or there is no session,
    #   the call fails with `ValidationException` and stores nothing. In that
    #   case, name the principals, or send `ALLOW` for `*` so that every
    #   reader of the agent contexts can see the insights.
    #
    #   An entry other than `*` without `principalType`, a `principalId` that
    #   is not valid Unicode, or entries that total more than 65,536 bytes of
    #   UTF-8 are rejected with `ValidationException`. AWS Context stores
    #   principal IDs as given and does not verify them against a directory. A
    #   session's access control is the union of its traces' entries. A call
    #   that would take that union over 100 entries, or over 65,536 bytes of
    #   UTF-8, fails with `ValidationException` and stores nothing.
    #
    # @return [Types::PutTraceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutTraceResponse#session_id #session_id} => String
    #
    #
    # @example Example: Submit agent traces for analysis
    #
    #   # The following example submits two Amazon Bedrock Converse messages from one agent session so that AWS Context can learn
    #   # from them.
    #
    #   resp = client.put_trace({
    #     access_control_config: {
    #       access_control_list: [
    #         {
    #           access: "ALLOW", 
    #           principal_id: "*", 
    #         }, 
    #       ], 
    #     }, 
    #     agent_context_arns: [
    #       "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     ], 
    #     client_token: "9e4b2d7c-1a5f-4c38-b6e0-2f8d3a7c1b95", 
    #     format: "BEDROCK_CONVERSE", 
    #     session_id: "sales-analytics-session-0142", 
    #     trace_documents: [
    #       "eyJyb2xlIjoidXNlciIsImNvbnRlbnQiOlt7InRleHQiOiJXaGF0IHdlcmUgdG90YWwgc2FsZXMgaW4gdGhlIFdlc3QgcmVnaW9uIGxhc3QgcXVhcnRlcj8ifV19", 
    #       "eyJyb2xlIjoiYXNzaXN0YW50IiwiY29udGVudCI6W3sidGV4dCI6IlRvdGFsIHNhbGVzIGluIHRoZSBXZXN0IHJlZ2lvbiBmb3IgUTMgMjAyNiB3ZXJlIDQuMiBtaWxsaW9uIFVTRCwgZnJvbSBzYWxlcy5vcmRlcnMgZmlsdGVyZWQgb24gcmVnaW9uX2NvZGUgV0UuIn1dfQ==", 
    #     ], 
    #     trace_metadata: {
    #       "agentName" => "sales-analytics-agent", 
    #       "agentVersion" => "1.4.0", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     session_id: "sales-analytics-session-0142", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_trace({
    #     session_id: "SessionId",
    #     client_token: "ClientToken",
    #     format: "OTEL", # required, accepts OTEL, ANTHROPIC, BEDROCK_CONVERSE, KIRO
    #     trace_documents: ["data"], # required
    #     agent_context_arns: ["AgentContextArnString"], # required
    #     trace_metadata: {
    #       "TraceMetadataKey" => "TraceMetadataValue",
    #     },
    #     access_control_config: {
    #       access_control_list: [
    #         {
    #           access: "ALLOW", # required, accepts ALLOW, DENY
    #           principal_id: "PrincipalId", # required
    #           principal_type: "USER", # accepts USER, GROUP
    #         },
    #       ],
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.session_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PutTrace AWS API Documentation
    #
    # @overload put_trace(params = {})
    # @param [Hash] params ({})
    def put_trace(params = {}, options = {})
      req = build_request(:put_trace, params)
      req.send_request(options)
    end

    # Rejects a curation proposal. Its change is not applied to the agent
    # context.
    #
    # @option params [required, String] :curation_proposal_id
    #   The ID of the proposal to reject.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context that the proposal belongs to, by its ID or ARN. If
    #   the proposal belongs to another agent context, the request fails with
    #   `ResourceNotFoundException`.
    #
    # @option params [required, String] :revision_id
    #   The revisionId the curator observed. A mismatch means a stale view.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. For 8 hours, a retry with the same token returns
    #   the rejected proposal, and the same token used with another proposal
    #   returns a `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::RejectCurationProposalResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RejectCurationProposalResponse#change_set_id #change_set_id} => String
    #   * {Types::RejectCurationProposalResponse#title #title} => String
    #   * {Types::RejectCurationProposalResponse#generated_by #generated_by} => String
    #   * {Types::RejectCurationProposalResponse#revision_id #revision_id} => String
    #   * {Types::RejectCurationProposalResponse#status #status} => String
    #   * {Types::RejectCurationProposalResponse#status_reason_code #status_reason_code} => String
    #   * {Types::RejectCurationProposalResponse#access_control #access_control} => String
    #   * {Types::RejectCurationProposalResponse#agent_context_id #agent_context_id} => String
    #   * {Types::RejectCurationProposalResponse#expires_at #expires_at} => Time
    #   * {Types::RejectCurationProposalResponse#created_at #created_at} => Time
    #   * {Types::RejectCurationProposalResponse#updated_at #updated_at} => Time
    #   * {Types::RejectCurationProposalResponse#status_reason #status_reason} => Types::StatusReason
    #   * {Types::RejectCurationProposalResponse#id #id} => String
    #   * {Types::RejectCurationProposalResponse#triggering_policies #triggering_policies} => Array&lt;Types::TriggeringPolicy&gt;
    #
    #
    # @example Example: Reject a curation proposal
    #
    #   # The following example rejects a curation proposal that is waiting for review, so AWS Context doesn't apply its change
    #   # set to the agent context.
    #
    #   resp = client.reject_curation_proposal({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     client_token: "8a1c3e5b-7d9f-4b2d-a6c8-0e2f4a6b8d1c", 
    #     curation_proposal_id: "cp-1331654b3cbad6b265e09a4588a4e32f", 
    #     revision_id: "c4e6a8b0-2d1f-4a3c-9e5b-7d9f1b3a5c7e", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     access_control: "NO_ACL", 
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_id: "cs-2d4f6a8c0e1b3d5f7a9c1e3b5d7f9a0c", 
    #     created_at: Time.parse("2026-11-17T22:41:31Z"), 
    #     generated_by: "DATA_SOURCE_INGESTION", 
    #     id: "cp-1331654b3cbad6b265e09a4588a4e32f", 
    #     revision_id: "f2b4d6a8-0c1e-4f3a-b5d7-9e1a3c5f7b9d", 
    #     status: "REJECTED", 
    #     title: "Update 'customers' and 1 more entity, and 1 relationship", 
    #     triggering_policies: [
    #       {
    #         policy_id: "pol-6b8d0f2a4c1e4b7d9a3c5e7f1b3d5a8c", 
    #       }, 
    #     ], 
    #     updated_at: Time.parse("2026-11-19T09:12:07Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reject_curation_proposal({
    #     curation_proposal_id: "CurationProposalId", # required
    #     agent_context_id: "AgentContextIdentifier", # required
    #     revision_id: "CurationProposalRevision", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.change_set_id #=> String
    #   resp.title #=> String
    #   resp.generated_by #=> String, one of "DATA_SOURCE_EXTRACTION", "DATA_SOURCE_INGESTION", "ENTITY_RESOLUTION", "ONTOLOGY_GROUNDING", "TRACE_ANALYSIS", "IMPORT_DATA_DICTIONARY_TASK", "IMPORT_VERIFIED_QUERIES_TASK", "IMPORT_ONTOLOGY_TASK", "DIRECT_MODIFICATION"
    #   resp.revision_id #=> String
    #   resp.status #=> String, one of "PENDING_REVIEW", "APPROVED", "REJECTED", "SUPERSEDED", "FAILED", "PUBLISHING", "ARCHIVED"
    #   resp.status_reason_code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.agent_context_id #=> String
    #   resp.expires_at #=> Time
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.status_reason.code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.status_reason.message #=> String
    #   resp.id #=> String
    #   resp.triggering_policies #=> Array
    #   resp.triggering_policies[0].policy_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/RejectCurationProposal AWS API Documentation
    #
    # @overload reject_curation_proposal(params = {})
    # @param [Hash] params ({})
    def reject_curation_proposal(params = {}, options = {})
      req = build_request(:reject_curation_proposal, params)
      req.send_request(options)
    end

    # Searches an agent context for entities matching a query. Returns
    # ranked entities with relevance scores and metadata. To see the edges
    # around a result node, pass its node ID to TraverseAgentContext.
    #
    # @option params [Integer] :max_results
    #   Maximum number of results to return per page.
    #
    # @option params [String] :next_token
    #   Opaque continuation token from a prior response. Omit on the first
    #   page.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to search, by ID or full Amazon Resource Name (ARN).
    #
    # @option params [required, String] :query
    #   The natural-language query or keywords to search for in the agent
    #   context. AWS Context interprets it based on `searchType`: as literal
    #   text for `KEYWORD`, as a semantic concept for `SEMANTIC`, or as both
    #   for `AUTO`.
    #
    # @option params [Types::SearchFilter] :filter
    #   Optional filter on node attributes: a single comparison, or `andAll`
    #   of comparisons that must all match.
    #
    # @option params [required, String] :search_type
    #   The search strategy to use. Valid values:
    #
    #   * `KEYWORD` - Full-text keyword matching (BM25).
    #
    #   * `SEMANTIC` - Vector similarity of embeddings.
    #
    #   * `AUTO` - Keyword matches first, then semantic matches for the
    #     remaining results.
    #
    # @return [Types::SearchAgentContextResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SearchAgentContextResponse#next_token #next_token} => String
    #   * {Types::SearchAgentContextResponse#items #items} => Array&lt;Types::SearchAgentContextResultEntity&gt;
    #   * {Types::SearchAgentContextResponse#authorization_required #authorization_required} => Types::AuthorizationRequired
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Search an agent context
    #
    #   # The following example runs a semantic search for customer orders and returns the two best-matching nodes, an AWS Glue
    #   # table and one of its columns.
    #
    #   resp = client.search_agent_context({
    #     agent_context_id: "ac-0123456789abcdef0123456789abcdef", 
    #     max_results: 5, 
    #     query: "customer orders", 
    #     search_type: "SEMANTIC", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         entity_type: "NODE", 
    #         node_id: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #         properties: {
    #           "name" => {
    #             string_value: "orders", 
    #           }, 
    #           "aws:context:connection-arns" => {
    #             string_value: "[\"arn:aws:context:us-east-1:111122223333:connection/conn-0123456789abcdef0123456789abcdef\"]", 
    #           }, 
    #           "createdAt" => {
    #             string_value: "2026-10-14T09:12:41Z", 
    #           }, 
    #           "databaseName" => {
    #             string_value: "sales_analytics", 
    #           }, 
    #           "nodeType" => {
    #             string_value: "AWS::CONTEXT::TABLE", 
    #           }, 
    #           "tableArn" => {
    #             string_value: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #           }, 
    #           "updatedAt" => {
    #             string_value: "2026-10-14T09:12:41Z", 
    #           }, 
    #         }, 
    #         score: 1.0412, 
    #       }, 
    #       {
    #         entity_type: "NODE", 
    #         node_id: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_analytics%252Forders:customer_id", 
    #         properties: {
    #           "name" => {
    #             string_value: "customer_id", 
    #           }, 
    #           "aws:context:connection-arns" => {
    #             string_value: "[\"arn:aws:context:us-east-1:111122223333:connection/conn-0123456789abcdef0123456789abcdef\"]", 
    #           }, 
    #           "columnName" => {
    #             string_value: "customer_id", 
    #           }, 
    #           "dataType" => {
    #             string_value: "string", 
    #           }, 
    #           "isPartitionKey" => {
    #             bool_value: false, 
    #           }, 
    #           "nodeType" => {
    #             string_value: "AWS::CONTEXT::COLUMN", 
    #           }, 
    #           "tableArn" => {
    #             string_value: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #           }, 
    #           "tableNodeId" => {
    #             string_value: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #           }, 
    #           "vendor" => {
    #             string_value: "GLUE", 
    #           }, 
    #         }, 
    #         score: 0.9137, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.search_agent_context({
    #     max_results: 1,
    #     next_token: "String",
    #     agent_context_id: "AgentContextIdentifier", # required
    #     query: "SearchAgentContextRequestQueryString", # required
    #     filter: {
    #       equal_to: {
    #         key: "FilterAttributeKeyString", # required
    #         value: { # required
    #           string_value: "EntityFilterValue",
    #           number_value: 1.0,
    #           boolean_value: false,
    #           string_list_value: ["EntityFilterValue"],
    #         },
    #       },
    #       not_equal_to: {
    #         key: "FilterAttributeKeyString", # required
    #         value: { # required
    #           string_value: "EntityFilterValue",
    #           number_value: 1.0,
    #           boolean_value: false,
    #           string_list_value: ["EntityFilterValue"],
    #         },
    #       },
    #       greater_than: {
    #         key: "FilterAttributeKeyString", # required
    #         value: { # required
    #           string_value: "EntityFilterValue",
    #           number_value: 1.0,
    #           boolean_value: false,
    #           string_list_value: ["EntityFilterValue"],
    #         },
    #       },
    #       greater_than_or_equal_to: {
    #         key: "FilterAttributeKeyString", # required
    #         value: { # required
    #           string_value: "EntityFilterValue",
    #           number_value: 1.0,
    #           boolean_value: false,
    #           string_list_value: ["EntityFilterValue"],
    #         },
    #       },
    #       less_than: {
    #         key: "FilterAttributeKeyString", # required
    #         value: { # required
    #           string_value: "EntityFilterValue",
    #           number_value: 1.0,
    #           boolean_value: false,
    #           string_list_value: ["EntityFilterValue"],
    #         },
    #       },
    #       less_than_or_equal_to: {
    #         key: "FilterAttributeKeyString", # required
    #         value: { # required
    #           string_value: "EntityFilterValue",
    #           number_value: 1.0,
    #           boolean_value: false,
    #           string_list_value: ["EntityFilterValue"],
    #         },
    #       },
    #       in: {
    #         key: "FilterAttributeKeyString", # required
    #         value: { # required
    #           string_value: "EntityFilterValue",
    #           number_value: 1.0,
    #           boolean_value: false,
    #           string_list_value: ["EntityFilterValue"],
    #         },
    #       },
    #       and_all: [
    #         {
    #           # recursive SearchFilter
    #         },
    #       ],
    #     },
    #     search_type: "KEYWORD", # required, accepts KEYWORD, SEMANTIC, AUTO
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.items #=> Array
    #   resp.items[0].node_id #=> String
    #   resp.items[0].edge_id.from #=> String
    #   resp.items[0].edge_id.to #=> String
    #   resp.items[0].entity_type #=> String, one of "NODE", "EDGE"
    #   resp.items[0].summary #=> String
    #   resp.items[0].score #=> Float
    #   resp.items[0].properties #=> Hash
    #   resp.items[0].properties["MetadataKey"].string_value #=> String
    #   resp.items[0].properties["MetadataKey"].int_value #=> Integer
    #   resp.items[0].properties["MetadataKey"].long_value #=> Integer
    #   resp.items[0].properties["MetadataKey"].bool_value #=> Boolean
    #   resp.items[0].properties["MetadataKey"].float_value #=> Float
    #   resp.items[0].properties["MetadataKey"].double_value #=> Float
    #   resp.items[0].properties["MetadataKey"].string_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].string_list_value[0] #=> String
    #   resp.items[0].properties["MetadataKey"].int_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].int_list_value[0] #=> Integer
    #   resp.items[0].properties["MetadataKey"].long_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].long_list_value[0] #=> Integer
    #   resp.items[0].properties["MetadataKey"].float_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].float_list_value[0] #=> Float
    #   resp.items[0].properties["MetadataKey"].double_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].double_list_value[0] #=> Float
    #   resp.items[0].properties["MetadataKey"].bool_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   resp.authorization_required.authorization_url #=> String
    #   resp.authorization_required.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SearchAgentContext AWS API Documentation
    #
    # @overload search_agent_context(params = {})
    # @param [Hash] params ({})
    def search_agent_context(params = {}, options = {})
      req = build_request(:search_agent_context, params)
      req.send_request(options)
    end

    # Starts an ontology induction, which induces a draft ontology from the
    # documents that you provide. The induction runs asynchronously. To get
    # its status, call GetOntologyInduction. When the induction's status is
    # `DRAFT`, AWS Context has created the ontology as a `DRAFT`:
    # GetOntologyInduction returns the ontology's ID, and GetOntology
    # returns the draft. To publish the draft, use the AWS Context console.
    # Because AWS Context creates the ontology on your behalf, you need
    # `context:CreateOntology` permission in addition to
    # `context:StartOntologyInduction`. If you specify tags, you also need
    # `context:TagResource` permission.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. A retry of the same request with the same token
    #   returns the induction that the first request created, and the same
    #   token used with a different request returns a `ValidationException`.
    #   If that induction, or the ontology it created, was deleted since, a
    #   retry with the token fails with `ConflictException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :ontology_name
    #   The new ontology's display name.
    #
    # @option params [String] :ontology_description
    #   Optional. The new ontology's description. An empty string is the same
    #   as none.
    #
    # @option params [required, Types::OntologyInductionInputConfig] :input_config
    #   The input to induce the ontology from. Set exactly one member.
    #
    # @option params [String] :seed_ontology_id
    #   Optional. An existing ontology to start from, by ID or ARN. If you
    #   omit it, AWS Context induces the ontology from the documents alone.
    #   The seed must be an ontology that you own, it must be `PUBLISHED`, and
    #   its current version must be derived from a Turtle source document. You
    #   also need `context:GetOntology` permission on the seed. If the seed
    #   doesn't exist, the request fails with `ResourceNotFoundException`. If
    #   it can't be used, the request fails with `ValidationException`. If
    #   the seed's source document is deleted while the induction runs, is
    #   larger than 400,000 bytes, or doesn't parse, the induction fails with
    #   `SEED_INVALID`.
    #
    # @option params [String] :prompt
    #   Optional. Instructions for the induction.
    #
    # @option params [Hash<String,String>] :tags
    #   Tags to add to the induction when you create it: up to 200 in the
    #   request, of which at most 50 can be user tags. Keys can't start with
    #   `aws:`. To add tags, you also need `context:TagResource` permission on
    #   the new induction. If you specify more than 50 user tags, the request
    #   fails with `ServiceQuotaExceededException`, as on TagResource. If an
    #   AWS Organizations tag policy refuses a tag, the request fails with
    #   `ValidationException`. These tags go on the induction only.
    #   `ontologyTags` go on the ontology.
    #
    # @option params [Hash<String,String>] :ontology_tags
    #   Tags to add to the ontology the induction creates at DRAFT, with the
    #   same limits and rules as `tags`. They are checked here, and supplying
    #   them also requires `context:TagResource` on the new ontology. These
    #   tags go on the ontology only. `tags` go on the induction.
    #
    # @return [Types::StartOntologyInductionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartOntologyInductionResponse#id #id} => String
    #   * {Types::StartOntologyInductionResponse#arn #arn} => String
    #   * {Types::StartOntologyInductionResponse#status #status} => String
    #
    #
    # @example Example: Start an ontology induction
    #
    #   # The following example starts an ontology induction from one Markdown document; the induction runs asynchronously and
    #   # creates a DRAFT ontology when it finishes.
    #
    #   resp = client.start_ontology_induction({
    #     client_token: "8b0e6d4c-2a1f-4c3e-9d7b-5a6f7e8d9c0b", 
    #     input_config: {
    #       documents: [
    #         {
    #           name: "catalog-overview.md", 
    #           content: "IyBMaWJyYXJ5IGNhdGFsb2cKCkVhY2ggYm9vayBoYXMgYW4gSVNCTiwgYSB0aXRsZSwgYW5kIG9uZSBvciBtb3JlIGF1dGhvcnMuIE1lbWJlcnMgYm9ycm93IGNvcGllcyBvZiBib29rcyB0aHJvdWdoIGxvYW5zIHRoYXQgaGF2ZSBhIGR1ZSBkYXRlLgo=", 
    #           content_type: "MARKDOWN", 
    #         }, 
    #       ], 
    #     }, 
    #     ontology_description: "Books, authors, members, and loans for a lending library.", 
    #     ontology_name: "library-catalog", 
    #     prompt: "Model books, authors, library members, and loans. Give every type a stable identifier.", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:context:us-east-1:111122223333:ontology-induction/oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #     id: "oi-4f2a9c7e1b3d4e6f8a0b2c4d6e8f0a1b", 
    #     status: "INDUCING", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_ontology_induction({
    #     client_token: "ClientToken",
    #     ontology_name: "OntologyName", # required
    #     ontology_description: "UserDefinedString",
    #     input_config: { # required
    #       documents: [
    #         {
    #           name: "OntologyInductionDocumentName", # required
    #           content_type: "PDF", # required, accepts PDF, TXT, MARKDOWN, CSV, JSON, YAML, DOC, DOCX, HTML
    #           content: "data", # required
    #         },
    #       ],
    #     },
    #     seed_ontology_id: "OntologyIdentifier",
    #     prompt: "OntologyInductionPrompt",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     ontology_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.status #=> String, one of "INDUCING", "DRAFT", "FAILED", "CANCELLED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StartOntologyInduction AWS API Documentation
    #
    # @overload start_ontology_induction(params = {})
    # @param [Hash] params ({})
    def start_ontology_induction(params = {}, options = {})
      req = build_request(:start_ontology_induction, params)
      req.send_request(options)
    end

    # Starts a task that imports a data dictionary, verified queries, or
    # ontologies into an agent context. The task runs asynchronously and
    # records the changes it makes as change sets. GetTask returns its
    # status.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context, as an ID or ARN.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the request completes no more than one time. The token is scoped to
    #   your account and the agent context. If you reuse a token on the same
    #   agent context with different parameters, the request fails with
    #   `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :description
    #   A description of the task. Up to 1,024 characters, with no control
    #   characters.
    #
    # @option params [required, Types::TaskInputConfiguration] :input_configuration
    #   What the task imports. Set exactly one member. The member that you set
    #   determines the task's `type`.
    #
    # @option params [Types::AccessControlConfig] :access_control_config
    #   Who can see the content that the task adds to the agent context. AWS
    #   Context supports only one entry: `ALLOW` with `principalId` `*`, so
    #   that every reader of the agent context can see it. If you omit it or
    #   send no entries, AWS Context uses that entry. If you name any other
    #   principal, include a `DENY` entry, or send more than one entry, the
    #   request fails with `ValidationException`, and no task is started.
    #
    # @return [Types::StartTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartTaskResponse#id #id} => String
    #   * {Types::StartTaskResponse#arn #arn} => String
    #   * {Types::StartTaskResponse#agent_context_id #agent_context_id} => String
    #   * {Types::StartTaskResponse#type #type} => String
    #   * {Types::StartTaskResponse#status #status} => String
    #   * {Types::StartTaskResponse#description #description} => String
    #   * {Types::StartTaskResponse#created_at #created_at} => Time
    #   * {Types::StartTaskResponse#updated_at #updated_at} => Time
    #   * {Types::StartTaskResponse#status_reason_code #status_reason_code} => String
    #   * {Types::StartTaskResponse#status_message #status_message} => String
    #   * {Types::StartTaskResponse#statistics #statistics} => Types::TaskStatistics
    #   * {Types::StartTaskResponse#input_configuration #input_configuration} => Types::TaskInputConfigurationSummary
    #   * {Types::StartTaskResponse#outputs #outputs} => Array&lt;Types::TaskOutput&gt;
    #
    #
    # @example Example: Import a data dictionary into an agent context
    #
    #   # The following example starts a task that imports a CSV data dictionary that describes the columns of a sales table.
    #
    #   resp = client.start_task({
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     client_token: "3c8f1a2e-6b4d-4f9a-8e2c-1d7b5a9f0e64", 
    #     description: "Import the sales data dictionary", 
    #     input_configuration: {
    #       import_data_dictionary: {
    #         documents: [
    #           {
    #             name: "sales-columns.csv", 
    #             content: "Y29sdW1uLHRhYmxlLGRlc2NyaXB0aW9uCm9yZGVyX3RvdGFsLHNhbGVzLm9yZGVycyxPcmRlciBhbW91bnQgaW4gVVNEIGFmdGVyIGRpc2NvdW50cwpyZWdpb25fY29kZSxzYWxlcy5vcmRlcnMsVHdvLWxldHRlciBzYWxlcyByZWdpb24gY29kZQo=", 
    #             content_type: "CSV", 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     type: "IMPORT_DATA_DICTIONARY", 
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53/task/task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #     created_at: Time.parse("2026-11-20T17:42:05Z"), 
    #     description: "Import the sales data dictionary", 
    #     id: "task-6e2b9f1c4a7d4e38b5c0a9f2d7e1b364", 
    #     input_configuration: {
    #       import_data_dictionary: {
    #         documents: [
    #           {
    #             name: "sales-columns.csv", 
    #             content_type: "CSV", 
    #             size_bytes: 140, 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #     status: "PENDING", 
    #     updated_at: Time.parse("2026-11-20T17:42:05Z"), 
    #   }
    #
    # @example Example: Import an ontology into an agent context
    #
    #   # The following example starts a task that imports version 1.2.0 of an ontology into an agent context.
    #
    #   resp = client.start_task({
    #     access_control_config: {
    #       access_control_list: [
    #         {
    #           access: "ALLOW", 
    #           principal_id: "*", 
    #         }, 
    #       ], 
    #     }, 
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     input_configuration: {
    #       import_ontology: {
    #         ontologies: [
    #           {
    #             ontology_id: "ont-5b8e1f4a9c2d4e7fb3a6c0d9e8f1a274", 
    #             ontology_version: "1.2.0", 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     type: "IMPORT_ONTOLOGY", 
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53/task/task-91d4a7e2c3b84f6a9e1d5c7b2a8f0e46", 
    #     created_at: Time.parse("2026-11-21T09:15:30Z"), 
    #     id: "task-91d4a7e2c3b84f6a9e1d5c7b2a8f0e46", 
    #     input_configuration: {
    #       import_ontology: {
    #         ontologies: [
    #           {
    #             ontology_arn: "arn:aws:context:us-east-1:111122223333:ontology/ont-5b8e1f4a9c2d4e7fb3a6c0d9e8f1a274", 
    #             ontology_version: "1.2.0", 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #     status: "PENDING", 
    #     updated_at: Time.parse("2026-11-21T09:15:30Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_task({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     client_token: "ClientToken",
    #     description: "TaskDescription",
    #     input_configuration: { # required
    #       import_data_dictionary: {
    #         documents: [ # required
    #           {
    #             name: "DocumentName", # required
    #             content_type: "CSV", # required, accepts CSV, JSON, YAML, MARKDOWN, SQL, TXT
    #             content: "data", # required
    #           },
    #         ],
    #       },
    #       import_verified_queries: {
    #         documents: [ # required
    #           {
    #             name: "DocumentName", # required
    #             content_type: "CSV", # required, accepts CSV, JSON, YAML, MARKDOWN, SQL, TXT
    #             content: "data", # required
    #           },
    #         ],
    #       },
    #       import_ontology: {
    #         ontologies: [ # required
    #           {
    #             ontology_id: "OntologyIdentifier", # required
    #             ontology_version: "OntologyVersionString",
    #           },
    #         ],
    #       },
    #     },
    #     access_control_config: {
    #       access_control_list: [
    #         {
    #           access: "ALLOW", # required, accepts ALLOW, DENY
    #           principal_id: "PrincipalId", # required
    #           principal_type: "USER", # accepts USER, GROUP
    #         },
    #       ],
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.agent_context_id #=> String
    #   resp.type #=> String, one of "IMPORT_DATA_DICTIONARY", "IMPORT_VERIFIED_QUERIES", "IMPORT_ONTOLOGY"
    #   resp.status #=> String, one of "PENDING", "IN_PROGRESS", "COMPLETED", "FAILED", "CANCELLING", "CANCELLED"
    #   resp.description #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.status_reason_code #=> String, one of "GRAPH_NOT_ACTIVE", "ONTOLOGY_INVALID", "ONTOLOGY_IMPORT_UNAVAILABLE", "ONTOLOGY_ALREADY_IMPORTED"
    #   resp.status_message #=> String
    #   resp.statistics.number_of_documents_analyzed #=> Integer
    #   resp.statistics.number_of_change_sets_created #=> Integer
    #   resp.statistics.number_of_change_sets_auto_approved #=> Integer
    #   resp.input_configuration.import_data_dictionary.documents #=> Array
    #   resp.input_configuration.import_data_dictionary.documents[0].name #=> String
    #   resp.input_configuration.import_data_dictionary.documents[0].size_bytes #=> Integer
    #   resp.input_configuration.import_data_dictionary.documents[0].content_type #=> String, one of "CSV", "JSON", "YAML", "MARKDOWN", "SQL", "TXT"
    #   resp.input_configuration.import_verified_queries.documents #=> Array
    #   resp.input_configuration.import_verified_queries.documents[0].name #=> String
    #   resp.input_configuration.import_verified_queries.documents[0].size_bytes #=> Integer
    #   resp.input_configuration.import_verified_queries.documents[0].content_type #=> String, one of "CSV", "JSON", "YAML", "MARKDOWN", "SQL", "TXT"
    #   resp.input_configuration.import_ontology.ontologies #=> Array
    #   resp.input_configuration.import_ontology.ontologies[0].ontology_arn #=> String
    #   resp.input_configuration.import_ontology.ontologies[0].ontology_version #=> String
    #   resp.outputs #=> Array
    #   resp.outputs[0].change_set.change_set_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StartTask AWS API Documentation
    #
    # @overload start_task(params = {})
    # @param [Hash] params ({})
    def start_task(params = {}, options = {})
      req = build_request(:start_task, params)
      req.send_request(options)
    end

    # Adds tags to an agent context, connection, curation policy,
    # customer-owned ontology, or ontology induction.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to tag.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The tags to add, 1–200 per request. Keys must not start with `aws:`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Add tags to an agent context
    #
    #   # The following example adds two tags to the agent context ac-a1b2c3d4e5f64a7b8c9d0e1f2a3b4c5d.
    #
    #   resp = client.tag_resource({
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-a1b2c3d4e5f64a7b8c9d0e1f2a3b4c5d", 
    #     tags: {
    #       "environment" => "production", 
    #       "team" => "sales-analytics", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Returns the neighbors of a seed node in an agent context, each with
    # its properties, hop distance, and the edges that connect it to the
    # seed. To get the seed node ID, call SearchAgentContext.
    #
    # @option params [Integer] :max_results
    #   Maximum total neighbors to return per page.
    #
    # @option params [String] :next_token
    #   Opaque continuation token from a prior response. Omit on the first
    #   page.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to traverse, by ID or full Amazon Resource Name
    #   (ARN).
    #
    # @option params [required, String] :node_id
    #   The ID of the seed node to start traversal from.
    #
    # @option params [required, Types::TraversalStrategy] :traversal_strategy
    #   Traversal directives: which edge types to follow, direction, and max
    #   depth.
    #
    # @return [Types::TraverseAgentContextResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::TraverseAgentContextResponse#next_token #next_token} => String
    #   * {Types::TraverseAgentContextResponse#items #items} => Array&lt;Types::NeighborNode&gt;
    #   * {Types::TraverseAgentContextResponse#authorization_required #authorization_required} => Types::AuthorizationRequired
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Traverse from a node
    #
    #   # The following example follows outgoing HAS_COLUMN edges one hop from an AWS Glue table node, and returns two of the
    #   # table's columns with the edge that connects each one to the table.
    #
    #   resp = client.traverse_agent_context({
    #     agent_context_id: "ac-0123456789abcdef0123456789abcdef", 
    #     max_results: 2, 
    #     node_id: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #     traversal_strategy: {
    #       direction: "OUTGOING", 
    #       edge_types: [
    #         "AWS::CONTEXT::HAS_COLUMN", 
    #       ], 
    #       max_depth: 1, 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         depth: 1, 
    #         node_id: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_analytics%252Forders:order_id", 
    #         path_edges: [
    #           {
    #             edge_id: {
    #               from: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #               to: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_analytics%252Forders:order_id", 
    #             }, 
    #             properties: {
    #               "edgeType" => {
    #                 string_value: "AWS::CONTEXT::HAS_COLUMN", 
    #               }, 
    #               "vendor" => {
    #                 string_value: "GLUE", 
    #               }, 
    #             }, 
    #           }, 
    #         ], 
    #         properties: {
    #           "name" => {
    #             string_value: "order_id", 
    #           }, 
    #           "aws:context:connection-arns" => {
    #             string_value: "[\"arn:aws:context:us-east-1:111122223333:connection/conn-0123456789abcdef0123456789abcdef\"]", 
    #           }, 
    #           "columnName" => {
    #             string_value: "order_id", 
    #           }, 
    #           "dataType" => {
    #             string_value: "string", 
    #           }, 
    #           "isPartitionKey" => {
    #             bool_value: false, 
    #           }, 
    #           "nodeType" => {
    #             string_value: "AWS::CONTEXT::COLUMN", 
    #           }, 
    #           "tableArn" => {
    #             string_value: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #           }, 
    #           "tableNodeId" => {
    #             string_value: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #           }, 
    #           "vendor" => {
    #             string_value: "GLUE", 
    #           }, 
    #         }, 
    #       }, 
    #       {
    #         depth: 1, 
    #         node_id: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_analytics%252Forders:order_total", 
    #         path_edges: [
    #           {
    #             edge_id: {
    #               from: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #               to: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_analytics%252Forders:order_total", 
    #             }, 
    #             properties: {
    #               "edgeType" => {
    #                 string_value: "AWS::CONTEXT::HAS_COLUMN", 
    #               }, 
    #               "vendor" => {
    #                 string_value: "GLUE", 
    #               }, 
    #             }, 
    #           }, 
    #         ], 
    #         properties: {
    #           "name" => {
    #             string_value: "order_total", 
    #           }, 
    #           "aws:context:connection-arns" => {
    #             string_value: "[\"arn:aws:context:us-east-1:111122223333:connection/conn-0123456789abcdef0123456789abcdef\"]", 
    #           }, 
    #           "columnName" => {
    #             string_value: "order_total", 
    #           }, 
    #           "dataType" => {
    #             string_value: "decimal(12,2)", 
    #           }, 
    #           "isPartitionKey" => {
    #             bool_value: false, 
    #           }, 
    #           "nodeType" => {
    #             string_value: "AWS::CONTEXT::COLUMN", 
    #           }, 
    #           "tableArn" => {
    #             string_value: "arn:aws:glue:us-east-1:111122223333:table/sales_analytics/orders", 
    #           }, 
    #           "tableNodeId" => {
    #             string_value: "glueTable:arn%3Aaws%3Aglue%3Aus-east-1%3A111122223333%3Atable%2Fsales_analytics%2Forders", 
    #           }, 
    #           "vendor" => {
    #             string_value: "GLUE", 
    #           }, 
    #         }, 
    #       }, 
    #     ], 
    #     next_token: "e1.AQIDAHhEXAMPLEnextTokenTraverseOrders0001", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.traverse_agent_context({
    #     max_results: 1,
    #     next_token: "String",
    #     agent_context_id: "AgentContextIdentifier", # required
    #     node_id: "GenericNodeId", # required
    #     traversal_strategy: { # required
    #       edge_types: ["EdgeTypeName"],
    #       direction: "OUTGOING", # required, accepts OUTGOING, INCOMING, BOTH
    #       max_depth: 1, # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.items #=> Array
    #   resp.items[0].node_id #=> String
    #   resp.items[0].properties #=> Hash
    #   resp.items[0].properties["MetadataKey"].string_value #=> String
    #   resp.items[0].properties["MetadataKey"].int_value #=> Integer
    #   resp.items[0].properties["MetadataKey"].long_value #=> Integer
    #   resp.items[0].properties["MetadataKey"].bool_value #=> Boolean
    #   resp.items[0].properties["MetadataKey"].float_value #=> Float
    #   resp.items[0].properties["MetadataKey"].double_value #=> Float
    #   resp.items[0].properties["MetadataKey"].string_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].string_list_value[0] #=> String
    #   resp.items[0].properties["MetadataKey"].int_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].int_list_value[0] #=> Integer
    #   resp.items[0].properties["MetadataKey"].long_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].long_list_value[0] #=> Integer
    #   resp.items[0].properties["MetadataKey"].float_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].float_list_value[0] #=> Float
    #   resp.items[0].properties["MetadataKey"].double_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].double_list_value[0] #=> Float
    #   resp.items[0].properties["MetadataKey"].bool_list_value #=> Array
    #   resp.items[0].properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   resp.items[0].depth #=> Integer
    #   resp.items[0].path_edges #=> Array
    #   resp.items[0].path_edges[0].edge_id.from #=> String
    #   resp.items[0].path_edges[0].edge_id.to #=> String
    #   resp.items[0].path_edges[0].properties #=> Hash
    #   resp.items[0].path_edges[0].properties["MetadataKey"].string_value #=> String
    #   resp.items[0].path_edges[0].properties["MetadataKey"].int_value #=> Integer
    #   resp.items[0].path_edges[0].properties["MetadataKey"].long_value #=> Integer
    #   resp.items[0].path_edges[0].properties["MetadataKey"].bool_value #=> Boolean
    #   resp.items[0].path_edges[0].properties["MetadataKey"].float_value #=> Float
    #   resp.items[0].path_edges[0].properties["MetadataKey"].double_value #=> Float
    #   resp.items[0].path_edges[0].properties["MetadataKey"].string_list_value #=> Array
    #   resp.items[0].path_edges[0].properties["MetadataKey"].string_list_value[0] #=> String
    #   resp.items[0].path_edges[0].properties["MetadataKey"].int_list_value #=> Array
    #   resp.items[0].path_edges[0].properties["MetadataKey"].int_list_value[0] #=> Integer
    #   resp.items[0].path_edges[0].properties["MetadataKey"].long_list_value #=> Array
    #   resp.items[0].path_edges[0].properties["MetadataKey"].long_list_value[0] #=> Integer
    #   resp.items[0].path_edges[0].properties["MetadataKey"].float_list_value #=> Array
    #   resp.items[0].path_edges[0].properties["MetadataKey"].float_list_value[0] #=> Float
    #   resp.items[0].path_edges[0].properties["MetadataKey"].double_list_value #=> Array
    #   resp.items[0].path_edges[0].properties["MetadataKey"].double_list_value[0] #=> Float
    #   resp.items[0].path_edges[0].properties["MetadataKey"].bool_list_value #=> Array
    #   resp.items[0].path_edges[0].properties["MetadataKey"].bool_list_value[0] #=> Boolean
    #   resp.authorization_required.authorization_url #=> String
    #   resp.authorization_required.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TraverseAgentContext AWS API Documentation
    #
    # @overload traverse_agent_context(params = {})
    # @param [Hash] params ({})
    def traverse_agent_context(params = {}, options = {})
      req = build_request(:traverse_agent_context, params)
      req.send_request(options)
    end

    # Removes tags from an agent context, connection, curation policy,
    # customer-owned ontology, or ontology induction.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to untag.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to remove, 1–200 per request.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Remove a tag from a connection
    #
    #   # The following example removes the team tag from the connection conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b.
    #
    #   resp = client.untag_resource({
    #     resource_arn: "arn:aws:context:us-east-1:111122223333:connection/conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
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
    #     resource_arn: "TaggableResourceArn", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates an agent context's configuration.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context to update, by its ID or ARN.
    #
    # @option params [String] :name
    #   The new name. If you omit it, the name is unchanged.
    #
    # @option params [String] :description
    #   The new description. Absent leaves the description unchanged. An empty
    #   string removes it.
    #
    # @option params [Array<Types::ConnectionMapping>] :connection_mappings
    #   The connection mappings for this agent context, 0–20 entries. If you
    #   provide a list, it replaces the stored set: AWS Context removes
    #   entries that are not in the list, adds new entries, and overwrites
    #   retained entries with exactly the values that you provide, without
    #   merging fields. An empty list removes all connection links. If you
    #   omit this member, the existing links are unchanged.
    #
    #   Each newly referenced connection must exist, be owned by your account,
    #   and be `ACTIVE`. Order is significant. When several connections reach
    #   the same AWS Glue Data Catalog table, AWS Context tries the connection
    #   mapped first, with its own access, and then the next.
    #
    # @option params [Types::TraceAnalysisConfig] :trace_analysis_config
    #   Merged into the agent context's trace analysis settings: an absent
    #   member leaves its stored value unchanged. `status` ENABLED requires a
    #   role, supplied here or already on the agent context. A role supplied
    #   without `status` requires the agent context's `status` to read
    #   ENABLED.
    #
    # @option params [Types::WorkforceSignInConfig] :workforce_sign_in_config
    #   Merged into the agent context's workforce sign-in settings: an absent
    #   member leaves its stored value unchanged. `signInUrl` replaces the
    #   stored URL and reads ENABLED. `status` DISABLED removes the stored
    #   URL. `status` ENABLED requires a URL, supplied here or already on the
    #   agent context.
    #
    # @option params [Types::EntityResolutionConfig] :entity_resolution_config
    #   Merged into the agent context's entity resolution settings: an absent
    #   member leaves its stored value unchanged.
    #
    # @option params [Array<Types::TrustedIdentitySource>] :trusted_identity_sources
    #   Identity sources to trust in addition to your account. A present list
    #   replaces the stored list, `[]` clears it so only your account is
    #   trusted, and an absent field leaves it unchanged. Order is not
    #   significant: a list with the stored entries in another order changes
    #   nothing. A change takes effect within about a minute.
    #
    # @return [Types::UpdateAgentContextResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAgentContextResponse#id #id} => String
    #   * {Types::UpdateAgentContextResponse#arn #arn} => String
    #   * {Types::UpdateAgentContextResponse#name #name} => String
    #   * {Types::UpdateAgentContextResponse#description #description} => String
    #   * {Types::UpdateAgentContextResponse#status #status} => String
    #   * {Types::UpdateAgentContextResponse#created_at #created_at} => Time
    #   * {Types::UpdateAgentContextResponse#updated_at #updated_at} => Time
    #   * {Types::UpdateAgentContextResponse#connection_mappings #connection_mappings} => Array&lt;Types::ConnectionMapping&gt;
    #   * {Types::UpdateAgentContextResponse#encryption_config #encryption_config} => Types::EncryptionConfig
    #   * {Types::UpdateAgentContextResponse#trace_analysis_config #trace_analysis_config} => Types::TraceAnalysisConfig
    #   * {Types::UpdateAgentContextResponse#workforce_sign_in_config #workforce_sign_in_config} => Types::WorkforceSignInConfig
    #   * {Types::UpdateAgentContextResponse#entity_resolution_config #entity_resolution_config} => Types::EntityResolutionConfig
    #   * {Types::UpdateAgentContextResponse#mcp_server_url #mcp_server_url} => String
    #   * {Types::UpdateAgentContextResponse#trusted_identity_sources #trusted_identity_sources} => Array&lt;Types::TrustedIdentitySource&gt;
    #
    #
    # @example Example: Turn on trace analysis for an agent context
    #
    #   # The following example turns on trace analysis for the agent context ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53 with an IAM role
    #   # in the same account, and updates its description.
    #
    #   resp = client.update_agent_context({
    #     agent_context_id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     description: "Sales pipeline, revenue, and forecast tables for the analytics agents.", 
    #     trace_analysis_config: {
    #       status: "ENABLED", 
    #       trace_analysis_role: "arn:aws:iam::111122223333:role/ContextTraceAnalysisRole", 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "sales-analytics", 
    #     arn: "arn:aws:context:us-east-1:111122223333:agent-context/ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     connection_mappings: [
    #       {
    #         type: "GLUE_DATA_CATALOG", 
    #         connection_id: "arn:aws:context:us-east-1:111122223333:connection/conn-7b1e4d9a2c6f4b08a3e5d1c9f2a6b4e7", 
    #         ontology_mappings: [
    #           {
    #             ontology_id: "arn:aws:context:us-east-1::ontology/data", 
    #           }, 
    #         ], 
    #         path_segments: [
    #           {
    #             id: "sales", 
    #             level: "glueDatabase", 
    #           }, 
    #         ], 
    #       }, 
    #     ], 
    #     created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #     description: "Sales pipeline, revenue, and forecast tables for the analytics agents.", 
    #     encryption_config: {
    #       encryption_mode: "AWS_OWNED", 
    #     }, 
    #     entity_resolution_config: {
    #       status: "ENABLED", 
    #     }, 
    #     id: "ac-3f9c2e7a1b8d4c56a0e4f7b29d1c8e53", 
    #     status: "ACTIVE", 
    #     trace_analysis_config: {
    #       include_context_agent_traces: "ENABLED", 
    #       status: "ENABLED", 
    #       trace_analysis_role: "arn:aws:iam::111122223333:role/ContextTraceAnalysisRole", 
    #     }, 
    #     updated_at: Time.parse("2026-11-05T10:12:48Z"), 
    #     workforce_sign_in_config: {
    #       status: "DISABLED", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_agent_context({
    #     agent_context_id: "AgentContextIdentifier", # required
    #     name: "ResourceName",
    #     description: "UserDefinedString",
    #     connection_mappings: [
    #       {
    #         connection_id: "ConnectionIdentifier", # required
    #         ontology_mappings: [ # required
    #           {
    #             ontology_id: "OntologyIdentifier", # required
    #           },
    #         ],
    #         data_filter: {
    #           filters: [
    #             {
    #               file_type: "FileType",
    #               exclude_tags: ["TagString"],
    #               include_tags: ["TagString"],
    #               updated_after: Time.now,
    #               created_after: Time.now,
    #               max_document_size_bytes: 1,
    #             },
    #           ],
    #         },
    #         extraction_depth: "ExtractionDepth",
    #         path_segments: [
    #           {
    #             level: "PathSegmentValue", # required
    #             id: "PathSegmentIdValue", # required
    #           },
    #         ],
    #         type: "GLUE_DATA_CATALOG", # accepts GLUE_DATA_CATALOG, BEDROCK_KNOWLEDGE_BASE, DATABRICKS, SNOWFLAKE
    #       },
    #     ],
    #     trace_analysis_config: {
    #       status: "ENABLED", # accepts ENABLED, DISABLED
    #       trace_analysis_role: "RoleArn",
    #       include_context_agent_traces: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #     workforce_sign_in_config: {
    #       status: "ENABLED", # accepts ENABLED, DISABLED
    #       sign_in_url: "SignInUrl",
    #     },
    #     entity_resolution_config: {
    #       status: "ENABLED", # accepts ENABLED, DISABLED
    #     },
    #     trusted_identity_sources: [
    #       {
    #         identity_store_arn: "IdentityStoreArn",
    #         identity_provider_arn: "IamIdentityProviderArn",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.description #=> String
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.connection_mappings #=> Array
    #   resp.connection_mappings[0].connection_id #=> String
    #   resp.connection_mappings[0].ontology_mappings #=> Array
    #   resp.connection_mappings[0].ontology_mappings[0].ontology_id #=> String
    #   resp.connection_mappings[0].data_filter.filters #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].file_type #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].exclude_tags #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].exclude_tags[0] #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].include_tags #=> Array
    #   resp.connection_mappings[0].data_filter.filters[0].include_tags[0] #=> String
    #   resp.connection_mappings[0].data_filter.filters[0].updated_after #=> Time
    #   resp.connection_mappings[0].data_filter.filters[0].created_after #=> Time
    #   resp.connection_mappings[0].data_filter.filters[0].max_document_size_bytes #=> Integer
    #   resp.connection_mappings[0].extraction_depth #=> String
    #   resp.connection_mappings[0].path_segments #=> Array
    #   resp.connection_mappings[0].path_segments[0].level #=> String
    #   resp.connection_mappings[0].path_segments[0].id #=> String
    #   resp.connection_mappings[0].type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.encryption_config.encryption_mode #=> String, one of "AWS_OWNED", "CUSTOMER_MANAGED"
    #   resp.encryption_config.key_arn #=> String
    #   resp.trace_analysis_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.trace_analysis_config.trace_analysis_role #=> String
    #   resp.trace_analysis_config.include_context_agent_traces #=> String, one of "ENABLED", "DISABLED"
    #   resp.workforce_sign_in_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.workforce_sign_in_config.sign_in_url #=> String
    #   resp.entity_resolution_config.status #=> String, one of "ENABLED", "DISABLED"
    #   resp.mcp_server_url #=> String
    #   resp.trusted_identity_sources #=> Array
    #   resp.trusted_identity_sources[0].identity_store_arn #=> String
    #   resp.trusted_identity_sources[0].identity_provider_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateAgentContext AWS API Documentation
    #
    # @overload update_agent_context(params = {})
    # @param [Hash] params ({})
    def update_agent_context(params = {}, options = {})
      req = build_request(:update_agent_context, params)
      req.send_request(options)
    end

    # Drops operations from a change set that is held for curator review.
    # Returns the updated change set.
    #
    # @option params [required, String] :change_set_id
    #   The change set to edit: the `changeSetId` that GetCurationProposal
    #   returns.
    #
    # @option params [required, String] :agent_context_id
    #   The agent context that the change set belongs to, by its ID or ARN.
    #   AWS Context authorizes the request on this agent context's ARN. If
    #   the change set belongs to another agent context, the request fails
    #   with `ResourceNotFoundException`.
    #
    # @option params [required, Integer] :change_set_version
    #   The change set version that you read with GetChangeSet. The edit
    #   applies only if it's still the latest version. Otherwise, the request
    #   fails with `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. For 8 hours, a retry of the same request with the
    #   same token returns the change set's latest version without writing
    #   again, and the same token used for another change set or a different
    #   request returns a `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Array<Types::ChangeSetOperation>] :operations_to_remove
    #   Operations to remove, copied unchanged from `ListChangeSetOperations`.
    #   A retry must resend the same list with the same clientToken.
    #
    # @return [Types::UpdateChangeSetResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateChangeSetResponse#agent_context_id #agent_context_id} => String
    #   * {Types::UpdateChangeSetResponse#status #status} => String
    #   * {Types::UpdateChangeSetResponse#created_at #created_at} => Time
    #   * {Types::UpdateChangeSetResponse#updated_at #updated_at} => Time
    #   * {Types::UpdateChangeSetResponse#access_control #access_control} => String
    #   * {Types::UpdateChangeSetResponse#generated_by #generated_by} => String
    #   * {Types::UpdateChangeSetResponse#status_reason #status_reason} => Types::StatusReason
    #   * {Types::UpdateChangeSetResponse#id #id} => String
    #   * {Types::UpdateChangeSetResponse#change_set_version #change_set_version} => Integer
    #
    #
    # @example Example: Drop a link from a change set
    #
    #   # The following example drops one column link from a grounding change set that is held for review, copying the operation
    #   # unchanged from ListChangeSetOperations, and returns the change set's new version.
    #
    #   resp = client.update_change_set({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_id: "cs-6d8f0b2c4e1a4c7d9f3b5e7a9c1d3f5b", 
    #     change_set_version: 1, 
    #     client_token: "2c4e6a8b-0d1f-4c3e-a5b7-9d1f3b5d7f0a", 
    #     operations_to_remove: [
    #       {
    #         put: {
    #           entity: {
    #             edge_id: {
    #               from: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_db%252Forders:region_code", 
    #               to: "iri:https://example.com/ontology/sales%23salesRegion", 
    #             }, 
    #           }, 
    #           properties: {
    #             "edgeType" => {
    #               string_value: "MAPPED_TO", 
    #             }, 
    #           }, 
    #         }, 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     access_control: "NO_ACL", 
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_version: 2, 
    #     created_at: Time.parse("2026-11-18T14:05:12Z"), 
    #     generated_by: "ONTOLOGY_GROUNDING", 
    #     id: "cs-6d8f0b2c4e1a4c7d9f3b5e7a9c1d3f5b", 
    #     status: "PENDING", 
    #     updated_at: Time.parse("2026-11-19T08:58:20Z"), 
    #   }
    #
    # @example Example: Update a change set with a stale version, which fails with ConflictException
    #
    #   # The following example fails with a ConflictException because the change set was edited after the caller read version 1
    #   # with GetChangeSet.
    #
    #   resp = client.update_change_set({
    #     agent_context_id: "ac-4f2a9c1e7b3d4a6f8e0c2b5d7a9f1e3c", 
    #     change_set_id: "cs-6d8f0b2c4e1a4c7d9f3b5e7a9c1d3f5b", 
    #     change_set_version: 1, 
    #     operations_to_remove: [
    #       {
    #         put: {
    #           entity: {
    #             edge_id: {
    #               from: "glueColumn:glueTable%3Aarn%253Aaws%253Aglue%253Aus-east-1%253A111122223333%253Atable%252Fsales_db%252Forders:order_total", 
    #               to: "iri:https://example.com/ontology/sales%23orderTotal", 
    #             }, 
    #           }, 
    #           properties: {
    #             "edgeType" => {
    #               string_value: "MAPPED_TO", 
    #             }, 
    #           }, 
    #         }, 
    #       }, 
    #     ], 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_change_set({
    #     change_set_id: "ChangeSetId", # required
    #     agent_context_id: "AgentContextIdentifier", # required
    #     change_set_version: 1, # required
    #     client_token: "ClientToken",
    #     operations_to_remove: [ # required
    #       {
    #         put: {
    #           entity: {
    #             node_id: "GenericNodeId",
    #             edge_id: {
    #               from: "GenericNodeId", # required
    #               to: "GenericNodeId", # required
    #             },
    #           },
    #           properties: { # required
    #             "MetadataKey" => {
    #               string_value: "MetadataStringValue",
    #               int_value: 1,
    #               long_value: 1,
    #               bool_value: false,
    #               float_value: 1.0,
    #               double_value: 1.0,
    #               string_list_value: ["MetadataStringValue"],
    #               int_list_value: [1],
    #               long_list_value: [1],
    #               float_list_value: [1.0],
    #               double_list_value: [1.0],
    #               bool_list_value: [false],
    #             },
    #           },
    #         },
    #         update: {
    #           entity: { # required
    #             node_id: "GenericNodeId",
    #             edge_id: {
    #               from: "GenericNodeId", # required
    #               to: "GenericNodeId", # required
    #             },
    #           },
    #           properties: { # required
    #             "MetadataKey" => {
    #               string_value: "MetadataStringValue",
    #               int_value: 1,
    #               long_value: 1,
    #               bool_value: false,
    #               float_value: 1.0,
    #               double_value: 1.0,
    #               string_list_value: ["MetadataStringValue"],
    #               int_list_value: [1],
    #               long_list_value: [1],
    #               float_list_value: [1.0],
    #               double_list_value: [1.0],
    #               bool_list_value: [false],
    #             },
    #           },
    #         },
    #         delete: {
    #           entity: { # required
    #             node_id: "GenericNodeId",
    #             edge_id: {
    #               from: "GenericNodeId", # required
    #               to: "GenericNodeId", # required
    #             },
    #           },
    #           properties: {
    #             "MetadataKey" => {
    #               string_value: "MetadataStringValue",
    #               int_value: 1,
    #               long_value: 1,
    #               bool_value: false,
    #               float_value: 1.0,
    #               double_value: 1.0,
    #               string_list_value: ["MetadataStringValue"],
    #               int_list_value: [1],
    #               long_list_value: [1],
    #               float_list_value: [1.0],
    #               double_list_value: [1.0],
    #               bool_list_value: [false],
    #             },
    #           },
    #         },
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.agent_context_id #=> String
    #   resp.status #=> String, one of "DRAFT", "PENDING", "AUTHORIZED", "SUPPRESSED", "PUBLISHED", "FAILED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.access_control #=> String, one of "ACL_RESTRICTED", "NO_ACL"
    #   resp.generated_by #=> String, one of "DATA_SOURCE_EXTRACTION", "DATA_SOURCE_INGESTION", "ENTITY_RESOLUTION", "ONTOLOGY_GROUNDING", "TRACE_ANALYSIS", "IMPORT_DATA_DICTIONARY_TASK", "IMPORT_VERIFIED_QUERIES_TASK", "IMPORT_ONTOLOGY_TASK", "DIRECT_MODIFICATION"
    #   resp.status_reason.code #=> String, one of "REQUEST_EXPIRED", "CONNECTION_REMOVED"
    #   resp.status_reason.message #=> String
    #   resp.id #=> String
    #   resp.change_set_version #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateChangeSet AWS API Documentation
    #
    # @overload update_change_set(params = {})
    # @param [Hash] params ({})
    def update_change_set(params = {}, options = {})
      req = build_request(:update_change_set, params)
      req.send_request(options)
    end

    # Updates a connection's configuration.
    #
    # @option params [required, String] :connection_id
    #   The connection to update, by its ID (which starts with `conn-`) or its
    #   ARN.
    #
    # @option params [String] :name
    #   The new name. If you omit it, the name is unchanged.
    #
    # @option params [Types::DataSourceScope] :scope
    #   The new ingestion scope for the connection. If you omit it, the
    #   existing scope is unchanged. The rules of
    #   `CreateConnectionRequest.scope` apply, with the following additions:
    #
    #   * A `DATABRICKS` or `SNOWFLAKE` scope names at most one
    #     `databricksCatalog` or `snowflakeDatabase`, unless the existing
    #     scope already names each one.
    #
    #   * If the stored scope has a selector with a `glueService` segment, the
    #     new scope can't be empty. Every selector that it adds must also
    #     have a `glueService` segment. Otherwise, the request fails with
    #     `ValidationException`. You can keep a selector that the stored scope
    #     already has, so resending the stored scope unchanged succeeds.
    #
    # @option params [Types::AccessConfig] :access_config
    #   The updated access configuration for the data source. If you omit it,
    #   the existing configuration is unchanged. If you provide one, it
    #   replaces the stored configuration, including its variant.
    #
    #   For `DATABRICKS` and `SNOWFLAKE`, a configuration with no variant
    #   clears a stored `iamRole`, and the connection is then returned with no
    #   `accessConfig`.
    #
    #   For `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`, you cannot add
    #   or remove the `iamRole`. An update that adds an `iamRole` to a
    #   connection stored without one fails with `ValidationException`. So
    #   does an update that provides a configuration without `iamRole` for a
    #   connection that has one. You can replace a stored role with another
    #   role. To change how such a connection reads its data source, delete
    #   the connection and create it again.
    #
    # @option params [Types::SyncSchedule] :sync_schedule
    #   The new sync schedule for a `DATABRICKS` or `SNOWFLAKE` source. If you
    #   omit it, the existing schedule is unchanged. Not accepted for
    #   `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections.
    #
    # @option params [required, Types::IngestionConfig] :ingestion_config
    #   The ingestion configuration: the IAM role that a data producer assumes
    #   to push data into this connection. Required on every update, so that
    #   an existing connection always has an ingestion role that AWS Context
    #   can authorize. You must have `iam:PassRole` permission to pass this
    #   role to the data producer, and the role must be in your account. You
    #   can't clear the role.
    #
    # @option params [Array<Types::GlueConnectionMapping>] :glue_connection_mappings
    #   The AWS Glue connection for each `redshiftNamespace`, and for each
    #   `rdsInstance` and `rdsDatabase` pair, in `scope`. If you omit it, the
    #   stored list is kept. A list replaces the stored list, and an empty
    #   list clears it. If the update changes `scope`, or changes the role of
    #   a connection to another account's catalog, AWS Context validates the
    #   kept list again. The rules are those of
    #   `CreateConnectionRequest.glueConnectionMappings`. You can't change
    #   the list of a `SNOWFLAKE` connection, which is keyed by
    #   `snowflakeDatabase`: omit it or send it unchanged.
    #
    # @option params [Boolean] :publish
    #   Specifies whether to publish a third-party connection created with
    #   `publish: false`. If `true`, AWS Context configures catalog
    #   synchronization. The connection moves to ACTIVE when AWS Glue finishes
    #   provisioning the managed crawler. This has no effect on an ACTIVE
    #   connection. `false` is not accepted, because a connection can't be
    #   unpublished. Delete the connection instead.
    #
    # @return [Types::UpdateConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateConnectionResponse#id #id} => String
    #   * {Types::UpdateConnectionResponse#arn #arn} => String
    #   * {Types::UpdateConnectionResponse#name #name} => String
    #   * {Types::UpdateConnectionResponse#data_source #data_source} => Types::DataSourceReference
    #   * {Types::UpdateConnectionResponse#scope #scope} => Types::DataSourceScope
    #   * {Types::UpdateConnectionResponse#access_config #access_config} => Types::AccessConfig
    #   * {Types::UpdateConnectionResponse#sync_schedule #sync_schedule} => Types::SyncSchedule
    #   * {Types::UpdateConnectionResponse#ingestion_config #ingestion_config} => Types::IngestionConfig
    #   * {Types::UpdateConnectionResponse#glue_connection_mappings #glue_connection_mappings} => Array&lt;Types::GlueConnectionMapping&gt;
    #   * {Types::UpdateConnectionResponse#status #status} => String
    #   * {Types::UpdateConnectionResponse#failure #failure} => Types::ConnectionFailure
    #   * {Types::UpdateConnectionResponse#sub_status #sub_status} => String
    #   * {Types::UpdateConnectionResponse#created_at #created_at} => Time
    #   * {Types::UpdateConnectionResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Update the scope of a connection
    #
    #   # The following example adds the marketing_db database to the scope of the connection
    #   # conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b and keeps its ingestion role, which every update must specify.
    #
    #   resp = client.update_connection({
    #     connection_id: "conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #     ingestion_config: {
    #       role_arn: "arn:aws:iam::111122223333:role/ContextIngestionRole", 
    #     }, 
    #     scope: {
    #       selectors: [
    #         {
    #           path: [
    #             {
    #               id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #               level: "glueCatalog", 
    #             }, 
    #             {
    #               id: "sales_db", 
    #               level: "glueDatabase", 
    #             }, 
    #           ], 
    #         }, 
    #         {
    #           path: [
    #             {
    #               id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #               level: "glueCatalog", 
    #             }, 
    #             {
    #               id: "marketing_db", 
    #               level: "glueDatabase", 
    #             }, 
    #           ], 
    #         }, 
    #       ], 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "sales-analytics", 
    #     access_config: {
    #       iam_role: {
    #         role_arn: "arn:aws:iam::111122223333:role/ContextGlueReadRole", 
    #       }, 
    #     }, 
    #     arn: "arn:aws:context:us-east-1:111122223333:connection/conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #     created_at: Time.parse("2026-11-02T17:30:00Z"), 
    #     data_source: {
    #       type: "GLUE_DATA_CATALOG", 
    #       location: {
    #         arn: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #       }, 
    #     }, 
    #     id: "conn-e5f6a7b8c9d04e1f8a2b3c4d5e6f7a8b", 
    #     ingestion_config: {
    #       role_arn: "arn:aws:iam::111122223333:role/ContextIngestionRole", 
    #     }, 
    #     scope: {
    #       selectors: [
    #         {
    #           path: [
    #             {
    #               id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #               level: "glueCatalog", 
    #             }, 
    #             {
    #               id: "sales_db", 
    #               level: "glueDatabase", 
    #             }, 
    #           ], 
    #         }, 
    #         {
    #           path: [
    #             {
    #               id: "arn:aws:glue:us-east-1:111122223333:catalog", 
    #               level: "glueCatalog", 
    #             }, 
    #             {
    #               id: "marketing_db", 
    #               level: "glueDatabase", 
    #             }, 
    #           ], 
    #         }, 
    #       ], 
    #     }, 
    #     status: "ACTIVE", 
    #     updated_at: Time.parse("2026-11-05T10:45:00Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_connection({
    #     connection_id: "ConnectionIdentifier", # required
    #     name: "ResourceName",
    #     scope: {
    #       selectors: [
    #         {
    #           path: [ # required
    #             {
    #               level: "PathSegmentValue", # required
    #               id: "PathSegmentIdValue", # required
    #             },
    #           ],
    #         },
    #       ],
    #     },
    #     access_config: {
    #       iam_role: {
    #         role_arn: "RoleArn", # required
    #       },
    #     },
    #     sync_schedule: {
    #       frequency: "HOURLY", # accepts HOURLY, DAILY, WEEKLY, MONTHLY
    #       cron_expression: "CronExpression",
    #     },
    #     ingestion_config: { # required
    #       role_arn: "RoleArn", # required
    #     },
    #     glue_connection_mappings: [
    #       {
    #         path: [ # required
    #           {
    #             level: "PathSegmentValue", # required
    #             id: "PathSegmentIdValue", # required
    #           },
    #         ],
    #         glue_connection_arn: "ArnString", # required
    #       },
    #     ],
    #     publish: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.data_source.type #=> String, one of "GLUE_DATA_CATALOG", "BEDROCK_KNOWLEDGE_BASE", "DATABRICKS", "SNOWFLAKE"
    #   resp.data_source.location.arn #=> String
    #   resp.scope.selectors #=> Array
    #   resp.scope.selectors[0].path #=> Array
    #   resp.scope.selectors[0].path[0].level #=> String
    #   resp.scope.selectors[0].path[0].id #=> String
    #   resp.access_config.iam_role.role_arn #=> String
    #   resp.sync_schedule.frequency #=> String, one of "HOURLY", "DAILY", "WEEKLY", "MONTHLY"
    #   resp.sync_schedule.cron_expression #=> String
    #   resp.ingestion_config.role_arn #=> String
    #   resp.glue_connection_mappings #=> Array
    #   resp.glue_connection_mappings[0].path #=> Array
    #   resp.glue_connection_mappings[0].path[0].level #=> String
    #   resp.glue_connection_mappings[0].path[0].id #=> String
    #   resp.glue_connection_mappings[0].glue_connection_arn #=> String
    #   resp.status #=> String, one of "CREATING", "ACTIVE", "UPDATING", "DELETING", "FAILED"
    #   resp.failure.code #=> String, one of "GLUE_CONNECTION_UNAVAILABLE"
    #   resp.failure.message #=> String
    #   resp.sub_status #=> String, one of "GLUE_CONNECTION_CREATED", "GLUE_CONNECTION_VALIDATED", "SYNC_JOB_CREATED"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateConnection AWS API Documentation
    #
    # @overload update_connection(params = {})
    # @param [Hash] params ({})
    def update_connection(params = {}, options = {})
      req = build_request(:update_connection, params)
      req.send_request(options)
    end

    # Updates a curation policy's working copy.
    #
    # @option params [String] :client_token
    #   Makes a retry safe: the same token with the same parameters returns
    #   the current policy instead of a ConflictException. A token used with
    #   different parameters is a ValidationException whose message names
    #   `clientToken`, checked first. A retry with the same parameters after
    #   the policy was deleted is a ConflictException.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :curation_policy_id
    #   The ID of the curation policy to update.
    #
    # @option params [required, String] :revision_id
    #   The `revisionId` of the working copy that you edited, as you last read
    #   it. If a concurrent edit advanced the revision, the request fails with
    #   `ConflictException`.
    #
    # @option params [String] :name
    #   The new name. If you omit it, the name is unchanged. This operation
    #   updates only the members that you include. You can't use it to clear
    #   an optional member.
    #
    # @option params [String] :description
    #   The new description. If you omit it, the description is unchanged.
    #
    # @option params [String] :policy_document
    #   The new Cedar policy document. If you omit it, the document is
    #   unchanged.
    #
    # @option params [Integer] :auto_reject_after_seconds
    #   The new auto-reject window, in seconds, from 86,400 (1 day) to
    #   15,552,000 (180 days). If you omit it, the window is unchanged. You
    #   can't clear it with this operation.
    #
    # @return [Types::UpdateCurationPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateCurationPolicyResponse#id #id} => String
    #   * {Types::UpdateCurationPolicyResponse#arn #arn} => String
    #   * {Types::UpdateCurationPolicyResponse#name #name} => String
    #   * {Types::UpdateCurationPolicyResponse#last_published_version #last_published_version} => String
    #   * {Types::UpdateCurationPolicyResponse#revision_id #revision_id} => String
    #   * {Types::UpdateCurationPolicyResponse#created_at #created_at} => Time
    #   * {Types::UpdateCurationPolicyResponse#updated_at #updated_at} => Time
    #   * {Types::UpdateCurationPolicyResponse#auto_reject_after_seconds #auto_reject_after_seconds} => Integer
    #   * {Types::UpdateCurationPolicyResponse#description #description} => String
    #   * {Types::UpdateCurationPolicyResponse#policy_document #policy_document} => String
    #   * {Types::UpdateCurationPolicyResponse#status #status} => String
    #
    #
    # @example Example: Update a curation policy
    #
    #   # The following example changes the working copy of a curation policy to also hold change sets that ontology grounding
    #   # generates, and extends the auto-reject window to 14 days.
    #
    #   resp = client.update_curation_policy({
    #     auto_reject_after_seconds: 1209600, 
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     policy_document: "forbid (\n    principal,\n    action == AWS::Context::Action::\"PublishChangeSet\",\n    resource is AWS::Context::ChangeSet\n)\nwhen { resource has generatedBy && (resource.generatedBy == AWS::Context::Activity::\"TRACE_ANALYSIS\" || resource.generatedBy == AWS::Context::Activity::\"ONTOLOGY_GROUNDING\") };", 
    #     revision_id: "e3a5c7b9-1d4f-4b6a-8c2e-9f0b1d3a5c7e", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     name: "hold-trace-analysis-changes", 
    #     arn: "arn:aws:context:us-east-1:111122223333:curation-policy/pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     auto_reject_after_seconds: 1209600, 
    #     created_at: Time.parse("2026-03-10T16:20:00Z"), 
    #     description: "Holds changes that trace analysis generates for review before they are applied.", 
    #     id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     last_published_version: "1", 
    #     policy_document: "forbid (\n    principal,\n    action == AWS::Context::Action::\"PublishChangeSet\",\n    resource is AWS::Context::ChangeSet\n)\nwhen { resource has generatedBy && (resource.generatedBy == AWS::Context::Activity::\"TRACE_ANALYSIS\" || resource.generatedBy == AWS::Context::Activity::\"ONTOLOGY_GROUNDING\") };", 
    #     revision_id: "d41d8cd9-8f00-4b20-9e98-0998ecf8427e", 
    #     status: "ACTIVE", 
    #     updated_at: Time.parse("2026-03-24T09:15:00Z"), 
    #   }
    #
    # @example Example: Update a curation policy with a stale revision ID, which fails with ConflictException
    #
    #   # The following example fails because another edit changed the policy's working copy after the caller last read it, so the
    #   # revision ID no longer matches.
    #
    #   resp = client.update_curation_policy({
    #     curation_policy_id: "pol-3e7a9c1b5d2f4a6e8b0c2d4f6a8b1c3e", 
    #     description: "Holds trace analysis and ontology grounding changes for review.", 
    #     revision_id: "8f14e45f-ceea-4e7a-9b1d-2c3a4b5c6d7e", 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_curation_policy({
    #     client_token: "ClientToken",
    #     curation_policy_id: "CurationPolicyId", # required
    #     revision_id: "CurationPolicyRevision", # required
    #     name: "ResourceName",
    #     description: "UserDefinedString",
    #     policy_document: "PolicyText",
    #     auto_reject_after_seconds: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.last_published_version #=> String
    #   resp.revision_id #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.auto_reject_after_seconds #=> Integer
    #   resp.description #=> String
    #   resp.policy_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateCurationPolicy AWS API Documentation
    #
    # @overload update_curation_policy(params = {})
    # @param [Hash] params ({})
    def update_curation_policy(params = {}, options = {})
      req = build_request(:update_curation_policy, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::Context')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-context'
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
