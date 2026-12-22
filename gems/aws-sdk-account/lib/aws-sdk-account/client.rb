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

module Aws::Account
  # An API client for Account.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::Account::Client.new(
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

    @identifier = :account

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
    add_plugin(Aws::Account::Plugins::Endpoints)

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
    #   @option options [Aws::Account::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::Account::EndpointParameters`.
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

    # Accepts the request that originated from StartPrimaryEmailUpdate to
    # update the primary email address (also known as the root user email
    # address) for the specified account.
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To use
    #   this parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation applies to
    #   the calling account. Omitting `AccountId` is supported when the caller
    #   is the management account of an organization that has multi-party
    #   approval enabled.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @option params [required, String] :primary_email
    #   The new primary email address for use with the specified account. This
    #   must match the `PrimaryEmail` from the `StartPrimaryEmailUpdate` API
    #   call.
    #
    # @option params [required, String] :otp
    #   The OTP code sent to the `PrimaryEmail` specified on the
    #   `StartPrimaryEmailUpdate` API call.
    #
    # @option params [String] :requester_comment
    #   An optional comment, up to 200 characters. When multi-party approval
    #   protects the account, accepting the update starts an approval session
    #   for the associated team, and the approvers see this comment with the
    #   approval request.
    #
    # @return [Types::AcceptPrimaryEmailUpdateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::AcceptPrimaryEmailUpdateResponse#status #status} => String
    #   * {Types::AcceptPrimaryEmailUpdateResponse#mpa_session_arn #mpa_session_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.accept_primary_email_update({
    #     account_id: "AccountId",
    #     primary_email: "PrimaryEmailAddress", # required
    #     otp: "Otp", # required
    #     requester_comment: "RequesterComment",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "PENDING", "ACCEPTED", "COMPLETED", "FAILED", "PENDING_APPROVAL"
    #   resp.mpa_session_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/AcceptPrimaryEmailUpdate AWS API Documentation
    #
    # @overload accept_primary_email_update(params = {})
    # @param [Hash] params ({})
    def accept_primary_email_update(params = {}, options = {})
      req = build_request(:accept_primary_email_update, params)
      req.send_request(options)
    end

    # Deletes the specified alternate contact from an Amazon Web Services
    # account.
    #
    # For complete details about how to use the alternate contact
    # operations, see [Update the alternate contacts for your Amazon Web
    # Services account][1].
    #
    # <note markdown="1"> Before you can update the alternate contact information for an Amazon
    # Web Services account that is managed by Organizations, you must first
    # enable integration between Amazon Web Services Account Management and
    # Organizations. For more information, see [Enable trusted access for
    # Amazon Web Services Account Management][2].
    #
    #  </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html
    # [2]: https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html
    #
    # @option params [required, String] :alternate_contact_type
    #   Specifies which of the alternate contacts to delete.
    #
    # @option params [String] :account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_alternate_contact({
    #     alternate_contact_type: "BILLING", # required, accepts BILLING, OPERATIONS, SECURITY
    #     account_id: "AccountId",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/DeleteAlternateContact AWS API Documentation
    #
    # @overload delete_alternate_contact(params = {})
    # @param [Hash] params ({})
    def delete_alternate_contact(params = {}, options = {})
      req = build_request(:delete_alternate_contact, params)
      req.send_request(options)
    end

    # Removes multi-party approval from the calling management account. This
    # operation starts an approval session for the currently associated team
    # and returns an HTTP 202 response. Multi-party approval stays in effect
    # for your account until the team approves the session.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry a request with the same
    #   client token and the same parameters, the operation returns the result
    #   of the original request without an error and doesn't start a new
    #   approval session. If you use the same client token with different
    #   parameters, the operation returns a `ConflictException`. Amazon Web
    #   Services SDKs generate a client token for you if you don't specify
    #   one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :requester_comment
    #   An optional comment, up to 200 characters, that the approvers see with
    #   the approval request. Use it to explain why you're removing
    #   multi-party approval.
    #
    # @return [Types::DeleteMpaConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::DeleteMpaConfigurationResponse#mpa_session_arn #mpa_session_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_mpa_configuration({
    #     client_token: "String",
    #     requester_comment: "RequesterComment",
    #   })
    #
    # @example Response structure
    #
    #   resp.mpa_session_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/DeleteMpaConfiguration AWS API Documentation
    #
    # @overload delete_mpa_configuration(params = {})
    # @param [Hash] params ({})
    def delete_mpa_configuration(params = {}, options = {})
      req = build_request(:delete_mpa_configuration, params)
      req.send_request(options)
    end

    # Disables (opts-out) a particular Region for an account.
    #
    # <note markdown="1"> The act of disabling a Region will remove all IAM access to any
    # resources that reside in that Region.
    #
    #  </note>
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If you
    #   don't specify this parameter, it defaults to the Amazon Web Services
    #   account of the identity used to call the operation. To use this
    #   parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @option params [required, String] :region_name
    #   Specifies the Region-code for a given Region name (for example,
    #   `af-south-1`). When you disable a Region, Amazon Web Services performs
    #   actions to deactivate that Region in your account, such as destroying
    #   IAM resources in the Region. This process takes a few minutes for most
    #   accounts, but this can take several hours. You cannot enable the
    #   Region until the disabling process is fully completed.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disable_region({
    #     account_id: "AccountId",
    #     region_name: "RegionName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/DisableRegion AWS API Documentation
    #
    # @overload disable_region(params = {})
    # @param [Hash] params ({})
    def disable_region(params = {}, options = {})
      req = build_request(:disable_region, params)
      req.send_request(options)
    end

    # Enables (opts-in) a particular Region for an account.
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If you
    #   don't specify this parameter, it defaults to the Amazon Web Services
    #   account of the identity used to call the operation. To use this
    #   parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @option params [required, String] :region_name
    #   Specifies the Region-code for a given Region name (for example,
    #   `af-south-1`). When you enable a Region, Amazon Web Services performs
    #   actions to prepare your account in that Region, such as distributing
    #   your IAM resources to the Region. This process takes a few minutes for
    #   most accounts, but it can take several hours. You cannot use the
    #   Region until this process is complete. Furthermore, you cannot disable
    #   the Region until the enabling process is fully completed.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.enable_region({
    #     account_id: "AccountId",
    #     region_name: "RegionName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/EnableRegion AWS API Documentation
    #
    # @overload enable_region(params = {})
    # @param [Hash] params ({})
    def enable_region(params = {}, options = {})
      req = build_request(:enable_region, params)
      req.send_request(options)
    end

    # Retrieves information about the specified account including its
    # account name, account ID, account creation date and time, and account
    # state. To use this API, an IAM user or role must have the
    # `account:GetAccountInformation` IAM permission.
    #
    # @option params [String] :account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Types::GetAccountInformationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAccountInformationResponse#account_id #account_id} => String
    #   * {Types::GetAccountInformationResponse#account_name #account_name} => String
    #   * {Types::GetAccountInformationResponse#account_created_date #account_created_date} => Time
    #   * {Types::GetAccountInformationResponse#account_state #account_state} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_account_information({
    #     account_id: "AccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.account_id #=> String
    #   resp.account_name #=> String
    #   resp.account_created_date #=> Time
    #   resp.account_state #=> String, one of "PENDING_ACTIVATION", "ACTIVE", "SUSPENDED", "CLOSED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetAccountInformation AWS API Documentation
    #
    # @overload get_account_information(params = {})
    # @param [Hash] params ({})
    def get_account_information(params = {}, options = {})
      req = build_request(:get_account_information, params)
      req.send_request(options)
    end

    # Retrieves the specified alternate contact attached to an Amazon Web
    # Services account.
    #
    # For complete details about how to use the alternate contact
    # operations, see [Update the alternate contacts for your Amazon Web
    # Services account][1].
    #
    # <note markdown="1"> Before you can update the alternate contact information for an Amazon
    # Web Services account that is managed by Organizations, you must first
    # enable integration between Amazon Web Services Account Management and
    # Organizations. For more information, see [Enable trusted access for
    # Amazon Web Services Account Management][2].
    #
    #  </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html
    # [2]: https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html
    #
    # @option params [required, String] :alternate_contact_type
    #   Specifies which alternate contact you want to retrieve.
    #
    # @option params [String] :account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Types::GetAlternateContactResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetAlternateContactResponse#alternate_contact #alternate_contact} => Types::AlternateContact
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_alternate_contact({
    #     alternate_contact_type: "BILLING", # required, accepts BILLING, OPERATIONS, SECURITY
    #     account_id: "AccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.alternate_contact.name #=> String
    #   resp.alternate_contact.title #=> String
    #   resp.alternate_contact.email_address #=> String
    #   resp.alternate_contact.phone_number #=> String
    #   resp.alternate_contact.alternate_contact_type #=> String, one of "BILLING", "OPERATIONS", "SECURITY"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetAlternateContact AWS API Documentation
    #
    # @overload get_alternate_contact(params = {})
    # @param [Hash] params ({})
    def get_alternate_contact(params = {}, options = {})
      req = build_request(:get_alternate_contact, params)
      req.send_request(options)
    end

    # Retrieves the primary contact information of an Amazon Web Services
    # account.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If you
    #   don't specify this parameter, it defaults to the Amazon Web Services
    #   account of the identity used to call the operation. To use this
    #   parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Types::GetContactInformationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetContactInformationResponse#contact_information #contact_information} => Types::ContactInformation
    #   * {Types::GetContactInformationResponse#verification_status #verification_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_contact_information({
    #     account_id: "AccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.contact_information.full_name #=> String
    #   resp.contact_information.address_line_1 #=> String
    #   resp.contact_information.address_line_2 #=> String
    #   resp.contact_information.address_line_3 #=> String
    #   resp.contact_information.city #=> String
    #   resp.contact_information.state_or_region #=> String
    #   resp.contact_information.district_or_county #=> String
    #   resp.contact_information.postal_code #=> String
    #   resp.contact_information.country_code #=> String
    #   resp.contact_information.phone_number #=> String
    #   resp.contact_information.company_name #=> String
    #   resp.contact_information.website_url #=> String
    #   resp.verification_status #=> String, one of "PENDING", "VERIFIED", "UNVERIFIED", "NOT_SUPPORTED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetContactInformation AWS API Documentation
    #
    # @overload get_contact_information(params = {})
    # @param [Hash] params ({})
    def get_contact_information(params = {}, options = {})
      req = build_request(:get_contact_information, params)
      req.send_request(options)
    end

    # Retrieves information about the GovCloud account linked to the
    # specified standard account (if it exists) including the GovCloud
    # account ID and state. To use this API, an IAM user or role must have
    # the `account:GetGovCloudAccountInformation` IAM permission.
    #
    # @option params [String] :standard_account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Types::GetGovCloudAccountInformationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetGovCloudAccountInformationResponse#gov_cloud_account_id #gov_cloud_account_id} => String
    #   * {Types::GetGovCloudAccountInformationResponse#account_state #account_state} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_gov_cloud_account_information({
    #     standard_account_id: "AccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.gov_cloud_account_id #=> String
    #   resp.account_state #=> String, one of "PENDING_ACTIVATION", "ACTIVE", "SUSPENDED", "CLOSED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetGovCloudAccountInformation AWS API Documentation
    #
    # @overload get_gov_cloud_account_information(params = {})
    # @param [Hash] params ({})
    def get_gov_cloud_account_information(params = {}, options = {})
      req = build_request(:get_gov_cloud_account_information, params)
      req.send_request(options)
    end

    # Returns the multi-party approval configuration of the calling account,
    # which must be the management account of an organization. A call from
    # any other account returns an `AccessDeniedException`.
    #
    # @return [Types::GetMpaConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetMpaConfigurationResponse#mpa_approval_team_arn #mpa_approval_team_arn} => String
    #   * {Types::GetMpaConfigurationResponse#protected_actions_version #protected_actions_version} => String
    #   * {Types::GetMpaConfigurationResponse#configuration_request #configuration_request} => Types::ConfigurationRequestDetails
    #
    # @example Response structure
    #
    #   resp.mpa_approval_team_arn #=> String
    #   resp.protected_actions_version #=> String, one of "V1"
    #   resp.configuration_request.current_team_session_arn #=> String
    #   resp.configuration_request.new_team_session_arn #=> String
    #   resp.configuration_request.operation #=> String, one of "PutMpaConfiguration", "DeleteMpaConfiguration"
    #   resp.configuration_request.status #=> String, one of "PENDING", "APPROVED", "FAILED", "CANCELLED"
    #   resp.configuration_request.requested_team_arn #=> String
    #   resp.configuration_request.requested_protected_actions_version #=> String, one of "V1"
    #   resp.configuration_request.started_at #=> Time
    #   resp.configuration_request.completed_at #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetMpaConfiguration AWS API Documentation
    #
    # @overload get_mpa_configuration(params = {})
    # @param [Hash] params ({})
    def get_mpa_configuration(params = {}, options = {})
      req = build_request(:get_mpa_configuration, params)
      req.send_request(options)
    end

    # Retrieves the primary email address for the specified account.
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To use
    #   this parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation returns the
    #   primary email address of the calling account. Omitting `AccountId` is
    #   supported when the caller is the management account of an organization
    #   that has multi-party approval enabled.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Types::GetPrimaryEmailResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPrimaryEmailResponse#primary_email #primary_email} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_primary_email({
    #     account_id: "AccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.primary_email #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetPrimaryEmail AWS API Documentation
    #
    # @overload get_primary_email(params = {})
    # @param [Hash] params ({})
    def get_primary_email(params = {}, options = {})
      req = build_request(:get_primary_email, params)
      req.send_request(options)
    end

    # Retrieves the status of the most recent primary email update for the
    # specified account. For more information about updating the primary
    # email address, see [Update the primary email address for your AWS
    # account][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-root-user-email.html
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To use
    #   this parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation returns the
    #   status of the most recent primary email update request for the calling
    #   account.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Types::GetPrimaryEmailUpdateStatusResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetPrimaryEmailUpdateStatusResponse#status #status} => String
    #   * {Types::GetPrimaryEmailUpdateStatusResponse#updated_at #updated_at} => Time
    #   * {Types::GetPrimaryEmailUpdateStatusResponse#mpa_status #mpa_status} => Types::PrimaryEmailMpaStatus
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_primary_email_update_status({
    #     account_id: "AccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "PENDING", "ACCEPTED", "COMPLETED", "FAILED", "PENDING_APPROVAL"
    #   resp.updated_at #=> Time
    #   resp.mpa_status.session_arn #=> String
    #   resp.mpa_status.status #=> String, one of "PENDING_APPROVAL", "APPROVED", "CANCELLED", "FAILED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetPrimaryEmailUpdateStatus AWS API Documentation
    #
    # @overload get_primary_email_update_status(params = {})
    # @param [Hash] params ({})
    def get_primary_email_update_status(params = {}, options = {})
      req = build_request(:get_primary_email_update_status, params)
      req.send_request(options)
    end

    # Retrieves the opt-in status of a particular Region.
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If you
    #   don't specify this parameter, it defaults to the Amazon Web Services
    #   account of the identity used to call the operation. To use this
    #   parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @option params [required, String] :region_name
    #   Specifies the Region-code for a given Region name (for example,
    #   `af-south-1`). This function will return the status of whatever Region
    #   you pass into this parameter.
    #
    # @return [Types::GetRegionOptStatusResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetRegionOptStatusResponse#region_name #region_name} => String
    #   * {Types::GetRegionOptStatusResponse#region_opt_status #region_opt_status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_region_opt_status({
    #     account_id: "AccountId",
    #     region_name: "RegionName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.region_name #=> String
    #   resp.region_opt_status #=> String, one of "ENABLED", "ENABLING", "DISABLING", "DISABLED", "ENABLED_BY_DEFAULT"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetRegionOptStatus AWS API Documentation
    #
    # @overload get_region_opt_status(params = {})
    # @param [Hash] params ({})
    def get_region_opt_status(params = {}, options = {})
      req = build_request(:get_region_opt_status, params)
      req.send_request(options)
    end

    # Lists all the Regions for a given account and their respective opt-in
    # statuses. Optionally, this list can be filtered by the
    # `region-opt-status-contains` parameter.
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If you
    #   don't specify this parameter, it defaults to the Amazon Web Services
    #   account of the identity used to call the operation. To use this
    #   parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @option params [Integer] :max_results
    #   The total number of items to return in the command’s output. If the
    #   total number of items available is more than the value specified, a
    #   `NextToken` is provided in the command’s output. To resume pagination,
    #   provide the `NextToken` value in the `starting-token` argument of a
    #   subsequent command. Do not use the `NextToken` response element
    #   directly outside of the Amazon Web Services CLI. For usage examples,
    #   see [Pagination][1] in the *Amazon Web Services Command Line Interface
    #   User Guide*.
    #
    #
    #
    #   [1]: http://docs.aws.amazon.com/cli/latest/userguide/pagination.html
    #
    # @option params [String] :next_token
    #   A token used to specify where to start paginating. This is the
    #   `NextToken` from a previously truncated response. For usage examples,
    #   see [Pagination][1] in the *Amazon Web Services Command Line Interface
    #   User Guide*.
    #
    #
    #
    #   [1]: http://docs.aws.amazon.com/cli/latest/userguide/pagination.html
    #
    # @option params [Array<String>] :region_opt_status_contains
    #   A list of Region statuses (Enabling, Enabled, Disabling, Disabled,
    #   Enabled\_by\_default) to use to filter the list of Regions for a given
    #   account. For example, passing in a value of ENABLING will only return
    #   a list of Regions with a Region status of ENABLING.
    #
    # @return [Types::ListRegionsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListRegionsResponse#next_token #next_token} => String
    #   * {Types::ListRegionsResponse#regions #regions} => Array&lt;Types::Region&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_regions({
    #     account_id: "AccountId",
    #     max_results: 1,
    #     next_token: "ListRegionsRequestNextTokenString",
    #     region_opt_status_contains: ["ENABLED"], # accepts ENABLED, ENABLING, DISABLING, DISABLED, ENABLED_BY_DEFAULT
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.regions #=> Array
    #   resp.regions[0].region_name #=> String
    #   resp.regions[0].region_opt_status #=> String, one of "ENABLED", "ENABLING", "DISABLING", "DISABLED", "ENABLED_BY_DEFAULT"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ListRegions AWS API Documentation
    #
    # @overload list_regions(params = {})
    # @param [Hash] params ({})
    def list_regions(params = {}, options = {})
      req = build_request(:list_regions, params)
      req.send_request(options)
    end

    # Updates the account name of the specified account. To use this API,
    # IAM principals must have the `account:PutAccountName` IAM permission.
    #
    # @option params [required, String] :account_name
    #   The name of the account.
    #
    # @option params [String] :account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_account_name({
    #     account_name: "AccountName", # required
    #     account_id: "AccountId",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutAccountName AWS API Documentation
    #
    # @overload put_account_name(params = {})
    # @param [Hash] params ({})
    def put_account_name(params = {}, options = {})
      req = build_request(:put_account_name, params)
      req.send_request(options)
    end

    # Modifies the specified alternate contact attached to an Amazon Web
    # Services account.
    #
    # For complete details about how to use the alternate contact
    # operations, see [Update the alternate contacts for your Amazon Web
    # Services account][1].
    #
    # <note markdown="1"> Before you can update the alternate contact information for an Amazon
    # Web Services account that is managed by Organizations, you must first
    # enable integration between Amazon Web Services Account Management and
    # Organizations. For more information, see [Enable trusted access for
    # Amazon Web Services Account Management][2].
    #
    #  </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html
    # [2]: https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html
    #
    # @option params [required, String] :name
    #   Specifies a name for the alternate contact.
    #
    # @option params [required, String] :title
    #   Specifies a title for the alternate contact.
    #
    # @option params [required, String] :email_address
    #   Specifies an email address for the alternate contact.
    #
    # @option params [required, String] :phone_number
    #   Specifies a phone number for the alternate contact.
    #
    # @option params [required, String] :alternate_contact_type
    #   Specifies which alternate contact you want to create or update.
    #
    # @option params [String] :account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_alternate_contact({
    #     name: "Name", # required
    #     title: "Title", # required
    #     email_address: "EmailAddress", # required
    #     phone_number: "PhoneNumber", # required
    #     alternate_contact_type: "BILLING", # required, accepts BILLING, OPERATIONS, SECURITY
    #     account_id: "AccountId",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutAlternateContact AWS API Documentation
    #
    # @overload put_alternate_contact(params = {})
    # @param [Hash] params ({})
    def put_alternate_contact(params = {}, options = {})
      req = build_request(:put_alternate_contact, params)
      req.send_request(options)
    end

    # Updates the primary contact information of an Amazon Web Services
    # account.
    #
    # Changing the phone number doesn't send a verification code. To verify
    # the new phone number, call SendPhoneNumberVerification.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html
    #
    # @option params [required, Types::ContactInformation] :contact_information
    #   Contains the details of the primary contact information associated
    #   with an Amazon Web Services account.
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If you
    #   don't specify this parameter, it defaults to the Amazon Web Services
    #   account of the identity used to call the operation. To use this
    #   parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated
    #   administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_contact_information({
    #     contact_information: { # required
    #       full_name: "FullName", # required
    #       address_line_1: "AddressLine", # required
    #       address_line_2: "AddressLine",
    #       address_line_3: "AddressLine",
    #       city: "City", # required
    #       state_or_region: "StateOrRegion",
    #       district_or_county: "DistrictOrCounty",
    #       postal_code: "PostalCode", # required
    #       country_code: "CountryCode", # required
    #       phone_number: "ContactInformationPhoneNumber", # required
    #       company_name: "CompanyName",
    #       website_url: "WebsiteUrl",
    #     },
    #     account_id: "AccountId",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutContactInformation AWS API Documentation
    #
    # @overload put_contact_information(params = {})
    # @param [Hash] params ({})
    def put_contact_information(params = {}, options = {})
      req = build_request(:put_contact_information, params)
      req.send_request(options)
    end

    # Enables multi-party approval for the calling management account, or
    # changes its approval team. The operation starts the required approval
    # sessions and returns an HTTP 202 response. The change takes effect
    # only after every session is approved.
    #
    # To enable multi-party approval, the new team must approve. To change
    # the team, both the new team and the currently associated team must
    # approve.
    #
    # Each approval session lasts 24 hours. If a session is rejected or
    # expires, the configuration doesn't change. The account can have only
    # one pending configuration request at a time.
    #
    # When multi-party approval isn't yet enabled, the request must come
    # from the root user of the management account.
    #
    # @option params [required, String] :mpa_approval_team_arn
    #   The Amazon Resource Name (ARN) of the multi-party approval team to
    #   associate with the account. The team must be an
    #   `AWS::MPA::ApprovalTeam` in the calling account, must be active, and
    #   must not be pending deletion. It must be different from the team that
    #   is currently associated with the account.
    #
    # @option params [required, String] :protected_actions_version
    #   The version of protected actions to apply to the account. When you
    #   enable multi-party approval, including when you re-enable it after
    #   removing it, you must specify the newest version (`V1`). When you
    #   change an existing configuration, you can keep the current version or
    #   move to a newer version. You can't move to an older version.
    #
    # @option params [String] :client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry a request with the same
    #   client token and the same parameters, the operation returns the result
    #   of the original request without an error and doesn't start new
    #   approval sessions. If you use the same client token with different
    #   parameters, the operation returns a `ConflictException`. Amazon Web
    #   Services SDKs generate a client token for you if you don't specify
    #   one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.**
    #
    # @option params [String] :requester_comment
    #   An optional comment, up to 200 characters, that the approvers see with
    #   the approval request. Use it to explain why you're making the change.
    #
    # @return [Types::PutMpaConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutMpaConfigurationResponse#current_team_session_arn #current_team_session_arn} => String
    #   * {Types::PutMpaConfigurationResponse#new_team_session_arn #new_team_session_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_mpa_configuration({
    #     mpa_approval_team_arn: "MpaApprovalTeamArn", # required
    #     protected_actions_version: "V1", # required, accepts V1
    #     client_token: "String",
    #     requester_comment: "RequesterComment",
    #   })
    #
    # @example Response structure
    #
    #   resp.current_team_session_arn #=> String
    #   resp.new_team_session_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutMpaConfiguration AWS API Documentation
    #
    # @overload put_mpa_configuration(params = {})
    # @param [Hash] params ({})
    def put_mpa_configuration(params = {}, options = {})
      req = build_request(:put_mpa_configuration, params)
      req.send_request(options)
    end

    # Sends a one-time passcode (OTP) by SMS to the primary contact phone
    # number that is currently associated with the specified Amazon Web
    # Services account, to begin verifying that phone number. You do not
    # supply a phone number in the request; the operation uses the number
    # currently on file for the account. To use this operation, you must
    # have the `account:SendPhoneNumberVerification` IAM permission. After
    # the code is delivered, call VerifyPhoneNumber with that code to
    # complete verification.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html
    #
    # @option params [String] :account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @return [Types::SendPhoneNumberVerificationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SendPhoneNumberVerificationResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.send_phone_number_verification({
    #     account_id: "AccountId",
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "PENDING", "VERIFIED", "UNVERIFIED", "NOT_SUPPORTED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/SendPhoneNumberVerification AWS API Documentation
    #
    # @overload send_phone_number_verification(params = {})
    # @param [Hash] params ({})
    def send_phone_number_verification(params = {}, options = {})
      req = build_request(:send_phone_number_verification, params)
      req.send_request(options)
    end

    # Starts the process to update the primary email address for the
    # specified account.
    #
    # @option params [String] :account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To use
    #   this parameter, the caller must be an identity in the [organization's
    #   management account][1] or a delegated administrator account. The
    #   specified account ID must be a member account in the same
    #   organization. The organization must have [all features enabled][2],
    #   and the organization must have [trusted access][3] enabled for the
    #   Account Management service, and optionally a [delegated admin][4]
    #   account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation applies to
    #   the calling account. Omitting `AccountId` is supported when the caller
    #   is the management account of an organization that has multi-party
    #   approval enabled.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @option params [required, String] :primary_email
    #   The new primary email address (also known as the root user email
    #   address) to use in the specified account.
    #
    # @return [Types::StartPrimaryEmailUpdateResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartPrimaryEmailUpdateResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_primary_email_update({
    #     account_id: "AccountId",
    #     primary_email: "PrimaryEmailAddress", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "PENDING", "ACCEPTED", "COMPLETED", "FAILED", "PENDING_APPROVAL"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/StartPrimaryEmailUpdate AWS API Documentation
    #
    # @overload start_primary_email_update(params = {})
    # @param [Hash] params ({})
    def start_primary_email_update(params = {}, options = {})
      req = build_request(:start_primary_email_update, params)
      req.send_request(options)
    end

    # Completes verification of the primary contact phone number for the
    # specified Amazon Web Services account by submitting the one-time
    # passcode (OTP) that was delivered by SendPhoneNumberVerification. You
    # do not supply a phone number in the request; the operation verifies
    # the number that the code was sent to. To use this operation, you must
    # have the `account:VerifyPhoneNumber` IAM permission.
    #
    # If the primary contact phone number changes after you call
    # SendPhoneNumberVerification, this operation returns a
    # `ConflictException`. Call SendPhoneNumberVerification again to send a
    # code to the current phone number. If the code is incorrect or has
    # expired, request a new code and try again.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html
    #
    # @option params [String] :account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #
    # @option params [required, String] :otp
    #   The one-time passcode (OTP) that was sent by SMS to the account's
    #   primary contact phone number by a call to SendPhoneNumberVerification.
    #   The code expires 5 minutes after it is sent. If you call
    #   SendPhoneNumberVerification again, codes that were sent earlier no
    #   longer work.
    #
    # @return [Types::VerifyPhoneNumberResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::VerifyPhoneNumberResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.verify_phone_number({
    #     account_id: "AccountId",
    #     otp: "Otp", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "PENDING", "VERIFIED", "UNVERIFIED", "NOT_SUPPORTED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/VerifyPhoneNumber AWS API Documentation
    #
    # @overload verify_phone_number(params = {})
    # @param [Hash] params ({})
    def verify_phone_number(params = {}, options = {})
      req = build_request(:verify_phone_number, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::Account')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-account'
      context[:gem_version] = '1.81.0'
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
