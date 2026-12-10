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

module Aws::S3Vectors
  # An API client for S3Vectors.  To construct a client, you need to configure a `:region` and `:credentials`.
  #
  #     client = Aws::S3Vectors::Client.new(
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

    @identifier = :s3vectors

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
    add_plugin(Aws::S3Vectors::Plugins::Endpoints)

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
    #   @option options [Aws::S3Vectors::EndpointProvider] :endpoint_provider
    #     The endpoint provider used to resolve endpoints. Any object that responds to
    #     `#resolve_endpoint(parameters)` where `parameters` is a Struct similar to
    #     `Aws::S3Vectors::EndpointParameters`.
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

    # Creates a vector index within a vector bucket. To specify the vector
    # bucket, you must use either the vector bucket name or the vector
    # bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:CreateIndex` permission to use this
    #   operation.
    #
    #   You must have the `s3vectors:TagResource` permission in addition to
    #   `s3vectors:CreateIndex` permission to create a vector index with
    #   tags.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket to create the vector index in.
    #
    # @option params [String] :vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket to create the
    #   vector index in.
    #
    # @option params [required, String] :index_name
    #   The name of the vector index to create.
    #
    # @option params [required, String] :data_type
    #   The data type of the vectors to be inserted into the vector index.
    #
    # @option params [required, Integer] :dimension
    #   The dimensions of the vectors to be inserted into the vector index.
    #
    # @option params [required, String] :distance_metric
    #   The distance metric to be used for similarity search.
    #
    # @option params [Types::MetadataConfiguration] :metadata_configuration
    #   The metadata configuration for the vector index.
    #
    # @option params [Types::EncryptionConfiguration] :encryption_configuration
    #   The encryption configuration for a vector index. By default, if you
    #   don't specify, all new vectors in the vector index will use the
    #   encryption configuration of the vector bucket.
    #
    # @option params [Hash<String,String>] :tags
    #   An array of user-defined tags that you would like to apply to the
    #   vector index that you are creating. A tag is a key-value pair that you
    #   apply to your resources. Tags can help you organize, track costs, and
    #   control access to resources. For more information, see [Tagging for
    #   cost allocation or attribute-based access control (ABAC)][1].
    #
    #   <note markdown="1"> You must have the `s3vectors:TagResource` permission in addition to
    #   `s3vectors:CreateIndex` permission to create a vector index with tags.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #
    # @return [Types::CreateIndexOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateIndexOutput#index_arn #index_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_index({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #     index_name: "IndexName", # required
    #     data_type: "float32", # required, accepts float32
    #     dimension: 1, # required
    #     distance_metric: "euclidean", # required, accepts euclidean, cosine
    #     metadata_configuration: {
    #       non_filterable_metadata_keys: ["MetadataKey"],
    #       text_search_configurations: [
    #         {
    #           metadata_key: "MetadataKey", # required
    #           language: "en", # accepts en, fr, es, pt, it, de, nl, zh, ja, ko
    #           status: "ACTIVE", # accepts ACTIVE, BUILDING
    #         },
    #       ],
    #     },
    #     encryption_configuration: {
    #       sse_type: "AES256", # accepts AES256, aws:kms
    #       kms_key_arn: "KmsKeyArn",
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.index_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/CreateIndex AWS API Documentation
    #
    # @overload create_index(params = {})
    # @param [Hash] params ({})
    def create_index(params = {}, options = {})
      req = build_request(:create_index, params)
      req.send_request(options)
    end

    # Creates a vector bucket in the Amazon Web Services Region that you
    # want your bucket to be in.
    #
    # Permissions
    #
    # : You must have the `s3vectors:CreateVectorBucket` permission to use
    #   this operation.
    #
    #   You must have the `s3vectors:TagResource` permission in addition to
    #   `s3vectors:CreateVectorBucket` permission to create a vector bucket
    #   with tags.
    #
    # @option params [required, String] :vector_bucket_name
    #   The name of the vector bucket to create.
    #
    # @option params [Types::EncryptionConfiguration] :encryption_configuration
    #   The encryption configuration for the vector bucket. By default, if you
    #   don't specify, all new vectors in Amazon S3 vector buckets use
    #   server-side encryption with Amazon S3 managed keys (SSE-S3),
    #   specifically `AES256`.
    #
    # @option params [Hash<String,String>] :tags
    #   An array of user-defined tags that you would like to apply to the
    #   vector bucket that you are creating. A tag is a key-value pair that
    #   you apply to your resources. Tags can help you organize and control
    #   access to resources. For more information, see [Tagging for cost
    #   allocation or attribute-based access control (ABAC)][1].
    #
    #   <note markdown="1"> You must have the `s3vectors:TagResource` permission in addition to
    #   `s3vectors:CreateVectorBucket` permission to create a vector bucket
    #   with tags.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #
    # @return [Types::CreateVectorBucketOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::CreateVectorBucketOutput#vector_bucket_arn #vector_bucket_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.create_vector_bucket({
    #     vector_bucket_name: "VectorBucketName", # required
    #     encryption_configuration: {
    #       sse_type: "AES256", # accepts AES256, aws:kms
    #       kms_key_arn: "KmsKeyArn",
    #     },
    #     tags: {
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.vector_bucket_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/CreateVectorBucket AWS API Documentation
    #
    # @overload create_vector_bucket(params = {})
    # @param [Hash] params ({})
    def create_vector_bucket(params = {}, options = {})
      req = build_request(:create_vector_bucket, params)
      req.send_request(options)
    end

    # Deletes a vector index. To specify the vector index, you can either
    # use both the vector bucket name and vector index name, or use the
    # vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:DeleteIndex` permission to use this
    #   operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index to delete.
    #
    # @option params [String] :index_arn
    #   The ARN of the vector index to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_index({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteIndex AWS API Documentation
    #
    # @overload delete_index(params = {})
    # @param [Hash] params ({})
    def delete_index(params = {}, options = {})
      req = build_request(:delete_index, params)
      req.send_request(options)
    end

    # Deletes a vector bucket. All vector indexes in the vector bucket must
    # be deleted before the vector bucket can be deleted. To perform this
    # operation, you must use either the vector bucket name or the vector
    # bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:DeleteVectorBucket` permission to use
    #   this operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket to delete.
    #
    # @option params [String] :vector_bucket_arn
    #   The ARN of the vector bucket to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_vector_bucket({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorBucket AWS API Documentation
    #
    # @overload delete_vector_bucket(params = {})
    # @param [Hash] params ({})
    def delete_vector_bucket(params = {}, options = {})
      req = build_request(:delete_vector_bucket, params)
      req.send_request(options)
    end

    # Deletes a vector bucket policy. To specify the bucket, you must use
    # either the vector bucket name or the vector bucket Amazon Resource
    # Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:DeleteVectorBucketPolicy` permission to
    #   use this operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket to delete the policy from.
    #
    # @option params [String] :vector_bucket_arn
    #   The ARN of the vector bucket to delete the policy from.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_vector_bucket_policy({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorBucketPolicy AWS API Documentation
    #
    # @overload delete_vector_bucket_policy(params = {})
    # @param [Hash] params ({})
    def delete_vector_bucket_policy(params = {}, options = {})
      req = build_request(:delete_vector_bucket_policy, params)
      req.send_request(options)
    end

    # Deletes one or more vectors in a vector index. To specify the vector
    # index, you can either use both the vector bucket name and vector index
    # name, or use the vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:DeleteVectors` permission to use this
    #   operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index that contains a vector you want to
    #   delete.
    #
    # @option params [String] :index_arn
    #   The ARN of the vector index that contains a vector you want to delete.
    #
    # @option params [required, Array<String>] :keys
    #   The keys of the vectors to delete.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.delete_vectors({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #     keys: ["VectorKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectors AWS API Documentation
    #
    # @overload delete_vectors(params = {})
    # @param [Hash] params ({})
    def delete_vectors(params = {}, options = {})
      req = build_request(:delete_vectors, params)
      req.send_request(options)
    end

    # Returns vector index attributes. To specify the vector index, you can
    # either use both the vector bucket name and the vector index name, or
    # use the vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:GetIndex` permission to use this
    #   operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index.
    #
    # @option params [String] :index_arn
    #   The ARN of the vector index.
    #
    # @return [Types::GetIndexOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetIndexOutput#index #index} => Types::Index
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_index({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.index.vector_bucket_name #=> String
    #   resp.index.index_name #=> String
    #   resp.index.index_arn #=> String
    #   resp.index.creation_time #=> Time
    #   resp.index.data_type #=> String, one of "float32"
    #   resp.index.dimension #=> Integer
    #   resp.index.distance_metric #=> String, one of "euclidean", "cosine"
    #   resp.index.metadata_configuration.non_filterable_metadata_keys #=> Array
    #   resp.index.metadata_configuration.non_filterable_metadata_keys[0] #=> String
    #   resp.index.metadata_configuration.text_search_configurations #=> Array
    #   resp.index.metadata_configuration.text_search_configurations[0].metadata_key #=> String
    #   resp.index.metadata_configuration.text_search_configurations[0].language #=> String, one of "en", "fr", "es", "pt", "it", "de", "nl", "zh", "ja", "ko"
    #   resp.index.metadata_configuration.text_search_configurations[0].status #=> String, one of "ACTIVE", "BUILDING"
    #   resp.index.encryption_configuration.sse_type #=> String, one of "AES256", "aws:kms"
    #   resp.index.encryption_configuration.kms_key_arn #=> String
    #   resp.index.index_mode #=> String, one of "CLASSIC", "ENHANCED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetIndex AWS API Documentation
    #
    # @overload get_index(params = {})
    # @param [Hash] params ({})
    def get_index(params = {}, options = {})
      req = build_request(:get_index, params)
      req.send_request(options)
    end

    # Returns vector bucket attributes. To specify the bucket, you must use
    # either the vector bucket name or the vector bucket Amazon Resource
    # Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:GetVectorBucket` permission to use this
    #   operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket to retrieve information about.
    #
    # @option params [String] :vector_bucket_arn
    #   The ARN of the vector bucket to retrieve information about.
    #
    # @return [Types::GetVectorBucketOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetVectorBucketOutput#vector_bucket #vector_bucket} => Types::VectorBucket
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_vector_bucket({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.vector_bucket.vector_bucket_name #=> String
    #   resp.vector_bucket.vector_bucket_arn #=> String
    #   resp.vector_bucket.creation_time #=> Time
    #   resp.vector_bucket.encryption_configuration.sse_type #=> String, one of "AES256", "aws:kms"
    #   resp.vector_bucket.encryption_configuration.kms_key_arn #=> String
    #   resp.vector_bucket.default_index_mode #=> String, one of "CLASSIC", "ENHANCED"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucket AWS API Documentation
    #
    # @overload get_vector_bucket(params = {})
    # @param [Hash] params ({})
    def get_vector_bucket(params = {}, options = {})
      req = build_request(:get_vector_bucket, params)
      req.send_request(options)
    end

    # Gets the server access logging configuration for a vector bucket. To
    # specify the bucket, use either the vector bucket name or the vector
    # bucket Amazon Resource Name (ARN). For more information, see [Server
    # access logging for vector buckets][1] in the *Amazon Simple Storage
    # Service User Guide*.
    #
    # Permissions
    #
    # : You must have the `s3vectors:GetVectorBucketLogging` permission to
    #   use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket. Specify either `vectorBucketName` or
    #   `vectorBucketArn`.
    #
    # @option params [String] :vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket. Specify either
    #   `vectorBucketName` or `vectorBucketArn`.
    #
    # @return [Types::GetVectorBucketLoggingOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetVectorBucketLoggingOutput#vector_bucket_logging_status #vector_bucket_logging_status} => Types::VectorBucketLoggingStatus
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_vector_bucket_logging({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.vector_bucket_logging_status.logging_enabled.target_bucket #=> String
    #   resp.vector_bucket_logging_status.logging_enabled.target_prefix #=> String
    #   resp.vector_bucket_logging_status.logging_enabled.target_object_key_format.partitioned_prefix.partition_date_source #=> String, one of "EventTime", "DeliveryTime"
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketLogging AWS API Documentation
    #
    # @overload get_vector_bucket_logging(params = {})
    # @param [Hash] params ({})
    def get_vector_bucket_logging(params = {}, options = {})
      req = build_request(:get_vector_bucket_logging, params)
      req.send_request(options)
    end

    # Gets details about a vector bucket policy. To specify the bucket, you
    # must use either the vector bucket name or the vector bucket Amazon
    # Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:GetVectorBucketPolicy` permission to
    #   use this operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket.
    #
    # @option params [String] :vector_bucket_arn
    #   The ARN of the vector bucket.
    #
    # @return [Types::GetVectorBucketPolicyOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetVectorBucketPolicyOutput#policy #policy} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_vector_bucket_policy({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #   })
    #
    # @example Response structure
    #
    #   resp.policy #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketPolicy AWS API Documentation
    #
    # @overload get_vector_bucket_policy(params = {})
    # @param [Hash] params ({})
    def get_vector_bucket_policy(params = {}, options = {})
      req = build_request(:get_vector_bucket_policy, params)
      req.send_request(options)
    end

    # Returns vector attributes. To specify the vector index, you can either
    # use both the vector bucket name and the vector index name, or use the
    # vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:GetVectors` permission to use this
    #   operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index.
    #
    # @option params [String] :index_arn
    #   The ARN of the vector index.
    #
    # @option params [required, Array<String>] :keys
    #   The names of the vectors you want to return attributes for.
    #
    # @option params [Boolean] :return_data
    #   Indicates whether to include the vector data in the response. The
    #   default value is `false`.
    #
    # @option params [Boolean] :return_metadata
    #   Indicates whether to include metadata in the response. The default
    #   value is `false`.
    #
    # @return [Types::GetVectorsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::GetVectorsOutput#vectors #vectors} => Array&lt;Types::GetOutputVector&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.get_vectors({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #     keys: ["VectorKey"], # required
    #     return_data: false,
    #     return_metadata: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.vectors #=> Array
    #   resp.vectors[0].key #=> String
    #   resp.vectors[0].data.float32 #=> Array
    #   resp.vectors[0].data.float32[0] #=> Float
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectors AWS API Documentation
    #
    # @overload get_vectors(params = {})
    # @param [Hash] params ({})
    def get_vectors(params = {}, options = {})
      req = build_request(:get_vectors, params)
      req.send_request(options)
    end

    # Returns a list of all the vector indexes within the specified vector
    # bucket. To specify the bucket, you must use either the vector bucket
    # name or the vector bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:ListIndexes` permission to use this
    #   operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector indexes.
    #
    # @option params [String] :vector_bucket_arn
    #   The ARN of the vector bucket that contains the vector indexes.
    #
    # @option params [Integer] :max_results
    #   The maximum number of items to be returned in the response.
    #
    # @option params [String] :next_token
    #   The previous pagination token.
    #
    # @option params [String] :prefix
    #   Limits the response to vector indexes that begin with the specified
    #   prefix.
    #
    # @return [Types::ListIndexesOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListIndexesOutput#next_token #next_token} => String
    #   * {Types::ListIndexesOutput#indexes #indexes} => Array&lt;Types::IndexSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_indexes({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #     max_results: 1,
    #     next_token: "ListIndexesNextToken",
    #     prefix: "ListIndexesPrefix",
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.indexes #=> Array
    #   resp.indexes[0].vector_bucket_name #=> String
    #   resp.indexes[0].index_name #=> String
    #   resp.indexes[0].index_arn #=> String
    #   resp.indexes[0].creation_time #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListIndexes AWS API Documentation
    #
    # @overload list_indexes(params = {})
    # @param [Hash] params ({})
    def list_indexes(params = {}, options = {})
      req = build_request(:list_indexes, params)
      req.send_request(options)
    end

    # Lists all of the tags applied to a specified Amazon S3 Vectors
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
    # : For vector buckets and vector indexes, you must have the
    #   `s3vectors:ListTagsForResource` permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource that
    #   you want to list tags for. The tagged resource can be a vector bucket
    #   or a vector index.
    #
    # @return [Types::ListTagsForResourceOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListTagsForResourceOutput#tags #tags} => Hash&lt;String,String&gt;
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_tags_for_resource({
    #     resource_arn: "ResourceARN", # required
    #   })
    #
    # @example Response structure
    #
    #   resp.tags #=> Hash
    #   resp.tags["TagKey"] #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListTagsForResource AWS API Documentation
    #
    # @overload list_tags_for_resource(params = {})
    # @param [Hash] params ({})
    def list_tags_for_resource(params = {}, options = {})
      req = build_request(:list_tags_for_resource, params)
      req.send_request(options)
    end

    # Returns a list of all the vector buckets that are owned by the
    # authenticated sender of the request.
    #
    # Permissions
    #
    # : You must have the `s3vectors:ListVectorBuckets` permission to use
    #   this operation.
    #
    # @option params [Integer] :max_results
    #   The maximum number of vector buckets to be returned in the response.
    #
    # @option params [String] :next_token
    #   The previous pagination token.
    #
    # @option params [String] :prefix
    #   Limits the response to vector buckets that begin with the specified
    #   prefix.
    #
    # @return [Types::ListVectorBucketsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListVectorBucketsOutput#next_token #next_token} => String
    #   * {Types::ListVectorBucketsOutput#vector_buckets #vector_buckets} => Array&lt;Types::VectorBucketSummary&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_vector_buckets({
    #     max_results: 1,
    #     next_token: "ListVectorBucketsNextToken",
    #     prefix: "ListVectorBucketsPrefix",
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.vector_buckets #=> Array
    #   resp.vector_buckets[0].vector_bucket_name #=> String
    #   resp.vector_buckets[0].vector_bucket_arn #=> String
    #   resp.vector_buckets[0].creation_time #=> Time
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListVectorBuckets AWS API Documentation
    #
    # @overload list_vector_buckets(params = {})
    # @param [Hash] params ({})
    def list_vector_buckets(params = {}, options = {})
      req = build_request(:list_vector_buckets, params)
      req.send_request(options)
    end

    # List vectors in the specified vector index. To specify the vector
    # index, you can either use both the vector bucket name and the vector
    # index name, or use the vector index Amazon Resource Name (ARN).
    #
    # `ListVectors` operations proceed sequentially; however, for faster
    # performance on a large number of vectors in a vector index,
    # applications can request a parallel `ListVectors` operation by
    # providing the `segmentCount` and `segmentIndex` parameters.
    #
    # Permissions
    #
    # : You must have the `s3vectors:ListVectors` permission to use this
    #   operation. Additional permissions are required based on the request
    #   parameters you specify:
    #
    #   * With only `s3vectors:ListVectors` permission, you can list vector
    #     keys when `returnData` and `returnMetadata` are both set to false
    #     or not specified..
    #
    #   * If you set `returnData` or `returnMetadata` to true, you must have
    #     both `s3vectors:ListVectors` and `s3vectors:GetVectors`
    #     permissions. The request fails with a `403 Forbidden` error if you
    #     request vector data or metadata without the `s3vectors:GetVectors`
    #     permission.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket.
    #
    # @option params [String] :index_name
    #   The name of the vector index.
    #
    # @option params [String] :index_arn
    #   The Amazon resource Name (ARN) of the vector index.
    #
    # @option params [Integer] :max_results
    #   The maximum number of vectors to return on a page.
    #
    #   If you don't specify `maxResults`, the `ListVectors` operation uses a
    #   default value of 500.
    #
    #   If the processed dataset size exceeds 60 MB before reaching the
    #   `maxResults` value, the operation stops and returns the vectors that
    #   are retrieved up to that point, along with a `nextToken` that you can
    #   use in a subsequent request to retrieve the next set of results.
    #
    # @option params [String] :next_token
    #   Pagination token from a previous request. The value of this field is
    #   empty for an initial request.
    #
    # @option params [Integer] :segment_count
    #   For a parallel `ListVectors` request, `segmentCount` represents the
    #   total number of vector segments into which the `ListVectors` operation
    #   will be divided. The value of `segmentCount` corresponds to the number
    #   of application workers that will perform the parallel `ListVectors`
    #   operation. For example, if you want to use four application threads to
    #   list vectors in a vector index, specify a `segmentCount` value of 4.
    #
    #   If you specify a `segmentCount` value of 1, the `ListVectors`
    #   operation will be sequential rather than parallel.
    #
    #   If you specify `segmentCount`, you must also specify `segmentIndex`.
    #
    # @option params [Integer] :segment_index
    #   For a parallel `ListVectors` request, `segmentIndex` is the index of
    #   the segment from which to list vectors in the current request. It
    #   identifies an individual segment to be listed by an application
    #   worker.
    #
    #   Segment IDs are zero-based, so the first segment is always 0. For
    #   example, if you want to use four application threads to list vectors
    #   in a vector index, then the first thread specifies a `segmentIndex`
    #   value of 0, the second thread specifies 1, and so on.
    #
    #   The value of `segmentIndex` must be less than the value provided for
    #   `segmentCount`.
    #
    #   If you provide `segmentIndex`, you must also provide `segmentCount`.
    #
    # @option params [Boolean] :return_data
    #   If true, the vector data of each vector will be included in the
    #   response. The default value is `false`.
    #
    # @option params [Boolean] :return_metadata
    #   If true, the metadata associated with each vector will be included in
    #   the response. The default value is `false`.
    #
    # @return [Types::ListVectorsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::ListVectorsOutput#next_token #next_token} => String
    #   * {Types::ListVectorsOutput#vectors #vectors} => Array&lt;Types::ListOutputVector&gt;
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.list_vectors({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #     max_results: 1,
    #     next_token: "ListVectorsNextToken",
    #     segment_count: 1,
    #     segment_index: 1,
    #     return_data: false,
    #     return_metadata: false,
    #   })
    #
    # @example Response structure
    #
    #   resp.next_token #=> String
    #   resp.vectors #=> Array
    #   resp.vectors[0].key #=> String
    #   resp.vectors[0].data.float32 #=> Array
    #   resp.vectors[0].data.float32[0] #=> Float
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListVectors AWS API Documentation
    #
    # @overload list_vectors(params = {})
    # @param [Hash] params ({})
    def list_vectors(params = {}, options = {})
      req = build_request(:list_vectors, params)
      req.send_request(options)
    end

    # Updates the default index mode for a vector bucket. The updated
    # default applies to vector indexes that you create after the request
    # succeeds. The operation doesn't change existing vector indexes. To
    # specify the vector bucket, you must use either the vector bucket name
    # or the vector bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:PutVectorBucketDefaultIndexMode`
    #   permission to use this operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket to update.
    #
    # @option params [String] :vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket to update.
    #
    # @option params [required, String] :default_index_mode
    #   The default mode to assign to new vector indexes in the vector bucket.
    #   This change doesn't affect existing vector indexes.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_vector_bucket_default_index_mode({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #     default_index_mode: "CLASSIC", # required, accepts CLASSIC, ENHANCED
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketDefaultIndexMode AWS API Documentation
    #
    # @overload put_vector_bucket_default_index_mode(params = {})
    # @param [Hash] params ({})
    def put_vector_bucket_default_index_mode(params = {}, options = {})
      req = build_request(:put_vector_bucket_default_index_mode, params)
      req.send_request(options)
    end

    # Sets, updates, or removes the server access logging configuration for
    # a vector bucket. When logging is enabled, Amazon S3 delivers a record
    # of the requests made to the vector bucket and its vector indexes to
    # the target general purpose bucket that you specify. To disable
    # logging, call this operation with an empty
    # `vectorBucketLoggingStatus`. For more information, see [Server access
    # logging for vector buckets][1] in the *Amazon Simple Storage Service
    # User Guide*.
    #
    # To specify the vector bucket, use either the vector bucket name or the
    # vector bucket Amazon Resource Name (ARN).
    #
    # When you enable or update logging, `PutVectorBucketLogging` checks
    # that the target bucket is in the same Amazon Web Services Region and
    # owned by the same Amazon Web Services account as the vector bucket,
    # doesn't use SSE-KMS or DSSE-KMS default encryption, and doesn't have
    # S3 Object Lock enabled. If a check fails, the request returns a
    # `ValidationException` that identifies the failed requirement.
    #
    # Permissions
    #
    # : You must have the `s3vectors:PutVectorBucketLogging` permission to
    #   use this operation.
    #
    #   To enable or update logging, you also need the `s3:ListBucket`,
    #   `s3:GetBucketLocation`, `s3:GetEncryptionConfiguration`, and
    #   `s3:GetBucketObjectLockConfiguration` permissions on the target
    #   bucket. S3 Vectors uses your permissions to check the target bucket
    #   requirements.
    #
    #   To deliver logs, the target bucket must have a bucket policy that
    #   grants `s3:PutObject` to the logging service principal
    #   (`logging.s3.amazonaws.com`). If you enable logging with the Amazon
    #   Web Services SDKs, the Amazon Web Services CLI, or the S3 Vectors
    #   API, you must add this bucket policy. For more information, see
    #   [Server access logging for vector buckets][1] in the *Amazon Simple
    #   Storage Service User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket. Specify either `vectorBucketName` or
    #   `vectorBucketArn`.
    #
    # @option params [String] :vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket. Specify either
    #   `vectorBucketName` or `vectorBucketArn`.
    #
    # @option params [required, Types::VectorBucketLoggingStatus] :vector_bucket_logging_status
    #   The logging status to apply to the vector bucket. To disable logging,
    #   specify an empty `vectorBucketLoggingStatus`.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_vector_bucket_logging({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #     vector_bucket_logging_status: { # required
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketLogging AWS API Documentation
    #
    # @overload put_vector_bucket_logging(params = {})
    # @param [Hash] params ({})
    def put_vector_bucket_logging(params = {}, options = {})
      req = build_request(:put_vector_bucket_logging, params)
      req.send_request(options)
    end

    # Creates a bucket policy for a vector bucket. To specify the bucket,
    # you must use either the vector bucket name or the vector bucket Amazon
    # Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:PutVectorBucketPolicy` permission to
    #   use this operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket.
    #
    # @option params [String] :vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket.
    #
    # @option params [required, String] :policy
    #   The `JSON` that defines the policy. For more information about bucket
    #   policies for S3 Vectors, see [Managing vector bucket policies][1] in
    #   the *Amazon S3 User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-bucket-policy.html
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_vector_bucket_policy({
    #     vector_bucket_name: "VectorBucketName",
    #     vector_bucket_arn: "VectorBucketArn",
    #     policy: "VectorBucketPolicy", # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketPolicy AWS API Documentation
    #
    # @overload put_vector_bucket_policy(params = {})
    # @param [Hash] params ({})
    def put_vector_bucket_policy(params = {}, options = {})
      req = build_request(:put_vector_bucket_policy, params)
      req.send_request(options)
    end

    # Adds one or more vectors to a vector index. To specify the vector
    # index, you can either use both the vector bucket name and the vector
    # index name, or use the vector index Amazon Resource Name (ARN).
    #
    # For more information about limits, see [Limitations and
    # restrictions][1] in the *Amazon S3 User Guide*.
    #
    # <note markdown="1"> When inserting vector data into your vector index, you must provide
    # the vector data as `float32` (32-bit floating point) values. If you
    # pass higher-precision values to an Amazon Web Services SDK, S3 Vectors
    # converts the values to 32-bit floating point before storing them, and
    # `GetVectors`, `ListVectors`, and `QueryVectors` operations return the
    # float32 values. Different Amazon Web Services SDKs may have different
    # default numeric types, so ensure your vectors are properly formatted
    # as `float32` values regardless of which SDK you're using. For
    # example, in Python, use `numpy.float32` or explicitly cast your
    # values.
    #
    #  </note>
    #
    # Permissions
    #
    # : You must have the `s3vectors:PutVectors` permission to use this
    #   operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-limitations.html
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index where you want to write vectors.
    #
    # @option params [String] :index_arn
    #   The ARN of the vector index where you want to write vectors.
    #
    # @option params [required, Array<Types::PutInputVector>] :vectors
    #   The vectors to add to a vector index. The number of vectors in a
    #   single request must not exceed the resource capacity, otherwise the
    #   request will be rejected with the error `ServiceUnavailableException`
    #   with the error message "Currently unable to handle the request".
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.put_vectors({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #     vectors: [ # required
    #       {
    #         key: "VectorKey", # required
    #         data: { # required
    #           float32: [1.0],
    #         },
    #         metadata: {
    #         },
    #       },
    #     ],
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectors AWS API Documentation
    #
    # @overload put_vectors(params = {})
    # @param [Hash] params ({})
    def put_vectors(params = {}, options = {})
      req = build_request(:put_vectors, params)
      req.send_request(options)
    end

    # Returns matching vector keys from a vector index ranked by vector
    # similarity, full-text relevance, or both. Specify `queryVector` to
    # perform a vector search, specify `queryTexts` to perform a full-text
    # search, or specify both to perform a hybrid search. Full-text search
    # ranks results using BM25. Hybrid search combines the vector and
    # full-text rankings using Reciprocal Rank Fusion (RRF).
    #
    # Amazon S3 Vectors ranks results by distance for a vector-only search,
    # by BM25 score for a full-text-only search, and by RRF score for a
    # hybrid search. You can optionally include computed distances,
    # relevance scores, and vector metadata in the response. Full-text and
    # hybrid searches require a vector index in `ENHANCED` mode.
    #
    # To specify the vector index, you can either use both the vector bucket
    # name and the vector index name, or use the vector index Amazon
    # Resource Name (ARN).
    #
    # Permissions
    #
    # : You must have the `s3vectors:QueryVectors` permission to use this
    #   operation. Additional permissions are required based on the request
    #   parameters you specify:
    #
    #   * With only `s3vectors:QueryVectors` permission, you can retrieve
    #     vector keys of approximate nearest neighbors and computed
    #     distances between these vectors. This permission is sufficient
    #     only when you don't set `queryTexts`, don't set any metadata
    #     filters, and don't request metadata (by keeping the
    #     `returnMetadata` parameter set to `false` or not specified).
    #
    #   * To use `queryTexts`, a metadata filter, or `returnMetadata` set to
    #     `true` with this operation, you must have both the
    #     `s3vectors:QueryVectors` and `s3vectors:GetVectors` permissions.
    #     If you use any of these options without the `s3vectors:GetVectors`
    #     permission, Amazon S3 Vectors returns an `AccessDeniedException`.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index that you want to query.
    #
    # @option params [String] :index_arn
    #   The ARN of the vector index that you want to query.
    #
    # @option params [required, Integer] :top_k
    #   The number of results to return for each query.
    #
    # @option params [Types::VectorData] :query_vector
    #   The query vector for vector similarity search. The query vector must
    #   have the same dimension as the vector index. For example, if the
    #   vector index has 384 dimensions, the query vector must also have 384
    #   dimensions. You can omit this parameter when you supply `queryTexts`
    #   to perform a full-text-only search. A request must include
    #   `queryVector`, `queryTexts`, or both.
    #
    # @option params [Hash,Array,String,Numeric,Boolean] :filter
    #   Metadata filter to apply during the query. For more information about
    #   metadata keys, see [Metadata filtering][1] in the *Amazon S3 User
    #   Guide*.
    #
    #   Document type used to carry open content
    #   (Hash,Array,String,Numeric,Boolean). A document type value is
    #   serialized using the same format as its surroundings and requires no
    #   additional encoding or escaping.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-metadata-filtering.html
    #
    # @option params [String] :query_mode
    #   The mode to use to process the query. If you don't specify a query
    #   mode, the operation uses the mode that's currently configured for the
    #   vector index.
    #
    #   Valid values:
    #
    #   * `CLASSIC` - Applies metadata filters during the vector search. You
    #     can't specify `CLASSIC` for an `ENHANCED` index.
    #
    #   * `ENHANCED` - Applies metadata filters before the vector search.
    #
    # @option params [Boolean] :return_metadata
    #   Indicates whether to include metadata in the response. The default
    #   value is `false`.
    #
    # @option params [Boolean] :return_distance
    #   Indicates whether to include the computed distance in the response.
    #   The default value is `false`.
    #
    # @option params [Array<Types::QueryText>] :query_texts
    #   Full-text queries for searchable metadata keys. Omit `queryVector` to
    #   run a full-text-only search, or provide both fields to run a hybrid
    #   search. Each entry must target a distinct searchable metadata key.
    #
    # @option params [Boolean] :return_scores
    #   Indicates whether to include relevance scores in the response.
    #   Full-text-only results can include BM25 scores. Hybrid results can
    #   also include a Reciprocal Rank Fusion (RRF) score and vector distance.
    #   This setting doesn't add scores to vector-only requests. The default
    #   value is `false`.
    #
    # @option params [String] :next_token
    #   Pagination token from a previous request. The value of this field is
    #   empty for an initial request.
    #
    # @return [Types::QueryVectorsOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::QueryVectorsOutput#vectors #vectors} => Array&lt;Types::QueryOutputVector&gt;
    #   * {Types::QueryVectorsOutput#distance_metric #distance_metric} => String
    #   * {Types::QueryVectorsOutput#next_token #next_token} => String
    #
    # The returned {Seahorse::Client::Response response} is a pageable response and is Enumerable. For details on usage see {Aws::PageableResponse PageableResponse}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.query_vectors({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #     top_k: 1, # required
    #     query_vector: {
    #       float32: [1.0],
    #     },
    #     filter: {
    #     },
    #     query_mode: "CLASSIC", # accepts CLASSIC, ENHANCED
    #     return_metadata: false,
    #     return_distance: false,
    #     query_texts: [
    #       {
    #         text: "QueryTextString", # required
    #         metadata_key: "MetadataKey", # required
    #       },
    #     ],
    #     return_scores: false,
    #     next_token: "QueryVectorsNextToken",
    #   })
    #
    # @example Response structure
    #
    #   resp.vectors #=> Array
    #   resp.vectors[0].distance #=> Float
    #   resp.vectors[0].scores.fused #=> Float
    #   resp.vectors[0].scores.bm25_scores #=> Array
    #   resp.vectors[0].scores.bm25_scores[0].metadata_key #=> String
    #   resp.vectors[0].scores.bm25_scores[0].score #=> Float
    #   resp.vectors[0].scores.vector_distance #=> Float
    #   resp.vectors[0].key #=> String
    #   resp.distance_metric #=> String, one of "euclidean", "cosine"
    #   resp.next_token #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/QueryVectors AWS API Documentation
    #
    # @overload query_vectors(params = {})
    # @param [Hash] params ({})
    def query_vectors(params = {}, options = {})
      req = build_request(:query_vectors, params)
      req.send_request(options)
    end

    # Applies one or more user-defined tags to an Amazon S3 Vectors resource
    # or updates existing tags. Each tag is a label consisting of a key and
    # value pair. Tags can help you organize, track costs for, and control
    # access to your resources. You can add up to 50 tags for each resource.
    #
    # <note markdown="1"> For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3 resources][1].
    #
    #  </note>
    #
    # Permissions
    #
    # : For vector buckets and vector indexes, you must have the
    #   `s3vectors:TagResource` permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource that
    #   you're applying tags to. The tagged resource can be a vector bucket
    #   or a vector index.
    #
    # @option params [required, Hash<String,String>] :tags
    #   The user-defined tag that you want to add to the specified S3 Vectors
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
    #     resource_arn: "ResourceARN", # required
    #     tags: { # required
    #       "TagKey" => "TagValue",
    #     },
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/TagResource AWS API Documentation
    #
    # @overload tag_resource(params = {})
    # @param [Hash] params ({})
    def tag_resource(params = {}, options = {})
      req = build_request(:tag_resource, params)
      req.send_request(options)
    end

    # Removes the specified user-defined tags from an Amazon S3 Vectors
    # resource. You can pass one or more tag keys.
    #
    # <note markdown="1"> For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3 resources][1].
    #
    #  </note>
    #
    # Permissions
    #
    # : For vector buckets and vector indexes, you must have the
    #   `s3vectors:UntagResource` permission to use this operation.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags
    #
    # @option params [required, String] :resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource that
    #   you're removing tags from. The tagged resource can be a vector bucket
    #   or a vector index.
    #
    # @option params [required, Array<String>] :tag_keys
    #   The array of tag keys that you're removing from the S3 Vectors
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
    #     resource_arn: "ResourceARN", # required
    #     tag_keys: ["TagKey"], # required
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UntagResource AWS API Documentation
    #
    # @overload untag_resource(params = {})
    # @param [Hash] params ({})
    def untag_resource(params = {}, options = {})
      req = build_request(:untag_resource, params)
      req.send_request(options)
    end

    # Updates the mode for an existing vector index. You can set the mode to
    # `ENHANCED` for any vector index. You can set the mode to `CLASSIC`
    # only for a vector index in a vector bucket created before September
    # 30, 2026. This operation doesn't change the default index mode of the
    # vector bucket or the mode of other vector indexes. Specify the vector
    # index by using its Amazon Resource Name (ARN) or both the vector
    # bucket name and vector index name.
    #
    # Permissions
    #
    # : You must have the `s3vectors:UpdateIndexMode` permission to use this
    #   operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index to update.
    #
    # @option params [String] :index_arn
    #   The Amazon Resource Name (ARN) of the vector index to update.
    #
    # @option params [required, String] :index_mode
    #   The new mode for the vector index.
    #
    #   Valid values:
    #
    #   * `CLASSIC` - Applies metadata filters during the vector search. You
    #     can specify `CLASSIC` only for a vector index in a vector bucket
    #     created before September 30, 2026.
    #
    #   * `ENHANCED` - Applies metadata filters before the vector search.
    #
    # @return [Struct] Returns an empty {Seahorse::Client::Response response}.
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_index_mode({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #     index_mode: "CLASSIC", # required, accepts CLASSIC, ENHANCED
    #   })
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UpdateIndexMode AWS API Documentation
    #
    # @overload update_index_mode(params = {})
    # @param [Hash] params ({})
    def update_index_mode(params = {}, options = {})
      req = build_request(:update_index_mode, params)
      req.send_request(options)
    end

    # Adds or deletes text search configurations on a vector index. Specify
    # either `add` or `delete`, but not both. The vector index must be in
    # `ENHANCED` mode.
    #
    # Permissions
    #
    # : You must have the `s3vectors:UpdateMetadataConfiguration` permission
    #   to use this operation.
    #
    # @option params [String] :vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #
    # @option params [String] :index_name
    #   The name of the vector index to update.
    #
    # @option params [String] :index_arn
    #   The Amazon Resource Name (ARN) of the vector index to update.
    #
    # @option params [Types::MetadataConfigurationAdd] :add
    #   Text search configurations to add to the vector index.
    #
    # @option params [Types::MetadataConfigurationDelete] :delete
    #   Text search configurations to delete from the vector index.
    #
    # @return [Types::UpdateMetadataConfigurationOutput] Returns a {Seahorse::Client::Response response} object which responds to the following methods:
    #
    #   * {Types::UpdateMetadataConfigurationOutput#index_arn #index_arn} => String
    #
    # @example Request syntax with placeholder values
    #
    #   resp = client.update_metadata_configuration({
    #     vector_bucket_name: "VectorBucketName",
    #     index_name: "IndexName",
    #     index_arn: "IndexArn",
    #     add: {
    #       text_search_configurations: [
    #         {
    #           metadata_key: "MetadataKey", # required
    #           language: "en", # accepts en, fr, es, pt, it, de, nl, zh, ja, ko
    #           status: "ACTIVE", # accepts ACTIVE, BUILDING
    #         },
    #       ],
    #     },
    #     delete: {
    #       text_search_configurations: [
    #         {
    #           metadata_key: "MetadataKey", # required
    #         },
    #       ],
    #     },
    #   })
    #
    # @example Response structure
    #
    #   resp.index_arn #=> String
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UpdateMetadataConfiguration AWS API Documentation
    #
    # @overload update_metadata_configuration(params = {})
    # @param [Hash] params ({})
    def update_metadata_configuration(params = {}, options = {})
      req = build_request(:update_metadata_configuration, params)
      req.send_request(options)
    end

    # @!endgroup

    # @param params ({})
    # @api private
    def build_request(operation_name, params = {})
      handlers = @handlers.for(operation_name)
      tracer = config.telemetry_provider.tracer_provider.tracer(
        Aws::Telemetry.module_to_tracer_name('Aws::S3Vectors')
      )
      context = Seahorse::Client::RequestContext.new(
        operation_name: operation_name,
        operation: config.api.operation(operation_name),
        client: self,
        params: params,
        config: config,
        tracer: tracer
      )
      context[:gem_name] = 'aws-sdk-s3vectors'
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
