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

module Aws::Billing
  # An API client for Billing.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::Billing::Client.new(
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

    @identifier = :billing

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
    add_plugin(Aws::Billing::Plugins::Endpoints)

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
    #   @option options [Aws::Billing::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::Billing::EndpointParameters`.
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

    # Private Pricing contracts let eligible payer accounts manage private
    # pricing agreements with Amazon Web Services. This operation associates
    # a private pricing contract with the caller's Amazon Web Services
    # account. The caller must be a payer (management) account listed on the
    # contract. This operation is idempotent, so retrying a request that
    # already succeeded is safe.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract to associate with your
    #   account.
    #
    # @option params [required, String] :contract_document_id
    #   The contract ID from the contract document. It can be found in the top
    #   right corner of your contract's pages. This value confirms that you
    #   have access to the contract you are associating.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Invoke AssociateContract
    #
    #   resp = client.associate_contract({
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     contract_document_id: "CC OTH XXXXXXXX XXXX TR", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_contract({
    #     contract_arn: "ArnString", # required
    #     contract_document_id: "ContractDocumentId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/AssociateContract AWS API Documentation
    #
    # @overload associate_contract(params = {})
    # @param [Hash] params ({})
    def associate_contract(params = {}, options = {})
      req = build_request(:associate_contract, params)
      req.send_request(options)
    end

    # Associates one or more source billing views with an existing billing
    # view. This allows creating aggregate billing views that combine data
    # from multiple sources.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the billing view to associate source
    #   views with.
    #
    # @option params [required, Array<String>] :source_views
    #   A list of ARNs of the source billing views to associate. Source views
    #   can be of the following types:
    #
    #   * `PRIMARY` - The billing view that contains all cost management data
    #     associated with an account.
    #
    #   * `CUSTOM` - A billing view that a customer creates from one or more
    #     source views.
    #
    #   * `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #     group.
    #
    #   * `BILLING_TRANSFER` - The billing view for the billing data that a
    #     bill transfer account is financially responsible for.
    #
    #   * `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #     configured for showback or chargeback purposes.
    #
    # @return [Types::AssociateSourceViewsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AssociateSourceViewsResponse#arn #arn} => String
    #
    #
    # @example Example: Invoke AssociateSourceViews
    #
    #   resp = client.associate_source_views({
    #     arn: "arn:aws:billing::123456789012:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #     source_views: [
    #       "arn:aws:billing::123456789012:billingview/primary", 
    #       "arn:aws:billing::123456789012:billingview/custom-d3f9c7e4-8b2f-4a6e-9d3b-2f7c8a1e5f6d", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:billing::123456789012:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.associate_source_views({
    #     arn: "BillingViewArn", # required
    #     source_views: ["BillingViewArn"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/AssociateSourceViews AWS API Documentation
    #
    # @overload associate_source_views(params = {})
    # @param [Hash] params ({})
    def associate_source_views(params = {}, options = {})
      req = build_request(:associate_source_views, params)
      req.send_request(options)
    end

    # Cancels a contractual investment attestation. This operation is
    # idempotent, so retrying is safe. You can cancel an attestation only
    # while it is still pending (its `isCancellable` value is `true`).
    #
    # @option params [required, String] :attestation_id
    #   The identifier of the investment attestation to cancel.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract that contains the
    #   attested investment.
    #
    # @option params [required, String] :reason
    #   The reason for the cancellation. This value can be 1 to 80 characters.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Invoke CancelContractualInvestmentAttestation
    #
    #   resp = client.cancel_contractual_investment_attestation({
    #     attestation_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     reason: "Example cancellation reason", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.cancel_contractual_investment_attestation({
    #     attestation_id: "IdentifierString", # required
    #     contract_arn: "ArnString", # required
    #     reason: "CancellationReason", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/CancelContractualInvestmentAttestation AWS API Documentation
    #
    # @overload cancel_contractual_investment_attestation(params = {})
    # @param [Hash] params ({})
    def cancel_contractual_investment_attestation(params = {}, options = {})
      req = build_request(:cancel_contractual_investment_attestation, params)
      req.send_request(options)
    end

    # Creates a billing view with the specified billing view attributes.
    #
    # @option params [required, String] :name
    #   The name of the billing view.
    #
    # @option params [String] :description
    #   The description of the billing view.
    #
    # @option params [required, Array<String>] :source_views
    #   A list of billing views used as the data source for the custom billing
    #   view. Source views can be of the following types:
    #
    #   * `PRIMARY` - The billing view that contains all cost management data
    #     associated with an account.
    #
    #   * `CUSTOM` - A billing view that a customer creates from one or more
    #     source views.
    #
    #   * `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #     group.
    #
    #   * `BILLING_TRANSFER` - The billing view for the billing data that a
    #     bill transfer account is financially responsible for.
    #
    #   * `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #     configured for showback or chargeback purposes.
    #
    # @option params [Types::Expression] :data_filter_expression
    #   See [Expression][1]. Billing view only supports `LINKED_ACCOUNT`,
    #   `Tags`, and `CostCategories`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_billing_Expression.html
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier you specify to ensure idempotency
    #   of the request. Idempotency ensures that an API request completes no
    #   more than one time. If the original request completes successfully,
    #   any subsequent retries complete successfully without performing any
    #   further actions with an idempotent request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Array<Types::ResourceTag>] :resource_tags
    #   A list of key value map specifying tags associated to the billing view
    #   being created.
    #
    # @return [Types::CreateBillingViewResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateBillingViewResponse#arn #arn} => String
    #   * {Types::CreateBillingViewResponse#created_at #created_at} => Time
    #
    #
    # @example Example: Invoke CreateBillingView
    #
    #   resp = client.create_billing_view({
    #     name: "Example Custom Billing View", 
    #     data_filter_expression: {
    #       dimensions: {
    #         key: "LINKED_ACCOUNT", 
    #         values: [
    #           "000000000000", 
    #         ], 
    #       }, 
    #     }, 
    #     description: "Custom Billing View Example", 
    #     source_views: [
    #       "arn:aws:billing::123456789101:billingview/primary", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #     created_at: Time.parse(1719792001), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_billing_view({
    #     name: "BillingViewName", # required
    #     description: "BillingViewDescription",
    #     source_views: ["BillingViewArn"], # required
    #     data_filter_expression: {
    #       dimensions: {
    #         key: "LINKED_ACCOUNT", # required, accepts LINKED_ACCOUNT
    #         values: ["Value"], # required
    #       },
    #       tags: {
    #         key: "TagKey", # required
    #         values: ["Value"], # required
    #       },
    #       cost_categories: {
    #         key: "CostCategoryName", # required
    #         values: ["Value"], # required
    #       },
    #       time_range: {
    #         begin_date_inclusive: Time.now,
    #         end_date_inclusive: Time.now,
    #       },
    #     },
    #     client_token: "ClientToken",
    #     resource_tags: [
    #       {
    #         key: "ResourceTagKey", # required
    #         value: "ResourceTagValue",
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.created_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/CreateBillingView AWS API Documentation
    #
    # @overload create_billing_view(params = {})
    # @param [Hash] params ({})
    def create_billing_view(params = {}, options = {})
      req = build_request(:create_billing_view, params)
      req.send_request(options)
    end

    # Creates an attestation that claims an investment award for a completed
    # milestone or outcome within a private pricing contract. Supply a
    # `clientToken` to make the request idempotent so a safe retry does not
    # create a duplicate attestation. This operation starts an asynchronous
    # review and returns an `attestationId` while the attestation is
    # pending.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract that contains the
    #   investment being attested.
    #
    # @option params [required, String] :investment_summary_id
    #   The identifier of the investment summary being attested. This is the
    #   parent to the investmentId.
    #
    # @option params [required, String] :investment_id
    #   The identifier of the investment (outcome) being attested.
    #
    # @option params [required, String] :contract_document_id
    #   The contract ID from the contract document, located in the top-right
    #   corner of the private pricing contract pages. This value confirms that
    #   you have access to the contract.
    #
    # @option params [required, Types::ApproverDetails] :approver_details
    #   The details of the executive who authorized the attestation, under the
    #   terms of the private pricing contract. The executive receives a
    #   click-to-accept email to confirm the attestation.
    #
    # @option params [Time,DateTime,Date,Integer,String] :investment_disbursed_at
    #   The date on which the investment is disbursed to the investment
    #   accounts. The disbursement date is subject to review timelines.
    #
    # @option params [required, Types::AttestationDetails] :attestation_details
    #   The details of the attestation, including the value being claimed and
    #   how the resulting investment is distributed across investment
    #   accounts.
    #
    # @option params [Array<Types::AdditionalRecipient>] :additional_recipients
    #   The email addresses to copy as viewers on the executive approval
    #   request.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry a request that completed
    #   successfully using the same client token and parameters, the retry
    #   completes without performing any further actions.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @return [Types::CreateContractualInvestmentAttestationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateContractualInvestmentAttestationResponse#attestation_id #attestation_id} => String
    #
    #
    # @example Example: Invoke CreateContractualInvestmentAttestation with a direct amount
    #
    #   resp = client.create_contractual_investment_attestation({
    #     additional_recipients: [
    #       {
    #         email: "recipient@example.com", 
    #       }, 
    #     ], 
    #     approver_details: {
    #       name: "First-Name Last-Name", 
    #       email: "first-name.last-name@example.com", 
    #       title: "Title", 
    #     }, 
    #     attestation_details: {
    #       attestation_value: {
    #         attestation_amount: {
    #           currency_amount: "1.00", 
    #           currency_code: "USD", 
    #         }, 
    #       }, 
    #       investment_distributions: [
    #         {
    #           account_id: "123456789012", 
    #           investment_amount: {
    #             currency_amount: "1.00", 
    #             currency_code: "USD", 
    #           }, 
    #         }, 
    #       ], 
    #     }, 
    #     client_token: "c0ffee00-1234-4abc-9def-0123456789ab", 
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     contract_document_id: "CC OTH XXXXXXXX XXXX TR", 
    #     investment_disbursed_at: Time.parse(1199923200), 
    #     investment_id: "Investment-Id", 
    #     investment_summary_id: "Example-Investment-Summary-Id", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     attestation_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #   }
    #
    # @example Example: Invoke CreateContractualInvestmentAttestation with a flat rate multiplier
    #
    #   resp = client.create_contractual_investment_attestation({
    #     approver_details: {
    #       name: "First-Name Last-Name", 
    #       email: "first-name.last-name@example.com", 
    #       title: "Title", 
    #     }, 
    #     attestation_details: {
    #       attestation_value: {
    #         attestation_quantities: [
    #           {
    #             attestation_unit: "Example attestation unit", 
    #             attestation_volume: "3", 
    #           }, 
    #         ], 
    #       }, 
    #       investment_distributions: [
    #         {
    #           account_id: "123456789012", 
    #           investment_amount: {
    #             currency_amount: "1500.00", 
    #             currency_code: "USD", 
    #           }, 
    #         }, 
    #       ], 
    #     }, 
    #     client_token: "c0ffee00-1234-4abc-9def-0123456789ac", 
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     contract_document_id: "CC OTH XXXXXXXX XXXX TR", 
    #     investment_disbursed_at: Time.parse(1199923200), 
    #     investment_id: "Investment-Id", 
    #     investment_summary_id: "Example-Investment-Summary-Id", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     attestation_id: "b2c3d4e5-6789-01bc-def0-222233334444", 
    #   }
    #
    # @example Example: Invoke CreateContractualInvestmentAttestation with a percentage multiplier
    #
    #   resp = client.create_contractual_investment_attestation({
    #     approver_details: {
    #       name: "First-Name Last-Name", 
    #       email: "first-name.last-name@example.com", 
    #       title: "Title", 
    #     }, 
    #     attestation_details: {
    #       attestation_value: {
    #         attestation_quantities: [
    #           {
    #             attestation_unit: "Example attestation unit", 
    #             attestation_volume: "1000", 
    #           }, 
    #         ], 
    #       }, 
    #       investment_distributions: [
    #         {
    #           account_id: "123456789012", 
    #           investment_amount: {
    #             currency_amount: "150.00", 
    #             currency_code: "USD", 
    #           }, 
    #         }, 
    #       ], 
    #     }, 
    #     client_token: "c0ffee00-1234-4abc-9def-0123456789ad", 
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     contract_document_id: "CC OTH XXXXXXXX XXXX TR", 
    #     investment_disbursed_at: Time.parse(1199923200), 
    #     investment_id: "Investment-Id", 
    #     investment_summary_id: "Example-Investment-Summary-Id", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     attestation_id: "c3d4e5f6-7890-12cd-ef01-333344445555", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_contractual_investment_attestation({
    #     contract_arn: "ArnString", # required
    #     investment_summary_id: "IdentifierString", # required
    #     investment_id: "IdentifierString", # required
    #     contract_document_id: "ContractDocumentId", # required
    #     approver_details: { # required
    #       name: "SensitiveString", # required
    #       title: "SensitiveString", # required
    #       email: "SensitiveEmail", # required
    #     },
    #     investment_disbursed_at: Time.now,
    #     attestation_details: { # required
    #       attestation_value: { # required
    #         attestation_amount: {
    #           currency_code: "CurrencyCode", # required
    #           currency_amount: "CurrencyAmount", # required
    #         },
    #         attestation_quantities: [
    #           {
    #             attestation_volume: "AttestationQuantityAttestationVolumeString", # required
    #             attestation_unit: "AttestationQuantityAttestationUnitString", # required
    #           },
    #         ],
    #       },
    #       investment_distributions: [
    #         {
    #           account_id: "AccountId", # required
    #           investment_amount: { # required
    #             currency_code: "CurrencyCode", # required
    #             currency_amount: "CurrencyAmount", # required
    #           },
    #         },
    #       ],
    #     },
    #     additional_recipients: [
    #       {
    #         email: "SensitiveEmail", # required
    #       },
    #     ],
    #     client_token: "AttestationClientToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.attestation_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/CreateContractualInvestmentAttestation AWS API Documentation
    #
    # @overload create_contractual_investment_attestation(params = {})
    # @param [Hash] params ({})
    def create_contractual_investment_attestation(params = {}, options = {})
      req = build_request(:create_contractual_investment_attestation, params)
      req.send_request(options)
    end

    # Deletes the specified billing view.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) that can be used to uniquely identify
    #   the billing view.
    #
    # @option params [Boolean] :force
    #   If set to true, forces deletion of the billing view even if it has
    #   derived resources (e.g. other billing views or budgets). Use with
    #   caution as this may break dependent resources.
    #
    # @return [Types::DeleteBillingViewResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteBillingViewResponse#arn #arn} => String
    #
    #
    # @example Example: Invoke DeleteBillingView
    #
    #   resp = client.delete_billing_view({
    #     arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_billing_view({
    #     arn: "BillingViewArn", # required
    #     force: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/DeleteBillingView AWS API Documentation
    #
    # @overload delete_billing_view(params = {})
    # @param [Hash] params ({})
    def delete_billing_view(params = {}, options = {})
      req = build_request(:delete_billing_view, params)
      req.send_request(options)
    end

    # Removes the association between a private pricing contract and your
    # Amazon Web Services account. The account must have been associated
    # with the contract previously. This operation is idempotent, so
    # retrying is safe.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract to disassociate from
    #   your account.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Invoke DisassociateContract
    #
    #   resp = client.disassociate_contract({
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_contract({
    #     contract_arn: "ArnString", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/DisassociateContract AWS API Documentation
    #
    # @overload disassociate_contract(params = {})
    # @param [Hash] params ({})
    def disassociate_contract(params = {}, options = {})
      req = build_request(:disassociate_contract, params)
      req.send_request(options)
    end

    # Removes the association between one or more source billing views and
    # an existing billing view. This allows modifying the composition of
    # aggregate billing views.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) of the billing view to disassociate
    #   source views from.
    #
    # @option params [required, Array<String>] :source_views
    #   A list of ARNs of the source billing views to disassociate.
    #
    # @return [Types::DisassociateSourceViewsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DisassociateSourceViewsResponse#arn #arn} => String
    #
    #
    # @example Example: Invoke DisassociateSourceViews
    #
    #   resp = client.disassociate_source_views({
    #     arn: "arn:aws:billing::123456789012:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #     source_views: [
    #       "arn:aws:billing::123456789012:billingview/primary", 
    #       "arn:aws:billing::123456789012:billingview/custom-d3f9c7e4-8b2f-4a6e-9d3b-2f7c8a1e5f6d", 
    #     ], 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:billing::123456789012:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_source_views({
    #     arn: "BillingViewArn", # required
    #     source_views: ["BillingViewArn"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/DisassociateSourceViews AWS API Documentation
    #
    # @overload disassociate_source_views(params = {})
    # @param [Hash] params ({})
    def disassociate_source_views(params = {}, options = {})
      req = build_request(:disassociate_source_views, params)
      req.send_request(options)
    end

    # Retrieves billing preferences for the specified feature. Each feature
    # controls a distinct billing capability: which accounts can share
    # Reserved Instances or credits, whether billing alerts are enabled, the
    # historical record of sharing changes, per-credit options, and which
    # accounts an individual Reserved Instance or Savings Plan is shared
    # with.
    #
    # @option params [String] :next_token
    #   Pagination token from a previous response. Pass the value returned in
    #   `nextToken` to retrieve the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return per page. Range: 1 to 50.
    #   Default: 50.
    #
    # @option params [required, Array<String>] :features
    #   The feature to retrieve. Specify exactly one value. Valid values:
    #   `BILLING_ALERTS`, `RI_SHARING`, `RI_SHARING_HISTORY`,
    #   `CREDIT_SHARING`, `CREDIT_SHARING_HISTORY`, `CREDIT_LEVEL_SHARING`,
    #   `CREDIT_PREFERENCE_OPTIONS`, `BENEFIT_LEVEL_SHARING`.
    #
    # @option params [Array<Types::BillingFeatureFilter>] :filters
    #   Filters to narrow results. Specify exactly one filter when supplied.
    #   The supported filter name is `PREFERENCE_KEY`, which accepts 1 to 10
    #   values to match preference keys.
    #
    #   For `BENEFIT_LEVEL_SHARING`, this filter is required. Specify exactly
    #   one value that identifies the Reserved Instance (RI) or Savings Plan
    #   (SP), in the form `benefit/{ri|sp}/{benefitId}`.
    #
    # @return [Types::GetBillingPreferencesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBillingPreferencesResponse#billing_preferences #billing_preferences} => Array&lt;Types::BillingPreferenceSummary&gt;
    #   * {Types::GetBillingPreferencesResponse#next_token #next_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_billing_preferences({
    #     next_token: "PageToken",
    #     max_results: 1,
    #     features: ["RI_SHARING"], # required, accepts RI_SHARING, RI_SHARING_HISTORY, CREDIT_SHARING, CREDIT_SHARING_HISTORY, CREDIT_LEVEL_SHARING, BILLING_ALERTS, CREDIT_PREFERENCE_OPTIONS, BENEFIT_LEVEL_SHARING
    #     filters: [
    #       {
    #         name: "PREFERENCE_KEY", # accepts PREFERENCE_KEY
    #         value: ["BillingFeatureFilterValue"],
    #       },
    #     ],
    #   })
    #
    # @example Response structure
    #
    #   resp.billing_preferences #=> Array
    #   resp.billing_preferences[0].feature #=> String, one of "RI_SHARING", "RI_SHARING_HISTORY", "CREDIT_SHARING", "CREDIT_SHARING_HISTORY", "CREDIT_LEVEL_SHARING", "BILLING_ALERTS", "CREDIT_PREFERENCE_OPTIONS", "BENEFIT_LEVEL_SHARING"
    #   resp.billing_preferences[0].key #=> String
    #   resp.billing_preferences[0].value #=> String, one of "ENABLED", "DISABLED"
    #   resp.billing_preferences[0].account_name #=> String
    #   resp.billing_preferences[0].account_id #=> String
    #   resp.billing_preferences[0].billing_period.year #=> Integer
    #   resp.billing_preferences[0].billing_period.month #=> Integer
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetBillingPreferences AWS API Documentation
    #
    # @overload get_billing_preferences(params = {})
    # @param [Hash] params ({})
    def get_billing_preferences(params = {}, options = {})
      req = build_request(:get_billing_preferences, params)
      req.send_request(options)
    end

    # Returns the metadata associated to the specified billing view ARN.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) that can be used to uniquely identify
    #   the billing view.
    #
    # @return [Types::GetBillingViewResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetBillingViewResponse#billing_view #billing_view} => Types::BillingViewElement
    #
    #
    # @example Example: Invoke GetBillingView
    #
    #   resp = client.get_billing_view({
    #     arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     billing_view: {
    #       name: "Example Custom Billing View", 
    #       arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #       billing_view_type: "CUSTOM", 
    #       data_filter_expression: {
    #         dimensions: {
    #           key: "LINKED_ACCOUNT", 
    #           values: [
    #             "000000000000", 
    #           ], 
    #         }, 
    #       }, 
    #       description: "Custom Billing View Example -- updated description", 
    #       owner_account_id: "123456789101", 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_billing_view({
    #     arn: "BillingViewArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.billing_view.arn #=> String
    #   resp.billing_view.name #=> String
    #   resp.billing_view.description #=> String
    #   resp.billing_view.billing_view_type #=> String, one of "PRIMARY", "BILLING_GROUP", "CUSTOM", "BILLING_TRANSFER", "BILLING_TRANSFER_SHOWBACK"
    #   resp.billing_view.owner_account_id #=> String
    #   resp.billing_view.source_account_id #=> String
    #   resp.billing_view.data_filter_expression.dimensions.key #=> String, one of "LINKED_ACCOUNT"
    #   resp.billing_view.data_filter_expression.dimensions.values #=> Array
    #   resp.billing_view.data_filter_expression.dimensions.values[0] #=> String
    #   resp.billing_view.data_filter_expression.tags.key #=> String
    #   resp.billing_view.data_filter_expression.tags.values #=> Array
    #   resp.billing_view.data_filter_expression.tags.values[0] #=> String
    #   resp.billing_view.data_filter_expression.cost_categories.key #=> String
    #   resp.billing_view.data_filter_expression.cost_categories.values #=> Array
    #   resp.billing_view.data_filter_expression.cost_categories.values[0] #=> String
    #   resp.billing_view.data_filter_expression.time_range.begin_date_inclusive #=> Time
    #   resp.billing_view.data_filter_expression.time_range.end_date_inclusive #=> Time
    #   resp.billing_view.created_at #=> Time
    #   resp.billing_view.updated_at #=> Time
    #   resp.billing_view.derived_view_count #=> Integer
    #   resp.billing_view.source_view_count #=> Integer
    #   resp.billing_view.view_definition_last_updated_at #=> Time
    #   resp.billing_view.health_status.status_code #=> String, one of "HEALTHY", "UNHEALTHY", "CREATING", "UPDATING"
    #   resp.billing_view.health_status.status_reasons #=> Array
    #   resp.billing_view.health_status.status_reasons[0] #=> String, one of "SOURCE_VIEW_UNHEALTHY", "SOURCE_VIEW_UPDATING", "SOURCE_VIEW_ACCESS_DENIED", "SOURCE_VIEW_NOT_FOUND", "CYCLIC_DEPENDENCY", "SOURCE_VIEW_DEPTH_EXCEEDED", "AGGREGATE_SOURCE", "VIEW_OWNER_NOT_MANAGEMENT_ACCOUNT"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetBillingView AWS API Documentation
    #
    # @overload get_billing_view(params = {})
    # @param [Hash] params ({})
    def get_billing_view(params = {}, options = {})
      req = build_request(:get_billing_view, params)
      req.send_request(options)
    end

    # Returns information about a specific private pricing contract,
    # including its term (duration), eligible payer accounts, investment
    # accounts, and legal entities. This operation is read-only.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract to retrieve information
    #   about.
    #
    # @return [Types::GetContractInformationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetContractInformationResponse#contract #contract} => Types::ContractDetails
    #
    #
    # @example Example: Invoke GetContractInformation
    #
    #   resp = client.get_contract_information({
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     contract: {
    #       private_pricing_addendum: {
    #         contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #         contract_term: {
    #           end_date_inclusive: Time.parse(1222222222), 
    #           start_date_inclusive: Time.parse(1111111111), 
    #         }, 
    #         eligible_payer_accounts: [
    #           "123456789012", 
    #           "210987654321", 
    #         ], 
    #         investment_accounts: [
    #           "123456789012", 
    #         ], 
    #         legal_entities: [
    #           {
    #             legal_entity_name: "Example Legal Entity Name", 
    #           }, 
    #         ], 
    #       }, 
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_contract_information({
    #     contract_arn: "ArnString", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.contract.private_pricing_addendum.contract_arn #=> String
    #   resp.contract.private_pricing_addendum.contract_term.start_date_inclusive #=> Time
    #   resp.contract.private_pricing_addendum.contract_term.end_date_inclusive #=> Time
    #   resp.contract.private_pricing_addendum.eligible_payer_accounts #=> Array
    #   resp.contract.private_pricing_addendum.eligible_payer_accounts[0] #=> String
    #   resp.contract.private_pricing_addendum.investment_accounts #=> Array
    #   resp.contract.private_pricing_addendum.investment_accounts[0] #=> String
    #   resp.contract.private_pricing_addendum.legal_entities #=> Array
    #   resp.contract.private_pricing_addendum.legal_entities[0].legal_entity_name #=> String
    #   resp.contract.private_pricing_addendum.contract_restrictions #=> Array
    #   resp.contract.private_pricing_addendum.contract_restrictions[0] #=> String, one of "ATTESTATION_SELF_SERVICE_BLOCKED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetContractInformation AWS API Documentation
    #
    # @overload get_contract_information(params = {})
    # @param [Hash] params ({})
    def get_contract_information(params = {}, options = {})
      req = build_request(:get_contract_information, params)
      req.send_request(options)
    end

    # Returns the per-billing-month allocation history for credits applied
    # to an Amazon Web Services account's bills. Traverses the consolidated
    # billing family to capture cross-account credit applications. Supports
    # pagination and optional filtering to a single credit.
    #
    # @option params [required, String] :account_id
    #   The Amazon Web Services account ID whose allocation history to
    #   retrieve. Must be a 12-digit numeric string.
    #
    # @option params [Integer] :credit_id
    #   Filters the result to a single credit. When omitted, returns
    #   allocation entries for all credits.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :start_date
    #   The inclusive start date of the range, in Unix epoch seconds. This
    #   value must be earlier than `endDate`. You get credit allocations for
    #   bills whose billing period starts on or after `startDate` and before
    #   `endDate`. If `startDate` is in the middle of a billing period, that
    #   period isn't included. The range can't exceed 24 calendar months.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :end_date
    #   The exclusive end date of the range, in Unix epoch seconds. To get one
    #   billing month, set `startDate` to the first day of that month. Then
    #   set `endDate` to the first day of the next month. Use 00:00 UTC for
    #   both.
    #
    # @option params [String] :next_token
    #   Pagination token from a previous response. Pass the value returned in
    #   `nextToken` to retrieve the next page of results.
    #
    # @option params [Integer] :max_results
    #   The maximum number of records to return per page. Range: 1 to 1000.
    #   Default: 100.
    #
    # @return [Types::GetCreditAllocationHistoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCreditAllocationHistoryResponse#credit_allocation_history_list #credit_allocation_history_list} => Array&lt;Types::CreditAllocationHistoryEntry&gt;
    #   * {Types::GetCreditAllocationHistoryResponse#partial_results #partial_results} => Boolean
    #   * {Types::GetCreditAllocationHistoryResponse#failed_months #failed_months} => Array&lt;String&gt;
    #   * {Types::GetCreditAllocationHistoryResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_credit_allocation_history({
    #     account_id: "AccountId", # required
    #     credit_id: 1,
    #     start_date: Time.now, # required
    #     end_date: Time.now, # required
    #     next_token: "PageToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.credit_allocation_history_list #=> Array
    #   resp.credit_allocation_history_list[0].credit_id #=> String
    #   resp.credit_allocation_history_list[0].credit_amount.currency_code #=> String
    #   resp.credit_allocation_history_list[0].credit_amount.currency_amount #=> String
    #   resp.credit_allocation_history_list[0].description #=> String
    #   resp.credit_allocation_history_list[0].account_id #=> String
    #   resp.credit_allocation_history_list[0].applied_service_name #=> String
    #   resp.credit_allocation_history_list[0].billing_month #=> String
    #   resp.credit_allocation_history_list[0].is_estimated_bill #=> Boolean
    #   resp.partial_results #=> Boolean
    #   resp.failed_months #=> Array
    #   resp.failed_months[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetCreditAllocationHistory AWS API Documentation
    #
    # @overload get_credit_allocation_history(params = {})
    # @param [Hash] params ({})
    def get_credit_allocation_history(params = {}, options = {})
      req = build_request(:get_credit_allocation_history, params)
      req.send_request(options)
    end

    # Returns the list of Amazon Web Services account credits for the
    # specified account. Each credit includes its identifier, type, monetary
    # amounts, applicable products, expiration, sharing configuration, and
    # current enabled status.
    #
    # When the caller is the management account of a consolidated billing
    # family and `payerAccountFlag` is `true`, the response aggregates
    # credits across the entire family. Otherwise, the response includes
    # only credits owned by the account specified in `accountId`.
    #
    # @option params [required, String] :account_id
    #   The Amazon Web Services account ID. Must be a 12-digit numeric string.
    #
    # @option params [required, Time,DateTime,Date,Integer,String] :start_date
    #   The start date for the credit period as Unix epoch seconds. Must be a
    #   past date that is not more than one year before the current date.
    #
    # @option params [Time,DateTime,Date,Integer,String] :end_date
    #   The end date for the credit period as Unix epoch seconds. Must not be
    #   a future date and must be on or after `startDate`. Defaults to the
    #   current date when omitted.
    #
    # @option params [Boolean] :payer_account_flag
    #   When `true` and the caller is the management account, the response
    #   aggregates credits across the entire consolidated billing family. When
    #   `false` or omitted, returns only credits for the specified
    #   `accountId`.
    #
    # @return [Types::GetCreditsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetCreditsResponse#credits #credits} => Array&lt;Types::CreditData&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_credits({
    #     account_id: "String", # required
    #     start_date: Time.now, # required
    #     end_date: Time.now,
    #     payer_account_flag: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.credits #=> Array
    #   resp.credits[0].credit_id #=> String
    #   resp.credits[0].account_id #=> String
    #   resp.credits[0].credit_type #=> String
    #   resp.credits[0].initial_amount.currency_code #=> String
    #   resp.credits[0].initial_amount.currency_amount #=> String
    #   resp.credits[0].remaining_amount.currency_code #=> String
    #   resp.credits[0].remaining_amount.currency_amount #=> String
    #   resp.credits[0].estimated_amount.currency_code #=> String
    #   resp.credits[0].estimated_amount.currency_amount #=> String
    #   resp.credits[0].applicable_product_names #=> Array
    #   resp.credits[0].applicable_product_names[0] #=> String
    #   resp.credits[0].description #=> String
    #   resp.credits[0].start_date #=> Time
    #   resp.credits[0].end_date #=> Time
    #   resp.credits[0].exhaust_date #=> Time
    #   resp.credits[0].application_type #=> String, one of "BEFORE_CROSS_SERVICE_DISCOUNTS", "AFTER_DISCOUNTS"
    #   resp.credits[0].shareable_accounts #=> Array
    #   resp.credits[0].shareable_accounts[0] #=> String
    #   resp.credits[0].account_has_credit_sharing_enabled #=> Boolean
    #   resp.credits[0].credit_console_visibility #=> String
    #   resp.credits[0].credit_sharing_type #=> String, one of "DEFAULT", "DISABLED", "CUSTOM", "COST_CATEGORY_RULE"
    #   resp.credits[0].cost_category_arn #=> String
    #   resp.credits[0].rule_name #=> String
    #   resp.credits[0].credit_status #=> String, one of "ENABLED", "DISABLED"
    #   resp.credits[0].purchase_type_applications #=> Array
    #   resp.credits[0].purchase_type_applications[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetCredits AWS API Documentation
    #
    # @overload get_credits(params = {})
    # @param [Hash] params ({})
    def get_credits(params = {}, options = {})
      req = build_request(:get_credits, params)
      req.send_request(options)
    end

    # Returns a summary of Enterprise Support data aggregated across all
    # accounts in the Enterprise Support profile.
    #
    # @option params [required, String] :billing_month
    #   The billing month in YYYY-MM format. This must be a month in the past.
    #
    # @return [Types::GetEnterpriseSupportChargeSummaryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#payer_account_id #payer_account_id} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#billing_month #billing_month} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#billing_period_start_date #billing_period_start_date} => Time
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#billing_period_end_date #billing_period_end_date} => Time
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#is_estimated #is_estimated} => Boolean
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#bill_date #bill_date} => Time
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#support_charge #support_charge} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#total_support_charge #total_support_charge} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#support_discount #support_discount} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#total_support_eligible_spend #total_support_eligible_spend} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#total_support_eligible_usage_spend #total_support_eligible_usage_spend} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#total_support_eligible_reserved_instance_spend #total_support_eligible_reserved_instance_spend} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#total_support_eligible_savings_plan_spend #total_support_eligible_savings_plan_spend} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#support_charge_percentage #support_charge_percentage} => String
    #   * {Types::GetEnterpriseSupportChargeSummaryResponse#support_effective_pricing_plan #support_effective_pricing_plan} => Types::PricingPlan
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_enterprise_support_charge_summary({
    #     billing_month: "EnterpriseSupportBillingMonth", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.payer_account_id #=> String
    #   resp.billing_month #=> String
    #   resp.billing_period_start_date #=> Time
    #   resp.billing_period_end_date #=> Time
    #   resp.is_estimated #=> Boolean
    #   resp.bill_date #=> Time
    #   resp.support_charge #=> String
    #   resp.total_support_charge #=> String
    #   resp.support_discount #=> String
    #   resp.total_support_eligible_spend #=> String
    #   resp.total_support_eligible_usage_spend #=> String
    #   resp.total_support_eligible_reserved_instance_spend #=> String
    #   resp.total_support_eligible_savings_plan_spend #=> String
    #   resp.support_charge_percentage #=> String
    #   resp.support_effective_pricing_plan.pricing_plan_id #=> String
    #   resp.support_effective_pricing_plan.name #=> String
    #   resp.support_effective_pricing_plan.description #=> String
    #   resp.support_effective_pricing_plan.start_date #=> Time
    #   resp.support_effective_pricing_plan.end_date #=> Time
    #   resp.support_effective_pricing_plan.plan_discount_percent #=> String
    #   resp.support_effective_pricing_plan.discount_applies_to_minimum_charge #=> Boolean
    #   resp.support_effective_pricing_plan.minimum_charge #=> String
    #   resp.support_effective_pricing_plan.tiered #=> String
    #   resp.support_effective_pricing_plan.tiers #=> Array
    #   resp.support_effective_pricing_plan.tiers[0].tier_minimum #=> String
    #   resp.support_effective_pricing_plan.tiers[0].tier_maximum #=> String
    #   resp.support_effective_pricing_plan.tiers[0].base_charge #=> String
    #   resp.support_effective_pricing_plan.tiers[0].additional_percentage_of_aggregate_charges #=> String
    #   resp.support_effective_pricing_plan.tiers[0].aggregate_charges_adjustment #=> String
    #   resp.support_effective_pricing_plan.tiers[0].incremental #=> Boolean
    #   resp.support_effective_pricing_plan.tiers[0].increment #=> String
    #   resp.support_effective_pricing_plan.tiers[0].increment_charge #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetEnterpriseSupportChargeSummary AWS API Documentation
    #
    # @overload get_enterprise_support_charge_summary(params = {})
    # @param [Hash] params ({})
    def get_enterprise_support_charge_summary(params = {}, options = {})
      req = build_request(:get_enterprise_support_charge_summary, params)
      req.send_request(options)
    end

    # Returns Enterprise Support contract details.
    #
    # @option params [required, String] :billing_month
    #   The billing month in YYYY-MM format. This must be a month in the past.
    #
    # @return [Types::GetEnterpriseSupportContractDetailsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#is_contract_active #is_contract_active} => Boolean
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#support_allocation_method #support_allocation_method} => String
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#support_reserved_instance_amortization_start_date #support_reserved_instance_amortization_start_date} => Time
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#support_reserved_instance_treatment_method #support_reserved_instance_treatment_method} => String
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#support_savings_plans_amortization_start_date #support_savings_plans_amortization_start_date} => Time
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#support_savings_plans_treatment_method #support_savings_plans_treatment_method} => String
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#support_prorate_start_date #support_prorate_start_date} => Time
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#contract_payer_account_ids #contract_payer_account_ids} => Array&lt;Types::ContractAccount&gt;
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#charged_payer_account_ids #charged_payer_account_ids} => Array&lt;Types::ChargeAccount&gt;
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#additional_support_charge #additional_support_charge} => Array&lt;Types::AdditionalCharge&gt;
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#additional_support_eligible_usage_spend #additional_support_eligible_usage_spend} => Array&lt;Types::AdditionalCharge&gt;
    #   * {Types::GetEnterpriseSupportContractDetailsResponse#pricing_plans #pricing_plans} => Array&lt;Types::PricingPlan&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_enterprise_support_contract_details({
    #     billing_month: "EnterpriseSupportBillingMonth", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.is_contract_active #=> Boolean
    #   resp.support_allocation_method #=> String
    #   resp.support_reserved_instance_amortization_start_date #=> Time
    #   resp.support_reserved_instance_treatment_method #=> String
    #   resp.support_savings_plans_amortization_start_date #=> Time
    #   resp.support_savings_plans_treatment_method #=> String
    #   resp.support_prorate_start_date #=> Time
    #   resp.contract_payer_account_ids #=> Array
    #   resp.contract_payer_account_ids[0].account_id #=> String
    #   resp.contract_payer_account_ids[0].is_gdn #=> Boolean
    #   resp.charged_payer_account_ids #=> Array
    #   resp.charged_payer_account_ids[0].account_id #=> String
    #   resp.charged_payer_account_ids[0].charge_percentage #=> String
    #   resp.additional_support_charge #=> Array
    #   resp.additional_support_charge[0].description #=> String
    #   resp.additional_support_charge[0].amount #=> String
    #   resp.additional_support_charge[0].charge_type #=> String
    #   resp.additional_support_eligible_usage_spend #=> Array
    #   resp.additional_support_eligible_usage_spend[0].description #=> String
    #   resp.additional_support_eligible_usage_spend[0].amount #=> String
    #   resp.additional_support_eligible_usage_spend[0].charge_type #=> String
    #   resp.pricing_plans #=> Array
    #   resp.pricing_plans[0].pricing_plan_id #=> String
    #   resp.pricing_plans[0].name #=> String
    #   resp.pricing_plans[0].description #=> String
    #   resp.pricing_plans[0].start_date #=> Time
    #   resp.pricing_plans[0].end_date #=> Time
    #   resp.pricing_plans[0].plan_discount_percent #=> String
    #   resp.pricing_plans[0].discount_applies_to_minimum_charge #=> Boolean
    #   resp.pricing_plans[0].minimum_charge #=> String
    #   resp.pricing_plans[0].tiered #=> String
    #   resp.pricing_plans[0].tiers #=> Array
    #   resp.pricing_plans[0].tiers[0].tier_minimum #=> String
    #   resp.pricing_plans[0].tiers[0].tier_maximum #=> String
    #   resp.pricing_plans[0].tiers[0].base_charge #=> String
    #   resp.pricing_plans[0].tiers[0].additional_percentage_of_aggregate_charges #=> String
    #   resp.pricing_plans[0].tiers[0].aggregate_charges_adjustment #=> String
    #   resp.pricing_plans[0].tiers[0].incremental #=> Boolean
    #   resp.pricing_plans[0].tiers[0].increment #=> String
    #   resp.pricing_plans[0].tiers[0].increment_charge #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetEnterpriseSupportContractDetails AWS API Documentation
    #
    # @overload get_enterprise_support_contract_details(params = {})
    # @param [Hash] params ({})
    def get_enterprise_support_contract_details(params = {}, options = {})
      req = build_request(:get_enterprise_support_contract_details, params)
      req.send_request(options)
    end

    # Returns the resource-based policy document attached to the resource in
    # `JSON` format.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the billing view resource to which
    #   the policy is attached to.
    #
    # @return [Types::GetResourcePolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetResourcePolicyResponse#resource_arn #resource_arn} => String
    #   * {Types::GetResourcePolicyResponse#policy #policy} => String
    #
    #
    # @example Example: Invoke GetResourcePolicy
    #
    #   resp = client.get_resource_policy({
    #     resource_arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     policy: "{\"Version\":\"2012-10-17\",\"Id\":\"46f47cb2-a11d-43f3-983d-470b5708a899\",\"Statement\":[{\"Sid\":\"ExampleStatement1\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::000000000000:root\"},\"Action\":[\"ce:GetDimensionValues\",\"ce:GetCostAndUsageWithResources\",\"ce:GetCostAndUsage\",\"ce:GetCostForecast\",\"ce:GetTags\",\"ce:GetUsageForecast\",\"ce:GetCostCategories\",\"billing:GetBillingView\"],\"Resource\":\"arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899\"}]}", 
    #     resource_arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_resource_policy({
    #     resource_arn: "ResourceArn", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_arn #=> String
    #   resp.policy #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/GetResourcePolicy AWS API Documentation
    #
    # @overload get_resource_policy(params = {})
    # @param [Hash] params ({})
    def get_resource_policy(params = {}, options = {})
      req = build_request(:get_resource_policy, params)
      req.send_request(options)
    end

    # Lists the segments of a billing view over a given time period. Each
    # segment identifies the billing domain (`PRO_FORMA` or `BILLABLE`) and
    # the account relationships that apply during its time range.
    #
    # If you don't provide an `arn`, the response includes segments for the
    # caller's `PRIMARY` billing view.
    #
    # If a mid-period change occurs, the response includes multiple
    # segments, each with its own time range. The response omits hidden
    # segments, so the segments it returns might not cover the entire
    # requested time period.
    #
    # @option params [Types::BillingViewSegmentTimeRange] :time_range
    #   The billing period to query. If you don't provide a time range, the
    #   current billing period, which is the calendar month in UTC, is used.
    #
    # @option params [String] :arn
    #   The Amazon Resource Name (ARN) of the billing view to query. If you
    #   don't provide an ARN, the request uses your `PRIMARY` billing view.
    #   The billing view must be one of the following valid types:
    #
    #   * `PRIMARY` - The billing view that contains all cost management data
    #     associated with an account.
    #
    #   * `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #     group.
    #
    #   * `BILLING_TRANSFER` - The billing view for the billing data that a
    #     bill transfer account is financially responsible for.
    #
    #   * `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #     configured for showback or chargeback purposes.
    #
    #   `CUSTOM` billing views aren't supported.
    #
    #   In a billing transfer, the bill transfer account pays the bill of
    #   another organization, the bill source. The bill transfer account reads
    #   the bill source's segments from its own `BILLING_TRANSFER` and
    #   `BILLING_TRANSFER_SHOWBACK` views. It can't read the bill source's
    #   `PRIMARY` view.
    #
    # @option params [Integer] :max_results
    #   The number of entries a paginated response contains. Valid values
    #   range from 1 to 100. The default is 100.
    #
    # @option params [String] :next_token
    #   The pagination token that is used on subsequent calls to list billing
    #   view segments.
    #
    # @return [Types::ListBillingViewSegmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBillingViewSegmentsResponse#items #items} => Array&lt;Types::BillingViewSegmentsListElement&gt;
    #   * {Types::ListBillingViewSegmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Invoke ListBillingViewSegments
    #
    #   resp = client.list_billing_view_segments({
    #     time_range: {
    #       begin_date_inclusive: Time.parse(1719792000), 
    #       end_date_exclusive: Time.parse(1722470400), 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         billing_group_primary_account_id: "333333333333", 
    #         billing_transfer_account_id: "111111111111", 
    #         domain: "BILLABLE", 
    #         management_account_id: "222222222222", 
    #         time_range: {
    #           begin_date_inclusive: Time.parse(1719792000), 
    #           end_date_exclusive: Time.parse(1722470400), 
    #         }, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Example: Error example for ListBillingViewSegments
    #
    #   resp = client.list_billing_view_segments({
    #     time_range: {
    #       begin_date_inclusive: Time.parse(1722470400), 
    #       end_date_exclusive: Time.parse(1719792000), 
    #     }, 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_billing_view_segments({
    #     time_range: {
    #       begin_date_inclusive: Time.now,
    #       end_date_exclusive: Time.now,
    #     },
    #     arn: "BillingViewArn",
    #     max_results: 1,
    #     next_token: "PageToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].domain #=> String, one of "BILLABLE", "PRO_FORMA"
    #   resp.items[0].time_range.begin_date_inclusive #=> Time
    #   resp.items[0].time_range.end_date_exclusive #=> Time
    #   resp.items[0].billing_transfer_account_id #=> String
    #   resp.items[0].management_account_id #=> String
    #   resp.items[0].billing_group_primary_account_id #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListBillingViewSegments AWS API Documentation
    #
    # @overload list_billing_view_segments(params = {})
    # @param [Hash] params ({})
    def list_billing_view_segments(params = {}, options = {})
      req = build_request(:list_billing_view_segments, params)
      req.send_request(options)
    end

    # Lists the billing views available for a given time period.
    #
    # Every Amazon Web Services account has a unique `PRIMARY` billing view
    # that represents the billing data available by default. Accounts that
    # use Billing Conductor also have `BILLING_GROUP` billing views
    # representing pro forma costs associated with each created billing
    # group.
    #
    # @option params [Types::ActiveTimeRange] :active_time_range
    #   The time range for the billing views listed. `PRIMARY` billing view is
    #   always listed. `BILLING_GROUP` billing views are listed for time
    #   ranges when the associated billing group resource in Billing Conductor
    #   is active. The time range must be within one calendar month.
    #
    # @option params [Array<String>] :arns
    #   The Amazon Resource Name (ARN) that can be used to uniquely identify
    #   the billing view.
    #
    # @option params [Array<String>] :billing_view_types
    #   The type of billing view.
    #
    # @option params [Array<Types::StringSearch>] :names
    #   Filters the list of billing views by name. You can specify search
    #   criteria to match billing view names based on the search option
    #   provided.
    #
    # @option params [String] :owner_account_id
    #   The list of owners of the billing view.
    #
    # @option params [String] :source_account_id
    #   Filters the results to include only billing views that use the
    #   specified account as a source.
    #
    # @option params [Integer] :max_results
    #   The maximum number of billing views to retrieve. Default is 100.
    #
    # @option params [String] :next_token
    #   The pagination token that is used on subsequent calls to list billing
    #   views.
    #
    # @return [Types::ListBillingViewsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBillingViewsResponse#billing_views #billing_views} => Array&lt;Types::BillingViewListElement&gt;
    #   * {Types::ListBillingViewsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Invoke ListBillingViews
    #
    #   resp = client.list_billing_views({
    #     active_time_range: {
    #       active_after_inclusive: Time.parse(1719792000), 
    #       active_before_inclusive: Time.parse(1722470399.999), 
    #     }, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     billing_views: [
    #       {
    #         name: "Primary Billing View Account 123456789101", 
    #         arn: "arn:aws:billing::123456789101:billingview/primary", 
    #         billing_view_type: "PRIMARY", 
    #         owner_account_id: "123456789101", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Example: Error example for ListBillingViews
    #
    #   resp = client.list_billing_views({
    #     active_time_range: {
    #       active_after_inclusive: Time.parse(1719792001), 
    #       active_before_inclusive: Time.parse(1719792000), 
    #     }, 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_billing_views({
    #     active_time_range: {
    #       active_after_inclusive: Time.now, # required
    #       active_before_inclusive: Time.now, # required
    #     },
    #     arns: ["BillingViewArn"],
    #     billing_view_types: ["PRIMARY"], # accepts PRIMARY, BILLING_GROUP, CUSTOM, BILLING_TRANSFER, BILLING_TRANSFER_SHOWBACK
    #     names: [
    #       {
    #         search_option: "STARTS_WITH", # required, accepts STARTS_WITH
    #         search_value: "SearchValue", # required
    #       },
    #     ],
    #     owner_account_id: "AccountId",
    #     source_account_id: "AccountId",
    #     max_results: 1,
    #     next_token: "PageToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.billing_views #=> Array
    #   resp.billing_views[0].arn #=> String
    #   resp.billing_views[0].name #=> String
    #   resp.billing_views[0].description #=> String
    #   resp.billing_views[0].owner_account_id #=> String
    #   resp.billing_views[0].source_account_id #=> String
    #   resp.billing_views[0].billing_view_type #=> String, one of "PRIMARY", "BILLING_GROUP", "CUSTOM", "BILLING_TRANSFER", "BILLING_TRANSFER_SHOWBACK"
    #   resp.billing_views[0].health_status.status_code #=> String, one of "HEALTHY", "UNHEALTHY", "CREATING", "UPDATING"
    #   resp.billing_views[0].health_status.status_reasons #=> Array
    #   resp.billing_views[0].health_status.status_reasons[0] #=> String, one of "SOURCE_VIEW_UNHEALTHY", "SOURCE_VIEW_UPDATING", "SOURCE_VIEW_ACCESS_DENIED", "SOURCE_VIEW_NOT_FOUND", "CYCLIC_DEPENDENCY", "SOURCE_VIEW_DEPTH_EXCEEDED", "AGGREGATE_SOURCE", "VIEW_OWNER_NOT_MANAGEMENT_ACCOUNT"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListBillingViews AWS API Documentation
    #
    # @overload list_billing_views(params = {})
    # @param [Hash] params ({})
    def list_billing_views(params = {}, options = {})
      req = build_request(:list_billing_views, params)
      req.send_request(options)
    end

    # Returns Business Support charges broken down at the linked account
    # level for a given billing month.
    #
    # @option params [required, String] :billing_month
    #   The billing month to retrieve Business Support charges for, in YYYY-MM
    #   format. You can request the current month (charges will be estimated)
    #   or a past month (charges will be finalized).
    #
    # @option params [String] :account_id
    #   The linked account ID to filter results to a specific account. If you
    #   don't specify a value, the response includes charges for all linked
    #   accounts.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. Default is 100.
    #
    # @option params [String] :next_token
    #   The pagination token for the next page of results.
    #
    # @return [Types::ListBusinessSupportAccountChargesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessSupportAccountChargesResponse#billing_month #billing_month} => String
    #   * {Types::ListBusinessSupportAccountChargesResponse#is_estimated #is_estimated} => Boolean
    #   * {Types::ListBusinessSupportAccountChargesResponse#total_support_charge #total_support_charge} => String
    #   * {Types::ListBusinessSupportAccountChargesResponse#total_support_eligible_spend #total_support_eligible_spend} => String
    #   * {Types::ListBusinessSupportAccountChargesResponse#account_count #account_count} => Integer
    #   * {Types::ListBusinessSupportAccountChargesResponse#account_charges #account_charges} => Array&lt;Types::BusinessSupportAccountCharge&gt;
    #   * {Types::ListBusinessSupportAccountChargesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_support_account_charges({
    #     billing_month: "BusinessSupportBillingMonth", # required
    #     account_id: "AccountId",
    #     max_results: 1,
    #     next_token: "PageToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.billing_month #=> String
    #   resp.is_estimated #=> Boolean
    #   resp.total_support_charge #=> String
    #   resp.total_support_eligible_spend #=> String
    #   resp.account_count #=> Integer
    #   resp.account_charges #=> Array
    #   resp.account_charges[0].account_id #=> String
    #   resp.account_charges[0].support_plan_name #=> String
    #   resp.account_charges[0].total_charge #=> String
    #   resp.account_charges[0].total_usage_basis #=> String
    #   resp.account_charges[0].tier_charges #=> Array
    #   resp.account_charges[0].tier_charges[0].tier_description #=> String
    #   resp.account_charges[0].tier_charges[0].tier_rate #=> String
    #   resp.account_charges[0].tier_charges[0].usage_slice #=> String
    #   resp.account_charges[0].tier_charges[0].tier_charge #=> String
    #   resp.account_charges[0].tier_charges[0].charge_period_start_date #=> Time
    #   resp.account_charges[0].tier_charges[0].charge_period_end_date #=> Time
    #   resp.account_charges[0].support_discount.discount_amount #=> String
    #   resp.account_charges[0].support_discount.discount_percentage #=> String
    #   resp.account_charges[0].support_discount.discount_type #=> String
    #   resp.account_charges[0].support_discount.discount_source #=> String
    #   resp.account_charges[0].support_eligible_spend_by_service #=> Array
    #   resp.account_charges[0].support_eligible_spend_by_service[0].contributing_service #=> String
    #   resp.account_charges[0].support_eligible_spend_by_service[0].item_type #=> String
    #   resp.account_charges[0].support_eligible_spend_by_service[0].description #=> String
    #   resp.account_charges[0].support_eligible_spend_by_service[0].charge_amount #=> String
    #   resp.account_charges[0].support_eligible_spend_by_service[0].currency #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListBusinessSupportAccountCharges AWS API Documentation
    #
    # @overload list_business_support_account_charges(params = {})
    # @param [Hash] params ({})
    def list_business_support_account_charges(params = {}, options = {})
      req = build_request(:list_business_support_account_charges, params)
      req.send_request(options)
    end

    # Returns the history of Business Support subscription contracts across
    # accounts.
    #
    # @option params [String] :billing_month
    #   The billing month to retrieve subscription contracts for, in YYYY-MM
    #   format. If you don't specify a value, defaults to the current month.
    #
    # @option params [String] :account_id
    #   The account ID to filter results to a specific account. If you don't
    #   specify a value, the response includes subscription history for all
    #   accounts.
    #
    # @option params [Time,DateTime,Date,Integer,String] :start_date
    #   The start date to filter subscription contracts from.
    #
    # @option params [Time,DateTime,Date,Integer,String] :end_date
    #   The end date to filter subscription contracts to.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. Default is 100.
    #
    # @option params [String] :next_token
    #   The pagination token for the next page of results.
    #
    # @return [Types::ListBusinessSupportSubscriptionHistoryResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListBusinessSupportSubscriptionHistoryResponse#subscription_contracts #subscription_contracts} => Array&lt;Types::BusinessSupportSubscriptionContract&gt;
    #   * {Types::ListBusinessSupportSubscriptionHistoryResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_business_support_subscription_history({
    #     billing_month: "BusinessSupportBillingMonth",
    #     account_id: "AccountId",
    #     start_date: Time.now,
    #     end_date: Time.now,
    #     max_results: 1,
    #     next_token: "PageToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.subscription_contracts #=> Array
    #   resp.subscription_contracts[0].account_id #=> String
    #   resp.subscription_contracts[0].plan_name #=> String
    #   resp.subscription_contracts[0].contract_start_date #=> Time
    #   resp.subscription_contracts[0].contract_end_date #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListBusinessSupportSubscriptionHistory AWS API Documentation
    #
    # @overload list_business_support_subscription_history(params = {})
    # @param [Hash] params ({})
    def list_business_support_subscription_history(params = {}, options = {})
      req = build_request(:list_business_support_subscription_history, params)
      req.send_request(options)
    end

    # Lists the private pricing contracts that your Amazon Web Services
    # account is an eligible payer account of. This operation is read-only
    # and paginated.
    #
    # @option params [String] :next_token
    #   The pagination token that indicates the next set of results to
    #   retrieve.
    #
    # @option params [Integer] :max_results
    #   The maximum number of contracts to return in a single call. Minimum
    #   value of 1, maximum value of 100.
    #
    # @return [Types::ListContractsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContractsResponse#items #items} => Array&lt;Types::ContractSummary&gt;
    #   * {Types::ListContractsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Invoke ListContracts
    #
    #   resp = client.list_contracts({
    #     max_results: 100, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         association_status: "ASSOCIATED", 
    #         contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #         contract_term: {
    #           end_date_inclusive: Time.parse(1222222222), 
    #           start_date_inclusive: Time.parse(1111111111), 
    #         }, 
    #         contract_type: "Cross-Service", 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_contracts({
    #     next_token: "PageToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].contract_arn #=> String
    #   resp.items[0].contract_term.start_date_inclusive #=> Time
    #   resp.items[0].contract_term.end_date_inclusive #=> Time
    #   resp.items[0].contract_type #=> String, one of "Cross-Service", "Service-Specific", "Other"
    #   resp.items[0].association_status #=> String, one of "ASSOCIATED", "NOT_ASSOCIATED"
    #   resp.items[0].last_updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListContracts AWS API Documentation
    #
    # @overload list_contracts(params = {})
    # @param [Hash] params ({})
    def list_contracts(params = {}, options = {})
      req = build_request(:list_contracts, params)
      req.send_request(options)
    end

    # Lists the investment attestations submitted under a specific private
    # pricing contract. Use this operation to track attestation status,
    # including the terminal statuses `DISBURSED`, `REJECTED`, and
    # `CANCELLED`. This operation is read-only and paginated.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract whose attestations you
    #   want to list.
    #
    # @option params [String] :investment_summary_id
    #   The identifier of a specific investment summary to filter the
    #   attestations by. If omitted, attestations for all investment summaries
    #   in the contract are returned.
    #
    # @option params [String] :next_token
    #   The pagination token that indicates the next set of results to
    #   retrieve.
    #
    # @option params [Integer] :max_results
    #   The maximum number of attestations to return in a single call. Minimum
    #   value of 1, maximum value of 100.
    #
    # @return [Types::ListContractualInvestmentAttestationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContractualInvestmentAttestationsResponse#items #items} => Array&lt;Types::InvestmentAttestation&gt;
    #   * {Types::ListContractualInvestmentAttestationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Invoke ListContractualInvestmentAttestations
    #
    #   resp = client.list_contractual_investment_attestations({
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     max_results: 25, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         attestation_id: "a1b2c3d4-5678-90ab-cdef-111122223333", 
    #         attestation_status: "PENDING_CANCELLATION", 
    #         attested_at: Time.parse(1333333333), 
    #         attested_value: {
    #           currency_amount: "1.00", 
    #           currency_code: "USD", 
    #         }, 
    #         investment_id: "Investment-Id", 
    #         investment_name: "Example Investment Name", 
    #         investment_summary_id: "Example-Investment-Summary-Id", 
    #         outcome_description: "Example outcome description", 
    #         updated_at: Time.parse(1444444444), 
    #       }, 
    #       {
    #         attestation_id: "b2c3d4e5-6789-01bc-def0-222233334444", 
    #         attestation_status: "CANCELLED", 
    #         attested_at: Time.parse(1555555555), 
    #         attested_value: {
    #           currency_amount: "1.00", 
    #           currency_code: "USD", 
    #         }, 
    #         investment_id: "Investment-Id", 
    #         investment_name: "Example Investment Name", 
    #         investment_summary_id: "Example-Investment-Summary-Id", 
    #         outcome_description: "Example outcome description", 
    #         updated_at: Time.parse(1666666666), 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_contractual_investment_attestations({
    #     contract_arn: "ArnString", # required
    #     investment_summary_id: "IdentifierString",
    #     next_token: "PageToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].attestation_id #=> String
    #   resp.items[0].investment_name #=> String
    #   resp.items[0].outcome_description #=> String
    #   resp.items[0].investment_summary_id #=> String
    #   resp.items[0].investment_id #=> String
    #   resp.items[0].attested_at #=> Time
    #   resp.items[0].updated_at #=> Time
    #   resp.items[0].attestation_status #=> String, one of "PENDING_REVIEW", "PENDING_C_LEVEL_APPROVAL", "PENDING_CANCELLATION", "REJECTED", "CANCELLED", "DISBURSED"
    #   resp.items[0].investment_disbursed_at #=> Time
    #   resp.items[0].attested_value.currency_code #=> String
    #   resp.items[0].attested_value.currency_amount #=> String
    #   resp.items[0].investment_distributions #=> Array
    #   resp.items[0].investment_distributions[0].account_id #=> String
    #   resp.items[0].investment_distributions[0].investment_amount.currency_code #=> String
    #   resp.items[0].investment_distributions[0].investment_amount.currency_amount #=> String
    #   resp.items[0].rejection_reasons #=> Array
    #   resp.items[0].rejection_reasons[0] #=> String
    #   resp.items[0].is_cancellable #=> Boolean
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListContractualInvestmentAttestations AWS API Documentation
    #
    # @overload list_contractual_investment_attestations(params = {})
    # @param [Hash] params ({})
    def list_contractual_investment_attestations(params = {}, options = {})
      req = build_request(:list_contractual_investment_attestations, params)
      req.send_request(options)
    end

    # Lists the investment summaries within a specific private pricing
    # contract. This operation is read-only and paginated.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract whose investment
    #   summaries you want to list.
    #
    # @option params [String] :next_token
    #   The pagination token that indicates the next set of results to
    #   retrieve.
    #
    # @option params [Integer] :max_results
    #   The maximum number of investment summaries to return in a single call.
    #   Minimum value of 1, maximum value of 100.
    #
    # @return [Types::ListContractualInvestmentSummariesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContractualInvestmentSummariesResponse#items #items} => Array&lt;Types::InvestmentSummary&gt;
    #   * {Types::ListContractualInvestmentSummariesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Invoke ListContractualInvestmentSummaries
    #
    #   resp = client.list_contractual_investment_summaries({
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     max_results: 100, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         investment_name: "Example Investment Name", 
    #         investment_summary_id: "Example-Investment-Summary-Id", 
    #         investment_type: "OUTCOME_BASED", 
    #         max_allowed_investment_disbursement_value: {
    #           currency_amount: "100000000.00", 
    #           currency_code: "USD", 
    #         }, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_contractual_investment_summaries({
    #     contract_arn: "ArnString", # required
    #     next_token: "PageToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].investment_summary_id #=> String
    #   resp.items[0].investment_name #=> String
    #   resp.items[0].investment_type #=> String, one of "MILESTONE_BASED", "OUTCOME_BASED"
    #   resp.items[0].max_allowed_investment_disbursement_value.currency_code #=> String
    #   resp.items[0].max_allowed_investment_disbursement_value.currency_amount #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListContractualInvestmentSummaries AWS API Documentation
    #
    # @overload list_contractual_investment_summaries(params = {})
    # @param [Hash] params ({})
    def list_contractual_investment_summaries(params = {}, options = {})
      req = build_request(:list_contractual_investment_summaries, params)
      req.send_request(options)
    end

    # Lists the investments within a specific investment summary. This
    # operation is read-only and paginated.
    #
    # @option params [required, String] :contract_arn
    #   The Amazon Resource Name (ARN) of the contract that contains the
    #   investment summary.
    #
    # @option params [required, String] :investment_summary_id
    #   The identifier of the investment summary whose investments you want to
    #   list.
    #
    # @option params [String] :next_token
    #   The pagination token that indicates the next set of results to
    #   retrieve.
    #
    # @option params [Integer] :max_results
    #   The maximum number of investments to return in a single call. Minimum
    #   value of 1, maximum value of 100.
    #
    # @return [Types::ListContractualInvestmentsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListContractualInvestmentsResponse#items #items} => Array&lt;Types::Investment&gt;
    #   * {Types::ListContractualInvestmentsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Invoke ListContractualInvestments
    #
    #   resp = client.list_contractual_investments({
    #     contract_arn: "arn:aws:billing::123456789012:contract/1a2b3c4d-5e6f-7a8b-9c0d-111122223333", 
    #     investment_summary_id: "Example-Investment-Summary-Id", 
    #     max_results: 100, 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     items: [
    #       {
    #         outcome_based_investment: {
    #           attestation_window: {
    #             end_date_inclusive: Time.parse(1222222222), 
    #             start_date_inclusive: Time.parse(1111111111), 
    #           }, 
    #           disbursed_value: {
    #             currency_amount: "0.00", 
    #             currency_code: "USD", 
    #           }, 
    #           investment_id: "Investment-Id", 
    #           investment_restrictions: [
    #             {
    #               amount: {
    #                 currency_amount: "50000.00", 
    #                 currency_code: "USD", 
    #               }, 
    #             }, 
    #           ], 
    #           outcome_description: "Example outcome description", 
    #         }, 
    #       }, 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_contractual_investments({
    #     contract_arn: "ArnString", # required
    #     investment_summary_id: "IdentifierString", # required
    #     next_token: "PageToken",
    #     max_results: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.items #=> Array
    #   resp.items[0].milestone_based_investment.investment_id #=> String
    #   resp.items[0].milestone_based_investment.investment_value.currency_code #=> String
    #   resp.items[0].milestone_based_investment.investment_value.currency_amount #=> String
    #   resp.items[0].milestone_based_investment.investment_disbursed_at #=> Time
    #   resp.items[0].outcome_based_investment.investment_id #=> String
    #   resp.items[0].outcome_based_investment.outcome_description #=> String
    #   resp.items[0].outcome_based_investment.attestation_window.start_date_inclusive #=> Time
    #   resp.items[0].outcome_based_investment.attestation_window.end_date_inclusive #=> Time
    #   resp.items[0].outcome_based_investment.investment_restrictions #=> Array
    #   resp.items[0].outcome_based_investment.investment_restrictions[0].amount.currency_code #=> String
    #   resp.items[0].outcome_based_investment.investment_restrictions[0].amount.currency_amount #=> String
    #   resp.items[0].outcome_based_investment.investment_multipliers #=> Array
    #   resp.items[0].outcome_based_investment.investment_multipliers[0].value #=> String
    #   resp.items[0].outcome_based_investment.investment_multipliers[0].investment_attestation_input_unit #=> String
    #   resp.items[0].outcome_based_investment.investment_multipliers[0].multiplier_type #=> String, one of "PERCENTAGE", "CURRENCY_AMOUNT"
    #   resp.items[0].outcome_based_investment.disbursed_value.currency_code #=> String
    #   resp.items[0].outcome_based_investment.disbursed_value.currency_amount #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListContractualInvestments AWS API Documentation
    #
    # @overload list_contractual_investments(params = {})
    # @param [Hash] params ({})
    def list_contractual_investments(params = {}, options = {})
      req = build_request(:list_contractual_investments, params)
      req.send_request(options)
    end

    # Returns Support-eligible spend broken down at linked account level.
    #
    # @option params [required, String] :billing_month
    #   The billing month in YYYY-MM format. This must be a month in the past.
    #
    # @option params [String] :account_id
    #   The linked account ID to filter results to a specific account. If you
    #   don't specify a value, the response includes charges for all linked
    #   accounts.
    #
    # @option params [Integer] :max_results
    #   The maximum number of results to return per page. Default is 100.
    #
    # @option params [String] :next_token
    #   The pagination token for the next page of results.
    #
    # @return [Types::ListEnterpriseSupportLinkedAccountChargesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListEnterpriseSupportLinkedAccountChargesResponse#linked_account #linked_account} => Array&lt;Types::LinkedAccountCharge&gt;
    #   * {Types::ListEnterpriseSupportLinkedAccountChargesResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_enterprise_support_linked_account_charges({
    #     billing_month: "EnterpriseSupportBillingMonth", # required
    #     account_id: "AccountId",
    #     max_results: 1,
    #     next_token: "PageToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.linked_account #=> Array
    #   resp.linked_account[0].account_id #=> String
    #   resp.linked_account[0].payer_account_id #=> String
    #   resp.linked_account[0].account_type #=> String
    #   resp.linked_account[0].billable_seconds #=> Integer
    #   resp.linked_account[0].total_seconds #=> Integer
    #   resp.linked_account[0].total_support_eligible_spend #=> String
    #   resp.linked_account[0].prorated_total_support_eligible_spend #=> String
    #   resp.linked_account[0].linked_time_periods #=> Array
    #   resp.linked_account[0].linked_time_periods[0].begin_date #=> Time
    #   resp.linked_account[0].linked_time_periods[0].end_date #=> Time
    #   resp.linked_account[0].subscription_time_periods #=> Array
    #   resp.linked_account[0].subscription_time_periods[0].begin_date #=> Time
    #   resp.linked_account[0].subscription_time_periods[0].end_date #=> Time
    #   resp.linked_account[0].total_support_eligible_reserved_instance_spend #=> String
    #   resp.linked_account[0].total_support_eligible_savings_plan_spend #=> String
    #   resp.linked_account[0].support_eligible_spend_by_service #=> Array
    #   resp.linked_account[0].support_eligible_spend_by_service[0].service_code #=> String
    #   resp.linked_account[0].support_eligible_spend_by_service[0].total_support_eligible_spend #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListEnterpriseSupportLinkedAccountCharges AWS API Documentation
    #
    # @overload list_enterprise_support_linked_account_charges(params = {})
    # @param [Hash] params ({})
    def list_enterprise_support_linked_account_charges(params = {}, options = {})
      req = build_request(:list_enterprise_support_linked_account_charges, params)
      req.send_request(options)
    end

    # Lists the source views (managed Amazon Web Services billing views)
    # associated with the billing view.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) that can be used to uniquely identify
    #   the billing view.
    #
    # @option params [Integer] :max_results
    #   The number of entries a paginated response contains.
    #
    # @option params [String] :next_token
    #   The pagination token that is used on subsequent calls to list billing
    #   views.
    #
    # @return [Types::ListSourceViewsForBillingViewResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListSourceViewsForBillingViewResponse#source_views #source_views} => Array&lt;String&gt;
    #   * {Types::ListSourceViewsForBillingViewResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    #
    # @example Example: Invoke ListSourceViewsForBillingView
    #
    #   resp = client.list_source_views_for_billing_view({
    #     arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     source_views: [
    #       "arn:aws:billing::123456789101:billingview/primary", 
    #     ], 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_source_views_for_billing_view({
    #     arn: "BillingViewArn", # required
    #     max_results: 1,
    #     next_token: "PageToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.source_views #=> Array
    #   resp.source_views[0] #=> String
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListSourceViewsForBillingView AWS API Documentation
    #
    # @overload list_source_views_for_billing_view(params = {})
    # @param [Hash] params ({})
    def list_source_views_for_billing_view(params = {}, options = {})
      req = build_request(:list_source_views_for_billing_view, params)
      req.send_request(options)
    end

    # Lists tags associated with the billing view resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#resource_tags #resource_tags} => Array&lt;Types::ResourceTag&gt;
    #
    #
    # @example Example: Invoke ListTagsForResource
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     resource_tags: [
    #       {
    #         key: "ExampleTagKey", 
    #         value: "ExampleTagValue", 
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
    #   resp.resource_tags #=> Array
    #   resp.resource_tags[0].key #=> String
    #   resp.resource_tags[0].value #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Redeems an Amazon Web Services promotional credit code on behalf of
    # the calling account. On success, a new credit is added to the
    # account's credit ledger with the amount, validity period, and
    # applicable products defined by the promotion. The credit is then
    # automatically applied to subsequent bills according to the standard
    # credit application order.
    #
    # @option params [required, String] :promo_code
    #   The promotional credit code to redeem.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.redeem_credits({
    #     promo_code: "PromoCode", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/RedeemCredits AWS API Documentation
    #
    # @overload redeem_credits(params = {})
    # @param [Hash] params ({})
    def redeem_credits(params = {}, options = {})
      req = build_request(:redeem_credits, params)
      req.send_request(options)
    end

    # Splits the available balance of a credit into 2 to 99 new credits in
    # the same account, and cancels the original credit. The new credits
    # keep the original credit's end date and applicable products.
    #
    # The available balance is the remaining balance minus any amount
    # reserved for a bill that isn't finalized. The portions must add up to
    # exactly the available balance. Each portion must be at least 100.00 in
    # the currency of the credit. For example, if the credit is in USD, each
    # portion must be at least USD $100.00. A reserved amount stays on the
    # original credit and still applies to that bill.
    #
    # A credit and every credit split from it count toward a limit of 100
    # credits. After a split, you can't split or transfer the original
    # credit. You can split or transfer its new credits, and you can split a
    # credit after you transfer it.
    #
    # You must own the credit or be the payer of the account that owns it.
    # You can't undo a split. This operation is idempotent and supports a
    # dry run.
    #
    # @option params [required, String] :credit_id
    #   The ID of the credit to split.
    #
    # @option params [required, Array<Types::SplitPortion>] :portions
    #   The new credits to create, one for each portion, in the order listed.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   successful request with the same client token and parameters, the
    #   retry completes without performing any further actions. If you reuse a
    #   client token with different parameters, the request fails with a
    #   `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Boolean] :dry_run
    #   Specifies whether to validate the request and return the result
    #   without changing any credit.
    #
    # @return [Types::SplitCreditResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SplitCreditResponse#parent_credit_id #parent_credit_id} => String
    #   * {Types::SplitCreditResponse#child_credits #child_credits} => Array&lt;Types::ChildCredit&gt;
    #   * {Types::SplitCreditResponse#dry_run #dry_run} => Boolean
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.split_credit({
    #     credit_id: "CreditId", # required
    #     portions: [ # required
    #       {
    #         amount: "DecimalAmountString", # required
    #         description: "SplitPortionDescriptionString",
    #       },
    #     ],
    #     client_token: "ClientToken",
    #     dry_run: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.parent_credit_id #=> String
    #   resp.child_credits #=> Array
    #   resp.child_credits[0].credit_id #=> String
    #   resp.child_credits[0].amount #=> String
    #   resp.dry_run #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/SplitCredit AWS API Documentation
    #
    # @overload split_credit(params = {})
    # @param [Hash] params ({})
    def split_credit(params = {}, options = {})
      req = build_request(:split_credit, params)
      req.send_request(options)
    end

    # An API operation for adding one or more tags (key-value pairs) to a
    # resource.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Array<Types::ResourceTag>] :resource_tags
    #   A list of tag key value pairs that are associated with the resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Invoke TagResource
    #
    #   resp = client.tag_resource({
    #     resource_arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #     resource_tags: [
    #       {
    #         key: "ExampleTagKey", 
    #         value: "ExampleTagValue", 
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
    #     resource_tags: [ # required
    #       {
    #         key: "ResourceTagKey", # required
    #         value: "ResourceTagValue",
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Moves a credit to another account in the same consolidated billing
    # family. The credit keeps its ID, balance, end date, and applicable
    # products. Only the account that owns the credit changes.
    #
    # The transfer removes the credit's sharing settings. The new owner or
    # the payer can set them again. Any amount reserved for a bill that
    # isn't finalized moves with the credit and still applies to that bill.
    #
    # You must be the payer of both accounts. You can't transfer a credit
    # that has ended, has no available balance, or is the original credit of
    # a split. A transfer creates no credit, so it doesn't count toward the
    # split limit, and the payer can transfer the credit back. This
    # operation is idempotent and supports a dry run.
    #
    # @option params [required, String] :credit_id
    #   The ID of the credit to transfer.
    #
    # @option params [required, String] :destination_account_id
    #   The Amazon Web Services account ID that becomes the owner of the
    #   credit. The account must be in your consolidated billing family and
    #   must not be the current owner.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   successful request with the same client token and parameters, the
    #   retry completes without performing any further actions. If you reuse a
    #   client token with different parameters, the request fails with a
    #   `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [Boolean] :dry_run
    #   Specifies whether to validate the request and return the result
    #   without changing the credit.
    #
    # @return [Types::TransferCreditResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::TransferCreditResponse#source_credit_id #source_credit_id} => String
    #   * {Types::TransferCreditResponse#new_credit_id #new_credit_id} => String
    #   * {Types::TransferCreditResponse#destination_account_id #destination_account_id} => String
    #   * {Types::TransferCreditResponse#amount #amount} => String
    #   * {Types::TransferCreditResponse#dry_run #dry_run} => Boolean
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.transfer_credit({
    #     credit_id: "CreditId", # required
    #     destination_account_id: "AccountId", # required
    #     client_token: "ClientToken",
    #     dry_run: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.source_credit_id #=> String
    #   resp.new_credit_id #=> String
    #   resp.destination_account_id #=> String
    #   resp.amount #=> String
    #   resp.dry_run #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/TransferCredit AWS API Documentation
    #
    # @overload transfer_credit(params = {})
    # @param [Hash] params ({})
    def transfer_credit(params = {}, options = {})
      req = build_request(:transfer_credit, params)
      req.send_request(options)
    end

    # Removes one or more tags from a resource. Specify only tag keys in
    # your request. Don't specify the value.
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #
    # @option params [required, Array<String>] :resource_tag_keys
    #   A list of tag key value pairs that are associated with the resource.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: Invoke UntagResource
    #
    #   resp = client.untag_resource({
    #     resource_arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #     resource_tag_keys: [
    #       "ExampleTagKey", 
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
    #     resource_tag_keys: ["ResourceTagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates billing preferences for the specified feature. Each feature
    # targets a distinct billing capability and has its own set of supported
    # keys. The action sets the value for each provided key; keys not
    # present in the request are unchanged.
    #
    # To set sharing keys (`RI_SHARING`, `CREDIT_SHARING`,
    # `CREDIT_LEVEL_SHARING`, `BENEFIT_LEVEL_SHARING`, and sharing keys
    # under `CREDIT_PREFERENCE_OPTIONS`), you must use the management
    # account of a consolidated billing family. To set the
    # `credit/{creditId}/status` key, you must own the credit or use the
    # management account of its family.
    #
    # @option params [required, String] :feature
    #   The feature to update. Valid values: `BILLING_ALERTS`, `RI_SHARING`,
    #   `CREDIT_SHARING`, `CREDIT_LEVEL_SHARING`, `CREDIT_PREFERENCE_OPTIONS`,
    #   `BENEFIT_LEVEL_SHARING`. The history features (`RI_SHARING_HISTORY`
    #   and `CREDIT_SHARING_HISTORY`) are read-only and cannot be updated.
    #
    # @option params [required, Array<Types::BillingPreferenceForKey>] :billing_preferences_per_key
    #   Key/value pairs to apply. All keys in a single request must be valid
    #   for the specified `feature` and must not be duplicated. For
    #   `CREDIT_PREFERENCE_OPTIONS`, all keys must reference the same
    #   `creditId`.
    #
    #   For `BENEFIT_LEVEL_SHARING`, all keys must reference the same Reserved
    #   Instance or Savings Plan. To share it with the accounts in one Cost
    #   Category rule, send these three keys with the value `ENABLED`:
    #
    #   * `benefit/{ri|sp}/{benefitId}/sharing/costCategoryArn/{costCategoryArn}`
    #
    #   * `benefit/{ri|sp}/{benefitId}/sharing/ruleName/{ruleName}`
    #
    #   * `benefit/{ri|sp}/{benefitId}/sharing/mode/{prioritized|restricted}`
    #
    #   With `prioritized`, any benefit that the rule's accounts don't use
    #   goes to the rest of your consolidated billing family, following your
    #   family sharing settings. With `restricted`, only the owner and the
    #   rule's accounts receive it. The Cost Category must belong to your
    #   account. To stop sharing, send the same three keys with the value
    #   `DISABLED`.
    #
    #   For `RI_SHARING` and `CREDIT_SHARING`, you can share benefits by
    #   account group. Each rule in a Cost Category is one group. Send exactly
    #   one of these group keys with the value `ENABLED`:
    #
    #   * `open-sharing` - Share across the whole consolidated billing family,
    #     with no groups.
    #
    #   * `costcategory-prioritized/{costCategoryArn}` - Share within each
    #     group first, then with the rest of the family.
    #
    #   * `costcategory-restricted/{costCategoryArn}` - An account in a group
    #     shares only with accounts in the same group.
    #
    #   For `RI_SHARING`, the `costcategory-` keys use a Cost Category that
    #   supports the `billing:rispgroupsharing` resource type. To use a Cost
    #   Category that supports the `billing:benefitgroupsharing` resource
    #   type, use the `benefitgroup-prioritized/` or
    #   `benefitgroup-restricted/` prefix instead. For `CREDIT_SHARING`, the
    #   Cost Category must support the `billing:benefitgroupsharing` resource
    #   type. The Cost Category must belong to your account.
    #   `GetBillingPreferences` returns the group key that is in effect.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_billing_preferences({
    #     feature: "RI_SHARING", # required, accepts RI_SHARING, RI_SHARING_HISTORY, CREDIT_SHARING, CREDIT_SHARING_HISTORY, CREDIT_LEVEL_SHARING, BILLING_ALERTS, CREDIT_PREFERENCE_OPTIONS, BENEFIT_LEVEL_SHARING
    #     billing_preferences_per_key: [ # required
    #       {
    #         key: "PreferenceKey", # required
    #         value: "ENABLED", # required, accepts ENABLED, DISABLED
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/UpdateBillingPreferences AWS API Documentation
    #
    # @overload update_billing_preferences(params = {})
    # @param [Hash] params ({})
    def update_billing_preferences(params = {}, options = {})
      req = build_request(:update_billing_preferences, params)
      req.send_request(options)
    end

    # An API to update the attributes of the billing view.
    #
    # @option params [required, String] :arn
    #   The Amazon Resource Name (ARN) that can be used to uniquely identify
    #   the billing view.
    #
    # @option params [String] :name
    #   The name of the billing view.
    #
    # @option params [String] :description
    #   The description of the billing view.
    #
    # @option params [Types::Expression] :data_filter_expression
    #   See [Expression][1]. Billing view only supports `LINKED_ACCOUNT`,
    #   `Tags`, and `CostCategories`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_billing_Expression.html
    #
    # @return [Types::UpdateBillingViewResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateBillingViewResponse#arn #arn} => String
    #   * {Types::UpdateBillingViewResponse#updated_at #updated_at} => Time
    #
    #
    # @example Example: Invoke UpdateBillingView
    #
    #   resp = client.update_billing_view({
    #     name: "Example Custom Billing View", 
    #     arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #     data_filter_expression: {
    #       dimensions: {
    #         key: "LINKED_ACCOUNT", 
    #         values: [
    #           "000000000000", 
    #         ], 
    #       }, 
    #     }, 
    #     description: "Custom Billing View Example -- updated description", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     arn: "arn:aws:billing::123456789101:billingview/custom-46f47cb2-a11d-43f3-983d-470b5708a899", 
    #     updated_at: Time.parse(1719792001), 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_billing_view({
    #     arn: "BillingViewArn", # required
    #     name: "BillingViewName",
    #     description: "BillingViewDescription",
    #     data_filter_expression: {
    #       dimensions: {
    #         key: "LINKED_ACCOUNT", # required, accepts LINKED_ACCOUNT
    #         values: ["Value"], # required
    #       },
    #       tags: {
    #         key: "TagKey", # required
    #         values: ["Value"], # required
    #       },
    #       cost_categories: {
    #         key: "CostCategoryName", # required
    #         values: ["Value"], # required
    #       },
    #       time_range: {
    #         begin_date_inclusive: Time.now,
    #         end_date_inclusive: Time.now,
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.updated_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/billing-2023-09-07/UpdateBillingView AWS API Documentation
    #
    # @overload update_billing_view(params = {})
    # @param [Hash] params ({})
    def update_billing_view(params = {}, options = {})
      req = build_request(:update_billing_view, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::Billing')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-billing'
      context[:gem_version] = '1.54.0'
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
