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

module Aws::CODA
  # An API client for CODA.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::CODA::Client.new(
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

    @identifier = :coda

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
    add_plugin(Aws::CODA::Plugins::Endpoints)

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
    #   @option options [Aws::CODA::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::CODA::EndpointParameters`.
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

    # Accepts a delegation that was offered to your account or organization.
    # Only the customer that the delegation targets can call this operation,
    # and only while the delegation is `REQUESTED`. If the delegation is
    # already `ACCEPTED`, the operation returns it unchanged. For any other
    # status, the operation fails with `ConflictException`.
    #
    # You must have permission to create and view CloudFormation stacks and
    # stack sets and to create the IAM CODA service-linked role in the
    # target account. For an organization or OU target, you must call from
    # the organization's management account and have permission to view the
    # organization, list the accounts in each OU, and activate trusted
    # access for CloudFormation StackSets, which this operation activates if
    # it is not active. If provisioning cannot start, the operation fails
    # with `ValidationException` or `ConflictException`. If acceptance would
    # exceed the service provider's quota for active delegations, the
    # operation fails with `ServiceQuotaExceededException`. In all cases,
    # the delegation remains `REQUESTED`.
    #
    # After acceptance, IAM CODA creates a capability grant for each
    # capability in the delegated package in each account that the
    # delegation covers, and associates the grants with the delegation's
    # default access group.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation to accept.
    #
    # @option params [required, Array<String>] :acknowledgments
    #   The acknowledgments that you make when accepting the delegation. The
    #   list must contain `POLICY_AND_SCOPE_REVIEWED`; otherwise, the request
    #   fails. By providing this value, you confirm that you have reviewed the
    #   request description and the underlying policies, and that you
    #   understand the scope of access being granted. You understand that you
    #   are responsible for all actions taken by the delegated party using
    #   credentials issued under this delegation.
    #
    # @option params [Array<Types::DelegationCapabilityParameter>] :capability_parameters
    #   Per-capability inputs, keyed by capability ARN. You can set only
    #   `RoleName`, which replaces the role name set on CreateDelegation.
    #   `RoleName` is required for a capability that provisions an IAM role
    #   and has no role name set, and is not allowed for a capability that
    #   provisions no IAM role. If an entry sets `Parameters` or sets neither
    #   member, the request fails.
    #
    # @return [Types::AcceptDelegationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptDelegationOutput#delegation #delegation} => Types::DelegationTransition
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_delegation({
    #     client_token: "ClientToken",
    #     delegation_arn: "DelegationArn", # required
    #     acknowledgments: ["POLICY_AND_SCOPE_REVIEWED"], # required, accepts POLICY_AND_SCOPE_REVIEWED
    #     capability_parameters: [
    #       {
    #         capability_arn: "CapabilityArn", # required
    #         parameters: [
    #           {
    #             name: "ParameterName", # required
    #             value: "CapabilityParameterValue", # required
    #           },
    #         ],
    #         role_name: "RoleName",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AcceptDelegation AWS API Documentation
    #
    # @overload accept_delegation(params = {})
    # @param [Hash] params ({})
    def accept_delegation(params = {}, options = {})
      req = build_request(:accept_delegation, params)
      req.send_request(options)
    end

    # Accepts a pending renewal and changes the delegation's expiration to
    # its `ProposedExpiresAt` value. Only the customer that the delegation
    # targets can call this operation, and only while the delegation is
    # `ACCEPTED`, has not expired, and has a pending renewal. Otherwise, the
    # operation fails with `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation whose pending renewal to accept.
    #
    # @return [Types::AcceptDelegationRenewalOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptDelegationRenewalOutput#delegation #delegation} => Types::DelegationTransition
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_delegation_renewal({
    #     client_token: "ClientToken",
    #     delegation_arn: "DelegationArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AcceptDelegationRenewal AWS API Documentation
    #
    # @overload accept_delegation_renewal(params = {})
    # @param [Hash] params ({})
    def accept_delegation_renewal(params = {}, options = {})
      req = build_request(:accept_delegation_renewal, params)
      req.send_request(options)
    end

    # Associates a capability grant with an access group. The capability
    # grant must be `ACTIVE`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :access_group_arn
    #   The ARN of the access group to associate the capability grant with.
    #
    # @option params [required, String] :capability_grant_arn
    #   The ARN of the capability grant to associate.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_capability_grant({
    #     client_token: "ClientToken",
    #     access_group_arn: "AccessGroupArn", # required
    #     capability_grant_arn: "CapabilityGrantArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AssociateCapabilityGrant AWS API Documentation
    #
    # @overload associate_capability_grant(params = {})
    # @param [Hash] params ({})
    def associate_capability_grant(params = {}, options = {})
      req = build_request(:associate_capability_grant, params)
      req.send_request(options)
    end

    # Cancels a delegation that you offered. Only the service provider that
    # created the delegation can call this operation, and only while the
    # delegation is `REQUESTED`. If the delegation is already `CANCELLED`,
    # the operation returns it unchanged. For any other status, the
    # operation fails with `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation to cancel.
    #
    # @return [Types::CancelDelegationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelDelegationOutput#delegation #delegation} => Types::DelegationDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_delegation({
    #     client_token: "ClientToken",
    #     delegation_arn: "DelegationArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.proposed_expires_at #=> Time
    #   resp.delegation.default_access_group_arn #=> String
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.target_name #=> String
    #   resp.delegation.message #=> String
    #   resp.delegation.tags #=> Hash
    #   resp.delegation.tags["TagKey"] #=> String
    #   resp.delegation.role_tags #=> Hash
    #   resp.delegation.role_tags["TagKey"] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CancelDelegation AWS API Documentation
    #
    # @overload cancel_delegation(params = {})
    # @param [Hash] params ({})
    def cancel_delegation(params = {}, options = {})
      req = build_request(:cancel_delegation, params)
      req.send_request(options)
    end

    # Creates an access group. The default resource policy of the access
    # group allows principals in your account to call the IssueGrantContext
    # operation of IAM CODA Access if their identity-based policies also
    # allow it.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the access group. Names do not have to be unique.
    #
    # @option params [String] :description
    #   A description of the access group.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to attach to the access group.
    #
    # @return [Types::CreateAccessGroupOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateAccessGroupOutput#access_group #access_group} => Types::AccessGroupDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_access_group({
    #     client_token: "ClientToken",
    #     name: "AccessGroupName", # required
    #     description: "Description",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.access_group.access_group_arn #=> String
    #   resp.access_group.name #=> String
    #   resp.access_group.created_at #=> Time
    #   resp.access_group.updated_at #=> Time
    #   resp.access_group.description #=> String
    #   resp.access_group.tags #=> Hash
    #   resp.access_group.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateAccessGroup AWS API Documentation
    #
    # @overload create_access_group(params = {})
    # @param [Hash] params ({})
    def create_access_group(params = {}, options = {})
      req = build_request(:create_access_group, params)
      req.send_request(options)
    end

    # Creates a capability: a permission template that you can bundle in a
    # package and delegate. If the request would exceed your quota for
    # capabilities, the operation fails with
    # `ServiceQuotaExceededException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the capability. Names do not have to be unique.
    #
    # @option params [required, String] :type
    #   The type of the capability. A `DELEGATION_AND_ACCESS` capability must
    #   specify `ManagedPolicyArns`, `PolicyDocument`, or both. A
    #   `DELEGATION_ONLY` capability cannot specify `DefaultRoleName`,
    #   `ManagedPolicyArns`, or `PolicyDocument`.
    #
    # @option params [String] :description
    #   A description of the capability, shown to the customer in each
    #   delegation that includes the capability.
    #
    # @option params [String] :default_role_name
    #   The default name for the IAM role provisioned in linked accounts.
    #
    # @option params [Array<String>] :managed_policy_arns
    #   The ARNs of the Amazon Web Services managed policies to attach to the
    #   role. Each ARN must identify an existing Amazon Web Services managed
    #   policy.
    #
    # @option params [String] :policy_document
    #   The inline IAM policy template of the capability. String values can
    #   use `{{AccountId}}`, which resolves to the account that each role is
    #   created in, and `{{params.<name>}}`, where `<name>` is a parameter
    #   declared in `ParameterDefinitions`. If the template contains any other
    #   `{{...}}` text, the request fails. With its variables resolved, the
    #   document must be a valid IAM identity-based policy of at most 10,240
    #   characters, not counting white space.
    #
    # @option params [Array<Types::CapabilityParameterDefinition>] :parameter_definitions
    #   The parameters that the capability accepts.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to attach to the capability.
    #
    # @return [Types::CreateCapabilityOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCapabilityOutput#capability #capability} => Types::CapabilityDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_capability({
    #     client_token: "ClientToken",
    #     name: "CapabilityName", # required
    #     type: "DELEGATION_AND_ACCESS", # required, accepts DELEGATION_AND_ACCESS, DELEGATION_ONLY
    #     description: "Description",
    #     default_role_name: "RoleName",
    #     managed_policy_arns: ["ManagedPolicyArn"],
    #     policy_document: "PolicyDocument",
    #     parameter_definitions: [
    #       {
    #         name: "ParameterName", # required
    #         type: "STRING", # required, accepts STRING, NUMBER, BOOLEAN
    #         description: "Description", # required
    #         is_required: false, # required
    #         source: "SERVICE_PROVIDER", # required, accepts SERVICE_PROVIDER
    #       },
    #     ],
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.capability.capability_arn #=> String
    #   resp.capability.owner_type #=> String, one of "SERVICE_PROVIDER", "AWS_MANAGED"
    #   resp.capability.name #=> String
    #   resp.capability.description #=> String
    #   resp.capability.type #=> String, one of "DELEGATION_AND_ACCESS", "DELEGATION_ONLY"
    #   resp.capability.default_role_name #=> String
    #   resp.capability.created_at #=> Time
    #   resp.capability.updated_at #=> Time
    #   resp.capability.managed_policy_arns #=> Array
    #   resp.capability.managed_policy_arns[0] #=> String
    #   resp.capability.policy_document #=> String
    #   resp.capability.parameter_definitions #=> Array
    #   resp.capability.parameter_definitions[0].name #=> String
    #   resp.capability.parameter_definitions[0].type #=> String, one of "STRING", "NUMBER", "BOOLEAN"
    #   resp.capability.parameter_definitions[0].description #=> String
    #   resp.capability.parameter_definitions[0].is_required #=> Boolean
    #   resp.capability.parameter_definitions[0].source #=> String, one of "SERVICE_PROVIDER"
    #   resp.capability.tags #=> Hash
    #   resp.capability.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateCapability AWS API Documentation
    #
    # @overload create_capability(params = {})
    # @param [Hash] params ({})
    def create_capability(params = {}, options = {})
      req = build_request(:create_capability, params)
      req.send_request(options)
    end

    # Offers a package of capabilities to a customer account, or to an
    # organization or organizational units (OUs) in Organizations. Your
    # account must have an eligible Amazon Web Services Support plan;
    # otherwise, the operation fails with `AccessDeniedException`. The
    # delegation starts in `REQUESTED` status. If the customer does not
    # accept or reject it within 7 days, it moves to `REQUEST_EXPIRED`. If
    # the request would exceed your quota for pending delegations, or for
    # the rate of delegations offered to the same target account, the
    # operation fails with `ServiceQuotaExceededException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :package_arn
    #   The ARN of the package to delegate. You must own the package.
    #
    # @option params [required, String] :default_access_group_arn
    #   The ARN of the access group that capability grants are associated with
    #   when the delegation is accepted. You must own the access group.
    #
    # @option params [required, Types::DelegationTarget] :target
    #   The customer target: a single account, an entire organization, or
    #   specific organizational units (OUs). The target account, or the
    #   management account of the target organization, cannot be your account.
    #
    # @option params [String] :target_name
    #   A label that you assign to the delegation's target, such as the
    #   customer's name. It cannot be changed after creation.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :expires_at
    #   The date and time when the delegation and its grants expire. The value
    #   must be at least 8 days after the request and no later than 23:59:59
    #   UTC on the date 3 calendar years after the UTC date of the request
    #   (February 28 for a request on February 29). Both bounds are inclusive.
    #
    # @option params [String] :message
    #   A message delivered to the customer with the offer.
    #
    # @option params [String] :description
    #   A description of the delegation, shown to the customer.
    #
    # @option params [Array<Types::DelegationCapabilityParameter>] :capability_parameters
    #   Per-capability inputs for the package's capabilities, one entry per
    #   capability, keyed by capability ARN. An entry can set parameter values
    #   and a `RoleName` to use for the capability in place of its
    #   `DefaultRoleName`. An entry that sets neither has no effect.
    #
    # @option params [Hash<String,String>] :role_tags
    #   The tags to apply to the IAM roles provisioned in linked accounts. Tag
    #   keys cannot begin with `aws:` or `coda:`.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to attach to the delegation.
    #
    # @return [Types::CreateDelegationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateDelegationOutput#delegation #delegation} => Types::DelegationDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_delegation({
    #     client_token: "ClientToken",
    #     package_arn: "PackageArn", # required
    #     default_access_group_arn: "AccessGroupArn", # required
    #     target: { # required
    #       account: "AccountId",
    #       organization: {
    #         management_account_id: "AccountId", # required
    #       },
    #       organizational_units: {
    #         management_account_id: "AccountId", # required
    #         organizational_unit_ids: ["OrganizationalUnitId"], # required
    #       },
    #     },
    #     target_name: "TargetName",
    #     expires_at: Time.now, # required
    #     message: "DelegationMessage",
    #     description: "Description",
    #     capability_parameters: [
    #       {
    #         capability_arn: "CapabilityArn", # required
    #         parameters: [
    #           {
    #             name: "ParameterName", # required
    #             value: "CapabilityParameterValue", # required
    #           },
    #         ],
    #         role_name: "RoleName",
    #       },
    #     ],
    #     role_tags: {
    #       "TagKey" => "TagValue",
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.proposed_expires_at #=> Time
    #   resp.delegation.default_access_group_arn #=> String
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.target_name #=> String
    #   resp.delegation.message #=> String
    #   resp.delegation.tags #=> Hash
    #   resp.delegation.tags["TagKey"] #=> String
    #   resp.delegation.role_tags #=> Hash
    #   resp.delegation.role_tags["TagKey"] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateDelegation AWS API Documentation
    #
    # @overload create_delegation(params = {})
    # @param [Hash] params ({})
    def create_delegation(params = {}, options = {})
      req = build_request(:create_delegation, params)
      req.send_request(options)
    end

    # Proposes a new expiration date for a delegation. Only the service
    # provider that created the delegation can call this operation, and only
    # while the delegation is `ACCEPTED`, has not expired, and has no
    # pending renewal. Otherwise, the operation fails with
    # `ConflictException`. Your account must have an eligible Amazon Web
    # Services Support plan; otherwise, the operation fails with
    # `AccessDeniedException`.
    #
    # The customer responds with AcceptDelegationRenewal or
    # RejectDelegationRenewal. While the renewal is pending, the
    # delegation's `RenewalStatus` is `PENDING_RENEWAL` and its `Status`
    # does not change. You cannot replace a pending renewal; propose a new
    # one after the customer accepts or rejects it.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation to renew.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :proposed_expires_at
    #   The proposed expiration date and time. The value must be in the
    #   future, after the delegation's current `ExpiresAt`, and no later than
    #   23:59:59 UTC (inclusive) on the date 3 calendar years after the UTC
    #   date of the request (February 28 for a request on February 29).
    #
    # @option params [String] :message
    #   A message delivered to the customer with the renewal proposal.
    #
    # @return [Types::CreateDelegationRenewalOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateDelegationRenewalOutput#delegation #delegation} => Types::DelegationDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_delegation_renewal({
    #     client_token: "ClientToken",
    #     delegation_arn: "DelegationArn", # required
    #     proposed_expires_at: Time.now, # required
    #     message: "DelegationMessage",
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.proposed_expires_at #=> Time
    #   resp.delegation.default_access_group_arn #=> String
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.target_name #=> String
    #   resp.delegation.message #=> String
    #   resp.delegation.tags #=> Hash
    #   resp.delegation.tags["TagKey"] #=> String
    #   resp.delegation.role_tags #=> Hash
    #   resp.delegation.role_tags["TagKey"] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateDelegationRenewal AWS API Documentation
    #
    # @overload create_delegation_renewal(params = {})
    # @param [Hash] params ({})
    def create_delegation_renewal(params = {}, options = {})
      req = build_request(:create_delegation_renewal, params)
      req.send_request(options)
    end

    # Creates a package bundling one or more capabilities.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the package. Names do not have to be unique.
    #
    # @option params [required, Array<String>] :capability_arns
    #   The ARNs of the capabilities to bundle.
    #
    # @option params [String] :description
    #   A description of the package.
    #
    # @option params [Hash<String,String>] :tags
    #   The tags to attach to the package.
    #
    # @return [Types::CreatePackageOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePackageOutput#package #package} => Types::PackageDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_package({
    #     client_token: "ClientToken",
    #     name: "PackageName", # required
    #     capability_arns: ["CapabilityArn"], # required
    #     description: "Description",
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.package.package_arn #=> String
    #   resp.package.owner_type #=> String, one of "SERVICE_PROVIDER", "AWS_MANAGED"
    #   resp.package.name #=> String
    #   resp.package.description #=> String
    #   resp.package.capability_arns #=> Array
    #   resp.package.capability_arns[0] #=> String
    #   resp.package.created_at #=> Time
    #   resp.package.updated_at #=> Time
    #   resp.package.tags #=> Hash
    #   resp.package.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreatePackage AWS API Documentation
    #
    # @overload create_package(params = {})
    # @param [Hash] params ({})
    def create_package(params = {}, options = {})
      req = build_request(:create_package, params)
      req.send_request(options)
    end

    # Deletes the specified access group. If capability grants are
    # associated with the access group, or a delegation in `REQUESTED`,
    # `ACCEPTED`, or `SUSPENDED` status references it, the operation fails
    # with `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :access_group_arn
    #   The ARN of the access group to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_access_group({
    #     client_token: "ClientToken",
    #     access_group_arn: "AccessGroupArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeleteAccessGroup AWS API Documentation
    #
    # @overload delete_access_group(params = {})
    # @param [Hash] params ({})
    def delete_access_group(params = {}, options = {})
      req = build_request(:delete_access_group, params)
      req.send_request(options)
    end

    # Deletes the specified capability. If a package includes the
    # capability, or a delegation in `REQUESTED`, `ACCEPTED`, or `SUSPENDED`
    # status references it, the operation fails with `ConflictException`.
    # You cannot delete an Amazon Web Services managed capability.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :capability_arn
    #   The ARN of the capability to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_capability({
    #     client_token: "ClientToken",
    #     capability_arn: "CapabilityArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeleteCapability AWS API Documentation
    #
    # @overload delete_capability(params = {})
    # @param [Hash] params ({})
    def delete_capability(params = {}, options = {})
      req = build_request(:delete_capability, params)
      req.send_request(options)
    end

    # Deletes the specified package. If a delegation in `REQUESTED`,
    # `ACCEPTED`, or `SUSPENDED` status references it, the operation fails
    # with `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :package_arn
    #   The ARN of the package to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_package({
    #     client_token: "ClientToken",
    #     package_arn: "PackageArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeletePackage AWS API Documentation
    #
    # @overload delete_package(params = {})
    # @param [Hash] params ({})
    def delete_package(params = {}, options = {})
      req = build_request(:delete_package, params)
      req.send_request(options)
    end

    # Disassociates a capability grant from an access group. If the
    # capability grant is not associated with the access group, the
    # operation fails with `ResourceNotFoundException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :access_group_arn
    #   The ARN of the access group to disassociate the capability grant from.
    #
    # @option params [required, String] :capability_grant_arn
    #   The ARN of the capability grant to disassociate.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_capability_grant({
    #     client_token: "ClientToken",
    #     access_group_arn: "AccessGroupArn", # required
    #     capability_grant_arn: "CapabilityGrantArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DisassociateCapabilityGrant AWS API Documentation
    #
    # @overload disassociate_capability_grant(params = {})
    # @param [Hash] params ({})
    def disassociate_capability_grant(params = {}, options = {})
      req = build_request(:disassociate_capability_grant, params)
      req.send_request(options)
    end

    # Returns the specified access group.
    #
    # @option params [required, String] :access_group_arn
    #   The ARN of the access group to return.
    #
    # @return [Types::GetAccessGroupOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAccessGroupOutput#access_group #access_group} => Types::AccessGroupDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_access_group({
    #     access_group_arn: "AccessGroupArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.access_group.access_group_arn #=> String
    #   resp.access_group.name #=> String
    #   resp.access_group.created_at #=> Time
    #   resp.access_group.updated_at #=> Time
    #   resp.access_group.description #=> String
    #   resp.access_group.tags #=> Hash
    #   resp.access_group.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetAccessGroup AWS API Documentation
    #
    # @overload get_access_group(params = {})
    # @param [Hash] params ({})
    def get_access_group(params = {}, options = {})
      req = build_request(:get_access_group, params)
      req.send_request(options)
    end

    # Returns the resource policy of the specified access group.
    #
    # @option params [required, String] :access_group_arn
    #   The ARN of the access group whose resource policy to return.
    #
    # @return [Types::GetAccessGroupPolicyOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAccessGroupPolicyOutput#policy_document #policy_document} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_access_group_policy({
    #     access_group_arn: "AccessGroupArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.policy_document #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetAccessGroupPolicy AWS API Documentation
    #
    # @overload get_access_group_policy(params = {})
    # @param [Hash] params ({})
    def get_access_group_policy(params = {}, options = {})
      req = build_request(:get_access_group_policy, params)
      req.send_request(options)
    end

    # Returns the specified capability.
    #
    # @option params [required, String] :capability_arn
    #   The ARN of the capability to return.
    #
    # @return [Types::GetCapabilityOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCapabilityOutput#capability #capability} => Types::CapabilityDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_capability({
    #     capability_arn: "CapabilityArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.capability.capability_arn #=> String
    #   resp.capability.owner_type #=> String, one of "SERVICE_PROVIDER", "AWS_MANAGED"
    #   resp.capability.name #=> String
    #   resp.capability.description #=> String
    #   resp.capability.type #=> String, one of "DELEGATION_AND_ACCESS", "DELEGATION_ONLY"
    #   resp.capability.default_role_name #=> String
    #   resp.capability.created_at #=> Time
    #   resp.capability.updated_at #=> Time
    #   resp.capability.managed_policy_arns #=> Array
    #   resp.capability.managed_policy_arns[0] #=> String
    #   resp.capability.policy_document #=> String
    #   resp.capability.parameter_definitions #=> Array
    #   resp.capability.parameter_definitions[0].name #=> String
    #   resp.capability.parameter_definitions[0].type #=> String, one of "STRING", "NUMBER", "BOOLEAN"
    #   resp.capability.parameter_definitions[0].description #=> String
    #   resp.capability.parameter_definitions[0].is_required #=> Boolean
    #   resp.capability.parameter_definitions[0].source #=> String, one of "SERVICE_PROVIDER"
    #   resp.capability.tags #=> Hash
    #   resp.capability.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetCapability AWS API Documentation
    #
    # @overload get_capability(params = {})
    # @param [Hash] params ({})
    def get_capability(params = {}, options = {})
      req = build_request(:get_capability, params)
      req.send_request(options)
    end

    # Returns the specified capability grant.
    #
    # @option params [required, String] :capability_grant_arn
    #   The ARN of the capability grant to return.
    #
    # @return [Types::GetCapabilityGrantOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCapabilityGrantOutput#capability_grant #capability_grant} => Types::CapabilityGrantDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_capability_grant({
    #     capability_grant_arn: "CapabilityGrantArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.capability_grant.capability_grant_arn #=> String
    #   resp.capability_grant.delegation_arn #=> String
    #   resp.capability_grant.capability_arn #=> String
    #   resp.capability_grant.linked_account_arn #=> String
    #   resp.capability_grant.type #=> String, one of "DELEGATION_AND_ACCESS", "DELEGATION_ONLY"
    #   resp.capability_grant.status #=> String, one of "ACTIVE", "FAILED", "INACTIVE", "REVOKED", "SUSPENDED"
    #   resp.capability_grant.expires_at #=> Time
    #   resp.capability_grant.created_at #=> Time
    #   resp.capability_grant.updated_at #=> Time
    #   resp.capability_grant.role_arn #=> String
    #   resp.capability_grant.parameters #=> Array
    #   resp.capability_grant.parameters[0].name #=> String
    #   resp.capability_grant.parameters[0].value #=> String
    #   resp.capability_grant.tags #=> Hash
    #   resp.capability_grant.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetCapabilityGrant AWS API Documentation
    #
    # @overload get_capability_grant(params = {})
    # @param [Hash] params ({})
    def get_capability_grant(params = {}, options = {})
      req = build_request(:get_capability_grant, params)
      req.send_request(options)
    end

    # Returns the specified delegation, including the permissions that each
    # capability provisions.
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation to return.
    #
    # @return [Types::GetDelegationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDelegationOutput#delegation #delegation} => Types::DelegationDetail
    #   * {Types::GetDelegationOutput#capabilities #capabilities} => Array&lt;Types::DelegationCapability&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_delegation({
    #     delegation_arn: "DelegationArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.proposed_expires_at #=> Time
    #   resp.delegation.default_access_group_arn #=> String
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.target_name #=> String
    #   resp.delegation.message #=> String
    #   resp.delegation.tags #=> Hash
    #   resp.delegation.tags["TagKey"] #=> String
    #   resp.delegation.role_tags #=> Hash
    #   resp.delegation.role_tags["TagKey"] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #   resp.capabilities #=> Array
    #   resp.capabilities[0].capability_arn #=> String
    #   resp.capabilities[0].capability_name #=> String
    #   resp.capabilities[0].description #=> String
    #   resp.capabilities[0].grant_type #=> String, one of "DELEGATION_AND_ACCESS", "DELEGATION_ONLY"
    #   resp.capabilities[0].role_name #=> String
    #   resp.capabilities[0].parameters #=> Array
    #   resp.capabilities[0].parameters[0].name #=> String
    #   resp.capabilities[0].parameters[0].value #=> String
    #   resp.capabilities[0].managed_policy_arns #=> Array
    #   resp.capabilities[0].managed_policy_arns[0] #=> String
    #   resp.capabilities[0].policy_document #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetDelegation AWS API Documentation
    #
    # @overload get_delegation(params = {})
    # @param [Hash] params ({})
    def get_delegation(params = {}, options = {})
      req = build_request(:get_delegation, params)
      req.send_request(options)
    end

    # Returns the specified linked account.
    #
    # @option params [required, String] :linked_account_arn
    #   The ARN of the linked account to return.
    #
    # @return [Types::GetLinkedAccountOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetLinkedAccountOutput#linked_account #linked_account} => Types::LinkedAccountDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_linked_account({
    #     linked_account_arn: "LinkedAccountArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.linked_account.linked_account_arn #=> String
    #   resp.linked_account.display_name #=> String
    #   resp.linked_account.created_at #=> Time
    #   resp.linked_account.updated_at #=> Time
    #   resp.linked_account.tags #=> Hash
    #   resp.linked_account.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetLinkedAccount AWS API Documentation
    #
    # @overload get_linked_account(params = {})
    # @param [Hash] params ({})
    def get_linked_account(params = {}, options = {})
      req = build_request(:get_linked_account, params)
      req.send_request(options)
    end

    # Returns the specified package.
    #
    # @option params [required, String] :package_arn
    #   The ARN of the package to return.
    #
    # @return [Types::GetPackageOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPackageOutput#package #package} => Types::PackageDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_package({
    #     package_arn: "PackageArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.package.package_arn #=> String
    #   resp.package.owner_type #=> String, one of "SERVICE_PROVIDER", "AWS_MANAGED"
    #   resp.package.name #=> String
    #   resp.package.description #=> String
    #   resp.package.capability_arns #=> Array
    #   resp.package.capability_arns[0] #=> String
    #   resp.package.created_at #=> Time
    #   resp.package.updated_at #=> Time
    #   resp.package.tags #=> Hash
    #   resp.package.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetPackage AWS API Documentation
    #
    # @overload get_package(params = {})
    # @param [Hash] params ({})
    def get_package(params = {}, options = {})
      req = build_request(:get_package, params)
      req.send_request(options)
    end

    # Returns the settings of your service provider account, including the
    # session context mapping.
    #
    # @return [Types::GetSettingsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSettingsOutput#settings #settings} => Types::SettingsDetail
    #
    # @example Response structure
    #
    #   resp.settings.session_context_mapping.operator_entity #=> String
    #   resp.settings.session_context_mapping.operator_department #=> String
    #   resp.settings.session_context_mapping.operator_team #=> String
    #   resp.settings.session_context_mapping.operator #=> String
    #   resp.settings.created_at #=> Time
    #   resp.settings.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetSettings AWS API Documentation
    #
    # @overload get_settings(params = {})
    # @param [Hash] params ({})
    def get_settings(params = {}, options = {})
      req = build_request(:get_settings, params)
      req.send_request(options)
    end

    # Lists your access groups.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #
    # @option params [Array<Types::StringFilter>] :name
    #   A filter that returns only access groups whose name contains the
    #   specified value (case-sensitive). The value can have up to 256
    #   characters. This filter accepts the `CONTAINS` comparison.
    #
    # @option params [Array<Types::StringFilter>] :capability_grant_arn
    #   A filter that returns only access groups that the specified capability
    #   grant is associated with. This filter accepts the `EQUALS` comparison.
    #   To list the grants associated with an access group, call
    #   ListCapabilityGrants with `AccessGroupArn`.
    #
    # @option params [Array<Types::StringFilter>] :linked_account_arn
    #   A filter that returns only access groups that have associated grants
    #   for the specified linked account. This filter accepts the `EQUALS`
    #   comparison. To list the grants associated with an access group, call
    #   ListCapabilityGrants with `AccessGroupArn`.
    #
    # @return [Types::ListAccessGroupsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAccessGroupsOutput#next_token #next_token} => String
    #   * {Types::ListAccessGroupsOutput#access_groups #access_groups} => Array&lt;Types::AccessGroupSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_access_groups({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     name: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #     capability_grant_arn: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #     linked_account_arn: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.access_groups #=> Array
    #   resp.access_groups[0].access_group_arn #=> String
    #   resp.access_groups[0].name #=> String
    #   resp.access_groups[0].created_at #=> Time
    #   resp.access_groups[0].updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListAccessGroups AWS API Documentation
    #
    # @overload list_access_groups(params = {})
    # @param [Hash] params ({})
    def list_access_groups(params = {}, options = {})
      req = build_request(:list_access_groups, params)
      req.send_request(options)
    end

    # Lists your capabilities or Amazon Web Services managed capabilities.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #
    # @option params [required, String] :owner_type
    #   The ownership scope to list. `SERVICE_PROVIDER` lists your
    #   capabilities, and `AWS_MANAGED` lists Amazon Web Services managed
    #   capabilities.
    #
    # @option params [Array<Types::StringFilter>] :name
    #   A filter that returns only capabilities whose name contains the
    #   specified value (case-sensitive). The value can have up to 128
    #   characters. This filter accepts the `CONTAINS` comparison.
    #
    # @option params [Array<Types::CapabilityTypeFilter>] :type
    #   A filter that returns only capabilities of the specified type. This
    #   filter accepts the `EQUALS` comparison.
    #
    # @return [Types::ListCapabilitiesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCapabilitiesOutput#next_token #next_token} => String
    #   * {Types::ListCapabilitiesOutput#capabilities #capabilities} => Array&lt;Types::CapabilitySummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_capabilities({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     owner_type: "SERVICE_PROVIDER", # required, accepts SERVICE_PROVIDER, AWS_MANAGED
    #     name: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #     type: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "DELEGATION_AND_ACCESS", # accepts DELEGATION_AND_ACCESS, DELEGATION_ONLY
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.capabilities #=> Array
    #   resp.capabilities[0].capability_arn #=> String
    #   resp.capabilities[0].owner_type #=> String, one of "SERVICE_PROVIDER", "AWS_MANAGED"
    #   resp.capabilities[0].name #=> String
    #   resp.capabilities[0].description #=> String
    #   resp.capabilities[0].type #=> String, one of "DELEGATION_AND_ACCESS", "DELEGATION_ONLY"
    #   resp.capabilities[0].default_role_name #=> String
    #   resp.capabilities[0].created_at #=> Time
    #   resp.capabilities[0].updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListCapabilities AWS API Documentation
    #
    # @overload list_capabilities(params = {})
    # @param [Hash] params ({})
    def list_capabilities(params = {}, options = {})
      req = build_request(:list_capabilities, params)
      req.send_request(options)
    end

    # Lists your capability grants. The target account of a delegation can
    # list that delegation's grants; see `CapabilityArn`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #
    # @option params [Array<Types::StringFilter>] :access_group_arn
    #   A filter that returns only grants associated with the specified access
    #   group. This filter accepts the `EQUALS` comparison.
    #
    # @option params [Array<Types::StringFilter>] :capability_arn
    #   A filter on the capability of the grants. If you own the grants, only
    #   grants for the specified capability are returned. If you are the
    #   delegation's target account, you must specify this filter with
    #   `DelegationArn`, the capability must be in the delegation, and the
    #   grants of all of the delegation's capabilities are returned. This
    #   filter accepts the `EQUALS` comparison.
    #
    # @option params [Array<Types::StringFilter>] :delegation_arn
    #   A filter that returns only grants produced by the specified
    #   delegation. This filter accepts the `EQUALS` comparison.
    #
    # @option params [Array<Types::StringFilter>] :linked_account_arn
    #   A filter that returns only grants for the specified linked account.
    #   This filter accepts the `EQUALS` comparison.
    #
    # @option params [Array<Types::GrantStatusFilter>] :status
    #   A filter that returns only grants with the specified status. This
    #   filter accepts the `EQUALS` comparison.
    #
    # @option params [Array<Types::GrantTypeFilter>] :type
    #   A filter that returns only grants of the specified type. This filter
    #   accepts the `EQUALS` comparison.
    #
    # @return [Types::ListCapabilityGrantsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCapabilityGrantsOutput#next_token #next_token} => String
    #   * {Types::ListCapabilityGrantsOutput#capability_grants #capability_grants} => Array&lt;Types::CapabilityGrantSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_capability_grants({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     access_group_arn: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #     capability_arn: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #     delegation_arn: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #     linked_account_arn: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #     status: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "ACTIVE", # accepts ACTIVE, FAILED, INACTIVE, REVOKED, SUSPENDED
    #       },
    #     ],
    #     type: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "DELEGATION_AND_ACCESS", # accepts DELEGATION_AND_ACCESS, DELEGATION_ONLY
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.capability_grants #=> Array
    #   resp.capability_grants[0].capability_grant_arn #=> String
    #   resp.capability_grants[0].delegation_arn #=> String
    #   resp.capability_grants[0].capability_arn #=> String
    #   resp.capability_grants[0].linked_account_arn #=> String
    #   resp.capability_grants[0].type #=> String, one of "DELEGATION_AND_ACCESS", "DELEGATION_ONLY"
    #   resp.capability_grants[0].status #=> String, one of "ACTIVE", "FAILED", "INACTIVE", "REVOKED", "SUSPENDED"
    #   resp.capability_grants[0].expires_at #=> Time
    #   resp.capability_grants[0].created_at #=> Time
    #   resp.capability_grants[0].updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListCapabilityGrants AWS API Documentation
    #
    # @overload list_capability_grants(params = {})
    # @param [Hash] params ({})
    def list_capability_grants(params = {}, options = {})
      req = build_request(:list_capability_grants, params)
      req.send_request(options)
    end

    # Lists the delegations that you offered (`OUTGOING`) or that target
    # your account (`INCOMING`).
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #
    # @option params [String] :direction
    #   The direction of the listing. `OUTGOING` lists delegations that you
    #   offered. `INCOMING` lists delegations whose `TargetAccountId` is your
    #   account; member accounts of a targeted organization do not see the
    #   delegation. If you do not specify this parameter, the default is
    #   `OUTGOING`.
    #
    # @option params [Array<Types::DelegationStatusFilter>] :status
    #   A filter that returns only delegations with the specified status. This
    #   filter accepts the `EQUALS` comparison.
    #
    # @option params [Array<Types::RenewalStatusFilter>] :renewal_status
    #   A filter that returns only delegations with the specified renewal
    #   status. You can combine this filter with `Status`, which remains
    #   `ACCEPTED` throughout a renewal. This filter accepts the `EQUALS`
    #   comparison.
    #
    # @option params [Array<Types::StringFilter>] :target_account_id
    #   A filter that returns only delegations that target the specified
    #   Amazon Web Services account. For a delegation that targets an
    #   organization or organizational units (OUs), this is the
    #   organization's management account, not a member account. If
    #   `Direction` is `INCOMING`, the request fails. This filter accepts the
    #   `EQUALS` comparison.
    #
    # @return [Types::ListDelegationsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListDelegationsOutput#next_token #next_token} => String
    #   * {Types::ListDelegationsOutput#delegations #delegations} => Array&lt;Types::DelegationSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_delegations({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     direction: "INCOMING", # accepts INCOMING, OUTGOING
    #     status: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "REQUESTED", # accepts REQUESTED, REJECTED, CANCELLED, ACCEPTED, REQUEST_EXPIRED, EXPIRED, REVOKED, SUSPENDED
    #       },
    #     ],
    #     renewal_status: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "PENDING_RENEWAL", # accepts PENDING_RENEWAL, RENEWED, RENEWAL_REJECTED, RENEWAL_REQUEST_EXPIRED
    #       },
    #     ],
    #     target_account_id: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.delegations #=> Array
    #   resp.delegations[0].delegation_arn #=> String
    #   resp.delegations[0].package_arn #=> String
    #   resp.delegations[0].target_account_id #=> String
    #   resp.delegations[0].status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegations[0].status_reason #=> String
    #   resp.delegations[0].description #=> String
    #   resp.delegations[0].expires_at #=> Time
    #   resp.delegations[0].accepted_at #=> Time
    #   resp.delegations[0].revoked_at #=> Time
    #   resp.delegations[0].created_at #=> Time
    #   resp.delegations[0].updated_at #=> Time
    #   resp.delegations[0].renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegations[0].target_name #=> String
    #   resp.delegations[0].tags #=> Hash
    #   resp.delegations[0].tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListDelegations AWS API Documentation
    #
    # @overload list_delegations(params = {})
    # @param [Hash] params ({})
    def list_delegations(params = {}, options = {})
      req = build_request(:list_delegations, params)
      req.send_request(options)
    end

    # Lists your linked accounts, which are the accounts that you have
    # capability grants for.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #
    # @option params [Array<Types::StringFilter>] :display_name
    #   A filter that returns only linked accounts whose display name contains
    #   the specified value (case-sensitive). The value can have up to 256
    #   characters. This filter accepts the `CONTAINS` comparison.
    #
    # @return [Types::ListLinkedAccountsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListLinkedAccountsOutput#next_token #next_token} => String
    #   * {Types::ListLinkedAccountsOutput#linked_accounts #linked_accounts} => Array&lt;Types::LinkedAccountSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_linked_accounts({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     display_name: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.linked_accounts #=> Array
    #   resp.linked_accounts[0].linked_account_arn #=> String
    #   resp.linked_accounts[0].display_name #=> String
    #   resp.linked_accounts[0].created_at #=> Time
    #   resp.linked_accounts[0].updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListLinkedAccounts AWS API Documentation
    #
    # @overload list_linked_accounts(params = {})
    # @param [Hash] params ({})
    def list_linked_accounts(params = {}, options = {})
      req = build_request(:list_linked_accounts, params)
      req.send_request(options)
    end

    # Lists your packages.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #
    # @option params [String] :next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #
    # @option params [Array<Types::StringFilter>] :name
    #   A filter that returns only packages whose name contains the specified
    #   value (case-sensitive). The value can have up to 256 characters. This
    #   filter accepts the `CONTAINS` comparison.
    #
    # @return [Types::ListPackagesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPackagesOutput#next_token #next_token} => String
    #   * {Types::ListPackagesOutput#packages #packages} => Array&lt;Types::PackageSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_packages({
    #     max_results: 1,
    #     next_token: "NextToken",
    #     name: [
    #       {
    #         comparison: "EQUALS", # required, accepts EQUALS, CONTAINS
    #         value: "FilterValue",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.packages #=> Array
    #   resp.packages[0].package_arn #=> String
    #   resp.packages[0].owner_type #=> String, one of "SERVICE_PROVIDER", "AWS_MANAGED"
    #   resp.packages[0].name #=> String
    #   resp.packages[0].description #=> String
    #   resp.packages[0].capability_arns #=> Array
    #   resp.packages[0].capability_arns[0] #=> String
    #   resp.packages[0].created_at #=> Time
    #   resp.packages[0].updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListPackages AWS API Documentation
    #
    # @overload list_packages(params = {})
    # @param [Hash] params ({})
    def list_packages(params = {}, options = {})
      req = build_request(:list_packages, params)
      req.send_request(options)
    end

    # Lists the tags attached to the specified resource.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource whose tags to return.
    #
    # @return [Types::ListTagsForResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceOutput#tags #tags} => Hash&lt;String,String&gt;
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Sets the resource policy of the specified access group. The change can
    # take a short time to apply to calls to the IssueGrantContext operation
    # of IAM CODA Access.
    #
    # An empty policy document resets the access group to its default
    # policy, which allows principals in the owning account to call that
    # operation if their identity-based policies also allow it.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :access_group_arn
    #   The ARN of the access group whose resource policy to set.
    #
    # @option params [required, String] :policy_document
    #   The resource policy to set, in JSON format. Every principal that the
    #   policy names must exist. Specify an empty string to reset the access
    #   group to its default policy.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_access_group_policy({
    #     client_token: "ClientToken",
    #     access_group_arn: "AccessGroupArn", # required
    #     policy_document: "PolicyDocument", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/PutAccessGroupPolicy AWS API Documentation
    #
    # @overload put_access_group_policy(params = {})
    # @param [Hash] params ({})
    def put_access_group_policy(params = {}, options = {})
      req = build_request(:put_access_group_policy, params)
      req.send_request(options)
    end

    # Rejects a delegation that was offered to your account or organization.
    # Only the customer that the delegation targets can call this operation,
    # and only while the delegation is `REQUESTED`. If the delegation is
    # already `REJECTED`, the operation returns it unchanged. For any other
    # status, the operation fails with `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation to reject.
    #
    # @option params [String] :status_reason
    #   The reason for rejecting the delegation.
    #
    # @return [Types::RejectDelegationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RejectDelegationOutput#delegation #delegation} => Types::DelegationTransition
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reject_delegation({
    #     client_token: "ClientToken",
    #     delegation_arn: "DelegationArn", # required
    #     status_reason: "DelegationStatusReason",
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RejectDelegation AWS API Documentation
    #
    # @overload reject_delegation(params = {})
    # @param [Hash] params ({})
    def reject_delegation(params = {}, options = {})
      req = build_request(:reject_delegation, params)
      req.send_request(options)
    end

    # Rejects a pending renewal. The delegation keeps its current
    # `ExpiresAt` value. Only the customer that the delegation targets can
    # call this operation, and only while the delegation is `ACCEPTED` and
    # has a pending renewal. Otherwise, the operation fails with
    # `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation whose pending renewal to reject.
    #
    # @option params [String] :status_reason
    #   The reason for rejecting the renewal.
    #
    # @return [Types::RejectDelegationRenewalOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RejectDelegationRenewalOutput#delegation #delegation} => Types::DelegationTransition
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reject_delegation_renewal({
    #     client_token: "ClientToken",
    #     delegation_arn: "DelegationArn", # required
    #     status_reason: "DelegationStatusReason",
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RejectDelegationRenewal AWS API Documentation
    #
    # @overload reject_delegation_renewal(params = {})
    # @param [Hash] params ({})
    def reject_delegation_renewal(params = {}, options = {})
      req = build_request(:reject_delegation_renewal, params)
      req.send_request(options)
    end

    # Revokes a delegation. Only the service provider that created the
    # delegation or the customer that it targets can call this operation,
    # and only while the delegation is `ACCEPTED`. If the delegation is
    # already `REVOKED`, the operation returns it unchanged. For any other
    # status, the operation fails with `ConflictException`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :delegation_arn
    #   The ARN of the delegation to revoke.
    #
    # @option params [String] :status_reason
    #   The reason for revoking the delegation.
    #
    # @return [Types::RevokeDelegationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RevokeDelegationOutput#delegation #delegation} => Types::DelegationTransition
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.revoke_delegation({
    #     client_token: "ClientToken",
    #     delegation_arn: "DelegationArn", # required
    #     status_reason: "DelegationStatusReason",
    #   })
    #
    # @example Response structure
    #
    #   resp.delegation.delegation_arn #=> String
    #   resp.delegation.package_arn #=> String
    #   resp.delegation.target_account_id #=> String
    #   resp.delegation.status #=> String, one of "REQUESTED", "REJECTED", "CANCELLED", "ACCEPTED", "REQUEST_EXPIRED", "EXPIRED", "REVOKED", "SUSPENDED"
    #   resp.delegation.status_reason #=> String
    #   resp.delegation.description #=> String
    #   resp.delegation.expires_at #=> Time
    #   resp.delegation.accepted_at #=> Time
    #   resp.delegation.revoked_at #=> Time
    #   resp.delegation.created_at #=> Time
    #   resp.delegation.updated_at #=> Time
    #   resp.delegation.renewal_status #=> String, one of "PENDING_RENEWAL", "RENEWED", "RENEWAL_REJECTED", "RENEWAL_REQUEST_EXPIRED"
    #   resp.delegation.target.account #=> String
    #   resp.delegation.target.organization.management_account_id #=> String
    #   resp.delegation.target.organizational_units.management_account_id #=> String
    #   resp.delegation.target.organizational_units.organizational_unit_ids #=> Array
    #   resp.delegation.target.organizational_units.organizational_unit_ids[0] #=> String
    #   resp.delegation.acceptance_acknowledgments #=> Array
    #   resp.delegation.acceptance_acknowledgments[0] #=> String, one of "POLICY_AND_SCOPE_REVIEWED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RevokeDelegation AWS API Documentation
    #
    # @overload revoke_delegation(params = {})
    # @param [Hash] params ({})
    def revoke_delegation(params = {}, options = {})
      req = build_request(:revoke_delegation, params)
      req.send_request(options)
    end

    # Adds or overwrites tags on the specified resource.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to tag.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The tags to add. A resource can have up to 50 tags.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     client_token: "ClientToken",
    #     resource_arn: "Arn", # required
    #     tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes the specified tags from the specified resource.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource to untag.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The keys of the tags to remove from the resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.untag_resource({
    #     client_token: "ClientToken",
    #     resource_arn: "Arn", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the name or description of the specified access group.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :access_group_arn
    #   The ARN of the access group to update.
    #
    # @option params [String] :name
    #   The new name of the access group. If you do not specify this
    #   parameter, the name does not change.
    #
    # @option params [String] :description
    #   The new description of the access group. If you do not specify this
    #   parameter, the description does not change. Specify an empty string to
    #   remove the description.
    #
    # @return [Types::UpdateAccessGroupOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAccessGroupOutput#access_group #access_group} => Types::AccessGroupDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_access_group({
    #     client_token: "ClientToken",
    #     access_group_arn: "AccessGroupArn", # required
    #     name: "AccessGroupName",
    #     description: "Description",
    #   })
    #
    # @example Response structure
    #
    #   resp.access_group.access_group_arn #=> String
    #   resp.access_group.name #=> String
    #   resp.access_group.created_at #=> Time
    #   resp.access_group.updated_at #=> Time
    #   resp.access_group.description #=> String
    #   resp.access_group.tags #=> Hash
    #   resp.access_group.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateAccessGroup AWS API Documentation
    #
    # @overload update_access_group(params = {})
    # @param [Hash] params ({})
    def update_access_group(params = {}, options = {})
      req = build_request(:update_access_group, params)
      req.send_request(options)
    end

    # Updates the display name of the specified linked account.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :linked_account_arn
    #   The ARN of the linked account to update.
    #
    # @option params [String] :display_name
    #   The new display name of the linked account. If you do not specify this
    #   parameter, the display name does not change. Specify an empty string
    #   to remove the display name.
    #
    # @return [Types::UpdateLinkedAccountOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateLinkedAccountOutput#linked_account #linked_account} => Types::LinkedAccountDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_linked_account({
    #     client_token: "ClientToken",
    #     linked_account_arn: "LinkedAccountArn", # required
    #     display_name: "DisplayName",
    #   })
    #
    # @example Response structure
    #
    #   resp.linked_account.linked_account_arn #=> String
    #   resp.linked_account.display_name #=> String
    #   resp.linked_account.created_at #=> Time
    #   resp.linked_account.updated_at #=> Time
    #   resp.linked_account.tags #=> Hash
    #   resp.linked_account.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateLinkedAccount AWS API Documentation
    #
    # @overload update_linked_account(params = {})
    # @param [Hash] params ({})
    def update_linked_account(params = {}, options = {})
      req = build_request(:update_linked_account, params)
      req.send_request(options)
    end

    # Replaces the session context mapping of your service provider account.
    # The operation replaces the entire mapping.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Types::SessionContextMapping] :session_context_mapping
    #   The new session context mapping.
    #
    # @return [Types::UpdateSettingsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateSettingsOutput#settings #settings} => Types::SettingsDetail
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_settings({
    #     client_token: "ClientToken",
    #     session_context_mapping: { # required
    #       operator_entity: "SessionContextValueExpression", # required
    #       operator_department: "SessionContextValueExpression",
    #       operator_team: "SessionContextValueExpression",
    #       operator: "SessionContextValueExpression", # required
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.settings.session_context_mapping.operator_entity #=> String
    #   resp.settings.session_context_mapping.operator_department #=> String
    #   resp.settings.session_context_mapping.operator_team #=> String
    #   resp.settings.session_context_mapping.operator #=> String
    #   resp.settings.created_at #=> Time
    #   resp.settings.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateSettings AWS API Documentation
    #
    # @overload update_settings(params = {})
    # @param [Hash] params ({})
    def update_settings(params = {}, options = {})
      req = build_request(:update_settings, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::CODA')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-coda'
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
