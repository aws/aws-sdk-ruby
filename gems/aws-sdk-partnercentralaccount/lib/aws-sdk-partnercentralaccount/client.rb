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

module Aws::PartnerCentralAccount
  # An API client for PartnerCentralAccount.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::PartnerCentralAccount::Client.new(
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

    @identifier = :partnercentralaccount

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
    add_plugin(Aws::PartnerCentralAccount::Plugins::Endpoints)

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
    #   @option options [Aws::PartnerCentralAccount::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::PartnerCentralAccount::EndpointParameters`.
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

    # Accepts a connection invitation from another partner, establishing a
    # formal partnership connection between the two parties.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the connection invitation exists.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the connection invitation to accept.
    #
    # @option params [required, String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::AcceptConnectionInvitationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptConnectionInvitationResponse#connection #connection} => Types::Connection
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_connection_invitation({
    #     catalog: "Catalog", # required
    #     identifier: "ConnectionInvitationId", # required
    #     client_token: "ClientToken", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.connection.catalog #=> String
    #   resp.connection.id #=> String
    #   resp.connection.arn #=> String
    #   resp.connection.other_participant_account_id #=> String
    #   resp.connection.updated_at #=> Time
    #   resp.connection.connection_types #=> Hash
    #   resp.connection.connection_types["ConnectionType"].created_at #=> Time
    #   resp.connection.connection_types["ConnectionType"].inviter_email #=> String
    #   resp.connection.connection_types["ConnectionType"].inviter_name #=> String
    #   resp.connection.connection_types["ConnectionType"].status #=> String, one of "ACTIVE", "CANCELED"
    #   resp.connection.connection_types["ConnectionType"].canceled_at #=> Time
    #   resp.connection.connection_types["ConnectionType"].canceled_by #=> String
    #   resp.connection.connection_types["ConnectionType"].other_participant.partner_profile.id #=> String
    #   resp.connection.connection_types["ConnectionType"].other_participant.partner_profile.name #=> String
    #   resp.connection.connection_types["ConnectionType"].other_participant.seller_profile.id #=> String
    #   resp.connection.connection_types["ConnectionType"].other_participant.seller_profile.name #=> String
    #   resp.connection.connection_types["ConnectionType"].other_participant.account.name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AcceptConnectionInvitation AWS API Documentation
    #
    # @overload accept_connection_invitation(params = {})
    # @param [Hash] params ({})
    def accept_connection_invitation(params = {}, options = {})
      req = build_request(:accept_connection_invitation, params)
      req.send_request(options)
    end

    # Associates an email domain with AWS training and certification for the
    # partner account, enabling automatic verification of employee
    # certifications.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :email
    #   The email address used to verify domain ownership for AWS training and
    #   certification association.
    #
    # @option params [required, String] :email_verification_code
    #   The verification code sent to the email address to confirm domain
    #   ownership.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_aws_training_certification_email_domain({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     client_token: "ClientToken",
    #     email: "Email", # required
    #     email_verification_code: "EmailVerificationCode", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AssociateAwsTrainingCertificationEmailDomain AWS API Documentation
    #
    # @overload associate_aws_training_certification_email_domain(params = {})
    # @param [Hash] params ({})
    def associate_aws_training_certification_email_domain(params = {}, options = {})
      req = build_request(:associate_aws_training_certification_email_domain, params)
      req.send_request(options)
    end

    # Links an item in a business plan to an opportunity or a campaign in
    # AWS Partner Central. If the link already exists, the request succeeds
    # without changing anything. You can link items in a plan of any status,
    # and each item can have up to 20 associations.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :plan_item_id
    #   The ID of the business plan item to link.
    #
    # @option params [required, String] :association_resource_identifier
    #   The Amazon Resource Name (ARN) of the opportunity or campaign to link
    #   to the item. Its catalog must match `Catalog`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Associate an opportunity with a business plan item
    #
    #   resp = client.associate_business_plan({
    #     association_resource_identifier: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/opportunity/O1234567890", 
    #     catalog: "AWS", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #     plan_item_id: "bpitem-5abcd3ef6gh7k", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_business_plan({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     plan_item_id: "BusinessPlanItemId", # required
    #     association_resource_identifier: "AssociationResourceIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AssociateBusinessPlan AWS API Documentation
    #
    # @overload associate_business_plan(params = {})
    # @param [Hash] params ({})
    def associate_business_plan(params = {}, options = {})
      req = build_request(:associate_business_plan, params)
      req.send_request(options)
    end

    # Cancels a business plan in `DRAFT`, `IN_REVIEW`, or `ACTIVE` status
    # and returns the canceled plan. You can't undo this action. Canceling
    # an `IN_REVIEW` plan also cancels its open submission task.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CancelBusinessPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelBusinessPlanResponse#id #id} => String
    #   * {Types::CancelBusinessPlanResponse#arn #arn} => String
    #   * {Types::CancelBusinessPlanResponse#catalog #catalog} => String
    #   * {Types::CancelBusinessPlanResponse#name #name} => String
    #   * {Types::CancelBusinessPlanResponse#ended_at #ended_at} => Time
    #   * {Types::CancelBusinessPlanResponse#location #location} => String
    #   * {Types::CancelBusinessPlanResponse#analysis_document #analysis_document} => String
    #   * {Types::CancelBusinessPlanResponse#status #status} => String
    #   * {Types::CancelBusinessPlanResponse#created_at #created_at} => Time
    #   * {Types::CancelBusinessPlanResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Cancel a business plan
    #
    #   resp = client.cancel_business_plan({
    #     catalog: "AWS", 
    #     client_token: "cancel-bp-2026-emea-v1", 
    #     identifier: "bp-3jwr6tbe5pcly", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     analysis_document: "# Partnership Overview\n\nExpansion plan for co-sell motions in Europe, the Middle East and Africa.", 
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-3jwr6tbe5pcly", 
    #     catalog: "AWS", 
    #     created_at: Time.parse("2026-07-14T09:00:00.000Z"), 
    #     ended_at: Time.parse("2026-12-31T00:00:00.000Z"), 
    #     id: "bp-3jwr6tbe5pcly", 
    #     location: "EUROPE_MIDDLE_EAST_AND_AFRICA", 
    #     name: "AnyCompany FY2026 EMEA Expansion Plan", 
    #     status: "CANCELED", 
    #     updated_at: Time.parse("2026-09-02T10:05:00.000Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_business_plan({
    #     catalog: "Catalog", # required
    #     identifier: "BusinessPlanIdentifier", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.name #=> String
    #   resp.ended_at #=> Time
    #   resp.location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.analysis_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "CANCELED", "COMPLETED", "IN_REVIEW"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelBusinessPlan AWS API Documentation
    #
    # @overload cancel_business_plan(params = {})
    # @param [Hash] params ({})
    def cancel_business_plan(params = {}, options = {})
      req = build_request(:cancel_business_plan, params)
      req.send_request(options)
    end

    # Cancels the open submission task of a business plan, which withdraws
    # the plan from review. The task status changes to `CANCELED`, and the
    # plan returns from `IN_REVIEW` to `DRAFT` status. You can cancel only
    # the plan's most recent submission task, and only while its status is
    # `IN_PROGRESS`.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :task_id
    #   The ID of the submission task to cancel. It must be the plan's most
    #   recent submission task, and its status must be `IN_PROGRESS`.
    #
    # @return [Types::CancelBusinessPlanSubmissionTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#id #id} => String
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#arn #arn} => String
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#catalog #catalog} => String
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#task_id #task_id} => String
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#status #status} => String
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#started_at #started_at} => Time
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#ended_at #ended_at} => Time
    #   * {Types::CancelBusinessPlanSubmissionTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::BusinessPlanErrorDetail&gt;
    #
    #
    # @example Example: Cancel a submission that is in review
    #
    #   resp = client.cancel_business_plan_submission_task({
    #     catalog: "AWS", 
    #     client_token: "cancel-submit-bp-2026-v1", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #     task_id: "bptask-2a3b4c5d6e7fh", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     ended_at: Time.parse("2026-10-20T11:05:00.000Z"), 
    #     id: "bp-7fkq2mxd4hzna", 
    #     started_at: Time.parse("2026-10-20T09:20:00.000Z"), 
    #     status: "CANCELED", 
    #     task_id: "bptask-2a3b4c5d6e7fh", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_business_plan_submission_task({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     client_token: "ClientToken",
    #     task_id: "BusinessPlanSubmissionTaskId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED", "CANCELED"
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].reason #=> String, one of "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", "INCOMPATIBLE_LEGAL_NAME", "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", "INVALID_ACCOUNT_LINKING_STATUS", "INVALID_ACCOUNT_STATE", "INCOMPATIBLE_DOMAIN", "INELIGIBLE_ACCOUNT_TIER", "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_PRIMARY_PARTNER", "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", "QUALIFICATIONS_ASSOCIATION_EXISTS", "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", "INCOMPATIBLE_BUSINESS_PLAN_DATE", "INVALID_VALUE", "INCOMPATIBLE_CATALOG", "INCOMPATIBLE_LOCATION", "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_ITEM", "INCOMPATIBLE_ASSOCIATION_RESOURCE", "INCOMPATIBLE_ANALYSIS_DOCUMENT", "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", "INTERNAL_PROCESSING_ERROR", "REWORK_NEEDED"
    #   resp.error_detail_list[0].name #=> String
    #   resp.error_detail_list[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelBusinessPlanSubmissionTask AWS API Documentation
    #
    # @overload cancel_business_plan_submission_task(params = {})
    # @param [Hash] params ({})
    def cancel_business_plan_submission_task(params = {}, options = {})
      req = build_request(:cancel_business_plan_submission_task, params)
      req.send_request(options)
    end

    # Cancels an existing connection between partners, terminating the
    # partnership relationship.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the connection exists.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the connection to cancel.
    #
    # @option params [required, String] :connection_type
    #   The type of connection to cancel (e.g., reseller, distributor,
    #   technology partner).
    #
    # @option params [required, String] :reason
    #   The reason for canceling the connection, providing context for the
    #   termination.
    #
    # @option params [required, String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CancelConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelConnectionResponse#catalog #catalog} => String
    #   * {Types::CancelConnectionResponse#id #id} => String
    #   * {Types::CancelConnectionResponse#arn #arn} => String
    #   * {Types::CancelConnectionResponse#other_participant_account_id #other_participant_account_id} => String
    #   * {Types::CancelConnectionResponse#updated_at #updated_at} => Time
    #   * {Types::CancelConnectionResponse#connection_types #connection_types} => Hash&lt;String,Types::ConnectionTypeDetail&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_connection({
    #     catalog: "Catalog", # required
    #     identifier: "ConnectionId", # required
    #     connection_type: "OPPORTUNITY_COLLABORATION", # required, accepts OPPORTUNITY_COLLABORATION, SUBSIDIARY
    #     reason: "CancelConnectionRequestReasonString", # required
    #     client_token: "ClientToken", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.other_participant_account_id #=> String
    #   resp.updated_at #=> Time
    #   resp.connection_types #=> Hash
    #   resp.connection_types["ConnectionType"].created_at #=> Time
    #   resp.connection_types["ConnectionType"].inviter_email #=> String
    #   resp.connection_types["ConnectionType"].inviter_name #=> String
    #   resp.connection_types["ConnectionType"].status #=> String, one of "ACTIVE", "CANCELED"
    #   resp.connection_types["ConnectionType"].canceled_at #=> Time
    #   resp.connection_types["ConnectionType"].canceled_by #=> String
    #   resp.connection_types["ConnectionType"].other_participant.partner_profile.id #=> String
    #   resp.connection_types["ConnectionType"].other_participant.partner_profile.name #=> String
    #   resp.connection_types["ConnectionType"].other_participant.seller_profile.id #=> String
    #   resp.connection_types["ConnectionType"].other_participant.seller_profile.name #=> String
    #   resp.connection_types["ConnectionType"].other_participant.account.name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelConnection AWS API Documentation
    #
    # @overload cancel_connection(params = {})
    # @param [Hash] params ({})
    def cancel_connection(params = {}, options = {})
      req = build_request(:cancel_connection, params)
      req.send_request(options)
    end

    # Cancels a pending connection invitation before it has been accepted or
    # rejected.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the connection invitation exists.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the connection invitation to cancel.
    #
    # @option params [required, String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CancelConnectionInvitationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelConnectionInvitationResponse#catalog #catalog} => String
    #   * {Types::CancelConnectionInvitationResponse#id #id} => String
    #   * {Types::CancelConnectionInvitationResponse#arn #arn} => String
    #   * {Types::CancelConnectionInvitationResponse#connection_id #connection_id} => String
    #   * {Types::CancelConnectionInvitationResponse#connection_type #connection_type} => String
    #   * {Types::CancelConnectionInvitationResponse#created_at #created_at} => Time
    #   * {Types::CancelConnectionInvitationResponse#updated_at #updated_at} => Time
    #   * {Types::CancelConnectionInvitationResponse#expires_at #expires_at} => Time
    #   * {Types::CancelConnectionInvitationResponse#other_participant_identifier #other_participant_identifier} => String
    #   * {Types::CancelConnectionInvitationResponse#participant_type #participant_type} => String
    #   * {Types::CancelConnectionInvitationResponse#status #status} => String
    #   * {Types::CancelConnectionInvitationResponse#invitation_message #invitation_message} => String
    #   * {Types::CancelConnectionInvitationResponse#inviter_email #inviter_email} => String
    #   * {Types::CancelConnectionInvitationResponse#inviter_name #inviter_name} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_connection_invitation({
    #     catalog: "Catalog", # required
    #     identifier: "ConnectionInvitationId", # required
    #     client_token: "ClientToken", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.connection_id #=> String
    #   resp.connection_type #=> String, one of "OPPORTUNITY_COLLABORATION", "SUBSIDIARY"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.expires_at #=> Time
    #   resp.other_participant_identifier #=> String
    #   resp.participant_type #=> String, one of "SENDER", "RECEIVER"
    #   resp.status #=> String, one of "PENDING", "ACCEPTED", "REJECTED", "CANCELED", "EXPIRED"
    #   resp.invitation_message #=> String
    #   resp.inviter_email #=> String
    #   resp.inviter_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelConnectionInvitation AWS API Documentation
    #
    # @overload cancel_connection_invitation(params = {})
    # @param [Hash] params ({})
    def cancel_connection_invitation(params = {}, options = {})
      req = build_request(:cancel_connection_invitation, params)
      req.send_request(options)
    end

    # Cancels an in-progress profile update task, stopping any pending
    # changes to the partner profile.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :task_id
    #   The unique identifier of the profile update task to cancel.
    #
    # @return [Types::CancelProfileUpdateTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CancelProfileUpdateTaskResponse#catalog #catalog} => String
    #   * {Types::CancelProfileUpdateTaskResponse#arn #arn} => String
    #   * {Types::CancelProfileUpdateTaskResponse#id #id} => String
    #   * {Types::CancelProfileUpdateTaskResponse#task_id #task_id} => String
    #   * {Types::CancelProfileUpdateTaskResponse#task_details #task_details} => Types::TaskDetails
    #   * {Types::CancelProfileUpdateTaskResponse#started_at #started_at} => Time
    #   * {Types::CancelProfileUpdateTaskResponse#status #status} => String
    #   * {Types::CancelProfileUpdateTaskResponse#ended_at #ended_at} => Time
    #   * {Types::CancelProfileUpdateTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::ErrorDetail&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_profile_update_task({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     client_token: "ClientToken",
    #     task_id: "ProfileTaskId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.task_id #=> String
    #   resp.task_details.display_name #=> String
    #   resp.task_details.description #=> String
    #   resp.task_details.website_url #=> String
    #   resp.task_details.logo_url #=> String
    #   resp.task_details.primary_solution_type #=> String, one of "SOFTWARE_PRODUCTS", "CONSULTING_SERVICES", "PROFESSIONAL_SERVICES", "MANAGED_SERVICES", "HARDWARE_PRODUCTS", "COMMUNICATION_SERVICES", "VALUE_ADDED_RESALE_AWS_SERVICES", "TRAINING_SERVICES"
    #   resp.task_details.industry_segments #=> Array
    #   resp.task_details.industry_segments[0] #=> String, one of "AGRICULTURE_MINING", "BIOTECHNOLOGY", "BUSINESS_CONSUMER_SERVICES", "BUSINESS_SERV", "COMMUNICATIONS", "COMPUTER_HARDWARE", "COMPUTERS_ELECTRONICS", "COMPUTER_SOFTWARE", "CONSUMER_GOODS", "CONSUMER_RELATED", "EDUCATION", "ENERGY_UTILITIES", "FINANCIAL_SERVICES", "GAMING", "GOVERNMENT", "GOVERNMENT_EDUCATION_PUBLIC_SERVICES", "HEALTHCARE", "HEALTHCARE_PHARMACEUTICALS_BIOTECH", "INDUSTRIAL_ENERGY", "INTERNET_SPECIFIC", "LIFE_SCIENCES", "MANUFACTURING", "MEDIA_ENTERTAINMENT_LEISURE", "MEDIA_ENTERTAINMENT", "MEDICAL_HEALTH", "NON_PROFIT_ORGANIZATION", "OTHER", "PROFESSIONAL_SERVICES", "REAL_ESTATE_CONSTRUCTION", "RETAIL", "RETAIL_WHOLESALE_DISTRIBUTION", "SEMICONDUCTOR_ELECTR", "SOFTWARE_INTERNET", "TELECOMMUNICATIONS", "TRANSPORTATION_LOGISTICS", "TRAVEL_HOSPITALITY", "WHOLESALE_DISTRIBUTION"
    #   resp.task_details.translation_source_locale #=> String
    #   resp.task_details.localized_contents #=> Array
    #   resp.task_details.localized_contents[0].display_name #=> String
    #   resp.task_details.localized_contents[0].description #=> String
    #   resp.task_details.localized_contents[0].website_url #=> String
    #   resp.task_details.localized_contents[0].logo_url #=> String
    #   resp.task_details.localized_contents[0].locale #=> String
    #   resp.task_details.headquarters.country_code #=> String
    #   resp.task_details.headquarters.subdivision_code #=> String
    #   resp.started_at #=> Time
    #   resp.status #=> String, one of "IN_PROGRESS", "CANCELED", "SUCCEEDED", "FAILED"
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].locale #=> String
    #   resp.error_detail_list[0].message #=> String
    #   resp.error_detail_list[0].reason #=> String, one of "INVALID_CONTENT", "DUPLICATE_PROFILE", "INVALID_LOGO", "INVALID_LOGO_URL", "INVALID_LOGO_FILE", "INVALID_LOGO_SIZE", "INVALID_WEBSITE_URL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelProfileUpdateTask AWS API Documentation
    #
    # @overload cancel_profile_update_task(params = {})
    # @param [Hash] params ({})
    def cancel_profile_update_task(params = {}, options = {})
      req = build_request(:cancel_profile_update_task, params)
      req.send_request(options)
    end

    # Creates a business plan in `DRAFT` status. The UTC calendar year of
    # `EndedAt` is the plan year, and it must be the current year or the
    # next year. Plan names must be unique in your account for each catalog.
    # If you don't provide an `AnalysisDocument`, the plan starts with a
    # narrative template.
    #
    # The *Rate of business plans per account per year* quota limits how
    # many business plans you can create each year. For more information,
    # see [Quotas for the AWS Partner Central Account API][1]. For more
    # information about business plans, see [Working with business plans][2]
    # in the *AWS Partner Central Developer Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html
    # [2]: https://docs.aws.amazon.com/partner-central/latest/developer-guide/working-with-business-plans-api.html
    #
    # @option params [required, String] :catalog
    #   The catalog to create the business plan in. Use one of the following
    #   values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :name
    #   The name of the business plan. It must be unique among your business
    #   plans in the catalog, including canceled and completed plans.
    #
    # @option params [Time,DateTime,Date,Integer,String] :ended_at
    #   The end date of the business plan. You must provide this value. Its
    #   UTC calendar year is the plan year, which must be the current year or
    #   the next year.
    #
    # @option params [required, String] :location
    #   The location that the business plan covers. Locations have four
    #   levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    #   sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    #   3166-1 alpha-2 code such as `CA`. Each level contains the levels below
    #   it.
    #
    # @option params [String] :analysis_document
    #   The narrative of the business plan, as Markdown text. If you don't
    #   provide it, the plan starts with a narrative template.
    #
    # @option params [Array<Types::Tag>] :tags
    #   The tags to add to the business plan. Business plan responses don't
    #   include tags. To get a plan's tags, call `ListTagsForResource`.
    #
    # @return [Types::CreateBusinessPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateBusinessPlanResponse#id #id} => String
    #   * {Types::CreateBusinessPlanResponse#arn #arn} => String
    #   * {Types::CreateBusinessPlanResponse#catalog #catalog} => String
    #   * {Types::CreateBusinessPlanResponse#name #name} => String
    #   * {Types::CreateBusinessPlanResponse#ended_at #ended_at} => Time
    #   * {Types::CreateBusinessPlanResponse#location #location} => String
    #   * {Types::CreateBusinessPlanResponse#analysis_document #analysis_document} => String
    #   * {Types::CreateBusinessPlanResponse#status #status} => String
    #   * {Types::CreateBusinessPlanResponse#created_at #created_at} => Time
    #   * {Types::CreateBusinessPlanResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Create a business plan
    #
    #   resp = client.create_business_plan({
    #     catalog: "AWS", 
    #     client_token: "create-bp-2026-anycompany-growth", 
    #     ended_at: Time.parse("2026-12-31T00:00:00.000Z"), 
    #     location: "US", 
    #     name: "AnyCompany FY2026 Growth Plan", 
    #     tags: [
    #       {
    #         key: "team", 
    #         value: "partner-growth", 
    #       }, 
    #       {
    #         key: "fiscal-year", 
    #         value: "2026", 
    #       }, 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     analysis_document: "# Partnership Overview\n\n## Executive Summary\n", 
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     created_at: Time.parse("2026-08-19T16:30:00.000Z"), 
    #     ended_at: Time.parse("2026-12-31T00:00:00.000Z"), 
    #     id: "bp-7fkq2mxd4hzna", 
    #     location: "US", 
    #     name: "AnyCompany FY2026 Growth Plan", 
    #     status: "DRAFT", 
    #     updated_at: Time.parse("2026-08-19T16:30:00.000Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_business_plan({
    #     catalog: "Catalog", # required
    #     client_token: "ClientToken",
    #     name: "BusinessPlanName", # required
    #     ended_at: Time.now,
    #     location: "GLOBAL", # required, accepts GLOBAL, ASIA_PACIFIC_AND_JAPAN, EUROPE_MIDDLE_EAST_AND_AFRICA, GREATER_CHINA, LATIN_AMERICA, NORTH_AMERICA, AUSTRALIA_AND_NEW_ZEALAND, BRAZIL_SUB_REGION, CANADA_SUB_REGION, CHINA_MAINLAND_AND_HONG_KONG, EUROPE_CENTRAL, EUROPE_NORTH, EUROPE_SOUTH, FRANCE_SUB_REGION, GERMANY_SUB_REGION, INDIA_SUB_REGION, ISRAEL_SUB_REGION, JAPAN_SUB_REGION, KOREA_SUB_REGION, MEXICO_SUB_REGION, MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY, NORTHERN_LATIN_AMERICA, SOUTHEAST_ASIA, SOUTHERN_LATIN_AMERICA, SUB_SAHARAN_AFRICA, TAIWAN_SUB_REGION, UNITED_KINGDOM_AND_IRELAND, UNITED_STATES_SUB_REGION, AD, AE, AF, AG, AI, AL, AM, AO, AQ, AR, AS, AT, AU, AW, AX, AZ, BA, BB, BD, BE, BF, BG, BH, BI, BJ, BL, BM, BN, BO, BQ, BR, BS, BT, BV, BW, BY, BZ, CA, CD, CF, CG, CH, CI, CL, CM, CN, CO, CR, CU, CV, CW, CY, CZ, DE, DJ, DK, DM, DO, DZ, EC, EE, EG, EH, ER, ES, ET, FI, FJ, FK, FM, FO, FR, GA, GB, GD, GE, GF, GG, GH, GI, GL, GM, GN, GP, GQ, GR, GS, GT, GU, GW, GY, HK, HN, HR, HT, HU, ID, IE, IL, IM, IN, IO, IQ, IR, IS, IT, JE, JM, JO, JP, KE, KG, KH, KI, KM, KN, KR, KW, KY, KZ, LA, LB, LC, LI, LK, LR, LS, LT, LU, LV, LY, MA, MC, MD, ME, MF, MG, MH, MK, ML, MM, MN, MO, MP, MQ, MR, MS, MT, MU, MV, MW, MX, MY, MZ, NA, NC, NE, NF, NG, NI, NL, NO, NP, NR, NU, NZ, OM, PA, PE, PF, PG, PH, PK, PL, PM, PN, PR, PS, PT, PW, PY, QA, RE, RO, RS, RU, RW, SA, SB, SC, SD, SE, SG, SH, SI, SK, SL, SM, SN, SO, SR, SS, ST, SV, SX, SY, SZ, TC, TD, TF, TG, TH, TJ, TK, TL, TM, TN, TO, TR, TT, TV, TW, TZ, UA, UG, UM, US, UY, UZ, VA, VC, VE, VG, VI, VN, VU, WF, XK, YE, YT, ZA, ZM, ZW
    #     analysis_document: "AnalysisDocument",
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
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.name #=> String
    #   resp.ended_at #=> Time
    #   resp.location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.analysis_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "CANCELED", "COMPLETED", "IN_REVIEW"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateBusinessPlan AWS API Documentation
    #
    # @overload create_business_plan(params = {})
    # @param [Hash] params ({})
    def create_business_plan(params = {}, options = {})
      req = build_request(:create_business_plan, params)
      req.send_request(options)
    end

    # Creates an item in a business plan. An item is a goal, key performance
    # indicator (KPI), initiative, or activity. The plan must be in `DRAFT`
    # or `ACTIVE` status.
    #
    # The item's `Detail` must follow the plan's item schema. To get the
    # schema, call `GetBusinessPlanItemSchema`. The *Items per business
    # plan* quota limits how many items a plan can contain. For more
    # information, see [Quotas for the AWS Partner Central Account API][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :type
    #   The type of the item. You can create items of the following types:
    #
    #   * `GOAL` - A revenue objective for the plan year, with a target.
    #
    #   * `KPI` - A key performance indicator (KPI) that measures one of the
    #     predefined business plan metrics.
    #
    #   * `INITIATIVE` - A program that you run during the plan year.
    #
    #   * `ACTIVITY` - A task in an initiative.
    #
    #   You can't create `PARTNERSHIP_GOAL` or `STRATEGIC_GOAL` items.
    #
    # @option params [required, String] :name
    #   The name that you give the item. Required when you create or update an
    #   item of any type. When you update an item, the name that you provide
    #   replaces the current name.
    #
    # @option params [String] :status
    #   The progress status of the item. If you don't provide a status when
    #   you create an item, the status is `NOT_STARTED`. You can use the
    #   following statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #     `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #
    # @option params [String] :owner
    #   The person in your organization who owns the item. If you don't
    #   provide an owner when you create an item, the item has no owner. When
    #   you update an item, the owner doesn't change if you don't provide
    #   one.
    #
    # @option params [String] :location
    #   The location of the item. Locations have four levels: `GLOBAL`, a
    #   geographic region such as `NORTH_AMERICA`, a sub-region such as
    #   `CANADA_SUB_REGION`, and a country, as an ISO 3166-1 alpha-2 code such
    #   as `CA`. Each level contains the levels below it. The item's location
    #   must be the same as, or within, the location of the plan and of the
    #   item's parent initiative. For example, in a plan whose location is
    #   `NORTH_AMERICA`, an item can use `NORTH_AMERICA`, `CANADA_SUB_REGION`,
    #   or `CA`, but not `GLOBAL` or `EUROPE_NORTH`. If you don't provide a
    #   location when you create an item, the item has the plan's location.
    #
    # @option params [String] :stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`. If an activity's stage is `MARKET`, its `Detail` must
    #   follow the `MARKETING_ACTIVITY` entry of the plan's item schema.
    #
    # @option params [Time,DateTime,Date,Integer,String] :due_at
    #   The date and time when the item is due, in ISO 8601 format (UTC).
    #   Applies only to initiatives and activities. After you set a due date,
    #   you can change it but not remove it.
    #
    # @option params [String] :parent_item_id
    #   The ID of the initiative that contains the activity. The initiative
    #   must be in the same plan. Required for activities and not allowed for
    #   other item types.
    #
    # @option params [Array<String>] :contributes_to_item_ids
    #   The IDs of the goals and key performance indicators (KPIs) in the same
    #   plan that the item contributes to. Applies only to initiatives and
    #   activities. You can list up to 10 goals and 10 KPIs.
    #
    #   When you update an item, the list that you provide replaces the
    #   current list, and an empty list removes all contribution links. If you
    #   send two updates to the same item at the same time, the update that
    #   AWS Partner Central processes last takes effect.
    #
    # @option params [Array<String>] :keywords
    #   Keywords for the item, up to 20. When you update an item, the list
    #   that you provide replaces the current list, and an empty list removes
    #   all keywords.
    #
    # @option params [required, Hash,Array,String,Numeric,Boolean] :detail
    #   The content of the item, as a JSON document that follows the plan's
    #   item schema. Its structure depends on the item's `Type` and, for an
    #   activity, its `Stage`. To get the schema, call
    #   `GetBusinessPlanItemSchema`.
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateBusinessPlanItemResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateBusinessPlanItemResponse#plan_id #plan_id} => String
    #   * {Types::CreateBusinessPlanItemResponse#plan_arn #plan_arn} => String
    #   * {Types::CreateBusinessPlanItemResponse#plan_item_id #plan_item_id} => String
    #   * {Types::CreateBusinessPlanItemResponse#catalog #catalog} => String
    #   * {Types::CreateBusinessPlanItemResponse#type #type} => String
    #   * {Types::CreateBusinessPlanItemResponse#name #name} => String
    #   * {Types::CreateBusinessPlanItemResponse#owner #owner} => String
    #   * {Types::CreateBusinessPlanItemResponse#status #status} => String
    #   * {Types::CreateBusinessPlanItemResponse#completion_status #completion_status} => String
    #   * {Types::CreateBusinessPlanItemResponse#stage #stage} => String
    #   * {Types::CreateBusinessPlanItemResponse#due_at #due_at} => Time
    #   * {Types::CreateBusinessPlanItemResponse#location #location} => String
    #   * {Types::CreateBusinessPlanItemResponse#parent_item_id #parent_item_id} => String
    #   * {Types::CreateBusinessPlanItemResponse#contributes_to_item_ids #contributes_to_item_ids} => Array&lt;String&gt;
    #   * {Types::CreateBusinessPlanItemResponse#keywords #keywords} => Array&lt;String&gt;
    #   * {Types::CreateBusinessPlanItemResponse#detail #detail} => Hash,Array,String,Numeric,Boolean
    #   * {Types::CreateBusinessPlanItemResponse#created_at #created_at} => Time
    #   * {Types::CreateBusinessPlanItemResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_business_plan_item({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     type: "GOAL", # required, accepts GOAL, KPI, INITIATIVE, ACTIVITY, PARTNERSHIP_GOAL, STRATEGIC_GOAL
    #     name: "BusinessPlanItemName", # required
    #     status: "NOT_STARTED", # accepts NOT_STARTED, ON_TRACK, AT_RISK, DROPPED, COMPLETED, MISSED, NOT_COMPLETE
    #     owner: "BusinessPlanItemOwner",
    #     location: "GLOBAL", # accepts GLOBAL, ASIA_PACIFIC_AND_JAPAN, EUROPE_MIDDLE_EAST_AND_AFRICA, GREATER_CHINA, LATIN_AMERICA, NORTH_AMERICA, AUSTRALIA_AND_NEW_ZEALAND, BRAZIL_SUB_REGION, CANADA_SUB_REGION, CHINA_MAINLAND_AND_HONG_KONG, EUROPE_CENTRAL, EUROPE_NORTH, EUROPE_SOUTH, FRANCE_SUB_REGION, GERMANY_SUB_REGION, INDIA_SUB_REGION, ISRAEL_SUB_REGION, JAPAN_SUB_REGION, KOREA_SUB_REGION, MEXICO_SUB_REGION, MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY, NORTHERN_LATIN_AMERICA, SOUTHEAST_ASIA, SOUTHERN_LATIN_AMERICA, SUB_SAHARAN_AFRICA, TAIWAN_SUB_REGION, UNITED_KINGDOM_AND_IRELAND, UNITED_STATES_SUB_REGION, AD, AE, AF, AG, AI, AL, AM, AO, AQ, AR, AS, AT, AU, AW, AX, AZ, BA, BB, BD, BE, BF, BG, BH, BI, BJ, BL, BM, BN, BO, BQ, BR, BS, BT, BV, BW, BY, BZ, CA, CD, CF, CG, CH, CI, CL, CM, CN, CO, CR, CU, CV, CW, CY, CZ, DE, DJ, DK, DM, DO, DZ, EC, EE, EG, EH, ER, ES, ET, FI, FJ, FK, FM, FO, FR, GA, GB, GD, GE, GF, GG, GH, GI, GL, GM, GN, GP, GQ, GR, GS, GT, GU, GW, GY, HK, HN, HR, HT, HU, ID, IE, IL, IM, IN, IO, IQ, IR, IS, IT, JE, JM, JO, JP, KE, KG, KH, KI, KM, KN, KR, KW, KY, KZ, LA, LB, LC, LI, LK, LR, LS, LT, LU, LV, LY, MA, MC, MD, ME, MF, MG, MH, MK, ML, MM, MN, MO, MP, MQ, MR, MS, MT, MU, MV, MW, MX, MY, MZ, NA, NC, NE, NF, NG, NI, NL, NO, NP, NR, NU, NZ, OM, PA, PE, PF, PG, PH, PK, PL, PM, PN, PR, PS, PT, PW, PY, QA, RE, RO, RS, RU, RW, SA, SB, SC, SD, SE, SG, SH, SI, SK, SL, SM, SN, SO, SR, SS, ST, SV, SX, SY, SZ, TC, TD, TF, TG, TH, TJ, TK, TL, TM, TN, TO, TR, TT, TV, TW, TZ, UA, UG, UM, US, UY, UZ, VA, VC, VE, VG, VI, VN, VU, WF, XK, YE, YT, ZA, ZM, ZW
    #     stage: "BUILD", # accepts BUILD, MARKET, SELL, ONBOARD
    #     due_at: Time.now,
    #     parent_item_id: "BusinessPlanItemId",
    #     contributes_to_item_ids: ["BusinessPlanItemId"],
    #     keywords: ["BusinessPlanItemKeyword"],
    #     detail: { # required
    #     },
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.plan_id #=> String
    #   resp.plan_arn #=> String
    #   resp.plan_item_id #=> String
    #   resp.catalog #=> String
    #   resp.type #=> String, one of "GOAL", "KPI", "INITIATIVE", "ACTIVITY", "PARTNERSHIP_GOAL", "STRATEGIC_GOAL"
    #   resp.name #=> String
    #   resp.owner #=> String
    #   resp.status #=> String, one of "NOT_STARTED", "ON_TRACK", "AT_RISK", "DROPPED", "COMPLETED", "MISSED", "NOT_COMPLETE"
    #   resp.completion_status #=> String, one of "COMPLETED", "DID_NOT_MEET"
    #   resp.stage #=> String, one of "BUILD", "MARKET", "SELL", "ONBOARD"
    #   resp.due_at #=> Time
    #   resp.location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.parent_item_id #=> String
    #   resp.contributes_to_item_ids #=> Array
    #   resp.contributes_to_item_ids[0] #=> String
    #   resp.keywords #=> Array
    #   resp.keywords[0] #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateBusinessPlanItem AWS API Documentation
    #
    # @overload create_business_plan_item(params = {})
    # @param [Hash] params ({})
    def create_business_plan_item(params = {}, options = {})
      req = build_request(:create_business_plan_item, params)
      req.send_request(options)
    end

    # Creates a new connection invitation to establish a partnership with
    # another organization.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the connection invitation will be
    #   created.
    #
    # @option params [required, String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :connection_type
    #   The type of connection being requested (e.g., reseller, distributor,
    #   technology partner).
    #
    # @option params [required, String] :email
    #   The email address of the person to send the connection invitation to.
    #
    # @option params [required, String] :message
    #   A custom message to include with the connection invitation.
    #
    # @option params [required, String] :name
    #   The name of the person sending the connection invitation.
    #
    # @option params [required, String] :receiver_identifier
    #   The identifier of the organization or partner to invite for
    #   connection.
    #
    # @return [Types::CreateConnectionInvitationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateConnectionInvitationResponse#catalog #catalog} => String
    #   * {Types::CreateConnectionInvitationResponse#id #id} => String
    #   * {Types::CreateConnectionInvitationResponse#arn #arn} => String
    #   * {Types::CreateConnectionInvitationResponse#connection_id #connection_id} => String
    #   * {Types::CreateConnectionInvitationResponse#connection_type #connection_type} => String
    #   * {Types::CreateConnectionInvitationResponse#created_at #created_at} => Time
    #   * {Types::CreateConnectionInvitationResponse#updated_at #updated_at} => Time
    #   * {Types::CreateConnectionInvitationResponse#expires_at #expires_at} => Time
    #   * {Types::CreateConnectionInvitationResponse#other_participant_identifier #other_participant_identifier} => String
    #   * {Types::CreateConnectionInvitationResponse#participant_type #participant_type} => String
    #   * {Types::CreateConnectionInvitationResponse#status #status} => String
    #   * {Types::CreateConnectionInvitationResponse#invitation_message #invitation_message} => String
    #   * {Types::CreateConnectionInvitationResponse#inviter_email #inviter_email} => String
    #   * {Types::CreateConnectionInvitationResponse#inviter_name #inviter_name} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_connection_invitation({
    #     catalog: "Catalog", # required
    #     client_token: "ClientToken", # required
    #     connection_type: "OPPORTUNITY_COLLABORATION", # required, accepts OPPORTUNITY_COLLABORATION, SUBSIDIARY
    #     email: "Email", # required
    #     message: "CreateConnectionInvitationRequestMessageString", # required
    #     name: "SensitiveUnicodeString", # required
    #     receiver_identifier: "ParticipantIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.connection_id #=> String
    #   resp.connection_type #=> String, one of "OPPORTUNITY_COLLABORATION", "SUBSIDIARY"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.expires_at #=> Time
    #   resp.other_participant_identifier #=> String
    #   resp.participant_type #=> String, one of "SENDER", "RECEIVER"
    #   resp.status #=> String, one of "PENDING", "ACCEPTED", "REJECTED", "CANCELED", "EXPIRED"
    #   resp.invitation_message #=> String
    #   resp.inviter_email #=> String
    #   resp.inviter_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateConnectionInvitation AWS API Documentation
    #
    # @overload create_connection_invitation(params = {})
    # @param [Hash] params ({})
    def create_connection_invitation(params = {}, options = {})
      req = build_request(:create_connection_invitation, params)
      req.send_request(options)
    end

    # Creates a new partner account in the AWS Partner Network with the
    # specified details and configuration.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the partner account will be created.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :legal_name
    #   The legal name of the organization becoming a partner.
    #
    # @option params [required, String] :primary_solution_type
    #   The primary type of solution or service the partner provides (e.g.,
    #   consulting, software, managed services).
    #
    # @option params [required, Types::AllianceLeadContact] :alliance_lead_contact
    #   The primary contact person for alliance and partnership matters.
    #
    # @option params [required, String] :email_verification_code
    #   The verification code sent to the alliance lead contact's email to
    #   confirm account creation.
    #
    # @option params [Array<Types::Tag>] :tags
    #   A list of tags to associate with the partner account for organization
    #   and billing purposes.
    #
    # @return [Types::CreatePartnerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreatePartnerResponse#catalog #catalog} => String
    #   * {Types::CreatePartnerResponse#arn #arn} => String
    #   * {Types::CreatePartnerResponse#id #id} => String
    #   * {Types::CreatePartnerResponse#legal_name #legal_name} => String
    #   * {Types::CreatePartnerResponse#created_at #created_at} => Time
    #   * {Types::CreatePartnerResponse#profile #profile} => Types::PartnerProfile
    #   * {Types::CreatePartnerResponse#aws_training_certification_email_domains #aws_training_certification_email_domains} => Array&lt;Types::PartnerDomain&gt;
    #   * {Types::CreatePartnerResponse#alliance_lead_contact #alliance_lead_contact} => Types::AllianceLeadContact
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_partner({
    #     catalog: "Catalog", # required
    #     client_token: "ClientToken",
    #     legal_name: "SensitiveUnicodeString", # required
    #     primary_solution_type: "SOFTWARE_PRODUCTS", # required, accepts SOFTWARE_PRODUCTS, CONSULTING_SERVICES, PROFESSIONAL_SERVICES, MANAGED_SERVICES, HARDWARE_PRODUCTS, COMMUNICATION_SERVICES, VALUE_ADDED_RESALE_AWS_SERVICES, TRAINING_SERVICES
    #     alliance_lead_contact: { # required
    #       first_name: "SensitiveUnicodeString", # required
    #       last_name: "SensitiveUnicodeString", # required
    #       email: "Email", # required
    #       business_title: "SensitiveUnicodeString", # required
    #     },
    #     email_verification_code: "EmailVerificationCode", # required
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
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.legal_name #=> String
    #   resp.created_at #=> Time
    #   resp.profile.display_name #=> String
    #   resp.profile.description #=> String
    #   resp.profile.website_url #=> String
    #   resp.profile.logo_url #=> String
    #   resp.profile.primary_solution_type #=> String, one of "SOFTWARE_PRODUCTS", "CONSULTING_SERVICES", "PROFESSIONAL_SERVICES", "MANAGED_SERVICES", "HARDWARE_PRODUCTS", "COMMUNICATION_SERVICES", "VALUE_ADDED_RESALE_AWS_SERVICES", "TRAINING_SERVICES"
    #   resp.profile.industry_segments #=> Array
    #   resp.profile.industry_segments[0] #=> String, one of "AGRICULTURE_MINING", "BIOTECHNOLOGY", "BUSINESS_CONSUMER_SERVICES", "BUSINESS_SERV", "COMMUNICATIONS", "COMPUTER_HARDWARE", "COMPUTERS_ELECTRONICS", "COMPUTER_SOFTWARE", "CONSUMER_GOODS", "CONSUMER_RELATED", "EDUCATION", "ENERGY_UTILITIES", "FINANCIAL_SERVICES", "GAMING", "GOVERNMENT", "GOVERNMENT_EDUCATION_PUBLIC_SERVICES", "HEALTHCARE", "HEALTHCARE_PHARMACEUTICALS_BIOTECH", "INDUSTRIAL_ENERGY", "INTERNET_SPECIFIC", "LIFE_SCIENCES", "MANUFACTURING", "MEDIA_ENTERTAINMENT_LEISURE", "MEDIA_ENTERTAINMENT", "MEDICAL_HEALTH", "NON_PROFIT_ORGANIZATION", "OTHER", "PROFESSIONAL_SERVICES", "REAL_ESTATE_CONSTRUCTION", "RETAIL", "RETAIL_WHOLESALE_DISTRIBUTION", "SEMICONDUCTOR_ELECTR", "SOFTWARE_INTERNET", "TELECOMMUNICATIONS", "TRANSPORTATION_LOGISTICS", "TRAVEL_HOSPITALITY", "WHOLESALE_DISTRIBUTION"
    #   resp.profile.translation_source_locale #=> String
    #   resp.profile.localized_contents #=> Array
    #   resp.profile.localized_contents[0].display_name #=> String
    #   resp.profile.localized_contents[0].description #=> String
    #   resp.profile.localized_contents[0].website_url #=> String
    #   resp.profile.localized_contents[0].logo_url #=> String
    #   resp.profile.localized_contents[0].locale #=> String
    #   resp.profile.headquarters.country_code #=> String
    #   resp.profile.headquarters.subdivision_code #=> String
    #   resp.profile.profile_id #=> String
    #   resp.aws_training_certification_email_domains #=> Array
    #   resp.aws_training_certification_email_domains[0].domain_name #=> String
    #   resp.aws_training_certification_email_domains[0].registered_at #=> Time
    #   resp.alliance_lead_contact.first_name #=> String
    #   resp.alliance_lead_contact.last_name #=> String
    #   resp.alliance_lead_contact.email #=> String
    #   resp.alliance_lead_contact.business_title #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreatePartner AWS API Documentation
    #
    # @overload create_partner(params = {})
    # @param [Hash] params ({})
    def create_partner(params = {}, options = {})
      req = build_request(:create_partner, params)
      req.send_request(options)
    end

    # Deletes an attachment from a business plan and returns the details of
    # the deleted attachment. The plan must be in `DRAFT` or `ACTIVE`
    # status. You can't delete an attachment while an attachment import
    # task for it is in progress.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :file_name
    #   The file name of the attachment to delete. To find it, call
    #   `ListBusinessPlanAttachments` or
    #   `GetBusinessPlanAttachmentImportTask`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::DeleteBusinessPlanAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteBusinessPlanAttachmentResponse#id #id} => String
    #   * {Types::DeleteBusinessPlanAttachmentResponse#arn #arn} => String
    #   * {Types::DeleteBusinessPlanAttachmentResponse#catalog #catalog} => String
    #   * {Types::DeleteBusinessPlanAttachmentResponse#attachment #attachment} => Types::AttachmentSummary
    #
    #
    # @example Example: Delete an attachment
    #
    #   resp = client.delete_business_plan_attachment({
    #     catalog: "AWS", 
    #     client_token: "delete-q3-evidence-v1", 
    #     file_name: "q3-evidence.pdf", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     attachment: {
    #       content_type: "application/pdf", 
    #       created_at: Time.parse("2026-10-21T11:02:13.000Z"), 
    #       file_name: "q3-evidence.pdf", 
    #       size_bytes: 184320, 
    #       source: "PARTNER", 
    #     }, 
    #     catalog: "AWS", 
    #     id: "bp-7fkq2mxd4hzna", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_business_plan_attachment({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     file_name: "FileName", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.attachment.plan_id #=> String
    #   resp.attachment.plan_arn #=> String
    #   resp.attachment.catalog #=> String
    #   resp.attachment.file_name #=> String
    #   resp.attachment.source #=> String, one of "AWS", "PARTNER"
    #   resp.attachment.plan_item_id #=> String
    #   resp.attachment.size_bytes #=> Integer
    #   resp.attachment.content_type #=> String
    #   resp.attachment.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DeleteBusinessPlanAttachment AWS API Documentation
    #
    # @overload delete_business_plan_attachment(params = {})
    # @param [Hash] params ({})
    def delete_business_plan_attachment(params = {}, options = {})
      req = build_request(:delete_business_plan_attachment, params)
      req.send_request(options)
    end

    # Permanently deletes an item from a business plan. The plan must be in
    # `DRAFT` status.
    #
    # Before you delete an item, remove its child activities, contribution
    # links, and associations.
    #
    # To stop working on an item without deleting it, call
    # `UpdateBusinessPlanItem` and set its `Status` to `DROPPED`.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :plan_item_id
    #   The ID of the item to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Delete an item that has no links
    #
    #   resp = client.delete_business_plan_item({
    #     catalog: "AWS", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #     plan_item_id: "bpitem-2wnhs5ktvy3ma", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_business_plan_item({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     plan_item_id: "BusinessPlanItemId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DeleteBusinessPlanItem AWS API Documentation
    #
    # @overload delete_business_plan_item(params = {})
    # @param [Hash] params ({})
    def delete_business_plan_item(params = {}, options = {})
      req = build_request(:delete_business_plan_item, params)
      req.send_request(options)
    end

    # Removes the association between an email domain and AWS training and
    # certification for the partner account.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, String] :domain_name
    #   The domain name to disassociate from AWS training and certification.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_aws_training_certification_email_domain({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     client_token: "ClientToken",
    #     domain_name: "DomainName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DisassociateAwsTrainingCertificationEmailDomain AWS API Documentation
    #
    # @overload disassociate_aws_training_certification_email_domain(params = {})
    # @param [Hash] params ({})
    def disassociate_aws_training_certification_email_domain(params = {}, options = {})
      req = build_request(:disassociate_aws_training_certification_email_domain, params)
      req.send_request(options)
    end

    # Removes the link between an item in a business plan and an opportunity
    # or a campaign. If the link doesn't exist, the request succeeds
    # without changing anything.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :plan_item_id
    #   The ID of the business plan item to unlink.
    #
    # @option params [required, String] :association_resource_identifier
    #   The Amazon Resource Name (ARN) of the opportunity or campaign to
    #   unlink from the item.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Remove an opportunity association from a business plan item
    #
    #   resp = client.disassociate_business_plan({
    #     association_resource_identifier: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/opportunity/O1234567890", 
    #     catalog: "AWS", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #     plan_item_id: "bpitem-5abcd3ef6gh7k", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_business_plan({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     plan_item_id: "BusinessPlanItemId", # required
    #     association_resource_identifier: "AssociationResourceIdentifier", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DisassociateBusinessPlan AWS API Documentation
    #
    # @overload disassociate_business_plan(params = {})
    # @param [Hash] params ({})
    def disassociate_business_plan(params = {}, options = {})
      req = build_request(:disassociate_business_plan, params)
      req.send_request(options)
    end

    # Retrieves the alliance lead contact information for a partner account.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @return [Types::GetAllianceLeadContactResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAllianceLeadContactResponse#catalog #catalog} => String
    #   * {Types::GetAllianceLeadContactResponse#arn #arn} => String
    #   * {Types::GetAllianceLeadContactResponse#id #id} => String
    #   * {Types::GetAllianceLeadContactResponse#alliance_lead_contact #alliance_lead_contact} => Types::AllianceLeadContact
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_alliance_lead_contact({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.alliance_lead_contact.first_name #=> String
    #   resp.alliance_lead_contact.last_name #=> String
    #   resp.alliance_lead_contact.email #=> String
    #   resp.alliance_lead_contact.business_title #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetAllianceLeadContact AWS API Documentation
    #
    # @overload get_alliance_lead_contact(params = {})
    # @param [Hash] params ({})
    def get_alliance_lead_contact(params = {}, options = {})
      req = build_request(:get_alliance_lead_contact, params)
      req.send_request(options)
    end

    # Returns the details of a business plan. To get the plan's items,
    # attachments, and change history, call `ListBusinessPlanItems`,
    # `ListBusinessPlanAttachments`, and `ListBusinessPlanHistory`.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @return [Types::GetBusinessPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBusinessPlanResponse#id #id} => String
    #   * {Types::GetBusinessPlanResponse#arn #arn} => String
    #   * {Types::GetBusinessPlanResponse#catalog #catalog} => String
    #   * {Types::GetBusinessPlanResponse#name #name} => String
    #   * {Types::GetBusinessPlanResponse#ended_at #ended_at} => Time
    #   * {Types::GetBusinessPlanResponse#location #location} => String
    #   * {Types::GetBusinessPlanResponse#analysis_document #analysis_document} => String
    #   * {Types::GetBusinessPlanResponse#status #status} => String
    #   * {Types::GetBusinessPlanResponse#created_at #created_at} => Time
    #   * {Types::GetBusinessPlanResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Get a business plan
    #
    #   resp = client.get_business_plan({
    #     catalog: "AWS", 
    #     identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     analysis_document: "# Partnership Overview\n\n## Executive Summary\n", 
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     created_at: Time.parse("2026-08-19T16:30:00.000Z"), 
    #     ended_at: Time.parse("2026-12-31T00:00:00.000Z"), 
    #     id: "bp-7fkq2mxd4hzna", 
    #     location: "US", 
    #     name: "AnyCompany FY2026 Growth Plan", 
    #     status: "DRAFT", 
    #     updated_at: Time.parse("2026-08-19T16:30:00.000Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_business_plan({
    #     catalog: "Catalog", # required
    #     identifier: "BusinessPlanIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.name #=> String
    #   resp.ended_at #=> Time
    #   resp.location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.analysis_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "CANCELED", "COMPLETED", "IN_REVIEW"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlan AWS API Documentation
    #
    # @overload get_business_plan(params = {})
    # @param [Hash] params ({})
    def get_business_plan(params = {}, options = {})
      req = build_request(:get_business_plan, params)
      req.send_request(options)
    end

    # Returns the details of an attachment in a business plan and a
    # presigned URL that you can use to download the file. You can get an
    # attachment only after its attachment import task succeeds.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :file_name
    #   The file name of the attachment. To find it, call
    #   `ListBusinessPlanAttachments` or
    #   `GetBusinessPlanAttachmentImportTask`.
    #
    # @return [Types::GetBusinessPlanAttachmentResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBusinessPlanAttachmentResponse#id #id} => String
    #   * {Types::GetBusinessPlanAttachmentResponse#arn #arn} => String
    #   * {Types::GetBusinessPlanAttachmentResponse#catalog #catalog} => String
    #   * {Types::GetBusinessPlanAttachmentResponse#attachment #attachment} => Types::AttachmentDetail
    #   * {Types::GetBusinessPlanAttachmentResponse#download_url #download_url} => String
    #
    #
    # @example Example: Get an attachment and its download URL
    #
    #   resp = client.get_business_plan_attachment({
    #     catalog: "AWS", 
    #     file_name: "q3-evidence.pdf", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     attachment: {
    #       content_type: "application/pdf", 
    #       created_at: Time.parse("2026-10-21T11:02:13.000Z"), 
    #       file_name: "q3-evidence.pdf", 
    #       size_bytes: 184320, 
    #       source: "PARTNER", 
    #     }, 
    #     catalog: "AWS", 
    #     download_url: "https://amzn-s3-demo-bucket.s3.us-east-1.amazonaws.com/bp-7fkq2mxd4hzna/q3-evidence.pdf?X-Amz-Credential=AKIAIOSFODNN7EXAMPLE%2F20261024%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Signature=EXAMPLE1234567890abcdef", 
    #     id: "bp-7fkq2mxd4hzna", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_business_plan_attachment({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     file_name: "FileName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.attachment.file_name #=> String
    #   resp.attachment.source #=> String, one of "AWS", "PARTNER"
    #   resp.attachment.plan_item_id #=> String
    #   resp.attachment.size_bytes #=> Integer
    #   resp.attachment.content_type #=> String
    #   resp.attachment.created_at #=> Time
    #   resp.download_url #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanAttachment AWS API Documentation
    #
    # @overload get_business_plan_attachment(params = {})
    # @param [Hash] params ({})
    def get_business_plan_attachment(params = {}, options = {})
      req = build_request(:get_business_plan_attachment, params)
      req.send_request(options)
    end

    # Returns the details of an attachment import task. If the task status
    # is `FAILED`, `ErrorDetailList` describes why the file wasn't
    # attached.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :task_id
    #   The ID of the attachment import task. The task must belong to the plan
    #   in `PlanIdentifier`.
    #
    # @return [Types::GetBusinessPlanAttachmentImportTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#id #id} => String
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#arn #arn} => String
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#catalog #catalog} => String
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#task_id #task_id} => String
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#status #status} => String
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#file_name #file_name} => String
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#plan_item_id #plan_item_id} => String
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#started_at #started_at} => Time
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#ended_at #ended_at} => Time
    #   * {Types::GetBusinessPlanAttachmentImportTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::BusinessPlanErrorDetail&gt;
    #
    #
    # @example Example: Get an attachment import task
    #
    #   resp = client.get_business_plan_attachment_import_task({
    #     catalog: "AWS", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #     task_id: "bptask-3kr7mq6xz2abc", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     ended_at: Time.parse("2026-10-21T11:02:13.000Z"), 
    #     file_name: "q3-evidence.pdf", 
    #     id: "bp-7fkq2mxd4hzna", 
    #     started_at: Time.parse("2026-10-21T11:01:31.000Z"), 
    #     status: "SUCCEEDED", 
    #     task_id: "bptask-3kr7mq6xz2abc", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_business_plan_attachment_import_task({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     task_id: "BusinessPlanAttachmentImportTaskId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED", "CANCELED"
    #   resp.file_name #=> String
    #   resp.plan_item_id #=> String
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].reason #=> String, one of "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", "INCOMPATIBLE_LEGAL_NAME", "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", "INVALID_ACCOUNT_LINKING_STATUS", "INVALID_ACCOUNT_STATE", "INCOMPATIBLE_DOMAIN", "INELIGIBLE_ACCOUNT_TIER", "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_PRIMARY_PARTNER", "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", "QUALIFICATIONS_ASSOCIATION_EXISTS", "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", "INCOMPATIBLE_BUSINESS_PLAN_DATE", "INVALID_VALUE", "INCOMPATIBLE_CATALOG", "INCOMPATIBLE_LOCATION", "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_ITEM", "INCOMPATIBLE_ASSOCIATION_RESOURCE", "INCOMPATIBLE_ANALYSIS_DOCUMENT", "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", "INTERNAL_PROCESSING_ERROR", "REWORK_NEEDED"
    #   resp.error_detail_list[0].name #=> String
    #   resp.error_detail_list[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanAttachmentImportTask AWS API Documentation
    #
    # @overload get_business_plan_attachment_import_task(params = {})
    # @param [Hash] params ({})
    def get_business_plan_attachment_import_task(params = {}, options = {})
      req = build_request(:get_business_plan_attachment_import_task, params)
      req.send_request(options)
    end

    # Returns the details of an item in a business plan, including its
    # `Detail`. You can get the items of a plan in any status.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :plan_item_id
    #   The ID of the item.
    #
    # @return [Types::GetBusinessPlanItemResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBusinessPlanItemResponse#plan_id #plan_id} => String
    #   * {Types::GetBusinessPlanItemResponse#plan_arn #plan_arn} => String
    #   * {Types::GetBusinessPlanItemResponse#plan_item_id #plan_item_id} => String
    #   * {Types::GetBusinessPlanItemResponse#catalog #catalog} => String
    #   * {Types::GetBusinessPlanItemResponse#type #type} => String
    #   * {Types::GetBusinessPlanItemResponse#name #name} => String
    #   * {Types::GetBusinessPlanItemResponse#owner #owner} => String
    #   * {Types::GetBusinessPlanItemResponse#status #status} => String
    #   * {Types::GetBusinessPlanItemResponse#completion_status #completion_status} => String
    #   * {Types::GetBusinessPlanItemResponse#stage #stage} => String
    #   * {Types::GetBusinessPlanItemResponse#due_at #due_at} => Time
    #   * {Types::GetBusinessPlanItemResponse#location #location} => String
    #   * {Types::GetBusinessPlanItemResponse#parent_item_id #parent_item_id} => String
    #   * {Types::GetBusinessPlanItemResponse#contributes_to_item_ids #contributes_to_item_ids} => Array&lt;String&gt;
    #   * {Types::GetBusinessPlanItemResponse#keywords #keywords} => Array&lt;String&gt;
    #   * {Types::GetBusinessPlanItemResponse#detail #detail} => Hash,Array,String,Numeric,Boolean
    #   * {Types::GetBusinessPlanItemResponse#created_at #created_at} => Time
    #   * {Types::GetBusinessPlanItemResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_business_plan_item({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     plan_item_id: "BusinessPlanItemId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.plan_id #=> String
    #   resp.plan_arn #=> String
    #   resp.plan_item_id #=> String
    #   resp.catalog #=> String
    #   resp.type #=> String, one of "GOAL", "KPI", "INITIATIVE", "ACTIVITY", "PARTNERSHIP_GOAL", "STRATEGIC_GOAL"
    #   resp.name #=> String
    #   resp.owner #=> String
    #   resp.status #=> String, one of "NOT_STARTED", "ON_TRACK", "AT_RISK", "DROPPED", "COMPLETED", "MISSED", "NOT_COMPLETE"
    #   resp.completion_status #=> String, one of "COMPLETED", "DID_NOT_MEET"
    #   resp.stage #=> String, one of "BUILD", "MARKET", "SELL", "ONBOARD"
    #   resp.due_at #=> Time
    #   resp.location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.parent_item_id #=> String
    #   resp.contributes_to_item_ids #=> Array
    #   resp.contributes_to_item_ids[0] #=> String
    #   resp.keywords #=> Array
    #   resp.keywords[0] #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanItem AWS API Documentation
    #
    # @overload get_business_plan_item(params = {})
    # @param [Hash] params ({})
    def get_business_plan_item(params = {}, options = {})
      req = build_request(:get_business_plan_item, params)
      req.send_request(options)
    end

    # Returns the JSON Schema (draft-07) that the items of a business plan
    # must follow. Use the schema to build the `Detail` of each item. A plan
    # keeps the schema that it was created with.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @return [Types::GetBusinessPlanItemSchemaResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBusinessPlanItemSchemaResponse#plan_id #plan_id} => String
    #   * {Types::GetBusinessPlanItemSchemaResponse#plan_arn #plan_arn} => String
    #   * {Types::GetBusinessPlanItemSchemaResponse#catalog #catalog} => String
    #   * {Types::GetBusinessPlanItemSchemaResponse#schema #schema} => Hash,Array,String,Numeric,Boolean
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_business_plan_item_schema({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.plan_id #=> String
    #   resp.plan_arn #=> String
    #   resp.catalog #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanItemSchema AWS API Documentation
    #
    # @overload get_business_plan_item_schema(params = {})
    # @param [Hash] params ({})
    def get_business_plan_item_schema(params = {}, options = {})
      req = build_request(:get_business_plan_item_schema, params)
      req.send_request(options)
    end

    # Returns your business plan settings for a catalog, including whether
    # you allow AWS to make changes to your business plans. If you have
    # never turned on AWS engagement in the catalog, `AllowAwsEngagement` is
    # `DISABLED`.
    #
    # @option params [required, String] :catalog
    #   The catalog to get the settings for. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @return [Types::GetBusinessPlanSettingsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBusinessPlanSettingsResponse#allow_aws_engagement #allow_aws_engagement} => String
    #   * {Types::GetBusinessPlanSettingsResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Get the business plan settings of a catalog
    #
    #   resp = client.get_business_plan_settings({
    #     catalog: "AWS", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     allow_aws_engagement: "ENABLED", 
    #     updated_at: Time.parse("2026-10-15T01:00:00.000Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_business_plan_settings({
    #     catalog: "Catalog", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.allow_aws_engagement #=> String, one of "ENABLED", "DISABLED"
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanSettings AWS API Documentation
    #
    # @overload get_business_plan_settings(params = {})
    # @param [Hash] params ({})
    def get_business_plan_settings(params = {}, options = {})
      req = build_request(:get_business_plan_settings, params)
      req.send_request(options)
    end

    # Returns the details of a submission task. When AWS approves the plan,
    # the task status is `SUCCEEDED` and the plan status is `ACTIVE`. When
    # AWS asks for changes, the task status is `FAILED`, `ErrorDetailList`
    # contains the reason `REWORK_NEEDED`, and the plan returns to `DRAFT`
    # status.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :task_id
    #   The ID of the submission task. The task must belong to the plan in
    #   `PlanIdentifier`.
    #
    # @return [Types::GetBusinessPlanSubmissionTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#id #id} => String
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#arn #arn} => String
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#catalog #catalog} => String
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#task_id #task_id} => String
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#status #status} => String
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#started_at #started_at} => Time
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#ended_at #ended_at} => Time
    #   * {Types::GetBusinessPlanSubmissionTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::BusinessPlanErrorDetail&gt;
    #
    #
    # @example Example: Get a submission task that AWS sent back for rework
    #
    #   resp = client.get_business_plan_submission_task({
    #     catalog: "AWS", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #     task_id: "bptask-7a6b5c4d3e2fg", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     ended_at: Time.parse("2026-10-24T10:30:45.000Z"), 
    #     error_detail_list: [
    #       {
    #         message: "AWS is working on the business plan.", 
    #         reason: "REWORK_NEEDED", 
    #       }, 
    #     ], 
    #     id: "bp-7fkq2mxd4hzna", 
    #     started_at: Time.parse("2026-10-23T09:15:00.000Z"), 
    #     status: "FAILED", 
    #     task_id: "bptask-7a6b5c4d3e2fg", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_business_plan_submission_task({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     task_id: "BusinessPlanSubmissionTaskId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED", "CANCELED"
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].reason #=> String, one of "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", "INCOMPATIBLE_LEGAL_NAME", "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", "INVALID_ACCOUNT_LINKING_STATUS", "INVALID_ACCOUNT_STATE", "INCOMPATIBLE_DOMAIN", "INELIGIBLE_ACCOUNT_TIER", "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_PRIMARY_PARTNER", "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", "QUALIFICATIONS_ASSOCIATION_EXISTS", "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", "INCOMPATIBLE_BUSINESS_PLAN_DATE", "INVALID_VALUE", "INCOMPATIBLE_CATALOG", "INCOMPATIBLE_LOCATION", "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_ITEM", "INCOMPATIBLE_ASSOCIATION_RESOURCE", "INCOMPATIBLE_ANALYSIS_DOCUMENT", "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", "INTERNAL_PROCESSING_ERROR", "REWORK_NEEDED"
    #   resp.error_detail_list[0].name #=> String
    #   resp.error_detail_list[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanSubmissionTask AWS API Documentation
    #
    # @overload get_business_plan_submission_task(params = {})
    # @param [Hash] params ({})
    def get_business_plan_submission_task(params = {}, options = {})
      req = build_request(:get_business_plan_submission_task, params)
      req.send_request(options)
    end

    # Retrieves detailed information about a specific connection between
    # partners.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the connection exists.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the connection to retrieve.
    #
    # @return [Types::GetConnectionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectionResponse#catalog #catalog} => String
    #   * {Types::GetConnectionResponse#id #id} => String
    #   * {Types::GetConnectionResponse#arn #arn} => String
    #   * {Types::GetConnectionResponse#other_participant_account_id #other_participant_account_id} => String
    #   * {Types::GetConnectionResponse#updated_at #updated_at} => Time
    #   * {Types::GetConnectionResponse#connection_types #connection_types} => Hash&lt;String,Types::ConnectionTypeDetail&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connection({
    #     catalog: "Catalog", # required
    #     identifier: "ConnectionId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.other_participant_account_id #=> String
    #   resp.updated_at #=> Time
    #   resp.connection_types #=> Hash
    #   resp.connection_types["ConnectionType"].created_at #=> Time
    #   resp.connection_types["ConnectionType"].inviter_email #=> String
    #   resp.connection_types["ConnectionType"].inviter_name #=> String
    #   resp.connection_types["ConnectionType"].status #=> String, one of "ACTIVE", "CANCELED"
    #   resp.connection_types["ConnectionType"].canceled_at #=> Time
    #   resp.connection_types["ConnectionType"].canceled_by #=> String
    #   resp.connection_types["ConnectionType"].other_participant.partner_profile.id #=> String
    #   resp.connection_types["ConnectionType"].other_participant.partner_profile.name #=> String
    #   resp.connection_types["ConnectionType"].other_participant.seller_profile.id #=> String
    #   resp.connection_types["ConnectionType"].other_participant.seller_profile.name #=> String
    #   resp.connection_types["ConnectionType"].other_participant.account.name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnection AWS API Documentation
    #
    # @overload get_connection(params = {})
    # @param [Hash] params ({})
    def get_connection(params = {}, options = {})
      req = build_request(:get_connection, params)
      req.send_request(options)
    end

    # Retrieves detailed information about a specific connection invitation.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the connection invitation exists.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the connection invitation to retrieve.
    #
    # @return [Types::GetConnectionInvitationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectionInvitationResponse#catalog #catalog} => String
    #   * {Types::GetConnectionInvitationResponse#id #id} => String
    #   * {Types::GetConnectionInvitationResponse#arn #arn} => String
    #   * {Types::GetConnectionInvitationResponse#connection_id #connection_id} => String
    #   * {Types::GetConnectionInvitationResponse#connection_type #connection_type} => String
    #   * {Types::GetConnectionInvitationResponse#created_at #created_at} => Time
    #   * {Types::GetConnectionInvitationResponse#updated_at #updated_at} => Time
    #   * {Types::GetConnectionInvitationResponse#expires_at #expires_at} => Time
    #   * {Types::GetConnectionInvitationResponse#other_participant_identifier #other_participant_identifier} => String
    #   * {Types::GetConnectionInvitationResponse#participant_type #participant_type} => String
    #   * {Types::GetConnectionInvitationResponse#status #status} => String
    #   * {Types::GetConnectionInvitationResponse#invitation_message #invitation_message} => String
    #   * {Types::GetConnectionInvitationResponse#inviter_email #inviter_email} => String
    #   * {Types::GetConnectionInvitationResponse#inviter_name #inviter_name} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connection_invitation({
    #     catalog: "Catalog", # required
    #     identifier: "ConnectionInvitationId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.connection_id #=> String
    #   resp.connection_type #=> String, one of "OPPORTUNITY_COLLABORATION", "SUBSIDIARY"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.expires_at #=> Time
    #   resp.other_participant_identifier #=> String
    #   resp.participant_type #=> String, one of "SENDER", "RECEIVER"
    #   resp.status #=> String, one of "PENDING", "ACCEPTED", "REJECTED", "CANCELED", "EXPIRED"
    #   resp.invitation_message #=> String
    #   resp.inviter_email #=> String
    #   resp.inviter_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionInvitation AWS API Documentation
    #
    # @overload get_connection_invitation(params = {})
    # @param [Hash] params ({})
    def get_connection_invitation(params = {}, options = {})
      req = build_request(:get_connection_invitation, params)
      req.send_request(options)
    end

    # Retrieves the connection preferences for a partner account, including
    # access settings and exclusions.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @return [Types::GetConnectionPreferencesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetConnectionPreferencesResponse#catalog #catalog} => String
    #   * {Types::GetConnectionPreferencesResponse#arn #arn} => String
    #   * {Types::GetConnectionPreferencesResponse#access_type #access_type} => String
    #   * {Types::GetConnectionPreferencesResponse#excluded_participant_ids #excluded_participant_ids} => Array&lt;String&gt;
    #   * {Types::GetConnectionPreferencesResponse#updated_at #updated_at} => Time
    #   * {Types::GetConnectionPreferencesResponse#revision #revision} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_connection_preferences({
    #     catalog: "Catalog", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.access_type #=> String, one of "ALLOW_ALL", "DENY_ALL", "ALLOW_BY_DEFAULT_DENY_SOME"
    #   resp.excluded_participant_ids #=> Array
    #   resp.excluded_participant_ids[0] #=> String
    #   resp.updated_at #=> Time
    #   resp.revision #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionPreferences AWS API Documentation
    #
    # @overload get_connection_preferences(params = {})
    # @param [Hash] params ({})
    def get_connection_preferences(params = {}, options = {})
      req = build_request(:get_connection_preferences, params)
      req.send_request(options)
    end

    # Retrieves detailed information about a specific partner account.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account to retrieve.
    #
    # @return [Types::GetPartnerResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPartnerResponse#catalog #catalog} => String
    #   * {Types::GetPartnerResponse#arn #arn} => String
    #   * {Types::GetPartnerResponse#id #id} => String
    #   * {Types::GetPartnerResponse#legal_name #legal_name} => String
    #   * {Types::GetPartnerResponse#created_at #created_at} => Time
    #   * {Types::GetPartnerResponse#profile #profile} => Types::PartnerProfile
    #   * {Types::GetPartnerResponse#aws_training_certification_email_domains #aws_training_certification_email_domains} => Array&lt;Types::PartnerDomain&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_partner({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.legal_name #=> String
    #   resp.created_at #=> Time
    #   resp.profile.display_name #=> String
    #   resp.profile.description #=> String
    #   resp.profile.website_url #=> String
    #   resp.profile.logo_url #=> String
    #   resp.profile.primary_solution_type #=> String, one of "SOFTWARE_PRODUCTS", "CONSULTING_SERVICES", "PROFESSIONAL_SERVICES", "MANAGED_SERVICES", "HARDWARE_PRODUCTS", "COMMUNICATION_SERVICES", "VALUE_ADDED_RESALE_AWS_SERVICES", "TRAINING_SERVICES"
    #   resp.profile.industry_segments #=> Array
    #   resp.profile.industry_segments[0] #=> String, one of "AGRICULTURE_MINING", "BIOTECHNOLOGY", "BUSINESS_CONSUMER_SERVICES", "BUSINESS_SERV", "COMMUNICATIONS", "COMPUTER_HARDWARE", "COMPUTERS_ELECTRONICS", "COMPUTER_SOFTWARE", "CONSUMER_GOODS", "CONSUMER_RELATED", "EDUCATION", "ENERGY_UTILITIES", "FINANCIAL_SERVICES", "GAMING", "GOVERNMENT", "GOVERNMENT_EDUCATION_PUBLIC_SERVICES", "HEALTHCARE", "HEALTHCARE_PHARMACEUTICALS_BIOTECH", "INDUSTRIAL_ENERGY", "INTERNET_SPECIFIC", "LIFE_SCIENCES", "MANUFACTURING", "MEDIA_ENTERTAINMENT_LEISURE", "MEDIA_ENTERTAINMENT", "MEDICAL_HEALTH", "NON_PROFIT_ORGANIZATION", "OTHER", "PROFESSIONAL_SERVICES", "REAL_ESTATE_CONSTRUCTION", "RETAIL", "RETAIL_WHOLESALE_DISTRIBUTION", "SEMICONDUCTOR_ELECTR", "SOFTWARE_INTERNET", "TELECOMMUNICATIONS", "TRANSPORTATION_LOGISTICS", "TRAVEL_HOSPITALITY", "WHOLESALE_DISTRIBUTION"
    #   resp.profile.translation_source_locale #=> String
    #   resp.profile.localized_contents #=> Array
    #   resp.profile.localized_contents[0].display_name #=> String
    #   resp.profile.localized_contents[0].description #=> String
    #   resp.profile.localized_contents[0].website_url #=> String
    #   resp.profile.localized_contents[0].logo_url #=> String
    #   resp.profile.localized_contents[0].locale #=> String
    #   resp.profile.headquarters.country_code #=> String
    #   resp.profile.headquarters.subdivision_code #=> String
    #   resp.profile.profile_id #=> String
    #   resp.aws_training_certification_email_domains #=> Array
    #   resp.aws_training_certification_email_domains[0].domain_name #=> String
    #   resp.aws_training_certification_email_domains[0].registered_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetPartner AWS API Documentation
    #
    # @overload get_partner(params = {})
    # @param [Hash] params ({})
    def get_partner(params = {}, options = {})
      req = build_request(:get_partner, params)
      req.send_request(options)
    end

    # Retrieves information about a specific profile update task.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @return [Types::GetProfileUpdateTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetProfileUpdateTaskResponse#catalog #catalog} => String
    #   * {Types::GetProfileUpdateTaskResponse#arn #arn} => String
    #   * {Types::GetProfileUpdateTaskResponse#id #id} => String
    #   * {Types::GetProfileUpdateTaskResponse#task_id #task_id} => String
    #   * {Types::GetProfileUpdateTaskResponse#task_details #task_details} => Types::TaskDetails
    #   * {Types::GetProfileUpdateTaskResponse#started_at #started_at} => Time
    #   * {Types::GetProfileUpdateTaskResponse#status #status} => String
    #   * {Types::GetProfileUpdateTaskResponse#ended_at #ended_at} => Time
    #   * {Types::GetProfileUpdateTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::ErrorDetail&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_profile_update_task({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.task_id #=> String
    #   resp.task_details.display_name #=> String
    #   resp.task_details.description #=> String
    #   resp.task_details.website_url #=> String
    #   resp.task_details.logo_url #=> String
    #   resp.task_details.primary_solution_type #=> String, one of "SOFTWARE_PRODUCTS", "CONSULTING_SERVICES", "PROFESSIONAL_SERVICES", "MANAGED_SERVICES", "HARDWARE_PRODUCTS", "COMMUNICATION_SERVICES", "VALUE_ADDED_RESALE_AWS_SERVICES", "TRAINING_SERVICES"
    #   resp.task_details.industry_segments #=> Array
    #   resp.task_details.industry_segments[0] #=> String, one of "AGRICULTURE_MINING", "BIOTECHNOLOGY", "BUSINESS_CONSUMER_SERVICES", "BUSINESS_SERV", "COMMUNICATIONS", "COMPUTER_HARDWARE", "COMPUTERS_ELECTRONICS", "COMPUTER_SOFTWARE", "CONSUMER_GOODS", "CONSUMER_RELATED", "EDUCATION", "ENERGY_UTILITIES", "FINANCIAL_SERVICES", "GAMING", "GOVERNMENT", "GOVERNMENT_EDUCATION_PUBLIC_SERVICES", "HEALTHCARE", "HEALTHCARE_PHARMACEUTICALS_BIOTECH", "INDUSTRIAL_ENERGY", "INTERNET_SPECIFIC", "LIFE_SCIENCES", "MANUFACTURING", "MEDIA_ENTERTAINMENT_LEISURE", "MEDIA_ENTERTAINMENT", "MEDICAL_HEALTH", "NON_PROFIT_ORGANIZATION", "OTHER", "PROFESSIONAL_SERVICES", "REAL_ESTATE_CONSTRUCTION", "RETAIL", "RETAIL_WHOLESALE_DISTRIBUTION", "SEMICONDUCTOR_ELECTR", "SOFTWARE_INTERNET", "TELECOMMUNICATIONS", "TRANSPORTATION_LOGISTICS", "TRAVEL_HOSPITALITY", "WHOLESALE_DISTRIBUTION"
    #   resp.task_details.translation_source_locale #=> String
    #   resp.task_details.localized_contents #=> Array
    #   resp.task_details.localized_contents[0].display_name #=> String
    #   resp.task_details.localized_contents[0].description #=> String
    #   resp.task_details.localized_contents[0].website_url #=> String
    #   resp.task_details.localized_contents[0].logo_url #=> String
    #   resp.task_details.localized_contents[0].locale #=> String
    #   resp.task_details.headquarters.country_code #=> String
    #   resp.task_details.headquarters.subdivision_code #=> String
    #   resp.started_at #=> Time
    #   resp.status #=> String, one of "IN_PROGRESS", "CANCELED", "SUCCEEDED", "FAILED"
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].locale #=> String
    #   resp.error_detail_list[0].message #=> String
    #   resp.error_detail_list[0].reason #=> String, one of "INVALID_CONTENT", "DUPLICATE_PROFILE", "INVALID_LOGO", "INVALID_LOGO_URL", "INVALID_LOGO_FILE", "INVALID_LOGO_SIZE", "INVALID_WEBSITE_URL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetProfileUpdateTask AWS API Documentation
    #
    # @overload get_profile_update_task(params = {})
    # @param [Hash] params ({})
    def get_profile_update_task(params = {}, options = {})
      req = build_request(:get_profile_update_task, params)
      req.send_request(options)
    end

    # Retrieves the visibility settings for a partner profile, determining
    # who can see the profile information.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @return [Types::GetProfileVisibilityResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetProfileVisibilityResponse#catalog #catalog} => String
    #   * {Types::GetProfileVisibilityResponse#arn #arn} => String
    #   * {Types::GetProfileVisibilityResponse#id #id} => String
    #   * {Types::GetProfileVisibilityResponse#visibility #visibility} => String
    #   * {Types::GetProfileVisibilityResponse#profile_id #profile_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_profile_visibility({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.visibility #=> String, one of "PRIVATE", "PUBLIC"
    #   resp.profile_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetProfileVisibility AWS API Documentation
    #
    # @overload get_profile_visibility(params = {})
    # @param [Hash] params ({})
    def get_profile_visibility(params = {}, options = {})
      req = build_request(:get_profile_visibility, params)
      req.send_request(options)
    end

    # Returns your current qualifications association status, the primary
    # partner, and the full list of partners associated under the primary
    # partner.
    #
    # @option params [required, String] :catalog
    #   The catalog in which to look up the qualifications association. Valid
    #   values: `AWS`, `Sandbox`.
    #
    # @option params [required, String] :identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #
    # @return [Types::GetQualificationsAssociationDetailsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetQualificationsAssociationDetailsResponse#catalog #catalog} => String
    #   * {Types::GetQualificationsAssociationDetailsResponse#arn #arn} => String
    #   * {Types::GetQualificationsAssociationDetailsResponse#id #id} => String
    #   * {Types::GetQualificationsAssociationDetailsResponse#status #status} => String
    #   * {Types::GetQualificationsAssociationDetailsResponse#primary_partner #primary_partner} => Types::QualificationsAssociationPartner
    #   * {Types::GetQualificationsAssociationDetailsResponse#associated_partners #associated_partners} => Array&lt;Types::QualificationsAssociationPartner&gt;
    #   * {Types::GetQualificationsAssociationDetailsResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_qualifications_association_details({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.status #=> String, one of "ASSOCIATED", "NOT_ASSOCIATED"
    #   resp.primary_partner.profile_id #=> String
    #   resp.primary_partner.account_id #=> String
    #   resp.associated_partners #=> Array
    #   resp.associated_partners[0].profile_id #=> String
    #   resp.associated_partners[0].account_id #=> String
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsAssociationDetails AWS API Documentation
    #
    # @overload get_qualifications_association_details(params = {})
    # @param [Hash] params ({})
    def get_qualifications_association_details(params = {}, options = {})
      req = build_request(:get_qualifications_association_details, params)
      req.send_request(options)
    end

    # Retrieves the status and details of the most recent qualifications
    # association task for your partner account. Use this operation to poll
    # the progress of an association task initiated by
    # `StartQualificationsAssociationTask`.
    #
    # @option params [required, String] :catalog
    #   The catalog in which to look up the qualifications association task.
    #   Valid values: `AWS`, `Sandbox`.
    #
    # @option params [required, String] :identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #
    # @return [Types::GetQualificationsAssociationTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetQualificationsAssociationTaskResponse#catalog #catalog} => String
    #   * {Types::GetQualificationsAssociationTaskResponse#arn #arn} => String
    #   * {Types::GetQualificationsAssociationTaskResponse#id #id} => String
    #   * {Types::GetQualificationsAssociationTaskResponse#task_id #task_id} => String
    #   * {Types::GetQualificationsAssociationTaskResponse#status #status} => String
    #   * {Types::GetQualificationsAssociationTaskResponse#primary_partner #primary_partner} => Types::QualificationsAssociationPartner
    #   * {Types::GetQualificationsAssociationTaskResponse#started_at #started_at} => Time
    #   * {Types::GetQualificationsAssociationTaskResponse#ended_at #ended_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_qualifications_association_task({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED"
    #   resp.primary_partner.profile_id #=> String
    #   resp.primary_partner.account_id #=> String
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsAssociationTask AWS API Documentation
    #
    # @overload get_qualifications_association_task(params = {})
    # @param [Hash] params ({})
    def get_qualifications_association_task(params = {}, options = {})
      req = build_request(:get_qualifications_association_task, params)
      req.send_request(options)
    end

    # Retrieves the status and details of the most recent qualifications
    # disassociation task for your partner account. Use this operation to
    # poll the progress of a disassociation task initiated by
    # `StartQualificationsDisassociationTask`.
    #
    # @option params [required, String] :catalog
    #   The catalog in which to look up the qualifications disassociation
    #   task. Valid values: `AWS`, `Sandbox`.
    #
    # @option params [required, String] :identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #
    # @return [Types::GetQualificationsDisassociationTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetQualificationsDisassociationTaskResponse#catalog #catalog} => String
    #   * {Types::GetQualificationsDisassociationTaskResponse#arn #arn} => String
    #   * {Types::GetQualificationsDisassociationTaskResponse#id #id} => String
    #   * {Types::GetQualificationsDisassociationTaskResponse#task_id #task_id} => String
    #   * {Types::GetQualificationsDisassociationTaskResponse#status #status} => String
    #   * {Types::GetQualificationsDisassociationTaskResponse#associated_partner #associated_partner} => Types::QualificationsAssociationPartner
    #   * {Types::GetQualificationsDisassociationTaskResponse#started_at #started_at} => Time
    #   * {Types::GetQualificationsDisassociationTaskResponse#ended_at #ended_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_qualifications_disassociation_task({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED"
    #   resp.associated_partner.profile_id #=> String
    #   resp.associated_partner.account_id #=> String
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsDisassociationTask AWS API Documentation
    #
    # @overload get_qualifications_disassociation_task(params = {})
    # @param [Hash] params ({})
    def get_qualifications_disassociation_task(params = {}, options = {})
      req = build_request(:get_qualifications_disassociation_task, params)
      req.send_request(options)
    end

    # Retrieves the current status and details of a verification process for
    # a partner account. This operation allows partners to check the
    # progress and results of business or registrant verification processes.
    #
    # @option params [required, String] :verification_type
    #   The type of verification to retrieve information for. Valid values
    #   include business verification for company registration details and
    #   registrant verification for individual identity confirmation.
    #
    # @return [Types::GetVerificationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetVerificationResponse#verification_type #verification_type} => String
    #   * {Types::GetVerificationResponse#verification_status #verification_status} => String
    #   * {Types::GetVerificationResponse#verification_status_reason #verification_status_reason} => String
    #   * {Types::GetVerificationResponse#verification_response_details #verification_response_details} => Types::VerificationResponseDetails
    #   * {Types::GetVerificationResponse#started_at #started_at} => Time
    #   * {Types::GetVerificationResponse#completed_at #completed_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_verification({
    #     verification_type: "BUSINESS_VERIFICATION", # required, accepts BUSINESS_VERIFICATION, REGISTRANT_VERIFICATION
    #   })
    #
    # @example Response structure
    #
    #   resp.verification_type #=> String, one of "BUSINESS_VERIFICATION", "REGISTRANT_VERIFICATION"
    #   resp.verification_status #=> String, one of "PENDING_CUSTOMER_ACTION", "IN_PROGRESS", "FAILED", "SUCCEEDED", "REJECTED"
    #   resp.verification_status_reason #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.legal_name #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.registration_id #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.country_code #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.jurisdiction_of_incorporation #=> String
    #   resp.verification_response_details.business_verification_response.completion_url #=> String
    #   resp.verification_response_details.business_verification_response.completion_url_expires_at #=> Time
    #   resp.verification_response_details.registrant_verification_response.completion_url #=> String
    #   resp.verification_response_details.registrant_verification_response.completion_url_expires_at #=> Time
    #   resp.started_at #=> Time
    #   resp.completed_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetVerification AWS API Documentation
    #
    # @overload get_verification(params = {})
    # @param [Hash] params ({})
    def get_verification(params = {}, options = {})
      req = build_request(:get_verification, params)
      req.send_request(options)
    end

    # Lists the associations between your business plan items and
    # opportunities or campaigns, newest first. To narrow the results,
    # filter by plan, by associated resource, or by both. Without filters,
    # the operation lists the associations of all your plans in the catalog.
    # If the response includes `NextToken`, call the operation again with
    # that token to get the next page.
    #
    # @option params [required, String] :catalog
    #   The catalog to list associations in. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @option params [String] :plan_identifier
    #   The business plan, to list only that plan's associations. Specify one
    #   of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :association_resource_identifier
    #   The Amazon Resource Name (ARN) of an opportunity or campaign, to list
    #   only its associations.
    #
    # @return [Types::ListBusinessPlanAssociationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessPlanAssociationsResponse#associations #associations} => Array&lt;Types::AssociationSummary&gt;
    #   * {Types::ListBusinessPlanAssociationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the associations of a business plan
    #
    #   resp = client.list_business_plan_associations({
    #     catalog: "AWS", 
    #     max_results: 10, 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     associations: [
    #       {
    #         associated_at: Time.parse("2026-08-22T09:00:00.000Z"), 
    #         association_resource_arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/campaign/3f9a1c2b7d4e", 
    #         catalog: "AWS", 
    #         plan_id: "bp-7fkq2mxd4hzna", 
    #         plan_item_id: "bpitem-5abcd3ef6gh7k", 
    #       }, 
    #       {
    #         associated_at: Time.parse("2026-08-21T14:30:00.000Z"), 
    #         association_resource_arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/opportunity/O1234567890", 
    #         catalog: "AWS", 
    #         plan_id: "bp-7fkq2mxd4hzna", 
    #         plan_item_id: "bpitem-3fgk7mn2pq4rs", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_plan_associations({
    #     catalog: "Catalog", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     plan_identifier: "BusinessPlanIdentifier",
    #     association_resource_identifier: "AssociationResourceIdentifier",
    #   })
    #
    # @example Response structure
    #
    #   resp.associations #=> Array
    #   resp.associations[0].catalog #=> String
    #   resp.associations[0].plan_id #=> String
    #   resp.associations[0].plan_item_id #=> String
    #   resp.associations[0].association_resource_arn #=> String
    #   resp.associations[0].associated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAssociations AWS API Documentation
    #
    # @overload list_business_plan_associations(params = {})
    # @param [Hash] params ({})
    def list_business_plan_associations(params = {}, options = {})
      req = build_request(:list_business_plan_associations, params)
      req.send_request(options)
    end

    # Lists the attachment import tasks of a business plan, newest first. If
    # the response includes `NextToken`, call the operation again with that
    # token to get the next page.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @return [Types::ListBusinessPlanAttachmentImportTasksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessPlanAttachmentImportTasksResponse#tasks #tasks} => Array&lt;Types::BusinessPlanAttachmentImportTask&gt;
    #   * {Types::ListBusinessPlanAttachmentImportTasksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the attachment import tasks of a business plan
    #
    #   resp = client.list_business_plan_attachment_import_tasks({
    #     catalog: "AWS", 
    #     max_results: 25, 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     tasks: [
    #       {
    #         arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         catalog: "AWS", 
    #         ended_at: Time.parse("2026-10-21T11:02:13.000Z"), 
    #         file_name: "q3-evidence.pdf", 
    #         id: "bp-7fkq2mxd4hzna", 
    #         started_at: Time.parse("2026-10-21T11:01:31.000Z"), 
    #         status: "SUCCEEDED", 
    #         task_id: "bptask-3kr7mq6xz2abc", 
    #       }, 
    #       {
    #         arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         catalog: "AWS", 
    #         ended_at: Time.parse("2026-10-18T08:45:00.000Z"), 
    #         file_name: "webinar-agenda.pdf", 
    #         id: "bp-7fkq2mxd4hzna", 
    #         plan_item_id: "bpitem-6cudeq4fza7bk", 
    #         started_at: Time.parse("2026-10-18T08:44:31.000Z"), 
    #         status: "SUCCEEDED", 
    #         task_id: "bptask-5ht2vn5wq4cde", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_plan_attachment_import_tasks({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.tasks #=> Array
    #   resp.tasks[0].id #=> String
    #   resp.tasks[0].arn #=> String
    #   resp.tasks[0].catalog #=> String
    #   resp.tasks[0].task_id #=> String
    #   resp.tasks[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED", "CANCELED"
    #   resp.tasks[0].file_name #=> String
    #   resp.tasks[0].plan_item_id #=> String
    #   resp.tasks[0].started_at #=> Time
    #   resp.tasks[0].ended_at #=> Time
    #   resp.tasks[0].error_detail_list #=> Array
    #   resp.tasks[0].error_detail_list[0].reason #=> String, one of "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", "INCOMPATIBLE_LEGAL_NAME", "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", "INVALID_ACCOUNT_LINKING_STATUS", "INVALID_ACCOUNT_STATE", "INCOMPATIBLE_DOMAIN", "INELIGIBLE_ACCOUNT_TIER", "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_PRIMARY_PARTNER", "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", "QUALIFICATIONS_ASSOCIATION_EXISTS", "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", "INCOMPATIBLE_BUSINESS_PLAN_DATE", "INVALID_VALUE", "INCOMPATIBLE_CATALOG", "INCOMPATIBLE_LOCATION", "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_ITEM", "INCOMPATIBLE_ASSOCIATION_RESOURCE", "INCOMPATIBLE_ANALYSIS_DOCUMENT", "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", "INTERNAL_PROCESSING_ERROR", "REWORK_NEEDED"
    #   resp.tasks[0].error_detail_list[0].name #=> String
    #   resp.tasks[0].error_detail_list[0].message #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAttachmentImportTasks AWS API Documentation
    #
    # @overload list_business_plan_attachment_import_tasks(params = {})
    # @param [Hash] params ({})
    def list_business_plan_attachment_import_tasks(params = {}, options = {})
      req = build_request(:list_business_plan_attachment_import_tasks, params)
      req.send_request(options)
    end

    # Lists the attachments of a business plan in file name order. The list
    # includes only attachments whose import task succeeded.
    #
    # A page can contain fewer results than `MaxResults`, or none, while
    # more results remain. If the response includes `NextToken`, call the
    # operation again with that token to get the next page. To download a
    # file, call `GetBusinessPlanAttachment`.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :plan_item_id
    #   The ID of a business plan item, to list only the attachments that
    #   relate to it.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one page. The default is
    #   25. If you specify a value greater than 50, a page contains at most 50
    #   attachments.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @return [Types::ListBusinessPlanAttachmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessPlanAttachmentsResponse#attachment_summary_list #attachment_summary_list} => Array&lt;Types::AttachmentSummary&gt;
    #   * {Types::ListBusinessPlanAttachmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the attachments of a business plan
    #
    #   resp = client.list_business_plan_attachments({
    #     catalog: "AWS", 
    #     max_results: 10, 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     attachment_summary_list: [
    #       {
    #         catalog: "AWS", 
    #         content_type: "application/pdf", 
    #         created_at: Time.parse("2026-10-21T11:02:13.000Z"), 
    #         file_name: "q3-evidence.pdf", 
    #         plan_arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         plan_id: "bp-7fkq2mxd4hzna", 
    #         size_bytes: 184320, 
    #         source: "PARTNER", 
    #       }, 
    #       {
    #         catalog: "AWS", 
    #         content_type: "application/pdf", 
    #         created_at: Time.parse("2026-10-18T08:45:00.000Z"), 
    #         file_name: "webinar-agenda.pdf", 
    #         plan_arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         plan_id: "bp-7fkq2mxd4hzna", 
    #         plan_item_id: "bpitem-6cudeq4fza7bk", 
    #         size_bytes: 52480, 
    #         source: "PARTNER", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_plan_attachments({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     plan_item_id: "BusinessPlanItemId",
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.attachment_summary_list #=> Array
    #   resp.attachment_summary_list[0].plan_id #=> String
    #   resp.attachment_summary_list[0].plan_arn #=> String
    #   resp.attachment_summary_list[0].catalog #=> String
    #   resp.attachment_summary_list[0].file_name #=> String
    #   resp.attachment_summary_list[0].source #=> String, one of "AWS", "PARTNER"
    #   resp.attachment_summary_list[0].plan_item_id #=> String
    #   resp.attachment_summary_list[0].size_bytes #=> Integer
    #   resp.attachment_summary_list[0].content_type #=> String
    #   resp.attachment_summary_list[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAttachments AWS API Documentation
    #
    # @overload list_business_plan_attachments(params = {})
    # @param [Hash] params ({})
    def list_business_plan_attachments(params = {}, options = {})
      req = build_request(:list_business_plan_attachments, params)
      req.send_request(options)
    end

    # Lists the change history of a business plan and its items, newest
    # first. Each entry lists the attributes that one change modified, and
    # whether you or AWS made the change. If the response includes
    # `NextToken`, call the operation again with that token to get the next
    # page.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @option params [String] :scope
    #   Lists only changes to the plan (`PLAN`) or only changes to its items
    #   (`ITEM`). You can't use `PLAN` with `PlanItemId` or `Type`.
    #
    # @option params [String] :plan_item_id
    #   The ID of an item, to list only the changes to that item. The history
    #   of a deleted item remains available.
    #
    # @option params [String] :type
    #   An item type, to list only the changes to items of that type.
    #
    # @return [Types::ListBusinessPlanHistoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessPlanHistoryResponse#entries #data.entries} => Array&lt;Types::BusinessPlanHistoryEntry&gt; (This method conflicts with a method on Response, call it through the data member)
    #   * {Types::ListBusinessPlanHistoryResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_plan_history({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     scope: "PLAN", # accepts PLAN, ITEM
    #     plan_item_id: "BusinessPlanItemId",
    #     type: "GOAL", # accepts GOAL, KPI, INITIATIVE, ACTIVITY, PARTNERSHIP_GOAL, STRATEGIC_GOAL
    #   })
    #
    # @example Response structure
    #
    #   resp.data.entries #=> Array
    #   resp.data.entries[0].id #=> String
    #   resp.data.entries[0].scope #=> String, one of "PLAN", "ITEM"
    #   resp.data.entries[0].action #=> String, one of "CREATE", "UPDATE", "DELETE"
    #   resp.data.entries[0].plan_id #=> String
    #   resp.data.entries[0].plan_arn #=> String
    #   resp.data.entries[0].plan_item_id #=> String
    #   resp.data.entries[0].catalog #=> String
    #   resp.data.entries[0].type #=> String, one of "GOAL", "KPI", "INITIATIVE", "ACTIVITY", "PARTNERSHIP_GOAL", "STRATEGIC_GOAL"
    #   resp.data.entries[0].changed_by #=> String, one of "PARTNER", "AWS"
    #   resp.data.entries[0].changed_at #=> Time
    #   resp.data.entries[0].changes #=> Array
    #   resp.data.entries[0].changes[0].attribute_name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanHistory AWS API Documentation
    #
    # @overload list_business_plan_history(params = {})
    # @param [Hash] params ({})
    def list_business_plan_history(params = {}, options = {})
      req = build_request(:list_business_plan_history, params)
      req.send_request(options)
    end

    # Lists business plan items, most recently updated first. To list the
    # items of one plan, provide `PlanIdentifier`. If you don't, the
    # operation lists the items of all your plans in the catalog. If the
    # response includes `NextToken`, call the operation again with that
    # token to get the next page.
    #
    # The filters match item fields such as `Type` and `Status`, not the
    # fields in an item's `Detail`. Use `ParentItemId` to list an
    # initiative's activities, `ContributionByItemId` to list the goals and
    # key performance indicators (KPIs) that an item contributes to, and
    # `ContributionToItemId` to list the items that contribute to a goal or
    # KPI.
    #
    # @option params [required, String] :catalog
    #   The catalog to list items in. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @option params [String] :plan_identifier
    #   The business plan, to list only that plan's items. If you don't
    #   provide it, the operation lists the items of all your plans in the
    #   catalog. Required when you use `ContributionByItemId` or
    #   `ContributionToItemId`. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :type
    #   Lists only items of this type.
    #
    # @option params [String] :status
    #   Lists only items with this status.
    #
    # @option params [String] :location
    #   Lists only items with exactly this location. A geographic region such
    #   as `NORTH_AMERICA` doesn't match items whose location is a sub-region
    #   or country in that region.
    #
    # @option params [String] :parent_item_id
    #   The ID of an initiative, to list its activities.
    #
    # @option params [String] :contribution_by_item_id
    #   The ID of an initiative or activity, to list the goals and key
    #   performance indicators (KPIs) that it contributes to. The results list
    #   the most recent contribution link first. Requires `PlanIdentifier`.
    #   You can't use it with `ContributionToItemId`.
    #
    # @option params [String] :contribution_to_item_id
    #   The ID of a goal or key performance indicator (KPI), to list the
    #   initiatives and activities that contribute to it. The results list the
    #   most recent contribution link first. Requires `PlanIdentifier`. You
    #   can't use it with `ContributionByItemId`.
    #
    # @return [Types::ListBusinessPlanItemsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessPlanItemsResponse#business_plan_item_summary_list #business_plan_item_summary_list} => Array&lt;Types::BusinessPlanItemSummary&gt;
    #   * {Types::ListBusinessPlanItemsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the on-track items of a business plan
    #
    #   resp = client.list_business_plan_items({
    #     catalog: "AWS", 
    #     max_results: 10, 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #     status: "ON_TRACK", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     business_plan_item_summary_list: [
    #       {
    #         catalog: "AWS", 
    #         display_name: "NAMER co-sell launch webinar", 
    #         location: "US", 
    #         owner: "Partner Marketing Manager", 
    #         parent_item_id: "bpitem-4ac2bhd3ef5gq", 
    #         plan_arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         plan_id: "bp-7fkq2mxd4hzna", 
    #         plan_item_id: "bpitem-6cudeq4fza7bk", 
    #         stage: "MARKET", 
    #         status: "ON_TRACK", 
    #         type: "ACTIVITY", 
    #         updated_at: Time.parse("2026-09-11T09:12:00.000Z"), 
    #       }, 
    #       {
    #         catalog: "AWS", 
    #         display_name: "AWS Co-Sell Revenue Growth Initiative", 
    #         location: "US", 
    #         owner: "Partner Development Manager", 
    #         plan_arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         plan_id: "bp-7fkq2mxd4hzna", 
    #         plan_item_id: "bpitem-4ac2bhd3ef5gq", 
    #         stage: "SELL", 
    #         status: "ON_TRACK", 
    #         type: "INITIATIVE", 
    #         updated_at: Time.parse("2026-08-27T14:22:00.000Z"), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_plan_items({
    #     catalog: "Catalog", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     plan_identifier: "BusinessPlanIdentifier",
    #     type: "GOAL", # accepts GOAL, KPI, INITIATIVE, ACTIVITY, PARTNERSHIP_GOAL, STRATEGIC_GOAL
    #     status: "NOT_STARTED", # accepts NOT_STARTED, ON_TRACK, AT_RISK, DROPPED, COMPLETED, MISSED, NOT_COMPLETE
    #     location: "GLOBAL", # accepts GLOBAL, ASIA_PACIFIC_AND_JAPAN, EUROPE_MIDDLE_EAST_AND_AFRICA, GREATER_CHINA, LATIN_AMERICA, NORTH_AMERICA, AUSTRALIA_AND_NEW_ZEALAND, BRAZIL_SUB_REGION, CANADA_SUB_REGION, CHINA_MAINLAND_AND_HONG_KONG, EUROPE_CENTRAL, EUROPE_NORTH, EUROPE_SOUTH, FRANCE_SUB_REGION, GERMANY_SUB_REGION, INDIA_SUB_REGION, ISRAEL_SUB_REGION, JAPAN_SUB_REGION, KOREA_SUB_REGION, MEXICO_SUB_REGION, MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY, NORTHERN_LATIN_AMERICA, SOUTHEAST_ASIA, SOUTHERN_LATIN_AMERICA, SUB_SAHARAN_AFRICA, TAIWAN_SUB_REGION, UNITED_KINGDOM_AND_IRELAND, UNITED_STATES_SUB_REGION, AD, AE, AF, AG, AI, AL, AM, AO, AQ, AR, AS, AT, AU, AW, AX, AZ, BA, BB, BD, BE, BF, BG, BH, BI, BJ, BL, BM, BN, BO, BQ, BR, BS, BT, BV, BW, BY, BZ, CA, CD, CF, CG, CH, CI, CL, CM, CN, CO, CR, CU, CV, CW, CY, CZ, DE, DJ, DK, DM, DO, DZ, EC, EE, EG, EH, ER, ES, ET, FI, FJ, FK, FM, FO, FR, GA, GB, GD, GE, GF, GG, GH, GI, GL, GM, GN, GP, GQ, GR, GS, GT, GU, GW, GY, HK, HN, HR, HT, HU, ID, IE, IL, IM, IN, IO, IQ, IR, IS, IT, JE, JM, JO, JP, KE, KG, KH, KI, KM, KN, KR, KW, KY, KZ, LA, LB, LC, LI, LK, LR, LS, LT, LU, LV, LY, MA, MC, MD, ME, MF, MG, MH, MK, ML, MM, MN, MO, MP, MQ, MR, MS, MT, MU, MV, MW, MX, MY, MZ, NA, NC, NE, NF, NG, NI, NL, NO, NP, NR, NU, NZ, OM, PA, PE, PF, PG, PH, PK, PL, PM, PN, PR, PS, PT, PW, PY, QA, RE, RO, RS, RU, RW, SA, SB, SC, SD, SE, SG, SH, SI, SK, SL, SM, SN, SO, SR, SS, ST, SV, SX, SY, SZ, TC, TD, TF, TG, TH, TJ, TK, TL, TM, TN, TO, TR, TT, TV, TW, TZ, UA, UG, UM, US, UY, UZ, VA, VC, VE, VG, VI, VN, VU, WF, XK, YE, YT, ZA, ZM, ZW
    #     parent_item_id: "BusinessPlanItemId",
    #     contribution_by_item_id: "BusinessPlanItemId",
    #     contribution_to_item_id: "BusinessPlanItemId",
    #   })
    #
    # @example Response structure
    #
    #   resp.business_plan_item_summary_list #=> Array
    #   resp.business_plan_item_summary_list[0].plan_item_id #=> String
    #   resp.business_plan_item_summary_list[0].plan_id #=> String
    #   resp.business_plan_item_summary_list[0].plan_arn #=> String
    #   resp.business_plan_item_summary_list[0].catalog #=> String
    #   resp.business_plan_item_summary_list[0].type #=> String, one of "GOAL", "KPI", "INITIATIVE", "ACTIVITY", "PARTNERSHIP_GOAL", "STRATEGIC_GOAL"
    #   resp.business_plan_item_summary_list[0].name #=> String
    #   resp.business_plan_item_summary_list[0].display_name #=> String
    #   resp.business_plan_item_summary_list[0].owner #=> String
    #   resp.business_plan_item_summary_list[0].status #=> String, one of "NOT_STARTED", "ON_TRACK", "AT_RISK", "DROPPED", "COMPLETED", "MISSED", "NOT_COMPLETE"
    #   resp.business_plan_item_summary_list[0].stage #=> String, one of "BUILD", "MARKET", "SELL", "ONBOARD"
    #   resp.business_plan_item_summary_list[0].location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.business_plan_item_summary_list[0].parent_item_id #=> String
    #   resp.business_plan_item_summary_list[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanItems AWS API Documentation
    #
    # @overload list_business_plan_items(params = {})
    # @param [Hash] params ({})
    def list_business_plan_items(params = {}, options = {})
      req = build_request(:list_business_plan_items, params)
      req.send_request(options)
    end

    # Lists the submission tasks of a business plan, newest first. The list
    # includes every time that the plan was submitted for review. If the
    # response includes `NextToken`, call the operation again with that
    # token to get the next page.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @return [Types::ListBusinessPlanSubmissionTasksResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessPlanSubmissionTasksResponse#tasks #tasks} => Array&lt;Types::BusinessPlanSubmissionTask&gt;
    #   * {Types::ListBusinessPlanSubmissionTasksResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List the submission tasks of a business plan
    #
    #   resp = client.list_business_plan_submission_tasks({
    #     catalog: "AWS", 
    #     max_results: 10, 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     tasks: [
    #       {
    #         arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         catalog: "AWS", 
    #         ended_at: Time.parse("2026-10-24T10:30:45.000Z"), 
    #         error_detail_list: [
    #           {
    #             message: "AWS is working on the business plan.", 
    #             reason: "REWORK_NEEDED", 
    #           }, 
    #         ], 
    #         id: "bp-7fkq2mxd4hzna", 
    #         started_at: Time.parse("2026-10-23T09:15:00.000Z"), 
    #         status: "FAILED", 
    #         task_id: "bptask-7a6b5c4d3e2fg", 
    #       }, 
    #       {
    #         arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         catalog: "AWS", 
    #         ended_at: Time.parse("2026-10-20T11:05:00.000Z"), 
    #         id: "bp-7fkq2mxd4hzna", 
    #         started_at: Time.parse("2026-10-20T09:20:00.000Z"), 
    #         status: "CANCELED", 
    #         task_id: "bptask-2a3b4c5d6e7fh", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_plan_submission_tasks({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.tasks #=> Array
    #   resp.tasks[0].id #=> String
    #   resp.tasks[0].arn #=> String
    #   resp.tasks[0].catalog #=> String
    #   resp.tasks[0].task_id #=> String
    #   resp.tasks[0].status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED", "CANCELED"
    #   resp.tasks[0].started_at #=> Time
    #   resp.tasks[0].ended_at #=> Time
    #   resp.tasks[0].error_detail_list #=> Array
    #   resp.tasks[0].error_detail_list[0].reason #=> String, one of "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", "INCOMPATIBLE_LEGAL_NAME", "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", "INVALID_ACCOUNT_LINKING_STATUS", "INVALID_ACCOUNT_STATE", "INCOMPATIBLE_DOMAIN", "INELIGIBLE_ACCOUNT_TIER", "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_PRIMARY_PARTNER", "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", "QUALIFICATIONS_ASSOCIATION_EXISTS", "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", "INCOMPATIBLE_BUSINESS_PLAN_DATE", "INVALID_VALUE", "INCOMPATIBLE_CATALOG", "INCOMPATIBLE_LOCATION", "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_ITEM", "INCOMPATIBLE_ASSOCIATION_RESOURCE", "INCOMPATIBLE_ANALYSIS_DOCUMENT", "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", "INTERNAL_PROCESSING_ERROR", "REWORK_NEEDED"
    #   resp.tasks[0].error_detail_list[0].name #=> String
    #   resp.tasks[0].error_detail_list[0].message #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanSubmissionTasks AWS API Documentation
    #
    # @overload list_business_plan_submission_tasks(params = {})
    # @param [Hash] params ({})
    def list_business_plan_submission_tasks(params = {}, options = {})
      req = build_request(:list_business_plan_submission_tasks, params)
      req.send_request(options)
    end

    # Lists your business plans in a catalog, most recently updated first.
    # You can filter the results by status, name, location, and end date. If
    # the response includes `NextToken`, call the operation again with that
    # token to get the next page.
    #
    # @option params [required, String] :catalog
    #   The catalog to list business plans in. Use one of the following
    #   values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #
    # @option params [String] :next_token
    #   The token for the next page of results, from a previous response.
    #
    # @option params [String] :status
    #   Lists only plans with this status.
    #
    # @option params [String] :name
    #   Lists only plans whose name contains this text. The match isn't case
    #   sensitive.
    #
    # @option params [String] :location
    #   Lists only plans with exactly this location. A geographic region such
    #   as `NORTH_AMERICA` doesn't match plans whose location is a sub-region
    #   or country in that region.
    #
    # @option params [Time,DateTime,Date,Integer,String] :ended_after
    #   Lists only plans whose end date is on or after this date and time.
    #
    # @option params [Time,DateTime,Date,Integer,String] :ended_before
    #   Lists only plans whose end date is before this date and time.
    #
    # @return [Types::ListBusinessPlansResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessPlansResponse#business_plan_summary_list #business_plan_summary_list} => Array&lt;Types::BusinessPlanSummary&gt;
    #   * {Types::ListBusinessPlansResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: List draft business plans for a location
    #
    #   resp = client.list_business_plans({
    #     catalog: "AWS", 
    #     location: "NORTH_AMERICA", 
    #     max_results: 2, 
    #     status: "DRAFT", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     business_plan_summary_list: [
    #       {
    #         arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #         catalog: "AWS", 
    #         created_at: Time.parse("2026-08-19T16:30:00.000Z"), 
    #         ended_at: Time.parse("2026-12-31T00:00:00.000Z"), 
    #         id: "bp-7fkq2mxd4hzna", 
    #         location: "NORTH_AMERICA", 
    #         name: "AnyCompany FY2026 Growth Plan (Revised)", 
    #         status: "DRAFT", 
    #         updated_at: Time.parse("2026-08-25T18:40:12.418Z"), 
    #       }, 
    #       {
    #         arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-4axmc7gu2rkve", 
    #         catalog: "AWS", 
    #         created_at: Time.parse("2026-07-01T08:00:00.000Z"), 
    #         ended_at: Time.parse("2026-12-31T00:00:00.000Z"), 
    #         id: "bp-4axmc7gu2rkve", 
    #         location: "NORTH_AMERICA", 
    #         name: "AnyCompany FY2026 Canada Co-Sell Plan", 
    #         status: "DRAFT", 
    #         updated_at: Time.parse("2026-07-28T11:45:00.000Z"), 
    #       }, 
    #     ], 
    #     next_token: "AAHk9Xz3Qm7Lp0RtVb2Nc8Ff1Gh4Jd6KsWyEu5Ao9Zi3Bx7Cq2Ml0Pn8Rt6Vw4Yb", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_plans({
    #     catalog: "Catalog", # required
    #     max_results: 1,
    #     next_token: "NextToken",
    #     status: "DRAFT", # accepts DRAFT, ACTIVE, CANCELED, COMPLETED, IN_REVIEW
    #     name: "BusinessPlanName",
    #     location: "GLOBAL", # accepts GLOBAL, ASIA_PACIFIC_AND_JAPAN, EUROPE_MIDDLE_EAST_AND_AFRICA, GREATER_CHINA, LATIN_AMERICA, NORTH_AMERICA, AUSTRALIA_AND_NEW_ZEALAND, BRAZIL_SUB_REGION, CANADA_SUB_REGION, CHINA_MAINLAND_AND_HONG_KONG, EUROPE_CENTRAL, EUROPE_NORTH, EUROPE_SOUTH, FRANCE_SUB_REGION, GERMANY_SUB_REGION, INDIA_SUB_REGION, ISRAEL_SUB_REGION, JAPAN_SUB_REGION, KOREA_SUB_REGION, MEXICO_SUB_REGION, MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY, NORTHERN_LATIN_AMERICA, SOUTHEAST_ASIA, SOUTHERN_LATIN_AMERICA, SUB_SAHARAN_AFRICA, TAIWAN_SUB_REGION, UNITED_KINGDOM_AND_IRELAND, UNITED_STATES_SUB_REGION, AD, AE, AF, AG, AI, AL, AM, AO, AQ, AR, AS, AT, AU, AW, AX, AZ, BA, BB, BD, BE, BF, BG, BH, BI, BJ, BL, BM, BN, BO, BQ, BR, BS, BT, BV, BW, BY, BZ, CA, CD, CF, CG, CH, CI, CL, CM, CN, CO, CR, CU, CV, CW, CY, CZ, DE, DJ, DK, DM, DO, DZ, EC, EE, EG, EH, ER, ES, ET, FI, FJ, FK, FM, FO, FR, GA, GB, GD, GE, GF, GG, GH, GI, GL, GM, GN, GP, GQ, GR, GS, GT, GU, GW, GY, HK, HN, HR, HT, HU, ID, IE, IL, IM, IN, IO, IQ, IR, IS, IT, JE, JM, JO, JP, KE, KG, KH, KI, KM, KN, KR, KW, KY, KZ, LA, LB, LC, LI, LK, LR, LS, LT, LU, LV, LY, MA, MC, MD, ME, MF, MG, MH, MK, ML, MM, MN, MO, MP, MQ, MR, MS, MT, MU, MV, MW, MX, MY, MZ, NA, NC, NE, NF, NG, NI, NL, NO, NP, NR, NU, NZ, OM, PA, PE, PF, PG, PH, PK, PL, PM, PN, PR, PS, PT, PW, PY, QA, RE, RO, RS, RU, RW, SA, SB, SC, SD, SE, SG, SH, SI, SK, SL, SM, SN, SO, SR, SS, ST, SV, SX, SY, SZ, TC, TD, TF, TG, TH, TJ, TK, TL, TM, TN, TO, TR, TT, TV, TW, TZ, UA, UG, UM, US, UY, UZ, VA, VC, VE, VG, VI, VN, VU, WF, XK, YE, YT, ZA, ZM, ZW
    #     ended_after: Time.now,
    #     ended_before: Time.now,
    #   })
    #
    # @example Response structure
    #
    #   resp.business_plan_summary_list #=> Array
    #   resp.business_plan_summary_list[0].id #=> String
    #   resp.business_plan_summary_list[0].arn #=> String
    #   resp.business_plan_summary_list[0].catalog #=> String
    #   resp.business_plan_summary_list[0].name #=> String
    #   resp.business_plan_summary_list[0].status #=> String, one of "DRAFT", "ACTIVE", "CANCELED", "COMPLETED", "IN_REVIEW"
    #   resp.business_plan_summary_list[0].location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.business_plan_summary_list[0].ended_at #=> Time
    #   resp.business_plan_summary_list[0].created_at #=> Time
    #   resp.business_plan_summary_list[0].updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlans AWS API Documentation
    #
    # @overload list_business_plans(params = {})
    # @param [Hash] params ({})
    def list_business_plans(params = {}, options = {})
      req = build_request(:list_business_plans, params)
      req.send_request(options)
    end

    # Lists connection invitations for the partner account, with optional
    # filtering by status, type, and other criteria.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [String] :next_token
    #   The token for retrieving the next page of results in paginated
    #   responses.
    #
    # @option params [String] :connection_type
    #   Filter results by connection type (e.g., reseller, distributor,
    #   technology partner).
    #
    # @option params [Integer] :max_results
    #   The maximum number of connection invitations to return in a single
    #   response.
    #
    # @option params [Array<String>] :other_participant_identifiers
    #   Filter results by specific participant identifiers.
    #
    # @option params [String] :participant_type
    #   Filter results by participant type (inviter or invitee).
    #
    # @option params [String] :status
    #   Filter results by invitation status (pending, accepted, rejected,
    #   canceled, expired).
    #
    # @return [Types::ListConnectionInvitationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListConnectionInvitationsResponse#connection_invitation_summaries #connection_invitation_summaries} => Array&lt;Types::ConnectionInvitationSummary&gt;
    #   * {Types::ListConnectionInvitationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_connection_invitations({
    #     catalog: "Catalog", # required
    #     next_token: "NextToken",
    #     connection_type: "OPPORTUNITY_COLLABORATION", # accepts OPPORTUNITY_COLLABORATION, SUBSIDIARY
    #     max_results: 1,
    #     other_participant_identifiers: ["ParticipantIdentifier"],
    #     participant_type: "SENDER", # accepts SENDER, RECEIVER
    #     status: "PENDING", # accepts PENDING, ACCEPTED, REJECTED, CANCELED, EXPIRED
    #   })
    #
    # @example Response structure
    #
    #   resp.connection_invitation_summaries #=> Array
    #   resp.connection_invitation_summaries[0].catalog #=> String
    #   resp.connection_invitation_summaries[0].id #=> String
    #   resp.connection_invitation_summaries[0].arn #=> String
    #   resp.connection_invitation_summaries[0].connection_id #=> String
    #   resp.connection_invitation_summaries[0].connection_type #=> String, one of "OPPORTUNITY_COLLABORATION", "SUBSIDIARY"
    #   resp.connection_invitation_summaries[0].created_at #=> Time
    #   resp.connection_invitation_summaries[0].updated_at #=> Time
    #   resp.connection_invitation_summaries[0].expires_at #=> Time
    #   resp.connection_invitation_summaries[0].other_participant_identifier #=> String
    #   resp.connection_invitation_summaries[0].participant_type #=> String, one of "SENDER", "RECEIVER"
    #   resp.connection_invitation_summaries[0].status #=> String, one of "PENDING", "ACCEPTED", "REJECTED", "CANCELED", "EXPIRED"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListConnectionInvitations AWS API Documentation
    #
    # @overload list_connection_invitations(params = {})
    # @param [Hash] params ({})
    def list_connection_invitations(params = {}, options = {})
      req = build_request(:list_connection_invitations, params)
      req.send_request(options)
    end

    # Lists active connections for the partner account, with optional
    # filtering by connection type and participant.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [String] :next_token
    #   The token for retrieving the next page of results in paginated
    #   responses.
    #
    # @option params [String] :connection_type
    #   Filter results by connection type (e.g., reseller, distributor,
    #   technology partner).
    #
    # @option params [Integer] :max_results
    #   The maximum number of connections to return in a single response.
    #
    # @option params [Array<String>] :other_participant_identifiers
    #   Filter results by specific participant identifiers.
    #
    # @return [Types::ListConnectionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListConnectionsResponse#connection_summaries #connection_summaries} => Array&lt;Types::ConnectionSummary&gt;
    #   * {Types::ListConnectionsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_connections({
    #     catalog: "Catalog", # required
    #     next_token: "NextToken",
    #     connection_type: "ConnectionTypeFilter",
    #     max_results: 1,
    #     other_participant_identifiers: ["ParticipantIdentifier"],
    #   })
    #
    # @example Response structure
    #
    #   resp.connection_summaries #=> Array
    #   resp.connection_summaries[0].catalog #=> String
    #   resp.connection_summaries[0].id #=> String
    #   resp.connection_summaries[0].arn #=> String
    #   resp.connection_summaries[0].other_participant_account_id #=> String
    #   resp.connection_summaries[0].updated_at #=> Time
    #   resp.connection_summaries[0].connection_types #=> Hash
    #   resp.connection_summaries[0].connection_types["ConnectionType"].status #=> String, one of "ACTIVE", "CANCELED"
    #   resp.connection_summaries[0].connection_types["ConnectionType"].other_participant.partner_profile.id #=> String
    #   resp.connection_summaries[0].connection_types["ConnectionType"].other_participant.partner_profile.name #=> String
    #   resp.connection_summaries[0].connection_types["ConnectionType"].other_participant.seller_profile.id #=> String
    #   resp.connection_summaries[0].connection_types["ConnectionType"].other_participant.seller_profile.name #=> String
    #   resp.connection_summaries[0].connection_types["ConnectionType"].other_participant.account.name #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListConnections AWS API Documentation
    #
    # @overload list_connections(params = {})
    # @param [Hash] params ({})
    def list_connections(params = {}, options = {})
      req = build_request(:list_connections, params)
      req.send_request(options)
    end

    # Lists partner accounts in the catalog, providing a summary view of all
    # partners.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier to list partners from.
    #
    # @option params [String] :next_token
    #   The token for retrieving the next page of results in paginated
    #   responses.
    #
    # @return [Types::ListPartnersResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListPartnersResponse#partner_summary_list #partner_summary_list} => Array&lt;Types::PartnerSummary&gt;
    #   * {Types::ListPartnersResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_partners({
    #     catalog: "Catalog", # required
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.partner_summary_list #=> Array
    #   resp.partner_summary_list[0].catalog #=> String
    #   resp.partner_summary_list[0].arn #=> String
    #   resp.partner_summary_list[0].id #=> String
    #   resp.partner_summary_list[0].legal_name #=> String
    #   resp.partner_summary_list[0].created_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListPartners AWS API Documentation
    #
    # @overload list_partners(params = {})
    # @param [Hash] params ({})
    def list_partners(params = {}, options = {})
      req = build_request(:list_partners, params)
      req.send_request(options)
    end

    # Lists all tags associated with a specific AWS Partner Central Account
    # resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to list tags for.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#resource_arn #resource_arn} => String
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Array&lt;Types::Tag&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "TaggableResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_arn #=> String
    #   resp.tags #=> Array
    #   resp.tags[0].key #=> String
    #   resp.tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Creates or updates the alliance lead contact information for a partner
    # account.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @option params [required, Types::AllianceLeadContact] :alliance_lead_contact
    #   The alliance lead contact information to set for the partner account.
    #
    # @option params [String] :email_verification_code
    #   The verification code sent to the alliance lead contact's email to
    #   confirm the update.
    #
    # @return [Types::PutAllianceLeadContactResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutAllianceLeadContactResponse#catalog #catalog} => String
    #   * {Types::PutAllianceLeadContactResponse#arn #arn} => String
    #   * {Types::PutAllianceLeadContactResponse#id #id} => String
    #   * {Types::PutAllianceLeadContactResponse#alliance_lead_contact #alliance_lead_contact} => Types::AllianceLeadContact
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_alliance_lead_contact({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     alliance_lead_contact: { # required
    #       first_name: "SensitiveUnicodeString", # required
    #       last_name: "SensitiveUnicodeString", # required
    #       email: "Email", # required
    #       business_title: "SensitiveUnicodeString", # required
    #     },
    #     email_verification_code: "EmailVerificationCode",
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.alliance_lead_contact.first_name #=> String
    #   resp.alliance_lead_contact.last_name #=> String
    #   resp.alliance_lead_contact.email #=> String
    #   resp.alliance_lead_contact.business_title #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutAllianceLeadContact AWS API Documentation
    #
    # @overload put_alliance_lead_contact(params = {})
    # @param [Hash] params ({})
    def put_alliance_lead_contact(params = {}, options = {})
      req = build_request(:put_alliance_lead_contact, params)
      req.send_request(options)
    end

    # Updates your business plan settings for a catalog. To allow AWS to
    # make changes to your business plans in the catalog, set
    # `AllowAwsEngagement` to `ENABLED`. To stop allowing changes, set it to
    # `DISABLED`. The setting doesn't affect AWS access to view your plans.
    #
    # AWS can make changes only when your account also has the
    # `AWSServiceRoleForPartnerCentralAccount` service-linked role. This
    # operation doesn't create the role. For more information, see
    # [Managing service-linked roles for business plans][1] in the *AWS
    # Partner Central Getting Started Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/partner-central/latest/getting-started/using-roles-for-partner-central-account.html
    #
    # @option params [required, String] :catalog
    #   The catalog to update the settings for. The setting applies only to
    #   this catalog. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [String] :allow_aws_engagement
    #   Specifies whether you allow AWS to make changes to your business plans
    #   in the catalog. If you don't provide a value, the current value
    #   doesn't change.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::PutBusinessPlanSettingsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutBusinessPlanSettingsResponse#allow_aws_engagement #allow_aws_engagement} => String
    #   * {Types::PutBusinessPlanSettingsResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Allow AWS to engage on business plans in a catalog
    #
    #   resp = client.put_business_plan_settings({
    #     allow_aws_engagement: "ENABLED", 
    #     catalog: "AWS", 
    #     client_token: "enable-aws-engagement-v1", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     allow_aws_engagement: "ENABLED", 
    #     updated_at: Time.parse("2026-10-15T01:00:00.000Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_business_plan_settings({
    #     catalog: "Catalog", # required
    #     allow_aws_engagement: "ENABLED", # accepts ENABLED, DISABLED
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.allow_aws_engagement #=> String, one of "ENABLED", "DISABLED"
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutBusinessPlanSettings AWS API Documentation
    #
    # @overload put_business_plan_settings(params = {})
    # @param [Hash] params ({})
    def put_business_plan_settings(params = {}, options = {})
      req = build_request(:put_business_plan_settings, params)
      req.send_request(options)
    end

    # Sets the visibility level for a partner profile, controlling who can
    # view the profile information.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @option params [required, String] :visibility
    #   The visibility setting to apply to the partner profile.
    #
    # @return [Types::PutProfileVisibilityResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutProfileVisibilityResponse#catalog #catalog} => String
    #   * {Types::PutProfileVisibilityResponse#arn #arn} => String
    #   * {Types::PutProfileVisibilityResponse#id #id} => String
    #   * {Types::PutProfileVisibilityResponse#visibility #visibility} => String
    #   * {Types::PutProfileVisibilityResponse#profile_id #profile_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_profile_visibility({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     visibility: "PRIVATE", # required, accepts PRIVATE, PUBLIC
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.visibility #=> String, one of "PRIVATE", "PUBLIC"
    #   resp.profile_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutProfileVisibility AWS API Documentation
    #
    # @overload put_profile_visibility(params = {})
    # @param [Hash] params ({})
    def put_profile_visibility(params = {}, options = {})
      req = build_request(:put_profile_visibility, params)
      req.send_request(options)
    end

    # Rejects a connection invitation from another partner, declining the
    # partnership request.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier where the connection invitation exists.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the connection invitation to reject.
    #
    # @option params [required, String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :reason
    #   The reason for rejecting the connection invitation.
    #
    # @return [Types::RejectConnectionInvitationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::RejectConnectionInvitationResponse#catalog #catalog} => String
    #   * {Types::RejectConnectionInvitationResponse#id #id} => String
    #   * {Types::RejectConnectionInvitationResponse#arn #arn} => String
    #   * {Types::RejectConnectionInvitationResponse#connection_id #connection_id} => String
    #   * {Types::RejectConnectionInvitationResponse#connection_type #connection_type} => String
    #   * {Types::RejectConnectionInvitationResponse#created_at #created_at} => Time
    #   * {Types::RejectConnectionInvitationResponse#updated_at #updated_at} => Time
    #   * {Types::RejectConnectionInvitationResponse#expires_at #expires_at} => Time
    #   * {Types::RejectConnectionInvitationResponse#other_participant_identifier #other_participant_identifier} => String
    #   * {Types::RejectConnectionInvitationResponse#participant_type #participant_type} => String
    #   * {Types::RejectConnectionInvitationResponse#status #status} => String
    #   * {Types::RejectConnectionInvitationResponse#invitation_message #invitation_message} => String
    #   * {Types::RejectConnectionInvitationResponse#inviter_email #inviter_email} => String
    #   * {Types::RejectConnectionInvitationResponse#inviter_name #inviter_name} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.reject_connection_invitation({
    #     catalog: "Catalog", # required
    #     identifier: "ConnectionInvitationId", # required
    #     client_token: "ClientToken", # required
    #     reason: "RejectConnectionInvitationRequestReasonString",
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.connection_id #=> String
    #   resp.connection_type #=> String, one of "OPPORTUNITY_COLLABORATION", "SUBSIDIARY"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #   resp.expires_at #=> Time
    #   resp.other_participant_identifier #=> String
    #   resp.participant_type #=> String, one of "SENDER", "RECEIVER"
    #   resp.status #=> String, one of "PENDING", "ACCEPTED", "REJECTED", "CANCELED", "EXPIRED"
    #   resp.invitation_message #=> String
    #   resp.inviter_email #=> String
    #   resp.inviter_name #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/RejectConnectionInvitation AWS API Documentation
    #
    # @overload reject_connection_invitation(params = {})
    # @param [Hash] params ({})
    def reject_connection_invitation(params = {}, options = {})
      req = build_request(:reject_connection_invitation, params)
      req.send_request(options)
    end

    # Sends an email verification code to the specified email address for
    # account verification purposes.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :email
    #   The email address to send the verification code to.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.send_email_verification_code({
    #     catalog: "Catalog", # required
    #     email: "Email", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/SendEmailVerificationCode AWS API Documentation
    #
    # @overload send_email_verification_code(params = {})
    # @param [Hash] params ({})
    def send_email_verification_code(params = {}, options = {})
      req = build_request(:send_email_verification_code, params)
      req.send_request(options)
    end

    # Starts a task that attaches a file to a business plan. In `FileUrl`,
    # provide an HTTPS URL for the file. The plan must be in `DRAFT` or
    # `ACTIVE` status.
    #
    # The attachment's file name is the last segment of the URL path. If
    # the plan already has an attachment with that name, the new file
    # replaces it. To check whether the file was attached, call
    # `GetBusinessPlanAttachmentImportTask`. The *Attachments per business
    # plan* quota limits how many attachments a plan can contain, including
    # imports in progress. For more information, see [Quotas for the AWS
    # Partner Central Account API][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [required, String] :file_url
    #   The HTTPS URL of the file to attach. AWS Partner Central must be able
    #   to download the file from this URL without credentials, for example
    #   from a presigned Amazon S3 URL. Responses don't include this value.
    #
    #   The file must be a PDF, Word (.docx), Excel (.xlsx), PowerPoint
    #   (.pptx), PNG, JPEG, or CSV file, and it can be up to 25 MB. The
    #   file's content, not its extension, determines its type. The file name
    #   of the attachment is the last segment of the URL path.
    #
    # @option params [String] :plan_item_id
    #   The ID of the business plan item that the attachment relates to. If
    #   you don't provide it, the attachment relates to the whole plan.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::StartBusinessPlanAttachmentImportTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#id #id} => String
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#arn #arn} => String
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#catalog #catalog} => String
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#task_id #task_id} => String
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#status #status} => String
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#file_name #file_name} => String
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#plan_item_id #plan_item_id} => String
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#started_at #started_at} => Time
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#ended_at #ended_at} => Time
    #   * {Types::StartBusinessPlanAttachmentImportTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::BusinessPlanErrorDetail&gt;
    #
    #
    # @example Example: Start importing a staged file as a business plan attachment
    #
    #   resp = client.start_business_plan_attachment_import_task({
    #     catalog: "AWS", 
    #     client_token: "import-q3-evidence-v1", 
    #     file_url: "arn:aws:s3:::amzn-s3-demo-bucket/123456789012/q3-evidence.pdf?versionId=EXAMPLEK4x9", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     file_name: "q3-evidence.pdf", 
    #     id: "bp-7fkq2mxd4hzna", 
    #     started_at: Time.parse("2026-10-21T11:01:31.000Z"), 
    #     status: "IN_PROGRESS", 
    #     task_id: "bptask-3kr7mq6xz2abc", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_business_plan_attachment_import_task({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     file_url: "FileUrl", # required
    #     plan_item_id: "BusinessPlanItemId",
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED", "CANCELED"
    #   resp.file_name #=> String
    #   resp.plan_item_id #=> String
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].reason #=> String, one of "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", "INCOMPATIBLE_LEGAL_NAME", "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", "INVALID_ACCOUNT_LINKING_STATUS", "INVALID_ACCOUNT_STATE", "INCOMPATIBLE_DOMAIN", "INELIGIBLE_ACCOUNT_TIER", "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_PRIMARY_PARTNER", "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", "QUALIFICATIONS_ASSOCIATION_EXISTS", "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", "INCOMPATIBLE_BUSINESS_PLAN_DATE", "INVALID_VALUE", "INCOMPATIBLE_CATALOG", "INCOMPATIBLE_LOCATION", "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_ITEM", "INCOMPATIBLE_ASSOCIATION_RESOURCE", "INCOMPATIBLE_ANALYSIS_DOCUMENT", "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", "INTERNAL_PROCESSING_ERROR", "REWORK_NEEDED"
    #   resp.error_detail_list[0].name #=> String
    #   resp.error_detail_list[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartBusinessPlanAttachmentImportTask AWS API Documentation
    #
    # @overload start_business_plan_attachment_import_task(params = {})
    # @param [Hash] params ({})
    def start_business_plan_attachment_import_task(params = {}, options = {})
      req = build_request(:start_business_plan_attachment_import_task, params)
      req.send_request(options)
    end

    # Submits a business plan in `DRAFT` status for AWS review. The plan
    # status changes to `IN_REVIEW`, and the task status is `IN_PROGRESS`.
    # To get the result of the review, call `GetBusinessPlanSubmissionTask`.
    #
    # The plan must contain the content that its item schema requires. A
    # plan can have only one open submission task. For more information, see
    # [Working with business plans][1] in the *AWS Partner Central Developer
    # Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/partner-central/latest/developer-guide/working-with-business-plans-api.html
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a request
    #   with the same token and the same parameters, the operation doesn't
    #   make the change again and returns the result of the first request. If
    #   you use the same token with different parameters, the operation
    #   returns a `ConflictException`. If you use an AWS SDK and don't
    #   provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::StartBusinessPlanSubmissionTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#id #id} => String
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#arn #arn} => String
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#catalog #catalog} => String
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#task_id #task_id} => String
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#status #status} => String
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#started_at #started_at} => Time
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#ended_at #ended_at} => Time
    #   * {Types::StartBusinessPlanSubmissionTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::BusinessPlanErrorDetail&gt;
    #
    #
    # @example Example: Submit a business plan for AWS review
    #
    #   resp = client.start_business_plan_submission_task({
    #     catalog: "AWS", 
    #     client_token: "submit-bp-2026-v2", 
    #     plan_identifier: "bp-7fkq2mxd4hzna", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     id: "bp-7fkq2mxd4hzna", 
    #     started_at: Time.parse("2026-10-23T09:15:00.000Z"), 
    #     status: "IN_PROGRESS", 
    #     task_id: "bptask-7a6b5c4d3e2fg", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_business_plan_submission_task({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     client_token: "ClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED", "FAILED", "CANCELED"
    #   resp.started_at #=> Time
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].reason #=> String, one of "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", "INCOMPATIBLE_LEGAL_NAME", "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", "INVALID_ACCOUNT_LINKING_STATUS", "INVALID_ACCOUNT_STATE", "INCOMPATIBLE_DOMAIN", "INELIGIBLE_ACCOUNT_TIER", "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_SUBSIDIARY_CONNECTION", "INCOMPATIBLE_PRIMARY_PARTNER", "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", "QUALIFICATIONS_ASSOCIATION_EXISTS", "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", "INCOMPATIBLE_BUSINESS_PLAN_DATE", "INVALID_VALUE", "INCOMPATIBLE_CATALOG", "INCOMPATIBLE_LOCATION", "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", "INCOMPATIBLE_BUSINESS_PLAN_ITEM", "INCOMPATIBLE_ASSOCIATION_RESOURCE", "INCOMPATIBLE_ANALYSIS_DOCUMENT", "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", "INTERNAL_PROCESSING_ERROR", "REWORK_NEEDED"
    #   resp.error_detail_list[0].name #=> String
    #   resp.error_detail_list[0].message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartBusinessPlanSubmissionTask AWS API Documentation
    #
    # @overload start_business_plan_submission_task(params = {})
    # @param [Hash] params ({})
    def start_business_plan_submission_task(params = {}, options = {})
      req = build_request(:start_business_plan_submission_task, params)
      req.send_request(options)
    end

    # Initiates a profile update task to modify partner profile information
    # asynchronously.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, String] :identifier
    #   The unique identifier of the partner account.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Types::TaskDetails] :task_details
    #   The details of the profile updates to be performed.
    #
    # @return [Types::StartProfileUpdateTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartProfileUpdateTaskResponse#catalog #catalog} => String
    #   * {Types::StartProfileUpdateTaskResponse#arn #arn} => String
    #   * {Types::StartProfileUpdateTaskResponse#id #id} => String
    #   * {Types::StartProfileUpdateTaskResponse#task_id #task_id} => String
    #   * {Types::StartProfileUpdateTaskResponse#task_details #task_details} => Types::TaskDetails
    #   * {Types::StartProfileUpdateTaskResponse#started_at #started_at} => Time
    #   * {Types::StartProfileUpdateTaskResponse#status #status} => String
    #   * {Types::StartProfileUpdateTaskResponse#ended_at #ended_at} => Time
    #   * {Types::StartProfileUpdateTaskResponse#error_detail_list #error_detail_list} => Array&lt;Types::ErrorDetail&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_profile_update_task({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     client_token: "ClientToken",
    #     task_details: { # required
    #       display_name: "UnicodeString", # required
    #       description: "TaskDetailsDescriptionString", # required
    #       website_url: "Url", # required
    #       logo_url: "Url", # required
    #       primary_solution_type: "SOFTWARE_PRODUCTS", # required, accepts SOFTWARE_PRODUCTS, CONSULTING_SERVICES, PROFESSIONAL_SERVICES, MANAGED_SERVICES, HARDWARE_PRODUCTS, COMMUNICATION_SERVICES, VALUE_ADDED_RESALE_AWS_SERVICES, TRAINING_SERVICES
    #       industry_segments: ["AGRICULTURE_MINING"], # required, accepts AGRICULTURE_MINING, BIOTECHNOLOGY, BUSINESS_CONSUMER_SERVICES, BUSINESS_SERV, COMMUNICATIONS, COMPUTER_HARDWARE, COMPUTERS_ELECTRONICS, COMPUTER_SOFTWARE, CONSUMER_GOODS, CONSUMER_RELATED, EDUCATION, ENERGY_UTILITIES, FINANCIAL_SERVICES, GAMING, GOVERNMENT, GOVERNMENT_EDUCATION_PUBLIC_SERVICES, HEALTHCARE, HEALTHCARE_PHARMACEUTICALS_BIOTECH, INDUSTRIAL_ENERGY, INTERNET_SPECIFIC, LIFE_SCIENCES, MANUFACTURING, MEDIA_ENTERTAINMENT_LEISURE, MEDIA_ENTERTAINMENT, MEDICAL_HEALTH, NON_PROFIT_ORGANIZATION, OTHER, PROFESSIONAL_SERVICES, REAL_ESTATE_CONSTRUCTION, RETAIL, RETAIL_WHOLESALE_DISTRIBUTION, SEMICONDUCTOR_ELECTR, SOFTWARE_INTERNET, TELECOMMUNICATIONS, TRANSPORTATION_LOGISTICS, TRAVEL_HOSPITALITY, WHOLESALE_DISTRIBUTION
    #       translation_source_locale: "Locale", # required
    #       localized_contents: [
    #         {
    #           display_name: "UnicodeString", # required
    #           description: "LocalizedContentDescriptionString", # required
    #           website_url: "Url", # required
    #           logo_url: "Url", # required
    #           locale: "Locale", # required
    #         },
    #       ],
    #       headquarters: {
    #         country_code: "CountryCode", # required
    #         subdivision_code: "SubdivisionCode", # required
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.task_id #=> String
    #   resp.task_details.display_name #=> String
    #   resp.task_details.description #=> String
    #   resp.task_details.website_url #=> String
    #   resp.task_details.logo_url #=> String
    #   resp.task_details.primary_solution_type #=> String, one of "SOFTWARE_PRODUCTS", "CONSULTING_SERVICES", "PROFESSIONAL_SERVICES", "MANAGED_SERVICES", "HARDWARE_PRODUCTS", "COMMUNICATION_SERVICES", "VALUE_ADDED_RESALE_AWS_SERVICES", "TRAINING_SERVICES"
    #   resp.task_details.industry_segments #=> Array
    #   resp.task_details.industry_segments[0] #=> String, one of "AGRICULTURE_MINING", "BIOTECHNOLOGY", "BUSINESS_CONSUMER_SERVICES", "BUSINESS_SERV", "COMMUNICATIONS", "COMPUTER_HARDWARE", "COMPUTERS_ELECTRONICS", "COMPUTER_SOFTWARE", "CONSUMER_GOODS", "CONSUMER_RELATED", "EDUCATION", "ENERGY_UTILITIES", "FINANCIAL_SERVICES", "GAMING", "GOVERNMENT", "GOVERNMENT_EDUCATION_PUBLIC_SERVICES", "HEALTHCARE", "HEALTHCARE_PHARMACEUTICALS_BIOTECH", "INDUSTRIAL_ENERGY", "INTERNET_SPECIFIC", "LIFE_SCIENCES", "MANUFACTURING", "MEDIA_ENTERTAINMENT_LEISURE", "MEDIA_ENTERTAINMENT", "MEDICAL_HEALTH", "NON_PROFIT_ORGANIZATION", "OTHER", "PROFESSIONAL_SERVICES", "REAL_ESTATE_CONSTRUCTION", "RETAIL", "RETAIL_WHOLESALE_DISTRIBUTION", "SEMICONDUCTOR_ELECTR", "SOFTWARE_INTERNET", "TELECOMMUNICATIONS", "TRANSPORTATION_LOGISTICS", "TRAVEL_HOSPITALITY", "WHOLESALE_DISTRIBUTION"
    #   resp.task_details.translation_source_locale #=> String
    #   resp.task_details.localized_contents #=> Array
    #   resp.task_details.localized_contents[0].display_name #=> String
    #   resp.task_details.localized_contents[0].description #=> String
    #   resp.task_details.localized_contents[0].website_url #=> String
    #   resp.task_details.localized_contents[0].logo_url #=> String
    #   resp.task_details.localized_contents[0].locale #=> String
    #   resp.task_details.headquarters.country_code #=> String
    #   resp.task_details.headquarters.subdivision_code #=> String
    #   resp.started_at #=> Time
    #   resp.status #=> String, one of "IN_PROGRESS", "CANCELED", "SUCCEEDED", "FAILED"
    #   resp.ended_at #=> Time
    #   resp.error_detail_list #=> Array
    #   resp.error_detail_list[0].locale #=> String
    #   resp.error_detail_list[0].message #=> String
    #   resp.error_detail_list[0].reason #=> String, one of "INVALID_CONTENT", "DUPLICATE_PROFILE", "INVALID_LOGO", "INVALID_LOGO_URL", "INVALID_LOGO_FILE", "INVALID_LOGO_SIZE", "INVALID_WEBSITE_URL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartProfileUpdateTask AWS API Documentation
    #
    # @overload start_profile_update_task(params = {})
    # @param [Hash] params ({})
    def start_profile_update_task(params = {}, options = {})
      req = build_request(:start_profile_update_task, params)
      req.send_request(options)
    end

    # Initiates an asynchronous task to associate your partner
    # qualifications with a primary account. You must be a subsidiary of the
    # primary account with an active subsidiary connection. Use
    # `GetQualificationsAssociationTask` to monitor task progress.
    #
    # @option params [required, String] :catalog
    #   The catalog in which to perform the qualifications association. Valid
    #   values: `AWS`, `Sandbox`.
    #
    # @option params [required, String] :identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Types::QualificationsAssociationPartner] :primary_partner
    #   The primary (acquiring) partner's profile and account identifier to
    #   associate qualifications with. You must provide at least one of
    #   `ProfileId` or `AccountId`. You cannot specify yourself as the primary
    #   partner.
    #
    # @return [Types::StartQualificationsAssociationTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartQualificationsAssociationTaskResponse#catalog #catalog} => String
    #   * {Types::StartQualificationsAssociationTaskResponse#arn #arn} => String
    #   * {Types::StartQualificationsAssociationTaskResponse#id #id} => String
    #   * {Types::StartQualificationsAssociationTaskResponse#task_id #task_id} => String
    #   * {Types::StartQualificationsAssociationTaskResponse#status #status} => String
    #   * {Types::StartQualificationsAssociationTaskResponse#primary_partner #primary_partner} => Types::QualificationsAssociationPartner
    #   * {Types::StartQualificationsAssociationTaskResponse#started_at #started_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_qualifications_association_task({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     client_token: "ClientToken",
    #     primary_partner: { # required
    #       profile_id: "PartnerProfileId",
    #       account_id: "AwsAccountId",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED"
    #   resp.primary_partner.profile_id #=> String
    #   resp.primary_partner.account_id #=> String
    #   resp.started_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartQualificationsAssociationTask AWS API Documentation
    #
    # @overload start_qualifications_association_task(params = {})
    # @param [Hash] params ({})
    def start_qualifications_association_task(params = {}, options = {})
      req = build_request(:start_qualifications_association_task, params)
      req.send_request(options)
    end

    # Initiates an asynchronous task to disassociate your partner
    # qualifications from a primary account. You must currently be
    # associated and cannot disassociate if you are the primary partner. Use
    # `GetQualificationsDisassociationTask` to monitor task progress.
    #
    # @option params [required, String] :catalog
    #   The catalog in which to perform the qualifications disassociation.
    #   Valid values: `AWS`, `Sandbox`.
    #
    # @option params [required, String] :identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [required, Types::QualificationsAssociationPartner] :associated_partner
    #   The primary partner's profile and account identifier that you are
    #   currently associated with and will disassociate from. You must provide
    #   at least one of `ProfileId` or `AccountId`. The specified partner must
    #   match your current primary association.
    #
    # @return [Types::StartQualificationsDisassociationTaskResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartQualificationsDisassociationTaskResponse#catalog #catalog} => String
    #   * {Types::StartQualificationsDisassociationTaskResponse#arn #arn} => String
    #   * {Types::StartQualificationsDisassociationTaskResponse#id #id} => String
    #   * {Types::StartQualificationsDisassociationTaskResponse#task_id #task_id} => String
    #   * {Types::StartQualificationsDisassociationTaskResponse#status #status} => String
    #   * {Types::StartQualificationsDisassociationTaskResponse#associated_partner #associated_partner} => Types::QualificationsAssociationPartner
    #   * {Types::StartQualificationsDisassociationTaskResponse#started_at #started_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_qualifications_disassociation_task({
    #     catalog: "Catalog", # required
    #     identifier: "PartnerIdentifier", # required
    #     client_token: "ClientToken",
    #     associated_partner: { # required
    #       profile_id: "PartnerProfileId",
    #       account_id: "AwsAccountId",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.id #=> String
    #   resp.task_id #=> String
    #   resp.status #=> String, one of "IN_PROGRESS", "SUCCEEDED"
    #   resp.associated_partner.profile_id #=> String
    #   resp.associated_partner.account_id #=> String
    #   resp.started_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartQualificationsDisassociationTask AWS API Documentation
    #
    # @overload start_qualifications_disassociation_task(params = {})
    # @param [Hash] params ({})
    def start_qualifications_disassociation_task(params = {}, options = {})
      req = build_request(:start_qualifications_disassociation_task, params)
      req.send_request(options)
    end

    # Initiates a new verification process for a partner account. This
    # operation begins the verification workflow for either business
    # registration or individual registrant identity verification as
    # required by AWS Partner Central.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. This prevents duplicate verification
    #   processes from being started accidentally.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Types::VerificationDetails] :verification_details
    #   The specific details required for the verification process, including
    #   business information for business verification or personal information
    #   for registrant verification.
    #
    # @return [Types::StartVerificationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartVerificationResponse#verification_type #verification_type} => String
    #   * {Types::StartVerificationResponse#verification_status #verification_status} => String
    #   * {Types::StartVerificationResponse#verification_status_reason #verification_status_reason} => String
    #   * {Types::StartVerificationResponse#verification_response_details #verification_response_details} => Types::VerificationResponseDetails
    #   * {Types::StartVerificationResponse#started_at #started_at} => Time
    #   * {Types::StartVerificationResponse#completed_at #completed_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_verification({
    #     client_token: "ClientToken",
    #     verification_details: {
    #       business_verification_details: {
    #         legal_name: "LegalName", # required
    #         registration_id: "RegistrationId", # required
    #         country_code: "CountryCode", # required
    #         jurisdiction_of_incorporation: "JurisdictionCode",
    #       },
    #       registrant_verification_details: {
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.verification_type #=> String, one of "BUSINESS_VERIFICATION", "REGISTRANT_VERIFICATION"
    #   resp.verification_status #=> String, one of "PENDING_CUSTOMER_ACTION", "IN_PROGRESS", "FAILED", "SUCCEEDED", "REJECTED"
    #   resp.verification_status_reason #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.legal_name #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.registration_id #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.country_code #=> String
    #   resp.verification_response_details.business_verification_response.business_verification_details.jurisdiction_of_incorporation #=> String
    #   resp.verification_response_details.business_verification_response.completion_url #=> String
    #   resp.verification_response_details.business_verification_response.completion_url_expires_at #=> Time
    #   resp.verification_response_details.registrant_verification_response.completion_url #=> String
    #   resp.verification_response_details.registrant_verification_response.completion_url_expires_at #=> Time
    #   resp.started_at #=> Time
    #   resp.completed_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartVerification AWS API Documentation
    #
    # @overload start_verification(params = {})
    # @param [Hash] params ({})
    def start_verification(params = {}, options = {})
      req = build_request(:start_verification, params)
      req.send_request(options)
    end

    # Adds or updates tags for a specified AWS Partner Central Account
    # resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to tag.
    #
    # @option params [required, Array<Types::Tag>] :tags
    #   A list of tags to add or update for the specified resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.tag_resource({
    #     resource_arn: "TaggableResourceArn", # required
    #     tags: [ # required
    #       {
    #         key: "TagKey", # required
    #         value: "TagValue", # required
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes specified tags from an AWS Partner Central Account resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource to remove tags from.
    #
    # @option params [required, Array<String>] :tag_keys
    #   A list of tag keys to remove from the specified resource.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates a business plan and returns the updated plan. Only the fields
    # that you provide change. The plan must be in `DRAFT` or `ACTIVE`
    # status. If you change `EndedAt`, the new end date must be in the same
    # UTC calendar year as the current one.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :name
    #   The new name of the business plan. It must be unique among your
    #   business plans in the catalog.
    #
    # @option params [Time,DateTime,Date,Integer,String] :ended_at
    #   The new end date of the business plan. It must be in the same UTC
    #   calendar year as the current end date.
    #
    # @option params [String] :location
    #   The new location of the business plan. It must be the same as, or
    #   contain, the location of every item in the plan. For example, if an
    #   item's location is `CANADA_SUB_REGION`, the plan's location must be
    #   `CANADA_SUB_REGION`, `NORTH_AMERICA`, or `GLOBAL`.
    #
    # @option params [String] :analysis_document
    #   The new narrative of the business plan, as Markdown text. It replaces
    #   the current narrative.
    #
    # @return [Types::UpdateBusinessPlanResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateBusinessPlanResponse#id #id} => String
    #   * {Types::UpdateBusinessPlanResponse#arn #arn} => String
    #   * {Types::UpdateBusinessPlanResponse#catalog #catalog} => String
    #   * {Types::UpdateBusinessPlanResponse#name #name} => String
    #   * {Types::UpdateBusinessPlanResponse#ended_at #ended_at} => Time
    #   * {Types::UpdateBusinessPlanResponse#location #location} => String
    #   * {Types::UpdateBusinessPlanResponse#analysis_document #analysis_document} => String
    #   * {Types::UpdateBusinessPlanResponse#status #status} => String
    #   * {Types::UpdateBusinessPlanResponse#created_at #created_at} => Time
    #   * {Types::UpdateBusinessPlanResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Rename a business plan and change its location
    #
    #   resp = client.update_business_plan({
    #     catalog: "AWS", 
    #     identifier: "bp-7fkq2mxd4hzna", 
    #     location: "NORTH_AMERICA", 
    #     name: "AnyCompany FY2026 Growth Plan (Revised)", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     analysis_document: "# Partnership Overview\n\n## Executive Summary\n", 
    #     arn: "arn:aws:partnercentral:us-east-1:123456789012:catalog/AWS/business-plan/bp-7fkq2mxd4hzna", 
    #     catalog: "AWS", 
    #     created_at: Time.parse("2026-08-19T16:30:00.000Z"), 
    #     ended_at: Time.parse("2026-12-31T00:00:00.000Z"), 
    #     id: "bp-7fkq2mxd4hzna", 
    #     location: "NORTH_AMERICA", 
    #     name: "AnyCompany FY2026 Growth Plan (Revised)", 
    #     status: "DRAFT", 
    #     updated_at: Time.parse("2026-08-25T18:40:12.418Z"), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_business_plan({
    #     catalog: "Catalog", # required
    #     identifier: "BusinessPlanIdentifier", # required
    #     name: "BusinessPlanName",
    #     ended_at: Time.now,
    #     location: "GLOBAL", # accepts GLOBAL, ASIA_PACIFIC_AND_JAPAN, EUROPE_MIDDLE_EAST_AND_AFRICA, GREATER_CHINA, LATIN_AMERICA, NORTH_AMERICA, AUSTRALIA_AND_NEW_ZEALAND, BRAZIL_SUB_REGION, CANADA_SUB_REGION, CHINA_MAINLAND_AND_HONG_KONG, EUROPE_CENTRAL, EUROPE_NORTH, EUROPE_SOUTH, FRANCE_SUB_REGION, GERMANY_SUB_REGION, INDIA_SUB_REGION, ISRAEL_SUB_REGION, JAPAN_SUB_REGION, KOREA_SUB_REGION, MEXICO_SUB_REGION, MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY, NORTHERN_LATIN_AMERICA, SOUTHEAST_ASIA, SOUTHERN_LATIN_AMERICA, SUB_SAHARAN_AFRICA, TAIWAN_SUB_REGION, UNITED_KINGDOM_AND_IRELAND, UNITED_STATES_SUB_REGION, AD, AE, AF, AG, AI, AL, AM, AO, AQ, AR, AS, AT, AU, AW, AX, AZ, BA, BB, BD, BE, BF, BG, BH, BI, BJ, BL, BM, BN, BO, BQ, BR, BS, BT, BV, BW, BY, BZ, CA, CD, CF, CG, CH, CI, CL, CM, CN, CO, CR, CU, CV, CW, CY, CZ, DE, DJ, DK, DM, DO, DZ, EC, EE, EG, EH, ER, ES, ET, FI, FJ, FK, FM, FO, FR, GA, GB, GD, GE, GF, GG, GH, GI, GL, GM, GN, GP, GQ, GR, GS, GT, GU, GW, GY, HK, HN, HR, HT, HU, ID, IE, IL, IM, IN, IO, IQ, IR, IS, IT, JE, JM, JO, JP, KE, KG, KH, KI, KM, KN, KR, KW, KY, KZ, LA, LB, LC, LI, LK, LR, LS, LT, LU, LV, LY, MA, MC, MD, ME, MF, MG, MH, MK, ML, MM, MN, MO, MP, MQ, MR, MS, MT, MU, MV, MW, MX, MY, MZ, NA, NC, NE, NF, NG, NI, NL, NO, NP, NR, NU, NZ, OM, PA, PE, PF, PG, PH, PK, PL, PM, PN, PR, PS, PT, PW, PY, QA, RE, RO, RS, RU, RW, SA, SB, SC, SD, SE, SG, SH, SI, SK, SL, SM, SN, SO, SR, SS, ST, SV, SX, SY, SZ, TC, TD, TF, TG, TH, TJ, TK, TL, TM, TN, TO, TR, TT, TV, TW, TZ, UA, UG, UM, US, UY, UZ, VA, VC, VE, VG, VI, VN, VU, WF, XK, YE, YT, ZA, ZM, ZW
    #     analysis_document: "AnalysisDocument",
    #   })
    #
    # @example Response structure
    #
    #   resp.id #=> String
    #   resp.arn #=> String
    #   resp.catalog #=> String
    #   resp.name #=> String
    #   resp.ended_at #=> Time
    #   resp.location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.analysis_document #=> String
    #   resp.status #=> String, one of "DRAFT", "ACTIVE", "CANCELED", "COMPLETED", "IN_REVIEW"
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateBusinessPlan AWS API Documentation
    #
    # @overload update_business_plan(params = {})
    # @param [Hash] params ({})
    def update_business_plan(params = {}, options = {})
      req = build_request(:update_business_plan, params)
      req.send_request(options)
    end

    # Updates an item in a business plan and returns the updated item. Only
    # the fields that you provide change. `ContributesToItemIds` and
    # `Keywords` are exceptions: a list that you provide replaces the
    # current list. The plan must be in `DRAFT` or `ACTIVE` status, and you
    # can't change the item's `Type`.
    #
    # You must provide `Name` in every update, even one that changes only
    # the `Status`. To stop working on an item without deleting it, set its
    # `Status` to `DROPPED`.
    #
    # @option params [required, String] :catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #
    # @option params [required, String] :plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #
    # @option params [String] :type
    #   The type of the item. You can create items of type `GOAL`, `KPI`,
    #   `INITIATIVE`, and `ACTIVITY`. `PARTNERSHIP_GOAL` and `STRATEGIC_GOAL`
    #   items come from business plans that AWS migrated to AWS Partner
    #   Central. You can't create items of these types. Required when you
    #   create an item. When you update an item, the value must match the
    #   item's current type.
    #
    # @option params [required, String] :name
    #   The name that you give the item. Required when you create or update an
    #   item of any type. When you update an item, the name that you provide
    #   replaces the current name.
    #
    # @option params [String] :status
    #   The progress status of the item. If you don't provide a status when
    #   you create an item, the status is `NOT_STARTED`. You can use the
    #   following statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #     `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #
    # @option params [String] :owner
    #   The person in your organization who owns the item. If you don't
    #   provide an owner when you create an item, the item has no owner. When
    #   you update an item, the owner doesn't change if you don't provide
    #   one.
    #
    # @option params [String] :location
    #   The location of the item. Locations have four levels: `GLOBAL`, a
    #   geographic region such as `NORTH_AMERICA`, a sub-region such as
    #   `CANADA_SUB_REGION`, and a country, as an ISO 3166-1 alpha-2 code such
    #   as `CA`. Each level contains the levels below it. The item's location
    #   must be the same as, or within, the location of the plan and of the
    #   item's parent initiative. For example, in a plan whose location is
    #   `NORTH_AMERICA`, an item can use `NORTH_AMERICA`, `CANADA_SUB_REGION`,
    #   or `CA`, but not `GLOBAL` or `EUROPE_NORTH`. If you don't provide a
    #   location when you create an item, the item has the plan's location.
    #
    # @option params [String] :stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`. If an activity's stage is `MARKET`, its `Detail` must
    #   follow the `MARKETING_ACTIVITY` entry of the plan's item schema.
    #
    # @option params [Time,DateTime,Date,Integer,String] :due_at
    #   The date and time when the item is due, in ISO 8601 format (UTC).
    #   Applies only to initiatives and activities. After you set a due date,
    #   you can change it but not remove it.
    #
    # @option params [String] :parent_item_id
    #   The ID of the initiative that contains the activity. The initiative
    #   must be in the same plan. Required for activities and not allowed for
    #   other item types.
    #
    # @option params [Array<String>] :contributes_to_item_ids
    #   The IDs of the goals and key performance indicators (KPIs) in the same
    #   plan that the item contributes to. Applies only to initiatives and
    #   activities. You can list up to 10 goals and 10 KPIs.
    #
    #   When you update an item, the list that you provide replaces the
    #   current list, and an empty list removes all contribution links. If you
    #   send two updates to the same item at the same time, the update that
    #   AWS Partner Central processes last takes effect.
    #
    # @option params [Array<String>] :keywords
    #   Keywords for the item, up to 20. When you update an item, the list
    #   that you provide replaces the current list, and an empty list removes
    #   all keywords.
    #
    # @option params [Hash,Array,String,Numeric,Boolean] :detail
    #   The content of the item, as a JSON document that follows the plan's
    #   item schema. Its structure depends on the item's `Type` and, for an
    #   activity, its `Stage`. To get the schema, call
    #   `GetBusinessPlanItemSchema`. Required when you create an item.
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    # @option params [required, String] :plan_item_id
    #   The ID of the item to update.
    #
    # @return [Types::UpdateBusinessPlanItemResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateBusinessPlanItemResponse#plan_id #plan_id} => String
    #   * {Types::UpdateBusinessPlanItemResponse#plan_arn #plan_arn} => String
    #   * {Types::UpdateBusinessPlanItemResponse#plan_item_id #plan_item_id} => String
    #   * {Types::UpdateBusinessPlanItemResponse#catalog #catalog} => String
    #   * {Types::UpdateBusinessPlanItemResponse#type #type} => String
    #   * {Types::UpdateBusinessPlanItemResponse#name #name} => String
    #   * {Types::UpdateBusinessPlanItemResponse#owner #owner} => String
    #   * {Types::UpdateBusinessPlanItemResponse#status #status} => String
    #   * {Types::UpdateBusinessPlanItemResponse#completion_status #completion_status} => String
    #   * {Types::UpdateBusinessPlanItemResponse#stage #stage} => String
    #   * {Types::UpdateBusinessPlanItemResponse#due_at #due_at} => Time
    #   * {Types::UpdateBusinessPlanItemResponse#location #location} => String
    #   * {Types::UpdateBusinessPlanItemResponse#parent_item_id #parent_item_id} => String
    #   * {Types::UpdateBusinessPlanItemResponse#contributes_to_item_ids #contributes_to_item_ids} => Array&lt;String&gt;
    #   * {Types::UpdateBusinessPlanItemResponse#keywords #keywords} => Array&lt;String&gt;
    #   * {Types::UpdateBusinessPlanItemResponse#detail #detail} => Hash,Array,String,Numeric,Boolean
    #   * {Types::UpdateBusinessPlanItemResponse#created_at #created_at} => Time
    #   * {Types::UpdateBusinessPlanItemResponse#updated_at #updated_at} => Time
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_business_plan_item({
    #     catalog: "Catalog", # required
    #     plan_identifier: "BusinessPlanIdentifier", # required
    #     type: "GOAL", # accepts GOAL, KPI, INITIATIVE, ACTIVITY, PARTNERSHIP_GOAL, STRATEGIC_GOAL
    #     name: "BusinessPlanItemName", # required
    #     status: "NOT_STARTED", # accepts NOT_STARTED, ON_TRACK, AT_RISK, DROPPED, COMPLETED, MISSED, NOT_COMPLETE
    #     owner: "BusinessPlanItemOwner",
    #     location: "GLOBAL", # accepts GLOBAL, ASIA_PACIFIC_AND_JAPAN, EUROPE_MIDDLE_EAST_AND_AFRICA, GREATER_CHINA, LATIN_AMERICA, NORTH_AMERICA, AUSTRALIA_AND_NEW_ZEALAND, BRAZIL_SUB_REGION, CANADA_SUB_REGION, CHINA_MAINLAND_AND_HONG_KONG, EUROPE_CENTRAL, EUROPE_NORTH, EUROPE_SOUTH, FRANCE_SUB_REGION, GERMANY_SUB_REGION, INDIA_SUB_REGION, ISRAEL_SUB_REGION, JAPAN_SUB_REGION, KOREA_SUB_REGION, MEXICO_SUB_REGION, MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY, NORTHERN_LATIN_AMERICA, SOUTHEAST_ASIA, SOUTHERN_LATIN_AMERICA, SUB_SAHARAN_AFRICA, TAIWAN_SUB_REGION, UNITED_KINGDOM_AND_IRELAND, UNITED_STATES_SUB_REGION, AD, AE, AF, AG, AI, AL, AM, AO, AQ, AR, AS, AT, AU, AW, AX, AZ, BA, BB, BD, BE, BF, BG, BH, BI, BJ, BL, BM, BN, BO, BQ, BR, BS, BT, BV, BW, BY, BZ, CA, CD, CF, CG, CH, CI, CL, CM, CN, CO, CR, CU, CV, CW, CY, CZ, DE, DJ, DK, DM, DO, DZ, EC, EE, EG, EH, ER, ES, ET, FI, FJ, FK, FM, FO, FR, GA, GB, GD, GE, GF, GG, GH, GI, GL, GM, GN, GP, GQ, GR, GS, GT, GU, GW, GY, HK, HN, HR, HT, HU, ID, IE, IL, IM, IN, IO, IQ, IR, IS, IT, JE, JM, JO, JP, KE, KG, KH, KI, KM, KN, KR, KW, KY, KZ, LA, LB, LC, LI, LK, LR, LS, LT, LU, LV, LY, MA, MC, MD, ME, MF, MG, MH, MK, ML, MM, MN, MO, MP, MQ, MR, MS, MT, MU, MV, MW, MX, MY, MZ, NA, NC, NE, NF, NG, NI, NL, NO, NP, NR, NU, NZ, OM, PA, PE, PF, PG, PH, PK, PL, PM, PN, PR, PS, PT, PW, PY, QA, RE, RO, RS, RU, RW, SA, SB, SC, SD, SE, SG, SH, SI, SK, SL, SM, SN, SO, SR, SS, ST, SV, SX, SY, SZ, TC, TD, TF, TG, TH, TJ, TK, TL, TM, TN, TO, TR, TT, TV, TW, TZ, UA, UG, UM, US, UY, UZ, VA, VC, VE, VG, VI, VN, VU, WF, XK, YE, YT, ZA, ZM, ZW
    #     stage: "BUILD", # accepts BUILD, MARKET, SELL, ONBOARD
    #     due_at: Time.now,
    #     parent_item_id: "BusinessPlanItemId",
    #     contributes_to_item_ids: ["BusinessPlanItemId"],
    #     keywords: ["BusinessPlanItemKeyword"],
    #     detail: {
    #     },
    #     plan_item_id: "BusinessPlanItemId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.plan_id #=> String
    #   resp.plan_arn #=> String
    #   resp.plan_item_id #=> String
    #   resp.catalog #=> String
    #   resp.type #=> String, one of "GOAL", "KPI", "INITIATIVE", "ACTIVITY", "PARTNERSHIP_GOAL", "STRATEGIC_GOAL"
    #   resp.name #=> String
    #   resp.owner #=> String
    #   resp.status #=> String, one of "NOT_STARTED", "ON_TRACK", "AT_RISK", "DROPPED", "COMPLETED", "MISSED", "NOT_COMPLETE"
    #   resp.completion_status #=> String, one of "COMPLETED", "DID_NOT_MEET"
    #   resp.stage #=> String, one of "BUILD", "MARKET", "SELL", "ONBOARD"
    #   resp.due_at #=> Time
    #   resp.location #=> String, one of "GLOBAL", "ASIA_PACIFIC_AND_JAPAN", "EUROPE_MIDDLE_EAST_AND_AFRICA", "GREATER_CHINA", "LATIN_AMERICA", "NORTH_AMERICA", "AUSTRALIA_AND_NEW_ZEALAND", "BRAZIL_SUB_REGION", "CANADA_SUB_REGION", "CHINA_MAINLAND_AND_HONG_KONG", "EUROPE_CENTRAL", "EUROPE_NORTH", "EUROPE_SOUTH", "FRANCE_SUB_REGION", "GERMANY_SUB_REGION", "INDIA_SUB_REGION", "ISRAEL_SUB_REGION", "JAPAN_SUB_REGION", "KOREA_SUB_REGION", "MEXICO_SUB_REGION", "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", "NORTHERN_LATIN_AMERICA", "SOUTHEAST_ASIA", "SOUTHERN_LATIN_AMERICA", "SUB_SAHARAN_AFRICA", "TAIWAN_SUB_REGION", "UNITED_KINGDOM_AND_IRELAND", "UNITED_STATES_SUB_REGION", "AD", "AE", "AF", "AG", "AI", "AL", "AM", "AO", "AQ", "AR", "AS", "AT", "AU", "AW", "AX", "AZ", "BA", "BB", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BQ", "BR", "BS", "BT", "BV", "BW", "BY", "BZ", "CA", "CD", "CF", "CG", "CH", "CI", "CL", "CM", "CN", "CO", "CR", "CU", "CV", "CW", "CY", "CZ", "DE", "DJ", "DK", "DM", "DO", "DZ", "EC", "EE", "EG", "EH", "ER", "ES", "ET", "FI", "FJ", "FK", "FM", "FO", "FR", "GA", "GB", "GD", "GE", "GF", "GG", "GH", "GI", "GL", "GM", "GN", "GP", "GQ", "GR", "GS", "GT", "GU", "GW", "GY", "HK", "HN", "HR", "HT", "HU", "ID", "IE", "IL", "IM", "IN", "IO", "IQ", "IR", "IS", "IT", "JE", "JM", "JO", "JP", "KE", "KG", "KH", "KI", "KM", "KN", "KR", "KW", "KY", "KZ", "LA", "LB", "LC", "LI", "LK", "LR", "LS", "LT", "LU", "LV", "LY", "MA", "MC", "MD", "ME", "MF", "MG", "MH", "MK", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MT", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NL", "NO", "NP", "NR", "NU", "NZ", "OM", "PA", "PE", "PF", "PG", "PH", "PK", "PL", "PM", "PN", "PR", "PS", "PT", "PW", "PY", "QA", "RE", "RO", "RS", "RU", "RW", "SA", "SB", "SC", "SD", "SE", "SG", "SH", "SI", "SK", "SL", "SM", "SN", "SO", "SR", "SS", "ST", "SV", "SX", "SY", "SZ", "TC", "TD", "TF", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TR", "TT", "TV", "TW", "TZ", "UA", "UG", "UM", "US", "UY", "UZ", "VA", "VC", "VE", "VG", "VI", "VN", "VU", "WF", "XK", "YE", "YT", "ZA", "ZM", "ZW"
    #   resp.parent_item_id #=> String
    #   resp.contributes_to_item_ids #=> Array
    #   resp.contributes_to_item_ids[0] #=> String
    #   resp.keywords #=> Array
    #   resp.keywords[0] #=> String
    #   resp.created_at #=> Time
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateBusinessPlanItem AWS API Documentation
    #
    # @overload update_business_plan_item(params = {})
    # @param [Hash] params ({})
    def update_business_plan_item(params = {}, options = {})
      req = build_request(:update_business_plan_item, params)
      req.send_request(options)
    end

    # Updates the connection preferences for a partner account, modifying
    # access settings and exclusions.
    #
    # @option params [required, String] :catalog
    #   The catalog identifier for the partner account.
    #
    # @option params [required, Integer] :revision
    #   The revision number of the connection preferences for optimistic
    #   locking.
    #
    # @option params [required, String] :access_type
    #   The access type setting for connections (e.g., open, restricted,
    #   invitation-only).
    #
    # @option params [Array<String>] :excluded_participant_identifiers
    #   The updated list of participant identifiers to exclude from
    #   connections.
    #
    # @return [Types::UpdateConnectionPreferencesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateConnectionPreferencesResponse#catalog #catalog} => String
    #   * {Types::UpdateConnectionPreferencesResponse#arn #arn} => String
    #   * {Types::UpdateConnectionPreferencesResponse#access_type #access_type} => String
    #   * {Types::UpdateConnectionPreferencesResponse#excluded_participant_ids #excluded_participant_ids} => Array&lt;String&gt;
    #   * {Types::UpdateConnectionPreferencesResponse#updated_at #updated_at} => Time
    #   * {Types::UpdateConnectionPreferencesResponse#revision #revision} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_connection_preferences({
    #     catalog: "Catalog", # required
    #     revision: 1, # required
    #     access_type: "ALLOW_ALL", # required, accepts ALLOW_ALL, DENY_ALL, ALLOW_BY_DEFAULT_DENY_SOME
    #     excluded_participant_identifiers: ["ParticipantIdentifier"],
    #   })
    #
    # @example Response structure
    #
    #   resp.catalog #=> String
    #   resp.arn #=> String
    #   resp.access_type #=> String, one of "ALLOW_ALL", "DENY_ALL", "ALLOW_BY_DEFAULT_DENY_SOME"
    #   resp.excluded_participant_ids #=> Array
    #   resp.excluded_participant_ids[0] #=> String
    #   resp.updated_at #=> Time
    #   resp.revision #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateConnectionPreferences AWS API Documentation
    #
    # @overload update_connection_preferences(params = {})
    # @param [Hash] params ({})
    def update_connection_preferences(params = {}, options = {})
      req = build_request(:update_connection_preferences, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::PartnerCentralAccount')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-partnercentralaccount'
      context[:gem_version] = '1.29.0'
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
