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

module Aws::NetworkManager
  # An API client for NetworkManager.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::NetworkManager::Client.new(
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

    @identifier = :networkmanager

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
    add_plugin(Aws::NetworkManager::Plugins::Endpoints)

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
    #   @option options [Aws::NetworkManager::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::NetworkManager::EndpointParameters`.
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

    # Accepts a core network attachment request.
    #
    # Once the attachment request is accepted by a core network owner, the
    # attachment is created and connected to a core network.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment.
    #
    # @return [Types::AcceptAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptAttachmentResponse#attachment #attachment} => Types::Attachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.attachment.core_network_id #=> String
    #   resp.attachment.core_network_arn #=> String
    #   resp.attachment.attachment_id #=> String
    #   resp.attachment.owner_account_id #=> String
    #   resp.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.attachment.edge_location #=> String
    #   resp.attachment.edge_locations #=> Array
    #   resp.attachment.edge_locations[0] #=> String
    #   resp.attachment.resource_arn #=> String
    #   resp.attachment.attachment_policy_rule_number #=> Integer
    #   resp.attachment.segment_name #=> String
    #   resp.attachment.network_function_group_name #=> String
    #   resp.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.attachment.nat_system_route_support #=> Boolean
    #   resp.attachment.tags #=> Array
    #   resp.attachment.tags[0].key #=> String
    #   resp.attachment.tags[0].value #=> String
    #   resp.attachment.proposed_segment_change.tags #=> Array
    #   resp.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.attachment.proposed_segment_change.segment_name #=> String
    #   resp.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.attachment.created_at #=> Time
    #   resp.attachment.updated_at #=> Time
    #   resp.attachment.last_modification_errors #=> Array
    #   resp.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.attachment.last_modification_errors[0].message #=> String
    #   resp.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.attachment.last_modification_errors[0].request_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AcceptAttachment AWS API Documentation
    #
    # @overload accept_attachment(params = {})
    # @param [Hash] params ({})
    def accept_attachment(params = {}, options = {})
      req = build_request(:accept_attachment, params)
      req.send_request(options)
    end

    # Associates a core network Connect peer with a device and optionally,
    # with a link.
    #
    # If you specify a link, it must be associated with the specified
    # device. You can only associate core network Connect peers that have
    # been created on a core network Connect attachment on a core network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of your global network.
    #
    # @option params [required, String] :connect_peer_id
    #   The ID of the Connect peer.
    #
    # @option params [required, String] :device_id
    #   The ID of the device.
    #
    # @option params [String] :link_id
    #   The ID of the link.
    #
    # @return [Types::AssociateConnectPeerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateConnectPeerResponse#connect_peer_association #connect_peer_association} => Types::ConnectPeerAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_connect_peer({
    #     global_network_id: "GlobalNetworkId", # required
    #     connect_peer_id: "ConnectPeerId", # required
    #     device_id: "DeviceId", # required
    #     link_id: "LinkId",
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_peer_association.connect_peer_id #=> String
    #   resp.connect_peer_association.global_network_id #=> String
    #   resp.connect_peer_association.device_id #=> String
    #   resp.connect_peer_association.link_id #=> String
    #   resp.connect_peer_association.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateConnectPeer AWS API Documentation
    #
    # @overload associate_connect_peer(params = {})
    # @param [Hash] params ({})
    def associate_connect_peer(params = {}, options = {})
      req = build_request(:associate_connect_peer, params)
      req.send_request(options)
    end

    # Associates a transit gateway with a context store. The transit gateway
    # must be registered with the global network of the context store, and
    # can't be associated with more than one context store. The context
    # store must be in the `AVAILABLE` state.
    #
    # The association is in the `ASSOCIATING` state when it's created, and
    # changes to `ASSOCIATED` when it's complete.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @option params [String] :transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway to associate
    #   with the context store.
    #
    # @return [Types::AssociateContextStoreResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateContextStoreResponse#context_store_association #context_store_association} => Types::ContextStoreAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_context_store({
    #     context_store_id: "ContextStoreId", # required
    #     transit_gateway_arn: "TransitGatewayArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store_association.context_store_id #=> String
    #   resp.context_store_association.transit_gateway_arn #=> String
    #   resp.context_store_association.created_at #=> Time
    #   resp.context_store_association.state #=> String, one of "ASSOCIATING", "ASSOCIATED", "DISASSOCIATING", "FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateContextStore AWS API Documentation
    #
    # @overload associate_context_store(params = {})
    # @param [Hash] params ({})
    def associate_context_store(params = {}, options = {})
      req = build_request(:associate_context_store, params)
      req.send_request(options)
    end

    # Associates a customer gateway with a device and optionally, with a
    # link. If you specify a link, it must be associated with the specified
    # device.
    #
    # You can only associate customer gateways that are connected to a VPN
    # attachment on a transit gateway or core network registered in your
    # global network. When you register a transit gateway or core network,
    # customer gateways that are connected to the transit gateway are
    # automatically included in the global network. To list customer
    # gateways that are connected to a transit gateway, use the
    # [DescribeVpnConnections][1] EC2 API and filter by
    # `transit-gateway-id`.
    #
    # You cannot associate a customer gateway with more than one device and
    # link.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeVpnConnections.html
    #
    # @option params [required, String] :customer_gateway_arn
    #   The Amazon Resource Name (ARN) of the customer gateway.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :device_id
    #   The ID of the device.
    #
    # @option params [String] :link_id
    #   The ID of the link.
    #
    # @return [Types::AssociateCustomerGatewayResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateCustomerGatewayResponse#customer_gateway_association #customer_gateway_association} => Types::CustomerGatewayAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_customer_gateway({
    #     customer_gateway_arn: "CustomerGatewayArn", # required
    #     global_network_id: "GlobalNetworkId", # required
    #     device_id: "DeviceId", # required
    #     link_id: "LinkId",
    #   })
    #
    # @example Response structure
    #
    #   resp.customer_gateway_association.customer_gateway_arn #=> String
    #   resp.customer_gateway_association.global_network_id #=> String
    #   resp.customer_gateway_association.device_id #=> String
    #   resp.customer_gateway_association.link_id #=> String
    #   resp.customer_gateway_association.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateCustomerGateway AWS API Documentation
    #
    # @overload associate_customer_gateway(params = {})
    # @param [Hash] params ({})
    def associate_customer_gateway(params = {}, options = {})
      req = build_request(:associate_customer_gateway, params)
      req.send_request(options)
    end

    # Associates a link to a device. A device can be associated to multiple
    # links and a link can be associated to multiple devices. The device and
    # link must be in the same global network and the same site.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :device_id
    #   The ID of the device.
    #
    # @option params [required, String] :link_id
    #   The ID of the link.
    #
    # @return [Types::AssociateLinkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateLinkResponse#link_association #link_association} => Types::LinkAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_link({
    #     global_network_id: "GlobalNetworkId", # required
    #     device_id: "DeviceId", # required
    #     link_id: "LinkId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.link_association.global_network_id #=> String
    #   resp.link_association.device_id #=> String
    #   resp.link_association.link_id #=> String
    #   resp.link_association.link_association_state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateLink AWS API Documentation
    #
    # @overload associate_link(params = {})
    # @param [Hash] params ({})
    def associate_link(params = {}, options = {})
      req = build_request(:associate_link, params)
      req.send_request(options)
    end

    # Associates an AWS account with a network scope as a principal. The
    # network scope must be in the `AVAILABLE` state, and the account can't
    # already be a principal of the network scope in any state. To associate
    # a principal again, disassociate it and wait until
    # `ListNetworkScopePrincipals` no longer returns it. The principal is
    # returned in a transitional state. To track it, call
    # `ListNetworkScopePrincipals`. An association becomes `ASSOCIATED` or
    # `FAILED`. A disassociated principal is removed and is no longer
    # returned.
    #
    # @option params [required, String] :network_scope_id
    #   The ID of the network scope to associate the principal with.
    #
    # @option params [required, String] :principal
    #   The 12-digit ID of the AWS account to associate with the network
    #   scope.
    #
    # @return [Types::AssociateNetworkScopePrincipalResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateNetworkScopePrincipalResponse#network_scope_id #network_scope_id} => String
    #   * {Types::AssociateNetworkScopePrincipalResponse#principal #principal} => String
    #   * {Types::AssociateNetworkScopePrincipalResponse#principal_regions #principal_regions} => Array&lt;String&gt;
    #   * {Types::AssociateNetworkScopePrincipalResponse#state #state} => String
    #   * {Types::AssociateNetworkScopePrincipalResponse#state_reason #state_reason} => Types::NetworkScopePrincipalStateReason
    #
    #
    # @example Example: Example – Associating an account with a network scope
    #
    #   resp = client.associate_network_scope_principal({
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #     principal: "444455556666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #     principal: "444455556666", 
    #     principal_regions: [
    #       "us-east-1", 
    #       "us-west-2", 
    #     ], 
    #     state: "ASSOCIATING", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_network_scope_principal({
    #     network_scope_id: "NetworkScopeId", # required
    #     principal: "Principal", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scope_id #=> String
    #   resp.principal #=> String
    #   resp.principal_regions #=> Array
    #   resp.principal_regions[0] #=> String
    #   resp.state #=> String, one of "ASSOCIATING", "ASSOCIATED", "FAILED", "DISASSOCIATING", "DISASSOCIATED", "INACTIVE"
    #   resp.state_reason.code #=> String, one of "ORGANIZATION_ACCESS_LOST", "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NOT_IN_OWNER_ORGANIZATION", "ORGANIZATIONAL_UNIT_DELETED", "NETWORK_MANAGER_SERVICE_LINKED_ROLE_NOT_ASSUMABLE", "REGION_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "NETWORK_SECURITY_ANALYSIS_POLICY_ATTACHMENT_LIMIT_EXCEEDED"
    #   resp.state_reason.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateNetworkScopePrincipal AWS API Documentation
    #
    # @overload associate_network_scope_principal(params = {})
    # @param [Hash] params ({})
    def associate_network_scope_principal(params = {}, options = {})
      req = build_request(:associate_network_scope_principal, params)
      req.send_request(options)
    end

    # Associates a transit gateway Connect peer with a device, and
    # optionally, with a link. If you specify a link, it must be associated
    # with the specified device.
    #
    # You can only associate transit gateway Connect peers that have been
    # created on a transit gateway that's registered in your global
    # network.
    #
    # You cannot associate a transit gateway Connect peer with more than one
    # device and link.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :transit_gateway_connect_peer_arn
    #   The Amazon Resource Name (ARN) of the Connect peer.
    #
    # @option params [required, String] :device_id
    #   The ID of the device.
    #
    # @option params [String] :link_id
    #   The ID of the link.
    #
    # @return [Types::AssociateTransitGatewayConnectPeerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateTransitGatewayConnectPeerResponse#transit_gateway_connect_peer_association #transit_gateway_connect_peer_association} => Types::TransitGatewayConnectPeerAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_transit_gateway_connect_peer({
    #     global_network_id: "GlobalNetworkId", # required
    #     transit_gateway_connect_peer_arn: "TransitGatewayConnectPeerArn", # required
    #     device_id: "DeviceId", # required
    #     link_id: "LinkId",
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_connect_peer_association.transit_gateway_connect_peer_arn #=> String
    #   resp.transit_gateway_connect_peer_association.global_network_id #=> String
    #   resp.transit_gateway_connect_peer_association.device_id #=> String
    #   resp.transit_gateway_connect_peer_association.link_id #=> String
    #   resp.transit_gateway_connect_peer_association.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateTransitGatewayConnectPeer AWS API Documentation
    #
    # @overload associate_transit_gateway_connect_peer(params = {})
    # @param [Hash] params ({})
    def associate_transit_gateway_connect_peer(params = {}, options = {})
      req = build_request(:associate_transit_gateway_connect_peer, params)
      req.send_request(options)
    end

    # Creates a core network Connect attachment from a specified core
    # network attachment.
    #
    # A core network Connect attachment is a GRE-based tunnel attachment
    # that you can use to establish a connection between a core network and
    # an appliance. A core network Connect attachment uses an existing VPC
    # attachment as the underlying transport mechanism.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network where you want to create the attachment.
    #
    # @option params [required, String] :edge_location
    #   The Region where the edge is located.
    #
    # @option params [required, String] :transport_attachment_id
    #   The ID of the attachment between the two connections.
    #
    # @option params [String] :routing_policy_label
    #   The routing policy label to apply to the Connect attachment for
    #   traffic routing decisions.
    #
    # @option params [String] :nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the Connect
    #   attachment. NAT is supported only on Connect attachments that use the
    #   GRE tunnel protocol. Tunnel-less Connect attachments aren't
    #   supported. To enable NAT gateway support, you must also specify at
    #   least one NAT rule. If you don't specify a value, NAT gateway support
    #   is disabled. Only the core network owner can configure NAT on an
    #   attachment.
    #
    # @option params [Array<Types::NatRuleRequest>] :nat_gateway_rules
    #   The NAT rules for the Connect attachment, up to 50 rules.
    #
    # @option params [required, Types::ConnectAttachmentOptions] :options
    #   Options for creating an attachment.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The list of key-value tags associated with the request.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateConnectAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateConnectAttachmentResponse#connect_attachment #connect_attachment} => Types::ConnectAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_connect_attachment({
    #     core_network_id: "CoreNetworkId", # required
    #     edge_location: "ExternalRegionCode", # required
    #     transport_attachment_id: "AttachmentId", # required
    #     routing_policy_label: "ConstrainedString",
    #     nat_gateway_support: "ENABLE", # accepts ENABLE, DISABLE
    #     nat_gateway_rules: [
    #       {
    #         rule_number: 1, # required
    #         match_source_cidr: "IPAddress", # required
    #         nat_cidr: "IPAddress", # required
    #       },
    #     ],
    #     options: { # required
    #       protocol: "GRE", # accepts GRE, NO_ENCAP
    #     },
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_attachment.attachment.core_network_id #=> String
    #   resp.connect_attachment.attachment.core_network_arn #=> String
    #   resp.connect_attachment.attachment.attachment_id #=> String
    #   resp.connect_attachment.attachment.owner_account_id #=> String
    #   resp.connect_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.connect_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.connect_attachment.attachment.edge_location #=> String
    #   resp.connect_attachment.attachment.edge_locations #=> Array
    #   resp.connect_attachment.attachment.edge_locations[0] #=> String
    #   resp.connect_attachment.attachment.resource_arn #=> String
    #   resp.connect_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.connect_attachment.attachment.segment_name #=> String
    #   resp.connect_attachment.attachment.network_function_group_name #=> String
    #   resp.connect_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.connect_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.connect_attachment.attachment.tags #=> Array
    #   resp.connect_attachment.attachment.tags[0].key #=> String
    #   resp.connect_attachment.attachment.tags[0].value #=> String
    #   resp.connect_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.connect_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.connect_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.connect_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.connect_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.connect_attachment.attachment.created_at #=> Time
    #   resp.connect_attachment.attachment.updated_at #=> Time
    #   resp.connect_attachment.attachment.last_modification_errors #=> Array
    #   resp.connect_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.connect_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.connect_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.connect_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.connect_attachment.transport_attachment_id #=> String
    #   resp.connect_attachment.options.protocol #=> String, one of "GRE", "NO_ENCAP"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectAttachment AWS API Documentation
    #
    # @overload create_connect_attachment(params = {})
    # @param [Hash] params ({})
    def create_connect_attachment(params = {}, options = {})
      req = build_request(:create_connect_attachment, params)
      req.send_request(options)
    end

    # Creates a core network Connect peer for a specified core network
    # connect attachment between a core network and an appliance. The peer
    # address and transit gateway address must be the same IP address family
    # (IPv4 or IPv6).
    #
    # @option params [required, String] :connect_attachment_id
    #   The ID of the connection attachment.
    #
    # @option params [String] :core_network_address
    #   A Connect peer core network address. This only applies only when the
    #   protocol is `GRE`.
    #
    # @option params [required, String] :peer_address
    #   The Connect peer address.
    #
    # @option params [Types::BgpOptions] :bgp_options
    #   The Connect peer BGP options. This only applies only when the protocol
    #   is `GRE`.
    #
    # @option params [Array<String>] :inside_cidr_blocks
    #   The inside IP addresses used for BGP peering.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags associated with the peer request.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :subnet_arn
    #   The subnet ARN for the Connect peer. This only applies only when the
    #   protocol is NO\_ENCAP.
    #
    # @return [Types::CreateConnectPeerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateConnectPeerResponse#connect_peer #connect_peer} => Types::ConnectPeer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_connect_peer({
    #     connect_attachment_id: "AttachmentId", # required
    #     core_network_address: "IPAddress",
    #     peer_address: "IPAddress", # required
    #     bgp_options: {
    #       peer_asn: 1,
    #     },
    #     inside_cidr_blocks: ["ConstrainedString"],
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #     subnet_arn: "SubnetArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_peer.core_network_id #=> String
    #   resp.connect_peer.connect_attachment_id #=> String
    #   resp.connect_peer.connect_peer_id #=> String
    #   resp.connect_peer.edge_location #=> String
    #   resp.connect_peer.state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.connect_peer.created_at #=> Time
    #   resp.connect_peer.configuration.core_network_address #=> String
    #   resp.connect_peer.configuration.peer_address #=> String
    #   resp.connect_peer.configuration.inside_cidr_blocks #=> Array
    #   resp.connect_peer.configuration.inside_cidr_blocks[0] #=> String
    #   resp.connect_peer.configuration.protocol #=> String, one of "GRE", "NO_ENCAP"
    #   resp.connect_peer.configuration.bgp_configurations #=> Array
    #   resp.connect_peer.configuration.bgp_configurations[0].core_network_asn #=> Integer
    #   resp.connect_peer.configuration.bgp_configurations[0].peer_asn #=> Integer
    #   resp.connect_peer.configuration.bgp_configurations[0].core_network_address #=> String
    #   resp.connect_peer.configuration.bgp_configurations[0].peer_address #=> String
    #   resp.connect_peer.tags #=> Array
    #   resp.connect_peer.tags[0].key #=> String
    #   resp.connect_peer.tags[0].value #=> String
    #   resp.connect_peer.subnet_arn #=> String
    #   resp.connect_peer.last_modification_errors #=> Array
    #   resp.connect_peer.last_modification_errors[0].code #=> String, one of "EDGE_LOCATION_NO_FREE_IPS", "EDGE_LOCATION_PEER_DUPLICATE", "SUBNET_NOT_FOUND", "IP_OUTSIDE_SUBNET_CIDR_RANGE", "INVALID_INSIDE_CIDR_BLOCK", "NO_ASSOCIATED_CIDR_BLOCK", "CREATION_FAILED", "DELETION_FAILED"
    #   resp.connect_peer.last_modification_errors[0].message #=> String
    #   resp.connect_peer.last_modification_errors[0].resource_arn #=> String
    #   resp.connect_peer.last_modification_errors[0].request_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectPeer AWS API Documentation
    #
    # @overload create_connect_peer(params = {})
    # @param [Hash] params ({})
    def create_connect_peer(params = {}, options = {})
      req = build_request(:create_connect_peer, params)
      req.send_request(options)
    end

    # Creates a connection between two devices. The devices can be a
    # physical or virtual appliance that connects to a third-party appliance
    # in a VPC, or a physical appliance that connects to another physical
    # appliance in an on-premises network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :device_id
    #   The ID of the first device in the connection.
    #
    # @option params [required, String] :connected_device_id
    #   The ID of the second device in the connection.
    #
    # @option params [String] :link_id
    #   The ID of the link for the first device.
    #
    # @option params [String] :connected_link_id
    #   The ID of the link for the second device.
    #
    # @option params [String] :description
    #   A description of the connection.
    #
    #   Length Constraints: Maximum length of 256 characters.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the resource during creation.
    #
    # @return [Types::CreateConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateConnectionResponse#connection #connection} => Types::Connection
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_connection({
    #     global_network_id: "GlobalNetworkId", # required
    #     device_id: "DeviceId", # required
    #     connected_device_id: "DeviceId", # required
    #     link_id: "LinkId",
    #     connected_link_id: "LinkId",
    #     description: "ConstrainedString",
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
    #   resp.connection.connection_id #=> String
    #   resp.connection.connection_arn #=> String
    #   resp.connection.global_network_id #=> String
    #   resp.connection.device_id #=> String
    #   resp.connection.connected_device_id #=> String
    #   resp.connection.link_id #=> String
    #   resp.connection.connected_link_id #=> String
    #   resp.connection.description #=> String
    #   resp.connection.created_at #=> Time
    #   resp.connection.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.connection.tags #=> Array
    #   resp.connection.tags[0].key #=> String
    #   resp.connection.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnection AWS API Documentation
    #
    # @overload create_connection(params = {})
    # @param [Hash] params ({})
    def create_connection(params = {}, options = {})
      req = build_request(:create_connection, params)
      req.send_request(options)
    end

    # Creates a context store in a global network. A context store maintains
    # context entries, such as security groups, subnets, and attachments,
    # for the resources connected to the transit gateways that you associate
    # with it.
    #
    # The context store is in the `PENDING` state when it's created, and
    # changes to `AVAILABLE` when it's ready to use.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network to create the context store in.
    #
    # @option params [String] :description
    #   A description of the context store.
    #
    #   Constraints: Maximum length of 256 characters. Only printable ASCII
    #   characters are allowed.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the context store during creation.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateContextStoreResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateContextStoreResponse#context_store #context_store} => Types::ContextStore
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_context_store({
    #     global_network_id: "GlobalNetworkId", # required
    #     description: "ConstrainedString",
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store.global_network_id #=> String
    #   resp.context_store.context_store_id #=> String
    #   resp.context_store.context_store_arn #=> String
    #   resp.context_store.description #=> String
    #   resp.context_store.created_at #=> Time
    #   resp.context_store.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED"
    #   resp.context_store.tags #=> Array
    #   resp.context_store.tags[0].key #=> String
    #   resp.context_store.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateContextStore AWS API Documentation
    #
    # @overload create_context_store(params = {})
    # @param [Hash] params ({})
    def create_context_store(params = {}, options = {})
      req = build_request(:create_context_store, params)
      req.send_request(options)
    end

    # Creates a core network as part of your global network, and optionally,
    # with a core network policy.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network that a core network will be a part of.
    #
    # @option params [String] :description
    #   The description of a core network.
    #
    # @option params [Array<Types::Tag>] :tags
    #   Key-value tags associated with a core network request.
    #
    # @option params [String] :policy_document
    #   The policy document for creating a core network.
    #
    # @option params [String] :client_token
    #   The client token associated with a core network request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateCoreNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCoreNetworkResponse#core_network #core_network} => Types::CoreNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_core_network({
    #     global_network_id: "GlobalNetworkId", # required
    #     description: "ConstrainedString",
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     policy_document: "CoreNetworkPolicyDocument",
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network.global_network_id #=> String
    #   resp.core_network.core_network_id #=> String
    #   resp.core_network.core_network_arn #=> String
    #   resp.core_network.description #=> String
    #   resp.core_network.created_at #=> Time
    #   resp.core_network.state #=> String, one of "CREATING", "UPDATING", "AVAILABLE", "DELETING"
    #   resp.core_network.segments #=> Array
    #   resp.core_network.segments[0].name #=> String
    #   resp.core_network.segments[0].edge_locations #=> Array
    #   resp.core_network.segments[0].edge_locations[0] #=> String
    #   resp.core_network.segments[0].shared_segments #=> Array
    #   resp.core_network.segments[0].shared_segments[0] #=> String
    #   resp.core_network.network_function_groups #=> Array
    #   resp.core_network.network_function_groups[0].name #=> String
    #   resp.core_network.network_function_groups[0].edge_locations #=> Array
    #   resp.core_network.network_function_groups[0].edge_locations[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_via #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_via[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_to #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_to[0] #=> String
    #   resp.core_network.edges #=> Array
    #   resp.core_network.edges[0].edge_location #=> String
    #   resp.core_network.edges[0].asn #=> Integer
    #   resp.core_network.edges[0].inside_cidr_blocks #=> Array
    #   resp.core_network.edges[0].inside_cidr_blocks[0] #=> String
    #   resp.core_network.tags #=> Array
    #   resp.core_network.tags[0].key #=> String
    #   resp.core_network.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateCoreNetwork AWS API Documentation
    #
    # @overload create_core_network(params = {})
    # @param [Hash] params ({})
    def create_core_network(params = {}, options = {})
      req = build_request(:create_core_network, params)
      req.send_request(options)
    end

    # Creates an association between a core network and a prefix list for
    # routing control.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network to associate with the prefix list.
    #
    # @option params [required, String] :prefix_list_arn
    #   The ARN of the prefix list to associate with the core network.
    #
    # @option params [required, String] :prefix_list_alias
    #   An optional alias for the prefix list association.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateCoreNetworkPrefixListAssociationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateCoreNetworkPrefixListAssociationResponse#core_network_id #core_network_id} => String
    #   * {Types::CreateCoreNetworkPrefixListAssociationResponse#prefix_list_arn #prefix_list_arn} => String
    #   * {Types::CreateCoreNetworkPrefixListAssociationResponse#prefix_list_alias #prefix_list_alias} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_core_network_prefix_list_association({
    #     core_network_id: "CoreNetworkId", # required
    #     prefix_list_arn: "PrefixListArn", # required
    #     prefix_list_alias: "ConstrainedString", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_id #=> String
    #   resp.prefix_list_arn #=> String
    #   resp.prefix_list_alias #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateCoreNetworkPrefixListAssociation AWS API Documentation
    #
    # @overload create_core_network_prefix_list_association(params = {})
    # @param [Hash] params ({})
    def create_core_network_prefix_list_association(params = {}, options = {})
      req = build_request(:create_core_network_prefix_list_association, params)
      req.send_request(options)
    end

    # Creates a new device in a global network. If you specify both a site
    # ID and a location, the location of the site is used for visualization
    # in the Network Manager console.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Types::AWSLocation] :aws_location
    #   The Amazon Web Services location of the device, if applicable. For an
    #   on-premises device, you can omit this parameter.
    #
    # @option params [String] :description
    #   A description of the device.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @option params [String] :type
    #   The type of the device.
    #
    # @option params [String] :vendor
    #   The vendor of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @option params [String] :model
    #   The model of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @option params [String] :serial_number
    #   The serial number of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @option params [Types::Location] :location
    #   The location of the device.
    #
    # @option params [String] :site_id
    #   The ID of the site.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the resource during creation.
    #
    # @return [Types::CreateDeviceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateDeviceResponse#device #device} => Types::Device
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_device({
    #     global_network_id: "GlobalNetworkId", # required
    #     aws_location: {
    #       zone: "ConstrainedString",
    #       subnet_arn: "SubnetArn",
    #     },
    #     description: "ConstrainedString",
    #     type: "ConstrainedString",
    #     vendor: "ConstrainedString",
    #     model: "ConstrainedString",
    #     serial_number: "ConstrainedString",
    #     location: {
    #       address: "ConstrainedString",
    #       latitude: "ConstrainedString",
    #       longitude: "ConstrainedString",
    #     },
    #     site_id: "SiteId",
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
    #   resp.device.device_id #=> String
    #   resp.device.device_arn #=> String
    #   resp.device.global_network_id #=> String
    #   resp.device.aws_location.zone #=> String
    #   resp.device.aws_location.subnet_arn #=> String
    #   resp.device.description #=> String
    #   resp.device.type #=> String
    #   resp.device.vendor #=> String
    #   resp.device.model #=> String
    #   resp.device.serial_number #=> String
    #   resp.device.location.address #=> String
    #   resp.device.location.latitude #=> String
    #   resp.device.location.longitude #=> String
    #   resp.device.site_id #=> String
    #   resp.device.created_at #=> Time
    #   resp.device.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.device.tags #=> Array
    #   resp.device.tags[0].key #=> String
    #   resp.device.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateDevice AWS API Documentation
    #
    # @overload create_device(params = {})
    # @param [Hash] params ({})
    def create_device(params = {}, options = {})
      req = build_request(:create_device, params)
      req.send_request(options)
    end

    # Creates an Amazon Web Services Direct Connect gateway attachment
    #
    # @option params [required, String] :core_network_id
    #   The ID of the Cloud WAN core network that the Direct Connect gateway
    #   attachment should be attached to.
    #
    # @option params [required, String] :direct_connect_gateway_arn
    #   The ARN of the Direct Connect gateway attachment.
    #
    # @option params [String] :routing_policy_label
    #   The routing policy label to apply to the Direct Connect Gateway
    #   attachment for traffic routing decisions.
    #
    # @option params [required, Array<String>] :edge_locations
    #   One or more core network edge locations that the Direct Connect
    #   gateway attachment is associated with.
    #
    # @option params [String] :nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the Direct Connect
    #   gateway attachment. To enable NAT gateway support, you must also
    #   specify at least one NAT rule. If you don't specify a value, NAT
    #   gateway support is disabled. Only the core network owner can configure
    #   NAT on an attachment.
    #
    # @option params [Boolean] :nat_system_route_support
    #   Specifies whether the core network installs system routes for the NAT
    #   CIDR blocks of the attachment's NAT rules. System routes have a route
    #   type of `SYSTEM`. NAT is applied to traffic whether or not this option
    #   is enabled. The default is `true`.
    #
    # @option params [Array<Types::NatRuleRequest>] :nat_gateway_rules
    #   The NAT rules for the Direct Connect gateway attachment, up to 50
    #   rules.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The key value tags to apply to the Direct Connect gateway attachment
    #   during creation.
    #
    # @option params [String] :client_token
    #   client token
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateDirectConnectGatewayAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateDirectConnectGatewayAttachmentResponse#direct_connect_gateway_attachment #direct_connect_gateway_attachment} => Types::DirectConnectGatewayAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_direct_connect_gateway_attachment({
    #     core_network_id: "CoreNetworkId", # required
    #     direct_connect_gateway_arn: "DirectConnectGatewayArn", # required
    #     routing_policy_label: "ConstrainedString",
    #     edge_locations: ["ExternalRegionCode"], # required
    #     nat_gateway_support: "ENABLE", # accepts ENABLE, DISABLE
    #     nat_system_route_support: false,
    #     nat_gateway_rules: [
    #       {
    #         rule_number: 1, # required
    #         match_source_cidr: "IPAddress", # required
    #         nat_cidr: "IPAddress", # required
    #       },
    #     ],
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.direct_connect_gateway_attachment.attachment.core_network_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.core_network_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.owner_account_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.direct_connect_gateway_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.direct_connect_gateway_attachment.attachment.edge_location #=> String
    #   resp.direct_connect_gateway_attachment.attachment.edge_locations #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.edge_locations[0] #=> String
    #   resp.direct_connect_gateway_attachment.attachment.resource_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.segment_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.network_function_group_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.direct_connect_gateway_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.direct_connect_gateway_attachment.attachment.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.created_at #=> Time
    #   resp.direct_connect_gateway_attachment.attachment.updated_at #=> Time
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.direct_connect_gateway_attachment.direct_connect_gateway_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateDirectConnectGatewayAttachment AWS API Documentation
    #
    # @overload create_direct_connect_gateway_attachment(params = {})
    # @param [Hash] params ({})
    def create_direct_connect_gateway_attachment(params = {}, options = {})
      req = build_request(:create_direct_connect_gateway_attachment, params)
      req.send_request(options)
    end

    # Creates a new, empty global network.
    #
    # @option params [String] :description
    #   A description of the global network.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the resource during creation.
    #
    # @return [Types::CreateGlobalNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateGlobalNetworkResponse#global_network #global_network} => Types::GlobalNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_global_network({
    #     description: "ConstrainedString",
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
    #   resp.global_network.global_network_id #=> String
    #   resp.global_network.global_network_arn #=> String
    #   resp.global_network.description #=> String
    #   resp.global_network.created_at #=> Time
    #   resp.global_network.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.global_network.tags #=> Array
    #   resp.global_network.tags[0].key #=> String
    #   resp.global_network.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateGlobalNetwork AWS API Documentation
    #
    # @overload create_global_network(params = {})
    # @param [Hash] params ({})
    def create_global_network(params = {}, options = {})
      req = build_request(:create_global_network, params)
      req.send_request(options)
    end

    # Creates a new link for a specified site.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [String] :description
    #   A description of the link.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @option params [String] :type
    #   The type of the link.
    #
    #   Constraints: Maximum length of 128 characters. Cannot include the
    #   following characters: \| \\ ^
    #
    # @option params [required, Types::Bandwidth] :bandwidth
    #   The upload speed and download speed in Mbps.
    #
    # @option params [String] :provider
    #   The provider of the link.
    #
    #   Constraints: Maximum length of 128 characters. Cannot include the
    #   following characters: \| \\ ^
    #
    # @option params [required, String] :site_id
    #   The ID of the site.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the resource during creation.
    #
    # @return [Types::CreateLinkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateLinkResponse#link #link} => Types::Link
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_link({
    #     global_network_id: "GlobalNetworkId", # required
    #     description: "ConstrainedString",
    #     type: "ConstrainedString",
    #     bandwidth: { # required
    #       upload_speed: 1,
    #       download_speed: 1,
    #     },
    #     provider: "ConstrainedString",
    #     site_id: "SiteId", # required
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
    #   resp.link.link_id #=> String
    #   resp.link.link_arn #=> String
    #   resp.link.global_network_id #=> String
    #   resp.link.site_id #=> String
    #   resp.link.description #=> String
    #   resp.link.type #=> String
    #   resp.link.bandwidth.upload_speed #=> Integer
    #   resp.link.bandwidth.download_speed #=> Integer
    #   resp.link.provider #=> String
    #   resp.link.created_at #=> Time
    #   resp.link.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.link.tags #=> Array
    #   resp.link.tags[0].key #=> String
    #   resp.link.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateLink AWS API Documentation
    #
    # @overload create_link(params = {})
    # @param [Hash] params ({})
    def create_link(params = {}, options = {})
      req = build_request(:create_link, params)
      req.send_request(options)
    end

    # Creates a network scope for AWS Ops Agent for networking. A network
    # scope defines the AWS accounts and Regions that AWS Ops Agent for
    # networking analyzes.
    #
    # The network scope starts in the `PENDING` state and moves to
    # `AVAILABLE` when it's ready, or to `FAILED` if a prerequisite is
    # missing. To associate accounts with it, call
    # `AssociateNetworkScopePrincipal`.
    #
    # @option params [required, String] :name
    #   The name of the network scope. The name can be up to 128 characters
    #   long and can contain letters, numbers, and spaces, as well as the
    #   following characters: . \_ : / + = @ -
    #
    # @option params [required, String] :access_mode
    #   How the network scope admits principals. Each principal must be the ID
    #   of an AWS account that has the AWS Network Manager service-linked
    #   role. With `ACCOUNTS`, the account can be any AWS account. With
    #   `ORGANIZATIONS`, the account that owns the network scope must be the
    #   management account or a delegated administrator for AWS Network
    #   Manager in its organization, and each principal must be an active
    #   member account of that organization. A delegated administrator can't
    #   add the management account. You choose the access mode when you create
    #   the network scope, and you can't change it.
    #
    # @option params [required, Array<String>] :network_scope_regions
    #   The AWS Regions that the network scope covers. Each Region must be one
    #   where AWS Ops Agent for networking is available and can appear only
    #   once.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the resource during creation.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry within 8 hours with the same
    #   client token and the same parameters, the operation returns the
    #   network scope that the first request created. If that network scope no
    #   longer exists, the operation returns `ConflictException`, and you need
    #   a new client token. If you reuse a client token with different
    #   parameters, the operation returns `ValidationException`. If you don't
    #   specify a client token, the AWS SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateNetworkScopeResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateNetworkScopeResponse#network_scope #network_scope} => Types::NetworkScope
    #
    #
    # @example Example: Example – Creating a network scope
    #
    #   resp = client.create_network_scope({
    #     access_mode: "ACCOUNTS", 
    #     client_token: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     name: "production-network", 
    #     network_scope_regions: [
    #       "us-east-1", 
    #       "us-west-2", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scope: {
    #       access_mode: "ACCOUNTS", 
    #       created_at: Time.parse("2026-12-02T17:00:00Z"), 
    #       name: "production-network", 
    #       network_scope_arn: "arn:aws:networkmanager:us-east-1:111122223333:network-scope/network-scope-0123456789abcdef0", 
    #       network_scope_id: "network-scope-0123456789abcdef0", 
    #       network_scope_regions: [
    #         "us-east-1", 
    #         "us-west-2", 
    #       ], 
    #       state: "PENDING", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_network_scope({
    #     name: "ResourceName", # required
    #     access_mode: "ACCOUNTS", # required, accepts ACCOUNTS, ORGANIZATIONS
    #     network_scope_regions: ["ExternalRegionCode"], # required
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scope.network_scope_id #=> String
    #   resp.network_scope.network_scope_arn #=> String
    #   resp.network_scope.name #=> String
    #   resp.network_scope.access_mode #=> String, one of "ACCOUNTS", "ORGANIZATIONS"
    #   resp.network_scope.network_scope_regions #=> Array
    #   resp.network_scope.network_scope_regions[0] #=> String
    #   resp.network_scope.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED", "FAILED"
    #   resp.network_scope.state_reason.code #=> String, one of "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NETWORK_SECURITY_ANALYSIS_SERVICE_ACCESS_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_TYPE_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "PRINCIPALS_NOT_FULLY_COVERED"
    #   resp.network_scope.state_reason.message #=> String
    #   resp.network_scope.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateNetworkScope AWS API Documentation
    #
    # @overload create_network_scope(params = {})
    # @param [Hash] params ({})
    def create_network_scope(params = {}, options = {})
      req = build_request(:create_network_scope, params)
      req.send_request(options)
    end

    # Creates a new site in a global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [String] :description
    #   A description of your site.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @option params [Types::Location] :location
    #   The site location. This information is used for visualization in the
    #   Network Manager console. If you specify the address, the latitude and
    #   longitude are automatically calculated.
    #
    #   * `Address`: The physical address of the site.
    #
    #   * `Latitude`: The latitude of the site.
    #
    #   * `Longitude`: The longitude of the site.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the resource during creation.
    #
    # @return [Types::CreateSiteResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSiteResponse#site #site} => Types::Site
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_site({
    #     global_network_id: "GlobalNetworkId", # required
    #     description: "ConstrainedString",
    #     location: {
    #       address: "ConstrainedString",
    #       latitude: "ConstrainedString",
    #       longitude: "ConstrainedString",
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
    #   resp.site.site_id #=> String
    #   resp.site.site_arn #=> String
    #   resp.site.global_network_id #=> String
    #   resp.site.description #=> String
    #   resp.site.location.address #=> String
    #   resp.site.location.latitude #=> String
    #   resp.site.location.longitude #=> String
    #   resp.site.created_at #=> Time
    #   resp.site.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.site.tags #=> Array
    #   resp.site.tags[0].key #=> String
    #   resp.site.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSite AWS API Documentation
    #
    # @overload create_site(params = {})
    # @param [Hash] params ({})
    def create_site(params = {}, options = {})
      req = build_request(:create_site, params)
      req.send_request(options)
    end

    # Creates an Amazon Web Services site-to-site VPN attachment on an edge
    # location of a core network.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network where you're creating a site-to-site VPN
    #   attachment.
    #
    # @option params [required, String] :vpn_connection_arn
    #   The ARN identifying the VPN attachment.
    #
    # @option params [String] :routing_policy_label
    #   The routing policy label to apply to the Site-to-Site VPN attachment
    #   for traffic routing decisions.
    #
    # @option params [String] :nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the Site-to-Site
    #   VPN attachment. To enable NAT gateway support, you must also specify
    #   at least one NAT rule. If you don't specify a value, NAT gateway
    #   support is disabled. Only the core network owner can configure NAT on
    #   an attachment.
    #
    # @option params [Boolean] :nat_system_route_support
    #   Specifies whether the core network installs system routes for the NAT
    #   CIDR blocks of the attachment's NAT rules. System routes have a route
    #   type of `SYSTEM`. NAT is applied to traffic whether or not this option
    #   is enabled. The default is `true` for VPN connections that use BGP and
    #   `false` for VPN connections that use static routing. If the VPN
    #   connection uses static routing, you must specify `false` or omit this
    #   parameter.
    #
    # @option params [Array<Types::NatRuleRequest>] :nat_gateway_rules
    #   The NAT rules for the Site-to-Site VPN attachment, up to 50 rules.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags associated with the request.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateSiteToSiteVpnAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSiteToSiteVpnAttachmentResponse#site_to_site_vpn_attachment #site_to_site_vpn_attachment} => Types::SiteToSiteVpnAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_site_to_site_vpn_attachment({
    #     core_network_id: "CoreNetworkId", # required
    #     vpn_connection_arn: "VpnConnectionArn", # required
    #     routing_policy_label: "ConstrainedString",
    #     nat_gateway_support: "ENABLE", # accepts ENABLE, DISABLE
    #     nat_system_route_support: false,
    #     nat_gateway_rules: [
    #       {
    #         rule_number: 1, # required
    #         match_source_cidr: "IPAddress", # required
    #         nat_cidr: "IPAddress", # required
    #       },
    #     ],
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.site_to_site_vpn_attachment.attachment.core_network_id #=> String
    #   resp.site_to_site_vpn_attachment.attachment.core_network_arn #=> String
    #   resp.site_to_site_vpn_attachment.attachment.attachment_id #=> String
    #   resp.site_to_site_vpn_attachment.attachment.owner_account_id #=> String
    #   resp.site_to_site_vpn_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.site_to_site_vpn_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.site_to_site_vpn_attachment.attachment.edge_location #=> String
    #   resp.site_to_site_vpn_attachment.attachment.edge_locations #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.edge_locations[0] #=> String
    #   resp.site_to_site_vpn_attachment.attachment.resource_arn #=> String
    #   resp.site_to_site_vpn_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.site_to_site_vpn_attachment.attachment.segment_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.network_function_group_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.site_to_site_vpn_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.site_to_site_vpn_attachment.attachment.tags #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.tags[0].key #=> String
    #   resp.site_to_site_vpn_attachment.attachment.tags[0].value #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.created_at #=> Time
    #   resp.site_to_site_vpn_attachment.attachment.updated_at #=> Time
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.site_to_site_vpn_attachment.vpn_connection_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSiteToSiteVpnAttachment AWS API Documentation
    #
    # @overload create_site_to_site_vpn_attachment(params = {})
    # @param [Hash] params ({})
    def create_site_to_site_vpn_attachment(params = {}, options = {})
      req = build_request(:create_site_to_site_vpn_attachment, params)
      req.send_request(options)
    end

    # Creates an Amazon VPC SSE connect (SSE connect). An SSE connect sends
    # traffic from your Amazon Web Services Transit Gateway or Amazon Web
    # Services Cloud WAN network through a third-party Security Service Edge
    # (SSE) provider for inspection, policy enforcement, and internet
    # egress.
    #
    # You can create one SSE connect for each SSE provider in your account.
    # The SSE provider must be available in each Amazon Web Services Region
    # that you specify. To find these Regions, use ListSSERegions.
    #
    # @option params [String] :description
    #   A description of the SSE connect.
    #
    # @option params [required, Array<String>] :sse_regions
    #   The Regions where the SSE connect peers with the SSE provider. You
    #   must specify at least two Regions, and the SSE provider must be
    #   available in each Region.
    #
    # @option params [required, String] :sse_vendor
    #   The SSE provider to connect to. You can't change the SSE provider
    #   after you create the SSE connect.
    #
    # @option params [String] :sse_license_model
    #   How you subscribe to the SSE provider. Valid values:
    #
    #   * `BRING_YOUR_OWN_LICENSE` – You have an agreement directly with the
    #     SSE provider. This is the default.
    #
    #   * `AWS_MARKETPLACE` – You subscribed to the SSE provider through
    #     Amazon Web Services Marketplace.
    #
    # @option params [Boolean] :dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the SSE connect.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same client token, the operation returns the result of the
    #   original request instead of creating another resource.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateSseConnectResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSseConnectResponse#sse_connect #sse_connect} => Types::SseConnect
    #
    #
    # @example Example: To create an SSE connect
    #
    #   # The following example creates an SSE connect to an SSE provider in aa-example-1 and aa-example-2.
    #
    #   resp = client.create_sse_connect({
    #     description: "Branch internet egress", 
    #     sse_license_model: "BRING_YOUR_OWN_LICENSE", 
    #     sse_regions: [
    #       "aa-example-1", 
    #       "aa-example-2", 
    #     ], 
    #     sse_vendor: "PALO_ALTO", 
    #     tags: [
    #       {
    #         key: "Name", 
    #         value: "branch-egress", 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect: {
    #       description: "Branch internet egress", 
    #       partner_link_status: "PENDING", 
    #       sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #       sse_connect_id: "sse-connect-1234567890abcdef0", 
    #       sse_regions: [
    #         {
    #           region_name: "aa-example-1", 
    #         }, 
    #         {
    #           region_name: "aa-example-2", 
    #         }, 
    #       ], 
    #       sse_vendor: "PALO_ALTO", 
    #       state: "CREATING", 
    #       tags: [
    #         {
    #           key: "Name", 
    #           value: "branch-egress", 
    #         }, 
    #       ], 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_sse_connect({
    #     description: "ConstrainedString",
    #     sse_regions: ["ExternalRegionCode"], # required
    #     sse_vendor: "SseVendor", # required
    #     sse_license_model: "BRING_YOUR_OWN_LICENSE", # accepts BRING_YOUR_OWN_LICENSE, AWS_MARKETPLACE
    #     dry_run: false,
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect.sse_connect_id #=> String
    #   resp.sse_connect.sse_connect_arn #=> String
    #   resp.sse_connect.description #=> String
    #   resp.sse_connect.sse_regions #=> Array
    #   resp.sse_connect.sse_regions[0].region_name #=> String
    #   resp.sse_connect.sse_regions[0].peer_health_status #=> String, one of "HEALTHY", "UNHEALTHY"
    #   resp.sse_connect.attachment_regions #=> Array
    #   resp.sse_connect.attachment_regions[0].region_name #=> String
    #   resp.sse_connect.sse_vendor #=> String
    #   resp.sse_connect.state #=> String, one of "CREATING", "AVAILABLE", "UPDATING", "FAILED", "DELETING", "DELETED"
    #   resp.sse_connect.partner_link_status #=> String, one of "PENDING", "LINKED", "NOT_LINKED"
    #   resp.sse_connect.created_at #=> Time
    #   resp.sse_connect.updated_at #=> Time
    #   resp.sse_connect.tags #=> Array
    #   resp.sse_connect.tags[0].key #=> String
    #   resp.sse_connect.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnect AWS API Documentation
    #
    # @overload create_sse_connect(params = {})
    # @param [Hash] params ({})
    def create_sse_connect(params = {}, options = {})
      req = build_request(:create_sse_connect, params)
      req.send_request(options)
    end

    # Creates an attachment between an SSE connect and a Cloud WAN core
    # network. A core network uses a single attachment to an SSE connect for
    # all Regions, so you don't specify an edge location. The SSE connect
    # must be in the `AVAILABLE` state.
    #
    # The attachment propagates default routes (`0.0.0.0/0` and `::/0`)
    # toward your core network. To send traffic to the SSE provider, place
    # the attachment in a network function group and use a `send-to` segment
    # action in your core network policy.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network to attach to the SSE connect.
    #
    # @option params [required, String] :sse_connect_arn
    #   The ARN of the SSE connect.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the attachment.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same client token, the operation returns the result of the
    #   original request instead of creating another resource.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateSseConnectAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSseConnectAttachmentResponse#sse_connect_attachment #sse_connect_attachment} => Types::SseConnectAttachment
    #
    #
    # @example Example: To attach a core network to an SSE connect
    #
    #   # The following example creates an attachment between an SSE connect and a Cloud WAN core network.
    #
    #   resp = client.create_sse_connect_attachment({
    #     core_network_id: "core-network-1234567890abcdef0", 
    #     sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect_attachment: {
    #       attachment: {
    #         attachment_id: "attachment-1234567890abcdef0", 
    #         core_network_id: "core-network-1234567890abcdef0", 
    #         owner_account_id: "111122223333", 
    #         state: "CREATING", 
    #       }, 
    #       sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_sse_connect_attachment({
    #     core_network_id: "CoreNetworkId", # required
    #     sse_connect_arn: "SseConnectArn", # required
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect_attachment.attachment.core_network_id #=> String
    #   resp.sse_connect_attachment.attachment.core_network_arn #=> String
    #   resp.sse_connect_attachment.attachment.attachment_id #=> String
    #   resp.sse_connect_attachment.attachment.owner_account_id #=> String
    #   resp.sse_connect_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.sse_connect_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.sse_connect_attachment.attachment.edge_location #=> String
    #   resp.sse_connect_attachment.attachment.edge_locations #=> Array
    #   resp.sse_connect_attachment.attachment.edge_locations[0] #=> String
    #   resp.sse_connect_attachment.attachment.resource_arn #=> String
    #   resp.sse_connect_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.sse_connect_attachment.attachment.segment_name #=> String
    #   resp.sse_connect_attachment.attachment.network_function_group_name #=> String
    #   resp.sse_connect_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.sse_connect_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.sse_connect_attachment.attachment.tags #=> Array
    #   resp.sse_connect_attachment.attachment.tags[0].key #=> String
    #   resp.sse_connect_attachment.attachment.tags[0].value #=> String
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.sse_connect_attachment.attachment.created_at #=> Time
    #   resp.sse_connect_attachment.attachment.updated_at #=> Time
    #   resp.sse_connect_attachment.attachment.last_modification_errors #=> Array
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.sse_connect_attachment.sse_connect_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectAttachment AWS API Documentation
    #
    # @overload create_sse_connect_attachment(params = {})
    # @param [Hash] params ({})
    def create_sse_connect_attachment(params = {}, options = {})
      req = build_request(:create_sse_connect_attachment, params)
      req.send_request(options)
    end

    # Creates an attachment between an SSE connect and a transit gateway.
    # The attachment is in the Region of the transit gateway, which doesn't
    # need to be one of the Regions of the SSE connect. The SSE connect must
    # be in the `AVAILABLE` state.
    #
    # If another account owns the transit gateway, the attachment is in the
    # `PENDING_ATTACHMENT_ACCEPTANCE` state until the transit gateway owner
    # accepts it. You can't change the transit gateway of an attachment.
    #
    # @option params [required, String] :sse_connect_id
    #   The ID of the SSE connect.
    #
    # @option params [required, String] :transit_gateway_arn
    #   The ARN of the transit gateway to attach.
    #
    # @option params [Boolean] :dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to apply to the attachment.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same client token, the operation returns the result of the
    #   original request instead of creating another resource.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateSseConnectTransitGatewayAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateSseConnectTransitGatewayAttachmentResponse#sse_connect_transit_gateway_attachment #sse_connect_transit_gateway_attachment} => Types::SseConnectTransitGatewayAttachment
    #
    #
    # @example Example: To attach a transit gateway to an SSE connect
    #
    #   # The following example creates an attachment between an SSE connect and a transit gateway in aa-example-1.
    #
    #   resp = client.create_sse_connect_transit_gateway_attachment({
    #     sse_connect_id: "sse-connect-1234567890abcdef0", 
    #     transit_gateway_arn: "arn:aws:ec2:aa-example-1:111122223333:transit-gateway/tgw-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect_transit_gateway_attachment: {
    #       owner_account_id: "111122223333", 
    #       sse_connect_id: "sse-connect-1234567890abcdef0", 
    #       sse_connect_transit_gateway_attachment_arn: "arn:aws:networkmanager::111122223333:sse-connect-tgw-attachment/sse-connect-tgw-attach-1234567890abcdef0", 
    #       sse_connect_transit_gateway_attachment_id: "sse-connect-tgw-attach-1234567890abcdef0", 
    #       state: "CREATING", 
    #       transit_gateway_arn: "arn:aws:ec2:aa-example-1:111122223333:transit-gateway/tgw-1234567890abcdef0", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_sse_connect_transit_gateway_attachment({
    #     sse_connect_id: "SseConnectId", # required
    #     transit_gateway_arn: "TransitGatewayArn", # required
    #     dry_run: false,
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_transit_gateway_attachment_arn #=> String
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.owner_account_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.transit_gateway_arn #=> String
    #   resp.sse_connect_transit_gateway_attachment.transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.state #=> String, one of "CREATING", "PENDING_ATTACHMENT_ACCEPTANCE", "AVAILABLE", "UPDATING", "FAILED", "REJECTED", "DELETING", "DELETED"
    #   resp.sse_connect_transit_gateway_attachment.state_reason.code #=> String, one of "TRANSIT_GATEWAY_OWNER_REJECTED"
    #   resp.sse_connect_transit_gateway_attachment.state_reason.message #=> String
    #   resp.sse_connect_transit_gateway_attachment.created_at #=> Time
    #   resp.sse_connect_transit_gateway_attachment.updated_at #=> Time
    #   resp.sse_connect_transit_gateway_attachment.tags #=> Array
    #   resp.sse_connect_transit_gateway_attachment.tags[0].key #=> String
    #   resp.sse_connect_transit_gateway_attachment.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectTransitGatewayAttachment AWS API Documentation
    #
    # @overload create_sse_connect_transit_gateway_attachment(params = {})
    # @param [Hash] params ({})
    def create_sse_connect_transit_gateway_attachment(params = {}, options = {})
      req = build_request(:create_sse_connect_transit_gateway_attachment, params)
      req.send_request(options)
    end

    # Creates a transit gateway peering connection.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [required, String] :transit_gateway_arn
    #   The ARN of the transit gateway for the peering request.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The list of key-value tags associated with the request.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateTransitGatewayPeeringResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTransitGatewayPeeringResponse#transit_gateway_peering #transit_gateway_peering} => Types::TransitGatewayPeering
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_transit_gateway_peering({
    #     core_network_id: "CoreNetworkId", # required
    #     transit_gateway_arn: "TransitGatewayArn", # required
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_peering.peering.core_network_id #=> String
    #   resp.transit_gateway_peering.peering.core_network_arn #=> String
    #   resp.transit_gateway_peering.peering.peering_id #=> String
    #   resp.transit_gateway_peering.peering.owner_account_id #=> String
    #   resp.transit_gateway_peering.peering.peering_type #=> String, one of "TRANSIT_GATEWAY"
    #   resp.transit_gateway_peering.peering.state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.transit_gateway_peering.peering.edge_location #=> String
    #   resp.transit_gateway_peering.peering.resource_arn #=> String
    #   resp.transit_gateway_peering.peering.tags #=> Array
    #   resp.transit_gateway_peering.peering.tags[0].key #=> String
    #   resp.transit_gateway_peering.peering.tags[0].value #=> String
    #   resp.transit_gateway_peering.peering.created_at #=> Time
    #   resp.transit_gateway_peering.peering.last_modification_errors #=> Array
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].code #=> String, one of "TRANSIT_GATEWAY_NOT_FOUND", "TRANSIT_GATEWAY_PEERS_LIMIT_EXCEEDED", "MISSING_PERMISSIONS", "INTERNAL_ERROR", "EDGE_LOCATION_PEER_DUPLICATE", "INVALID_TRANSIT_GATEWAY_STATE", "TRANSIT_GATEWAY_ENCRYPTION_NOT_SUPPORTED", "CREATION_FAILED", "DELETION_FAILED"
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].message #=> String
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].resource_arn #=> String
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].request_id #=> String
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].missing_permissions_context.missing_permission #=> String
    #   resp.transit_gateway_peering.transit_gateway_arn #=> String
    #   resp.transit_gateway_peering.transit_gateway_peering_attachment_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateTransitGatewayPeering AWS API Documentation
    #
    # @overload create_transit_gateway_peering(params = {})
    # @param [Hash] params ({})
    def create_transit_gateway_peering(params = {}, options = {})
      req = build_request(:create_transit_gateway_peering, params)
      req.send_request(options)
    end

    # Creates a transit gateway route table attachment.
    #
    # @option params [required, String] :peering_id
    #   The ID of the peer for the
    #
    # @option params [required, String] :transit_gateway_route_table_arn
    #   The ARN of the transit gateway route table for the attachment request.
    #   For example, `"TransitGatewayRouteTableArn":
    #   "arn:aws:ec2:us-west-2:123456789012:transit-gateway-route-table/tgw-rtb-9876543210123456"`.
    #
    # @option params [String] :routing_policy_label
    #   The routing policy label to apply to the Transit Gateway route table
    #   attachment for traffic routing decisions.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The list of key-value tags associated with the request.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateTransitGatewayRouteTableAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTransitGatewayRouteTableAttachmentResponse#transit_gateway_route_table_attachment #transit_gateway_route_table_attachment} => Types::TransitGatewayRouteTableAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_transit_gateway_route_table_attachment({
    #     peering_id: "PeeringId", # required
    #     transit_gateway_route_table_arn: "TransitGatewayRouteTableArn", # required
    #     routing_policy_label: "ConstrainedString",
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_route_table_attachment.attachment.core_network_id #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.core_network_arn #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.attachment_id #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.owner_account_id #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.transit_gateway_route_table_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.transit_gateway_route_table_attachment.attachment.edge_location #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.edge_locations #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.edge_locations[0] #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.resource_arn #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.transit_gateway_route_table_attachment.attachment.segment_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.network_function_group_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.transit_gateway_route_table_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.transit_gateway_route_table_attachment.attachment.tags #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.tags[0].key #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.tags[0].value #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.created_at #=> Time
    #   resp.transit_gateway_route_table_attachment.attachment.updated_at #=> Time
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.transit_gateway_route_table_attachment.peering_id #=> String
    #   resp.transit_gateway_route_table_attachment.transit_gateway_route_table_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateTransitGatewayRouteTableAttachment AWS API Documentation
    #
    # @overload create_transit_gateway_route_table_attachment(params = {})
    # @param [Hash] params ({})
    def create_transit_gateway_route_table_attachment(params = {}, options = {})
      req = build_request(:create_transit_gateway_route_table_attachment, params)
      req.send_request(options)
    end

    # Creates a VPC attachment on an edge location of a core network.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network for the VPC attachment.
    #
    # @option params [required, String] :vpc_arn
    #   The ARN of the VPC.
    #
    # @option params [required, Array<String>] :subnet_arns
    #   The subnet ARN of the VPC attachment.
    #
    # @option params [Types::VpcOptions] :options
    #   Options for the VPC attachment.
    #
    # @option params [String] :routing_policy_label
    #   The routing policy label to apply to the VPC attachment for traffic
    #   routing decisions.
    #
    # @option params [String] :nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the VPC attachment.
    #   To enable NAT gateway support, you must also specify at least one NAT
    #   rule. If you don't specify a value, NAT gateway support is disabled.
    #   Only the core network owner can configure NAT on an attachment.
    #
    # @option params [Array<Types::NatRuleRequest>] :nat_gateway_rules
    #   The NAT rules for the VPC attachment, up to 50 rules.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The key-value tags associated with the request.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateVpcAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateVpcAttachmentResponse#vpc_attachment #vpc_attachment} => Types::VpcAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_vpc_attachment({
    #     core_network_id: "CoreNetworkId", # required
    #     vpc_arn: "VpcArn", # required
    #     subnet_arns: ["SubnetArn"], # required
    #     options: {
    #       ipv_6_support: false,
    #       appliance_mode_support: false,
    #       dns_support: false,
    #       security_group_referencing_support: false,
    #     },
    #     routing_policy_label: "ConstrainedString",
    #     nat_gateway_support: "ENABLE", # accepts ENABLE, DISABLE
    #     nat_gateway_rules: [
    #       {
    #         rule_number: 1, # required
    #         match_source_cidr: "IPAddress", # required
    #         nat_cidr: "IPAddress", # required
    #       },
    #     ],
    #     tags: [
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.vpc_attachment.attachment.core_network_id #=> String
    #   resp.vpc_attachment.attachment.core_network_arn #=> String
    #   resp.vpc_attachment.attachment.attachment_id #=> String
    #   resp.vpc_attachment.attachment.owner_account_id #=> String
    #   resp.vpc_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.vpc_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.vpc_attachment.attachment.edge_location #=> String
    #   resp.vpc_attachment.attachment.edge_locations #=> Array
    #   resp.vpc_attachment.attachment.edge_locations[0] #=> String
    #   resp.vpc_attachment.attachment.resource_arn #=> String
    #   resp.vpc_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.segment_name #=> String
    #   resp.vpc_attachment.attachment.network_function_group_name #=> String
    #   resp.vpc_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.vpc_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.vpc_attachment.attachment.tags #=> Array
    #   resp.vpc_attachment.attachment.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.vpc_attachment.attachment.created_at #=> Time
    #   resp.vpc_attachment.attachment.updated_at #=> Time
    #   resp.vpc_attachment.attachment.last_modification_errors #=> Array
    #   resp.vpc_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.vpc_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.vpc_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.vpc_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.vpc_attachment.subnet_arns #=> Array
    #   resp.vpc_attachment.subnet_arns[0] #=> String
    #   resp.vpc_attachment.options.ipv_6_support #=> Boolean
    #   resp.vpc_attachment.options.appliance_mode_support #=> Boolean
    #   resp.vpc_attachment.options.dns_support #=> Boolean
    #   resp.vpc_attachment.options.security_group_referencing_support #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateVpcAttachment AWS API Documentation
    #
    # @overload create_vpc_attachment(params = {})
    # @param [Hash] params ({})
    def create_vpc_attachment(params = {}, options = {})
      req = build_request(:create_vpc_attachment, params)
      req.send_request(options)
    end

    # Deletes an attachment. Supports all attachment types.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment to delete.
    #
    # @return [Types::DeleteAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteAttachmentResponse#attachment #attachment} => Types::Attachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.attachment.core_network_id #=> String
    #   resp.attachment.core_network_arn #=> String
    #   resp.attachment.attachment_id #=> String
    #   resp.attachment.owner_account_id #=> String
    #   resp.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.attachment.edge_location #=> String
    #   resp.attachment.edge_locations #=> Array
    #   resp.attachment.edge_locations[0] #=> String
    #   resp.attachment.resource_arn #=> String
    #   resp.attachment.attachment_policy_rule_number #=> Integer
    #   resp.attachment.segment_name #=> String
    #   resp.attachment.network_function_group_name #=> String
    #   resp.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.attachment.nat_system_route_support #=> Boolean
    #   resp.attachment.tags #=> Array
    #   resp.attachment.tags[0].key #=> String
    #   resp.attachment.tags[0].value #=> String
    #   resp.attachment.proposed_segment_change.tags #=> Array
    #   resp.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.attachment.proposed_segment_change.segment_name #=> String
    #   resp.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.attachment.created_at #=> Time
    #   resp.attachment.updated_at #=> Time
    #   resp.attachment.last_modification_errors #=> Array
    #   resp.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.attachment.last_modification_errors[0].message #=> String
    #   resp.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.attachment.last_modification_errors[0].request_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteAttachment AWS API Documentation
    #
    # @overload delete_attachment(params = {})
    # @param [Hash] params ({})
    def delete_attachment(params = {}, options = {})
      req = build_request(:delete_attachment, params)
      req.send_request(options)
    end

    # Deletes a Connect peer.
    #
    # @option params [required, String] :connect_peer_id
    #   The ID of the deleted Connect peer.
    #
    # @return [Types::DeleteConnectPeerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteConnectPeerResponse#connect_peer #connect_peer} => Types::ConnectPeer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_connect_peer({
    #     connect_peer_id: "ConnectPeerId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_peer.core_network_id #=> String
    #   resp.connect_peer.connect_attachment_id #=> String
    #   resp.connect_peer.connect_peer_id #=> String
    #   resp.connect_peer.edge_location #=> String
    #   resp.connect_peer.state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.connect_peer.created_at #=> Time
    #   resp.connect_peer.configuration.core_network_address #=> String
    #   resp.connect_peer.configuration.peer_address #=> String
    #   resp.connect_peer.configuration.inside_cidr_blocks #=> Array
    #   resp.connect_peer.configuration.inside_cidr_blocks[0] #=> String
    #   resp.connect_peer.configuration.protocol #=> String, one of "GRE", "NO_ENCAP"
    #   resp.connect_peer.configuration.bgp_configurations #=> Array
    #   resp.connect_peer.configuration.bgp_configurations[0].core_network_asn #=> Integer
    #   resp.connect_peer.configuration.bgp_configurations[0].peer_asn #=> Integer
    #   resp.connect_peer.configuration.bgp_configurations[0].core_network_address #=> String
    #   resp.connect_peer.configuration.bgp_configurations[0].peer_address #=> String
    #   resp.connect_peer.tags #=> Array
    #   resp.connect_peer.tags[0].key #=> String
    #   resp.connect_peer.tags[0].value #=> String
    #   resp.connect_peer.subnet_arn #=> String
    #   resp.connect_peer.last_modification_errors #=> Array
    #   resp.connect_peer.last_modification_errors[0].code #=> String, one of "EDGE_LOCATION_NO_FREE_IPS", "EDGE_LOCATION_PEER_DUPLICATE", "SUBNET_NOT_FOUND", "IP_OUTSIDE_SUBNET_CIDR_RANGE", "INVALID_INSIDE_CIDR_BLOCK", "NO_ASSOCIATED_CIDR_BLOCK", "CREATION_FAILED", "DELETION_FAILED"
    #   resp.connect_peer.last_modification_errors[0].message #=> String
    #   resp.connect_peer.last_modification_errors[0].resource_arn #=> String
    #   resp.connect_peer.last_modification_errors[0].request_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteConnectPeer AWS API Documentation
    #
    # @overload delete_connect_peer(params = {})
    # @param [Hash] params ({})
    def delete_connect_peer(params = {}, options = {})
      req = build_request(:delete_connect_peer, params)
      req.send_request(options)
    end

    # Deletes the specified connection in your global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :connection_id
    #   The ID of the connection.
    #
    # @return [Types::DeleteConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteConnectionResponse#connection #connection} => Types::Connection
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_connection({
    #     global_network_id: "GlobalNetworkId", # required
    #     connection_id: "ConnectionId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connection.connection_id #=> String
    #   resp.connection.connection_arn #=> String
    #   resp.connection.global_network_id #=> String
    #   resp.connection.device_id #=> String
    #   resp.connection.connected_device_id #=> String
    #   resp.connection.link_id #=> String
    #   resp.connection.connected_link_id #=> String
    #   resp.connection.description #=> String
    #   resp.connection.created_at #=> Time
    #   resp.connection.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.connection.tags #=> Array
    #   resp.connection.tags[0].key #=> String
    #   resp.connection.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteConnection AWS API Documentation
    #
    # @overload delete_connection(params = {})
    # @param [Hash] params ({})
    def delete_connection(params = {}, options = {})
      req = build_request(:delete_connection, params)
      req.send_request(options)
    end

    # Deletes a context store. The context store must be in the `AVAILABLE`
    # state. You must disassociate all transit gateways from the context
    # store before you can delete it.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store to delete.
    #
    # @return [Types::DeleteContextStoreResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteContextStoreResponse#context_store #context_store} => Types::ContextStore
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_context_store({
    #     context_store_id: "ContextStoreId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store.global_network_id #=> String
    #   resp.context_store.context_store_id #=> String
    #   resp.context_store.context_store_arn #=> String
    #   resp.context_store.description #=> String
    #   resp.context_store.created_at #=> Time
    #   resp.context_store.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED"
    #   resp.context_store.tags #=> Array
    #   resp.context_store.tags[0].key #=> String
    #   resp.context_store.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteContextStore AWS API Documentation
    #
    # @overload delete_context_store(params = {})
    # @param [Hash] params ({})
    def delete_context_store(params = {}, options = {})
      req = build_request(:delete_context_store, params)
      req.send_request(options)
    end

    # Deletes a core network along with all core network policies. This can
    # only be done if there are no attachments on a core network.
    #
    # @option params [required, String] :core_network_id
    #   The network ID of the deleted core network.
    #
    # @return [Types::DeleteCoreNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteCoreNetworkResponse#core_network #core_network} => Types::CoreNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_core_network({
    #     core_network_id: "CoreNetworkId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network.global_network_id #=> String
    #   resp.core_network.core_network_id #=> String
    #   resp.core_network.core_network_arn #=> String
    #   resp.core_network.description #=> String
    #   resp.core_network.created_at #=> Time
    #   resp.core_network.state #=> String, one of "CREATING", "UPDATING", "AVAILABLE", "DELETING"
    #   resp.core_network.segments #=> Array
    #   resp.core_network.segments[0].name #=> String
    #   resp.core_network.segments[0].edge_locations #=> Array
    #   resp.core_network.segments[0].edge_locations[0] #=> String
    #   resp.core_network.segments[0].shared_segments #=> Array
    #   resp.core_network.segments[0].shared_segments[0] #=> String
    #   resp.core_network.network_function_groups #=> Array
    #   resp.core_network.network_function_groups[0].name #=> String
    #   resp.core_network.network_function_groups[0].edge_locations #=> Array
    #   resp.core_network.network_function_groups[0].edge_locations[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_via #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_via[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_to #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_to[0] #=> String
    #   resp.core_network.edges #=> Array
    #   resp.core_network.edges[0].edge_location #=> String
    #   resp.core_network.edges[0].asn #=> Integer
    #   resp.core_network.edges[0].inside_cidr_blocks #=> Array
    #   resp.core_network.edges[0].inside_cidr_blocks[0] #=> String
    #   resp.core_network.tags #=> Array
    #   resp.core_network.tags[0].key #=> String
    #   resp.core_network.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetwork AWS API Documentation
    #
    # @overload delete_core_network(params = {})
    # @param [Hash] params ({})
    def delete_core_network(params = {}, options = {})
      req = build_request(:delete_core_network, params)
      req.send_request(options)
    end

    # Deletes a policy version from a core network. You can't delete the
    # current LIVE policy.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network for the deleted policy.
    #
    # @option params [required, Integer] :policy_version_id
    #   The version ID of the deleted policy.
    #
    # @return [Types::DeleteCoreNetworkPolicyVersionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteCoreNetworkPolicyVersionResponse#core_network_policy #core_network_policy} => Types::CoreNetworkPolicy
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_core_network_policy_version({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_version_id: 1, # required
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_policy.core_network_id #=> String
    #   resp.core_network_policy.policy_version_id #=> Integer
    #   resp.core_network_policy.alias #=> String, one of "LIVE", "LATEST"
    #   resp.core_network_policy.description #=> String
    #   resp.core_network_policy.created_at #=> Time
    #   resp.core_network_policy.change_set_state #=> String, one of "PENDING_GENERATION", "FAILED_GENERATION", "READY_TO_EXECUTE", "EXECUTING", "EXECUTION_SUCCEEDED", "OUT_OF_DATE"
    #   resp.core_network_policy.policy_errors #=> Array
    #   resp.core_network_policy.policy_errors[0].error_code #=> String
    #   resp.core_network_policy.policy_errors[0].message #=> String
    #   resp.core_network_policy.policy_errors[0].path #=> String
    #   resp.core_network_policy.policy_document #=> String
    #   resp.core_network_policy.dry_run_state #=> String, one of "PENDING", "AVAILABLE", "STALE", "FAILED"
    #   resp.core_network_policy.dry_run_updated_at #=> Time
    #   resp.core_network_policy.dry_run_failure_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkPolicyVersion AWS API Documentation
    #
    # @overload delete_core_network_policy_version(params = {})
    # @param [Hash] params ({})
    def delete_core_network_policy_version(params = {}, options = {})
      req = build_request(:delete_core_network_policy_version, params)
      req.send_request(options)
    end

    # Deletes an association between a core network and a prefix list.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network from which to delete the prefix list
    #   association.
    #
    # @option params [required, String] :prefix_list_arn
    #   The ARN of the prefix list to disassociate from the core network.
    #
    # @return [Types::DeleteCoreNetworkPrefixListAssociationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteCoreNetworkPrefixListAssociationResponse#core_network_id #core_network_id} => String
    #   * {Types::DeleteCoreNetworkPrefixListAssociationResponse#prefix_list_arn #prefix_list_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_core_network_prefix_list_association({
    #     core_network_id: "CoreNetworkId", # required
    #     prefix_list_arn: "PrefixListArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_id #=> String
    #   resp.prefix_list_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkPrefixListAssociation AWS API Documentation
    #
    # @overload delete_core_network_prefix_list_association(params = {})
    # @param [Hash] params ({})
    def delete_core_network_prefix_list_association(params = {}, options = {})
      req = build_request(:delete_core_network_prefix_list_association, params)
      req.send_request(options)
    end

    # Deletes an existing device. You must first disassociate the device
    # from any links and customer gateways.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :device_id
    #   The ID of the device.
    #
    # @return [Types::DeleteDeviceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteDeviceResponse#device #device} => Types::Device
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_device({
    #     global_network_id: "GlobalNetworkId", # required
    #     device_id: "DeviceId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.device.device_id #=> String
    #   resp.device.device_arn #=> String
    #   resp.device.global_network_id #=> String
    #   resp.device.aws_location.zone #=> String
    #   resp.device.aws_location.subnet_arn #=> String
    #   resp.device.description #=> String
    #   resp.device.type #=> String
    #   resp.device.vendor #=> String
    #   resp.device.model #=> String
    #   resp.device.serial_number #=> String
    #   resp.device.location.address #=> String
    #   resp.device.location.latitude #=> String
    #   resp.device.location.longitude #=> String
    #   resp.device.site_id #=> String
    #   resp.device.created_at #=> Time
    #   resp.device.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.device.tags #=> Array
    #   resp.device.tags[0].key #=> String
    #   resp.device.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteDevice AWS API Documentation
    #
    # @overload delete_device(params = {})
    # @param [Hash] params ({})
    def delete_device(params = {}, options = {})
      req = build_request(:delete_device, params)
      req.send_request(options)
    end

    # Deletes an existing global network. You must first delete all global
    # network objects (devices, links, and sites), deregister all transit
    # gateways, and delete any core networks.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @return [Types::DeleteGlobalNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteGlobalNetworkResponse#global_network #global_network} => Types::GlobalNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_global_network({
    #     global_network_id: "GlobalNetworkId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.global_network.global_network_id #=> String
    #   resp.global_network.global_network_arn #=> String
    #   resp.global_network.description #=> String
    #   resp.global_network.created_at #=> Time
    #   resp.global_network.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.global_network.tags #=> Array
    #   resp.global_network.tags[0].key #=> String
    #   resp.global_network.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteGlobalNetwork AWS API Documentation
    #
    # @overload delete_global_network(params = {})
    # @param [Hash] params ({})
    def delete_global_network(params = {}, options = {})
      req = build_request(:delete_global_network, params)
      req.send_request(options)
    end

    # Deletes an existing link. You must first disassociate the link from
    # any devices and customer gateways.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :link_id
    #   The ID of the link.
    #
    # @return [Types::DeleteLinkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteLinkResponse#link #link} => Types::Link
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_link({
    #     global_network_id: "GlobalNetworkId", # required
    #     link_id: "LinkId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.link.link_id #=> String
    #   resp.link.link_arn #=> String
    #   resp.link.global_network_id #=> String
    #   resp.link.site_id #=> String
    #   resp.link.description #=> String
    #   resp.link.type #=> String
    #   resp.link.bandwidth.upload_speed #=> Integer
    #   resp.link.bandwidth.download_speed #=> Integer
    #   resp.link.provider #=> String
    #   resp.link.created_at #=> Time
    #   resp.link.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.link.tags #=> Array
    #   resp.link.tags[0].key #=> String
    #   resp.link.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteLink AWS API Documentation
    #
    # @overload delete_link(params = {})
    # @param [Hash] params ({})
    def delete_link(params = {}, options = {})
      req = build_request(:delete_link, params)
      req.send_request(options)
    end

    # Deletes a network scope. You can delete a network scope that is in the
    # `AVAILABLE`, `UPDATING`, or `FAILED` state. The response returns the
    # network scope in the `DELETING` state. `GetNetworkScope` and
    # `ListNetworkScopes` return the network scope while it's being deleted
    # and for 2 hours after it's deleted. This operation is idempotent: if
    # the network scope is already `DELETING`, or it became `DELETED` less
    # than 2 hours ago, the operation returns it unchanged. After that, the
    # operation returns `ResourceNotFoundException`.
    #
    # @option params [required, String] :network_scope_id
    #   The ID of the network scope to delete.
    #
    # @return [Types::DeleteNetworkScopeResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteNetworkScopeResponse#network_scope #network_scope} => Types::NetworkScope
    #
    #
    # @example Example: Example – Deleting a network scope
    #
    #   resp = client.delete_network_scope({
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scope: {
    #       access_mode: "ACCOUNTS", 
    #       created_at: Time.parse("2026-12-02T17:00:00Z"), 
    #       name: "production-network", 
    #       network_scope_arn: "arn:aws:networkmanager:us-east-1:111122223333:network-scope/network-scope-0123456789abcdef0", 
    #       network_scope_id: "network-scope-0123456789abcdef0", 
    #       network_scope_regions: [
    #         "us-east-1", 
    #         "us-west-2", 
    #       ], 
    #       state: "DELETING", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_network_scope({
    #     network_scope_id: "NetworkScopeId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scope.network_scope_id #=> String
    #   resp.network_scope.network_scope_arn #=> String
    #   resp.network_scope.name #=> String
    #   resp.network_scope.access_mode #=> String, one of "ACCOUNTS", "ORGANIZATIONS"
    #   resp.network_scope.network_scope_regions #=> Array
    #   resp.network_scope.network_scope_regions[0] #=> String
    #   resp.network_scope.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED", "FAILED"
    #   resp.network_scope.state_reason.code #=> String, one of "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NETWORK_SECURITY_ANALYSIS_SERVICE_ACCESS_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_TYPE_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "PRINCIPALS_NOT_FULLY_COVERED"
    #   resp.network_scope.state_reason.message #=> String
    #   resp.network_scope.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteNetworkScope AWS API Documentation
    #
    # @overload delete_network_scope(params = {})
    # @param [Hash] params ({})
    def delete_network_scope(params = {}, options = {})
      req = build_request(:delete_network_scope, params)
      req.send_request(options)
    end

    # Deletes an existing peering connection.
    #
    # @option params [required, String] :peering_id
    #   The ID of the peering connection to delete.
    #
    # @return [Types::DeletePeeringResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeletePeeringResponse#peering #peering} => Types::Peering
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_peering({
    #     peering_id: "PeeringId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.peering.core_network_id #=> String
    #   resp.peering.core_network_arn #=> String
    #   resp.peering.peering_id #=> String
    #   resp.peering.owner_account_id #=> String
    #   resp.peering.peering_type #=> String, one of "TRANSIT_GATEWAY"
    #   resp.peering.state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.peering.edge_location #=> String
    #   resp.peering.resource_arn #=> String
    #   resp.peering.tags #=> Array
    #   resp.peering.tags[0].key #=> String
    #   resp.peering.tags[0].value #=> String
    #   resp.peering.created_at #=> Time
    #   resp.peering.last_modification_errors #=> Array
    #   resp.peering.last_modification_errors[0].code #=> String, one of "TRANSIT_GATEWAY_NOT_FOUND", "TRANSIT_GATEWAY_PEERS_LIMIT_EXCEEDED", "MISSING_PERMISSIONS", "INTERNAL_ERROR", "EDGE_LOCATION_PEER_DUPLICATE", "INVALID_TRANSIT_GATEWAY_STATE", "TRANSIT_GATEWAY_ENCRYPTION_NOT_SUPPORTED", "CREATION_FAILED", "DELETION_FAILED"
    #   resp.peering.last_modification_errors[0].message #=> String
    #   resp.peering.last_modification_errors[0].resource_arn #=> String
    #   resp.peering.last_modification_errors[0].request_id #=> String
    #   resp.peering.last_modification_errors[0].missing_permissions_context.missing_permission #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeletePeering AWS API Documentation
    #
    # @overload delete_peering(params = {})
    # @param [Hash] params ({})
    def delete_peering(params = {}, options = {})
      req = build_request(:delete_peering, params)
      req.send_request(options)
    end

    # Deletes a resource policy for the specified resource. This revokes the
    # access of the principals specified in the resource policy.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the policy to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_resource_policy({
    #     resource_arn: "ResourceArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteResourcePolicy AWS API Documentation
    #
    # @overload delete_resource_policy(params = {})
    # @param [Hash] params ({})
    def delete_resource_policy(params = {}, options = {})
      req = build_request(:delete_resource_policy, params)
      req.send_request(options)
    end

    # Deletes an existing site. The site cannot be associated with any
    # device or link.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :site_id
    #   The ID of the site.
    #
    # @return [Types::DeleteSiteResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteSiteResponse#site #site} => Types::Site
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_site({
    #     global_network_id: "GlobalNetworkId", # required
    #     site_id: "SiteId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.site.site_id #=> String
    #   resp.site.site_arn #=> String
    #   resp.site.global_network_id #=> String
    #   resp.site.description #=> String
    #   resp.site.location.address #=> String
    #   resp.site.location.latitude #=> String
    #   resp.site.location.longitude #=> String
    #   resp.site.created_at #=> Time
    #   resp.site.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.site.tags #=> Array
    #   resp.site.tags[0].key #=> String
    #   resp.site.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSite AWS API Documentation
    #
    # @overload delete_site(params = {})
    # @param [Hash] params ({})
    def delete_site(params = {}, options = {})
      req = build_request(:delete_site, params)
      req.send_request(options)
    end

    # Deletes an SSE connect. You must delete all attachments of the SSE
    # connect before you delete it. Deleting an SSE connect doesn't cancel
    # your subscription with the SSE provider.
    #
    # @option params [required, String] :sse_connect_id
    #   The ID of the SSE connect to delete.
    #
    # @option params [Boolean] :dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #
    # @return [Types::DeleteSseConnectResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteSseConnectResponse#sse_connect #sse_connect} => Types::SseConnect
    #
    #
    # @example Example: To delete an SSE connect
    #
    #   # The following example deletes an SSE connect that has no attachments.
    #
    #   resp = client.delete_sse_connect({
    #     sse_connect_id: "sse-connect-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect: {
    #       partner_link_status: "LINKED", 
    #       sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #       sse_connect_id: "sse-connect-1234567890abcdef0", 
    #       sse_vendor: "PALO_ALTO", 
    #       state: "DELETING", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_sse_connect({
    #     sse_connect_id: "SseConnectId", # required
    #     dry_run: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect.sse_connect_id #=> String
    #   resp.sse_connect.sse_connect_arn #=> String
    #   resp.sse_connect.description #=> String
    #   resp.sse_connect.sse_regions #=> Array
    #   resp.sse_connect.sse_regions[0].region_name #=> String
    #   resp.sse_connect.sse_regions[0].peer_health_status #=> String, one of "HEALTHY", "UNHEALTHY"
    #   resp.sse_connect.attachment_regions #=> Array
    #   resp.sse_connect.attachment_regions[0].region_name #=> String
    #   resp.sse_connect.sse_vendor #=> String
    #   resp.sse_connect.state #=> String, one of "CREATING", "AVAILABLE", "UPDATING", "FAILED", "DELETING", "DELETED"
    #   resp.sse_connect.partner_link_status #=> String, one of "PENDING", "LINKED", "NOT_LINKED"
    #   resp.sse_connect.created_at #=> Time
    #   resp.sse_connect.updated_at #=> Time
    #   resp.sse_connect.tags #=> Array
    #   resp.sse_connect.tags[0].key #=> String
    #   resp.sse_connect.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSseConnect AWS API Documentation
    #
    # @overload delete_sse_connect(params = {})
    # @param [Hash] params ({})
    def delete_sse_connect(params = {}, options = {})
      req = build_request(:delete_sse_connect, params)
      req.send_request(options)
    end

    # Deletes an SSE connect transit gateway attachment. Before you delete
    # the attachment, update the transit gateway route tables that direct
    # traffic to it.
    #
    # @option params [required, String] :sse_connect_transit_gateway_attachment_id
    #   The ID of the SSE connect transit gateway attachment to delete.
    #
    # @option params [Boolean] :dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #
    # @return [Types::DeleteSseConnectTransitGatewayAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteSseConnectTransitGatewayAttachmentResponse#sse_connect_transit_gateway_attachment #sse_connect_transit_gateway_attachment} => Types::SseConnectTransitGatewayAttachment
    #
    #
    # @example Example: To delete an SSE connect transit gateway attachment
    #
    #   # The following example deletes an SSE connect transit gateway attachment.
    #
    #   resp = client.delete_sse_connect_transit_gateway_attachment({
    #     sse_connect_transit_gateway_attachment_id: "sse-connect-tgw-attach-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect_transit_gateway_attachment: {
    #       owner_account_id: "111122223333", 
    #       sse_connect_id: "sse-connect-1234567890abcdef0", 
    #       sse_connect_transit_gateway_attachment_arn: "arn:aws:networkmanager::111122223333:sse-connect-tgw-attachment/sse-connect-tgw-attach-1234567890abcdef0", 
    #       sse_connect_transit_gateway_attachment_id: "sse-connect-tgw-attach-1234567890abcdef0", 
    #       state: "DELETING", 
    #       transit_gateway_arn: "arn:aws:ec2:aa-example-1:111122223333:transit-gateway/tgw-1234567890abcdef0", 
    #       transit_gateway_attachment_id: "tgw-attach-1234567890abcdef0", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_sse_connect_transit_gateway_attachment({
    #     sse_connect_transit_gateway_attachment_id: "SseConnectTransitGatewayAttachmentId", # required
    #     dry_run: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_transit_gateway_attachment_arn #=> String
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.owner_account_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.transit_gateway_arn #=> String
    #   resp.sse_connect_transit_gateway_attachment.transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.state #=> String, one of "CREATING", "PENDING_ATTACHMENT_ACCEPTANCE", "AVAILABLE", "UPDATING", "FAILED", "REJECTED", "DELETING", "DELETED"
    #   resp.sse_connect_transit_gateway_attachment.state_reason.code #=> String, one of "TRANSIT_GATEWAY_OWNER_REJECTED"
    #   resp.sse_connect_transit_gateway_attachment.state_reason.message #=> String
    #   resp.sse_connect_transit_gateway_attachment.created_at #=> Time
    #   resp.sse_connect_transit_gateway_attachment.updated_at #=> Time
    #   resp.sse_connect_transit_gateway_attachment.tags #=> Array
    #   resp.sse_connect_transit_gateway_attachment.tags[0].key #=> String
    #   resp.sse_connect_transit_gateway_attachment.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSseConnectTransitGatewayAttachment AWS API Documentation
    #
    # @overload delete_sse_connect_transit_gateway_attachment(params = {})
    # @param [Hash] params ({})
    def delete_sse_connect_transit_gateway_attachment(params = {}, options = {})
      req = build_request(:delete_sse_connect_transit_gateway_attachment, params)
      req.send_request(options)
    end

    # Deregisters a transit gateway from your global network. This action
    # does not delete your transit gateway, or modify any of its
    # attachments. This action removes any customer gateway associations.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #
    # @return [Types::DeregisterTransitGatewayResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeregisterTransitGatewayResponse#transit_gateway_registration #transit_gateway_registration} => Types::TransitGatewayRegistration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.deregister_transit_gateway({
    #     global_network_id: "GlobalNetworkId", # required
    #     transit_gateway_arn: "TransitGatewayArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_registration.global_network_id #=> String
    #   resp.transit_gateway_registration.transit_gateway_arn #=> String
    #   resp.transit_gateway_registration.state.code #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED", "FAILED"
    #   resp.transit_gateway_registration.state.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeregisterTransitGateway AWS API Documentation
    #
    # @overload deregister_transit_gateway(params = {})
    # @param [Hash] params ({})
    def deregister_transit_gateway(params = {}, options = {})
      req = build_request(:deregister_transit_gateway, params)
      req.send_request(options)
    end

    # Describes one or more global networks. By default, all global networks
    # are described. To describe the objects in your global network, you
    # must use the appropriate `Get*` action. For example, to list the
    # transit gateways in your global network, use
    # GetTransitGatewayRegistrations.
    #
    # @option params [Array<String>] :global_network_ids
    #   The IDs of one or more global networks. The maximum is 10.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::DescribeGlobalNetworksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DescribeGlobalNetworksResponse#global_networks #global_networks} => Array&lt;Types::GlobalNetwork&gt;
    #   * {Types::DescribeGlobalNetworksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.describe_global_networks({
    #     global_network_ids: ["GlobalNetworkId"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.global_networks #=> Array
    #   resp.global_networks[0].global_network_id #=> String
    #   resp.global_networks[0].global_network_arn #=> String
    #   resp.global_networks[0].description #=> String
    #   resp.global_networks[0].created_at #=> Time
    #   resp.global_networks[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.global_networks[0].tags #=> Array
    #   resp.global_networks[0].tags[0].key #=> String
    #   resp.global_networks[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DescribeGlobalNetworks AWS API Documentation
    #
    # @overload describe_global_networks(params = {})
    # @param [Hash] params ({})
    def describe_global_networks(params = {}, options = {})
      req = build_request(:describe_global_networks, params)
      req.send_request(options)
    end

    # Disassociates a core network Connect peer from a device and a link.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :connect_peer_id
    #   The ID of the Connect peer to disassociate from a device.
    #
    # @return [Types::DisassociateConnectPeerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateConnectPeerResponse#connect_peer_association #connect_peer_association} => Types::ConnectPeerAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_connect_peer({
    #     global_network_id: "GlobalNetworkId", # required
    #     connect_peer_id: "ConnectPeerId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_peer_association.connect_peer_id #=> String
    #   resp.connect_peer_association.global_network_id #=> String
    #   resp.connect_peer_association.device_id #=> String
    #   resp.connect_peer_association.link_id #=> String
    #   resp.connect_peer_association.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateConnectPeer AWS API Documentation
    #
    # @overload disassociate_connect_peer(params = {})
    # @param [Hash] params ({})
    def disassociate_connect_peer(params = {}, options = {})
      req = build_request(:disassociate_connect_peer, params)
      req.send_request(options)
    end

    # Disassociates a transit gateway from a context store. The association
    # must be in the `ASSOCIATED` or `FAILED` state. The association stays
    # in the `DISASSOCIATING` state until the disassociation completes.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @option params [required, String] :transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway to disassociate
    #   from the context store.
    #
    # @return [Types::DisassociateContextStoreResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateContextStoreResponse#context_store_association #context_store_association} => Types::ContextStoreAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_context_store({
    #     context_store_id: "ContextStoreId", # required
    #     transit_gateway_arn: "TransitGatewayArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store_association.context_store_id #=> String
    #   resp.context_store_association.transit_gateway_arn #=> String
    #   resp.context_store_association.created_at #=> Time
    #   resp.context_store_association.state #=> String, one of "ASSOCIATING", "ASSOCIATED", "DISASSOCIATING", "FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateContextStore AWS API Documentation
    #
    # @overload disassociate_context_store(params = {})
    # @param [Hash] params ({})
    def disassociate_context_store(params = {}, options = {})
      req = build_request(:disassociate_context_store, params)
      req.send_request(options)
    end

    # Disassociates a customer gateway from a device and a link.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :customer_gateway_arn
    #   The Amazon Resource Name (ARN) of the customer gateway.
    #
    # @return [Types::DisassociateCustomerGatewayResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateCustomerGatewayResponse#customer_gateway_association #customer_gateway_association} => Types::CustomerGatewayAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_customer_gateway({
    #     global_network_id: "GlobalNetworkId", # required
    #     customer_gateway_arn: "CustomerGatewayArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.customer_gateway_association.customer_gateway_arn #=> String
    #   resp.customer_gateway_association.global_network_id #=> String
    #   resp.customer_gateway_association.device_id #=> String
    #   resp.customer_gateway_association.link_id #=> String
    #   resp.customer_gateway_association.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateCustomerGateway AWS API Documentation
    #
    # @overload disassociate_customer_gateway(params = {})
    # @param [Hash] params ({})
    def disassociate_customer_gateway(params = {}, options = {})
      req = build_request(:disassociate_customer_gateway, params)
      req.send_request(options)
    end

    # Disassociates an existing device from a link. You must first
    # disassociate any customer gateways that are associated with the link.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :device_id
    #   The ID of the device.
    #
    # @option params [required, String] :link_id
    #   The ID of the link.
    #
    # @return [Types::DisassociateLinkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateLinkResponse#link_association #link_association} => Types::LinkAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_link({
    #     global_network_id: "GlobalNetworkId", # required
    #     device_id: "DeviceId", # required
    #     link_id: "LinkId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.link_association.global_network_id #=> String
    #   resp.link_association.device_id #=> String
    #   resp.link_association.link_id #=> String
    #   resp.link_association.link_association_state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateLink AWS API Documentation
    #
    # @overload disassociate_link(params = {})
    # @param [Hash] params ({})
    def disassociate_link(params = {}, options = {})
      req = build_request(:disassociate_link, params)
      req.send_request(options)
    end

    # Disassociates a principal from a network scope. The network scope must
    # be in the `AVAILABLE` state. This operation is idempotent: if the
    # principal is already `DISASSOCIATING`, the operation returns it
    # unchanged. When the removal is complete, the principal is deleted, and
    # later requests return `ResourceNotFoundException`. The principal is
    # returned in a transitional state. To track it, call
    # `ListNetworkScopePrincipals`. An association becomes `ASSOCIATED` or
    # `FAILED`. A disassociated principal is removed and is no longer
    # returned.
    #
    # @option params [required, String] :network_scope_id
    #   The ID of the network scope to disassociate the principal from.
    #
    # @option params [required, String] :principal
    #   The principal to disassociate.
    #
    # @return [Types::DisassociateNetworkScopePrincipalResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateNetworkScopePrincipalResponse#network_scope_id #network_scope_id} => String
    #   * {Types::DisassociateNetworkScopePrincipalResponse#principal #principal} => String
    #   * {Types::DisassociateNetworkScopePrincipalResponse#state #state} => String
    #   * {Types::DisassociateNetworkScopePrincipalResponse#state_reason #state_reason} => Types::NetworkScopePrincipalStateReason
    #
    #
    # @example Example: Example – Disassociating an account from a network scope
    #
    #   resp = client.disassociate_network_scope_principal({
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #     principal: "444455556666", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #     principal: "444455556666", 
    #     state: "DISASSOCIATING", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_network_scope_principal({
    #     network_scope_id: "NetworkScopeId", # required
    #     principal: "Principal", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scope_id #=> String
    #   resp.principal #=> String
    #   resp.state #=> String, one of "ASSOCIATING", "ASSOCIATED", "FAILED", "DISASSOCIATING", "DISASSOCIATED", "INACTIVE"
    #   resp.state_reason.code #=> String, one of "ORGANIZATION_ACCESS_LOST", "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NOT_IN_OWNER_ORGANIZATION", "ORGANIZATIONAL_UNIT_DELETED", "NETWORK_MANAGER_SERVICE_LINKED_ROLE_NOT_ASSUMABLE", "REGION_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "NETWORK_SECURITY_ANALYSIS_POLICY_ATTACHMENT_LIMIT_EXCEEDED"
    #   resp.state_reason.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateNetworkScopePrincipal AWS API Documentation
    #
    # @overload disassociate_network_scope_principal(params = {})
    # @param [Hash] params ({})
    def disassociate_network_scope_principal(params = {}, options = {})
      req = build_request(:disassociate_network_scope_principal, params)
      req.send_request(options)
    end

    # Disassociates a transit gateway Connect peer from a device and link.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :transit_gateway_connect_peer_arn
    #   The Amazon Resource Name (ARN) of the transit gateway Connect peer.
    #
    # @return [Types::DisassociateTransitGatewayConnectPeerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateTransitGatewayConnectPeerResponse#transit_gateway_connect_peer_association #transit_gateway_connect_peer_association} => Types::TransitGatewayConnectPeerAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_transit_gateway_connect_peer({
    #     global_network_id: "GlobalNetworkId", # required
    #     transit_gateway_connect_peer_arn: "TransitGatewayConnectPeerArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_connect_peer_association.transit_gateway_connect_peer_arn #=> String
    #   resp.transit_gateway_connect_peer_association.global_network_id #=> String
    #   resp.transit_gateway_connect_peer_association.device_id #=> String
    #   resp.transit_gateway_connect_peer_association.link_id #=> String
    #   resp.transit_gateway_connect_peer_association.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateTransitGatewayConnectPeer AWS API Documentation
    #
    # @overload disassociate_transit_gateway_connect_peer(params = {})
    # @param [Hash] params ({})
    def disassociate_transit_gateway_connect_peer(params = {}, options = {})
      req = build_request(:disassociate_transit_gateway_connect_peer, params)
      req.send_request(options)
    end

    # Executes a change set on your core network. Deploys changes globally
    # based on the policy submitted..
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [required, Integer] :policy_version_id
    #   The ID of the policy version.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.execute_core_network_change_set({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_version_id: 1, # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ExecuteCoreNetworkChangeSet AWS API Documentation
    #
    # @overload execute_core_network_change_set(params = {})
    # @param [Hash] params ({})
    def execute_core_network_change_set(params = {}, options = {})
      req = build_request(:execute_core_network_change_set, params)
      req.send_request(options)
    end

    # Returns information about a core network Connect attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment.
    #
    # @return [Types::GetConnectAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectAttachmentResponse#connect_attachment #connect_attachment} => Types::ConnectAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connect_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_attachment.attachment.core_network_id #=> String
    #   resp.connect_attachment.attachment.core_network_arn #=> String
    #   resp.connect_attachment.attachment.attachment_id #=> String
    #   resp.connect_attachment.attachment.owner_account_id #=> String
    #   resp.connect_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.connect_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.connect_attachment.attachment.edge_location #=> String
    #   resp.connect_attachment.attachment.edge_locations #=> Array
    #   resp.connect_attachment.attachment.edge_locations[0] #=> String
    #   resp.connect_attachment.attachment.resource_arn #=> String
    #   resp.connect_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.connect_attachment.attachment.segment_name #=> String
    #   resp.connect_attachment.attachment.network_function_group_name #=> String
    #   resp.connect_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.connect_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.connect_attachment.attachment.tags #=> Array
    #   resp.connect_attachment.attachment.tags[0].key #=> String
    #   resp.connect_attachment.attachment.tags[0].value #=> String
    #   resp.connect_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.connect_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.connect_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.connect_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.connect_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.connect_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.connect_attachment.attachment.created_at #=> Time
    #   resp.connect_attachment.attachment.updated_at #=> Time
    #   resp.connect_attachment.attachment.last_modification_errors #=> Array
    #   resp.connect_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.connect_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.connect_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.connect_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.connect_attachment.transport_attachment_id #=> String
    #   resp.connect_attachment.options.protocol #=> String, one of "GRE", "NO_ENCAP"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectAttachment AWS API Documentation
    #
    # @overload get_connect_attachment(params = {})
    # @param [Hash] params ({})
    def get_connect_attachment(params = {}, options = {})
      req = build_request(:get_connect_attachment, params)
      req.send_request(options)
    end

    # Returns information about a core network Connect peer.
    #
    # @option params [required, String] :connect_peer_id
    #   The ID of the Connect peer.
    #
    # @return [Types::GetConnectPeerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectPeerResponse#connect_peer #connect_peer} => Types::ConnectPeer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connect_peer({
    #     connect_peer_id: "ConnectPeerId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_peer.core_network_id #=> String
    #   resp.connect_peer.connect_attachment_id #=> String
    #   resp.connect_peer.connect_peer_id #=> String
    #   resp.connect_peer.edge_location #=> String
    #   resp.connect_peer.state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.connect_peer.created_at #=> Time
    #   resp.connect_peer.configuration.core_network_address #=> String
    #   resp.connect_peer.configuration.peer_address #=> String
    #   resp.connect_peer.configuration.inside_cidr_blocks #=> Array
    #   resp.connect_peer.configuration.inside_cidr_blocks[0] #=> String
    #   resp.connect_peer.configuration.protocol #=> String, one of "GRE", "NO_ENCAP"
    #   resp.connect_peer.configuration.bgp_configurations #=> Array
    #   resp.connect_peer.configuration.bgp_configurations[0].core_network_asn #=> Integer
    #   resp.connect_peer.configuration.bgp_configurations[0].peer_asn #=> Integer
    #   resp.connect_peer.configuration.bgp_configurations[0].core_network_address #=> String
    #   resp.connect_peer.configuration.bgp_configurations[0].peer_address #=> String
    #   resp.connect_peer.tags #=> Array
    #   resp.connect_peer.tags[0].key #=> String
    #   resp.connect_peer.tags[0].value #=> String
    #   resp.connect_peer.subnet_arn #=> String
    #   resp.connect_peer.last_modification_errors #=> Array
    #   resp.connect_peer.last_modification_errors[0].code #=> String, one of "EDGE_LOCATION_NO_FREE_IPS", "EDGE_LOCATION_PEER_DUPLICATE", "SUBNET_NOT_FOUND", "IP_OUTSIDE_SUBNET_CIDR_RANGE", "INVALID_INSIDE_CIDR_BLOCK", "NO_ASSOCIATED_CIDR_BLOCK", "CREATION_FAILED", "DELETION_FAILED"
    #   resp.connect_peer.last_modification_errors[0].message #=> String
    #   resp.connect_peer.last_modification_errors[0].resource_arn #=> String
    #   resp.connect_peer.last_modification_errors[0].request_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectPeer AWS API Documentation
    #
    # @overload get_connect_peer(params = {})
    # @param [Hash] params ({})
    def get_connect_peer(params = {}, options = {})
      req = build_request(:get_connect_peer, params)
      req.send_request(options)
    end

    # Returns information about a core network Connect peer associations.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :connect_peer_ids
    #   The IDs of the Connect peers.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetConnectPeerAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectPeerAssociationsResponse#connect_peer_associations #connect_peer_associations} => Array&lt;Types::ConnectPeerAssociation&gt;
    #   * {Types::GetConnectPeerAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connect_peer_associations({
    #     global_network_id: "GlobalNetworkId", # required
    #     connect_peer_ids: ["ConnectPeerId"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_peer_associations #=> Array
    #   resp.connect_peer_associations[0].connect_peer_id #=> String
    #   resp.connect_peer_associations[0].global_network_id #=> String
    #   resp.connect_peer_associations[0].device_id #=> String
    #   resp.connect_peer_associations[0].link_id #=> String
    #   resp.connect_peer_associations[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectPeerAssociations AWS API Documentation
    #
    # @overload get_connect_peer_associations(params = {})
    # @param [Hash] params ({})
    def get_connect_peer_associations(params = {}, options = {})
      req = build_request(:get_connect_peer_associations, params)
      req.send_request(options)
    end

    # Gets information about one or more of your connections in a global
    # network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :connection_ids
    #   One or more connection IDs.
    #
    # @option params [String] :device_id
    #   The ID of the device.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetConnectionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectionsResponse#connections #connections} => Array&lt;Types::Connection&gt;
    #   * {Types::GetConnectionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connections({
    #     global_network_id: "GlobalNetworkId", # required
    #     connection_ids: ["ConnectionId"],
    #     device_id: "DeviceId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.connections #=> Array
    #   resp.connections[0].connection_id #=> String
    #   resp.connections[0].connection_arn #=> String
    #   resp.connections[0].global_network_id #=> String
    #   resp.connections[0].device_id #=> String
    #   resp.connections[0].connected_device_id #=> String
    #   resp.connections[0].link_id #=> String
    #   resp.connections[0].connected_link_id #=> String
    #   resp.connections[0].description #=> String
    #   resp.connections[0].created_at #=> Time
    #   resp.connections[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.connections[0].tags #=> Array
    #   resp.connections[0].tags[0].key #=> String
    #   resp.connections[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnections AWS API Documentation
    #
    # @overload get_connections(params = {})
    # @param [Hash] params ({})
    def get_connections(params = {}, options = {})
      req = build_request(:get_connections, params)
      req.send_request(options)
    end

    # Returns information about a context store.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @return [Types::GetContextStoreResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetContextStoreResponse#context_store #context_store} => Types::ContextStore
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_context_store({
    #     context_store_id: "ContextStoreId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store.global_network_id #=> String
    #   resp.context_store.context_store_id #=> String
    #   resp.context_store.context_store_arn #=> String
    #   resp.context_store.description #=> String
    #   resp.context_store.created_at #=> Time
    #   resp.context_store.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED"
    #   resp.context_store.tags #=> Array
    #   resp.context_store.tags[0].key #=> String
    #   resp.context_store.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextStore AWS API Documentation
    #
    # @overload get_context_store(params = {})
    # @param [Hash] params ({})
    def get_context_store(params = {}, options = {})
      req = build_request(:get_context_store, params)
      req.send_request(options)
    end

    # Returns information about the association between a context store and
    # a transit gateway.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @option params [required, String] :transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #
    # @return [Types::GetContextStoreAssociationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetContextStoreAssociationResponse#context_store_association #context_store_association} => Types::ContextStoreAssociation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_context_store_association({
    #     context_store_id: "ContextStoreId", # required
    #     transit_gateway_arn: "TransitGatewayArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store_association.context_store_id #=> String
    #   resp.context_store_association.transit_gateway_arn #=> String
    #   resp.context_store_association.created_at #=> Time
    #   resp.context_store_association.state #=> String, one of "ASSOCIATING", "ASSOCIATED", "DISASSOCIATING", "FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextStoreAssociation AWS API Documentation
    #
    # @overload get_context_store_association(params = {})
    # @param [Hash] params ({})
    def get_context_store_association(params = {}, options = {})
      req = build_request(:get_context_store_association, params)
      req.send_request(options)
    end

    # Returns the current version of the context entries of a context store.
    # The context store must be in the `AVAILABLE` state.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @return [Types::GetContextVersionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetContextVersionResponse#version_id #version_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_context_version({
    #     context_store_id: "ContextStoreId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.version_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextVersion AWS API Documentation
    #
    # @overload get_context_version(params = {})
    # @param [Hash] params ({})
    def get_context_version(params = {}, options = {})
      req = build_request(:get_context_version, params)
      req.send_request(options)
    end

    # Returns information about the LIVE policy for a core network.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @return [Types::GetCoreNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCoreNetworkResponse#core_network #core_network} => Types::CoreNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_core_network({
    #     core_network_id: "CoreNetworkId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network.global_network_id #=> String
    #   resp.core_network.core_network_id #=> String
    #   resp.core_network.core_network_arn #=> String
    #   resp.core_network.description #=> String
    #   resp.core_network.created_at #=> Time
    #   resp.core_network.state #=> String, one of "CREATING", "UPDATING", "AVAILABLE", "DELETING"
    #   resp.core_network.segments #=> Array
    #   resp.core_network.segments[0].name #=> String
    #   resp.core_network.segments[0].edge_locations #=> Array
    #   resp.core_network.segments[0].edge_locations[0] #=> String
    #   resp.core_network.segments[0].shared_segments #=> Array
    #   resp.core_network.segments[0].shared_segments[0] #=> String
    #   resp.core_network.network_function_groups #=> Array
    #   resp.core_network.network_function_groups[0].name #=> String
    #   resp.core_network.network_function_groups[0].edge_locations #=> Array
    #   resp.core_network.network_function_groups[0].edge_locations[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_via #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_via[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_to #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_to[0] #=> String
    #   resp.core_network.edges #=> Array
    #   resp.core_network.edges[0].edge_location #=> String
    #   resp.core_network.edges[0].asn #=> Integer
    #   resp.core_network.edges[0].inside_cidr_blocks #=> Array
    #   resp.core_network.edges[0].inside_cidr_blocks[0] #=> String
    #   resp.core_network.tags #=> Array
    #   resp.core_network.tags[0].key #=> String
    #   resp.core_network.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetwork AWS API Documentation
    #
    # @overload get_core_network(params = {})
    # @param [Hash] params ({})
    def get_core_network(params = {}, options = {})
      req = build_request(:get_core_network, params)
      req.send_request(options)
    end

    # Returns information about a core network change event.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [required, Integer] :policy_version_id
    #   The ID of the policy version.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetCoreNetworkChangeEventsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCoreNetworkChangeEventsResponse#core_network_change_events #core_network_change_events} => Array&lt;Types::CoreNetworkChangeEvent&gt;
    #   * {Types::GetCoreNetworkChangeEventsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_core_network_change_events({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_version_id: 1, # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_change_events #=> Array
    #   resp.core_network_change_events[0].type #=> String, one of "CORE_NETWORK_SEGMENT", "NETWORK_FUNCTION_GROUP", "CORE_NETWORK_EDGE", "ATTACHMENT_MAPPING", "ATTACHMENT_ROUTE_PROPAGATION", "ATTACHMENT_ROUTE_STATIC", "ROUTING_POLICY", "ROUTING_POLICY_SEGMENT_ASSOCIATION", "ROUTING_POLICY_EDGE_ASSOCIATION", "ROUTING_POLICY_ATTACHMENT_ASSOCIATION", "CORE_NETWORK_CONFIGURATION", "SEGMENTS_CONFIGURATION", "SEGMENT_ACTIONS_CONFIGURATION", "ATTACHMENT_POLICIES_CONFIGURATION"
    #   resp.core_network_change_events[0].action #=> String, one of "ADD", "MODIFY", "REMOVE"
    #   resp.core_network_change_events[0].identifier_path #=> String
    #   resp.core_network_change_events[0].event_time #=> Time
    #   resp.core_network_change_events[0].status #=> String, one of "NOT_STARTED", "IN_PROGRESS", "COMPLETE", "FAILED"
    #   resp.core_network_change_events[0].values.edge_location #=> String
    #   resp.core_network_change_events[0].values.peer_edge_location #=> String
    #   resp.core_network_change_events[0].values.routing_policy_direction #=> String, one of "inbound", "outbound"
    #   resp.core_network_change_events[0].values.segment_name #=> String
    #   resp.core_network_change_events[0].values.network_function_group_name #=> String
    #   resp.core_network_change_events[0].values.attachment_id #=> String
    #   resp.core_network_change_events[0].values.cidr #=> String
    #   resp.core_network_change_events[0].values.routing_policy_association_details #=> Array
    #   resp.core_network_change_events[0].values.routing_policy_association_details[0].routing_policy_names #=> Array
    #   resp.core_network_change_events[0].values.routing_policy_association_details[0].routing_policy_names[0] #=> String
    #   resp.core_network_change_events[0].values.routing_policy_association_details[0].shared_segments #=> Array
    #   resp.core_network_change_events[0].values.routing_policy_association_details[0].shared_segments[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkChangeEvents AWS API Documentation
    #
    # @overload get_core_network_change_events(params = {})
    # @param [Hash] params ({})
    def get_core_network_change_events(params = {}, options = {})
      req = build_request(:get_core_network_change_events, params)
      req.send_request(options)
    end

    # Returns a change set between the LIVE core network policy and a
    # submitted policy.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [required, Integer] :policy_version_id
    #   The ID of the policy version.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetCoreNetworkChangeSetResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCoreNetworkChangeSetResponse#core_network_changes #core_network_changes} => Array&lt;Types::CoreNetworkChange&gt;
    #   * {Types::GetCoreNetworkChangeSetResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_core_network_change_set({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_version_id: 1, # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_changes #=> Array
    #   resp.core_network_changes[0].type #=> String, one of "CORE_NETWORK_SEGMENT", "NETWORK_FUNCTION_GROUP", "CORE_NETWORK_EDGE", "ATTACHMENT_MAPPING", "ATTACHMENT_ROUTE_PROPAGATION", "ATTACHMENT_ROUTE_STATIC", "ROUTING_POLICY", "ROUTING_POLICY_SEGMENT_ASSOCIATION", "ROUTING_POLICY_EDGE_ASSOCIATION", "ROUTING_POLICY_ATTACHMENT_ASSOCIATION", "CORE_NETWORK_CONFIGURATION", "SEGMENTS_CONFIGURATION", "SEGMENT_ACTIONS_CONFIGURATION", "ATTACHMENT_POLICIES_CONFIGURATION"
    #   resp.core_network_changes[0].action #=> String, one of "ADD", "MODIFY", "REMOVE"
    #   resp.core_network_changes[0].identifier #=> String
    #   resp.core_network_changes[0].previous_values.segment_name #=> String
    #   resp.core_network_changes[0].previous_values.network_function_group_name #=> String
    #   resp.core_network_changes[0].previous_values.edge_locations #=> Array
    #   resp.core_network_changes[0].previous_values.edge_locations[0] #=> String
    #   resp.core_network_changes[0].previous_values.asn #=> Integer
    #   resp.core_network_changes[0].previous_values.cidr #=> String
    #   resp.core_network_changes[0].previous_values.destination_identifier #=> String
    #   resp.core_network_changes[0].previous_values.inside_cidr_blocks #=> Array
    #   resp.core_network_changes[0].previous_values.inside_cidr_blocks[0] #=> String
    #   resp.core_network_changes[0].previous_values.shared_segments #=> Array
    #   resp.core_network_changes[0].previous_values.shared_segments[0] #=> String
    #   resp.core_network_changes[0].previous_values.service_insertion_actions #=> Array
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].action #=> String, one of "send-via", "send-to"
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].mode #=> String, one of "dual-hop", "single-hop"
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].when_sent_to.when_sent_to_segments_list #=> Array
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].when_sent_to.when_sent_to_segments_list[0] #=> String
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].via.network_function_groups #=> Array
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].via.network_function_groups[0].name #=> String
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].via.with_edge_overrides #=> Array
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].via.with_edge_overrides[0].edge_sets #=> Array
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].via.with_edge_overrides[0].edge_sets[0] #=> Array
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].via.with_edge_overrides[0].edge_sets[0][0] #=> String
    #   resp.core_network_changes[0].previous_values.service_insertion_actions[0].via.with_edge_overrides[0].use_edge #=> String
    #   resp.core_network_changes[0].previous_values.vpn_ecmp_support #=> Boolean
    #   resp.core_network_changes[0].previous_values.dns_support #=> Boolean
    #   resp.core_network_changes[0].previous_values.security_group_referencing_support #=> Boolean
    #   resp.core_network_changes[0].previous_values.routing_policy_direction #=> String, one of "inbound", "outbound"
    #   resp.core_network_changes[0].previous_values.routing_policy #=> String
    #   resp.core_network_changes[0].previous_values.peer_edge_locations #=> Array
    #   resp.core_network_changes[0].previous_values.peer_edge_locations[0] #=> String
    #   resp.core_network_changes[0].previous_values.attachment_id #=> String
    #   resp.core_network_changes[0].previous_values.routing_policy_association_details #=> Array
    #   resp.core_network_changes[0].previous_values.routing_policy_association_details[0].routing_policy_names #=> Array
    #   resp.core_network_changes[0].previous_values.routing_policy_association_details[0].routing_policy_names[0] #=> String
    #   resp.core_network_changes[0].previous_values.routing_policy_association_details[0].shared_segments #=> Array
    #   resp.core_network_changes[0].previous_values.routing_policy_association_details[0].shared_segments[0] #=> String
    #   resp.core_network_changes[0].previous_values.multipath_resilience.mode #=> String, one of "best-effort", "disabled"
    #   resp.core_network_changes[0].previous_values.multipath_resilience.edge_sets #=> Array
    #   resp.core_network_changes[0].previous_values.multipath_resilience.edge_sets[0] #=> Array
    #   resp.core_network_changes[0].previous_values.multipath_resilience.edge_sets[0][0] #=> String
    #   resp.core_network_changes[0].new_values.segment_name #=> String
    #   resp.core_network_changes[0].new_values.network_function_group_name #=> String
    #   resp.core_network_changes[0].new_values.edge_locations #=> Array
    #   resp.core_network_changes[0].new_values.edge_locations[0] #=> String
    #   resp.core_network_changes[0].new_values.asn #=> Integer
    #   resp.core_network_changes[0].new_values.cidr #=> String
    #   resp.core_network_changes[0].new_values.destination_identifier #=> String
    #   resp.core_network_changes[0].new_values.inside_cidr_blocks #=> Array
    #   resp.core_network_changes[0].new_values.inside_cidr_blocks[0] #=> String
    #   resp.core_network_changes[0].new_values.shared_segments #=> Array
    #   resp.core_network_changes[0].new_values.shared_segments[0] #=> String
    #   resp.core_network_changes[0].new_values.service_insertion_actions #=> Array
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].action #=> String, one of "send-via", "send-to"
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].mode #=> String, one of "dual-hop", "single-hop"
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].when_sent_to.when_sent_to_segments_list #=> Array
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].when_sent_to.when_sent_to_segments_list[0] #=> String
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].via.network_function_groups #=> Array
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].via.network_function_groups[0].name #=> String
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].via.with_edge_overrides #=> Array
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].via.with_edge_overrides[0].edge_sets #=> Array
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].via.with_edge_overrides[0].edge_sets[0] #=> Array
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].via.with_edge_overrides[0].edge_sets[0][0] #=> String
    #   resp.core_network_changes[0].new_values.service_insertion_actions[0].via.with_edge_overrides[0].use_edge #=> String
    #   resp.core_network_changes[0].new_values.vpn_ecmp_support #=> Boolean
    #   resp.core_network_changes[0].new_values.dns_support #=> Boolean
    #   resp.core_network_changes[0].new_values.security_group_referencing_support #=> Boolean
    #   resp.core_network_changes[0].new_values.routing_policy_direction #=> String, one of "inbound", "outbound"
    #   resp.core_network_changes[0].new_values.routing_policy #=> String
    #   resp.core_network_changes[0].new_values.peer_edge_locations #=> Array
    #   resp.core_network_changes[0].new_values.peer_edge_locations[0] #=> String
    #   resp.core_network_changes[0].new_values.attachment_id #=> String
    #   resp.core_network_changes[0].new_values.routing_policy_association_details #=> Array
    #   resp.core_network_changes[0].new_values.routing_policy_association_details[0].routing_policy_names #=> Array
    #   resp.core_network_changes[0].new_values.routing_policy_association_details[0].routing_policy_names[0] #=> String
    #   resp.core_network_changes[0].new_values.routing_policy_association_details[0].shared_segments #=> Array
    #   resp.core_network_changes[0].new_values.routing_policy_association_details[0].shared_segments[0] #=> String
    #   resp.core_network_changes[0].new_values.multipath_resilience.mode #=> String, one of "best-effort", "disabled"
    #   resp.core_network_changes[0].new_values.multipath_resilience.edge_sets #=> Array
    #   resp.core_network_changes[0].new_values.multipath_resilience.edge_sets[0] #=> Array
    #   resp.core_network_changes[0].new_values.multipath_resilience.edge_sets[0][0] #=> String
    #   resp.core_network_changes[0].identifier_path #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkChangeSet AWS API Documentation
    #
    # @overload get_core_network_change_set(params = {})
    # @param [Hash] params ({})
    def get_core_network_change_set(params = {}, options = {})
      req = build_request(:get_core_network_change_set, params)
      req.send_request(options)
    end

    # Returns details about a core network policy. You can get details about
    # your current live policy or any previous policy version.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [Integer] :policy_version_id
    #   The ID of a core network policy version.
    #
    # @option params [String] :alias
    #   The alias of a core network policy
    #
    # @return [Types::GetCoreNetworkPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCoreNetworkPolicyResponse#core_network_policy #core_network_policy} => Types::CoreNetworkPolicy
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_core_network_policy({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_version_id: 1,
    #     alias: "LIVE", # accepts LIVE, LATEST
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_policy.core_network_id #=> String
    #   resp.core_network_policy.policy_version_id #=> Integer
    #   resp.core_network_policy.alias #=> String, one of "LIVE", "LATEST"
    #   resp.core_network_policy.description #=> String
    #   resp.core_network_policy.created_at #=> Time
    #   resp.core_network_policy.change_set_state #=> String, one of "PENDING_GENERATION", "FAILED_GENERATION", "READY_TO_EXECUTE", "EXECUTING", "EXECUTION_SUCCEEDED", "OUT_OF_DATE"
    #   resp.core_network_policy.policy_errors #=> Array
    #   resp.core_network_policy.policy_errors[0].error_code #=> String
    #   resp.core_network_policy.policy_errors[0].message #=> String
    #   resp.core_network_policy.policy_errors[0].path #=> String
    #   resp.core_network_policy.policy_document #=> String
    #   resp.core_network_policy.dry_run_state #=> String, one of "PENDING", "AVAILABLE", "STALE", "FAILED"
    #   resp.core_network_policy.dry_run_updated_at #=> Time
    #   resp.core_network_policy.dry_run_failure_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkPolicy AWS API Documentation
    #
    # @overload get_core_network_policy(params = {})
    # @param [Hash] params ({})
    def get_core_network_policy(params = {}, options = {})
      req = build_request(:get_core_network_policy, params)
      req.send_request(options)
    end

    # Gets the association information for customer gateways that are
    # associated with devices and links in your global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :customer_gateway_arns
    #   One or more customer gateway Amazon Resource Names (ARNs). The maximum
    #   is 10.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetCustomerGatewayAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCustomerGatewayAssociationsResponse#customer_gateway_associations #customer_gateway_associations} => Array&lt;Types::CustomerGatewayAssociation&gt;
    #   * {Types::GetCustomerGatewayAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_customer_gateway_associations({
    #     global_network_id: "GlobalNetworkId", # required
    #     customer_gateway_arns: ["CustomerGatewayArn"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.customer_gateway_associations #=> Array
    #   resp.customer_gateway_associations[0].customer_gateway_arn #=> String
    #   resp.customer_gateway_associations[0].global_network_id #=> String
    #   resp.customer_gateway_associations[0].device_id #=> String
    #   resp.customer_gateway_associations[0].link_id #=> String
    #   resp.customer_gateway_associations[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCustomerGatewayAssociations AWS API Documentation
    #
    # @overload get_customer_gateway_associations(params = {})
    # @param [Hash] params ({})
    def get_customer_gateway_associations(params = {}, options = {})
      req = build_request(:get_customer_gateway_associations, params)
      req.send_request(options)
    end

    # Gets information about one or more of your devices in a global
    # network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :device_ids
    #   One or more device IDs. The maximum is 10.
    #
    # @option params [String] :site_id
    #   The ID of the site.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetDevicesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDevicesResponse#devices #devices} => Array&lt;Types::Device&gt;
    #   * {Types::GetDevicesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_devices({
    #     global_network_id: "GlobalNetworkId", # required
    #     device_ids: ["DeviceId"],
    #     site_id: "SiteId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.devices #=> Array
    #   resp.devices[0].device_id #=> String
    #   resp.devices[0].device_arn #=> String
    #   resp.devices[0].global_network_id #=> String
    #   resp.devices[0].aws_location.zone #=> String
    #   resp.devices[0].aws_location.subnet_arn #=> String
    #   resp.devices[0].description #=> String
    #   resp.devices[0].type #=> String
    #   resp.devices[0].vendor #=> String
    #   resp.devices[0].model #=> String
    #   resp.devices[0].serial_number #=> String
    #   resp.devices[0].location.address #=> String
    #   resp.devices[0].location.latitude #=> String
    #   resp.devices[0].location.longitude #=> String
    #   resp.devices[0].site_id #=> String
    #   resp.devices[0].created_at #=> Time
    #   resp.devices[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.devices[0].tags #=> Array
    #   resp.devices[0].tags[0].key #=> String
    #   resp.devices[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetDevices AWS API Documentation
    #
    # @overload get_devices(params = {})
    # @param [Hash] params ({})
    def get_devices(params = {}, options = {})
      req = build_request(:get_devices, params)
      req.send_request(options)
    end

    # Returns information about a specific Amazon Web Services Direct
    # Connect gateway attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the Direct Connect gateway attachment that you want to see
    #   details about.
    #
    # @return [Types::GetDirectConnectGatewayAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetDirectConnectGatewayAttachmentResponse#direct_connect_gateway_attachment #direct_connect_gateway_attachment} => Types::DirectConnectGatewayAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_direct_connect_gateway_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.direct_connect_gateway_attachment.attachment.core_network_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.core_network_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.owner_account_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.direct_connect_gateway_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.direct_connect_gateway_attachment.attachment.edge_location #=> String
    #   resp.direct_connect_gateway_attachment.attachment.edge_locations #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.edge_locations[0] #=> String
    #   resp.direct_connect_gateway_attachment.attachment.resource_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.segment_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.network_function_group_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.direct_connect_gateway_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.direct_connect_gateway_attachment.attachment.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.created_at #=> Time
    #   resp.direct_connect_gateway_attachment.attachment.updated_at #=> Time
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.direct_connect_gateway_attachment.direct_connect_gateway_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetDirectConnectGatewayAttachment AWS API Documentation
    #
    # @overload get_direct_connect_gateway_attachment(params = {})
    # @param [Hash] params ({})
    def get_direct_connect_gateway_attachment(params = {}, options = {})
      req = build_request(:get_direct_connect_gateway_attachment, params)
      req.send_request(options)
    end

    # Gets the link associations for a device or a link. Either the device
    # ID or the link ID must be specified.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [String] :device_id
    #   The ID of the device.
    #
    # @option params [String] :link_id
    #   The ID of the link.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetLinkAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetLinkAssociationsResponse#link_associations #link_associations} => Array&lt;Types::LinkAssociation&gt;
    #   * {Types::GetLinkAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_link_associations({
    #     global_network_id: "GlobalNetworkId", # required
    #     device_id: "DeviceId",
    #     link_id: "LinkId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.link_associations #=> Array
    #   resp.link_associations[0].global_network_id #=> String
    #   resp.link_associations[0].device_id #=> String
    #   resp.link_associations[0].link_id #=> String
    #   resp.link_associations[0].link_association_state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetLinkAssociations AWS API Documentation
    #
    # @overload get_link_associations(params = {})
    # @param [Hash] params ({})
    def get_link_associations(params = {}, options = {})
      req = build_request(:get_link_associations, params)
      req.send_request(options)
    end

    # Gets information about one or more links in a specified global
    # network.
    #
    # If you specify the site ID, you cannot specify the type or provider in
    # the same request. You can specify the type and provider in the same
    # request.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :link_ids
    #   One or more link IDs. The maximum is 10.
    #
    # @option params [String] :site_id
    #   The ID of the site.
    #
    # @option params [String] :type
    #   The link type.
    #
    # @option params [String] :provider
    #   The link provider.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetLinksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetLinksResponse#links #links} => Array&lt;Types::Link&gt;
    #   * {Types::GetLinksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_links({
    #     global_network_id: "GlobalNetworkId", # required
    #     link_ids: ["LinkId"],
    #     site_id: "SiteId",
    #     type: "ConstrainedString",
    #     provider: "ConstrainedString",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.links #=> Array
    #   resp.links[0].link_id #=> String
    #   resp.links[0].link_arn #=> String
    #   resp.links[0].global_network_id #=> String
    #   resp.links[0].site_id #=> String
    #   resp.links[0].description #=> String
    #   resp.links[0].type #=> String
    #   resp.links[0].bandwidth.upload_speed #=> Integer
    #   resp.links[0].bandwidth.download_speed #=> Integer
    #   resp.links[0].provider #=> String
    #   resp.links[0].created_at #=> Time
    #   resp.links[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.links[0].tags #=> Array
    #   resp.links[0].tags[0].key #=> String
    #   resp.links[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetLinks AWS API Documentation
    #
    # @overload get_links(params = {})
    # @param [Hash] params ({})
    def get_links(params = {}, options = {})
      req = build_request(:get_links, params)
      req.send_request(options)
    end

    # Gets the count of network resources, by resource type, for the
    # specified global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [String] :resource_type
    #   The resource type.
    #
    #   The following are the supported resource types for Direct Connect:
    #
    #   * `dxcon`
    #
    #   * `dx-gateway`
    #
    #   * `dx-vif`
    #
    #   The following are the supported resource types for Network Manager:
    #
    #   * `attachment`
    #
    #   * `connect-peer`
    #
    #   * `connection`
    #
    #   * `core-network`
    #
    #   * `device`
    #
    #   * `link`
    #
    #   * `peering`
    #
    #   * `site`
    #
    #   The following are the supported resource types for Amazon VPC:
    #
    #   * `customer-gateway`
    #
    #   * `transit-gateway`
    #
    #   * `transit-gateway-attachment`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `transit-gateway-route-table`
    #
    #   * `vpn-connection`
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetNetworkResourceCountsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkResourceCountsResponse#network_resource_counts #network_resource_counts} => Array&lt;Types::NetworkResourceCount&gt;
    #   * {Types::GetNetworkResourceCountsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_resource_counts({
    #     global_network_id: "GlobalNetworkId", # required
    #     resource_type: "ConstrainedString",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_resource_counts #=> Array
    #   resp.network_resource_counts[0].resource_type #=> String
    #   resp.network_resource_counts[0].count #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourceCounts AWS API Documentation
    #
    # @overload get_network_resource_counts(params = {})
    # @param [Hash] params ({})
    def get_network_resource_counts(params = {}, options = {})
      req = build_request(:get_network_resource_counts, params)
      req.send_request(options)
    end

    # Gets the network resource relationships for the specified global
    # network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [String] :registered_gateway_arn
    #   The ARN of the registered gateway.
    #
    # @option params [String] :aws_region
    #   The Amazon Web Services Region.
    #
    # @option params [String] :account_id
    #   The Amazon Web Services account ID.
    #
    # @option params [String] :resource_type
    #   The resource type.
    #
    #   The following are the supported resource types for Direct Connect:
    #
    #   * `dxcon`
    #
    #   * `dx-gateway`
    #
    #   * `dx-vif`
    #
    #   The following are the supported resource types for Network Manager:
    #
    #   * `attachment`
    #
    #   * `connect-peer`
    #
    #   * `connection`
    #
    #   * `core-network`
    #
    #   * `device`
    #
    #   * `link`
    #
    #   * `peering`
    #
    #   * `site`
    #
    #   The following are the supported resource types for Amazon VPC:
    #
    #   * `customer-gateway`
    #
    #   * `transit-gateway`
    #
    #   * `transit-gateway-attachment`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `transit-gateway-route-table`
    #
    #   * `vpn-connection`
    #
    # @option params [String] :resource_arn
    #   The ARN of the gateway.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetNetworkResourceRelationshipsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkResourceRelationshipsResponse#relationships #relationships} => Array&lt;Types::Relationship&gt;
    #   * {Types::GetNetworkResourceRelationshipsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_resource_relationships({
    #     global_network_id: "GlobalNetworkId", # required
    #     core_network_id: "CoreNetworkId",
    #     registered_gateway_arn: "ResourceArn",
    #     aws_region: "ExternalRegionCode",
    #     account_id: "AWSAccountId",
    #     resource_type: "ConstrainedString",
    #     resource_arn: "ResourceArn",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.relationships #=> Array
    #   resp.relationships[0].from #=> String
    #   resp.relationships[0].to #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourceRelationships AWS API Documentation
    #
    # @overload get_network_resource_relationships(params = {})
    # @param [Hash] params ({})
    def get_network_resource_relationships(params = {}, options = {})
      req = build_request(:get_network_resource_relationships, params)
      req.send_request(options)
    end

    # Describes the network resources for the specified global network.
    #
    # The results include information from the corresponding Describe call
    # for the resource, minus any sensitive information such as pre-shared
    # keys.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [String] :registered_gateway_arn
    #   The ARN of the gateway.
    #
    # @option params [String] :aws_region
    #   The Amazon Web Services Region.
    #
    # @option params [String] :account_id
    #   The Amazon Web Services account ID.
    #
    # @option params [String] :resource_type
    #   The resource type.
    #
    #   The following are the supported resource types for Direct Connect:
    #
    #   * `dxcon`
    #
    #   * `dx-gateway`
    #
    #   * `dx-vif`
    #
    #   The following are the supported resource types for Network Manager:
    #
    #   * `attachment`
    #
    #   * `connect-peer`
    #
    #   * `connection`
    #
    #   * `core-network`
    #
    #   * `device`
    #
    #   * `link`
    #
    #   * `peering`
    #
    #   * `site`
    #
    #   The following are the supported resource types for Amazon VPC:
    #
    #   * `customer-gateway`
    #
    #   * `transit-gateway`
    #
    #   * `transit-gateway-attachment`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `transit-gateway-route-table`
    #
    #   * `vpn-connection`
    #
    # @option params [String] :resource_arn
    #   The ARN of the resource.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetNetworkResourcesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkResourcesResponse#network_resources #network_resources} => Array&lt;Types::NetworkResource&gt;
    #   * {Types::GetNetworkResourcesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_resources({
    #     global_network_id: "GlobalNetworkId", # required
    #     core_network_id: "CoreNetworkId",
    #     registered_gateway_arn: "ResourceArn",
    #     aws_region: "ExternalRegionCode",
    #     account_id: "AWSAccountId",
    #     resource_type: "ConstrainedString",
    #     resource_arn: "ResourceArn",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_resources #=> Array
    #   resp.network_resources[0].registered_gateway_arn #=> String
    #   resp.network_resources[0].core_network_id #=> String
    #   resp.network_resources[0].aws_region #=> String
    #   resp.network_resources[0].account_id #=> String
    #   resp.network_resources[0].resource_type #=> String
    #   resp.network_resources[0].resource_id #=> String
    #   resp.network_resources[0].resource_arn #=> String
    #   resp.network_resources[0].definition #=> String
    #   resp.network_resources[0].definition_timestamp #=> Time
    #   resp.network_resources[0].tags #=> Array
    #   resp.network_resources[0].tags[0].key #=> String
    #   resp.network_resources[0].tags[0].value #=> String
    #   resp.network_resources[0].metadata #=> Hash
    #   resp.network_resources[0].metadata["ConstrainedString"] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResources AWS API Documentation
    #
    # @overload get_network_resources(params = {})
    # @param [Hash] params ({})
    def get_network_resources(params = {}, options = {})
      req = build_request(:get_network_resources, params)
      req.send_request(options)
    end

    # Gets the network routes of the specified global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, Types::RouteTableIdentifier] :route_table_identifier
    #   The ID of the route table.
    #
    # @option params [Array<String>] :exact_cidr_matches
    #   An exact CIDR block.
    #
    # @option params [Array<String>] :longest_prefix_matches
    #   The most specific route that matches the traffic (longest prefix
    #   match).
    #
    # @option params [Array<String>] :subnet_of_matches
    #   The routes with a subnet that match the specified CIDR filter.
    #
    # @option params [Array<String>] :supernet_of_matches
    #   The routes with a CIDR that encompasses the CIDR filter. Example: If
    #   you specify 10.0.1.0/30, then the result returns 10.0.1.0/29.
    #
    # @option params [Array<String>] :prefix_list_ids
    #   The IDs of the prefix lists.
    #
    # @option params [Array<String>] :states
    #   The route states.
    #
    # @option params [Array<String>] :types
    #   The route types.
    #
    # @option params [Hash<String,Array>] :destination_filters
    #   Filter by route table destination. Possible Values:
    #   TRANSIT\_GATEWAY\_ATTACHMENT\_ID, RESOURCE\_ID, or RESOURCE\_TYPE.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetNetworkRoutesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkRoutesResponse#route_table_arn #route_table_arn} => String
    #   * {Types::GetNetworkRoutesResponse#core_network_segment_edge #core_network_segment_edge} => Types::CoreNetworkSegmentEdgeIdentifier
    #   * {Types::GetNetworkRoutesResponse#core_network_network_function_group #core_network_network_function_group} => Types::CoreNetworkNetworkFunctionGroupIdentifier
    #   * {Types::GetNetworkRoutesResponse#route_table_type #route_table_type} => String
    #   * {Types::GetNetworkRoutesResponse#route_table_timestamp #route_table_timestamp} => Time
    #   * {Types::GetNetworkRoutesResponse#network_routes #network_routes} => Array&lt;Types::NetworkRoute&gt;
    #   * {Types::GetNetworkRoutesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_routes({
    #     global_network_id: "GlobalNetworkId", # required
    #     route_table_identifier: { # required
    #       transit_gateway_route_table_arn: "TransitGatewayRouteTableArn",
    #       core_network_segment_edge: {
    #         core_network_id: "CoreNetworkId",
    #         segment_name: "ConstrainedString",
    #         edge_location: "ExternalRegionCode",
    #       },
    #       core_network_network_function_group: {
    #         core_network_id: "CoreNetworkId",
    #         network_function_group_name: "ConstrainedString",
    #         edge_location: "ExternalRegionCode",
    #       },
    #     },
    #     exact_cidr_matches: ["ConstrainedString"],
    #     longest_prefix_matches: ["ConstrainedString"],
    #     subnet_of_matches: ["ConstrainedString"],
    #     supernet_of_matches: ["ConstrainedString"],
    #     prefix_list_ids: ["ConstrainedString"],
    #     states: ["ACTIVE"], # accepts ACTIVE, BLACKHOLE, PENDING_DEPLOYMENT
    #     types: ["PROPAGATED"], # accepts PROPAGATED, STATIC, SYSTEM
    #     destination_filters: {
    #       "FilterName" => ["FilterValue"],
    #     },
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.route_table_arn #=> String
    #   resp.core_network_segment_edge.core_network_id #=> String
    #   resp.core_network_segment_edge.segment_name #=> String
    #   resp.core_network_segment_edge.edge_location #=> String
    #   resp.core_network_network_function_group.core_network_id #=> String
    #   resp.core_network_network_function_group.network_function_group_name #=> String
    #   resp.core_network_network_function_group.edge_location #=> String
    #   resp.route_table_type #=> String, one of "TRANSIT_GATEWAY_ROUTE_TABLE", "CORE_NETWORK_SEGMENT", "NETWORK_FUNCTION_GROUP"
    #   resp.route_table_timestamp #=> Time
    #   resp.network_routes #=> Array
    #   resp.network_routes[0].destination_cidr_block #=> String
    #   resp.network_routes[0].destinations #=> Array
    #   resp.network_routes[0].destinations[0].core_network_attachment_id #=> String
    #   resp.network_routes[0].destinations[0].transit_gateway_attachment_id #=> String
    #   resp.network_routes[0].destinations[0].segment_name #=> String
    #   resp.network_routes[0].destinations[0].network_function_group_name #=> String
    #   resp.network_routes[0].destinations[0].edge_location #=> String
    #   resp.network_routes[0].destinations[0].resource_type #=> String
    #   resp.network_routes[0].destinations[0].resource_id #=> String
    #   resp.network_routes[0].prefix_list_id #=> String
    #   resp.network_routes[0].state #=> String, one of "ACTIVE", "BLACKHOLE", "PENDING_DEPLOYMENT"
    #   resp.network_routes[0].type #=> String, one of "PROPAGATED", "STATIC", "SYSTEM"
    #   resp.network_routes[0].is_overlapping_route #=> Boolean
    #   resp.network_routes[0].dry_run_change_state #=> String, one of "ADDED", "REMOVED", "UPDATED", "NO_CHANGES"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkRoutes AWS API Documentation
    #
    # @overload get_network_routes(params = {})
    # @param [Hash] params ({})
    def get_network_routes(params = {}, options = {})
      req = build_request(:get_network_routes, params)
      req.send_request(options)
    end

    # Returns information about a network scope.
    #
    # @option params [required, String] :network_scope_id
    #   The ID of the network scope to describe.
    #
    # @return [Types::GetNetworkScopeResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkScopeResponse#network_scope #network_scope} => Types::NetworkScope
    #
    #
    # @example Example: Example – Getting a network scope
    #
    #   resp = client.get_network_scope({
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scope: {
    #       access_mode: "ACCOUNTS", 
    #       created_at: Time.parse("2026-12-02T17:00:00Z"), 
    #       name: "production-network", 
    #       network_scope_arn: "arn:aws:networkmanager:us-east-1:111122223333:network-scope/network-scope-0123456789abcdef0", 
    #       network_scope_id: "network-scope-0123456789abcdef0", 
    #       network_scope_regions: [
    #         "us-east-1", 
    #         "us-west-2", 
    #       ], 
    #       state: "AVAILABLE", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_scope({
    #     network_scope_id: "NetworkScopeId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scope.network_scope_id #=> String
    #   resp.network_scope.network_scope_arn #=> String
    #   resp.network_scope.name #=> String
    #   resp.network_scope.access_mode #=> String, one of "ACCOUNTS", "ORGANIZATIONS"
    #   resp.network_scope.network_scope_regions #=> Array
    #   resp.network_scope.network_scope_regions[0] #=> String
    #   resp.network_scope.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED", "FAILED"
    #   resp.network_scope.state_reason.code #=> String, one of "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NETWORK_SECURITY_ANALYSIS_SERVICE_ACCESS_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_TYPE_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "PRINCIPALS_NOT_FULLY_COVERED"
    #   resp.network_scope.state_reason.message #=> String
    #   resp.network_scope.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkScope AWS API Documentation
    #
    # @overload get_network_scope(params = {})
    # @param [Hash] params ({})
    def get_network_scope(params = {}, options = {})
      req = build_request(:get_network_scope, params)
      req.send_request(options)
    end

    # Gets the network telemetry of the specified global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [String] :registered_gateway_arn
    #   The ARN of the gateway.
    #
    # @option params [String] :aws_region
    #   The Amazon Web Services Region.
    #
    # @option params [String] :account_id
    #   The Amazon Web Services account ID.
    #
    # @option params [String] :resource_type
    #   The resource type. The following are the supported resource types:
    #
    #   * `connect-peer`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `vpn-connection`
    #
    # @option params [String] :resource_arn
    #   The ARN of the resource.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetNetworkTelemetryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNetworkTelemetryResponse#network_telemetry #network_telemetry} => Array&lt;Types::NetworkTelemetry&gt;
    #   * {Types::GetNetworkTelemetryResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_network_telemetry({
    #     global_network_id: "GlobalNetworkId", # required
    #     core_network_id: "CoreNetworkId",
    #     registered_gateway_arn: "ResourceArn",
    #     aws_region: "ExternalRegionCode",
    #     account_id: "AWSAccountId",
    #     resource_type: "ConstrainedString",
    #     resource_arn: "ResourceArn",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_telemetry #=> Array
    #   resp.network_telemetry[0].registered_gateway_arn #=> String
    #   resp.network_telemetry[0].core_network_id #=> String
    #   resp.network_telemetry[0].aws_region #=> String
    #   resp.network_telemetry[0].account_id #=> String
    #   resp.network_telemetry[0].resource_type #=> String
    #   resp.network_telemetry[0].resource_id #=> String
    #   resp.network_telemetry[0].resource_arn #=> String
    #   resp.network_telemetry[0].address #=> String
    #   resp.network_telemetry[0].health.type #=> String, one of "BGP", "IPSEC"
    #   resp.network_telemetry[0].health.status #=> String, one of "UP", "DOWN"
    #   resp.network_telemetry[0].health.timestamp #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkTelemetry AWS API Documentation
    #
    # @overload get_network_telemetry(params = {})
    # @param [Hash] params ({})
    def get_network_telemetry(params = {}, options = {})
      req = build_request(:get_network_telemetry, params)
      req.send_request(options)
    end

    # Returns information about a resource policy.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource.
    #
    # @return [Types::GetResourcePolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetResourcePolicyResponse#policy_document #policy_document} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_resource_policy({
    #     resource_arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.policy_document #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetResourcePolicy AWS API Documentation
    #
    # @overload get_resource_policy(params = {})
    # @param [Hash] params ({})
    def get_resource_policy(params = {}, options = {})
      req = build_request(:get_resource_policy, params)
      req.send_request(options)
    end

    # Gets information about the specified route analysis.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :route_analysis_id
    #   The ID of the route analysis.
    #
    # @return [Types::GetRouteAnalysisResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRouteAnalysisResponse#route_analysis #route_analysis} => Types::RouteAnalysis
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_route_analysis({
    #     global_network_id: "GlobalNetworkId", # required
    #     route_analysis_id: "ConstrainedString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.route_analysis.global_network_id #=> String
    #   resp.route_analysis.owner_account_id #=> String
    #   resp.route_analysis.route_analysis_id #=> String
    #   resp.route_analysis.start_timestamp #=> Time
    #   resp.route_analysis.status #=> String, one of "RUNNING", "COMPLETED", "FAILED"
    #   resp.route_analysis.source.transit_gateway_attachment_arn #=> String
    #   resp.route_analysis.source.transit_gateway_arn #=> String
    #   resp.route_analysis.source.ip_address #=> String
    #   resp.route_analysis.destination.transit_gateway_attachment_arn #=> String
    #   resp.route_analysis.destination.transit_gateway_arn #=> String
    #   resp.route_analysis.destination.ip_address #=> String
    #   resp.route_analysis.include_return_path #=> Boolean
    #   resp.route_analysis.use_middleboxes #=> Boolean
    #   resp.route_analysis.forward_path.completion_status.result_code #=> String, one of "CONNECTED", "NOT_CONNECTED"
    #   resp.route_analysis.forward_path.completion_status.reason_code #=> String, one of "TRANSIT_GATEWAY_ATTACHMENT_NOT_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_NOT_IN_TRANSIT_GATEWAY", "CYCLIC_PATH_DETECTED", "TRANSIT_GATEWAY_ATTACHMENT_STABLE_ROUTE_TABLE_NOT_FOUND", "ROUTE_NOT_FOUND", "BLACKHOLE_ROUTE_FOR_DESTINATION_FOUND", "INACTIVE_ROUTE_FOR_DESTINATION_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_ATTACH_ARN_NO_MATCH", "MAX_HOPS_EXCEEDED", "POSSIBLE_MIDDLEBOX", "NO_DESTINATION_ARN_PROVIDED"
    #   resp.route_analysis.forward_path.completion_status.reason_context #=> Hash
    #   resp.route_analysis.forward_path.completion_status.reason_context["ReasonContextKey"] #=> String
    #   resp.route_analysis.forward_path.path #=> Array
    #   resp.route_analysis.forward_path.path[0].sequence #=> Integer
    #   resp.route_analysis.forward_path.path[0].resource.registered_gateway_arn #=> String
    #   resp.route_analysis.forward_path.path[0].resource.resource_arn #=> String
    #   resp.route_analysis.forward_path.path[0].resource.resource_type #=> String
    #   resp.route_analysis.forward_path.path[0].resource.definition #=> String
    #   resp.route_analysis.forward_path.path[0].resource.name_tag #=> String
    #   resp.route_analysis.forward_path.path[0].resource.is_middlebox #=> Boolean
    #   resp.route_analysis.forward_path.path[0].destination_cidr_block #=> String
    #   resp.route_analysis.return_path.completion_status.result_code #=> String, one of "CONNECTED", "NOT_CONNECTED"
    #   resp.route_analysis.return_path.completion_status.reason_code #=> String, one of "TRANSIT_GATEWAY_ATTACHMENT_NOT_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_NOT_IN_TRANSIT_GATEWAY", "CYCLIC_PATH_DETECTED", "TRANSIT_GATEWAY_ATTACHMENT_STABLE_ROUTE_TABLE_NOT_FOUND", "ROUTE_NOT_FOUND", "BLACKHOLE_ROUTE_FOR_DESTINATION_FOUND", "INACTIVE_ROUTE_FOR_DESTINATION_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_ATTACH_ARN_NO_MATCH", "MAX_HOPS_EXCEEDED", "POSSIBLE_MIDDLEBOX", "NO_DESTINATION_ARN_PROVIDED"
    #   resp.route_analysis.return_path.completion_status.reason_context #=> Hash
    #   resp.route_analysis.return_path.completion_status.reason_context["ReasonContextKey"] #=> String
    #   resp.route_analysis.return_path.path #=> Array
    #   resp.route_analysis.return_path.path[0].sequence #=> Integer
    #   resp.route_analysis.return_path.path[0].resource.registered_gateway_arn #=> String
    #   resp.route_analysis.return_path.path[0].resource.resource_arn #=> String
    #   resp.route_analysis.return_path.path[0].resource.resource_type #=> String
    #   resp.route_analysis.return_path.path[0].resource.definition #=> String
    #   resp.route_analysis.return_path.path[0].resource.name_tag #=> String
    #   resp.route_analysis.return_path.path[0].resource.is_middlebox #=> Boolean
    #   resp.route_analysis.return_path.path[0].destination_cidr_block #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetRouteAnalysis AWS API Documentation
    #
    # @overload get_route_analysis(params = {})
    # @param [Hash] params ({})
    def get_route_analysis(params = {}, options = {})
      req = build_request(:get_route_analysis, params)
      req.send_request(options)
    end

    # Returns information about a site-to-site VPN attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment.
    #
    # @return [Types::GetSiteToSiteVpnAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSiteToSiteVpnAttachmentResponse#site_to_site_vpn_attachment #site_to_site_vpn_attachment} => Types::SiteToSiteVpnAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_site_to_site_vpn_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.site_to_site_vpn_attachment.attachment.core_network_id #=> String
    #   resp.site_to_site_vpn_attachment.attachment.core_network_arn #=> String
    #   resp.site_to_site_vpn_attachment.attachment.attachment_id #=> String
    #   resp.site_to_site_vpn_attachment.attachment.owner_account_id #=> String
    #   resp.site_to_site_vpn_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.site_to_site_vpn_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.site_to_site_vpn_attachment.attachment.edge_location #=> String
    #   resp.site_to_site_vpn_attachment.attachment.edge_locations #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.edge_locations[0] #=> String
    #   resp.site_to_site_vpn_attachment.attachment.resource_arn #=> String
    #   resp.site_to_site_vpn_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.site_to_site_vpn_attachment.attachment.segment_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.network_function_group_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.site_to_site_vpn_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.site_to_site_vpn_attachment.attachment.tags #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.tags[0].key #=> String
    #   resp.site_to_site_vpn_attachment.attachment.tags[0].value #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.site_to_site_vpn_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.site_to_site_vpn_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.site_to_site_vpn_attachment.attachment.created_at #=> Time
    #   resp.site_to_site_vpn_attachment.attachment.updated_at #=> Time
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors #=> Array
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.site_to_site_vpn_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.site_to_site_vpn_attachment.vpn_connection_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSiteToSiteVpnAttachment AWS API Documentation
    #
    # @overload get_site_to_site_vpn_attachment(params = {})
    # @param [Hash] params ({})
    def get_site_to_site_vpn_attachment(params = {}, options = {})
      req = build_request(:get_site_to_site_vpn_attachment, params)
      req.send_request(options)
    end

    # Gets information about one or more of your sites in a global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :site_ids
    #   One or more site IDs. The maximum is 10.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetSitesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSitesResponse#sites #sites} => Array&lt;Types::Site&gt;
    #   * {Types::GetSitesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_sites({
    #     global_network_id: "GlobalNetworkId", # required
    #     site_ids: ["SiteId"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.sites #=> Array
    #   resp.sites[0].site_id #=> String
    #   resp.sites[0].site_arn #=> String
    #   resp.sites[0].global_network_id #=> String
    #   resp.sites[0].description #=> String
    #   resp.sites[0].location.address #=> String
    #   resp.sites[0].location.latitude #=> String
    #   resp.sites[0].location.longitude #=> String
    #   resp.sites[0].created_at #=> Time
    #   resp.sites[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.sites[0].tags #=> Array
    #   resp.sites[0].tags[0].key #=> String
    #   resp.sites[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSites AWS API Documentation
    #
    # @overload get_sites(params = {})
    # @param [Hash] params ({})
    def get_sites(params = {}, options = {})
      req = build_request(:get_sites, params)
      req.send_request(options)
    end

    # Returns information about an SSE connect, including its state, link
    # status, Regions, and peer health.
    #
    # @option params [required, String] :sse_connect_id
    #   The ID of the SSE connect.
    #
    # @return [Types::GetSseConnectResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSseConnectResponse#sse_connect #sse_connect} => Types::SseConnect
    #
    #
    # @example Example: To get an SSE connect
    #
    #   # The following example returns an SSE connect that is linked to the SSE provider and has an attachment in aa-example-1.
    #
    #   resp = client.get_sse_connect({
    #     sse_connect_id: "sse-connect-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect: {
    #       attachment_regions: [
    #         {
    #           region_name: "aa-example-1", 
    #         }, 
    #       ], 
    #       description: "Branch internet egress", 
    #       partner_link_status: "LINKED", 
    #       sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #       sse_connect_id: "sse-connect-1234567890abcdef0", 
    #       sse_regions: [
    #         {
    #           peer_health_status: "HEALTHY", 
    #           region_name: "aa-example-1", 
    #         }, 
    #         {
    #           peer_health_status: "HEALTHY", 
    #           region_name: "aa-example-2", 
    #         }, 
    #       ], 
    #       sse_vendor: "PALO_ALTO", 
    #       state: "AVAILABLE", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_sse_connect({
    #     sse_connect_id: "SseConnectId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect.sse_connect_id #=> String
    #   resp.sse_connect.sse_connect_arn #=> String
    #   resp.sse_connect.description #=> String
    #   resp.sse_connect.sse_regions #=> Array
    #   resp.sse_connect.sse_regions[0].region_name #=> String
    #   resp.sse_connect.sse_regions[0].peer_health_status #=> String, one of "HEALTHY", "UNHEALTHY"
    #   resp.sse_connect.attachment_regions #=> Array
    #   resp.sse_connect.attachment_regions[0].region_name #=> String
    #   resp.sse_connect.sse_vendor #=> String
    #   resp.sse_connect.state #=> String, one of "CREATING", "AVAILABLE", "UPDATING", "FAILED", "DELETING", "DELETED"
    #   resp.sse_connect.partner_link_status #=> String, one of "PENDING", "LINKED", "NOT_LINKED"
    #   resp.sse_connect.created_at #=> Time
    #   resp.sse_connect.updated_at #=> Time
    #   resp.sse_connect.tags #=> Array
    #   resp.sse_connect.tags[0].key #=> String
    #   resp.sse_connect.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnect AWS API Documentation
    #
    # @overload get_sse_connect(params = {})
    # @param [Hash] params ({})
    def get_sse_connect(params = {}, options = {})
      req = build_request(:get_sse_connect, params)
      req.send_request(options)
    end

    # Returns information about an attachment between an SSE connect and a
    # Cloud WAN core network.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment.
    #
    # @return [Types::GetSseConnectAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSseConnectAttachmentResponse#sse_connect_attachment #sse_connect_attachment} => Types::SseConnectAttachment
    #
    #
    # @example Example: To get an SSE connect core network attachment
    #
    #   # The following example returns an attachment between an SSE connect and a Cloud WAN core network.
    #
    #   resp = client.get_sse_connect_attachment({
    #     attachment_id: "attachment-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect_attachment: {
    #       attachment: {
    #         attachment_id: "attachment-1234567890abcdef0", 
    #         core_network_id: "core-network-1234567890abcdef0", 
    #         owner_account_id: "111122223333", 
    #         state: "AVAILABLE", 
    #       }, 
    #       sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_sse_connect_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect_attachment.attachment.core_network_id #=> String
    #   resp.sse_connect_attachment.attachment.core_network_arn #=> String
    #   resp.sse_connect_attachment.attachment.attachment_id #=> String
    #   resp.sse_connect_attachment.attachment.owner_account_id #=> String
    #   resp.sse_connect_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.sse_connect_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.sse_connect_attachment.attachment.edge_location #=> String
    #   resp.sse_connect_attachment.attachment.edge_locations #=> Array
    #   resp.sse_connect_attachment.attachment.edge_locations[0] #=> String
    #   resp.sse_connect_attachment.attachment.resource_arn #=> String
    #   resp.sse_connect_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.sse_connect_attachment.attachment.segment_name #=> String
    #   resp.sse_connect_attachment.attachment.network_function_group_name #=> String
    #   resp.sse_connect_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.sse_connect_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.sse_connect_attachment.attachment.tags #=> Array
    #   resp.sse_connect_attachment.attachment.tags[0].key #=> String
    #   resp.sse_connect_attachment.attachment.tags[0].value #=> String
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.sse_connect_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.sse_connect_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.sse_connect_attachment.attachment.created_at #=> Time
    #   resp.sse_connect_attachment.attachment.updated_at #=> Time
    #   resp.sse_connect_attachment.attachment.last_modification_errors #=> Array
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.sse_connect_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.sse_connect_attachment.sse_connect_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectAttachment AWS API Documentation
    #
    # @overload get_sse_connect_attachment(params = {})
    # @param [Hash] params ({})
    def get_sse_connect_attachment(params = {}, options = {})
      req = build_request(:get_sse_connect_attachment, params)
      req.send_request(options)
    end

    # Lists the routes of an SSE connect in a Region. You can filter the
    # routes by destination CIDR block or by route destination. Results are
    # paginated. Use the `NextToken` parameter to retrieve additional
    # results.
    #
    # @option params [required, String] :sse_connect_id
    #   The ID of the SSE connect.
    #
    # @option params [required, String] :region_name
    #   The Region to return routes for. The Region must be one of the Regions
    #   of the SSE connect or a Region where the SSE connect has an
    #   attachment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @option params [Hash<String,Array>] :destination_filters
    #   Filters the routes by route destination. A route matches a filter if
    #   any of its destinations has one of the filter values. If you specify
    #   more than one filter, a route must match all of them. The following
    #   filters are supported:
    #
    #   * `sse-connect-transit-gateway-attachment-id` – The ID of an SSE
    #     connect transit gateway attachment.
    #
    #   * `sse-connect-core-network-attachment-id` – The ID of an SSE connect
    #     core network attachment.
    #
    #   * `sse-region` – The Region of the SSE provider destination.
    #
    #   * `sse-vendor` – The SSE provider of the destination.
    #
    #   * `sse-route-type` – The type of SSE provider route, `DEFAULT` or
    #     `SNAT`.
    #
    # @option params [Array<String>] :exact_cidr_matches
    #   Returns only the routes whose destination CIDR block exactly matches
    #   one of these CIDR blocks.
    #
    # @return [Types::GetSseConnectRoutesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSseConnectRoutesResponse#routes #routes} => Array&lt;Types::SseConnectRoute&gt;
    #   * {Types::GetSseConnectRoutesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To get the routes of an SSE connect
    #
    #   # The following example returns the routes of an SSE connect in aa-example-1. Traffic from the attached network uses the
    #   # default route to reach the SSE provider. Traffic from the SSE provider uses the 10.0.0.0/16 route to reach the attached
    #   # transit gateway.
    #
    #   resp = client.get_sse_connect_routes({
    #     region_name: "aa-example-1", 
    #     sse_connect_id: "sse-connect-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     routes: [
    #       {
    #         destination_cidr_block: "0.0.0.0/0", 
    #         destinations: [
    #           {
    #             sse_destination: {
    #               sse_region: "aa-example-1", 
    #               sse_route_type: "DEFAULT", 
    #               sse_vendor: "PALO_ALTO", 
    #             }, 
    #           }, 
    #         ], 
    #         source: "ATTACHED_NETWORK", 
    #       }, 
    #       {
    #         destination_cidr_block: "10.0.0.0/16", 
    #         destinations: [
    #           {
    #             transit_gateway_destination: {
    #               sse_connect_transit_gateway_attachment_id: "sse-connect-tgw-attach-1234567890abcdef0", 
    #             }, 
    #           }, 
    #         ], 
    #         source: "SSE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_sse_connect_routes({
    #     sse_connect_id: "SseConnectId", # required
    #     region_name: "ExternalRegionCode", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     destination_filters: {
    #       "FilterName" => ["FilterValue"],
    #     },
    #     exact_cidr_matches: ["ConstrainedString"],
    #   })
    #
    # @example Response structure
    #
    #   resp.routes #=> Array
    #   resp.routes[0].destination_cidr_block #=> String
    #   resp.routes[0].destinations #=> Array
    #   resp.routes[0].destinations[0].sse_destination.sse_region #=> String
    #   resp.routes[0].destinations[0].sse_destination.sse_vendor #=> String
    #   resp.routes[0].destinations[0].sse_destination.sse_route_type #=> String, one of "SNAT", "DEFAULT"
    #   resp.routes[0].destinations[0].transit_gateway_destination.sse_connect_transit_gateway_attachment_id #=> String
    #   resp.routes[0].destinations[0].core_network_destination.sse_connect_core_network_attachment_id #=> String
    #   resp.routes[0].source #=> String, one of "SSE", "ATTACHED_NETWORK"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectRoutes AWS API Documentation
    #
    # @overload get_sse_connect_routes(params = {})
    # @param [Hash] params ({})
    def get_sse_connect_routes(params = {}, options = {})
      req = build_request(:get_sse_connect_routes, params)
      req.send_request(options)
    end

    # Returns information about an SSE connect transit gateway attachment,
    # including the ID of the underlying transit gateway attachment.
    #
    # @option params [required, String] :sse_connect_transit_gateway_attachment_id
    #   The ID of the SSE connect transit gateway attachment.
    #
    # @return [Types::GetSseConnectTransitGatewayAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetSseConnectTransitGatewayAttachmentResponse#sse_connect_transit_gateway_attachment #sse_connect_transit_gateway_attachment} => Types::SseConnectTransitGatewayAttachment
    #
    #
    # @example Example: To get an SSE connect transit gateway attachment
    #
    #   # The following example returns an SSE connect transit gateway attachment that is waiting for the transit gateway owner to
    #   # accept it.
    #
    #   resp = client.get_sse_connect_transit_gateway_attachment({
    #     sse_connect_transit_gateway_attachment_id: "sse-connect-tgw-attach-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect_transit_gateway_attachment: {
    #       owner_account_id: "111122223333", 
    #       sse_connect_id: "sse-connect-1234567890abcdef0", 
    #       sse_connect_transit_gateway_attachment_arn: "arn:aws:networkmanager::111122223333:sse-connect-tgw-attachment/sse-connect-tgw-attach-1234567890abcdef0", 
    #       sse_connect_transit_gateway_attachment_id: "sse-connect-tgw-attach-1234567890abcdef0", 
    #       state: "PENDING_ATTACHMENT_ACCEPTANCE", 
    #       transit_gateway_arn: "arn:aws:ec2:aa-example-1:444455556666:transit-gateway/tgw-1234567890abcdef0", 
    #       transit_gateway_attachment_id: "tgw-attach-1234567890abcdef0", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_sse_connect_transit_gateway_attachment({
    #     sse_connect_transit_gateway_attachment_id: "SseConnectTransitGatewayAttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_transit_gateway_attachment_arn #=> String
    #   resp.sse_connect_transit_gateway_attachment.sse_connect_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.owner_account_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.transit_gateway_arn #=> String
    #   resp.sse_connect_transit_gateway_attachment.transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachment.state #=> String, one of "CREATING", "PENDING_ATTACHMENT_ACCEPTANCE", "AVAILABLE", "UPDATING", "FAILED", "REJECTED", "DELETING", "DELETED"
    #   resp.sse_connect_transit_gateway_attachment.state_reason.code #=> String, one of "TRANSIT_GATEWAY_OWNER_REJECTED"
    #   resp.sse_connect_transit_gateway_attachment.state_reason.message #=> String
    #   resp.sse_connect_transit_gateway_attachment.created_at #=> Time
    #   resp.sse_connect_transit_gateway_attachment.updated_at #=> Time
    #   resp.sse_connect_transit_gateway_attachment.tags #=> Array
    #   resp.sse_connect_transit_gateway_attachment.tags[0].key #=> String
    #   resp.sse_connect_transit_gateway_attachment.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectTransitGatewayAttachment AWS API Documentation
    #
    # @overload get_sse_connect_transit_gateway_attachment(params = {})
    # @param [Hash] params ({})
    def get_sse_connect_transit_gateway_attachment(params = {}, options = {})
      req = build_request(:get_sse_connect_transit_gateway_attachment, params)
      req.send_request(options)
    end

    # Gets information about one or more of your transit gateway Connect
    # peer associations in a global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :transit_gateway_connect_peer_arns
    #   One or more transit gateway Connect peer Amazon Resource Names (ARNs).
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetTransitGatewayConnectPeerAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTransitGatewayConnectPeerAssociationsResponse#transit_gateway_connect_peer_associations #transit_gateway_connect_peer_associations} => Array&lt;Types::TransitGatewayConnectPeerAssociation&gt;
    #   * {Types::GetTransitGatewayConnectPeerAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_transit_gateway_connect_peer_associations({
    #     global_network_id: "GlobalNetworkId", # required
    #     transit_gateway_connect_peer_arns: ["TransitGatewayConnectPeerArn"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_connect_peer_associations #=> Array
    #   resp.transit_gateway_connect_peer_associations[0].transit_gateway_connect_peer_arn #=> String
    #   resp.transit_gateway_connect_peer_associations[0].global_network_id #=> String
    #   resp.transit_gateway_connect_peer_associations[0].device_id #=> String
    #   resp.transit_gateway_connect_peer_associations[0].link_id #=> String
    #   resp.transit_gateway_connect_peer_associations[0].state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayConnectPeerAssociations AWS API Documentation
    #
    # @overload get_transit_gateway_connect_peer_associations(params = {})
    # @param [Hash] params ({})
    def get_transit_gateway_connect_peer_associations(params = {}, options = {})
      req = build_request(:get_transit_gateway_connect_peer_associations, params)
      req.send_request(options)
    end

    # Returns information about a transit gateway peer.
    #
    # @option params [required, String] :peering_id
    #   The ID of the peering request.
    #
    # @return [Types::GetTransitGatewayPeeringResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTransitGatewayPeeringResponse#transit_gateway_peering #transit_gateway_peering} => Types::TransitGatewayPeering
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_transit_gateway_peering({
    #     peering_id: "PeeringId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_peering.peering.core_network_id #=> String
    #   resp.transit_gateway_peering.peering.core_network_arn #=> String
    #   resp.transit_gateway_peering.peering.peering_id #=> String
    #   resp.transit_gateway_peering.peering.owner_account_id #=> String
    #   resp.transit_gateway_peering.peering.peering_type #=> String, one of "TRANSIT_GATEWAY"
    #   resp.transit_gateway_peering.peering.state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.transit_gateway_peering.peering.edge_location #=> String
    #   resp.transit_gateway_peering.peering.resource_arn #=> String
    #   resp.transit_gateway_peering.peering.tags #=> Array
    #   resp.transit_gateway_peering.peering.tags[0].key #=> String
    #   resp.transit_gateway_peering.peering.tags[0].value #=> String
    #   resp.transit_gateway_peering.peering.created_at #=> Time
    #   resp.transit_gateway_peering.peering.last_modification_errors #=> Array
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].code #=> String, one of "TRANSIT_GATEWAY_NOT_FOUND", "TRANSIT_GATEWAY_PEERS_LIMIT_EXCEEDED", "MISSING_PERMISSIONS", "INTERNAL_ERROR", "EDGE_LOCATION_PEER_DUPLICATE", "INVALID_TRANSIT_GATEWAY_STATE", "TRANSIT_GATEWAY_ENCRYPTION_NOT_SUPPORTED", "CREATION_FAILED", "DELETION_FAILED"
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].message #=> String
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].resource_arn #=> String
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].request_id #=> String
    #   resp.transit_gateway_peering.peering.last_modification_errors[0].missing_permissions_context.missing_permission #=> String
    #   resp.transit_gateway_peering.transit_gateway_arn #=> String
    #   resp.transit_gateway_peering.transit_gateway_peering_attachment_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayPeering AWS API Documentation
    #
    # @overload get_transit_gateway_peering(params = {})
    # @param [Hash] params ({})
    def get_transit_gateway_peering(params = {}, options = {})
      req = build_request(:get_transit_gateway_peering, params)
      req.send_request(options)
    end

    # Gets information about the transit gateway registrations in a
    # specified global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [Array<String>] :transit_gateway_arns
    #   The Amazon Resource Names (ARNs) of one or more transit gateways. The
    #   maximum is 10.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::GetTransitGatewayRegistrationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTransitGatewayRegistrationsResponse#transit_gateway_registrations #transit_gateway_registrations} => Array&lt;Types::TransitGatewayRegistration&gt;
    #   * {Types::GetTransitGatewayRegistrationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_transit_gateway_registrations({
    #     global_network_id: "GlobalNetworkId", # required
    #     transit_gateway_arns: ["TransitGatewayArn"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_registrations #=> Array
    #   resp.transit_gateway_registrations[0].global_network_id #=> String
    #   resp.transit_gateway_registrations[0].transit_gateway_arn #=> String
    #   resp.transit_gateway_registrations[0].state.code #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED", "FAILED"
    #   resp.transit_gateway_registrations[0].state.message #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayRegistrations AWS API Documentation
    #
    # @overload get_transit_gateway_registrations(params = {})
    # @param [Hash] params ({})
    def get_transit_gateway_registrations(params = {}, options = {})
      req = build_request(:get_transit_gateway_registrations, params)
      req.send_request(options)
    end

    # Returns information about a transit gateway route table attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the transit gateway route table attachment.
    #
    # @return [Types::GetTransitGatewayRouteTableAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTransitGatewayRouteTableAttachmentResponse#transit_gateway_route_table_attachment #transit_gateway_route_table_attachment} => Types::TransitGatewayRouteTableAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_transit_gateway_route_table_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_route_table_attachment.attachment.core_network_id #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.core_network_arn #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.attachment_id #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.owner_account_id #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.transit_gateway_route_table_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.transit_gateway_route_table_attachment.attachment.edge_location #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.edge_locations #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.edge_locations[0] #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.resource_arn #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.transit_gateway_route_table_attachment.attachment.segment_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.network_function_group_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.transit_gateway_route_table_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.transit_gateway_route_table_attachment.attachment.tags #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.tags[0].key #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.tags[0].value #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.transit_gateway_route_table_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.created_at #=> Time
    #   resp.transit_gateway_route_table_attachment.attachment.updated_at #=> Time
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors #=> Array
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.transit_gateway_route_table_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.transit_gateway_route_table_attachment.peering_id #=> String
    #   resp.transit_gateway_route_table_attachment.transit_gateway_route_table_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayRouteTableAttachment AWS API Documentation
    #
    # @overload get_transit_gateway_route_table_attachment(params = {})
    # @param [Hash] params ({})
    def get_transit_gateway_route_table_attachment(params = {}, options = {})
      req = build_request(:get_transit_gateway_route_table_attachment, params)
      req.send_request(options)
    end

    # Returns information about a VPC attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment.
    #
    # @return [Types::GetVpcAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetVpcAttachmentResponse#vpc_attachment #vpc_attachment} => Types::VpcAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_vpc_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.vpc_attachment.attachment.core_network_id #=> String
    #   resp.vpc_attachment.attachment.core_network_arn #=> String
    #   resp.vpc_attachment.attachment.attachment_id #=> String
    #   resp.vpc_attachment.attachment.owner_account_id #=> String
    #   resp.vpc_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.vpc_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.vpc_attachment.attachment.edge_location #=> String
    #   resp.vpc_attachment.attachment.edge_locations #=> Array
    #   resp.vpc_attachment.attachment.edge_locations[0] #=> String
    #   resp.vpc_attachment.attachment.resource_arn #=> String
    #   resp.vpc_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.segment_name #=> String
    #   resp.vpc_attachment.attachment.network_function_group_name #=> String
    #   resp.vpc_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.vpc_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.vpc_attachment.attachment.tags #=> Array
    #   resp.vpc_attachment.attachment.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.vpc_attachment.attachment.created_at #=> Time
    #   resp.vpc_attachment.attachment.updated_at #=> Time
    #   resp.vpc_attachment.attachment.last_modification_errors #=> Array
    #   resp.vpc_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.vpc_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.vpc_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.vpc_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.vpc_attachment.subnet_arns #=> Array
    #   resp.vpc_attachment.subnet_arns[0] #=> String
    #   resp.vpc_attachment.options.ipv_6_support #=> Boolean
    #   resp.vpc_attachment.options.appliance_mode_support #=> Boolean
    #   resp.vpc_attachment.options.dns_support #=> Boolean
    #   resp.vpc_attachment.options.security_group_referencing_support #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetVpcAttachment AWS API Documentation
    #
    # @overload get_vpc_attachment(params = {})
    # @param [Hash] params ({})
    def get_vpc_attachment(params = {}, options = {})
      req = build_request(:get_vpc_attachment, params)
      req.send_request(options)
    end

    # Returns the NAT configurations of core network attachments. You must
    # specify either a core network ID or an attachment ID. Only the core
    # network owner can list NAT configurations.
    #
    # @option params [String] :core_network_id
    #   The ID of a core network. Returns the NAT configurations of
    #   attachments in the core network that support NAT.
    #
    # @option params [String] :attachment_id
    #   The ID of an attachment. Returns the NAT configuration of the
    #   specified attachment. If you specify both an attachment ID and a core
    #   network ID, the attachment ID is used.
    #
    # @option params [Hash<String,Array>] :filters
    #   The filters to apply to the results. Values for the same filter are
    #   joined with OR, and different filters are joined with AND. You can
    #   specify up to 10 filter values in total. The following filters are
    #   supported:
    #
    #   * `nat-gateway-support`: The state of NAT gateway support on the
    #     attachment, for example `ENABLED`.
    #
    #   * `nat-system-route-support`: Whether system routes are installed for
    #     the attachment, `true` or `false`.
    #
    #   * `rule-number`: The rule number of a NAT rule.
    #
    #   * `match-source-cidr`: The source CIDR block of a NAT rule. The value
    #     must exactly match the CIDR block of the rule.
    #
    #   * `nat-cidr`: The NAT CIDR block of a NAT rule. The value must exactly
    #     match the CIDR block of the rule.
    #
    #   * `nat-rule-state`: The state of a NAT rule, for example `ACTIVATED`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListAttachmentNatConfigurationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAttachmentNatConfigurationsResponse#attachment_nat_configurations #attachment_nat_configurations} => Array&lt;Types::AttachmentNatConfiguration&gt;
    #   * {Types::ListAttachmentNatConfigurationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_attachment_nat_configurations({
    #     core_network_id: "CoreNetworkId",
    #     attachment_id: "AttachmentId",
    #     filters: {
    #       "FilterName" => ["FilterValue"],
    #     },
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.attachment_nat_configurations #=> Array
    #   resp.attachment_nat_configurations[0].attachment_id #=> String
    #   resp.attachment_nat_configurations[0].nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.attachment_nat_configurations[0].nat_system_route_support #=> Boolean
    #   resp.attachment_nat_configurations[0].nat_gateway_rules #=> Array
    #   resp.attachment_nat_configurations[0].nat_gateway_rules[0].rule_number #=> Integer
    #   resp.attachment_nat_configurations[0].nat_gateway_rules[0].match_source_cidr #=> String
    #   resp.attachment_nat_configurations[0].nat_gateway_rules[0].nat_cidr #=> String
    #   resp.attachment_nat_configurations[0].nat_gateway_rules[0].state #=> String, one of "CREATING", "MODIFYING", "DELETING", "ACTIVATED", "ACTIVATING", "DEACTIVATED", "DEACTIVATING", "FAILED", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentNatConfigurations AWS API Documentation
    #
    # @overload list_attachment_nat_configurations(params = {})
    # @param [Hash] params ({})
    def list_attachment_nat_configurations(params = {}, options = {})
      req = build_request(:list_attachment_nat_configurations, params)
      req.send_request(options)
    end

    # Lists the routing policy associations for attachments in a core
    # network.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network to list attachment routing policy
    #   associations for.
    #
    # @option params [String] :attachment_id
    #   The ID of a specific attachment to filter the routing policy
    #   associations.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single page.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListAttachmentRoutingPolicyAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAttachmentRoutingPolicyAssociationsResponse#attachment_routing_policy_associations #attachment_routing_policy_associations} => Array&lt;Types::AttachmentRoutingPolicyAssociationSummary&gt;
    #   * {Types::ListAttachmentRoutingPolicyAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_attachment_routing_policy_associations({
    #     core_network_id: "CoreNetworkId", # required
    #     attachment_id: "AttachmentId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.attachment_routing_policy_associations #=> Array
    #   resp.attachment_routing_policy_associations[0].attachment_id #=> String
    #   resp.attachment_routing_policy_associations[0].pending_routing_policies #=> Array
    #   resp.attachment_routing_policy_associations[0].pending_routing_policies[0] #=> String
    #   resp.attachment_routing_policy_associations[0].associated_routing_policies #=> Array
    #   resp.attachment_routing_policy_associations[0].associated_routing_policies[0] #=> String
    #   resp.attachment_routing_policy_associations[0].routing_policy_label #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentRoutingPolicyAssociations AWS API Documentation
    #
    # @overload list_attachment_routing_policy_associations(params = {})
    # @param [Hash] params ({})
    def list_attachment_routing_policy_associations(params = {}, options = {})
      req = build_request(:list_attachment_routing_policy_associations, params)
      req.send_request(options)
    end

    # Returns a list of core network attachments.
    #
    # @option params [String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [String] :attachment_type
    #   The type of attachment.
    #
    # @option params [String] :edge_location
    #   The Region where the edge is located.
    #
    # @option params [String] :state
    #   The state of the attachment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListAttachmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListAttachmentsResponse#attachments #attachments} => Array&lt;Types::Attachment&gt;
    #   * {Types::ListAttachmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_attachments({
    #     core_network_id: "CoreNetworkId",
    #     attachment_type: "CONNECT", # accepts CONNECT, SITE_TO_SITE_VPN, VPC, DIRECT_CONNECT_GATEWAY, TRANSIT_GATEWAY_ROUTE_TABLE
    #     edge_location: "ExternalRegionCode",
    #     state: "REJECTED", # accepts REJECTED, PENDING_ATTACHMENT_ACCEPTANCE, CREATING, FAILED, AVAILABLE, UPDATING, PENDING_NETWORK_UPDATE, PENDING_TAG_ACCEPTANCE, DELETING
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.attachments #=> Array
    #   resp.attachments[0].core_network_id #=> String
    #   resp.attachments[0].core_network_arn #=> String
    #   resp.attachments[0].attachment_id #=> String
    #   resp.attachments[0].owner_account_id #=> String
    #   resp.attachments[0].attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.attachments[0].state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.attachments[0].edge_location #=> String
    #   resp.attachments[0].edge_locations #=> Array
    #   resp.attachments[0].edge_locations[0] #=> String
    #   resp.attachments[0].resource_arn #=> String
    #   resp.attachments[0].attachment_policy_rule_number #=> Integer
    #   resp.attachments[0].segment_name #=> String
    #   resp.attachments[0].network_function_group_name #=> String
    #   resp.attachments[0].nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.attachments[0].nat_system_route_support #=> Boolean
    #   resp.attachments[0].tags #=> Array
    #   resp.attachments[0].tags[0].key #=> String
    #   resp.attachments[0].tags[0].value #=> String
    #   resp.attachments[0].proposed_segment_change.tags #=> Array
    #   resp.attachments[0].proposed_segment_change.tags[0].key #=> String
    #   resp.attachments[0].proposed_segment_change.tags[0].value #=> String
    #   resp.attachments[0].proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.attachments[0].proposed_segment_change.segment_name #=> String
    #   resp.attachments[0].proposed_network_function_group_change.tags #=> Array
    #   resp.attachments[0].proposed_network_function_group_change.tags[0].key #=> String
    #   resp.attachments[0].proposed_network_function_group_change.tags[0].value #=> String
    #   resp.attachments[0].proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.attachments[0].proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.attachments[0].created_at #=> Time
    #   resp.attachments[0].updated_at #=> Time
    #   resp.attachments[0].last_modification_errors #=> Array
    #   resp.attachments[0].last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.attachments[0].last_modification_errors[0].message #=> String
    #   resp.attachments[0].last_modification_errors[0].resource_arn #=> String
    #   resp.attachments[0].last_modification_errors[0].request_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachments AWS API Documentation
    #
    # @overload list_attachments(params = {})
    # @param [Hash] params ({})
    def list_attachments(params = {}, options = {})
      req = build_request(:list_attachments, params)
      req.send_request(options)
    end

    # Returns a list of core network Connect peers.
    #
    # @option params [String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [String] :connect_attachment_id
    #   The ID of the attachment.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListConnectPeersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListConnectPeersResponse#connect_peers #connect_peers} => Array&lt;Types::ConnectPeerSummary&gt;
    #   * {Types::ListConnectPeersResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_connect_peers({
    #     core_network_id: "CoreNetworkId",
    #     connect_attachment_id: "AttachmentId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.connect_peers #=> Array
    #   resp.connect_peers[0].core_network_id #=> String
    #   resp.connect_peers[0].connect_attachment_id #=> String
    #   resp.connect_peers[0].connect_peer_id #=> String
    #   resp.connect_peers[0].edge_location #=> String
    #   resp.connect_peers[0].connect_peer_state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.connect_peers[0].created_at #=> Time
    #   resp.connect_peers[0].tags #=> Array
    #   resp.connect_peers[0].tags[0].key #=> String
    #   resp.connect_peers[0].tags[0].value #=> String
    #   resp.connect_peers[0].subnet_arn #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListConnectPeers AWS API Documentation
    #
    # @overload list_connect_peers(params = {})
    # @param [Hash] params ({})
    def list_connect_peers(params = {}, options = {})
      req = build_request(:list_connect_peers, params)
      req.send_request(options)
    end

    # Returns the context entries that were added to or removed from a
    # context store after the specified version. The context store must be
    # in the `AVAILABLE` state.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @option params [required, String] :from_version_id
    #   The version to return changes from. Specify a version returned by
    #   `ListContexts`, `GetContextVersion`, or the `ToVersionId` of a
    #   previous `ListContextChanges` request. If the version is no longer
    #   available, the request fails, and you must call `ListContexts` to get
    #   the current context entries.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListContextChangesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContextChangesResponse#context_changes #context_changes} => Array&lt;Types::ContextChange&gt;
    #   * {Types::ListContextChangesResponse#from_version_id #from_version_id} => String
    #   * {Types::ListContextChangesResponse#to_version_id #to_version_id} => String
    #   * {Types::ListContextChangesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_context_changes({
    #     context_store_id: "ContextStoreId", # required
    #     from_version_id: "ConstrainedString", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.context_changes #=> Array
    #   resp.context_changes[0].change_type #=> String, one of "ADDED", "REMOVED"
    #   resp.context_changes[0].context.context_id #=> String
    #   resp.context_changes[0].context.context_type #=> String
    #   resp.context_changes[0].context.segment_type #=> String
    #   resp.context_changes[0].context.public_id #=> String
    #   resp.context_changes[0].context.region #=> String
    #   resp.context_changes[0].context.availability_zone #=> String
    #   resp.context_changes[0].context.attachment_type #=> String
    #   resp.from_version_id #=> String
    #   resp.to_version_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextChanges AWS API Documentation
    #
    # @overload list_context_changes(params = {})
    # @param [Hash] params ({})
    def list_context_changes(params = {}, options = {})
      req = build_request(:list_context_changes, params)
      req.send_request(options)
    end

    # Returns the transit gateway associations of a context store.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListContextStoreAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContextStoreAssociationsResponse#context_store_associations #context_store_associations} => Array&lt;Types::ContextStoreAssociation&gt;
    #   * {Types::ListContextStoreAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_context_store_associations({
    #     context_store_id: "ContextStoreId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store_associations #=> Array
    #   resp.context_store_associations[0].context_store_id #=> String
    #   resp.context_store_associations[0].transit_gateway_arn #=> String
    #   resp.context_store_associations[0].created_at #=> Time
    #   resp.context_store_associations[0].state #=> String, one of "ASSOCIATING", "ASSOCIATED", "DISASSOCIATING", "FAILED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextStoreAssociations AWS API Documentation
    #
    # @overload list_context_store_associations(params = {})
    # @param [Hash] params ({})
    def list_context_store_associations(params = {}, options = {})
      req = build_request(:list_context_store_associations, params)
      req.send_request(options)
    end

    # Returns the context stores in your account. You can optionally return
    # only the context stores in a specific global network.
    #
    # @option params [String] :global_network_id
    #   The ID of a global network. If you specify this parameter, only the
    #   context stores in the global network are returned.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListContextStoresResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContextStoresResponse#context_stores #context_stores} => Array&lt;Types::ContextStore&gt;
    #   * {Types::ListContextStoresResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_context_stores({
    #     global_network_id: "GlobalNetworkId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.context_stores #=> Array
    #   resp.context_stores[0].global_network_id #=> String
    #   resp.context_stores[0].context_store_id #=> String
    #   resp.context_stores[0].context_store_arn #=> String
    #   resp.context_stores[0].description #=> String
    #   resp.context_stores[0].created_at #=> Time
    #   resp.context_stores[0].state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED"
    #   resp.context_stores[0].tags #=> Array
    #   resp.context_stores[0].tags[0].key #=> String
    #   resp.context_stores[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextStores AWS API Documentation
    #
    # @overload list_context_stores(params = {})
    # @param [Hash] params ({})
    def list_context_stores(params = {}, options = {})
      req = build_request(:list_context_stores, params)
      req.send_request(options)
    end

    # Returns the context entries of a context store, and the version of the
    # context entries. To get the context entries that were added or removed
    # after this version, specify the returned `VersionId` in a
    # `ListContextChanges` request. The context store must be in the
    # `AVAILABLE` state.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListContextsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContextsResponse#contexts #contexts} => Array&lt;Types::ContextEntry&gt;
    #   * {Types::ListContextsResponse#next_token #next_token} => String
    #   * {Types::ListContextsResponse#version_id #version_id} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_contexts({
    #     context_store_id: "ContextStoreId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.contexts #=> Array
    #   resp.contexts[0].context_id #=> String
    #   resp.contexts[0].context_type #=> String
    #   resp.contexts[0].segment_type #=> String
    #   resp.contexts[0].public_id #=> String
    #   resp.contexts[0].region #=> String
    #   resp.contexts[0].availability_zone #=> String
    #   resp.contexts[0].attachment_type #=> String
    #   resp.next_token #=> String
    #   resp.version_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContexts AWS API Documentation
    #
    # @overload list_contexts(params = {})
    # @param [Hash] params ({})
    def list_contexts(params = {}, options = {})
      req = build_request(:list_contexts, params)
      req.send_request(options)
    end

    # Returns the routes that a core network policy version produces in a
    # segment or network function group at an edge location. Each route
    # shows how it changes compared to the current routes of the core
    # network.
    #
    # Before you call this operation, use `StartCoreNetworkPolicyDryRun` to
    # start a dry run of the policy version, and wait for the dry run to
    # reach the `AVAILABLE` state.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network.
    #
    # @option params [required, String] :edge_location
    #   The edge location to return routes for.
    #
    # @option params [String] :segment_name
    #   The name of the segment to return routes for. You must specify either
    #   `SegmentName` or `NetworkFunctionGroupName`, but not both.
    #
    # @option params [String] :network_function_group_name
    #   The name of the network function group to return routes for. You must
    #   specify either `SegmentName` or `NetworkFunctionGroupName`, but not
    #   both.
    #
    # @option params [required, Integer] :policy_version_id
    #   The ID of the policy version that the dry run was started for.
    #
    # @option params [Array<String>] :exact_cidr_matches
    #   The Classless Inter-Domain Routing (CIDR) blocks that the routes must
    #   exactly match. You can specify up to 10 values.
    #
    # @option params [Array<String>] :longest_prefix_matches
    #   The CIDR blocks for which to return the most specific route (longest
    #   prefix match). You can specify up to 10 values.
    #
    # @option params [Array<String>] :subnet_of_matches
    #   The CIDR blocks that the CIDR blocks of the routes must be subnets of.
    #   You can specify up to 10 values.
    #
    # @option params [Array<String>] :supernet_of_matches
    #   The CIDR blocks that the CIDR blocks of the routes must encompass. For
    #   example, if you specify 10.24.34.0/23, the results include
    #   10.24.34.0/22. You can specify up to 10 values.
    #
    # @option params [Array<String>] :prefix_list_ids
    #   The IDs of the prefix lists that the routes must belong to. You can
    #   specify up to 10 values.
    #
    # @option params [Array<String>] :states
    #   The states of the routes to return. You can specify up to 10 values.
    #
    # @option params [Array<String>] :types
    #   The types of the routes to return. You can specify up to 10 values.
    #
    # @option params [Hash<String,Array>] :destination_filters
    #   Filters the routes by destination. Possible values:
    #   `TRANSIT_GATEWAY_ATTACHMENT_ID`, `RESOURCE_ID`, or `RESOURCE_TYPE`.
    #   You can specify up to 20 filters, with up to 20 values for each
    #   filter.
    #
    # @option params [Array<String>] :dry_run_change_states
    #   The change states that the routes must have. For a description of each
    #   change state, see `NetworkRoute$DryRunChangeState`.
    #
    # @option params [Boolean] :is_overlapping_route
    #   Specifies whether to return only overlapping routes.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListCoreNetworkDryRunRoutesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCoreNetworkDryRunRoutesResponse#network_routes #network_routes} => Array&lt;Types::NetworkRoute&gt;
    #   * {Types::ListCoreNetworkDryRunRoutesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Example – Listing the routes that a dry run adds to a segment
    #
    #   resp = client.list_core_network_dry_run_routes({
    #     core_network_id: "core-network-0123456789abcdef0", 
    #     dry_run_change_states: [
    #       "ADDED", 
    #     ], 
    #     edge_location: "aa-example-1", 
    #     max_results: 10, 
    #     policy_version_id: 2, 
    #     segment_name: "prod", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_routes: [
    #       {
    #         destination_cidr_block: "10.24.34.0/24", 
    #         destinations: [
    #           {
    #             core_network_attachment_id: "attachment-0123456789abcdef0", 
    #             edge_location: "aa-example-1", 
    #             resource_id: "vpc-0123456789abcdef0", 
    #             resource_type: "vpc", 
    #             segment_name: "prod", 
    #           }, 
    #         ], 
    #         dry_run_change_state: "ADDED", 
    #         is_overlapping_route: false, 
    #         state: "ACTIVE", 
    #         type: "PROPAGATED", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_core_network_dry_run_routes({
    #     core_network_id: "CoreNetworkId", # required
    #     edge_location: "ExternalRegionCode", # required
    #     segment_name: "ConstrainedString",
    #     network_function_group_name: "ConstrainedString",
    #     policy_version_id: 1, # required
    #     exact_cidr_matches: ["ConstrainedString"],
    #     longest_prefix_matches: ["ConstrainedString"],
    #     subnet_of_matches: ["ConstrainedString"],
    #     supernet_of_matches: ["ConstrainedString"],
    #     prefix_list_ids: ["ConstrainedString"],
    #     states: ["ACTIVE"], # accepts ACTIVE, BLACKHOLE, PENDING_DEPLOYMENT
    #     types: ["PROPAGATED"], # accepts PROPAGATED, STATIC, SYSTEM
    #     destination_filters: {
    #       "FilterName" => ["FilterValue"],
    #     },
    #     dry_run_change_states: ["ADDED"], # accepts ADDED, REMOVED, UPDATED, NO_CHANGES
    #     is_overlapping_route: false,
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_routes #=> Array
    #   resp.network_routes[0].destination_cidr_block #=> String
    #   resp.network_routes[0].destinations #=> Array
    #   resp.network_routes[0].destinations[0].core_network_attachment_id #=> String
    #   resp.network_routes[0].destinations[0].transit_gateway_attachment_id #=> String
    #   resp.network_routes[0].destinations[0].segment_name #=> String
    #   resp.network_routes[0].destinations[0].network_function_group_name #=> String
    #   resp.network_routes[0].destinations[0].edge_location #=> String
    #   resp.network_routes[0].destinations[0].resource_type #=> String
    #   resp.network_routes[0].destinations[0].resource_id #=> String
    #   resp.network_routes[0].prefix_list_id #=> String
    #   resp.network_routes[0].state #=> String, one of "ACTIVE", "BLACKHOLE", "PENDING_DEPLOYMENT"
    #   resp.network_routes[0].type #=> String, one of "PROPAGATED", "STATIC", "SYSTEM"
    #   resp.network_routes[0].is_overlapping_route #=> Boolean
    #   resp.network_routes[0].dry_run_change_state #=> String, one of "ADDED", "REMOVED", "UPDATED", "NO_CHANGES"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkDryRunRoutes AWS API Documentation
    #
    # @overload list_core_network_dry_run_routes(params = {})
    # @param [Hash] params ({})
    def list_core_network_dry_run_routes(params = {}, options = {})
      req = build_request(:list_core_network_dry_run_routes, params)
      req.send_request(options)
    end

    # Returns a list of core network policy versions.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListCoreNetworkPolicyVersionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCoreNetworkPolicyVersionsResponse#core_network_policy_versions #core_network_policy_versions} => Array&lt;Types::CoreNetworkPolicyVersion&gt;
    #   * {Types::ListCoreNetworkPolicyVersionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_core_network_policy_versions({
    #     core_network_id: "CoreNetworkId", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_policy_versions #=> Array
    #   resp.core_network_policy_versions[0].core_network_id #=> String
    #   resp.core_network_policy_versions[0].policy_version_id #=> Integer
    #   resp.core_network_policy_versions[0].alias #=> String, one of "LIVE", "LATEST"
    #   resp.core_network_policy_versions[0].description #=> String
    #   resp.core_network_policy_versions[0].created_at #=> Time
    #   resp.core_network_policy_versions[0].change_set_state #=> String, one of "PENDING_GENERATION", "FAILED_GENERATION", "READY_TO_EXECUTE", "EXECUTING", "EXECUTION_SUCCEEDED", "OUT_OF_DATE"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkPolicyVersions AWS API Documentation
    #
    # @overload list_core_network_policy_versions(params = {})
    # @param [Hash] params ({})
    def list_core_network_policy_versions(params = {}, options = {})
      req = build_request(:list_core_network_policy_versions, params)
      req.send_request(options)
    end

    # Lists the prefix list associations for a core network.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network to list prefix list associations for.
    #
    # @option params [String] :prefix_list_arn
    #   The ARN of a specific prefix list to filter the associations.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in a single page.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListCoreNetworkPrefixListAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCoreNetworkPrefixListAssociationsResponse#prefix_list_associations #prefix_list_associations} => Array&lt;Types::PrefixListAssociation&gt;
    #   * {Types::ListCoreNetworkPrefixListAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_core_network_prefix_list_associations({
    #     core_network_id: "CoreNetworkId", # required
    #     prefix_list_arn: "PrefixListArn",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.prefix_list_associations #=> Array
    #   resp.prefix_list_associations[0].core_network_id #=> String
    #   resp.prefix_list_associations[0].prefix_list_arn #=> String
    #   resp.prefix_list_associations[0].prefix_list_alias #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkPrefixListAssociations AWS API Documentation
    #
    # @overload list_core_network_prefix_list_associations(params = {})
    # @param [Hash] params ({})
    def list_core_network_prefix_list_associations(params = {}, options = {})
      req = build_request(:list_core_network_prefix_list_associations, params)
      req.send_request(options)
    end

    # Lists routing information for a core network, including routes and
    # their attributes.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network to retrieve routing information for.
    #
    # @option params [required, String] :segment_name
    #   The name of the segment to filter routing information by.
    #
    # @option params [required, String] :edge_location
    #   The edge location to filter routing information by.
    #
    # @option params [Hash<String,Array>] :next_hop_filters
    #   Filters to apply based on next hop information. Each filter value must
    #   exactly match the corresponding next hop value. Values for the same
    #   filter are joined with OR, and different filters are joined with AND.
    #   The following filters are supported:
    #
    #   * `core-network-attachment-id`: The ID of the core network attachment
    #     for the next hop, for example `attachment-0123456789abcdef0`.
    #
    #   * `segment-name`: The name of the segment for the next hop.
    #
    #   * `edge-location`: The edge location for the next hop, for example
    #     `us-east-1`.
    #
    #   * `resource-id`: The ID of the resource for the next hop.
    #
    #   * `resource-type`: The type of resource for the next hop. The possible
    #     values are `vpc`, `vpn`, `connect-peer`, `direct-connect-gateway`,
    #     `transit-gateway-route-table`, `attachment`, and `blackhole`.
    #
    #   * `ip-address`: The IP address of the next hop. For a Site-to-Site VPN
    #     next hop, this is the outside IP address of the AWS side of the VPN
    #     tunnel. For a Connect peer next hop, this is the core network BGP
    #     address of the Connect peer. The value must be a single IPv4 or IPv6
    #     address.
    #
    #   You can specify up to 10 filter values in total across
    #   `NextHopFilters` and the other match parameters in the request. Each
    #   filter value can be up to 256 characters.
    #
    # @option params [Array<String>] :exact_prefix_matches
    #   Exact prefix values to match when filtering routing information.
    #
    # @option params [Array<String>] :longest_prefix_matches
    #   Filters routing information based on the longest prefix that matches
    #   each provided IP address.
    #
    # @option params [Array<String>] :subnet_of_matches
    #   Prefix values to filter routing information whose prefix is a subnet
    #   of the prefixes provided.
    #
    # @option params [Array<String>] :supernet_of_matches
    #   Prefix values to filter routing information whose prefix is a supernet
    #   of the prefixes provided.
    #
    # @option params [Array<String>] :local_preference_matches
    #   Local preference values to match when filtering routing information.
    #
    # @option params [Array<String>] :exact_as_path_matches
    #   Exact AS path values to match when filtering routing information.
    #
    # @option params [Array<String>] :med_matches
    #   Multi-Exit Discriminator (MED) values to match when filtering routing
    #   information.
    #
    # @option params [Array<String>] :community_matches
    #   BGP community values to match when filtering routing information.
    #
    # @option params [Integer] :max_results
    #   The maximum number of routing information entries to return in a
    #   single page.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListCoreNetworkRoutingInformationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCoreNetworkRoutingInformationResponse#core_network_routing_information #core_network_routing_information} => Array&lt;Types::CoreNetworkRoutingInformation&gt;
    #   * {Types::ListCoreNetworkRoutingInformationResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_core_network_routing_information({
    #     core_network_id: "CoreNetworkId", # required
    #     segment_name: "ConstrainedString", # required
    #     edge_location: "ExternalRegionCode", # required
    #     next_hop_filters: {
    #       "FilterName" => ["FilterValue"],
    #     },
    #     exact_prefix_matches: ["ConstrainedString"],
    #     longest_prefix_matches: ["ConstrainedString"],
    #     subnet_of_matches: ["ConstrainedString"],
    #     supernet_of_matches: ["ConstrainedString"],
    #     local_preference_matches: ["ConstrainedString"],
    #     exact_as_path_matches: ["ConstrainedString"],
    #     med_matches: ["ConstrainedString"],
    #     community_matches: ["ConstrainedString"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_routing_information #=> Array
    #   resp.core_network_routing_information[0].prefix #=> String
    #   resp.core_network_routing_information[0].next_hop.ip_address #=> String
    #   resp.core_network_routing_information[0].next_hop.core_network_attachment_id #=> String
    #   resp.core_network_routing_information[0].next_hop.resource_id #=> String
    #   resp.core_network_routing_information[0].next_hop.resource_type #=> String
    #   resp.core_network_routing_information[0].next_hop.segment_name #=> String
    #   resp.core_network_routing_information[0].next_hop.edge_location #=> String
    #   resp.core_network_routing_information[0].local_preference #=> String
    #   resp.core_network_routing_information[0].med #=> String
    #   resp.core_network_routing_information[0].as_path #=> Array
    #   resp.core_network_routing_information[0].as_path[0] #=> String
    #   resp.core_network_routing_information[0].communities #=> Array
    #   resp.core_network_routing_information[0].communities[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkRoutingInformation AWS API Documentation
    #
    # @overload list_core_network_routing_information(params = {})
    # @param [Hash] params ({})
    def list_core_network_routing_information(params = {}, options = {})
      req = build_request(:list_core_network_routing_information, params)
      req.send_request(options)
    end

    # Returns a list of owned and shared core networks.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListCoreNetworksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListCoreNetworksResponse#core_networks #core_networks} => Array&lt;Types::CoreNetworkSummary&gt;
    #   * {Types::ListCoreNetworksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_core_networks({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_networks #=> Array
    #   resp.core_networks[0].core_network_id #=> String
    #   resp.core_networks[0].core_network_arn #=> String
    #   resp.core_networks[0].global_network_id #=> String
    #   resp.core_networks[0].owner_account_id #=> String
    #   resp.core_networks[0].state #=> String, one of "CREATING", "UPDATING", "AVAILABLE", "DELETING"
    #   resp.core_networks[0].description #=> String
    #   resp.core_networks[0].tags #=> Array
    #   resp.core_networks[0].tags[0].key #=> String
    #   resp.core_networks[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworks AWS API Documentation
    #
    # @overload list_core_networks(params = {})
    # @param [Hash] params ({})
    def list_core_networks(params = {}, options = {})
      req = build_request(:list_core_networks, params)
      req.send_request(options)
    end

    # Lists the principals associated with a network scope. Results are
    # paginated. To get the next page of results, use `NextToken`.
    #
    # @option params [required, String] :network_scope_id
    #   The ID of the network scope.
    #
    # @option params [Array<String>] :principals
    #   The principals to return. Only principals that are associated with the
    #   network scope are returned, so a page can contain fewer than
    #   `MaxResults` principals and still include a `NextToken`. You can
    #   specify from 1 to 100 principals.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return. Valid values are from 1 to
    #   500.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkScopePrincipalsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkScopePrincipalsResponse#network_scope_principals #network_scope_principals} => Array&lt;Types::NetworkScopePrincipal&gt;
    #   * {Types::ListNetworkScopePrincipalsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Example – Listing the principals of a network scope
    #
    #   resp = client.list_network_scope_principals({
    #     max_results: 10, 
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scope_principals: [
    #       {
    #         network_scope_id: "network-scope-0123456789abcdef0", 
    #         principal: "444455556666", 
    #         principal_regions: [
    #           "us-east-1", 
    #           "us-west-2", 
    #         ], 
    #         state: "ASSOCIATED", 
    #       }, 
    #       {
    #         network_scope_id: "network-scope-0123456789abcdef0", 
    #         principal: "777788889999", 
    #         principal_regions: [
    #           "us-east-1", 
    #           "us-west-2", 
    #         ], 
    #         state: "ASSOCIATING", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_scope_principals({
    #     network_scope_id: "NetworkScopeId", # required
    #     principals: ["Principal"],
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scope_principals #=> Array
    #   resp.network_scope_principals[0].network_scope_id #=> String
    #   resp.network_scope_principals[0].principal #=> String
    #   resp.network_scope_principals[0].principal_regions #=> Array
    #   resp.network_scope_principals[0].principal_regions[0] #=> String
    #   resp.network_scope_principals[0].state #=> String, one of "ASSOCIATING", "ASSOCIATED", "FAILED", "DISASSOCIATING", "DISASSOCIATED", "INACTIVE"
    #   resp.network_scope_principals[0].state_reason.code #=> String, one of "ORGANIZATION_ACCESS_LOST", "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NOT_IN_OWNER_ORGANIZATION", "ORGANIZATIONAL_UNIT_DELETED", "NETWORK_MANAGER_SERVICE_LINKED_ROLE_NOT_ASSUMABLE", "REGION_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "NETWORK_SECURITY_ANALYSIS_POLICY_ATTACHMENT_LIMIT_EXCEEDED"
    #   resp.network_scope_principals[0].state_reason.message #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListNetworkScopePrincipals AWS API Documentation
    #
    # @overload list_network_scope_principals(params = {})
    # @param [Hash] params ({})
    def list_network_scope_principals(params = {}, options = {})
      req = build_request(:list_network_scope_principals, params)
      req.send_request(options)
    end

    # Lists the network scopes owned by your AWS account in the current
    # Region. Results are paginated. To get the next page of results, use
    # `NextToken`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return. Valid values are from 1 to
    #   500.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListNetworkScopesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNetworkScopesResponse#network_scopes #network_scopes} => Array&lt;Types::NetworkScopeSummary&gt;
    #   * {Types::ListNetworkScopesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Example – Listing network scopes
    #
    #   resp = client.list_network_scopes({
    #     max_results: 10, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scopes: [
    #       {
    #         access_mode: "ACCOUNTS", 
    #         created_at: Time.parse("2026-12-02T17:00:00Z"), 
    #         name: "production-network", 
    #         network_scope_arn: "arn:aws:networkmanager:us-east-1:111122223333:network-scope/network-scope-0123456789abcdef0", 
    #         network_scope_id: "network-scope-0123456789abcdef0", 
    #         state: "AVAILABLE", 
    #       }, 
    #       {
    #         access_mode: "ORGANIZATIONS", 
    #         created_at: Time.parse("2026-11-30T09:15:00Z"), 
    #         name: "organization-network", 
    #         network_scope_arn: "arn:aws:networkmanager:us-east-1:111122223333:network-scope/network-scope-0abcdef1234567890", 
    #         network_scope_id: "network-scope-0abcdef1234567890", 
    #         state: "AVAILABLE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_network_scopes({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scopes #=> Array
    #   resp.network_scopes[0].network_scope_id #=> String
    #   resp.network_scopes[0].network_scope_arn #=> String
    #   resp.network_scopes[0].name #=> String
    #   resp.network_scopes[0].access_mode #=> String, one of "ACCOUNTS", "ORGANIZATIONS"
    #   resp.network_scopes[0].state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED", "FAILED"
    #   resp.network_scopes[0].state_reason.code #=> String, one of "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NETWORK_SECURITY_ANALYSIS_SERVICE_ACCESS_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_TYPE_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "PRINCIPALS_NOT_FULLY_COVERED"
    #   resp.network_scopes[0].state_reason.message #=> String
    #   resp.network_scopes[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListNetworkScopes AWS API Documentation
    #
    # @overload list_network_scopes(params = {})
    # @param [Hash] params ({})
    def list_network_scopes(params = {}, options = {})
      req = build_request(:list_network_scopes, params)
      req.send_request(options)
    end

    # Gets the status of the Service Linked Role (SLR) deployment for the
    # accounts in a given Amazon Web Services Organization.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListOrganizationServiceAccessStatusResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListOrganizationServiceAccessStatusResponse#organization_status #organization_status} => Types::OrganizationStatus
    #   * {Types::ListOrganizationServiceAccessStatusResponse#next_token #next_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_organization_service_access_status({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.organization_status.organization_id #=> String
    #   resp.organization_status.organization_aws_service_access_status #=> String
    #   resp.organization_status.slr_deployment_status #=> String
    #   resp.organization_status.account_status_list #=> Array
    #   resp.organization_status.account_status_list[0].account_id #=> String
    #   resp.organization_status.account_status_list[0].slr_deployment_status #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListOrganizationServiceAccessStatus AWS API Documentation
    #
    # @overload list_organization_service_access_status(params = {})
    # @param [Hash] params ({})
    def list_organization_service_access_status(params = {}, options = {})
      req = build_request(:list_organization_service_access_status, params)
      req.send_request(options)
    end

    # Lists the peerings for a core network.
    #
    # @option params [String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [String] :peering_type
    #   Returns a list of a peering requests.
    #
    # @option params [String] :edge_location
    #   Returns a list edge locations for the
    #
    # @option params [String] :state
    #   Returns a list of the peering request states.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListPeeringsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPeeringsResponse#peerings #peerings} => Array&lt;Types::Peering&gt;
    #   * {Types::ListPeeringsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_peerings({
    #     core_network_id: "CoreNetworkId",
    #     peering_type: "TRANSIT_GATEWAY", # accepts TRANSIT_GATEWAY
    #     edge_location: "ExternalRegionCode",
    #     state: "CREATING", # accepts CREATING, FAILED, AVAILABLE, DELETING
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.peerings #=> Array
    #   resp.peerings[0].core_network_id #=> String
    #   resp.peerings[0].core_network_arn #=> String
    #   resp.peerings[0].peering_id #=> String
    #   resp.peerings[0].owner_account_id #=> String
    #   resp.peerings[0].peering_type #=> String, one of "TRANSIT_GATEWAY"
    #   resp.peerings[0].state #=> String, one of "CREATING", "FAILED", "AVAILABLE", "DELETING"
    #   resp.peerings[0].edge_location #=> String
    #   resp.peerings[0].resource_arn #=> String
    #   resp.peerings[0].tags #=> Array
    #   resp.peerings[0].tags[0].key #=> String
    #   resp.peerings[0].tags[0].value #=> String
    #   resp.peerings[0].created_at #=> Time
    #   resp.peerings[0].last_modification_errors #=> Array
    #   resp.peerings[0].last_modification_errors[0].code #=> String, one of "TRANSIT_GATEWAY_NOT_FOUND", "TRANSIT_GATEWAY_PEERS_LIMIT_EXCEEDED", "MISSING_PERMISSIONS", "INTERNAL_ERROR", "EDGE_LOCATION_PEER_DUPLICATE", "INVALID_TRANSIT_GATEWAY_STATE", "TRANSIT_GATEWAY_ENCRYPTION_NOT_SUPPORTED", "CREATION_FAILED", "DELETION_FAILED"
    #   resp.peerings[0].last_modification_errors[0].message #=> String
    #   resp.peerings[0].last_modification_errors[0].resource_arn #=> String
    #   resp.peerings[0].last_modification_errors[0].request_id #=> String
    #   resp.peerings[0].last_modification_errors[0].missing_permissions_context.missing_permission #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListPeerings AWS API Documentation
    #
    # @overload list_peerings(params = {})
    # @param [Hash] params ({})
    def list_peerings(params = {}, options = {})
      req = build_request(:list_peerings, params)
      req.send_request(options)
    end

    # Lists the Regions where an SSE provider is available. You can specify
    # these Regions when you create or update an SSE connect. Results are
    # paginated. Use the `NextToken` parameter to retrieve additional
    # results.
    #
    # @option params [required, String] :sse_vendor
    #   The SSE provider.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListSSERegionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSSERegionsResponse#regions #regions} => Array&lt;String&gt;
    #   * {Types::ListSSERegionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the Regions where an SSE provider is available
    #
    #   # The following example lists where an SSE provider is available.
    #
    #   resp = client.list_sse_regions({
    #     sse_vendor: "PALO_ALTO", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     regions: [
    #       "aa-example-3", 
    #       "aa-example-1", 
    #       "aa-example-2", 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_sse_regions({
    #     sse_vendor: "SseVendor", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.regions #=> Array
    #   resp.regions[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSSERegions AWS API Documentation
    #
    # @overload list_sse_regions(params = {})
    # @param [Hash] params ({})
    def list_sse_regions(params = {}, options = {})
      req = build_request(:list_sse_regions, params)
      req.send_request(options)
    end

    # Lists the SSE connect transit gateway attachments in your account. You
    # can return only the attachments of a specific SSE connect. Results are
    # paginated. Use the `NextToken` parameter to retrieve additional
    # results.
    #
    # @option params [String] :sse_connect_id
    #   The ID of an SSE connect. If you specify this parameter, only the
    #   attachments of this SSE connect are returned.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListSseConnectTransitGatewayAttachmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSseConnectTransitGatewayAttachmentsResponse#sse_connect_transit_gateway_attachments #sse_connect_transit_gateway_attachments} => Array&lt;Types::SseConnectTransitGatewayAttachment&gt;
    #   * {Types::ListSseConnectTransitGatewayAttachmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list the transit gateway attachments of an SSE connect
    #
    #   # The following example lists the transit gateway attachments of an SSE connect.
    #
    #   resp = client.list_sse_connect_transit_gateway_attachments({
    #     sse_connect_id: "sse-connect-1234567890abcdef0", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect_transit_gateway_attachments: [
    #       {
    #         owner_account_id: "111122223333", 
    #         sse_connect_id: "sse-connect-1234567890abcdef0", 
    #         sse_connect_transit_gateway_attachment_arn: "arn:aws:networkmanager::111122223333:sse-connect-tgw-attachment/sse-connect-tgw-attach-1234567890abcdef0", 
    #         sse_connect_transit_gateway_attachment_id: "sse-connect-tgw-attach-1234567890abcdef0", 
    #         state: "AVAILABLE", 
    #         transit_gateway_arn: "arn:aws:ec2:aa-example-1:111122223333:transit-gateway/tgw-1234567890abcdef0", 
    #         transit_gateway_attachment_id: "tgw-attach-1234567890abcdef0", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_sse_connect_transit_gateway_attachments({
    #     sse_connect_id: "SseConnectId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect_transit_gateway_attachments #=> Array
    #   resp.sse_connect_transit_gateway_attachments[0].sse_connect_transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].sse_connect_transit_gateway_attachment_arn #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].sse_connect_id #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].owner_account_id #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].transit_gateway_arn #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].transit_gateway_attachment_id #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].state #=> String, one of "CREATING", "PENDING_ATTACHMENT_ACCEPTANCE", "AVAILABLE", "UPDATING", "FAILED", "REJECTED", "DELETING", "DELETED"
    #   resp.sse_connect_transit_gateway_attachments[0].state_reason.code #=> String, one of "TRANSIT_GATEWAY_OWNER_REJECTED"
    #   resp.sse_connect_transit_gateway_attachments[0].state_reason.message #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].created_at #=> Time
    #   resp.sse_connect_transit_gateway_attachments[0].updated_at #=> Time
    #   resp.sse_connect_transit_gateway_attachments[0].tags #=> Array
    #   resp.sse_connect_transit_gateway_attachments[0].tags[0].key #=> String
    #   resp.sse_connect_transit_gateway_attachments[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSseConnectTransitGatewayAttachments AWS API Documentation
    #
    # @overload list_sse_connect_transit_gateway_attachments(params = {})
    # @param [Hash] params ({})
    def list_sse_connect_transit_gateway_attachments(params = {}, options = {})
      req = build_request(:list_sse_connect_transit_gateway_attachments, params)
      req.send_request(options)
    end

    # Lists the SSE connects in your account. Results are paginated. Use the
    # `NextToken` parameter to retrieve additional results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return.
    #
    # @option params [String] :next_token
    #   The token for the next page of results.
    #
    # @return [Types::ListSseConnectsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSseConnectsResponse#sse_connects #sse_connects} => Array&lt;Types::SseConnect&gt;
    #   * {Types::ListSseConnectsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: To list SSE connects
    #
    #   # The following example lists the SSE connects in your account.
    #
    #   resp = client.list_sse_connects({
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connects: [
    #       {
    #         description: "Branch internet egress", 
    #         partner_link_status: "LINKED", 
    #         sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #         sse_connect_id: "sse-connect-1234567890abcdef0", 
    #         sse_vendor: "PALO_ALTO", 
    #         state: "AVAILABLE", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_sse_connects({
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connects #=> Array
    #   resp.sse_connects[0].sse_connect_id #=> String
    #   resp.sse_connects[0].sse_connect_arn #=> String
    #   resp.sse_connects[0].description #=> String
    #   resp.sse_connects[0].sse_regions #=> Array
    #   resp.sse_connects[0].sse_regions[0].region_name #=> String
    #   resp.sse_connects[0].sse_regions[0].peer_health_status #=> String, one of "HEALTHY", "UNHEALTHY"
    #   resp.sse_connects[0].attachment_regions #=> Array
    #   resp.sse_connects[0].attachment_regions[0].region_name #=> String
    #   resp.sse_connects[0].sse_vendor #=> String
    #   resp.sse_connects[0].state #=> String, one of "CREATING", "AVAILABLE", "UPDATING", "FAILED", "DELETING", "DELETED"
    #   resp.sse_connects[0].partner_link_status #=> String, one of "PENDING", "LINKED", "NOT_LINKED"
    #   resp.sse_connects[0].created_at #=> Time
    #   resp.sse_connects[0].updated_at #=> Time
    #   resp.sse_connects[0].tags #=> Array
    #   resp.sse_connects[0].tags[0].key #=> String
    #   resp.sse_connects[0].tags[0].value #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSseConnects AWS API Documentation
    #
    # @overload list_sse_connects(params = {})
    # @param [Hash] params ({})
    def list_sse_connects(params = {}, options = {})
      req = build_request(:list_sse_connects, params)
      req.send_request(options)
    end

    # Lists the tags for a specified resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tag_list #tag_list} => Array&lt;Types::Tag&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tag_list #=> Array
    #   resp.tag_list[0].key #=> String
    #   resp.tag_list[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Applies a routing policy label to an attachment for traffic routing
    # decisions.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network containing the attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment to apply the routing policy label to.
    #
    # @option params [required, String] :routing_policy_label
    #   The routing policy label to apply to the attachment.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::PutAttachmentRoutingPolicyLabelResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutAttachmentRoutingPolicyLabelResponse#core_network_id #core_network_id} => String
    #   * {Types::PutAttachmentRoutingPolicyLabelResponse#attachment_id #attachment_id} => String
    #   * {Types::PutAttachmentRoutingPolicyLabelResponse#routing_policy_label #routing_policy_label} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_attachment_routing_policy_label({
    #     core_network_id: "CoreNetworkId", # required
    #     attachment_id: "AttachmentId", # required
    #     routing_policy_label: "ConstrainedString", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_id #=> String
    #   resp.attachment_id #=> String
    #   resp.routing_policy_label #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutAttachmentRoutingPolicyLabel AWS API Documentation
    #
    # @overload put_attachment_routing_policy_label(params = {})
    # @param [Hash] params ({})
    def put_attachment_routing_policy_label(params = {}, options = {})
      req = build_request(:put_attachment_routing_policy_label, params)
      req.send_request(options)
    end

    # Creates a new, immutable version of a core network policy. A
    # subsequent change set is created showing the differences between the
    # LIVE policy and the submitted policy.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [required, String] :policy_document
    #   The policy document.
    #
    #   **SDK automatically handles json encoding and base64 encoding for you
    #   when the required value (Hash, Array, etc.) is provided according to
    #   the description.**
    #
    # @option params [String] :description
    #   a core network policy description.
    #
    # @option params [Integer] :latest_version_id
    #   The ID of a core network policy.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::PutCoreNetworkPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutCoreNetworkPolicyResponse#core_network_policy #core_network_policy} => Types::CoreNetworkPolicy
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_core_network_policy({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_document: "CoreNetworkPolicyDocument", # required
    #     description: "ConstrainedString",
    #     latest_version_id: 1,
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_policy.core_network_id #=> String
    #   resp.core_network_policy.policy_version_id #=> Integer
    #   resp.core_network_policy.alias #=> String, one of "LIVE", "LATEST"
    #   resp.core_network_policy.description #=> String
    #   resp.core_network_policy.created_at #=> Time
    #   resp.core_network_policy.change_set_state #=> String, one of "PENDING_GENERATION", "FAILED_GENERATION", "READY_TO_EXECUTE", "EXECUTING", "EXECUTION_SUCCEEDED", "OUT_OF_DATE"
    #   resp.core_network_policy.policy_errors #=> Array
    #   resp.core_network_policy.policy_errors[0].error_code #=> String
    #   resp.core_network_policy.policy_errors[0].message #=> String
    #   resp.core_network_policy.policy_errors[0].path #=> String
    #   resp.core_network_policy.policy_document #=> String
    #   resp.core_network_policy.dry_run_state #=> String, one of "PENDING", "AVAILABLE", "STALE", "FAILED"
    #   resp.core_network_policy.dry_run_updated_at #=> Time
    #   resp.core_network_policy.dry_run_failure_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutCoreNetworkPolicy AWS API Documentation
    #
    # @overload put_core_network_policy(params = {})
    # @param [Hash] params ({})
    def put_core_network_policy(params = {}, options = {})
      req = build_request(:put_core_network_policy, params)
      req.send_request(options)
    end

    # Creates or updates a resource policy.
    #
    # @option params [required, String] :policy_document
    #   The JSON resource policy document.
    #
    #   **SDK automatically handles json encoding and base64 encoding for you
    #   when the required value (Hash, Array, etc.) is provided according to
    #   the description.**
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource policy.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_resource_policy({
    #     policy_document: "ResourcePolicyDocument", # required
    #     resource_arn: "ResourceArn", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutResourcePolicy AWS API Documentation
    #
    # @overload put_resource_policy(params = {})
    # @param [Hash] params ({})
    def put_resource_policy(params = {}, options = {})
      req = build_request(:put_resource_policy, params)
      req.send_request(options)
    end

    # Registers a transit gateway in your global network. Not all Regions
    # support transit gateways for global networks. For a list of the
    # supported Regions, see [Region Availability][1] in the *Amazon Web
    # Services Transit Gateways for Global Networks User Guide*. The transit
    # gateway can be in any of the supported Amazon Web Services Regions,
    # but it must be owned by the same Amazon Web Services account that owns
    # the global network. You cannot register a transit gateway in more than
    # one global network.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/network-manager/latest/tgwnm/what-are-global-networks.html#nm-available-regions
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #
    # @return [Types::RegisterTransitGatewayResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RegisterTransitGatewayResponse#transit_gateway_registration #transit_gateway_registration} => Types::TransitGatewayRegistration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.register_transit_gateway({
    #     global_network_id: "GlobalNetworkId", # required
    #     transit_gateway_arn: "TransitGatewayArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.transit_gateway_registration.global_network_id #=> String
    #   resp.transit_gateway_registration.transit_gateway_arn #=> String
    #   resp.transit_gateway_registration.state.code #=> String, one of "PENDING", "AVAILABLE", "DELETING", "DELETED", "FAILED"
    #   resp.transit_gateway_registration.state.message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RegisterTransitGateway AWS API Documentation
    #
    # @overload register_transit_gateway(params = {})
    # @param [Hash] params ({})
    def register_transit_gateway(params = {}, options = {})
      req = build_request(:register_transit_gateway, params)
      req.send_request(options)
    end

    # Rejects a core network attachment request.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment.
    #
    # @return [Types::RejectAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RejectAttachmentResponse#attachment #attachment} => Types::Attachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reject_attachment({
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.attachment.core_network_id #=> String
    #   resp.attachment.core_network_arn #=> String
    #   resp.attachment.attachment_id #=> String
    #   resp.attachment.owner_account_id #=> String
    #   resp.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.attachment.edge_location #=> String
    #   resp.attachment.edge_locations #=> Array
    #   resp.attachment.edge_locations[0] #=> String
    #   resp.attachment.resource_arn #=> String
    #   resp.attachment.attachment_policy_rule_number #=> Integer
    #   resp.attachment.segment_name #=> String
    #   resp.attachment.network_function_group_name #=> String
    #   resp.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.attachment.nat_system_route_support #=> Boolean
    #   resp.attachment.tags #=> Array
    #   resp.attachment.tags[0].key #=> String
    #   resp.attachment.tags[0].value #=> String
    #   resp.attachment.proposed_segment_change.tags #=> Array
    #   resp.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.attachment.proposed_segment_change.segment_name #=> String
    #   resp.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.attachment.created_at #=> Time
    #   resp.attachment.updated_at #=> Time
    #   resp.attachment.last_modification_errors #=> Array
    #   resp.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.attachment.last_modification_errors[0].message #=> String
    #   resp.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.attachment.last_modification_errors[0].request_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RejectAttachment AWS API Documentation
    #
    # @overload reject_attachment(params = {})
    # @param [Hash] params ({})
    def reject_attachment(params = {}, options = {})
      req = build_request(:reject_attachment, params)
      req.send_request(options)
    end

    # Removes a routing policy label from an attachment.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network containing the attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment to remove the routing policy label from.
    #
    # @return [Types::RemoveAttachmentRoutingPolicyLabelResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RemoveAttachmentRoutingPolicyLabelResponse#core_network_id #core_network_id} => String
    #   * {Types::RemoveAttachmentRoutingPolicyLabelResponse#attachment_id #attachment_id} => String
    #   * {Types::RemoveAttachmentRoutingPolicyLabelResponse#routing_policy_label #routing_policy_label} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.remove_attachment_routing_policy_label({
    #     core_network_id: "CoreNetworkId", # required
    #     attachment_id: "AttachmentId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_id #=> String
    #   resp.attachment_id #=> String
    #   resp.routing_policy_label #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RemoveAttachmentRoutingPolicyLabel AWS API Documentation
    #
    # @overload remove_attachment_routing_policy_label(params = {})
    # @param [Hash] params ({})
    def remove_attachment_routing_policy_label(params = {}, options = {})
      req = build_request(:remove_attachment_routing_policy_label, params)
      req.send_request(options)
    end

    # Restores a previous policy version as a new, immutable version of a
    # core network policy. A subsequent change set is created showing the
    # differences between the LIVE policy and restored policy.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [required, Integer] :policy_version_id
    #   The ID of the policy version to restore.
    #
    # @return [Types::RestoreCoreNetworkPolicyVersionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RestoreCoreNetworkPolicyVersionResponse#core_network_policy #core_network_policy} => Types::CoreNetworkPolicy
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.restore_core_network_policy_version({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_version_id: 1, # required
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_policy.core_network_id #=> String
    #   resp.core_network_policy.policy_version_id #=> Integer
    #   resp.core_network_policy.alias #=> String, one of "LIVE", "LATEST"
    #   resp.core_network_policy.description #=> String
    #   resp.core_network_policy.created_at #=> Time
    #   resp.core_network_policy.change_set_state #=> String, one of "PENDING_GENERATION", "FAILED_GENERATION", "READY_TO_EXECUTE", "EXECUTING", "EXECUTION_SUCCEEDED", "OUT_OF_DATE"
    #   resp.core_network_policy.policy_errors #=> Array
    #   resp.core_network_policy.policy_errors[0].error_code #=> String
    #   resp.core_network_policy.policy_errors[0].message #=> String
    #   resp.core_network_policy.policy_errors[0].path #=> String
    #   resp.core_network_policy.policy_document #=> String
    #   resp.core_network_policy.dry_run_state #=> String, one of "PENDING", "AVAILABLE", "STALE", "FAILED"
    #   resp.core_network_policy.dry_run_updated_at #=> Time
    #   resp.core_network_policy.dry_run_failure_reason #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RestoreCoreNetworkPolicyVersion AWS API Documentation
    #
    # @overload restore_core_network_policy_version(params = {})
    # @param [Hash] params ({})
    def restore_core_network_policy_version(params = {}, options = {})
      req = build_request(:restore_core_network_policy_version, params)
      req.send_request(options)
    end

    # Starts a dry run of a core network policy version. A dry run
    # calculates the routes that the policy version produces, without
    # applying the policy version to your core network. Use
    # `ListCoreNetworkDryRunRoutes` to compare these routes to the current
    # routes of your core network.
    #
    # The dry run is in the `PENDING` state when it starts, and changes to
    # `AVAILABLE` when its results are ready. To check the state of a dry
    # run, call `GetCoreNetworkPolicy` and check the `DryRunState` of the
    # policy version.
    #
    # @option params [required, String] :core_network_id
    #   The ID of the core network.
    #
    # @option params [required, Integer] :policy_version_id
    #   The ID of the policy version for which to start the dry run.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If a dry run is already in the `PENDING`
    #   state for the policy version, the service returns the current
    #   `DryRunState` of that dry run and doesn't start another dry run.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::StartCoreNetworkPolicyDryRunResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartCoreNetworkPolicyDryRunResponse#core_network_id #core_network_id} => String
    #   * {Types::StartCoreNetworkPolicyDryRunResponse#policy_version_id #policy_version_id} => Integer
    #   * {Types::StartCoreNetworkPolicyDryRunResponse#dry_run_state #dry_run_state} => String
    #
    #
    # @example Example: Example – Starting a dry run of a core network policy version
    #
    #   resp = client.start_core_network_policy_dry_run({
    #     client_token: "a1b2c3d4-5678-90ab-cdef-EXAMPLE11111", 
    #     core_network_id: "core-network-0123456789abcdef0", 
    #     policy_version_id: 2, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     core_network_id: "core-network-0123456789abcdef0", 
    #     dry_run_state: "PENDING", 
    #     policy_version_id: 2, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_core_network_policy_dry_run({
    #     core_network_id: "CoreNetworkId", # required
    #     policy_version_id: 1, # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network_id #=> String
    #   resp.policy_version_id #=> Integer
    #   resp.dry_run_state #=> String, one of "PENDING", "AVAILABLE", "STALE", "FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartCoreNetworkPolicyDryRun AWS API Documentation
    #
    # @overload start_core_network_policy_dry_run(params = {})
    # @param [Hash] params ({})
    def start_core_network_policy_dry_run(params = {}, options = {})
      req = build_request(:start_core_network_policy_dry_run, params)
      req.send_request(options)
    end

    # Enables the Network Manager service for an Amazon Web Services
    # Organization. This can only be called by a management account within
    # the organization.
    #
    # @option params [required, String] :action
    #   The action to take for the update request. This can be either `ENABLE`
    #   or `DISABLE`.
    #
    # @return [Types::StartOrganizationServiceAccessUpdateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartOrganizationServiceAccessUpdateResponse#organization_status #organization_status} => Types::OrganizationStatus
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_organization_service_access_update({
    #     action: "Action", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.organization_status.organization_id #=> String
    #   resp.organization_status.organization_aws_service_access_status #=> String
    #   resp.organization_status.slr_deployment_status #=> String
    #   resp.organization_status.account_status_list #=> Array
    #   resp.organization_status.account_status_list[0].account_id #=> String
    #   resp.organization_status.account_status_list[0].slr_deployment_status #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartOrganizationServiceAccessUpdate AWS API Documentation
    #
    # @overload start_organization_service_access_update(params = {})
    # @param [Hash] params ({})
    def start_organization_service_access_update(params = {}, options = {})
      req = build_request(:start_organization_service_access_update, params)
      req.send_request(options)
    end

    # Starts analyzing the routing path between the specified source and
    # destination. For more information, see [Route Analyzer][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/vpc/latest/tgw/route-analyzer.html
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, Types::RouteAnalysisEndpointOptionsSpecification] :source
    #   The source from which traffic originates.
    #
    # @option params [required, Types::RouteAnalysisEndpointOptionsSpecification] :destination
    #   The destination.
    #
    # @option params [Boolean] :include_return_path
    #   Indicates whether to analyze the return path. The default is `false`.
    #
    # @option params [Boolean] :use_middleboxes
    #   Indicates whether to include the location of middlebox appliances in
    #   the route analysis. The default is `false`.
    #
    # @return [Types::StartRouteAnalysisResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartRouteAnalysisResponse#route_analysis #route_analysis} => Types::RouteAnalysis
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_route_analysis({
    #     global_network_id: "GlobalNetworkId", # required
    #     source: { # required
    #       transit_gateway_attachment_arn: "TransitGatewayAttachmentArn",
    #       ip_address: "IPAddress",
    #     },
    #     destination: { # required
    #       transit_gateway_attachment_arn: "TransitGatewayAttachmentArn",
    #       ip_address: "IPAddress",
    #     },
    #     include_return_path: false,
    #     use_middleboxes: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.route_analysis.global_network_id #=> String
    #   resp.route_analysis.owner_account_id #=> String
    #   resp.route_analysis.route_analysis_id #=> String
    #   resp.route_analysis.start_timestamp #=> Time
    #   resp.route_analysis.status #=> String, one of "RUNNING", "COMPLETED", "FAILED"
    #   resp.route_analysis.source.transit_gateway_attachment_arn #=> String
    #   resp.route_analysis.source.transit_gateway_arn #=> String
    #   resp.route_analysis.source.ip_address #=> String
    #   resp.route_analysis.destination.transit_gateway_attachment_arn #=> String
    #   resp.route_analysis.destination.transit_gateway_arn #=> String
    #   resp.route_analysis.destination.ip_address #=> String
    #   resp.route_analysis.include_return_path #=> Boolean
    #   resp.route_analysis.use_middleboxes #=> Boolean
    #   resp.route_analysis.forward_path.completion_status.result_code #=> String, one of "CONNECTED", "NOT_CONNECTED"
    #   resp.route_analysis.forward_path.completion_status.reason_code #=> String, one of "TRANSIT_GATEWAY_ATTACHMENT_NOT_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_NOT_IN_TRANSIT_GATEWAY", "CYCLIC_PATH_DETECTED", "TRANSIT_GATEWAY_ATTACHMENT_STABLE_ROUTE_TABLE_NOT_FOUND", "ROUTE_NOT_FOUND", "BLACKHOLE_ROUTE_FOR_DESTINATION_FOUND", "INACTIVE_ROUTE_FOR_DESTINATION_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_ATTACH_ARN_NO_MATCH", "MAX_HOPS_EXCEEDED", "POSSIBLE_MIDDLEBOX", "NO_DESTINATION_ARN_PROVIDED"
    #   resp.route_analysis.forward_path.completion_status.reason_context #=> Hash
    #   resp.route_analysis.forward_path.completion_status.reason_context["ReasonContextKey"] #=> String
    #   resp.route_analysis.forward_path.path #=> Array
    #   resp.route_analysis.forward_path.path[0].sequence #=> Integer
    #   resp.route_analysis.forward_path.path[0].resource.registered_gateway_arn #=> String
    #   resp.route_analysis.forward_path.path[0].resource.resource_arn #=> String
    #   resp.route_analysis.forward_path.path[0].resource.resource_type #=> String
    #   resp.route_analysis.forward_path.path[0].resource.definition #=> String
    #   resp.route_analysis.forward_path.path[0].resource.name_tag #=> String
    #   resp.route_analysis.forward_path.path[0].resource.is_middlebox #=> Boolean
    #   resp.route_analysis.forward_path.path[0].destination_cidr_block #=> String
    #   resp.route_analysis.return_path.completion_status.result_code #=> String, one of "CONNECTED", "NOT_CONNECTED"
    #   resp.route_analysis.return_path.completion_status.reason_code #=> String, one of "TRANSIT_GATEWAY_ATTACHMENT_NOT_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_NOT_IN_TRANSIT_GATEWAY", "CYCLIC_PATH_DETECTED", "TRANSIT_GATEWAY_ATTACHMENT_STABLE_ROUTE_TABLE_NOT_FOUND", "ROUTE_NOT_FOUND", "BLACKHOLE_ROUTE_FOR_DESTINATION_FOUND", "INACTIVE_ROUTE_FOR_DESTINATION_FOUND", "TRANSIT_GATEWAY_ATTACHMENT_ATTACH_ARN_NO_MATCH", "MAX_HOPS_EXCEEDED", "POSSIBLE_MIDDLEBOX", "NO_DESTINATION_ARN_PROVIDED"
    #   resp.route_analysis.return_path.completion_status.reason_context #=> Hash
    #   resp.route_analysis.return_path.completion_status.reason_context["ReasonContextKey"] #=> String
    #   resp.route_analysis.return_path.path #=> Array
    #   resp.route_analysis.return_path.path[0].sequence #=> Integer
    #   resp.route_analysis.return_path.path[0].resource.registered_gateway_arn #=> String
    #   resp.route_analysis.return_path.path[0].resource.resource_arn #=> String
    #   resp.route_analysis.return_path.path[0].resource.resource_type #=> String
    #   resp.route_analysis.return_path.path[0].resource.definition #=> String
    #   resp.route_analysis.return_path.path[0].resource.name_tag #=> String
    #   resp.route_analysis.return_path.path[0].resource.is_middlebox #=> Boolean
    #   resp.route_analysis.return_path.path[0].destination_cidr_block #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartRouteAnalysis AWS API Documentation
    #
    # @overload start_route_analysis(params = {})
    # @param [Hash] params ({})
    def start_route_analysis(params = {}, options = {})
      req = build_request(:start_route_analysis, params)
      req.send_request(options)
    end

    # Tags a specified resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Array<Types::Tag>] :tags
    #   The tags to apply to the specified resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "ResourceArn", # required
    #     tags: [ # required
    #       {
    #         key: "TagKey",
    #         value: "TagValue",
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes tags from a specified resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The tag keys to remove from the specified resource.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the NAT configuration of a core network attachment. You can
    # enable or disable NAT gateway support, specify whether the core
    # network installs system routes for the NAT CIDR blocks, and replace
    # the NAT rules of the attachment. Specify at least one of
    # `NatGatewaySupport`, `NatSystemRouteSupport`, or `NatGatewayRules`.
    #
    # Only the core network owner can update the NAT configuration of an
    # attachment. The attachment must be in the `AVAILABLE`,
    # `PENDING_ATTACHMENT_ACCEPTANCE`, or `PENDING_TAG_ACCEPTANCE` state.
    # Changes are applied asynchronously, and the attachment is in the
    # `UPDATING` state while they are applied. If the attachment is pending
    # acceptance, the NAT configuration is stored and is applied after the
    # attachment is accepted.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment to update the NAT configuration for.
    #
    # @option params [String] :nat_gateway_support
    #   Specifies whether to enable or disable NAT gateway support on the
    #   attachment. When you disable NAT gateway support, the attachment keeps
    #   its NAT rules but doesn't apply them. To enable NAT gateway support,
    #   the attachment must have at least one NAT rule, either specified in
    #   this request or already configured on the attachment. If you omit this
    #   parameter, NAT gateway support is unchanged.
    #
    # @option params [Boolean] :nat_system_route_support
    #   Specifies whether the core network installs system routes for the NAT
    #   CIDR blocks of the attachment's NAT rules. System routes have a route
    #   type of `SYSTEM`. NAT is applied to traffic whether or not this option
    #   is enabled. If you omit this parameter, the current value is
    #   unchanged.
    #
    # @option params [Array<Types::NatRuleRequest>] :nat_gateway_rules
    #   The complete set of NAT rules for the attachment, up to 50 rules. The
    #   rules that you specify replace the existing rules of the attachment,
    #   matched by rule number. Existing rules that aren't included in the
    #   request are deleted. To delete all NAT rules, specify an empty list.
    #   You can delete all NAT rules only when NAT gateway support is
    #   disabled, or when you disable it in the same request. If you omit this
    #   parameter, the existing rules are unchanged.
    #
    # @option params [String] :client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::UpdateAttachmentNatConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateAttachmentNatConfigurationResponse#attachment_id #attachment_id} => String
    #   * {Types::UpdateAttachmentNatConfigurationResponse#nat_gateway_support #nat_gateway_support} => String
    #   * {Types::UpdateAttachmentNatConfigurationResponse#nat_system_route_support #nat_system_route_support} => Boolean
    #   * {Types::UpdateAttachmentNatConfigurationResponse#nat_gateway_rules #nat_gateway_rules} => Array&lt;Types::NatRule&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_attachment_nat_configuration({
    #     attachment_id: "AttachmentId", # required
    #     nat_gateway_support: "ENABLE", # accepts ENABLE, DISABLE
    #     nat_system_route_support: false,
    #     nat_gateway_rules: [
    #       {
    #         rule_number: 1, # required
    #         match_source_cidr: "IPAddress", # required
    #         nat_cidr: "IPAddress", # required
    #       },
    #     ],
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.attachment_id #=> String
    #   resp.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.nat_system_route_support #=> Boolean
    #   resp.nat_gateway_rules #=> Array
    #   resp.nat_gateway_rules[0].rule_number #=> Integer
    #   resp.nat_gateway_rules[0].match_source_cidr #=> String
    #   resp.nat_gateway_rules[0].nat_cidr #=> String
    #   resp.nat_gateway_rules[0].state #=> String, one of "CREATING", "MODIFYING", "DELETING", "ACTIVATED", "ACTIVATING", "DEACTIVATED", "DEACTIVATING", "FAILED", "PENDING_ATTACHMENT_ACCEPTANCE"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateAttachmentNatConfiguration AWS API Documentation
    #
    # @overload update_attachment_nat_configuration(params = {})
    # @param [Hash] params ({})
    def update_attachment_nat_configuration(params = {}, options = {})
      req = build_request(:update_attachment_nat_configuration, params)
      req.send_request(options)
    end

    # Updates the information for an existing connection. To remove
    # information for any of the parameters, specify an empty string.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :connection_id
    #   The ID of the connection.
    #
    # @option params [String] :link_id
    #   The ID of the link for the first device in the connection.
    #
    # @option params [String] :connected_link_id
    #   The ID of the link for the second device in the connection.
    #
    # @option params [String] :description
    #   A description of the connection.
    #
    #   Length Constraints: Maximum length of 256 characters.
    #
    # @return [Types::UpdateConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateConnectionResponse#connection #connection} => Types::Connection
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_connection({
    #     global_network_id: "GlobalNetworkId", # required
    #     connection_id: "ConnectionId", # required
    #     link_id: "LinkId",
    #     connected_link_id: "LinkId",
    #     description: "ConstrainedString",
    #   })
    #
    # @example Response structure
    #
    #   resp.connection.connection_id #=> String
    #   resp.connection.connection_arn #=> String
    #   resp.connection.global_network_id #=> String
    #   resp.connection.device_id #=> String
    #   resp.connection.connected_device_id #=> String
    #   resp.connection.link_id #=> String
    #   resp.connection.connected_link_id #=> String
    #   resp.connection.description #=> String
    #   resp.connection.created_at #=> Time
    #   resp.connection.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.connection.tags #=> Array
    #   resp.connection.tags[0].key #=> String
    #   resp.connection.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateConnection AWS API Documentation
    #
    # @overload update_connection(params = {})
    # @param [Hash] params ({})
    def update_connection(params = {}, options = {})
      req = build_request(:update_connection, params)
      req.send_request(options)
    end

    # Updates the description of a context store. The context store must be
    # in the `AVAILABLE` state.
    #
    # @option params [required, String] :context_store_id
    #   The ID of the context store.
    #
    # @option params [String] :description
    #   The new description of the context store.
    #
    #   Constraints: Maximum length of 256 characters. Only printable ASCII
    #   characters are allowed.
    #
    # @return [Types::UpdateContextStoreResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateContextStoreResponse#context_store #context_store} => Types::ContextStore
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_context_store({
    #     context_store_id: "ContextStoreId", # required
    #     description: "ConstrainedString",
    #   })
    #
    # @example Response structure
    #
    #   resp.context_store.global_network_id #=> String
    #   resp.context_store.context_store_id #=> String
    #   resp.context_store.context_store_arn #=> String
    #   resp.context_store.description #=> String
    #   resp.context_store.created_at #=> Time
    #   resp.context_store.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED"
    #   resp.context_store.tags #=> Array
    #   resp.context_store.tags[0].key #=> String
    #   resp.context_store.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateContextStore AWS API Documentation
    #
    # @overload update_context_store(params = {})
    # @param [Hash] params ({})
    def update_context_store(params = {}, options = {})
      req = build_request(:update_context_store, params)
      req.send_request(options)
    end

    # Updates the description of a core network.
    #
    # @option params [required, String] :core_network_id
    #   The ID of a core network.
    #
    # @option params [String] :description
    #   The description of the update.
    #
    # @return [Types::UpdateCoreNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateCoreNetworkResponse#core_network #core_network} => Types::CoreNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_core_network({
    #     core_network_id: "CoreNetworkId", # required
    #     description: "ConstrainedString",
    #   })
    #
    # @example Response structure
    #
    #   resp.core_network.global_network_id #=> String
    #   resp.core_network.core_network_id #=> String
    #   resp.core_network.core_network_arn #=> String
    #   resp.core_network.description #=> String
    #   resp.core_network.created_at #=> Time
    #   resp.core_network.state #=> String, one of "CREATING", "UPDATING", "AVAILABLE", "DELETING"
    #   resp.core_network.segments #=> Array
    #   resp.core_network.segments[0].name #=> String
    #   resp.core_network.segments[0].edge_locations #=> Array
    #   resp.core_network.segments[0].edge_locations[0] #=> String
    #   resp.core_network.segments[0].shared_segments #=> Array
    #   resp.core_network.segments[0].shared_segments[0] #=> String
    #   resp.core_network.network_function_groups #=> Array
    #   resp.core_network.network_function_groups[0].name #=> String
    #   resp.core_network.network_function_groups[0].edge_locations #=> Array
    #   resp.core_network.network_function_groups[0].edge_locations[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_via #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_via[0] #=> String
    #   resp.core_network.network_function_groups[0].segments.send_to #=> Array
    #   resp.core_network.network_function_groups[0].segments.send_to[0] #=> String
    #   resp.core_network.edges #=> Array
    #   resp.core_network.edges[0].edge_location #=> String
    #   resp.core_network.edges[0].asn #=> Integer
    #   resp.core_network.edges[0].inside_cidr_blocks #=> Array
    #   resp.core_network.edges[0].inside_cidr_blocks[0] #=> String
    #   resp.core_network.tags #=> Array
    #   resp.core_network.tags[0].key #=> String
    #   resp.core_network.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateCoreNetwork AWS API Documentation
    #
    # @overload update_core_network(params = {})
    # @param [Hash] params ({})
    def update_core_network(params = {}, options = {})
      req = build_request(:update_core_network, params)
      req.send_request(options)
    end

    # Updates the details for an existing device. To remove information for
    # any of the parameters, specify an empty string.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :device_id
    #   The ID of the device.
    #
    # @option params [Types::AWSLocation] :aws_location
    #   The Amazon Web Services location of the device, if applicable. For an
    #   on-premises device, you can omit this parameter.
    #
    # @option params [String] :description
    #   A description of the device.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @option params [String] :type
    #   The type of the device.
    #
    # @option params [String] :vendor
    #   The vendor of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @option params [String] :model
    #   The model of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @option params [String] :serial_number
    #   The serial number of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @option params [Types::Location] :location
    #   Describes a location.
    #
    # @option params [String] :site_id
    #   The ID of the site.
    #
    # @return [Types::UpdateDeviceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateDeviceResponse#device #device} => Types::Device
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_device({
    #     global_network_id: "GlobalNetworkId", # required
    #     device_id: "DeviceId", # required
    #     aws_location: {
    #       zone: "ConstrainedString",
    #       subnet_arn: "SubnetArn",
    #     },
    #     description: "ConstrainedString",
    #     type: "ConstrainedString",
    #     vendor: "ConstrainedString",
    #     model: "ConstrainedString",
    #     serial_number: "ConstrainedString",
    #     location: {
    #       address: "ConstrainedString",
    #       latitude: "ConstrainedString",
    #       longitude: "ConstrainedString",
    #     },
    #     site_id: "SiteId",
    #   })
    #
    # @example Response structure
    #
    #   resp.device.device_id #=> String
    #   resp.device.device_arn #=> String
    #   resp.device.global_network_id #=> String
    #   resp.device.aws_location.zone #=> String
    #   resp.device.aws_location.subnet_arn #=> String
    #   resp.device.description #=> String
    #   resp.device.type #=> String
    #   resp.device.vendor #=> String
    #   resp.device.model #=> String
    #   resp.device.serial_number #=> String
    #   resp.device.location.address #=> String
    #   resp.device.location.latitude #=> String
    #   resp.device.location.longitude #=> String
    #   resp.device.site_id #=> String
    #   resp.device.created_at #=> Time
    #   resp.device.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.device.tags #=> Array
    #   resp.device.tags[0].key #=> String
    #   resp.device.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateDevice AWS API Documentation
    #
    # @overload update_device(params = {})
    # @param [Hash] params ({})
    def update_device(params = {}, options = {})
      req = build_request(:update_device, params)
      req.send_request(options)
    end

    # Updates the edge locations associated with an Amazon Web Services
    # Direct Connect gateway attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the Direct Connect gateway attachment for the updated edge
    #   locations.
    #
    # @option params [Array<String>] :edge_locations
    #   One or more edge locations to update for the Direct Connect gateway
    #   attachment. The updated array of edge locations overwrites the
    #   previous array of locations. `EdgeLocations` is only used for Direct
    #   Connect gateway attachments.
    #
    # @return [Types::UpdateDirectConnectGatewayAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateDirectConnectGatewayAttachmentResponse#direct_connect_gateway_attachment #direct_connect_gateway_attachment} => Types::DirectConnectGatewayAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_direct_connect_gateway_attachment({
    #     attachment_id: "AttachmentId", # required
    #     edge_locations: ["ExternalRegionCode"],
    #   })
    #
    # @example Response structure
    #
    #   resp.direct_connect_gateway_attachment.attachment.core_network_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.core_network_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.owner_account_id #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.direct_connect_gateway_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.direct_connect_gateway_attachment.attachment.edge_location #=> String
    #   resp.direct_connect_gateway_attachment.attachment.edge_locations #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.edge_locations[0] #=> String
    #   resp.direct_connect_gateway_attachment.attachment.resource_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.segment_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.network_function_group_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.direct_connect_gateway_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.direct_connect_gateway_attachment.attachment.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.direct_connect_gateway_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.direct_connect_gateway_attachment.attachment.created_at #=> Time
    #   resp.direct_connect_gateway_attachment.attachment.updated_at #=> Time
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors #=> Array
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.direct_connect_gateway_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.direct_connect_gateway_attachment.direct_connect_gateway_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateDirectConnectGatewayAttachment AWS API Documentation
    #
    # @overload update_direct_connect_gateway_attachment(params = {})
    # @param [Hash] params ({})
    def update_direct_connect_gateway_attachment(params = {}, options = {})
      req = build_request(:update_direct_connect_gateway_attachment, params)
      req.send_request(options)
    end

    # Updates an existing global network. To remove information for any of
    # the parameters, specify an empty string.
    #
    # @option params [required, String] :global_network_id
    #   The ID of your global network.
    #
    # @option params [String] :description
    #   A description of the global network.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @return [Types::UpdateGlobalNetworkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateGlobalNetworkResponse#global_network #global_network} => Types::GlobalNetwork
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_global_network({
    #     global_network_id: "GlobalNetworkId", # required
    #     description: "ConstrainedString",
    #   })
    #
    # @example Response structure
    #
    #   resp.global_network.global_network_id #=> String
    #   resp.global_network.global_network_arn #=> String
    #   resp.global_network.description #=> String
    #   resp.global_network.created_at #=> Time
    #   resp.global_network.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.global_network.tags #=> Array
    #   resp.global_network.tags[0].key #=> String
    #   resp.global_network.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateGlobalNetwork AWS API Documentation
    #
    # @overload update_global_network(params = {})
    # @param [Hash] params ({})
    def update_global_network(params = {}, options = {})
      req = build_request(:update_global_network, params)
      req.send_request(options)
    end

    # Updates the details for an existing link. To remove information for
    # any of the parameters, specify an empty string.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :link_id
    #   The ID of the link.
    #
    # @option params [String] :description
    #   A description of the link.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @option params [String] :type
    #   The type of the link.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @option params [Types::Bandwidth] :bandwidth
    #   The upload and download speed in Mbps.
    #
    # @option params [String] :provider
    #   The provider of the link.
    #
    #   Constraints: Maximum length of 128 characters.
    #
    # @return [Types::UpdateLinkResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateLinkResponse#link #link} => Types::Link
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_link({
    #     global_network_id: "GlobalNetworkId", # required
    #     link_id: "LinkId", # required
    #     description: "ConstrainedString",
    #     type: "ConstrainedString",
    #     bandwidth: {
    #       upload_speed: 1,
    #       download_speed: 1,
    #     },
    #     provider: "ConstrainedString",
    #   })
    #
    # @example Response structure
    #
    #   resp.link.link_id #=> String
    #   resp.link.link_arn #=> String
    #   resp.link.global_network_id #=> String
    #   resp.link.site_id #=> String
    #   resp.link.description #=> String
    #   resp.link.type #=> String
    #   resp.link.bandwidth.upload_speed #=> Integer
    #   resp.link.bandwidth.download_speed #=> Integer
    #   resp.link.provider #=> String
    #   resp.link.created_at #=> Time
    #   resp.link.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.link.tags #=> Array
    #   resp.link.tags[0].key #=> String
    #   resp.link.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateLink AWS API Documentation
    #
    # @overload update_link(params = {})
    # @param [Hash] params ({})
    def update_link(params = {}, options = {})
      req = build_request(:update_link, params)
      req.send_request(options)
    end

    # Updates the resource metadata for the specified global network.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :resource_arn
    #   The ARN of the resource.
    #
    # @option params [required, Hash<String,String>] :metadata
    #   The resource metadata.
    #
    # @return [Types::UpdateNetworkResourceMetadataResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateNetworkResourceMetadataResponse#resource_arn #resource_arn} => String
    #   * {Types::UpdateNetworkResourceMetadataResponse#metadata #metadata} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_network_resource_metadata({
    #     global_network_id: "GlobalNetworkId", # required
    #     resource_arn: "ResourceArn", # required
    #     metadata: { # required
    #       "ConstrainedString" => "ConstrainedString",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_arn #=> String
    #   resp.metadata #=> Hash
    #   resp.metadata["ConstrainedString"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateNetworkResourceMetadata AWS API Documentation
    #
    # @overload update_network_resource_metadata(params = {})
    # @param [Hash] params ({})
    def update_network_resource_metadata(params = {}, options = {})
      req = build_request(:update_network_resource_metadata, params)
      req.send_request(options)
    end

    # Updates the name or the Regions of a network scope. You must specify
    # at least one of `Name` or `NetworkScopeRegions`. The network scope
    # must be in the `AVAILABLE` state. You can't change the access mode of
    # a network scope.
    #
    # A change to the Regions takes effect asynchronously, and the network
    # scope is in the `UPDATING` state until the change is complete. A
    # change to the name only takes effect immediately.
    #
    # @option params [required, String] :network_scope_id
    #   The ID of the network scope to update.
    #
    # @option params [String] :name
    #   The new name of the network scope. The name can be up to 128
    #   characters long and can contain letters, numbers, and spaces, as well
    #   as the following characters: . \_ : / + = @ -. If you omit this
    #   parameter, the name is unchanged.
    #
    # @option params [Array<String>] :network_scope_regions
    #   The complete set of AWS Regions for the network scope. The Regions
    #   that you specify replace the existing Regions of the network scope.
    #   Each Region must be one where AWS Ops Agent for networking is
    #   available. If you omit this parameter, the Regions are unchanged.
    #
    # @return [Types::UpdateNetworkScopeResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateNetworkScopeResponse#network_scope #network_scope} => Types::NetworkScope
    #
    #
    # @example Example: Example – Adding a Region to a network scope
    #
    #   resp = client.update_network_scope({
    #     network_scope_id: "network-scope-0123456789abcdef0", 
    #     network_scope_regions: [
    #       "us-east-1", 
    #       "us-west-2", 
    #       "eu-west-1", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     network_scope: {
    #       access_mode: "ACCOUNTS", 
    #       created_at: Time.parse("2026-12-02T17:00:00Z"), 
    #       name: "production-network", 
    #       network_scope_arn: "arn:aws:networkmanager:us-east-1:111122223333:network-scope/network-scope-0123456789abcdef0", 
    #       network_scope_id: "network-scope-0123456789abcdef0", 
    #       network_scope_regions: [
    #         "us-east-1", 
    #         "us-west-2", 
    #         "eu-west-1", 
    #       ], 
    #       state: "UPDATING", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_network_scope({
    #     network_scope_id: "NetworkScopeId", # required
    #     name: "ResourceName",
    #     network_scope_regions: ["ExternalRegionCode"],
    #   })
    #
    # @example Response structure
    #
    #   resp.network_scope.network_scope_id #=> String
    #   resp.network_scope.network_scope_arn #=> String
    #   resp.network_scope.name #=> String
    #   resp.network_scope.access_mode #=> String, one of "ACCOUNTS", "ORGANIZATIONS"
    #   resp.network_scope.network_scope_regions #=> Array
    #   resp.network_scope.network_scope_regions[0] #=> String
    #   resp.network_scope.state #=> String, one of "PENDING", "AVAILABLE", "UPDATING", "DELETING", "DELETED", "FAILED"
    #   resp.network_scope.state_reason.code #=> String, one of "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", "NETWORK_SECURITY_ANALYSIS_SERVICE_ACCESS_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_TYPE_NOT_ENABLED", "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", "PRINCIPALS_NOT_FULLY_COVERED"
    #   resp.network_scope.state_reason.message #=> String
    #   resp.network_scope.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateNetworkScope AWS API Documentation
    #
    # @overload update_network_scope(params = {})
    # @param [Hash] params ({})
    def update_network_scope(params = {}, options = {})
      req = build_request(:update_network_scope, params)
      req.send_request(options)
    end

    # Updates the information for an existing site. To remove information
    # for any of the parameters, specify an empty string.
    #
    # @option params [required, String] :global_network_id
    #   The ID of the global network.
    #
    # @option params [required, String] :site_id
    #   The ID of your site.
    #
    # @option params [String] :description
    #   A description of your site.
    #
    #   Constraints: Maximum length of 256 characters.
    #
    # @option params [Types::Location] :location
    #   The site location:
    #
    #   * `Address`: The physical address of the site.
    #
    #   * `Latitude`: The latitude of the site.
    #
    #   * `Longitude`: The longitude of the site.
    #
    # @return [Types::UpdateSiteResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateSiteResponse#site #site} => Types::Site
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_site({
    #     global_network_id: "GlobalNetworkId", # required
    #     site_id: "SiteId", # required
    #     description: "ConstrainedString",
    #     location: {
    #       address: "ConstrainedString",
    #       latitude: "ConstrainedString",
    #       longitude: "ConstrainedString",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.site.site_id #=> String
    #   resp.site.site_arn #=> String
    #   resp.site.global_network_id #=> String
    #   resp.site.description #=> String
    #   resp.site.location.address #=> String
    #   resp.site.location.latitude #=> String
    #   resp.site.location.longitude #=> String
    #   resp.site.created_at #=> Time
    #   resp.site.state #=> String, one of "PENDING", "AVAILABLE", "DELETING", "UPDATING"
    #   resp.site.tags #=> Array
    #   resp.site.tags[0].key #=> String
    #   resp.site.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateSite AWS API Documentation
    #
    # @overload update_site(params = {})
    # @param [Hash] params ({})
    def update_site(params = {}, options = {})
      req = build_request(:update_site, params)
      req.send_request(options)
    end

    # Updates the description or the Regions of an SSE connect. Specify at
    # least one of `Description` or `SseRegions`. You can't change the SSE
    # provider. The SSE connect must be in the `AVAILABLE` state.
    #
    # You can't remove a Region while a core network is attached to the SSE
    # connect in that Region. Update the core network attachment first.
    #
    # @option params [required, String] :sse_connect_id
    #   The ID of the SSE connect to update.
    #
    # @option params [Array<String>] :sse_regions
    #   The complete list of Regions where the SSE connect peers with the SSE
    #   provider. This list replaces the current Regions. You must specify at
    #   least two Regions, and the SSE provider must be available in each
    #   Region. If you omit this parameter, the Regions are unchanged.
    #
    # @option params [String] :description
    #   The new description of the SSE connect. If you omit this parameter,
    #   the description is unchanged.
    #
    # @option params [Boolean] :dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #
    # @return [Types::UpdateSseConnectResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateSseConnectResponse#sse_connect #sse_connect} => Types::SseConnect
    #
    #
    # @example Example: To update the Regions of an SSE connect
    #
    #   # The following example replaces the Regions of an SSE connect with aa-example-1, aa-example-2, and aa-example-3.
    #
    #   resp = client.update_sse_connect({
    #     sse_connect_id: "sse-connect-1234567890abcdef0", 
    #     sse_regions: [
    #       "aa-example-1", 
    #       "aa-example-2", 
    #       "aa-example-3", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     sse_connect: {
    #       description: "Branch internet egress", 
    #       partner_link_status: "LINKED", 
    #       sse_connect_arn: "arn:aws:networkmanager::111122223333:sse-connect/sse-connect-1234567890abcdef0", 
    #       sse_connect_id: "sse-connect-1234567890abcdef0", 
    #       sse_regions: [
    #         {
    #           region_name: "aa-example-1", 
    #         }, 
    #         {
    #           region_name: "aa-example-2", 
    #         }, 
    #         {
    #           region_name: "aa-example-3", 
    #         }, 
    #       ], 
    #       sse_vendor: "PALO_ALTO", 
    #       state: "UPDATING", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_sse_connect({
    #     sse_connect_id: "SseConnectId", # required
    #     sse_regions: ["ExternalRegionCode"],
    #     description: "ConstrainedString",
    #     dry_run: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.sse_connect.sse_connect_id #=> String
    #   resp.sse_connect.sse_connect_arn #=> String
    #   resp.sse_connect.description #=> String
    #   resp.sse_connect.sse_regions #=> Array
    #   resp.sse_connect.sse_regions[0].region_name #=> String
    #   resp.sse_connect.sse_regions[0].peer_health_status #=> String, one of "HEALTHY", "UNHEALTHY"
    #   resp.sse_connect.attachment_regions #=> Array
    #   resp.sse_connect.attachment_regions[0].region_name #=> String
    #   resp.sse_connect.sse_vendor #=> String
    #   resp.sse_connect.state #=> String, one of "CREATING", "AVAILABLE", "UPDATING", "FAILED", "DELETING", "DELETED"
    #   resp.sse_connect.partner_link_status #=> String, one of "PENDING", "LINKED", "NOT_LINKED"
    #   resp.sse_connect.created_at #=> Time
    #   resp.sse_connect.updated_at #=> Time
    #   resp.sse_connect.tags #=> Array
    #   resp.sse_connect.tags[0].key #=> String
    #   resp.sse_connect.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateSseConnect AWS API Documentation
    #
    # @overload update_sse_connect(params = {})
    # @param [Hash] params ({})
    def update_sse_connect(params = {}, options = {})
      req = build_request(:update_sse_connect, params)
      req.send_request(options)
    end

    # Updates a VPC attachment.
    #
    # @option params [required, String] :attachment_id
    #   The ID of the attachment.
    #
    # @option params [Array<String>] :add_subnet_arns
    #   Adds a subnet ARN to the VPC attachment.
    #
    # @option params [Array<String>] :remove_subnet_arns
    #   Removes a subnet ARN from the attachment.
    #
    # @option params [Types::VpcOptions] :options
    #   Additional options for updating the VPC attachment.
    #
    # @return [Types::UpdateVpcAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateVpcAttachmentResponse#vpc_attachment #vpc_attachment} => Types::VpcAttachment
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_vpc_attachment({
    #     attachment_id: "AttachmentId", # required
    #     add_subnet_arns: ["SubnetArn"],
    #     remove_subnet_arns: ["SubnetArn"],
    #     options: {
    #       ipv_6_support: false,
    #       appliance_mode_support: false,
    #       dns_support: false,
    #       security_group_referencing_support: false,
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.vpc_attachment.attachment.core_network_id #=> String
    #   resp.vpc_attachment.attachment.core_network_arn #=> String
    #   resp.vpc_attachment.attachment.attachment_id #=> String
    #   resp.vpc_attachment.attachment.owner_account_id #=> String
    #   resp.vpc_attachment.attachment.attachment_type #=> String, one of "CONNECT", "SITE_TO_SITE_VPN", "VPC", "DIRECT_CONNECT_GATEWAY", "TRANSIT_GATEWAY_ROUTE_TABLE"
    #   resp.vpc_attachment.attachment.state #=> String, one of "REJECTED", "PENDING_ATTACHMENT_ACCEPTANCE", "CREATING", "FAILED", "AVAILABLE", "UPDATING", "PENDING_NETWORK_UPDATE", "PENDING_TAG_ACCEPTANCE", "DELETING"
    #   resp.vpc_attachment.attachment.edge_location #=> String
    #   resp.vpc_attachment.attachment.edge_locations #=> Array
    #   resp.vpc_attachment.attachment.edge_locations[0] #=> String
    #   resp.vpc_attachment.attachment.resource_arn #=> String
    #   resp.vpc_attachment.attachment.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.segment_name #=> String
    #   resp.vpc_attachment.attachment.network_function_group_name #=> String
    #   resp.vpc_attachment.attachment.nat_gateway_support #=> String, one of "ENABLED", "ENABLING", "DISABLED", "DISABLING", "PENDING_ATTACHMENT_ACCEPTANCE"
    #   resp.vpc_attachment.attachment.nat_system_route_support #=> Boolean
    #   resp.vpc_attachment.attachment.tags #=> Array
    #   resp.vpc_attachment.attachment.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags #=> Array
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_segment_change.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.proposed_segment_change.segment_name #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags #=> Array
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags[0].key #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.tags[0].value #=> String
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.attachment_policy_rule_number #=> Integer
    #   resp.vpc_attachment.attachment.proposed_network_function_group_change.network_function_group_name #=> String
    #   resp.vpc_attachment.attachment.created_at #=> Time
    #   resp.vpc_attachment.attachment.updated_at #=> Time
    #   resp.vpc_attachment.attachment.last_modification_errors #=> Array
    #   resp.vpc_attachment.attachment.last_modification_errors[0].code #=> String, one of "VPC_NOT_FOUND", "SUBNET_NOT_FOUND", "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", "SUBNET_NO_FREE_ADDRESSES", "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", "SUBNET_NO_IPV6_CIDRS", "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", "VPN_CONNECTION_NOT_FOUND", "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", "DIRECT_CONNECT_GATEWAY_NOT_FOUND", "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", "VPN_EXISTING_ASSOCIATIONS", "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", "VPC_UNSUPPORTED_FEATURES", "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", "CREATION_FAILED", "UPDATE_FAILED", "DELETION_FAILED"
    #   resp.vpc_attachment.attachment.last_modification_errors[0].message #=> String
    #   resp.vpc_attachment.attachment.last_modification_errors[0].resource_arn #=> String
    #   resp.vpc_attachment.attachment.last_modification_errors[0].request_id #=> String
    #   resp.vpc_attachment.subnet_arns #=> Array
    #   resp.vpc_attachment.subnet_arns[0] #=> String
    #   resp.vpc_attachment.options.ipv_6_support #=> Boolean
    #   resp.vpc_attachment.options.appliance_mode_support #=> Boolean
    #   resp.vpc_attachment.options.dns_support #=> Boolean
    #   resp.vpc_attachment.options.security_group_referencing_support #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateVpcAttachment AWS API Documentation
    #
    # @overload update_vpc_attachment(params = {})
    # @param [Hash] params ({})
    def update_vpc_attachment(params = {}, options = {})
      req = build_request(:update_vpc_attachment, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::NetworkManager')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-networkmanager'
      context[:gem_version] = '1.101.0'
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
