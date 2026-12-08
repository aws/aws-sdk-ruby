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

module Aws::S3Tables
  # An API client for S3Tables.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::S3Tables::Client.new(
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

    @identifier = :s3tables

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
    add_plugin(Aws::S3Tables::Plugins::Endpoints)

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
    #   @option options [Aws::S3Tables::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::S3Tables::EndpointParameters`.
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

    # Completes the migration of a table. The table's most recent migration
    # must be in the `succeeded`, `failed` or `cancelled` state. After you
    # complete the migration, you can't sync the table again, and you can
    # write to and maintain the table as you do any other table: compaction
    # starts, and unreferenced file removal follows the table bucket's
    # configuration. You can't undo this operation. Calling it again for
    # the same table returns a `ConflictException`.
    #
    # Permissions
    # : * You must have the `s3tables:CompleteTableMigration` permission to
    #     use this operation.
    #
    #   ^
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the migrated table to complete the
    #   migration of.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.complete_table_migration({
    #     table_arn: "TableARN", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/CompleteTableMigration AWS API Documentation
    #
    # @overload complete_table_migration(params = {})
    # @param [Hash] params ({})
    def complete_table_migration(params = {}, options = {})
      req = build_request(:complete_table_migration, params)
      req.send_request(options)
    end

    # Creates a namespace. A namespace is a logical grouping of tables
    # within your table bucket, which you can use to organize tables. For
    # more information, see [Create a namespace][1] in the *Amazon Simple
    # Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:CreateNamespace` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace-create.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket to create the
    #   namespace in.
    #
    # @option params [required, Array<String>] :namespace
    #   A name for the namespace.
    #
    # @return [Types::CreateNamespaceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateNamespaceResponse#table_bucket_arn #table_bucket_arn} => String
    #   * {Types::CreateNamespaceResponse#namespace #namespace} => Array&lt;String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_namespace({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: ["NamespaceName"], # required
    #   })
    #
    # @example Response structure
    #
    #   resp.table_bucket_arn #=> String
    #   resp.namespace #=> Array
    #   resp.namespace[0] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/CreateNamespace AWS API Documentation
    #
    # @overload create_namespace(params = {})
    # @param [Hash] params ({})
    def create_namespace(params = {}, options = {})
      req = build_request(:create_namespace, params)
      req.send_request(options)
    end

    # Creates a new table associated with the given namespace in a table
    # bucket. For more information, see [Creating an Amazon S3 table][1] in
    # the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    # : * You must have the `s3tables:CreateTable` permission to use this
    #     operation.
    #
    #   * If you use this operation with the optional `metadata` request
    #     parameter you must have the `s3tables:PutTableData` permission.
    #
    #   * If you use this operation with the optional
    #     `encryptionConfiguration` request parameter you must have the
    #     `s3tables:PutTableEncryption` permission.
    #
    #   * If you use this operation with the `storageClassConfiguration`
    #     request parameter, you must have the
    #     `s3tables:PutTableStorageClass` permission.
    #
    #   * To create a table with tags, you must have the
    #     `s3tables:TagResource` permission in addition to
    #     `s3tables:CreateTable` permission.
    #
    #   <note markdown="1"> Additionally, If you choose SSE-KMS encryption you must grant the S3
    #   Tables maintenance principal access to your KMS key. For more
    #   information, see [Permissions requirements for S3 Tables SSE-KMS
    #   encryption][2].
    #
    #    </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-create.html
    # [2]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket to create the table
    #   in.
    #
    # @option params [required, String] :namespace
    #   The namespace to associated with the table.
    #
    # @option params [required, String] :name
    #   The name for the table.
    #
    # @option params [required, String] :format
    #   The format for the table.
    #
    # @option params [Types::TableMetadata] :metadata
    #   The metadata for the table.
    #
    # @option params [Types::EncryptionConfiguration] :encryption_configuration
    #   The encryption configuration to use for the table. This configuration
    #   specifies the encryption algorithm and, if using SSE-KMS, the KMS key
    #   to use for encrypting the table.
    #
    #   <note markdown="1"> If you choose SSE-KMS encryption you must grant the S3 Tables
    #   maintenance principal access to your KMS key. For more information,
    #   see [Permissions requirements for S3 Tables SSE-KMS encryption][1].
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html
    #
    # @option params [Types::StorageClassConfiguration] :storage_class_configuration
    #   The storage class configuration for the table. If not specified, the
    #   table inherits the storage class configuration from its table bucket.
    #   Specify this parameter to override the bucket's default storage class
    #   for this table.
    #
    # @option params [Hash<String,String>] :tags
    #   A map of user-defined tags that you would like to apply to the table
    #   that you are creating. A tag is a key-value pair that you apply to
    #   your resources. Tags can help you organize, track costs for, and
    #   control access to resources. For more information, see [Tagging for
    #   cost allocation or attribute-based access control (ABAC)][1].
    #
    #   <note markdown="1"> You must have the `s3tables:TagResource` permission in addition to
    #   `s3tables:CreateTable` permission to create a table with tags.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #
    # @return [Types::CreateTableResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTableResponse#table_arn #table_arn} => String
    #   * {Types::CreateTableResponse#version_token #version_token} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_table({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #     format: "ICEBERG", # required, accepts ICEBERG
    #     metadata: {
    #       iceberg: {
    #         schema: {
    #           fields: [ # required
    #             {
    #               id: 1,
    #               name: "String", # required
    #               type: "String", # required
    #               required: false,
    #             },
    #           ],
    #         },
    #         schema_v2: {
    #           type: "struct", # required, accepts struct
    #           fields: [ # required
    #             {
    #               id: 1, # required
    #               name: "String", # required
    #               type: { # required
    #               },
    #               required: false, # required
    #               doc: "String",
    #             },
    #           ],
    #           schema_id: 1,
    #           identifier_field_ids: [1],
    #         },
    #         partition_spec: {
    #           fields: [ # required
    #             {
    #               source_id: 1, # required
    #               transform: "String", # required
    #               name: "String", # required
    #               field_id: 1,
    #             },
    #           ],
    #           spec_id: 1,
    #         },
    #         write_order: {
    #           order_id: 1, # required
    #           fields: [ # required
    #             {
    #               source_id: 1, # required
    #               transform: "String", # required
    #               direction: "asc", # required, accepts asc, desc
    #               null_order: "nulls-first", # required, accepts nulls-first, nulls-last
    #             },
    #           ],
    #         },
    #         properties: {
    #           "String" => "String",
    #         },
    #       },
    #     },
    #     encryption_configuration: {
    #       sse_algorithm: "AES256", # required, accepts AES256, aws:kms
    #       kms_key_arn: "EncryptionConfigurationKmsKeyArnString",
    #     },
    #     storage_class_configuration: {
    #       storage_class: "STANDARD", # required, accepts STANDARD, INTELLIGENT_TIERING
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.table_arn #=> String
    #   resp.version_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/CreateTable AWS API Documentation
    #
    # @overload create_table(params = {})
    # @param [Hash] params ({})
    def create_table(params = {}, options = {})
      req = build_request(:create_table, params)
      req.send_request(options)
    end

    # Creates a table bucket. For more information, see [Creating a table
    # bucket][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    # : * You must have the `s3tables:CreateTableBucket` permission to use
    #     this operation.
    #
    #   * If you use this operation with the optional
    #     `encryptionConfiguration` parameter you must have the
    #     `s3tables:PutTableBucketEncryption` permission.
    #
    #   * If you use this operation with the `storageClassConfiguration`
    #     request parameter, you must have the
    #     `s3tables:PutTableBucketStorageClass` permission.
    #
    #   * To create a table bucket with tags, you must have the
    #     `s3tables:TagResource` permission in addition to
    #     `s3tables:CreateTableBucket` permission.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-create.html
    #
    # @option params [required, String] :name
    #   The name for the table bucket.
    #
    # @option params [Types::EncryptionConfiguration] :encryption_configuration
    #   The encryption configuration to use for the table bucket. This
    #   configuration specifies the default encryption settings that will be
    #   applied to all tables created in this bucket unless overridden at the
    #   table level. The configuration includes the encryption algorithm and,
    #   if using SSE-KMS, the KMS key to use.
    #
    # @option params [Types::StorageClassConfiguration] :storage_class_configuration
    #   The default storage class configuration for the table bucket. This
    #   configuration will be applied to all new tables created in this bucket
    #   unless overridden at the table level. If not specified, the service
    #   default storage class will be used.
    #
    # @option params [Hash<String,String>] :tags
    #   A map of user-defined tags that you would like to apply to the table
    #   bucket that you are creating. A tag is a key-value pair that you apply
    #   to your resources. Tags can help you organize and control access to
    #   resources. For more information, see [Tagging for cost allocation or
    #   attribute-based access control (ABAC)][1].
    #
    #   <note markdown="1"> You must have the `s3tables:TagResource` permission in addition to
    #   `s3tables:CreateTableBucket` permisson to create a table bucket with
    #   tags.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #
    # @return [Types::CreateTableBucketResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateTableBucketResponse#arn #arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_table_bucket({
    #     name: "TableBucketName", # required
    #     encryption_configuration: {
    #       sse_algorithm: "AES256", # required, accepts AES256, aws:kms
    #       kms_key_arn: "EncryptionConfigurationKmsKeyArnString",
    #     },
    #     storage_class_configuration: {
    #       storage_class: "STANDARD", # required, accepts STANDARD, INTELLIGENT_TIERING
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/CreateTableBucket AWS API Documentation
    #
    # @overload create_table_bucket(params = {})
    # @param [Hash] params ({})
    def create_table_bucket(params = {}, options = {})
      req = build_request(:create_table_bucket, params)
      req.send_request(options)
    end

    # Deletes a namespace. For more information, see [Delete a namespace][1]
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteNamespace` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace-delete.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket associated with the
    #   namespace.
    #
    # @option params [required, String] :namespace
    #   The name of the namespace.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_namespace({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteNamespace AWS API Documentation
    #
    # @overload delete_namespace(params = {})
    # @param [Hash] params ({})
    def delete_namespace(params = {}, options = {})
      req = build_request(:delete_namespace, params)
      req.send_request(options)
    end

    # Deletes an Amazon S3 Storage Lens for Tables configuration. Send the
    # request to the configuration's home Region. For more information, see
    # [Gaining visibility into your S3 Tables storage activity and usage
    # with Amazon S3 Storage Lens for Tables][1] in the *Amazon Simple
    # Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteStorageLensConfiguration`
    #   permission to use this operation. For more information, see [Setting
    #   Amazon S3 Storage Lens for Tables permissions][2] in the *Amazon
    #   Simple Storage Service User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html
    # [2]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html
    #
    # @option params [required, String] :storage_lens_id
    #   The ID of the S3 Storage Lens configuration.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_storage_lens_configuration({
    #     storage_lens_id: "StorageLensConfigurationId", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteStorageLensConfiguration AWS API Documentation
    #
    # @overload delete_storage_lens_configuration(params = {})
    # @param [Hash] params ({})
    def delete_storage_lens_configuration(params = {}, options = {})
      req = build_request(:delete_storage_lens_configuration, params)
      req.send_request(options)
    end

    # Deletes a table. For more information, see [Deleting an Amazon S3
    # table][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTable` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-delete.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket that contains the
    #   table.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @option params [String] :version_token
    #   The version token of the table.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #     version_token: "VersionToken",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTable AWS API Documentation
    #
    # @overload delete_table(params = {})
    # @param [Hash] params ({})
    def delete_table(params = {}, options = {})
      req = build_request(:delete_table, params)
      req.send_request(options)
    end

    # Deletes a table bucket. For more information, see [Deleting a table
    # bucket][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTableBucket` permission to use
    #   this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-delete.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table_bucket({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTableBucket AWS API Documentation
    #
    # @overload delete_table_bucket(params = {})
    # @param [Hash] params ({})
    def delete_table_bucket(params = {}, options = {})
      req = build_request(:delete_table_bucket, params)
      req.send_request(options)
    end

    # Deletes the encryption configuration for a table bucket.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTableBucketEncryption` permission
    #   to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table_bucket_encryption({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTableBucketEncryption AWS API Documentation
    #
    # @overload delete_table_bucket_encryption(params = {})
    # @param [Hash] params ({})
    def delete_table_bucket_encryption(params = {}, options = {})
      req = build_request(:delete_table_bucket_encryption, params)
      req.send_request(options)
    end

    # Deletes the metrics configuration for a table bucket.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTableBucketMetricsConfiguration`
    #   permission to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table_bucket_metrics_configuration({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTableBucketMetricsConfiguration AWS API Documentation
    #
    # @overload delete_table_bucket_metrics_configuration(params = {})
    # @param [Hash] params ({})
    def delete_table_bucket_metrics_configuration(params = {}, options = {})
      req = build_request(:delete_table_bucket_metrics_configuration, params)
      req.send_request(options)
    end

    # Deletes a table bucket policy. For more information, see [Deleting a
    # table bucket policy][1] in the *Amazon Simple Storage Service User
    # Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTableBucketPolicy` permission to
    #   use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-delete
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table_bucket_policy({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTableBucketPolicy AWS API Documentation
    #
    # @overload delete_table_bucket_policy(params = {})
    # @param [Hash] params ({})
    def delete_table_bucket_policy(params = {}, options = {})
      req = build_request(:delete_table_bucket_policy, params)
      req.send_request(options)
    end

    # Deletes the replication configuration for a table bucket. After
    # deletion, new table updates will no longer be replicated to
    # destination buckets, though existing replicated tables will remain in
    # destination buckets.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTableBucketReplication` permission
    #   to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [String] :version_token
    #   A version token from a previous GetTableBucketReplication call. Use
    #   this token to ensure you're deleting the expected version of the
    #   configuration.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table_bucket_replication({
    #     table_bucket_arn: "TableBucketARN", # required
    #     version_token: "VersionToken",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTableBucketReplication AWS API Documentation
    #
    # @overload delete_table_bucket_replication(params = {})
    # @param [Hash] params ({})
    def delete_table_bucket_replication(params = {}, options = {})
      req = build_request(:delete_table_bucket_replication, params)
      req.send_request(options)
    end

    # Deletes a table policy. For more information, see [Deleting a table
    # policy][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTablePolicy` permission to use
    #   this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-delete
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket that contains the
    #   table.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The table name.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table_policy({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTablePolicy AWS API Documentation
    #
    # @overload delete_table_policy(params = {})
    # @param [Hash] params ({})
    def delete_table_policy(params = {}, options = {})
      req = build_request(:delete_table_policy, params)
      req.send_request(options)
    end

    # Deletes the replication configuration for a specific table. After
    # deletion, new updates to this table will no longer be replicated to
    # destination tables, though existing replicated copies will remain in
    # destination buckets.
    #
    # Permissions
    #
    # : You must have the `s3tables:DeleteTableReplication` permission to
    #   use this operation.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table.
    #
    # @option params [required, String] :version_token
    #   A version token from a previous GetTableReplication call. Use this
    #   token to ensure you're deleting the expected version of the
    #   configuration.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_table_replication({
    #     table_arn: "TableARN", # required
    #     version_token: "String", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DeleteTableReplication AWS API Documentation
    #
    # @overload delete_table_replication(params = {})
    # @param [Hash] params ({})
    def delete_table_replication(params = {}, options = {})
      req = build_request(:delete_table_replication, params)
      req.send_request(options)
    end

    # Disassociates a replica table from replication, making it a standalone
    # writable table. Any in-progress replication to the table stops, and
    # in-flight commits fail without being committed to the table.
    # Disassociating a table from replication is permanent and can't be
    # reversed.
    #
    # You can only disassociate a replica table. If you call this operation
    # on a table that isn't a replica table, including a table that you
    # have already disassociated, the request fails.
    #
    # After you disassociate a table from replication, you can write to the
    # table as you do any other table. `GetTable` no longer returns
    # `managedByService` and `managedTableInformation` for the table, and
    # `ListTables` no longer returns `managedByService` for it. On the
    # source table, `GetTableReplicationStatus` reports a failure for this
    # destination the next time replication to it is attempted.
    #
    # Disassociating a table from replication doesn't change its
    # maintenance configuration. Review the maintenance settings of the
    # table, such as compaction, after you disassociate it.
    #
    # Permissions
    #
    # : You must have the `s3tables:DisassociateTableReplication` permission
    #   to use this operation.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the replica table to disassociate
    #   from replication.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.disassociate_table_replication({
    #     table_arn: "TableARN", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/DisassociateTableReplication AWS API Documentation
    #
    # @overload disassociate_table_replication(params = {})
    # @param [Hash] params ({})
    def disassociate_table_replication(params = {}, options = {})
      req = build_request(:disassociate_table_replication, params)
      req.send_request(options)
    end

    # Gets the current state of a table's channel in Amazon S3 Tables.
    #
    # The operation returns the following information about the channel:
    #
    # * The state of the channel
    #
    # * The approximate number of rows that the channel has buffered and not
    #   yet committed to the table
    #
    # * An error code and a message that describe the error, if an error
    #   blocks commits
    #
    # The default channel is created the first time that `PutRows` writes to
    # the table. Until then, `GetChannel` fails with a `NotFoundException`
    # error.
    #
    # Permissions
    #
    # : To use this operation, you must have the `s3tables:GetChannel`
    #   permission on the table.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table that the channel belongs
    #   to.
    #
    # @option params [String] :channel_id
    #   The identifier of the channel whose state you want to get. If you
    #   don't specify a channel, the operation uses `default`. Only `default`
    #   is supported.
    #
    # @return [Types::GetChannelResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetChannelResponse#state #state} => String
    #   * {Types::GetChannelResponse#approximate_number_of_buffered_rows #approximate_number_of_buffered_rows} => Integer
    #   * {Types::GetChannelResponse#error_code #error_code} => String
    #   * {Types::GetChannelResponse#error_message #error_message} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_channel({
    #     table_arn: "TableARN", # required
    #     channel_id: "ChannelId",
    #   })
    #
    # @example Response structure
    #
    #   resp.state #=> String, one of "active", "failing"
    #   resp.approximate_number_of_buffered_rows #=> Integer
    #   resp.error_code #=> String, one of "kms_key_disabled", "kms_access_denied", "kms_key_not_found"
    #   resp.error_message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetChannel AWS API Documentation
    #
    # @overload get_channel(params = {})
    # @param [Hash] params ({})
    def get_channel(params = {}, options = {})
      req = build_request(:get_channel, params)
      req.send_request(options)
    end

    # Gets details about a namespace. For more information, see [Table
    # namespaces][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetNamespace` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, String] :namespace
    #   The name of the namespace.
    #
    # @return [Types::GetNamespaceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetNamespaceResponse#namespace #namespace} => Array&lt;String&gt;
    #   * {Types::GetNamespaceResponse#created_at #created_at} => Time
    #   * {Types::GetNamespaceResponse#created_by #created_by} => String
    #   * {Types::GetNamespaceResponse#owner_account_id #owner_account_id} => String
    #   * {Types::GetNamespaceResponse#namespace_id #namespace_id} => String
    #   * {Types::GetNamespaceResponse#table_bucket_id #table_bucket_id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_namespace({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.namespace #=> Array
    #   resp.namespace[0] #=> String
    #   resp.created_at #=> Time
    #   resp.created_by #=> String
    #   resp.owner_account_id #=> String
    #   resp.namespace_id #=> String
    #   resp.table_bucket_id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetNamespace AWS API Documentation
    #
    # @overload get_namespace(params = {})
    # @param [Hash] params ({})
    def get_namespace(params = {}, options = {})
      req = build_request(:get_namespace, params)
      req.send_request(options)
    end

    # Gets an Amazon S3 Storage Lens for Tables configuration. Send the
    # request to the configuration's home Region. For more information, see
    # [Gaining visibility into your S3 Tables storage activity and usage
    # with Amazon S3 Storage Lens for Tables][1] in the *Amazon Simple
    # Storage Service User Guide*. For a complete list of S3 Storage Lens
    # for Tables metrics, see [Amazon S3 Storage Lens for Tables metrics
    # glossary][2] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetStorageLensConfiguration` permission
    #   to use this operation. For more information, see [Setting Amazon S3
    #   Storage Lens for Tables permissions][3] in the *Amazon Simple
    #   Storage Service User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html
    # [2]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-metrics-glossary.html
    # [3]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html
    #
    # @option params [required, String] :storage_lens_id
    #   The ID of the S3 Storage Lens configuration.
    #
    # @return [Types::GetStorageLensConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetStorageLensConfigurationResponse#storage_lens_configuration #storage_lens_configuration} => Types::StorageLensConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_storage_lens_configuration({
    #     storage_lens_id: "StorageLensConfigurationId", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.storage_lens_configuration.id #=> String
    #   resp.storage_lens_configuration.advanced_metrics_categories #=> Array
    #   resp.storage_lens_configuration.advanced_metrics_categories[0] #=> String, one of "ActivityMetrics", "MaintenanceMetrics", "StorageMetrics"
    #   resp.storage_lens_configuration.include.table_buckets #=> Array
    #   resp.storage_lens_configuration.include.table_buckets[0] #=> String
    #   resp.storage_lens_configuration.include.regions #=> Array
    #   resp.storage_lens_configuration.include.regions[0] #=> String
    #   resp.storage_lens_configuration.exclude.table_buckets #=> Array
    #   resp.storage_lens_configuration.exclude.table_buckets[0] #=> String
    #   resp.storage_lens_configuration.exclude.regions #=> Array
    #   resp.storage_lens_configuration.exclude.regions[0] #=> String
    #   resp.storage_lens_configuration.data_export.cloud_watch_metrics.is_enabled #=> Boolean
    #   resp.storage_lens_configuration.data_export.s3_bucket_destination.format #=> String, one of "CSV", "Parquet"
    #   resp.storage_lens_configuration.data_export.s3_bucket_destination.output_schema_version #=> String, one of "V_1"
    #   resp.storage_lens_configuration.data_export.s3_bucket_destination.account_id #=> String
    #   resp.storage_lens_configuration.data_export.s3_bucket_destination.arn #=> String
    #   resp.storage_lens_configuration.data_export.s3_bucket_destination.prefix #=> String
    #   resp.storage_lens_configuration.data_export.s3_bucket_destination.encryption.sse_algorithm #=> String, one of "AES256", "aws:kms"
    #   resp.storage_lens_configuration.data_export.s3_bucket_destination.encryption.kms_key_arn #=> String
    #   resp.storage_lens_configuration.data_export.storage_lens_table_destination.is_enabled #=> Boolean
    #   resp.storage_lens_configuration.data_export.storage_lens_table_destination.encryption.sse_algorithm #=> String, one of "AES256", "aws:kms"
    #   resp.storage_lens_configuration.data_export.storage_lens_table_destination.encryption.kms_key_arn #=> String
    #   resp.storage_lens_configuration.is_enabled #=> Boolean
    #   resp.storage_lens_configuration.aws_org.arn #=> String
    #   resp.storage_lens_configuration.storage_lens_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetStorageLensConfiguration AWS API Documentation
    #
    # @overload get_storage_lens_configuration(params = {})
    # @param [Hash] params ({})
    def get_storage_lens_configuration(params = {}, options = {})
      req = build_request(:get_storage_lens_configuration, params)
      req.send_request(options)
    end

    # Gets details about a table. For more information, see [S3 Tables][1]
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTable` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html
    #
    # @option params [String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket associated with the
    #   table.
    #
    # @option params [String] :namespace
    #   The name of the namespace the table is associated with.
    #
    # @option params [String] :name
    #   The name of the table.
    #
    # @option params [String] :table_arn
    #   The Amazon Resource Name (ARN) of the table.
    #
    # @return [Types::GetTableResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableResponse#name #name} => String
    #   * {Types::GetTableResponse#type #type} => String
    #   * {Types::GetTableResponse#table_arn #table_arn} => String
    #   * {Types::GetTableResponse#namespace #namespace} => Array&lt;String&gt;
    #   * {Types::GetTableResponse#namespace_id #namespace_id} => String
    #   * {Types::GetTableResponse#version_token #version_token} => String
    #   * {Types::GetTableResponse#metadata_location #metadata_location} => String
    #   * {Types::GetTableResponse#warehouse_location #warehouse_location} => String
    #   * {Types::GetTableResponse#created_at #created_at} => Time
    #   * {Types::GetTableResponse#created_by #created_by} => String
    #   * {Types::GetTableResponse#managed_by_service #managed_by_service} => String
    #   * {Types::GetTableResponse#modified_at #modified_at} => Time
    #   * {Types::GetTableResponse#modified_by #modified_by} => String
    #   * {Types::GetTableResponse#owner_account_id #owner_account_id} => String
    #   * {Types::GetTableResponse#format #format} => String
    #   * {Types::GetTableResponse#table_bucket_id #table_bucket_id} => String
    #   * {Types::GetTableResponse#managed_table_information #managed_table_information} => Types::ManagedTableInformation
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table({
    #     table_bucket_arn: "TableBucketARN",
    #     namespace: "NamespaceName",
    #     name: "TableName",
    #     table_arn: "TableARN",
    #   })
    #
    # @example Response structure
    #
    #   resp.name #=> String
    #   resp.type #=> String, one of "customer", "aws"
    #   resp.table_arn #=> String
    #   resp.namespace #=> Array
    #   resp.namespace[0] #=> String
    #   resp.namespace_id #=> String
    #   resp.version_token #=> String
    #   resp.metadata_location #=> String
    #   resp.warehouse_location #=> String
    #   resp.created_at #=> Time
    #   resp.created_by #=> String
    #   resp.managed_by_service #=> String
    #   resp.modified_at #=> Time
    #   resp.modified_by #=> String
    #   resp.owner_account_id #=> String
    #   resp.format #=> String, one of "ICEBERG"
    #   resp.table_bucket_id #=> String
    #   resp.managed_table_information.replication_information.source_table_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTable AWS API Documentation
    #
    # @overload get_table(params = {})
    # @param [Hash] params ({})
    def get_table(params = {}, options = {})
      req = build_request(:get_table, params)
      req.send_request(options)
    end

    # Gets details on a table bucket. For more information, see [Viewing
    # details about an Amazon S3 table bucket][1] in the *Amazon Simple
    # Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucket` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-details.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Types::GetTableBucketResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketResponse#arn #arn} => String
    #   * {Types::GetTableBucketResponse#name #name} => String
    #   * {Types::GetTableBucketResponse#owner_account_id #owner_account_id} => String
    #   * {Types::GetTableBucketResponse#created_at #created_at} => Time
    #   * {Types::GetTableBucketResponse#table_bucket_id #table_bucket_id} => String
    #   * {Types::GetTableBucketResponse#type #type} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.arn #=> String
    #   resp.name #=> String
    #   resp.owner_account_id #=> String
    #   resp.created_at #=> Time
    #   resp.table_bucket_id #=> String
    #   resp.type #=> String, one of "customer", "aws"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucket AWS API Documentation
    #
    # @overload get_table_bucket(params = {})
    # @param [Hash] params ({})
    def get_table_bucket(params = {}, options = {})
      req = build_request(:get_table_bucket, params)
      req.send_request(options)
    end

    # Gets the encryption configuration for a table bucket.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucketEncryption` permission to
    #   use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Types::GetTableBucketEncryptionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketEncryptionResponse#encryption_configuration #encryption_configuration} => Types::EncryptionConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket_encryption({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.encryption_configuration.sse_algorithm #=> String, one of "AES256", "aws:kms"
    #   resp.encryption_configuration.kms_key_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucketEncryption AWS API Documentation
    #
    # @overload get_table_bucket_encryption(params = {})
    # @param [Hash] params ({})
    def get_table_bucket_encryption(params = {}, options = {})
      req = build_request(:get_table_bucket_encryption, params)
      req.send_request(options)
    end

    # Gets the server access logging configuration for a table bucket. For
    # more information, see [Server access logging for table buckets][1] in
    # the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucketLogging` permission to use
    #   this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-server-logs.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Types::GetTableBucketLoggingResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketLoggingResponse#table_bucket_logging_status #table_bucket_logging_status} => Types::TableBucketLoggingStatus
    #
    #
    # @example Example: To get the server access logging configuration of a table bucket
    #
    #   # The following example gets the server access logging configuration of a table bucket that has logging enabled.
    #
    #   resp = client.get_table_bucket_logging({
    #     table_bucket_arn: "arn:aws:s3tables:us-east-1:111122223333:bucket/amzn-s3-demo-table-bucket", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     table_bucket_logging_status: {
    #       logging_enabled: {
    #         target_bucket: "amzn-s3-demo-destination-bucket", 
    #         target_object_key_format: {
    #           partitioned_prefix: {
    #             partition_date_source: "EventTime", 
    #           }, 
    #         }, 
    #         target_prefix: "logs/", 
    #       }, 
    #     }, 
    #   }
    #
    # @example Example: To get the server access logging configuration of a table bucket that has logging disabled
    #
    #   # The following example gets the server access logging configuration of a table bucket that has logging disabled. The
    #   # response has an empty logging status.
    #
    #   resp = client.get_table_bucket_logging({
    #     table_bucket_arn: "arn:aws:s3tables:us-east-1:111122223333:bucket/amzn-s3-demo-table-bucket", 
    #   })
    #
    #   resp.to_h outputs the following:
    #   {
    #     table_bucket_logging_status: {
    #     }, 
    #   }
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket_logging({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.table_bucket_logging_status.logging_enabled.target_bucket #=> String
    #   resp.table_bucket_logging_status.logging_enabled.target_prefix #=> String
    #   resp.table_bucket_logging_status.logging_enabled.target_object_key_format.partitioned_prefix.partition_date_source #=> String, one of "EventTime", "DeliveryTime"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucketLogging AWS API Documentation
    #
    # @overload get_table_bucket_logging(params = {})
    # @param [Hash] params ({})
    def get_table_bucket_logging(params = {}, options = {})
      req = build_request(:get_table_bucket_logging, params)
      req.send_request(options)
    end

    # Gets details about a maintenance configuration for a given table
    # bucket. For more information, see [Amazon S3 table bucket
    # maintenance][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucketMaintenanceConfiguration`
    #   permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-table-buckets-maintenance.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket associated with the
    #   maintenance configuration.
    #
    # @return [Types::GetTableBucketMaintenanceConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketMaintenanceConfigurationResponse#table_bucket_arn #table_bucket_arn} => String
    #   * {Types::GetTableBucketMaintenanceConfigurationResponse#configuration #configuration} => Hash&lt;String,Types::TableBucketMaintenanceConfigurationValue&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket_maintenance_configuration({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.table_bucket_arn #=> String
    #   resp.configuration #=> Hash
    #   resp.configuration["TableBucketMaintenanceType"].status #=> String, one of "enabled", "disabled"
    #   resp.configuration["TableBucketMaintenanceType"].settings.iceberg_unreferenced_file_removal.unreferenced_days #=> Integer
    #   resp.configuration["TableBucketMaintenanceType"].settings.iceberg_unreferenced_file_removal.non_current_days #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucketMaintenanceConfiguration AWS API Documentation
    #
    # @overload get_table_bucket_maintenance_configuration(params = {})
    # @param [Hash] params ({})
    def get_table_bucket_maintenance_configuration(params = {}, options = {})
      req = build_request(:get_table_bucket_maintenance_configuration, params)
      req.send_request(options)
    end

    # Gets the metrics configuration for a table bucket.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucketMetricsConfiguration`
    #   permission to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Types::GetTableBucketMetricsConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketMetricsConfigurationResponse#table_bucket_arn #table_bucket_arn} => String
    #   * {Types::GetTableBucketMetricsConfigurationResponse#id #id} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket_metrics_configuration({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.table_bucket_arn #=> String
    #   resp.id #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucketMetricsConfiguration AWS API Documentation
    #
    # @overload get_table_bucket_metrics_configuration(params = {})
    # @param [Hash] params ({})
    def get_table_bucket_metrics_configuration(params = {}, options = {})
      req = build_request(:get_table_bucket_metrics_configuration, params)
      req.send_request(options)
    end

    # Gets details about a table bucket policy. For more information, see
    # [Viewing a table bucket policy][1] in the *Amazon Simple Storage
    # Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucketPolicy` permission to use
    #   this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-get
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Types::GetTableBucketPolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketPolicyResponse#resource_policy #resource_policy} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket_policy({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_policy #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucketPolicy AWS API Documentation
    #
    # @overload get_table_bucket_policy(params = {})
    # @param [Hash] params ({})
    def get_table_bucket_policy(params = {}, options = {})
      req = build_request(:get_table_bucket_policy, params)
      req.send_request(options)
    end

    # Retrieves the replication configuration for a table bucket.This
    # operation returns the IAM role, `versionToken`, and replication rules
    # that define how tables in this bucket are replicated to other buckets.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucketReplication` permission to
    #   use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Types::GetTableBucketReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketReplicationResponse#version_token #version_token} => String
    #   * {Types::GetTableBucketReplicationResponse#configuration #configuration} => Types::TableBucketReplicationConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket_replication({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.version_token #=> String
    #   resp.configuration.role #=> String
    #   resp.configuration.rules #=> Array
    #   resp.configuration.rules[0].destinations #=> Array
    #   resp.configuration.rules[0].destinations[0].destination_table_bucket_arn #=> String
    #   resp.configuration.rules[0].destinations[0].metrics.status #=> String, one of "enabled", "disabled"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucketReplication AWS API Documentation
    #
    # @overload get_table_bucket_replication(params = {})
    # @param [Hash] params ({})
    def get_table_bucket_replication(params = {}, options = {})
      req = build_request(:get_table_bucket_replication, params)
      req.send_request(options)
    end

    # Retrieves the storage class configuration for a specific table. This
    # allows you to view the storage class settings that apply to an
    # individual table, which may differ from the table bucket's default
    # configuration.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableBucketStorageClass` permission
    #   to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Types::GetTableBucketStorageClassResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableBucketStorageClassResponse#storage_class_configuration #storage_class_configuration} => Types::StorageClassConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_bucket_storage_class({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.storage_class_configuration.storage_class #=> String, one of "STANDARD", "INTELLIGENT_TIERING"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableBucketStorageClass AWS API Documentation
    #
    # @overload get_table_bucket_storage_class(params = {})
    # @param [Hash] params ({})
    def get_table_bucket_storage_class(params = {}, options = {})
      req = build_request(:get_table_bucket_storage_class, params)
      req.send_request(options)
    end

    # Gets the encryption configuration for a table.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableEncryption` permission to use
    #   this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket containing the
    #   table.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @return [Types::GetTableEncryptionResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableEncryptionResponse#encryption_configuration #encryption_configuration} => Types::EncryptionConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_encryption({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.encryption_configuration.sse_algorithm #=> String, one of "AES256", "aws:kms"
    #   resp.encryption_configuration.kms_key_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableEncryption AWS API Documentation
    #
    # @overload get_table_encryption(params = {})
    # @param [Hash] params ({})
    def get_table_encryption(params = {}, options = {})
      req = build_request(:get_table_encryption, params)
      req.send_request(options)
    end

    # Gets details about the maintenance configuration of a table. For more
    # information, see [S3 Tables maintenance][1] in the *Amazon Simple
    # Storage Service User Guide*.
    #
    # Permissions
    # : * You must have the `s3tables:GetTableMaintenanceConfiguration`
    #     permission to use this operation.
    #
    #   * You must have the `s3tables:GetTableData` permission to use set
    #     the compaction strategy to `sort` or `zorder`.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @return [Types::GetTableMaintenanceConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableMaintenanceConfigurationResponse#table_arn #table_arn} => String
    #   * {Types::GetTableMaintenanceConfigurationResponse#configuration #configuration} => Hash&lt;String,Types::TableMaintenanceConfigurationValue&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_maintenance_configuration({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.table_arn #=> String
    #   resp.configuration #=> Hash
    #   resp.configuration["TableMaintenanceType"].status #=> String, one of "enabled", "disabled"
    #   resp.configuration["TableMaintenanceType"].settings.iceberg_compaction.target_file_size_mb #=> Integer
    #   resp.configuration["TableMaintenanceType"].settings.iceberg_compaction.strategy #=> String, one of "auto", "binpack", "sort", "z-order"
    #   resp.configuration["TableMaintenanceType"].settings.iceberg_snapshot_management.min_snapshots_to_keep #=> Integer
    #   resp.configuration["TableMaintenanceType"].settings.iceberg_snapshot_management.max_snapshot_age_hours #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableMaintenanceConfiguration AWS API Documentation
    #
    # @overload get_table_maintenance_configuration(params = {})
    # @param [Hash] params ({})
    def get_table_maintenance_configuration(params = {}, options = {})
      req = build_request(:get_table_maintenance_configuration, params)
      req.send_request(options)
    end

    # Gets the status of a maintenance job for a table. For more
    # information, see [S3 Tables maintenance][1] in the *Amazon Simple
    # Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableMaintenanceJobStatus` permission
    #   to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, String] :namespace
    #   The name of the namespace the table is associated with.
    #
    # @option params [required, String] :name
    #   The name of the table containing the maintenance job status you want
    #   to check.
    #
    # @return [Types::GetTableMaintenanceJobStatusResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableMaintenanceJobStatusResponse#table_arn #table_arn} => String
    #   * {Types::GetTableMaintenanceJobStatusResponse#status #status} => Hash&lt;String,Types::TableMaintenanceJobStatusValue&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_maintenance_job_status({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.table_arn #=> String
    #   resp.status #=> Hash
    #   resp.status["TableMaintenanceJobType"].status #=> String, one of "Not_Yet_Run", "Successful", "Failed", "Disabled"
    #   resp.status["TableMaintenanceJobType"].last_run_timestamp #=> Time
    #   resp.status["TableMaintenanceJobType"].failure_message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableMaintenanceJobStatus AWS API Documentation
    #
    # @overload get_table_maintenance_job_status(params = {})
    # @param [Hash] params ({})
    def get_table_maintenance_job_status(params = {}, options = {})
      req = build_request(:get_table_maintenance_job_status, params)
      req.send_request(options)
    end

    # Gets the location of the table metadata.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableMetadataLocation` permission to
    #   use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, String] :namespace
    #   The namespace of the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @return [Types::GetTableMetadataLocationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableMetadataLocationResponse#version_token #version_token} => String
    #   * {Types::GetTableMetadataLocationResponse#metadata_location #metadata_location} => String
    #   * {Types::GetTableMetadataLocationResponse#warehouse_location #warehouse_location} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_metadata_location({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.version_token #=> String
    #   resp.metadata_location #=> String
    #   resp.warehouse_location #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableMetadataLocation AWS API Documentation
    #
    # @overload get_table_metadata_location(params = {})
    # @param [Hash] params ({})
    def get_table_metadata_location(params = {}, options = {})
      req = build_request(:get_table_metadata_location, params)
      req.send_request(options)
    end

    # Gets the details of a migration, including its state, the reason it
    # failed, its statistics and the location of its reports. Identify the
    # migration by its `migrationId`, or specify the `tableARN` of a
    # destination table to get that table's most recent migration.
    #
    # Permissions
    # : * You must have the `s3tables:GetTableMigration` permission to use
    #     this operation.
    #
    #   ^
    #
    # @option params [String] :migration_id
    #   The ID of the migration to get. Specify either `migrationId` or
    #   `tableARN`, not both.
    #
    # @option params [String] :table_arn
    #   The Amazon Resource Name (ARN) of the destination table. Gets the
    #   table's most recent migration. Specify either `tableARN` or
    #   `migrationId`, not both.
    #
    # @return [Types::GetTableMigrationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableMigrationResponse#migration_id #migration_id} => String
    #   * {Types::GetTableMigrationResponse#table_bucket_arn #table_bucket_arn} => String
    #   * {Types::GetTableMigrationResponse#namespace #namespace} => String
    #   * {Types::GetTableMigrationResponse#table_arn #table_arn} => String
    #   * {Types::GetTableMigrationResponse#name #name} => String
    #   * {Types::GetTableMigrationResponse#type #type} => String
    #   * {Types::GetTableMigrationResponse#state #state} => String
    #   * {Types::GetTableMigrationResponse#role_arn #role_arn} => String
    #   * {Types::GetTableMigrationResponse#review_migration_plan #review_migration_plan} => Boolean
    #   * {Types::GetTableMigrationResponse#has_valid_plan #has_valid_plan} => Boolean
    #   * {Types::GetTableMigrationResponse#created_at #created_at} => Time
    #   * {Types::GetTableMigrationResponse#state_updated_at #state_updated_at} => Time
    #   * {Types::GetTableMigrationResponse#failure_reason #failure_reason} => Types::MigrationFailureReason
    #   * {Types::GetTableMigrationResponse#planning_stats #planning_stats} => Types::PlanningStats
    #   * {Types::GetTableMigrationResponse#migration_stats #migration_stats} => Types::MigrationStats
    #   * {Types::GetTableMigrationResponse#source_type #source_type} => String
    #   * {Types::GetTableMigrationResponse#source #source} => Types::SourceConfiguration
    #   * {Types::GetTableMigrationResponse#data_migration #data_migration} => Types::DataMigrationOverview
    #   * {Types::GetTableMigrationResponse#migration_output #migration_output} => Types::MigrationOutputOverview
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_migration({
    #     migration_id: "MigrationId",
    #     table_arn: "TableARN",
    #   })
    #
    # @example Response structure
    #
    #   resp.migration_id #=> String
    #   resp.table_bucket_arn #=> String
    #   resp.namespace #=> String
    #   resp.table_arn #=> String
    #   resp.name #=> String
    #   resp.type #=> String, one of "start", "sync"
    #   resp.state #=> String, one of "new", "planning", "pendingReview", "queued", "migrating", "succeeded", "failed", "cancelling", "cancelled"
    #   resp.role_arn #=> String
    #   resp.review_migration_plan #=> Boolean
    #   resp.has_valid_plan #=> Boolean
    #   resp.created_at #=> Time
    #   resp.state_updated_at #=> Time
    #   resp.failure_reason.code #=> String, one of "rolePermissions", "sourcePermissions", "destinationPermissions", "resourceNotFound", "sourceNotSupported", "objectMigrationReport", "objectCompatibilityReport", "tableCompatibilityReport", "internalError", "reportBucketNotSupported"
    #   resp.failure_reason.detail #=> String
    #   resp.planning_stats.objects_scanned #=> Integer
    #   resp.planning_stats.objects_planned #=> Integer
    #   resp.planning_stats.partition_count #=> Integer
    #   resp.migration_stats.objects_migrated #=> Integer
    #   resp.migration_stats.objects_failed_migration #=> Integer
    #   resp.migration_stats.objects_pending_migration #=> Integer
    #   resp.source_type #=> String, one of "glueTable"
    #   resp.source.glue_table.catalog_id #=> String
    #   resp.source.glue_table.database_name #=> String
    #   resp.source.glue_table.table_name #=> String
    #   resp.data_migration.maintenance_settings.iceberg_compaction.target_file_size_mb #=> Integer
    #   resp.data_migration.maintenance_settings.iceberg_compaction.strategy #=> String, one of "auto", "binpack", "sort", "z-order"
    #   resp.data_migration.maintenance_settings.iceberg_snapshot_management.min_snapshots_to_keep #=> Integer
    #   resp.data_migration.maintenance_settings.iceberg_snapshot_management.max_snapshot_age_hours #=> Integer
    #   resp.data_migration.migration_policies.unmatched_source_fields_policy #=> String, one of "fail", "drop"
    #   resp.data_migration.migration_policies.incompatible_values_policy #=> String, one of "fail", "setNull"
    #   resp.migration_output.bucket #=> String
    #   resp.migration_output.table_compatibility_report.prefix #=> String
    #   resp.migration_output.table_compatibility_report.key #=> String
    #   resp.migration_output.table_compatibility_report.checksum_crc64nvme #=> String
    #   resp.migration_output.table_compatibility_report.invalid_findings #=> Hash
    #   resp.migration_output.table_compatibility_report.invalid_findings["FindingCategory"] #=> Integer
    #   resp.migration_output.object_compatibility_report.prefix #=> String
    #   resp.migration_output.object_compatibility_report.key #=> String
    #   resp.migration_output.object_compatibility_report.checksum_crc64nvme #=> String
    #   resp.migration_output.object_compatibility_report.invalid_findings #=> Hash
    #   resp.migration_output.object_compatibility_report.invalid_findings["FindingCategory"] #=> Integer
    #   resp.migration_output.object_migration_report.prefix #=> String
    #   resp.migration_output.object_migration_report.key #=> String
    #   resp.migration_output.object_migration_report.checksum_crc64nvme #=> String
    #   resp.migration_output.object_migration_report.invalid_findings #=> Hash
    #   resp.migration_output.object_migration_report.invalid_findings["FindingCategory"] #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableMigration AWS API Documentation
    #
    # @overload get_table_migration(params = {})
    # @param [Hash] params ({})
    def get_table_migration(params = {}, options = {})
      req = build_request(:get_table_migration, params)
      req.send_request(options)
    end

    # Gets details about a table policy. For more information, see [Viewing
    # a table policy][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTablePolicy` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-get
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket that contains the
    #   table.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @return [Types::GetTablePolicyResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTablePolicyResponse#resource_policy #resource_policy} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_policy({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.resource_policy #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTablePolicy AWS API Documentation
    #
    # @overload get_table_policy(params = {})
    # @param [Hash] params ({})
    def get_table_policy(params = {}, options = {})
      req = build_request(:get_table_policy, params)
      req.send_request(options)
    end

    # Retrieves the expiration configuration settings for records in a
    # table, and the status of the configuration. If the status of the
    # configuration is `enabled`, records expire and are automatically
    # removed from the table after the specified number of days.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableRecordExpirationConfiguration`
    #   permission to use this operation.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table.
    #
    # @return [Types::GetTableRecordExpirationConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableRecordExpirationConfigurationResponse#configuration #configuration} => Types::TableRecordExpirationConfigurationValue
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_record_expiration_configuration({
    #     table_arn: "TableARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.configuration.status #=> String, one of "enabled", "disabled"
    #   resp.configuration.settings.days #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableRecordExpirationConfiguration AWS API Documentation
    #
    # @overload get_table_record_expiration_configuration(params = {})
    # @param [Hash] params ({})
    def get_table_record_expiration_configuration(params = {}, options = {})
      req = build_request(:get_table_record_expiration_configuration, params)
      req.send_request(options)
    end

    # Retrieves the status, metrics, and details of the latest record
    # expiration job for a table. This includes when the job ran, and
    # whether it succeeded or failed. If the job ran successfully, this also
    # includes statistics about the records that were removed.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableRecordExpirationJobStatus`
    #   permission to use this operation.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table.
    #
    # @return [Types::GetTableRecordExpirationJobStatusResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableRecordExpirationJobStatusResponse#status #status} => String
    #   * {Types::GetTableRecordExpirationJobStatusResponse#last_run_timestamp #last_run_timestamp} => Time
    #   * {Types::GetTableRecordExpirationJobStatusResponse#failure_message #failure_message} => String
    #   * {Types::GetTableRecordExpirationJobStatusResponse#metrics #metrics} => Types::TableRecordExpirationJobMetrics
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_record_expiration_job_status({
    #     table_arn: "TableARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.status #=> String, one of "NotYetRun", "Successful", "Failed", "Disabled"
    #   resp.last_run_timestamp #=> Time
    #   resp.failure_message #=> String
    #   resp.metrics.deleted_data_files #=> Integer
    #   resp.metrics.deleted_records #=> Integer
    #   resp.metrics.removed_files_size #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableRecordExpirationJobStatus AWS API Documentation
    #
    # @overload get_table_record_expiration_job_status(params = {})
    # @param [Hash] params ({})
    def get_table_record_expiration_job_status(params = {}, options = {})
      req = build_request(:get_table_record_expiration_job_status, params)
      req.send_request(options)
    end

    # Retrieves the replication configuration for a specific table.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableReplication` permission to use
    #   this operation.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table.
    #
    # @return [Types::GetTableReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableReplicationResponse#version_token #version_token} => String
    #   * {Types::GetTableReplicationResponse#configuration #configuration} => Types::TableReplicationConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_replication({
    #     table_arn: "TableARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.version_token #=> String
    #   resp.configuration.role #=> String
    #   resp.configuration.rules #=> Array
    #   resp.configuration.rules[0].destinations #=> Array
    #   resp.configuration.rules[0].destinations[0].destination_table_bucket_arn #=> String
    #   resp.configuration.rules[0].destinations[0].metrics.status #=> String, one of "enabled", "disabled"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableReplication AWS API Documentation
    #
    # @overload get_table_replication(params = {})
    # @param [Hash] params ({})
    def get_table_replication(params = {}, options = {})
      req = build_request(:get_table_replication, params)
      req.send_request(options)
    end

    # Retrieves the replication status for a table, including the status of
    # replication to each destination. This operation provides visibility
    # into replication health and progress.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableReplicationStatus` permission to
    #   use this operation.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table.
    #
    # @return [Types::GetTableReplicationStatusResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableReplicationStatusResponse#source_table_arn #source_table_arn} => String
    #   * {Types::GetTableReplicationStatusResponse#destinations #destinations} => Array&lt;Types::ReplicationDestinationStatusModel&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_replication_status({
    #     table_arn: "TableARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.source_table_arn #=> String
    #   resp.destinations #=> Array
    #   resp.destinations[0].replication_status #=> String, one of "pending", "completed", "failed"
    #   resp.destinations[0].destination_table_bucket_arn #=> String
    #   resp.destinations[0].destination_table_arn #=> String
    #   resp.destinations[0].last_successful_replicated_update.metadata_location #=> String
    #   resp.destinations[0].last_successful_replicated_update.timestamp #=> Time
    #   resp.destinations[0].failure_message #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableReplicationStatus AWS API Documentation
    #
    # @overload get_table_replication_status(params = {})
    # @param [Hash] params ({})
    def get_table_replication_status(params = {}, options = {})
      req = build_request(:get_table_replication_status, params)
      req.send_request(options)
    end

    # Retrieves the storage class configuration for a specific table. This
    # allows you to view the storage class settings that apply to an
    # individual table, which may differ from the table bucket's default
    # configuration.
    #
    # Permissions
    #
    # : You must have the `s3tables:GetTableStorageClass` permission to use
    #   this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket that contains the
    #   table.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @return [Types::GetTableStorageClassResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetTableStorageClassResponse#storage_class_configuration #storage_class_configuration} => Types::StorageClassConfiguration
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_table_storage_class({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.storage_class_configuration.storage_class #=> String, one of "STANDARD", "INTELLIGENT_TIERING"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/GetTableStorageClass AWS API Documentation
    #
    # @overload get_table_storage_class(params = {})
    # @param [Hash] params ({})
    def get_table_storage_class(params = {}, options = {})
      req = build_request(:get_table_storage_class, params)
      req.send_request(options)
    end

    # Lists the namespaces within a table bucket. For more information, see
    # [Table namespaces][1] in the *Amazon Simple Storage Service User
    # Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:ListNamespaces` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [String] :prefix
    #   The prefix of the namespaces.
    #
    # @option params [String] :continuation_token
    #   `ContinuationToken` indicates to Amazon S3 that the list is being
    #   continued on this bucket with a token. `ContinuationToken` is
    #   obfuscated and is not a real key. You can use this `ContinuationToken`
    #   for pagination of the list results.
    #
    # @option params [Integer] :max_namespaces
    #   The maximum number of namespaces to return in the list.
    #
    # @return [Types::ListNamespacesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListNamespacesResponse#namespaces #namespaces} => Array&lt;Types::NamespaceSummary&gt;
    #   * {Types::ListNamespacesResponse#continuation_token #continuation_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_namespaces({
    #     table_bucket_arn: "TableBucketARN", # required
    #     prefix: "ListNamespacesRequestPrefixString",
    #     continuation_token: "NextToken",
    #     max_namespaces: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.namespaces #=> Array
    #   resp.namespaces[0].namespace #=> Array
    #   resp.namespaces[0].namespace[0] #=> String
    #   resp.namespaces[0].created_at #=> Time
    #   resp.namespaces[0].created_by #=> String
    #   resp.namespaces[0].owner_account_id #=> String
    #   resp.namespaces[0].namespace_id #=> String
    #   resp.namespaces[0].table_bucket_id #=> String
    #   resp.continuation_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/ListNamespaces AWS API Documentation
    #
    # @overload list_namespaces(params = {})
    # @param [Hash] params ({})
    def list_namespaces(params = {}, options = {})
      req = build_request(:list_namespaces, params)
      req.send_request(options)
    end

    # Lists the Amazon S3 Storage Lens for Tables configurations in your
    # account whose home Region is the Region that you send the request to.
    # For more information, see [Gaining visibility into your S3 Tables
    # storage activity and usage with Amazon S3 Storage Lens for Tables][1]
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Results are paginated. To get the next page of results, pass the
    # `nextToken` from a response in your next request. Continue until a
    # response has no `nextToken`.
    #
    # Permissions
    #
    # : You must have the `s3tables:ListStorageLensConfigurations`
    #   permission to use this operation. For more information, see [Setting
    #   Amazon S3 Storage Lens for Tables permissions][2] in the *Amazon
    #   Simple Storage Service User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html
    # [2]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html
    #
    # @option params [String] :next_token
    #   The `nextToken` from a previous response, to get the next page of
    #   results.
    #
    # @return [Types::ListStorageLensConfigurationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListStorageLensConfigurationsResponse#next_token #next_token} => String
    #   * {Types::ListStorageLensConfigurationsResponse#storage_lens_configurations #storage_lens_configurations} => Array&lt;Types::StorageLensConfigurationSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_storage_lens_configurations({
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.storage_lens_configurations #=> Array
    #   resp.storage_lens_configurations[0].home_region #=> String
    #   resp.storage_lens_configurations[0].id #=> String
    #   resp.storage_lens_configurations[0].storage_lens_arn #=> String
    #   resp.storage_lens_configurations[0].is_enabled #=> Boolean
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/ListStorageLensConfigurations AWS API Documentation
    #
    # @overload list_storage_lens_configurations(params = {})
    # @param [Hash] params ({})
    def list_storage_lens_configurations(params = {}, options = {})
      req = build_request(:list_storage_lens_configurations, params)
      req.send_request(options)
    end

    # Lists table buckets for your account. For more information, see [S3
    # Table buckets][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:ListTableBuckets` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets.html
    #
    # @option params [String] :prefix
    #   The prefix of the table buckets.
    #
    # @option params [String] :continuation_token
    #   `ContinuationToken` indicates to Amazon S3 that the list is being
    #   continued on this bucket with a token. `ContinuationToken` is
    #   obfuscated and is not a real key. You can use this `ContinuationToken`
    #   for pagination of the list results.
    #
    # @option params [Integer] :max_buckets
    #   The maximum number of table buckets to return in the list.
    #
    # @option params [String] :type
    #   The type of table buckets to filter by in the list.
    #
    # @return [Types::ListTableBucketsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTableBucketsResponse#table_buckets #table_buckets} => Array&lt;Types::TableBucketSummary&gt;
    #   * {Types::ListTableBucketsResponse#continuation_token #continuation_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_table_buckets({
    #     prefix: "ListTableBucketsRequestPrefixString",
    #     continuation_token: "NextToken",
    #     max_buckets: 1,
    #     type: "customer", # accepts customer, aws
    #   })
    #
    # @example Response structure
    #
    #   resp.table_buckets #=> Array
    #   resp.table_buckets[0].arn #=> String
    #   resp.table_buckets[0].name #=> String
    #   resp.table_buckets[0].owner_account_id #=> String
    #   resp.table_buckets[0].created_at #=> Time
    #   resp.table_buckets[0].table_bucket_id #=> String
    #   resp.table_buckets[0].type #=> String, one of "customer", "aws"
    #   resp.continuation_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/ListTableBuckets AWS API Documentation
    #
    # @overload list_table_buckets(params = {})
    # @param [Hash] params ({})
    def list_table_buckets(params = {}, options = {})
      req = build_request(:list_table_buckets, params)
      req.send_request(options)
    end

    # Lists the migrations whose destination is in a table bucket, a
    # namespace or a table. Specify a `tableBucketARN` to list the
    # migrations into a table bucket, and add a `namespace`, or a
    # `namespace` and a `name`, to narrow the list. Or specify a `tableARN`
    # to list the migrations into a table.
    #
    # Migrations are listed newest first. Results are paginated: use
    # `maxResults` to set the page size, and pass the `nextToken` from a
    # response to retrieve the next page of results. A page can contain
    # fewer migrations than `maxResults`, or none, and still return a
    # `nextToken`. Continue until a response has no `nextToken`.
    #
    # Permissions
    # : * You must have the `s3tables:ListTableMigrations` permission to use
    #     this operation.
    #
    #   ^
    #
    # @option params [String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket to list migrations
    #   for.
    #
    # @option params [String] :namespace
    #   The namespace to list migrations for. Requires `tableBucketARN`.
    #
    # @option params [String] :name
    #   The name of the table to list migrations for. Requires
    #   `tableBucketARN` and `namespace`.
    #
    # @option params [String] :table_arn
    #   The Amazon Resource Name (ARN) of the table to list migrations for.
    #   The list includes the migrations into this table. To also list
    #   migrations into an earlier table of the same name, specify
    #   `tableBucketARN`, `namespace` and `name` instead. Specify either
    #   `tableARN` or `tableBucketARN`, not both.
    #
    # @option params [String] :state
    #   The state to filter the list by. For the valid values, see the `state`
    #   member of `GetTableMigration`.
    #
    # @option params [Boolean] :has_valid_plan
    #   The `hasValidPlan` value to filter the list by. Whichever value you
    #   specify, `ListTableMigrations` lists a migration only after planning
    #   records a result.
    #
    # @option params [Integer] :max_results
    #   The maximum number of migrations to return, from 1 to 1,000. If you
    #   don't specify a value, the default is 100.
    #
    # @option params [String] :next_token
    #   The `nextToken` from a previous response, to get the next page of
    #   results.
    #
    # @return [Types::ListTableMigrationsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTableMigrationsResponse#migrations #migrations} => Array&lt;Types::MigrationSummary&gt;
    #   * {Types::ListTableMigrationsResponse#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_table_migrations({
    #     table_bucket_arn: "TableBucketARN",
    #     namespace: "NamespaceName",
    #     name: "TableName",
    #     table_arn: "TableARN",
    #     state: "new", # accepts new, planning, pendingReview, queued, migrating, succeeded, failed, cancelling, cancelled
    #     has_valid_plan: false,
    #     max_results: 1,
    #     next_token: "NextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.migrations #=> Array
    #   resp.migrations[0].migration_id #=> String
    #   resp.migrations[0].table_bucket_arn #=> String
    #   resp.migrations[0].namespace #=> String
    #   resp.migrations[0].table_arn #=> String
    #   resp.migrations[0].name #=> String
    #   resp.migrations[0].type #=> String, one of "start", "sync"
    #   resp.migrations[0].state #=> String, one of "new", "planning", "pendingReview", "queued", "migrating", "succeeded", "failed", "cancelling", "cancelled"
    #   resp.migrations[0].has_valid_plan #=> Boolean
    #   resp.migrations[0].created_at #=> Time
    #   resp.migrations[0].state_updated_at #=> Time
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/ListTableMigrations AWS API Documentation
    #
    # @overload list_table_migrations(params = {})
    # @param [Hash] params ({})
    def list_table_migrations(params = {}, options = {})
      req = build_request(:list_table_migrations, params)
      req.send_request(options)
    end

    # List tables in the given table bucket. For more information, see [S3
    # Tables][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:ListTables` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon resource Name (ARN) of the table bucket.
    #
    # @option params [String] :namespace
    #   The namespace of the tables.
    #
    # @option params [String] :prefix
    #   The prefix of the tables.
    #
    # @option params [String] :continuation_token
    #   `ContinuationToken` indicates to Amazon S3 that the list is being
    #   continued on this bucket with a token. `ContinuationToken` is
    #   obfuscated and is not a real key. You can use this `ContinuationToken`
    #   for pagination of the list results.
    #
    # @option params [Integer] :max_tables
    #   The maximum number of tables to return.
    #
    # @return [Types::ListTablesResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTablesResponse#tables #tables} => Array&lt;Types::TableSummary&gt;
    #   * {Types::ListTablesResponse#continuation_token #continuation_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tables({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName",
    #     prefix: "ListTablesRequestPrefixString",
    #     continuation_token: "NextToken",
    #     max_tables: 1,
    #   })
    #
    # @example Response structure
    #
    #   resp.tables #=> Array
    #   resp.tables[0].namespace #=> Array
    #   resp.tables[0].namespace[0] #=> String
    #   resp.tables[0].name #=> String
    #   resp.tables[0].type #=> String, one of "customer", "aws"
    #   resp.tables[0].table_arn #=> String
    #   resp.tables[0].created_at #=> Time
    #   resp.tables[0].modified_at #=> Time
    #   resp.tables[0].managed_by_service #=> String
    #   resp.tables[0].namespace_id #=> String
    #   resp.tables[0].table_bucket_id #=> String
    #   resp.continuation_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/ListTables AWS API Documentation
    #
    # @overload list_tables(params = {})
    # @param [Hash] params ({})
    def list_tables(params = {}, options = {})
      req = build_request(:list_tables, params)
      req.send_request(options)
    end

    # Lists all of the tags applied to a specified Amazon S3 Tables
    # resource. Each tag is a label consisting of a key and value pair. Tags
    # can help you organize, track costs for, and control access to
    # resources.
    #
    # <note markdown="1"> For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3 resources][1].
    #
    #  </note>
    #
    # Permissions
    #
    # : For tables, table buckets, and S3 Storage Lens for Tables
    #   configurations, you must have the `s3tables:ListTagsForResource`
    #   permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Tables resource that
    #   you want to list tags for. The tagged resource can be a table bucket,
    #   a table, or an S3 Storage Lens for Tables configuration. For a list of
    #   all S3 resources that support tagging, see [Managing tags for Amazon
    #   S3 resources][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @return [Types::ListTagsForResourceResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceResponse#tags #tags} => Hash&lt;String,String&gt;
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
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # The `PutRows` operation writes rows to a channel of a table in Amazon
    # S3 Tables, so that you can stream data into the table.
    #
    # The following limits apply to each request:
    #
    # * The maximum payload size is 50 MiB (52,428,800 bytes). If the
    #   payload is larger, the request fails with a `BadRequestException`
    #   error.
    #
    # * The maximum number of rows in a payload is 100,000. If the payload
    #   contains more rows, the request fails with a `BadRequestException`
    #   error.
    #
    # * Only the `default` channel is supported. If you specify any other
    #   `channelId`, the request fails with a `BadRequestException` error.
    #
    # You can gzip-compress the request body and set `Content-Encoding:
    # gzip`. The 50 MiB limit applies to the request body and, if the body
    # is compressed, also to the decompressed body. The data decoded from
    # the payload is also limited to 50 MiB.
    #
    # To send Avro, set `payloadFormat` to `AVRO`. The payload of each
    # request must be a single Apache Avro Object Container File (OCF) with
    # at least one row. To write more files, send a separate request for
    # each one. Each field of the writer schema must match a column of the
    # table. The row limit counts the rows in the file.
    #
    # Permissions
    #
    # : To use this operation, you must have all of the following
    #   permissions on the table. Amazon S3 Tables doesn't have a separate
    #   `s3tables:PutRows` permission.
    #
    #   * `s3tables:GetTableData`
    #
    #   * `s3tables:PutTableData`
    #
    #   * `s3tables:GetTableMetadataLocation`
    #
    #   * `s3tables:UpdateTableMetadataLocation`
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table to write rows to.
    #
    # @option params [String] :channel_id
    #   The identifier of the channel to write rows to. If you don't specify
    #   a channel, the operation uses `default`. Only `default` is supported.
    #
    # @option params [required, String, StringIO, File] :payload
    #   The rows to write, encoded in the format that you specify in
    #   `payloadFormat`. The maximum payload size is 50 MiB (52,428,800
    #   bytes), and the maximum number of rows is 100,000.
    #
    # @option params [required, String] :payload_format
    #   Specifies the format of the rows in `payload`. The following values
    #   are valid:
    #
    #   * `JSON` – Newline-delimited JSON: each row is one JSON object on its
    #     own line.
    #
    #   * `AVRO` – Apache Avro data in the Object Container File (OCF) format.
    #     Other Avro encodings, such as single-object encoding or Avro data
    #     without the container, aren't accepted. Each field of the writer
    #     schema must match a column of the table.
    #
    # @option params [String] :checksum_algorithm
    #   (Optional) The algorithm to use to calculate the checksum of the
    #   payload. Each `PutRows` request must include a payload checksum. If
    #   you use an AWS SDK, the SDK calculates the checksum for you. If the
    #   checksum doesn't match the payload, the request fails with a
    #   `BadRequestException` error.
    #
    # @return [Types::PutRowsResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutRowsResponse#accepted_rows #accepted_rows} => Integer
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_rows({
    #     table_arn: "TableARN", # required
    #     channel_id: "ChannelId",
    #     payload: "data", # required
    #     payload_format: "JSON", # required, accepts JSON, AVRO
    #     checksum_algorithm: "CRC32", # accepts CRC32, CRC32C, CRC64NVME, SHA1, SHA256
    #   })
    #
    # @example Response structure
    #
    #   resp.accepted_rows #=> Integer
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutRows AWS API Documentation
    #
    # @overload put_rows(params = {})
    # @param [Hash] params ({})
    def put_rows(params = {}, options = {})
      req = build_request(:put_rows, params)
      req.send_request(options)
    end

    # Creates a new Amazon S3 Storage Lens for Tables configuration, or
    # replaces an existing configuration that has the same ID. A
    # configuration reports daily metrics about how the data in your table
    # buckets is stored, accessed, and maintained. For more information, see
    # [Gaining visibility into your S3 Tables storage activity and usage
    # with Amazon S3 Storage Lens for Tables][1] in the *Amazon Simple
    # Storage Service User Guide*. For a complete list of S3 Storage Lens
    # for Tables metrics, see [Amazon S3 Storage Lens for Tables metrics
    # glossary][2] in the *Amazon Simple Storage Service User Guide*.
    #
    # The Amazon Web Services Region that you send the request to becomes
    # the configuration's home Region, and you can't change it later. You
    # can create a configuration only in a supported home Region.
    #
    # Permissions
    #
    # : To use this operation, you must have the following permissions:
    #
    #   * `s3tables:PutStorageLensConfiguration`
    #
    #   * `s3tables:TagResource` – Required if you specify `tags`.
    #
    #   * `s3tables:UntagResource` – Required if the request removes tags
    #     from an existing configuration.
    #
    #   * `s3tables:CreateTableBucket` and `s3tables:PutTableBucketPolicy` –
    #     Required if you enable `storageLensTableDestination`. S3 Storage
    #     Lens uses them to create the Amazon Web Services managed table
    #     bucket `aws-s3` in your account.
    #
    #   * `organizations:DescribeOrganization` and
    #     `organizations:ListAWSServiceAccessForOrganization` – Required if
    #     you specify `awsOrg`.
    #
    #   * `organizations:ListDelegatedAdministrators` – Required if you
    #     specify `awsOrg` in a delegated administrator account.
    #
    #   * `iam:CreateServiceLinkedRole` – Required if you specify `awsOrg`
    #     and the service-linked role `AWSServiceRoleForS3StorageLens`
    #     doesn't exist in your account.
    #
    #   For more information, see [Setting Amazon S3 Storage Lens for Tables
    #   permissions][3] in the *Amazon Simple Storage Service User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html
    # [2]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-metrics-glossary.html
    # [3]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html
    #
    # @option params [required, String] :storage_lens_id
    #   The ID of the S3 Storage Lens configuration. It must match the `id` in
    #   `storageLensConfiguration`.
    #
    # @option params [required, Types::StorageLensConfiguration] :storage_lens_configuration
    #   The S3 Storage Lens configuration.
    #
    # @option params [Hash<String,String>] :tags
    #   A map of user-defined tags that you would like to apply to the S3
    #   Storage Lens configuration. A tag is a key-value pair that you apply
    #   to your resources. Tags can help you organize, track costs for, and
    #   control access to resources. For more information, see [Tagging for
    #   cost allocation or attribute-based access control (ABAC)][1].
    #
    #   If you specify `tags` for an existing configuration, they replace all
    #   of its tags. To remove all of its tags, specify an empty map. If you
    #   don't specify `tags`, the existing tags don't change. A
    #   configuration can have up to 50 tags.
    #
    #   <note markdown="1"> You must have the `s3tables:TagResource` permission in addition to the
    #   `s3tables:PutStorageLensConfiguration` permission to apply tags. To
    #   remove tags from an existing configuration, you must also have the
    #   `s3tables:UntagResource` permission.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #
    # @return [Types::PutStorageLensConfigurationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutStorageLensConfigurationResponse#arn #arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_storage_lens_configuration({
    #     storage_lens_id: "StorageLensConfigurationId", # required
    #     storage_lens_configuration: { # required
    #       id: "StorageLensConfigurationId", # required
    #       advanced_metrics_categories: ["ActivityMetrics"], # required, accepts ActivityMetrics, MaintenanceMetrics, StorageMetrics
    #       include: {
    #         table_buckets: ["TableBucketARN"],
    #         regions: ["Region"],
    #       },
    #       exclude: {
    #         table_buckets: ["TableBucketARN"],
    #         regions: ["Region"],
    #       },
    #       data_export: {
    #         cloud_watch_metrics: {
    #           is_enabled: false, # required
    #         },
    #         s3_bucket_destination: {
    #           format: "CSV", # required, accepts CSV, Parquet
    #           output_schema_version: "V_1", # required, accepts V_1
    #           account_id: "AccountId", # required
    #           arn: "S3BucketARN", # required
    #           prefix: "S3BucketDestinationPrefixString",
    #           encryption: {
    #             sse_algorithm: "AES256", # required, accepts AES256, aws:kms
    #             kms_key_arn: "EncryptionConfigurationKmsKeyArnString",
    #           },
    #         },
    #         storage_lens_table_destination: {
    #           is_enabled: false, # required
    #           encryption: {
    #             sse_algorithm: "AES256", # required, accepts AES256, aws:kms
    #             kms_key_arn: "EncryptionConfigurationKmsKeyArnString",
    #           },
    #         },
    #       },
    #       is_enabled: false, # required
    #       aws_org: {
    #         arn: "AwsOrgARN",
    #       },
    #       storage_lens_arn: "StorageLensARN",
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutStorageLensConfiguration AWS API Documentation
    #
    # @overload put_storage_lens_configuration(params = {})
    # @param [Hash] params ({})
    def put_storage_lens_configuration(params = {}, options = {})
      req = build_request(:put_storage_lens_configuration, params)
      req.send_request(options)
    end

    # Sets the encryption configuration for a table bucket.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableBucketEncryption` permission to
    #   use this operation.
    #
    #   <note markdown="1"> If you choose SSE-KMS encryption you must grant the S3 Tables
    #   maintenance principal access to your KMS key. For more information,
    #   see [Permissions requirements for S3 Tables SSE-KMS encryption][1]
    #   in the *Amazon Simple Storage Service User Guide*.
    #
    #    </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, Types::EncryptionConfiguration] :encryption_configuration
    #   The encryption configuration to apply to the table bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_bucket_encryption({
    #     table_bucket_arn: "TableBucketARN", # required
    #     encryption_configuration: { # required
    #       sse_algorithm: "AES256", # required, accepts AES256, aws:kms
    #       kms_key_arn: "EncryptionConfigurationKmsKeyArnString",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableBucketEncryption AWS API Documentation
    #
    # @overload put_table_bucket_encryption(params = {})
    # @param [Hash] params ({})
    def put_table_bucket_encryption(params = {}, options = {})
      req = build_request(:put_table_bucket_encryption, params)
      req.send_request(options)
    end

    # Sets, updates, or removes the server access logging configuration for
    # a table bucket. When logging is enabled, Amazon S3 delivers a record
    # of the requests made to the table bucket and its tables to the target
    # general purpose bucket that you specify. To disable logging, call this
    # operation with an empty `tableBucketLoggingStatus`. For more
    # information, see [Server access logging for table buckets][1] in the
    # *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableBucketLogging` permission to use
    #   this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-server-logs.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, Types::TableBucketLoggingStatus] :table_bucket_logging_status
    #   The logging status to apply to the table bucket. To disable logging,
    #   specify an empty `tableBucketLoggingStatus`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    #
    # @example Example: To enable server access logging for a table bucket
    #
    #   # The following example enables server access logging for a table bucket. Logs are delivered to the specified general
    #   # purpose bucket, with object keys partitioned by the time of the logged events.
    #
    #   resp = client.put_table_bucket_logging({
    #     table_bucket_arn: "arn:aws:s3tables:us-east-1:111122223333:bucket/amzn-s3-demo-table-bucket", 
    #     table_bucket_logging_status: {
    #       logging_enabled: {
    #         target_bucket: "amzn-s3-demo-destination-bucket", 
    #         target_object_key_format: {
    #           partitioned_prefix: {
    #             partition_date_source: "EventTime", 
    #           }, 
    #         }, 
    #         target_prefix: "logs/", 
    #       }, 
    #     }, 
    #   })
    #
    # @example Example: To disable server access logging for a table bucket
    #
    #   # The following example disables server access logging for a table bucket by specifying an empty logging status.
    #
    #   resp = client.put_table_bucket_logging({
    #     table_bucket_arn: "arn:aws:s3tables:us-east-1:111122223333:bucket/amzn-s3-demo-table-bucket", 
    #     table_bucket_logging_status: {
    #     }, 
    #   })
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_bucket_logging({
    #     table_bucket_arn: "TableBucketARN", # required
    #     table_bucket_logging_status: { # required
    #       logging_enabled: {
    #         target_bucket: "LoggingTargetBucket", # required
    #         target_prefix: "LoggingTargetPrefix", # required
    #         target_object_key_format: { # required
    #           partitioned_prefix: { # required
    #             partition_date_source: "EventTime", # required, accepts EventTime, DeliveryTime
    #           },
    #         },
    #       },
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableBucketLogging AWS API Documentation
    #
    # @overload put_table_bucket_logging(params = {})
    # @param [Hash] params ({})
    def put_table_bucket_logging(params = {}, options = {})
      req = build_request(:put_table_bucket_logging, params)
      req.send_request(options)
    end

    # Creates a new maintenance configuration or replaces an existing
    # maintenance configuration for a table bucket. For more information,
    # see [Amazon S3 table bucket maintenance][1] in the *Amazon Simple
    # Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableBucketMaintenanceConfiguration`
    #   permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-table-buckets-maintenance.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket associated with the
    #   maintenance configuration.
    #
    # @option params [required, String] :type
    #   The type of the maintenance configuration.
    #
    # @option params [required, Types::TableBucketMaintenanceConfigurationValue] :value
    #   Defines the values of the maintenance configuration for the table
    #   bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_bucket_maintenance_configuration({
    #     table_bucket_arn: "TableBucketARN", # required
    #     type: "icebergUnreferencedFileRemoval", # required, accepts icebergUnreferencedFileRemoval
    #     value: { # required
    #       status: "enabled", # accepts enabled, disabled
    #       settings: {
    #         iceberg_unreferenced_file_removal: {
    #           unreferenced_days: 1,
    #           non_current_days: 1,
    #         },
    #       },
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableBucketMaintenanceConfiguration AWS API Documentation
    #
    # @overload put_table_bucket_maintenance_configuration(params = {})
    # @param [Hash] params ({})
    def put_table_bucket_maintenance_configuration(params = {}, options = {})
      req = build_request(:put_table_bucket_maintenance_configuration, params)
      req.send_request(options)
    end

    # Sets the metrics configuration for a table bucket.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableBucketMetricsConfiguration`
    #   permission to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_bucket_metrics_configuration({
    #     table_bucket_arn: "TableBucketARN", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableBucketMetricsConfiguration AWS API Documentation
    #
    # @overload put_table_bucket_metrics_configuration(params = {})
    # @param [Hash] params ({})
    def put_table_bucket_metrics_configuration(params = {}, options = {})
      req = build_request(:put_table_bucket_metrics_configuration, params)
      req.send_request(options)
    end

    # Creates a new table bucket policy or replaces an existing table bucket
    # policy for a table bucket. For more information, see [Adding a table
    # bucket policy][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableBucketPolicy` permission to use
    #   this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-add
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, String] :resource_policy
    #   The `JSON` that defines the policy.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_bucket_policy({
    #     table_bucket_arn: "TableBucketARN", # required
    #     resource_policy: "ResourcePolicy", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableBucketPolicy AWS API Documentation
    #
    # @overload put_table_bucket_policy(params = {})
    # @param [Hash] params ({})
    def put_table_bucket_policy(params = {}, options = {})
      req = build_request(:put_table_bucket_policy, params)
      req.send_request(options)
    end

    # Creates or updates the replication configuration for a table bucket.
    # This operation defines how tables in the source bucket are replicated
    # to destination buckets. Replication helps ensure data availability and
    # disaster recovery across regions or accounts.
    #
    # Permissions
    # : * You must have the `s3tables:PutTableBucketReplication` permission
    #     to use this operation. The IAM role specified in the configuration
    #     must have permissions to read from the source bucket and write
    #     permissions to all destination buckets.
    #
    #   * You must also have the following permissions:
    #
    #     * `s3tables:GetTable` permission on the source table.
    #
    #     * `s3tables:ListTables` permission on the bucket containing the
    #       table.
    #
    #     * `s3tables:CreateTable` permission for the destination.
    #
    #     * `s3tables:CreateNamespace` permission for the destination.
    #
    #     * `s3tables:GetTableMaintenanceConfig` permission for the source
    #       bucket.
    #
    #     * `s3tables:PutTableMaintenanceConfig` permission for the
    #       destination bucket.
    #   * You must have `iam:PassRole` permission with condition allowing
    #     roles to be passed to `replication.s3tables.amazonaws.com`.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the source table bucket.
    #
    # @option params [String] :version_token
    #   A version token from a previous GetTableBucketReplication call. Use
    #   this token to ensure you're updating the expected version of the
    #   configuration.
    #
    # @option params [required, Types::TableBucketReplicationConfiguration] :configuration
    #   The replication configuration to apply, including the IAM role and
    #   replication rules.
    #
    # @return [Types::PutTableBucketReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutTableBucketReplicationResponse#version_token #version_token} => String
    #   * {Types::PutTableBucketReplicationResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_bucket_replication({
    #     table_bucket_arn: "TableBucketARN", # required
    #     version_token: "VersionToken",
    #     configuration: { # required
    #       role: "IAMRole", # required
    #       rules: [ # required
    #         {
    #           destinations: [ # required
    #             {
    #               destination_table_bucket_arn: "TableBucketARN", # required
    #               metrics: {
    #                 status: "enabled", # required, accepts enabled, disabled
    #               },
    #             },
    #           ],
    #         },
    #       ],
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.version_token #=> String
    #   resp.status #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableBucketReplication AWS API Documentation
    #
    # @overload put_table_bucket_replication(params = {})
    # @param [Hash] params ({})
    def put_table_bucket_replication(params = {}, options = {})
      req = build_request(:put_table_bucket_replication, params)
      req.send_request(options)
    end

    # Sets or updates the storage class configuration for a table bucket.
    # This configuration serves as the default storage class for all new
    # tables created in the bucket, allowing you to optimize storage costs
    # at the bucket level.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableBucketStorageClass` permission
    #   to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, Types::StorageClassConfiguration] :storage_class_configuration
    #   The storage class configuration to apply to the table bucket. This
    #   configuration will serve as the default for new tables created in this
    #   bucket.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_bucket_storage_class({
    #     table_bucket_arn: "TableBucketARN", # required
    #     storage_class_configuration: { # required
    #       storage_class: "STANDARD", # required, accepts STANDARD, INTELLIGENT_TIERING
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableBucketStorageClass AWS API Documentation
    #
    # @overload put_table_bucket_storage_class(params = {})
    # @param [Hash] params ({})
    def put_table_bucket_storage_class(params = {}, options = {})
      req = build_request(:put_table_bucket_storage_class, params)
      req.send_request(options)
    end

    # Creates a new maintenance configuration or replaces an existing
    # maintenance configuration for a table. For more information, see [S3
    # Tables maintenance][1] in the *Amazon Simple Storage Service User
    # Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableMaintenanceConfiguration`
    #   permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table associated with the
    #   maintenance configuration.
    #
    # @option params [required, String] :namespace
    #   The namespace of the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @option params [required, String] :type
    #   The type of the maintenance configuration.
    #
    # @option params [required, Types::TableMaintenanceConfigurationValue] :value
    #   Defines the values of the maintenance configuration for the table.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_maintenance_configuration({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #     type: "icebergCompaction", # required, accepts icebergCompaction, icebergSnapshotManagement
    #     value: { # required
    #       status: "enabled", # accepts enabled, disabled
    #       settings: {
    #         iceberg_compaction: {
    #           target_file_size_mb: 1,
    #           strategy: "auto", # accepts auto, binpack, sort, z-order
    #         },
    #         iceberg_snapshot_management: {
    #           min_snapshots_to_keep: 1,
    #           max_snapshot_age_hours: 1,
    #         },
    #       },
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableMaintenanceConfiguration AWS API Documentation
    #
    # @overload put_table_maintenance_configuration(params = {})
    # @param [Hash] params ({})
    def put_table_maintenance_configuration(params = {}, options = {})
      req = build_request(:put_table_maintenance_configuration, params)
      req.send_request(options)
    end

    # Creates a new table policy or replaces an existing table policy for a
    # table. For more information, see [Adding a table policy][1] in the
    # *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTablePolicy` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-add
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket that contains the
    #   table.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @option params [required, String] :resource_policy
    #   The `JSON` that defines the policy.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_policy({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #     resource_policy: "ResourcePolicy", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTablePolicy AWS API Documentation
    #
    # @overload put_table_policy(params = {})
    # @param [Hash] params ({})
    def put_table_policy(params = {}, options = {})
      req = build_request(:put_table_policy, params)
      req.send_request(options)
    end

    # Creates or updates the expiration configuration settings for records
    # in a table, including the status of the configuration. If you enable
    # record expiration for a table, records expire and are automatically
    # removed from the table after the number of days that you specify.
    #
    # Permissions
    #
    # : You must have the `s3tables:PutTableRecordExpirationConfiguration`
    #   permission to use this operation.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the table.
    #
    # @option params [required, Types::TableRecordExpirationConfigurationValue] :value
    #   The record expiration configuration to apply to the table, including
    #   the status (`enabled` or `disabled`) and retention period in days.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_record_expiration_configuration({
    #     table_arn: "TableARN", # required
    #     value: { # required
    #       status: "enabled", # accepts enabled, disabled
    #       settings: {
    #         days: 1,
    #       },
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableRecordExpirationConfiguration AWS API Documentation
    #
    # @overload put_table_record_expiration_configuration(params = {})
    # @param [Hash] params ({})
    def put_table_record_expiration_configuration(params = {}, options = {})
      req = build_request(:put_table_record_expiration_configuration, params)
      req.send_request(options)
    end

    # Creates or updates the replication configuration for a specific table.
    # This operation allows you to define table-level replication
    # independently of bucket-level replication, providing granular control
    # over which tables are replicated and where.
    #
    # Permissions
    # : * You must have the `s3tables:PutTableReplication` permission to use
    #     this operation. The IAM role specified in the configuration must
    #     have permissions to read from the source table and write to all
    #     destination tables.
    #
    #   * You must also have the following permissions:
    #
    #     * `s3tables:GetTable` permission on the source table being
    #       replicated.
    #
    #     * `s3tables:CreateTable` permission for the destination.
    #
    #     * `s3tables:CreateNamespace` permission for the destination.
    #
    #     * `s3tables:GetTableMaintenanceConfig` permission for the source
    #       table.
    #
    #     * `s3tables:PutTableMaintenanceConfig` permission for the
    #       destination table.
    #   * You must have `iam:PassRole` permission with condition allowing
    #     roles to be passed to `replication.s3tables.amazonaws.com`.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the source table.
    #
    # @option params [String] :version_token
    #   A version token from a previous GetTableReplication call. Use this
    #   token to ensure you're updating the expected version of the
    #   configuration.
    #
    # @option params [required, Types::TableReplicationConfiguration] :configuration
    #   The replication configuration to apply to the table, including the IAM
    #   role and replication rules.
    #
    # @return [Types::PutTableReplicationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::PutTableReplicationResponse#version_token #version_token} => String
    #   * {Types::PutTableReplicationResponse#status #status} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_table_replication({
    #     table_arn: "TableARN", # required
    #     version_token: "String",
    #     configuration: { # required
    #       role: "IAMRole", # required
    #       rules: [ # required
    #         {
    #           destinations: [ # required
    #             {
    #               destination_table_bucket_arn: "TableBucketARN", # required
    #               metrics: {
    #                 status: "enabled", # required, accepts enabled, disabled
    #               },
    #             },
    #           ],
    #         },
    #       ],
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.version_token #=> String
    #   resp.status #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/PutTableReplication AWS API Documentation
    #
    # @overload put_table_replication(params = {})
    # @param [Hash] params ({})
    def put_table_replication(params = {}, options = {})
      req = build_request(:put_table_replication, params)
      req.send_request(options)
    end

    # Renames a table or a namespace. For more information, see [S3
    # Tables][1] in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3tables:RenameTable` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, String] :namespace
    #   The namespace associated with the table.
    #
    # @option params [required, String] :name
    #   The current name of the table.
    #
    # @option params [String] :new_namespace_name
    #   The new name for the namespace.
    #
    # @option params [String] :new_name
    #   The new name for the table.
    #
    # @option params [String] :version_token
    #   The version token of the table.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.rename_table({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #     new_namespace_name: "NamespaceName",
    #     new_name: "TableName",
    #     version_token: "VersionToken",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/RenameTable AWS API Documentation
    #
    # @overload rename_table(params = {})
    # @param [Hash] params ({})
    def rename_table(params = {}, options = {})
      req = build_request(:rename_table, params)
      req.send_request(options)
    end

    # Starts migrating an Amazon Web Services Glue Data Catalog table into a
    # new table in a table bucket. The migration runs asynchronously: this
    # operation returns the migration ID and its initial state, and you
    # track progress with `GetTableMigration`.
    #
    # The namespace must already exist. If a table with the specified name
    # already exists, the request fails with a `ConflictException`. The
    # request has no client token. If a request times out, call
    # `ListTableMigrations` to check whether the migration started before
    # you retry.
    #
    # The migration creates the table during planning and commits data to it
    # as it runs. Until you call `CompleteTableMigration`, you can read the
    # table, but you can't write to it. If the migration fails or is
    # cancelled, the table and the data already committed to it remain.
    #
    # The migration first checks the source and the destination, and writes
    # the table compatibility and object compatibility reports to the bucket
    # that you specify in `migrationOutput`. If you set
    # `reviewMigrationPlan` to `true`, the migration waits in the
    # `pendingReview` state so that you can review the reports, and
    # continues only when you call `UpdateTableMigration` with
    # `requestedState` set to `queued`. Otherwise, it continues to migrate
    # the data, and writes the object migration report when the migration
    # ends. If planning fails, the migration writes no object migration
    # report.
    #
    # Permissions
    # : * You must have the `s3tables:StartTableMigration` permission to use
    #     this operation.
    #
    #   * You must have the `iam:PassRole` permission on the role that you
    #     specify in `roleARN`, with a condition that allows passing it to
    #     `migration.s3tables.amazonaws.com`. Set the
    #     `iam:AssociatedResourceArn` condition key to the table bucket ARN.
    #
    #   * If `destinationTable` specifies SSE-KMS encryption, you must have
    #     the `kms:DescribeKey` and `kms:GenerateDataKey` permissions on the
    #     KMS key. You must also grant the S3 Tables maintenance principal
    #     access to the key. For more information, see [Permissions
    #     requirements for S3 Tables SSE-KMS encryption][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html
    #
    # @option params [required, String] :role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that the migration uses
    #   to read the source table and its data and to write the destination
    #   table and the reports. The role must be in your account, and its trust
    #   policy must allow `migration.s3tables.amazonaws.com` to assume it. You
    #   can limit the trust policy to the destination table bucket with the
    #   `aws:SourceArn` and `aws:SourceAccount` condition keys.
    #
    # @option params [required, Types::DestinationTable] :destination_table
    #   The table to create and migrate the source into.
    #
    # @option params [required, String] :source_type
    #   The type of the source. It must match the member that you set in
    #   `source`.
    #
    # @option params [required, Types::SourceConfiguration] :source
    #   The source table to migrate.
    #
    # @option params [Types::DataMigrationSettings] :data_migration
    #   The maintenance settings and migration policies for the destination
    #   table.
    #
    # @option params [Boolean] :review_migration_plan
    #   Specifies whether the migration waits in the `pendingReview` state, so
    #   that you can review the compatibility reports before it migrates any
    #   data. Valid values:
    #
    #   * `true` - The migration waits in `pendingReview` until you call
    #     `UpdateTableMigration` with `requestedState` set to `queued`. If you
    #     don't continue or cancel the migration within 30 days, the
    #     migration fails with `internalError`.
    #
    #   * `false` - The migration continues without waiting for review. This
    #     is the default.
    #
    # @option params [required, Types::MigrationOutputConfiguration] :migration_output
    #   The bucket and prefixes that the migration writes its reports to. The
    #   bucket must be a general purpose bucket in your account and in the
    #   same Region as the table bucket, and the migration role must be able
    #   to write objects to it. Otherwise, the migration fails when it writes
    #   its first report.
    #
    # @return [Types::StartTableMigrationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::StartTableMigrationResponse#migration_id #migration_id} => String
    #   * {Types::StartTableMigrationResponse#state #state} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.start_table_migration({
    #     role_arn: "RoleArn", # required
    #     destination_table: { # required
    #       table_bucket_arn: "TableBucketARN", # required
    #       namespace: "NamespaceName", # required
    #       name: "TableName", # required
    #       encryption_configuration: {
    #         sse_algorithm: "AES256", # required, accepts AES256, aws:kms
    #         kms_key_arn: "EncryptionConfigurationKmsKeyArnString",
    #       },
    #       storage_class_configuration: {
    #         storage_class: "STANDARD", # required, accepts STANDARD, INTELLIGENT_TIERING
    #       },
    #       tags: {
    #         "TagKey" => "TagValue",
    #       },
    #       properties: {
    #         write_format: "parquet", # accepts parquet
    #         iceberg_format_version: 1,
    #         compression_codec: "zstd", # accepts zstd, snappy, gzip, uncompressed
    #         dictionary_encoding: false,
    #       },
    #       schema: {
    #         type: "struct", # required, accepts struct
    #         fields: [ # required
    #           {
    #             id: 1, # required
    #             name: "String", # required
    #             type: { # required
    #             },
    #             required: false, # required
    #             doc: "String",
    #           },
    #         ],
    #         schema_id: 1,
    #         identifier_field_ids: [1],
    #       },
    #       iceberg_sort_order: {
    #         order_id: 1, # required
    #         fields: [ # required
    #           {
    #             source_id: 1, # required
    #             transform: "String", # required
    #             direction: "asc", # required, accepts asc, desc
    #             null_order: "nulls-first", # required, accepts nulls-first, nulls-last
    #           },
    #         ],
    #       },
    #     },
    #     source_type: "glueTable", # required, accepts glueTable
    #     source: { # required
    #       glue_table: {
    #         catalog_id: "GlueTableSourceCatalogIdString", # required
    #         database_name: "GlueTableSourceDatabaseNameString", # required
    #         table_name: "GlueTableSourceTableNameString", # required
    #       },
    #     },
    #     data_migration: {
    #       maintenance_settings: {
    #         iceberg_compaction: {
    #           target_file_size_mb: 1,
    #           strategy: "auto", # accepts auto, binpack, sort, z-order
    #         },
    #         iceberg_snapshot_management: {
    #           min_snapshots_to_keep: 1,
    #           max_snapshot_age_hours: 1,
    #         },
    #       },
    #       migration_policies: {
    #         unmatched_source_fields_policy: "fail", # accepts fail, drop
    #         incompatible_values_policy: "fail", # accepts fail, setNull
    #       },
    #     },
    #     review_migration_plan: false,
    #     migration_output: { # required
    #       bucket: "S3BucketARN", # required
    #       prefixes: {
    #         table_compatibility_report: "MigrationReportPrefix",
    #         object_compatibility_report: "MigrationReportPrefix",
    #         object_migration_report: "MigrationReportPrefix",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.migration_id #=> String
    #   resp.state #=> String, one of "new", "planning", "pendingReview", "queued", "migrating", "succeeded", "failed", "cancelling", "cancelled"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/StartTableMigration AWS API Documentation
    #
    # @overload start_table_migration(params = {})
    # @param [Hash] params ({})
    def start_table_migration(params = {}, options = {})
      req = build_request(:start_table_migration, params)
      req.send_request(options)
    end

    # Migrates the changes in the source table since the previous start or
    # sync, such as added and deleted source objects, into the destination
    # table. The sync runs asynchronously: this operation returns the
    # migration ID of the sync and its initial state, and you track progress
    # with `GetTableMigration`.
    #
    # A sync uses the source, destination, and data migration settings of
    # the table's migration, and plans the work and writes its reports in
    # the same way as `StartTableMigration`. You can sync after a start or
    # sync that succeeded, failed, or was cancelled, if an earlier start or
    # sync of the table has a valid plan (`hasValidPlan`). You can't sync a
    # table while a start or sync is in progress for it, and you can sync a
    # table until you call `CompleteTableMigration` for it.
    #
    # If you overwrite a source object after an earlier migration migrated
    # it, the sync fails. If no earlier start or sync of the table has a
    # valid plan, you can't sync the table. To migrate it again, delete the
    # destination table and start a new migration.
    #
    # Permissions
    # : * You must have the `s3tables:SyncTableMigration` permission to use
    #     this operation.
    #
    #   * You must have the `iam:PassRole` permission on the role that you
    #     specify in `roleARN`, with a condition that allows passing it to
    #     `migration.s3tables.amazonaws.com`. Set the
    #     `iam:AssociatedResourceArn` condition key to the table ARN.
    #
    # @option params [required, String] :role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that the sync uses to
    #   read the source table and its data and to write the destination table
    #   and the reports. The role must be in your account, and its trust
    #   policy must allow `migration.s3tables.amazonaws.com` to assume it. You
    #   can limit the trust policy to the destination table bucket with the
    #   `aws:SourceArn` and `aws:SourceAccount` condition keys.
    #
    # @option params [required, String] :table_arn
    #   The Amazon Resource Name (ARN) of the destination table to sync. The
    #   table must have a migration, and you must not have called
    #   `CompleteTableMigration` for it.
    #
    # @option params [Boolean] :review_migration_plan
    #   Specifies whether the sync waits in the `pendingReview` state, so that
    #   you can review the compatibility reports before it migrates any data.
    #   Valid values:
    #
    #   * `true` - The sync waits in `pendingReview` until you call
    #     `UpdateTableMigration` with `requestedState` set to `queued`. If you
    #     don't continue or cancel the sync within 30 days, the sync fails
    #     with `internalError`.
    #
    #   * `false` - The sync continues without waiting for review. This is the
    #     default.
    #
    # @option params [required, Types::MigrationOutputConfiguration] :migration_output
    #   The bucket and prefixes that the sync writes its reports to. The
    #   bucket must be a general purpose bucket in your account and in the
    #   same Region as the table bucket, and the migration role must be able
    #   to write objects to it. Otherwise, the migration fails when it writes
    #   its first report.
    #
    # @return [Types::SyncTableMigrationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::SyncTableMigrationResponse#migration_id #migration_id} => String
    #   * {Types::SyncTableMigrationResponse#state #state} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.sync_table_migration({
    #     role_arn: "RoleArn", # required
    #     table_arn: "TableARN", # required
    #     review_migration_plan: false,
    #     migration_output: { # required
    #       bucket: "S3BucketARN", # required
    #       prefixes: {
    #         table_compatibility_report: "MigrationReportPrefix",
    #         object_compatibility_report: "MigrationReportPrefix",
    #         object_migration_report: "MigrationReportPrefix",
    #       },
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.migration_id #=> String
    #   resp.state #=> String, one of "new", "planning", "pendingReview", "queued", "migrating", "succeeded", "failed", "cancelling", "cancelled"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/SyncTableMigration AWS API Documentation
    #
    # @overload sync_table_migration(params = {})
    # @param [Hash] params ({})
    def sync_table_migration(params = {}, options = {})
      req = build_request(:sync_table_migration, params)
      req.send_request(options)
    end

    # Applies one or more user-defined tags to an Amazon S3 Tables resource
    # or updates existing tags. Each tag is a label consisting of a key and
    # value pair. Tags can help you organize, track costs for, and control
    # access to your resources. You can add up to 50 tags for each S3
    # resource.
    #
    # <note markdown="1"> For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3 resources][1].
    #
    #  </note>
    #
    # Permissions
    #
    # : For tables, table buckets, and S3 Storage Lens for Tables
    #   configurations, you must have the `s3tables:TagResource` permission
    #   to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Tables resource that
    #   you're applying tags to. The tagged resource can be a table bucket, a
    #   table, or an S3 Storage Lens for Tables configuration. For a list of
    #   all S3 resources that support tagging, see [Managing tags for Amazon
    #   S3 resources][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, Hash<String,String>] :tags
    #   The user-defined tag that you want to add to the specified S3 Tables
    #   resource. For more information, see [Tagging for cost allocation or
    #   attribute-based access control (ABAC)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes the specified user-defined tags from an Amazon S3 Tables
    # resource. You can pass one or more tag keys.
    #
    # <note markdown="1"> For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3 resources][1].
    #
    #  </note>
    #
    # Permissions
    #
    # : For tables, table buckets, and S3 Storage Lens for Tables
    #   configurations, you must have the `s3tables:UntagResource`
    #   permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Tables resource that
    #   you're removing tags from. The tagged resource can be a table bucket,
    #   a table, or an S3 Storage Lens for Tables configuration. For a list of
    #   all S3 resources that support tagging, see [Managing tags for Amazon
    #   S3 resources][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, Array<String>] :tag_keys
    #   The array of tag keys that you're removing from the S3 Tables
    #   resource. For more information, see [Tagging for cost allocation or
    #   attribute-based access control (ABAC)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the metadata location for a table. The metadata location of a
    # table must be an S3 URI that begins with the table's warehouse
    # location. The metadata location for an Apache Iceberg table must end
    # with `.metadata.json`, or if the metadata file is Gzip-compressed,
    # `.metadata.json.gz`.
    #
    # Permissions
    #
    # : You must have the `s3tables:UpdateTableMetadataLocation` permission
    #   to use this operation.
    #
    # @option params [required, String] :table_bucket_arn
    #   The Amazon Resource Name (ARN) of the table bucket.
    #
    # @option params [required, String] :namespace
    #   The namespace of the table.
    #
    # @option params [required, String] :name
    #   The name of the table.
    #
    # @option params [required, String] :version_token
    #   The version token of the table.
    #
    # @option params [required, String] :metadata_location
    #   The new metadata location for the table.
    #
    # @return [Types::UpdateTableMetadataLocationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateTableMetadataLocationResponse#name #name} => String
    #   * {Types::UpdateTableMetadataLocationResponse#table_arn #table_arn} => String
    #   * {Types::UpdateTableMetadataLocationResponse#namespace #namespace} => Array&lt;String&gt;
    #   * {Types::UpdateTableMetadataLocationResponse#version_token #version_token} => String
    #   * {Types::UpdateTableMetadataLocationResponse#metadata_location #metadata_location} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_table_metadata_location({
    #     table_bucket_arn: "TableBucketARN", # required
    #     namespace: "NamespaceName", # required
    #     name: "TableName", # required
    #     version_token: "VersionToken", # required
    #     metadata_location: "MetadataLocation", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.name #=> String
    #   resp.table_arn #=> String
    #   resp.namespace #=> Array
    #   resp.namespace[0] #=> String
    #   resp.version_token #=> String
    #   resp.metadata_location #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/UpdateTableMetadataLocation AWS API Documentation
    #
    # @overload update_table_metadata_location(params = {})
    # @param [Hash] params ({})
    def update_table_metadata_location(params = {}, options = {})
      req = build_request(:update_table_metadata_location, params)
      req.send_request(options)
    end

    # Requests a state change for a migration. Identify the migration by its
    # `migrationId` or by the `tableARN` of its destination table.
    #
    # Set `requestedState` to `queued` to continue a migration in the
    # `pendingReview` state. The migration then moves to `queued` or
    # `migrating`. Set it to `cancelled` to cancel a migration that's
    # `new`, `planning`, `pendingReview`, `queued`, or `migrating`. A
    # migration in the `new` state moves directly to `cancelled`. From the
    # other states, the migration moves to `cancelling` and finishes the
    # work in progress. It then ends in the `cancelled` state, or in the
    # `failed` state if any objects failed to migrate. Data that the
    # migration already committed stays in the destination table.
    #
    # If you request `queued` for a migration that's already `queued` or
    # `migrating`, the request fails with a `ConflictException`. From any
    # other state except `pendingReview`, it fails with a
    # `BadRequestException`.
    #
    # Permissions
    # : * You must have the `s3tables:UpdateTableMigration` permission to
    #     use this operation.
    #
    #   ^
    #
    # @option params [String] :table_arn
    #   The Amazon Resource Name (ARN) of the destination table. Updates the
    #   table's most recent migration. Until the migration creates the
    #   destination table, specify `migrationId`. Specify either `tableARN` or
    #   `migrationId`, not both.
    #
    # @option params [String] :migration_id
    #   The ID of the migration to update. Specify either `migrationId` or
    #   `tableARN`, not both.
    #
    # @option params [required, String] :requested_state
    #   The state to move the migration to: `queued` to continue a migration
    #   in the `pendingReview` state, or `cancelled` to cancel a migration in
    #   the `new`, `planning`, `pendingReview`, `queued`, or `migrating`
    #   state.
    #
    # @option params [String] :update_description
    #   A description of the update, up to 1,024 characters, with no control
    #   characters. `GetTableMigration` doesn't return it.
    #
    # @return [Types::UpdateTableMigrationResponse] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateTableMigrationResponse#migration_id #migration_id} => String
    #   * {Types::UpdateTableMigrationResponse#state #state} => String
    #   * {Types::UpdateTableMigrationResponse#table_arn #table_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_table_migration({
    #     table_arn: "TableARN",
    #     migration_id: "MigrationId",
    #     requested_state: "queued", # required, accepts queued, cancelled
    #     update_description: "UpdateTableMigrationRequestUpdateDescriptionString",
    #   })
    #
    # @example Response structure
    #
    #   resp.migration_id #=> String
    #   resp.state #=> String, one of "new", "planning", "pendingReview", "queued", "migrating", "succeeded", "failed", "cancelling", "cancelled"
    #   resp.table_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3tables-2018-05-10/UpdateTableMigration AWS API Documentation
    #
    # @overload update_table_migration(params = {})
    # @param [Hash] params ({})
    def update_table_migration(params = {}, options = {})
      req = build_request(:update_table_migration, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::S3Tables')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-s3tables'
      context[:gem_version] = '1.51.0'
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
