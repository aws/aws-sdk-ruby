# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::OpenSearchService
  module Types

    # Configuration settings for AI-powered capabilities of an OpenSearch UI
    # application.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AIConfig AWS API Documentation
    #
    class AIConfig < Aws::EmptyStructure; end

    # Container for parameters required to enable all machine learning
    # features.
    #
    # @!attribute [rw] natural_language_query_generation_options
    #   Container for parameters required for natural language query
    #   generation on the specified domain.
    #   @return [Types::NaturalLanguageQueryGenerationOptionsInput]
    #
    # @!attribute [rw] s3_vectors_engine
    #   Container for parameters required to enable S3 vectors engine
    #   features on the specified domain.
    #   @return [Types::S3VectorsEngine]
    #
    # @!attribute [rw] serverless_vector_acceleration
    #   Specifies whether to enable serverless vector acceleration for the
    #   domain. When enabled, provides [GPU-accelerated][1] vector search
    #   capabilities for improved performance on vector workloads.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/gpu-acceleration-vector-index.html
    #   @return [Types::ServerlessVectorAcceleration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AIMLOptionsInput AWS API Documentation
    #
    class AIMLOptionsInput < Struct.new(
      :natural_language_query_generation_options,
      :s3_vectors_engine,
      :serverless_vector_acceleration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for parameters representing the state of machine learning
    # features on the specified domain.
    #
    # @!attribute [rw] natural_language_query_generation_options
    #   Container for parameters required for natural language query
    #   generation on the specified domain.
    #   @return [Types::NaturalLanguageQueryGenerationOptionsOutput]
    #
    # @!attribute [rw] s3_vectors_engine
    #   Container for parameters representing the state of S3 vectors engine
    #   features on the specified domain.
    #   @return [Types::S3VectorsEngine]
    #
    # @!attribute [rw] serverless_vector_acceleration
    #   The current serverless vector acceleration configuration for the
    #   domain.
    #   @return [Types::ServerlessVectorAcceleration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AIMLOptionsOutput AWS API Documentation
    #
    class AIMLOptionsOutput < Struct.new(
      :natural_language_query_generation_options,
      :s3_vectors_engine,
      :serverless_vector_acceleration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of machine learning options on the specified domain.
    #
    # @!attribute [rw] options
    #   Machine learning options on the specified domain.
    #   @return [Types::AIMLOptionsOutput]
    #
    # @!attribute [rw] status
    #   Provides the current status of an entity.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AIMLOptionsStatus AWS API Documentation
    #
    class AIMLOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Amazon OpenSearch Service domain.
    #
    # @!attribute [rw] owner_id
    #   The Amazon Web Services account ID of the domain owner.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region in which the domain is located.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AWSDomainInformation AWS API Documentation
    #
    class AWSDomainInformation < Struct.new(
      :owner_id,
      :domain_name,
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `AcceptInboundConnection`
    # operation.
    #
    # @!attribute [rw] connection_id
    #   The ID of the inbound connection to accept.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AcceptInboundConnectionRequest AWS API Documentation
    #
    class AcceptInboundConnectionRequest < Struct.new(
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains details about the accepted inbound connection.
    #
    # @!attribute [rw] connection
    #   Information about the accepted inbound connection.
    #   @return [Types::InboundConnection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AcceptInboundConnectionResponse AWS API Documentation
    #
    class AcceptInboundConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # An error occurred because you don't have permissions to access the
    # resource.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Aws::EmptyStructure; end

    # The configured access rules for the domain's search endpoint, and the
    # current status of those rules.
    #
    # @!attribute [rw] options
    #   The access policy configured for the domain. Access policies can be
    #   resource-based, IP-based, or IAM-based. For more information, see
    #   [Configuring access policies][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-access-policies
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the access policy for the domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AccessPoliciesStatus AWS API Documentation
    #
    class AccessPoliciesStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `AddDataSource` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain to add the data source to.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name for the data source.
    #   @return [String]
    #
    # @!attribute [rw] data_source_type
    #   The type of data source.
    #   @return [Types::DataSourceType]
    #
    # @!attribute [rw] description
    #   A description of the data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AddDataSourceRequest AWS API Documentation
    #
    class AddDataSourceRequest < Struct.new(
      :domain_name,
      :name,
      :data_source_type,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of an `AddDataSource` operation.
    #
    # @!attribute [rw] message
    #   A message associated with creation of the data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AddDataSourceResponse AWS API Documentation
    #
    class AddDataSourceResponse < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_source_name
    #   A unique, user-defined label to identify the data source within your
    #   OpenSearch Service environment.
    #   @return [String]
    #
    # @!attribute [rw] data_source_type
    #   The supported Amazon Web Services service that you want to use as
    #   the source for direct queries in OpenSearch Service.
    #   @return [Types::DirectQueryDataSourceType]
    #
    # @!attribute [rw] description
    #   An optional text field for providing additional context and details
    #   about the data source.
    #   @return [String]
    #
    # @!attribute [rw] open_search_arns
    #   An optional list of Amazon Resource Names (ARNs) for the OpenSearch
    #   collections that are associated with the direct query data source.
    #   This field is required for CloudWatchLogs and SecurityLake
    #   datasource types.
    #   @return [Array<String>]
    #
    # @!attribute [rw] data_source_access_policy
    #   An optional IAM access policy document that defines the permissions
    #   for accessing the data source. The policy document must be in valid
    #   JSON format and follow IAM policy syntax.
    #   @return [String]
    #
    # @!attribute [rw] tag_list
    #   A list of tags attached to a domain.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AddDirectQueryDataSourceRequest AWS API Documentation
    #
    class AddDirectQueryDataSourceRequest < Struct.new(
      :data_source_name,
      :data_source_type,
      :description,
      :open_search_arns,
      :data_source_access_policy,
      :tag_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_source_arn
    #   The unique, system-generated identifier that represents the data
    #   source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AddDirectQueryDataSourceResponse AWS API Documentation
    #
    class AddDirectQueryDataSourceResponse < Struct.new(
      :data_source_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] peer_domain_arn
    #   The Amazon Resource Name (ARN) of the domain to replicate to. The
    #   peer must be in a different Region from the domain you are calling,
    #   and in the same AWS account.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   When `true`, validates the request and reports whether replication
    #   could be established, without changing either domain.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AddReplicationPeerRequest AWS API Documentation
    #
    class AddReplicationPeerRequest < Struct.new(
      :domain_name,
      :peer_domain_arn,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain that is now replicating
    #   to the peer.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The state of the replication relationship. This is `PENDING_SETUP`
    #   immediately after the request is accepted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AddReplicationPeerResponse AWS API Documentation
    #
    class AddReplicationPeerResponse < Struct.new(
      :domain_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `AddTags` operation. Specifies the
    # tags to attach to the domain, data source, or application.
    #
    # @!attribute [rw] arn
    #   Amazon Resource Name (ARN) for the OpenSearch Service domain, data
    #   source, or application to which you want to attach resource tags.
    #   @return [String]
    #
    # @!attribute [rw] tag_list
    #   List of resource tags.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AddTagsRequest AWS API Documentation
    #
    class AddTagsRequest < Struct.new(
      :arn,
      :tag_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # List of limits that are specific to a given instance type.
    #
    # @!attribute [rw] limit_name
    #   * `MaximumNumberOfDataNodesSupported` - This attribute only applies
    #     to master nodes and specifies the maximum number of data nodes of
    #     a given instance type a master node can support.
    #
    #   * `MaximumNumberOfDataNodesWithoutMasterNode` - This attribute only
    #     applies to data nodes and specifies the maximum number of data
    #     nodes of a given instance type can exist without a master node
    #     governing them.
    #   @return [String]
    #
    # @!attribute [rw] limit_values
    #   The values of the additional instance type limits.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AdditionalLimit AWS API Documentation
    #
    class AdditionalLimit < Struct.new(
      :limit_name,
      :limit_values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Status of the advanced options for the specified domain. The following
    # options are available:
    #
    # * `"rest.action.multi.allow_explicit_index": "true" | "false"` - Note
    #   the use of a string rather than a boolean. Specifies whether
    #   explicit references to indexes are allowed inside the body of HTTP
    #   requests. If you want to configure access policies for domain
    #   sub-resources, such as specific indexes and domain APIs, you must
    #   disable this property. Default is true.
    #
    # * `"indices.fielddata.cache.size": "80" ` - Note the use of a string
    #   rather than a boolean. Specifies the percentage of heap space
    #   allocated to field data. Default is unbounded.
    #
    # * `"indices.query.bool.max_clause_count": "1024"` - Note the use of a
    #   string rather than a boolean. Specifies the maximum number of
    #   clauses allowed in a Lucene boolean query. Default is 1,024. Queries
    #   with more than the permitted number of clauses result in a
    #   `TooManyClauses` error.
    #
    # * `"override_main_response_version": "true" | "false"` - Note the use
    #   of a string rather than a boolean. Specifies whether the domain
    #   reports its version as 7.10 to allow Elasticsearch OSS clients and
    #   plugins to continue working with it. Default is false when creating
    #   a domain and true when upgrading a domain.
    #
    # For more information, see [Advanced cluster parameters][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options
    #
    # @!attribute [rw] options
    #   The status of advanced options for the specified domain.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] status
    #   The status of advanced options for the specified domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AdvancedOptionsStatus AWS API Documentation
    #
    class AdvancedOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for fine-grained access control settings.
    #
    # @!attribute [rw] enabled
    #   True if fine-grained access control is enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] internal_user_database_enabled
    #   True if the internal user database is enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] saml_options
    #   Container for information about the SAML configuration for
    #   OpenSearch Dashboards.
    #   @return [Types::SAMLOptionsOutput]
    #
    # @!attribute [rw] jwt_options
    #   Container for information about the JWT configuration of the Amazon
    #   OpenSearch Service.
    #   @return [Types::JWTOptionsOutput]
    #
    # @!attribute [rw] iam_federation_options
    #   Configuration options for IAM identity federation in advanced
    #   security settings.
    #   @return [Types::IAMFederationOptionsOutput]
    #
    # @!attribute [rw] anonymous_auth_disable_date
    #   Date and time when the migration period will be disabled. Only
    #   necessary when [enabling fine-grained access control on an existing
    #   domain][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing
    #   @return [Time]
    #
    # @!attribute [rw] anonymous_auth_enabled
    #   True if a 30-day migration period is enabled, during which
    #   administrators can create role mappings. Only necessary when
    #   [enabling fine-grained access control on an existing domain][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AdvancedSecurityOptions AWS API Documentation
    #
    class AdvancedSecurityOptions < Struct.new(
      :enabled,
      :internal_user_database_enabled,
      :saml_options,
      :jwt_options,
      :iam_federation_options,
      :anonymous_auth_disable_date,
      :anonymous_auth_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for enabling and configuring fine-grained access control. For
    # more information, see [Fine-grained access control in Amazon
    # OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html
    #
    # @!attribute [rw] enabled
    #   True to enable fine-grained access control.
    #   @return [Boolean]
    #
    # @!attribute [rw] internal_user_database_enabled
    #   True to enable the internal user database.
    #   @return [Boolean]
    #
    # @!attribute [rw] master_user_options
    #   Container for information about the master user.
    #   @return [Types::MasterUserOptions]
    #
    # @!attribute [rw] saml_options
    #   Container for information about the SAML configuration for
    #   OpenSearch Dashboards.
    #   @return [Types::SAMLOptionsInput]
    #
    # @!attribute [rw] jwt_options
    #   Container for information about the JWT configuration of the Amazon
    #   OpenSearch Service.
    #   @return [Types::JWTOptionsInput]
    #
    # @!attribute [rw] iam_federation_options
    #   Input configuration for IAM identity federation within advanced
    #   security options.
    #   @return [Types::IAMFederationOptionsInput]
    #
    # @!attribute [rw] anonymous_auth_enabled
    #   True to enable a 30-day migration period during which administrators
    #   can create role mappings. Only necessary when [enabling fine-grained
    #   access control on an existing domain][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AdvancedSecurityOptionsInput AWS API Documentation
    #
    class AdvancedSecurityOptionsInput < Struct.new(
      :enabled,
      :internal_user_database_enabled,
      :master_user_options,
      :saml_options,
      :jwt_options,
      :iam_federation_options,
      :anonymous_auth_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of fine-grained access control settings for a domain.
    #
    # @!attribute [rw] options
    #   Container for fine-grained access control settings.
    #   @return [Types::AdvancedSecurityOptions]
    #
    # @!attribute [rw] status
    #   Status of the fine-grained access control settings for a domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AdvancedSecurityOptionsStatus AWS API Documentation
    #
    class AdvancedSecurityOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration settings for an OpenSearch application. For more
    # information, see [Using the OpenSearch user interface in Amazon
    # OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application.html
    #
    # @!attribute [rw] key
    #   The configuration item to set, such as the admin role for the
    #   OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value assigned to the configuration key, such as an IAM user
    #   ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AppConfig AWS API Documentation
    #
    class AppConfig < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Basic details of an OpenSearch application.
    #
    # @!attribute [rw] id
    #   The unique identifier of an OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of an OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] endpoint
    #   The endpoint URL of an OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of an OpenSearch application. Possible values:
    #   `CREATING`, `UPDATING`, `DELETING`, `FAILED`, `ACTIVE`, and
    #   `DELETED`.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when an OpenSearch application was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_at
    #   The timestamp of the last update to an OpenSearch application.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ApplicationSummary AWS API Documentation
    #
    class ApplicationSummary < Struct.new(
      :id,
      :arn,
      :name,
      :endpoint,
      :status,
      :created_at,
      :last_updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `AssociatePackage`
    # operation.
    #
    # @!attribute [rw] package_id
    #   Internal ID of the package to associate with a domain. Use
    #   `DescribePackages` to find this value.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the domain to associate the package with.
    #   @return [String]
    #
    # @!attribute [rw] prerequisite_package_id_list
    #   A list of package IDs that must be associated with the domain before
    #   the package specified in the request can be associated.
    #   @return [Array<String>]
    #
    # @!attribute [rw] association_configuration
    #   The configuration for associating a package with an Amazon
    #   OpenSearch Service domain.
    #   @return [Types::PackageAssociationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AssociatePackageRequest AWS API Documentation
    #
    class AssociatePackageRequest < Struct.new(
      :package_id,
      :domain_name,
      :prerequisite_package_id_list,
      :association_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `AssociatePackage`
    # operation.
    #
    # @!attribute [rw] domain_package_details
    #   Information about a package that is associated with a domain.
    #   @return [Types::DomainPackageDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AssociatePackageResponse AWS API Documentation
    #
    class AssociatePackageResponse < Struct.new(
      :domain_package_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] package_list
    #   A list of packages and their prerequisites to be associated with a
    #   domain.
    #   @return [Array<Types::PackageDetailsForAssociation>]
    #
    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AssociatePackagesRequest AWS API Documentation
    #
    class AssociatePackagesRequest < Struct.new(
      :package_list,
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_package_details_list
    #   List of information about packages that are associated with a
    #   domain.
    #   @return [Array<Types::DomainPackageDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AssociatePackagesResponse AWS API Documentation
    #
    class AssociatePackagesResponse < Struct.new(
      :domain_package_details_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier or name of the OpenSearch application to
    #   attach the data source to. This is the same identifier used with
    #   `UpdateApplication`, `GetApplication`, and `DeleteApplication`.
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] workspace_id
    #   The identifier of an existing workspace to update with the new data
    #   source. Mutually exclusive with `workspaceConfiguration`.
    #   @return [String]
    #
    # @!attribute [rw] workspace_configuration
    #   Configuration for creating a new workspace during the attachment. If
    #   specified, a workspace is created and linked to the data source
    #   after the attachment completes. Mutually exclusive with
    #   `workspaceId`.
    #   @return [Types::WorkspaceConfigurationInput]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure idempotency of the
    #   request. If you retry a request with the same client token and the
    #   same parameters, the retry succeeds without performing any further
    #   actions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AttachDataSourceRequest AWS API Documentation
    #
    class AttachDataSourceRequest < Struct.new(
      :id,
      :data_source_arn,
      :workspace_id,
      :workspace_configuration,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The unique identifier assigned to the data source attachment.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the data source attachment. Valid values are `PENDING`
    #   (waiting for resources to become active), `ATTACHED` (successfully
    #   attached), and `FAILED` (attachment timed out or encountered a
    #   non-retryable error).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AttachDataSourceResponse AWS API Documentation
    #
    class AttachDataSourceResponse < Struct.new(
      :attachment_id,
      :id,
      :arn,
      :data_source_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the OpenSearch Service domain to provide access to.
    #   @return [String]
    #
    # @!attribute [rw] account
    #   The Amazon Web Services account ID to grant access to.
    #   @return [String]
    #
    # @!attribute [rw] service
    #   The Amazon Web Services service SP to grant access to.
    #   @return [String]
    #
    # @!attribute [rw] service_options
    #   The options for the service, including the supported Regions for the
    #   endpoint access.
    #   @return [Types::ServiceOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AuthorizeVpcEndpointAccessRequest AWS API Documentation
    #
    class AuthorizeVpcEndpointAccessRequest < Struct.new(
      :domain_name,
      :account,
      :service,
      :service_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] authorized_principal
    #   Information about the Amazon Web Services account or service that
    #   was provided access to the domain.
    #   @return [Types::AuthorizedPrincipal]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AuthorizeVpcEndpointAccessResponse AWS API Documentation
    #
    class AuthorizeVpcEndpointAccessResponse < Struct.new(
      :authorized_principal)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Amazon Web Services account or service that has
    # access to an Amazon OpenSearch Service domain through the use of an
    # interface VPC endpoint.
    #
    # @!attribute [rw] principal_type
    #   The type of principal.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The [IAM principal][1] that is allowed access to the domain.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html
    #   @return [String]
    #
    # @!attribute [rw] service_options
    #   The options for the service, including the supported Regions for the
    #   endpoint access.
    #   @return [Types::ServiceOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AuthorizedPrincipal AWS API Documentation
    #
    class AuthorizedPrincipal < Struct.new(
      :principal_type,
      :principal,
      :service_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Auto-Tune action. For more information, see
    # [Auto-Tune for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] auto_tune_type
    #   The type of Auto-Tune action.
    #   @return [String]
    #
    # @!attribute [rw] auto_tune_details
    #   Details about an Auto-Tune action.
    #   @return [Types::AutoTuneDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTune AWS API Documentation
    #
    class AutoTune < Struct.new(
      :auto_tune_type,
      :auto_tune_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies details about a scheduled Auto-Tune action. For more
    # information, see [Auto-Tune for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] scheduled_auto_tune_details
    #   Container for details about a scheduled Auto-Tune action.
    #   @return [Types::ScheduledAutoTuneDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTuneDetails AWS API Documentation
    #
    class AutoTuneDetails < Struct.new(
      :scheduled_auto_tune_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # <note markdown="1"> This object is deprecated. Use the domain's [off-peak window][1] to
    # schedule Auto-Tune optimizations. For migration instructions, see
    # [Migrating from Auto-Tune maintenance windows][2].
    #
    #  </note>
    #
    # The Auto-Tune maintenance schedule. For more information, see
    # [Auto-Tune for Amazon OpenSearch Service][3].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html
    # [2]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html#off-peak-migrate
    # [3]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] start_at
    #   The Epoch timestamp at which the Auto-Tune maintenance schedule
    #   starts.
    #   @return [Time]
    #
    # @!attribute [rw] duration
    #   The duration of the maintenance schedule. For example, `"Duration":
    #   {"Value": 2, "Unit": "HOURS"}`.
    #   @return [Types::Duration]
    #
    # @!attribute [rw] cron_expression_for_recurrence
    #   A cron expression for a recurring maintenance schedule during which
    #   Auto-Tune can deploy changes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTuneMaintenanceSchedule AWS API Documentation
    #
    class AutoTuneMaintenanceSchedule < Struct.new(
      :start_at,
      :duration,
      :cron_expression_for_recurrence)
      SENSITIVE = []
      include Aws::Structure
    end

    # Auto-Tune settings when updating a domain. For more information, see
    # [Auto-Tune for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] desired_state
    #   Whether Auto-Tune is enabled or disabled.
    #   @return [String]
    #
    # @!attribute [rw] rollback_on_disable
    #   When disabling Auto-Tune, specify `NO_ROLLBACK` to retain all prior
    #   Auto-Tune settings or `DEFAULT_ROLLBACK` to revert to the OpenSearch
    #   Service defaults. If you specify `DEFAULT_ROLLBACK`, you must
    #   include a `MaintenanceSchedule` in the request. Otherwise,
    #   OpenSearch Service is unable to perform the rollback.
    #   @return [String]
    #
    # @!attribute [rw] maintenance_schedules
    #   DEPRECATED. Use [off-peak window][1] instead.
    #
    #   A list of maintenance schedules during which Auto-Tune can deploy
    #   changes.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html
    #   @return [Array<Types::AutoTuneMaintenanceSchedule>]
    #
    # @!attribute [rw] use_off_peak_window
    #   Whether to use the domain's [off-peak window][1] to deploy
    #   configuration changes on the domain rather than a maintenance
    #   schedule.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTuneOptions AWS API Documentation
    #
    class AutoTuneOptions < Struct.new(
      :desired_state,
      :rollback_on_disable,
      :maintenance_schedules,
      :use_off_peak_window)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for configuring Auto-Tune. For more information, see
    # [Auto-Tune for Amazon OpenSearch Service][1]
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] desired_state
    #   Whether Auto-Tune is enabled or disabled.
    #   @return [String]
    #
    # @!attribute [rw] maintenance_schedules
    #   A list of maintenance schedules during which Auto-Tune can deploy
    #   changes. Maintenance windows are deprecated and have been replaced
    #   with [off-peak windows][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html
    #   @return [Array<Types::AutoTuneMaintenanceSchedule>]
    #
    # @!attribute [rw] use_off_peak_window
    #   Whether to schedule Auto-Tune optimizations that require blue/green
    #   deployments during the domain's configured daily off-peak window.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTuneOptionsInput AWS API Documentation
    #
    class AutoTuneOptionsInput < Struct.new(
      :desired_state,
      :maintenance_schedules,
      :use_off_peak_window)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Auto-Tune settings for a domain, displayed when enabling or
    # disabling Auto-Tune.
    #
    # @!attribute [rw] state
    #   The current state of Auto-Tune on the domain.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   Any errors that occurred while enabling or disabling Auto-Tune.
    #   @return [String]
    #
    # @!attribute [rw] use_off_peak_window
    #   Whether the domain's off-peak window will be used to deploy
    #   Auto-Tune changes rather than a maintenance schedule.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTuneOptionsOutput AWS API Documentation
    #
    class AutoTuneOptionsOutput < Struct.new(
      :state,
      :error_message,
      :use_off_peak_window)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Auto-Tune status for the domain.
    #
    # @!attribute [rw] options
    #   Auto-Tune settings for updating a domain.
    #   @return [Types::AutoTuneOptions]
    #
    # @!attribute [rw] status
    #   The current status of Auto-Tune for a domain.
    #   @return [Types::AutoTuneStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTuneOptionsStatus AWS API Documentation
    #
    class AutoTuneOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current status of Auto-Tune for the domain. For more information,
    # see [Auto-Tune for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] creation_date
    #   Date and time when Auto-Tune was enabled for the domain.
    #   @return [Time]
    #
    # @!attribute [rw] update_date
    #   Date and time when the Auto-Tune options were last updated for the
    #   domain.
    #   @return [Time]
    #
    # @!attribute [rw] update_version
    #   The latest version of the Auto-Tune options.
    #   @return [Integer]
    #
    # @!attribute [rw] state
    #   The current state of Auto-Tune on the domain.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   Any errors that occurred while enabling or disabling Auto-Tune.
    #   @return [String]
    #
    # @!attribute [rw] pending_deletion
    #   Indicates whether the domain is being deleted.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutoTuneStatus AWS API Documentation
    #
    class AutoTuneStatus < Struct.new(
      :creation_date,
      :update_date,
      :update_version,
      :state,
      :error_message,
      :pending_deletion)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the automated snapshot pause options for the domain. These
    # options allow you to temporarily pause automated snapshots for a
    # specified time period.
    #
    # @!attribute [rw] enabled
    #   Whether automated snapshot pause is enabled for the domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] start_time
    #   The timestamp at which the automated snapshot pause begins.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The timestamp at which the automated snapshot pause ends.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The current state of the automated snapshot pause. Valid values are
    #   `Active`, `Completed`, `Scheduled`, and `Disabled`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutomatedSnapshotPauseOptions AWS API Documentation
    #
    class AutomatedSnapshotPauseOptions < Struct.new(
      :enabled,
      :start_time,
      :end_time,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of automated snapshot pause options for the domain.
    #
    # @!attribute [rw] options
    #   Automated snapshot pause options for the domain.
    #   @return [Types::AutomatedSnapshotPauseOptions]
    #
    # @!attribute [rw] status
    #   The current status of the automated snapshot pause options for the
    #   domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutomatedSnapshotPauseOptionsStatus AWS API Documentation
    #
    class AutomatedSnapshotPauseOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the automated snapshot pause request options for the domain.
    #
    # Suspending snapshots reduces data protection. You cannot restore your
    # domain to points in time when snapshots are suspended. Use this
    # feature only for short-term operational needs such as migrations or
    # maintenance windows.
    #
    # Maximum suspension duration: 3 days.
    #
    # @!attribute [rw] enabled
    #   Whether to enable or disable automated snapshot pause for the
    #   domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] start_time
    #   The timestamp at which the automated snapshot pause should begin.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The timestamp at which the automated snapshot pause should end. The
    #   maximum allowed duration between `StartTime` and `EndTime` is 3
    #   days.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AutomatedSnapshotPauseRequestOptions AWS API Documentation
    #
    class AutomatedSnapshotPauseRequestOptions < Struct.new(
      :enabled,
      :start_time,
      :end_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Availability Zone on a domain.
    #
    # @!attribute [rw] availability_zone_name
    #   The name of the Availability Zone.
    #   @return [String]
    #
    # @!attribute [rw] zone_status
    #   The current state of the Availability Zone. Current options are
    #   `Active` and `StandBy`.
    #
    #   * `Active` - Data nodes in the Availability Zone are in use.
    #
    #   * `StandBy` - Data nodes in the Availability Zone are in a standby
    #     state.
    #
    #   * `NotAvailable` - Unable to retrieve information.
    #   @return [String]
    #
    # @!attribute [rw] configured_data_node_count
    #   The total number of data nodes configured in the Availability Zone.
    #   @return [String]
    #
    # @!attribute [rw] available_data_node_count
    #   The number of data nodes active in the Availability Zone.
    #   @return [String]
    #
    # @!attribute [rw] total_shards
    #   The total number of primary and replica shards in the Availability
    #   Zone.
    #   @return [String]
    #
    # @!attribute [rw] total_un_assigned_shards
    #   The total number of primary and replica shards that aren't
    #   allocated to any of the nodes in the Availability Zone.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/AvailabilityZoneInfo AWS API Documentation
    #
    class AvailabilityZoneInfo < Struct.new(
      :availability_zone_name,
      :zone_status,
      :configured_data_node_count,
      :available_data_node_count,
      :total_shards,
      :total_un_assigned_shards)
      SENSITIVE = []
      include Aws::Structure
    end

    # An error occurred while processing the request.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/BaseException AWS API Documentation
    #
    class BaseException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   When set to `True`, returns the list of change IDs and properties
    #   that will be cancelled without actually cancelling the change.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CancelDomainConfigChangeRequest AWS API Documentation
    #
    class CancelDomainConfigChangeRequest < Struct.new(
      :domain_name,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cancelled_change_ids
    #   The unique identifiers of the changes that were cancelled.
    #   @return [Array<String>]
    #
    # @!attribute [rw] cancelled_change_properties
    #   The domain change properties that were cancelled.
    #   @return [Array<Types::CancelledChangeProperty>]
    #
    # @!attribute [rw] dry_run
    #   Whether or not the request was a dry run. If `True`, the changes
    #   were not actually cancelled.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CancelDomainConfigChangeResponse AWS API Documentation
    #
    class CancelDomainConfigChangeResponse < Struct.new(
      :cancelled_change_ids,
      :cancelled_change_properties,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion job belongs to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_job_id
    #   The unique identifier of the ingestion job to cancel.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CancelIngestionJobRequest AWS API Documentation
    #
    class CancelIngestionJobRequest < Struct.new(
      :domain_name,
      :ingestion_job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_job_id
    #   The unique identifier of the cancelled ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion job belongs to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_job_name
    #   The name of the cancelled ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the ingestion job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CancelIngestionJobResponse AWS API Documentation
    #
    class CancelIngestionJobResponse < Struct.new(
      :ingestion_job_id,
      :domain_name,
      :ingestion_job_name,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to cancel a service software
    # update.
    #
    # @!attribute [rw] domain_name
    #   Name of the OpenSearch Service domain that you want to cancel the
    #   service software update on.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CancelServiceSoftwareUpdateRequest AWS API Documentation
    #
    class CancelServiceSoftwareUpdateRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response to a `CancelServiceSoftwareUpdate`
    # operation. Contains the status of the update.
    #
    # @!attribute [rw] service_software_options
    #   Container for the state of your domain relative to the latest
    #   service software.
    #   @return [Types::ServiceSoftwareOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CancelServiceSoftwareUpdateResponse AWS API Documentation
    #
    class CancelServiceSoftwareUpdateResponse < Struct.new(
      :service_software_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # A property change that was cancelled for an Amazon OpenSearch Service
    # domain.
    #
    # @!attribute [rw] property_name
    #   The name of the property whose change was cancelled.
    #   @return [String]
    #
    # @!attribute [rw] cancelled_value
    #   The pending value of the property that was cancelled. This would
    #   have been the eventual value of the property if the chance had not
    #   been cancelled.
    #   @return [String]
    #
    # @!attribute [rw] active_value
    #   The current value of the property, after the change was cancelled.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CancelledChangeProperty AWS API Documentation
    #
    class CancelledChangeProperty < Struct.new(
      :property_name,
      :cancelled_value,
      :active_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The base configuration for registering a capability. Contains
    # capability-specific configuration such as AI settings.
    #
    # @note CapabilityBaseRequestConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] ai_config
    #   Configuration settings for AI-powered capabilities.
    #   @return [Types::AIConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CapabilityBaseRequestConfig AWS API Documentation
    #
    class CapabilityBaseRequestConfig < Struct.new(
      :ai_config,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AiConfig < CapabilityBaseRequestConfig; end
      class Unknown < CapabilityBaseRequestConfig; end
    end

    # The base configuration returned for a registered capability.
    #
    # @note CapabilityBaseResponseConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CapabilityBaseResponseConfig corresponding to the set member.
    #
    # @!attribute [rw] ai_config
    #   Configuration settings for AI-powered capabilities.
    #   @return [Types::AIConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CapabilityBaseResponseConfig AWS API Documentation
    #
    class CapabilityBaseResponseConfig < Struct.new(
      :ai_config,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AiConfig < CapabilityBaseResponseConfig; end
      class Unknown < CapabilityBaseResponseConfig; end
    end

    # The extended configuration returned for a registered capability,
    # including additional details beyond the base configuration.
    #
    # @note CapabilityExtendedResponseConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CapabilityExtendedResponseConfig corresponding to the set member.
    #
    # @!attribute [rw] ai_config
    #   Configuration settings for AI-powered capabilities.
    #   @return [Types::AIConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CapabilityExtendedResponseConfig AWS API Documentation
    #
    class CapabilityExtendedResponseConfig < Struct.new(
      :ai_config,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AiConfig < CapabilityExtendedResponseConfig; end
      class Unknown < CapabilityExtendedResponseConfig; end
    end

    # Information about a capability failure.
    #
    # @!attribute [rw] reason
    #   The reason for the capability failure. Possible values:
    #   `KMS_KEY_INSUFFICIENT_PERMISSION`.
    #   @return [String]
    #
    # @!attribute [rw] details
    #   Additional details about the capability failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CapabilityFailure AWS API Documentation
    #
    class CapabilityFailure < Struct.new(
      :reason,
      :details)
      SENSITIVE = []
      include Aws::Structure
    end

    # The catalog that a domain publishes to. Specify exactly one catalog
    # type.
    #
    # @note CatalogConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note CatalogConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CatalogConfiguration corresponding to the set member.
    #
    # @!attribute [rw] service_managed_s3_tables
    #   An Amazon S3 Tables catalog that OpenSearch Service creates and
    #   manages for the domain.
    #   @return [Types::ServiceManagedS3TablesCatalog]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CatalogConfiguration AWS API Documentation
    #
    class CatalogConfiguration < Struct.new(
      :service_managed_s3_tables,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ServiceManagedS3Tables < CatalogConfiguration; end
      class Unknown < CatalogConfiguration; end
    end

    # Container for the parameters that configure the domain's integration
    # with a data catalog, so that the domain can publish its data as
    # tables. The only supported catalog is an Amazon S3 Tables catalog that
    # OpenSearch Service creates and manages for the domain.
    #
    # @!attribute [rw] enabled
    #   Whether the domain publishes data to the catalog.
    #   @return [Boolean]
    #
    # @!attribute [rw] catalog
    #   The catalog that the domain publishes to.
    #   @return [Types::CatalogConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CatalogOptions AWS API Documentation
    #
    class CatalogOptions < Struct.new(
      :enabled,
      :catalog)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configured catalog options for the domain and their current
    # status.
    #
    # @!attribute [rw] options
    #   The catalog options configured for the domain.
    #   @return [Types::CatalogOptions]
    #
    # @!attribute [rw] status
    #   The status of the catalog options for the domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CatalogOptionsStatus AWS API Documentation
    #
    class CatalogOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of comparing one metadata category between two domains.
    #
    # @!attribute [rw] status
    #   Whether the category was compared successfully. `compared` means the
    #   result is complete; `error` means the category could not be read.
    #   @return [String]
    #
    # @!attribute [rw] in_sync
    #   The number of items that are identical on both domains.
    #   @return [Integer]
    #
    # @!attribute [rw] source_only
    #   The number of items that exist only on the source domain.
    #   @return [Integer]
    #
    # @!attribute [rw] target_only
    #   The number of items that exist only on the target domain.
    #   @return [Integer]
    #
    # @!attribute [rw] diverged
    #   The number of items that exist on both domains but differ.
    #   @return [Integer]
    #
    # @!attribute [rw] items
    #   The names of the items that differ, and for diverging items, the
    #   fields that differ.
    #   @return [Types::DiffItems]
    #
    # @!attribute [rw] truncated
    #   Whether `Items` omits some differences because the category
    #   contained more than the response can carry. The counts remain
    #   complete when this is `true`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CategoryDiffResult AWS API Documentation
    #
    class CategoryDiffResult < Struct.new(
      :status,
      :in_sync,
      :source_only,
      :target_only,
      :diverged,
      :items,
      :truncated)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for information about a configuration change happening on a
    # domain.
    #
    # @!attribute [rw] change_id
    #   The ID of the configuration change.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message corresponding to the status of the configuration change.
    #   @return [String]
    #
    # @!attribute [rw] config_change_status
    #   The current status of the configuration change.
    #   @return [String]
    #
    # @!attribute [rw] initiated_by
    #   The IAM principal who initiated the configuration change.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The time that the configuration change was initiated, in Universal
    #   Coordinated Time (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_time
    #   The last time that the configuration change was updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ChangeProgressDetails AWS API Documentation
    #
    class ChangeProgressDetails < Struct.new(
      :change_id,
      :message,
      :config_change_status,
      :initiated_by,
      :start_time,
      :last_updated_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Progress details for each stage of a domain update.
    #
    # @!attribute [rw] name
    #   The name of the stage.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the stage.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the stage.
    #   @return [String]
    #
    # @!attribute [rw] last_updated
    #   The most recent updated timestamp of the stage.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ChangeProgressStage AWS API Documentation
    #
    class ChangeProgressStage < Struct.new(
      :name,
      :status,
      :description,
      :last_updated)
      SENSITIVE = []
      include Aws::Structure
    end

    # The progress details of a specific domain configuration change.
    #
    # @!attribute [rw] change_id
    #   The unique change identifier associated with a specific domain
    #   configuration change.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The time at which the configuration change is made on the domain.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The overall status of the domain configuration change.
    #   @return [String]
    #
    # @!attribute [rw] pending_properties
    #   The list of properties in the domain configuration change that are
    #   still pending.
    #   @return [Array<String>]
    #
    # @!attribute [rw] completed_properties
    #   The list of properties in the domain configuration change that have
    #   completed.
    #   @return [Array<String>]
    #
    # @!attribute [rw] total_number_of_stages
    #   The total number of stages required for the configuration change.
    #   @return [Integer]
    #
    # @!attribute [rw] change_progress_stages
    #   The specific stages that the domain is going through to perform the
    #   configuration change.
    #   @return [Array<Types::ChangeProgressStage>]
    #
    # @!attribute [rw] last_updated_time
    #   The last time that the status of the configuration change was
    #   updated.
    #   @return [Time]
    #
    # @!attribute [rw] config_change_status
    #   The current status of the configuration change.
    #   @return [String]
    #
    # @!attribute [rw] initiated_by
    #   The IAM principal who initiated the configuration change.
    #   @return [String]
    #
    # @!attribute [rw] cloned_blue_green_upgrade_details
    #   Details about a cloned blue/green upgrade, when the change is one.
    #   @return [Types::ClonedBlueGreenUpgradeDetails]
    #
    # @!attribute [rw] validation_failures
    #   The validation failures that occurred as a result of the
    #   configuration change.
    #   @return [Array<Types::ValidationFailure>]
    #
    # @!attribute [rw] accepted_warnings
    #   The list of advisory warning codes that were accepted for the
    #   configuration change.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ChangeProgressStatusDetails AWS API Documentation
    #
    class ChangeProgressStatusDetails < Struct.new(
      :change_id,
      :start_time,
      :status,
      :pending_properties,
      :completed_properties,
      :total_number_of_stages,
      :change_progress_stages,
      :last_updated_time,
      :config_change_status,
      :initiated_by,
      :cloned_blue_green_upgrade_details,
      :validation_failures,
      :accepted_warnings)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for a cloned blue/green upgrade.
    #
    # @!attribute [rw] retention_options
    #   How long to keep the cluster that you cut over from after cutover
    #   completes. When you start the upgrade, only `RetentionInHours` is
    #   accepted.
    #   @return [Types::RetentionOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ClonedBlueGreenOptions AWS API Documentation
    #
    class ClonedBlueGreenOptions < Struct.new(
      :retention_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # An action that the service takes automatically at a scheduled time
    # during a cloned blue/green upgrade.
    #
    # @!attribute [rw] action
    #   The action that the service takes.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_time
    #   The time at which the service takes the action.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ClonedBlueGreenScheduledAction AWS API Documentation
    #
    class ClonedBlueGreenScheduledAction < Struct.new(
      :action,
      :scheduled_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The state of a cloned blue/green upgrade. Members that don't apply
    # are omitted.
    #
    # @!attribute [rw] traffic_split
    #   The current split of search traffic between the primary and cloned
    #   clusters.
    #   @return [Types::TrafficPercents]
    #
    # @!attribute [rw] scheduled_action
    #   The action that the service takes automatically if you don't act
    #   before the scheduled time.
    #   @return [Types::ClonedBlueGreenScheduledAction]
    #
    # @!attribute [rw] retention_in_hours
    #   The retention period, in hours, for the cluster that you cut over
    #   from.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ClonedBlueGreenUpgradeDetails AWS API Documentation
    #
    class ClonedBlueGreenUpgradeDetails < Struct.new(
      :traffic_split,
      :scheduled_action,
      :retention_in_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration details for a CloudWatch Logs data source that can be
    # used for direct queries.
    #
    # @!attribute [rw] role_arn
    #   The unique identifier of the IAM role that grants OpenSearch Service
    #   permission to access the specified data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CloudWatchDirectQueryDataSource AWS API Documentation
    #
    class CloudWatchDirectQueryDataSource < Struct.new(
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the cluster configuration of an OpenSearch Service
    # domain. For more information, see [Creating and managing Amazon
    # OpenSearch Service domains][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html
    #
    # @!attribute [rw] instance_type
    #   Instance type of data nodes in the cluster.
    #   @return [String]
    #
    # @!attribute [rw] instance_count
    #   Number of data nodes in the cluster. This number must be greater
    #   than 1, otherwise you receive a validation exception.
    #   @return [Integer]
    #
    # @!attribute [rw] dedicated_master_enabled
    #   Indicates whether dedicated master nodes are enabled for the
    #   cluster.`True` if the cluster will use a dedicated master
    #   node.`False` if the cluster will not.
    #   @return [Boolean]
    #
    # @!attribute [rw] zone_awareness_enabled
    #   Indicates whether multiple Availability Zones are enabled. For more
    #   information, see [Configuring a multi-AZ domain in Amazon OpenSearch
    #   Service][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-multiaz.html
    #   @return [Boolean]
    #
    # @!attribute [rw] zone_awareness_config
    #   Container for zone awareness configuration options. Only required if
    #   `ZoneAwarenessEnabled` is `true`.
    #   @return [Types::ZoneAwarenessConfig]
    #
    # @!attribute [rw] dedicated_master_type
    #   OpenSearch Service instance type of the dedicated master nodes in
    #   the cluster.
    #   @return [String]
    #
    # @!attribute [rw] dedicated_master_count
    #   Number of dedicated master nodes in the cluster. This number must be
    #   greater than 2 and not 4, otherwise you receive a validation
    #   exception.
    #   @return [Integer]
    #
    # @!attribute [rw] warm_enabled
    #   Whether to enable warm storage for the cluster.
    #   @return [Boolean]
    #
    # @!attribute [rw] warm_type
    #   The instance type for the cluster's warm nodes.
    #   @return [String]
    #
    # @!attribute [rw] warm_count
    #   The number of warm nodes in the cluster.
    #   @return [Integer]
    #
    # @!attribute [rw] cold_storage_options
    #   Container for cold storage configuration options.
    #   @return [Types::ColdStorageOptions]
    #
    # @!attribute [rw] multi_az_with_standby_enabled
    #   A boolean that indicates whether a multi-AZ domain is turned on with
    #   a standby AZ. For more information, see [Configuring a multi-AZ
    #   domain in Amazon OpenSearch Service][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-multiaz.html
    #   @return [Boolean]
    #
    # @!attribute [rw] node_options
    #   List of node options for the domain.
    #   @return [Array<Types::NodeOption>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ClusterConfig AWS API Documentation
    #
    class ClusterConfig < Struct.new(
      :instance_type,
      :instance_count,
      :dedicated_master_enabled,
      :zone_awareness_enabled,
      :zone_awareness_config,
      :dedicated_master_type,
      :dedicated_master_count,
      :warm_enabled,
      :warm_type,
      :warm_count,
      :cold_storage_options,
      :multi_az_with_standby_enabled,
      :node_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cluster configuration status for a domain.
    #
    # @!attribute [rw] options
    #   Cluster configuration options for the specified domain.
    #   @return [Types::ClusterConfig]
    #
    # @!attribute [rw] status
    #   The status of cluster configuration options for the specified
    #   domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ClusterConfigStatus AWS API Documentation
    #
    class ClusterConfigStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters required to enable Cognito authentication
    # for an OpenSearch Service domain. For more information, see
    # [Configuring Amazon Cognito authentication for OpenSearch
    # Dashboards][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cognito-auth.html
    #
    # @!attribute [rw] enabled
    #   Whether to enable or disable Amazon Cognito authentication for
    #   OpenSearch Dashboards.
    #   @return [Boolean]
    #
    # @!attribute [rw] user_pool_id
    #   The Amazon Cognito user pool ID that you want OpenSearch Service to
    #   use for OpenSearch Dashboards authentication.
    #   @return [String]
    #
    # @!attribute [rw] identity_pool_id
    #   The Amazon Cognito identity pool ID that you want OpenSearch Service
    #   to use for OpenSearch Dashboards authentication.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The `AmazonOpenSearchServiceCognitoAccess` role that allows
    #   OpenSearch Service to configure your user pool and identity pool.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CognitoOptions AWS API Documentation
    #
    class CognitoOptions < Struct.new(
      :enabled,
      :user_pool_id,
      :identity_pool_id,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of the Cognito options for the specified domain.
    #
    # @!attribute [rw] options
    #   Cognito options for the specified domain.
    #   @return [Types::CognitoOptions]
    #
    # @!attribute [rw] status
    #   The status of the Cognito options for the specified domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CognitoOptionsStatus AWS API Documentation
    #
    class CognitoOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters required to enable cold storage for an
    # OpenSearch Service domain. For more information, see [Cold storage for
    # Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cold-storage.html
    #
    # @!attribute [rw] enabled
    #   Whether to enable or disable cold storage on the domain. You must
    #   enable UltraWarm storage to enable cold storage.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ColdStorageOptions AWS API Documentation
    #
    class ColdStorageOptions < Struct.new(
      :enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_domain_arn
    #   The Amazon Resource Name (ARN) of the domain to compare from.
    #   @return [String]
    #
    # @!attribute [rw] target_domain_arn
    #   The Amazon Resource Name (ARN) of the domain to compare against.
    #   @return [String]
    #
    # @!attribute [rw] categories
    #   The metadata categories to compare. At least one is required, and
    #   only the categories you name are read and returned.
    #
    #   * `aliases`
    #
    #   * `alerting_monitors`
    #
    #   * `cluster_settings`
    #
    #   * `component_templates`
    #
    #   * `ingest_pipelines`
    #
    #   * `ism_policies` — index state management policies
    #
    #   * `security_action_groups`
    #
    #   * `security_internal_users`
    #
    #   * `security_role_mappings`
    #
    #   * `security_roles`
    #
    #   * `templates` — index templates
    #
    #   The set of categories grows over time, so this list is not fixed. A
    #   category the service does not recognise is rejected with the
    #   supported categories named in the error message.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CompareDomainConfigurationRequest AWS API Documentation
    #
    class CompareDomainConfigurationRequest < Struct.new(
      :source_domain_arn,
      :target_domain_arn,
      :categories)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_domain_arn
    #   The Amazon Resource Name (ARN) of the domain that was compared from.
    #   @return [String]
    #
    # @!attribute [rw] target_domain_arn
    #   The Amazon Resource Name (ARN) of the domain that was compared
    #   against.
    #   @return [String]
    #
    # @!attribute [rw] categories
    #   The comparison result for each category you requested, keyed by
    #   category name.
    #   @return [Hash<String,Types::CategoryDiffResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CompareDomainConfigurationResponse AWS API Documentation
    #
    class CompareDomainConfigurationResponse < Struct.new(
      :source_domain_arn,
      :target_domain_arn,
      :categories)
      SENSITIVE = []
      include Aws::Structure
    end

    # A map of OpenSearch or Elasticsearch versions and the versions you can
    # upgrade them to.
    #
    # @!attribute [rw] source_version
    #   The current version that the OpenSearch Service domain is running.
    #   @return [String]
    #
    # @!attribute [rw] target_versions
    #   The possible versions that you can upgrade the domain to.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CompatibleVersionsMap AWS API Documentation
    #
    class CompatibleVersionsMap < Struct.new(
      :source_version,
      :target_versions)
      SENSITIVE = []
      include Aws::Structure
    end

    # An error occurred because the client attempts to remove a resource
    # that is currently in use.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ConflictException AWS API Documentation
    #
    class ConflictException < Aws::EmptyStructure; end

    # The connection properties of an outbound connection.
    #
    # @!attribute [rw] endpoint
    #   The Endpoint attribute cannot be modified.
    #
    #   The endpoint of the remote domain. Applicable for VPC\_ENDPOINT
    #   connection mode.
    #   @return [String]
    #
    # @!attribute [rw] cross_cluster_search
    #   The connection properties for cross cluster search.
    #   @return [Types::CrossClusterSearchConnectionProperties]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ConnectionProperties AWS API Documentation
    #
    class ConnectionProperties < Struct.new(
      :endpoint,
      :cross_cluster_search)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   Unique, case-sensitive identifier to ensure idempotency of the
    #   request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The unique name of the OpenSearch application. Names must be unique
    #   within an Amazon Web Services Region for each account.
    #   @return [String]
    #
    # @!attribute [rw] data_sources
    #   The data sources to link to the OpenSearch application.
    #   @return [Array<Types::DataSource>]
    #
    # @!attribute [rw] iam_identity_center_options
    #   Configuration settings for integrating Amazon Web Services IAM
    #   Identity Center with the OpenSearch application.
    #   @return [Types::IamIdentityCenterOptionsInput]
    #
    # @!attribute [rw] app_configs
    #   Configuration settings for the OpenSearch application, including
    #   administrative options.
    #   @return [Array<Types::AppConfig>]
    #
    # @!attribute [rw] tag_list
    #   A list of tags attached to a domain.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    #   application's data at rest. If provided, the application uses your
    #   customer-managed key for encryption. If omitted, the application
    #   uses an AWS-managed key. The KMS key must be in the same region as
    #   the application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateApplicationRequest AWS API Documentation
    #
    class CreateApplicationRequest < Struct.new(
      :client_token,
      :name,
      :data_sources,
      :iam_identity_center_options,
      :app_configs,
      :tag_list,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier assigned to the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] data_sources
    #   The data sources linked to the OpenSearch application.
    #   @return [Array<Types::DataSource>]
    #
    # @!attribute [rw] iam_identity_center_options
    #   The IAM Identity Center settings configured for the OpenSearch
    #   application.
    #   @return [Types::IamIdentityCenterOptions]
    #
    # @!attribute [rw] app_configs
    #   Configuration settings for the OpenSearch application, including
    #   administrative options.
    #   @return [Array<Types::AppConfig>]
    #
    # @!attribute [rw] tag_list
    #   A list of tags attached to a domain.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] created_at
    #   The timestamp indicating when the OpenSearch application was
    #   created.
    #   @return [Time]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    #   application's data at rest.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateApplicationResponse AWS API Documentation
    #
    class CreateApplicationResponse < Struct.new(
      :id,
      :name,
      :arn,
      :data_sources,
      :iam_identity_center_options,
      :app_configs,
      :tag_list,
      :created_at,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   Name of the OpenSearch Service domain to create. Domain names are
    #   unique across the domains owned by an account within an Amazon Web
    #   Services Region.
    #   @return [String]
    #
    # @!attribute [rw] engine_version
    #   String of format Elasticsearch\_X.Y or OpenSearch\_X.Y to specify
    #   the engine version for the OpenSearch Service domain. For example,
    #   `OpenSearch_1.0` or `Elasticsearch_7.9`. For more information, see
    #   [Creating and managing Amazon OpenSearch Service domains][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomains
    #   @return [String]
    #
    # @!attribute [rw] cluster_config
    #   Container for the cluster configuration of a domain.
    #   @return [Types::ClusterConfig]
    #
    # @!attribute [rw] ebs_options
    #   Container for the parameters required to enable EBS-based storage
    #   for an OpenSearch Service domain.
    #   @return [Types::EBSOptions]
    #
    # @!attribute [rw] access_policies
    #   Identity and Access Management (IAM) policy document specifying the
    #   access policies for the new domain.
    #   @return [String]
    #
    # @!attribute [rw] ip_address_type
    #   Specify either dual stack or IPv4 as your IP address type. Dual
    #   stack allows you to share domain resources across IPv4 and IPv6
    #   address types, and is the recommended option. If you set your IP
    #   address type to dual stack, you can't change your address type
    #   later.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_options
    #   DEPRECATED. Container for the parameters required to configure
    #   automated snapshots of domain indexes.
    #   @return [Types::SnapshotOptions]
    #
    # @!attribute [rw] vpc_options
    #   Container for the values required to configure VPC access domains.
    #   If you don't specify these values, OpenSearch Service creates the
    #   domain with a public endpoint. For more information, see [Launching
    #   your Amazon OpenSearch Service domains using a VPC][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html
    #   @return [Types::VPCOptions]
    #
    # @!attribute [rw] cognito_options
    #   Key-value pairs to configure Amazon Cognito authentication. For more
    #   information, see [Configuring Amazon Cognito authentication for
    #   OpenSearch Dashboards][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cognito-auth.html
    #   @return [Types::CognitoOptions]
    #
    # @!attribute [rw] encryption_at_rest_options
    #   Key-value pairs to enable encryption at rest.
    #   @return [Types::EncryptionAtRestOptions]
    #
    # @!attribute [rw] node_to_node_encryption_options
    #   Enables node-to-node encryption.
    #   @return [Types::NodeToNodeEncryptionOptions]
    #
    # @!attribute [rw] advanced_options
    #   Key-value pairs to specify advanced configuration options. The
    #   following key-value pairs are supported:
    #
    #   * `"rest.action.multi.allow_explicit_index": "true" | "false"` -
    #     Note the use of a string rather than a boolean. Specifies whether
    #     explicit references to indexes are allowed inside the body of HTTP
    #     requests. If you want to configure access policies for domain
    #     sub-resources, such as specific indexes and domain APIs, you must
    #     disable this property. Default is true.
    #
    #   * `"indices.fielddata.cache.size": "80" ` - Note the use of a string
    #     rather than a boolean. Specifies the percentage of heap space
    #     allocated to field data. Default is unbounded.
    #
    #   * `"indices.query.bool.max_clause_count": "1024"` - Note the use of
    #     a string rather than a boolean. Specifies the maximum number of
    #     clauses allowed in a Lucene boolean query. Default is 1,024.
    #     Queries with more than the permitted number of clauses result in a
    #     `TooManyClauses` error.
    #
    #   * `"override_main_response_version": "true" | "false"` - Note the
    #     use of a string rather than a boolean. Specifies whether the
    #     domain reports its version as 7.10 to allow Elasticsearch OSS
    #     clients and plugins to continue working with it. Default is false
    #     when creating a domain and true when upgrading a domain.
    #
    #   For more information, see [Advanced cluster parameters][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] log_publishing_options
    #   Key-value pairs to configure log publishing.
    #   @return [Hash<String,Types::LogPublishingOption>]
    #
    # @!attribute [rw] catalog_options
    #   Options for publishing the domain's data to a data catalog, such as
    #   a service-managed Amazon S3 Tables catalog.
    #   @return [Types::CatalogOptions]
    #
    # @!attribute [rw] domain_endpoint_options
    #   Additional options for the domain endpoint, such as whether to
    #   require HTTPS for all traffic.
    #   @return [Types::DomainEndpointOptions]
    #
    # @!attribute [rw] advanced_security_options
    #   Options for fine-grained access control.
    #   @return [Types::AdvancedSecurityOptionsInput]
    #
    # @!attribute [rw] identity_center_options
    #   Configuration options for enabling and managing IAM Identity Center
    #   integration within a domain.
    #   @return [Types::IdentityCenterOptionsInput]
    #
    # @!attribute [rw] tag_list
    #   List of tags to add to the domain upon creation.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] auto_tune_options
    #   Options for Auto-Tune.
    #   @return [Types::AutoTuneOptionsInput]
    #
    # @!attribute [rw] off_peak_window_options
    #   Specifies a daily 10-hour time block during which OpenSearch Service
    #   can perform configuration changes on the domain, including service
    #   software updates and Auto-Tune enhancements that require a
    #   blue/green deployment. If no options are specified, the default
    #   start time of 10:00 P.M. local time (for the Region that the domain
    #   is created in) is used.
    #   @return [Types::OffPeakWindowOptions]
    #
    # @!attribute [rw] software_update_options
    #   Software update options for the domain.
    #   @return [Types::SoftwareUpdateOptions]
    #
    # @!attribute [rw] aiml_options
    #   Options for all machine learning features for the specified domain.
    #   @return [Types::AIMLOptionsInput]
    #
    # @!attribute [rw] deployment_strategy_options
    #   Specifies the deployment strategy options for the domain.
    #   @return [Types::DeploymentStrategyOptions]
    #
    # @!attribute [rw] automated_snapshot_pause_options
    #   Specifies the automated snapshot pause options for the domain.
    #
    #   Suspending snapshots reduces data protection. You cannot restore
    #   your domain to points in time when snapshots are suspended. Use this
    #   feature only for short-term operational needs such as migrations or
    #   maintenance windows.
    #
    #   Maximum suspension duration: 3 days.
    #   @return [Types::AutomatedSnapshotPauseRequestOptions]
    #
    # @!attribute [rw] use_case
    #   The primary use case for the domain. For valid values, see
    #   `DomainUseCase`.
    #   @return [String]
    #
    # @!attribute [rw] engine_mode
    #   The engine mode for the domain. For valid values and requirements,
    #   see `EngineMode`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateDomainRequest AWS API Documentation
    #
    class CreateDomainRequest < Struct.new(
      :domain_name,
      :engine_version,
      :cluster_config,
      :ebs_options,
      :access_policies,
      :ip_address_type,
      :snapshot_options,
      :vpc_options,
      :cognito_options,
      :encryption_at_rest_options,
      :node_to_node_encryption_options,
      :advanced_options,
      :log_publishing_options,
      :catalog_options,
      :domain_endpoint_options,
      :advanced_security_options,
      :identity_center_options,
      :tag_list,
      :auto_tune_options,
      :off_peak_window_options,
      :software_update_options,
      :aiml_options,
      :deployment_strategy_options,
      :automated_snapshot_pause_options,
      :use_case,
      :engine_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `CreateDomain` operation. Contains the status of the
    # newly created domain.
    #
    # @!attribute [rw] domain_status
    #   The status of the newly created domain.
    #   @return [Types::DomainStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateDomainResponse AWS API Documentation
    #
    class CreateDomainResponse < Struct.new(
      :domain_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index to create. Must be between 1 and 255
    #   characters and follow OpenSearch naming conventions.
    #   @return [String]
    #
    # @!attribute [rw] index_schema
    #   The JSON schema defining index mappings, settings, and semantic
    #   enrichment configuration. The schema specifies which text fields
    #   should be automatically enriched for semantic search capabilities
    #   and includes OpenSearch index configuration parameters.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateIndexRequest AWS API Documentation
    #
    class CreateIndexRequest < Struct.new(
      :domain_name,
      :index_name,
      :index_schema)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the index creation operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateIndexResponse AWS API Documentation
    #
    class CreateIndexResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain to ingest data into.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_job_name
    #   The name of the ingestion job. The name must be unique within the
    #   domain.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index to ingest documents into.
    #   @return [String]
    #
    # @!attribute [rw] failure_index_name
    #   The name of the index where documents that fail to be ingested are
    #   recorded.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The Amazon S3 source to ingest data from.
    #   @return [Types::IngestionJobSource]
    #
    # @!attribute [rw] tag_list
    #   A list of tags to add to the ingestion job upon creation. You can
    #   specify up to 50 tags.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateIngestionJobRequest AWS API Documentation
    #
    class CreateIngestionJobRequest < Struct.new(
      :domain_name,
      :ingestion_job_name,
      :index_name,
      :failure_index_name,
      :source,
      :tag_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_job_detail
    #   Details about the created ingestion job.
    #   @return [Types::IngestionJobDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateIngestionJobResponse AWS API Documentation
    #
    class CreateIngestionJobResponse < Struct.new(
      :ingestion_job_detail)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain to ingest data into.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_stream_name
    #   The name of the ingestion stream. The name must be unique within the
    #   domain.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index to ingest documents into.
    #   @return [String]
    #
    # @!attribute [rw] failure_index_name
    #   The name of the index where documents that fail to be ingested are
    #   recorded.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The Amazon S3 source to ingest data from, including the Amazon SQS
    #   queue that receives Amazon S3 event notifications.
    #   @return [Types::IngestionStreamSource]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that OpenSearch
    #   Service assumes to read data from the source. You must use a role
    #   that is in the same account as the domain.
    #   @return [String]
    #
    # @!attribute [rw] tag_list
    #   A list of tags to add to the ingestion stream upon creation. You can
    #   specify up to 50 tags.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateIngestionStreamRequest AWS API Documentation
    #
    class CreateIngestionStreamRequest < Struct.new(
      :domain_name,
      :ingestion_stream_name,
      :index_name,
      :failure_index_name,
      :source,
      :role_arn,
      :tag_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_stream_detail
    #   Details about the created ingestion stream.
    #   @return [Types::IngestionStreamDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateIngestionStreamResponse AWS API Documentation
    #
    class CreateIngestionStreamResponse < Struct.new(
      :ingestion_stream_detail)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `CreateOutboundConnection`
    # operation.
    #
    # @!attribute [rw] local_domain_info
    #   Name and Region of the source (local) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] remote_domain_info
    #   Name and Region of the destination (remote) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] connection_alias
    #   Name of the connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_mode
    #   The connection mode.
    #   @return [String]
    #
    # @!attribute [rw] connection_properties
    #   The `ConnectionProperties` for the outbound connection.
    #   @return [Types::ConnectionProperties]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateOutboundConnectionRequest AWS API Documentation
    #
    class CreateOutboundConnectionRequest < Struct.new(
      :local_domain_info,
      :remote_domain_info,
      :connection_alias,
      :connection_mode,
      :connection_properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `CreateOutboundConnection` request. Contains details
    # about the newly created cross-cluster connection.
    #
    # @!attribute [rw] local_domain_info
    #   Information about the source (local) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] remote_domain_info
    #   Information about the destination (remote) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] connection_alias
    #   Name of the connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_status
    #   The status of the connection.
    #   @return [Types::OutboundConnectionStatus]
    #
    # @!attribute [rw] connection_id
    #   The unique identifier for the created outbound connection, which is
    #   used for subsequent operations on the connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_mode
    #   The connection mode.
    #   @return [String]
    #
    # @!attribute [rw] connection_properties
    #   The `ConnectionProperties` for the newly created connection.
    #   @return [Types::ConnectionProperties]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateOutboundConnectionResponse AWS API Documentation
    #
    class CreateOutboundConnectionResponse < Struct.new(
      :local_domain_info,
      :remote_domain_info,
      :connection_alias,
      :connection_status,
      :connection_id,
      :connection_mode,
      :connection_properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for request parameters to the `CreatePackage` operation.
    #
    # @!attribute [rw] package_name
    #   Unique name for the package.
    #   @return [String]
    #
    # @!attribute [rw] package_type
    #   The type of package.
    #   @return [String]
    #
    # @!attribute [rw] package_description
    #   Description of the package.
    #   @return [String]
    #
    # @!attribute [rw] package_source
    #   The Amazon S3 location from which to import the package.
    #   @return [Types::PackageSource]
    #
    # @!attribute [rw] package_configuration
    #   The configuration parameters for the package being created.
    #   @return [Types::PackageConfiguration]
    #
    # @!attribute [rw] engine_version
    #   The version of the Amazon OpenSearch Service engine for which is
    #   compatible with the package. This can only be specified for package
    #   type `ZIP-PLUGIN`
    #   @return [String]
    #
    # @!attribute [rw] package_vending_options
    #   The vending options for the package being created. They determine if
    #   the package can be vended to other users.
    #   @return [Types::PackageVendingOptions]
    #
    # @!attribute [rw] package_encryption_options
    #   The encryption parameters for the package being created.
    #   @return [Types::PackageEncryptionOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreatePackageRequest AWS API Documentation
    #
    class CreatePackageRequest < Struct.new(
      :package_name,
      :package_type,
      :package_description,
      :package_source,
      :package_configuration,
      :engine_version,
      :package_vending_options,
      :package_encryption_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `CreatePackage` operation.
    #
    # @!attribute [rw] package_details
    #   Basic information about an OpenSearch Service package.
    #   @return [Types::PackageDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreatePackageResponse AWS API Documentation
    #
    class CreatePackageResponse < Struct.new(
      :package_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain to create the endpoint
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] vpc_options
    #   Options to specify the subnets and security groups for the endpoint.
    #   @return [Types::VPCOptions]
    #
    # @!attribute [rw] client_token
    #   Unique, case-sensitive identifier to ensure idempotency of the
    #   request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateVpcEndpointRequest AWS API Documentation
    #
    class CreateVpcEndpointRequest < Struct.new(
      :domain_arn,
      :vpc_options,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint
    #   Information about the newly created VPC endpoint.
    #   @return [Types::VpcEndpoint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CreateVpcEndpointResponse AWS API Documentation
    #
    class CreateVpcEndpointResponse < Struct.new(
      :vpc_endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # Cross-cluster search specific connection properties.
    #
    # @!attribute [rw] skip_unavailable
    #   The status of the `SkipUnavailable` setting for the outbound
    #   connection. This feature allows you to specify some clusters as
    #   optional and ensure that your cross-cluster queries return partial
    #   results despite failures on one or more remote clusters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CrossClusterSearchConnectionProperties AWS API Documentation
    #
    class CrossClusterSearchConnectionProperties < Struct.new(
      :skip_unavailable)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cutover target and status for a cloned blue/green upgrade.
    #
    # @!attribute [rw] target
    #   The cluster that the domain is cutting over to.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the cutover.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CutoverOptions AWS API Documentation
    #
    class CutoverOptions < Struct.new(
      :target,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cutover to perform for a cloned blue/green upgrade.
    #
    # @!attribute [rw] target
    #   The cluster to cut over to. `ClonedCluster` makes the cloned cluster
    #   serve the domain. `PrimaryCluster` keeps the primary cluster and
    #   ends the upgrade.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/CutoverRequestOptions AWS API Documentation
    #
    class CutoverRequestOptions < Struct.new(
      :target)
      SENSITIVE = []
      include Aws::Structure
    end

    # Data sources that are associated with an OpenSearch application.
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] data_source_description
    #   Detailed description of a data source.
    #   @return [String]
    #
    # @!attribute [rw] iam_role_for_data_source_arn
    #   The ARN of the IAM role to be used for cross account/region data
    #   source association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DataSource AWS API Documentation
    #
    class DataSource < Struct.new(
      :data_source_arn,
      :data_source_description,
      :iam_role_for_data_source_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a data source attachment, including its
    # identifier, data source ARN, and current status.
    #
    # @!attribute [rw] attachment_id
    #   The unique identifier assigned to the data source attachment.
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the data source attachment. Valid values are
    #   `PENDING`, `ATTACHED`, and `FAILED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DataSourceAttachmentSummary AWS API Documentation
    #
    class DataSourceAttachmentSummary < Struct.new(
      :attachment_id,
      :data_source_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a direct-query data source.
    #
    # @!attribute [rw] data_source_type
    #   The type of data source.
    #   @return [Types::DataSourceType]
    #
    # @!attribute [rw] name
    #   The name of the data source.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the data source.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DataSourceDetails AWS API Documentation
    #
    class DataSourceDetails < Struct.new(
      :data_source_type,
      :name,
      :description,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The type of data source.
    #
    # @note DataSourceType is a union - when making an API calls you must set exactly one of the members.
    #
    # @note DataSourceType is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of DataSourceType corresponding to the set member.
    #
    # @!attribute [rw] s3_glue_data_catalog
    #   An Amazon S3 data source.
    #   @return [Types::S3GlueDataCatalog]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DataSourceType AWS API Documentation
    #
    class DataSourceType < Struct.new(
      :s3_glue_data_catalog,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class S3GlueDataCatalog < DataSourceType; end
      class Unknown < DataSourceType; end
    end

    # @!attribute [rw] id
    #   The unique identifier of the OpenSearch application to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteApplicationRequest AWS API Documentation
    #
    class DeleteApplicationRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteApplicationResponse AWS API Documentation
    #
    class DeleteApplicationResponse < Aws::EmptyStructure; end

    # Container for the parameters to the `DeleteDataSource` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the data source to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteDataSourceRequest AWS API Documentation
    #
    class DeleteDataSourceRequest < Struct.new(
      :domain_name,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `GetDataSource` operation.
    #
    # @!attribute [rw] message
    #   A message associated with deletion of the data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteDataSourceResponse AWS API Documentation
    #
    class DeleteDataSourceResponse < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_source_name
    #   A unique, user-defined label to identify the data source within your
    #   OpenSearch Service environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteDirectQueryDataSourceRequest AWS API Documentation
    #
    class DeleteDirectQueryDataSourceRequest < Struct.new(
      :data_source_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DeleteDomain` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain you want to permanently delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteDomainRequest AWS API Documentation
    #
    class DeleteDomainRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The results of a `DeleteDomain` request. Contains the status of the
    # pending deletion, or a "domain not found" error if the domain and
    # all of its resources have been deleted.
    #
    # @!attribute [rw] domain_status
    #   The status of the domain being deleted.
    #   @return [Types::DomainStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteDomainResponse AWS API Documentation
    #
    class DeleteDomainResponse < Struct.new(
      :domain_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DeleteInboundConnection`
    # operation.
    #
    # @!attribute [rw] connection_id
    #   The ID of the inbound connection to permanently delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteInboundConnectionRequest AWS API Documentation
    #
    class DeleteInboundConnectionRequest < Struct.new(
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The results of a `DeleteInboundConnection` operation. Contains details
    # about the deleted inbound connection.
    #
    # @!attribute [rw] connection
    #   The deleted inbound connection.
    #   @return [Types::InboundConnection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteInboundConnectionResponse AWS API Documentation
    #
    class DeleteInboundConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteIndexRequest AWS API Documentation
    #
    class DeleteIndexRequest < Struct.new(
      :domain_name,
      :index_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the index deletion operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteIndexResponse AWS API Documentation
    #
    class DeleteIndexResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion stream belongs to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_stream_id
    #   The unique identifier of the ingestion stream to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteIngestionStreamRequest AWS API Documentation
    #
    class DeleteIngestionStreamRequest < Struct.new(
      :domain_name,
      :ingestion_stream_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_stream_id
    #   The unique identifier of the deleted ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion stream belonged to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_stream_name
    #   The name of the deleted ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the ingestion stream.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteIngestionStreamResponse AWS API Documentation
    #
    class DeleteIngestionStreamResponse < Struct.new(
      :ingestion_stream_id,
      :domain_name,
      :ingestion_stream_name,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DeleteOutboundConnection`
    # operation.
    #
    # @!attribute [rw] connection_id
    #   The ID of the outbound connection you want to permanently delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteOutboundConnectionRequest AWS API Documentation
    #
    class DeleteOutboundConnectionRequest < Struct.new(
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the deleted outbound connection.
    #
    # @!attribute [rw] connection
    #   The deleted inbound connection.
    #   @return [Types::OutboundConnection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteOutboundConnectionResponse AWS API Documentation
    #
    class DeleteOutboundConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # Deletes a package from OpenSearch Service. The package can't be
    # associated with any OpenSearch Service domain.
    #
    # @!attribute [rw] package_id
    #   The internal ID of the package you want to delete. Use
    #   `DescribePackages` to find this value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeletePackageRequest AWS API Documentation
    #
    class DeletePackageRequest < Struct.new(
      :package_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response parameters to the `DeletePackage`
    # operation.
    #
    # @!attribute [rw] package_details
    #   Information about the deleted package.
    #   @return [Types::PackageDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeletePackageResponse AWS API Documentation
    #
    class DeletePackageResponse < Struct.new(
      :package_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint_id
    #   The unique identifier of the endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteVpcEndpointRequest AWS API Documentation
    #
    class DeleteVpcEndpointRequest < Struct.new(
      :vpc_endpoint_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint_summary
    #   Information about the deleted endpoint, including its current status
    #   (`DELETING` or `DELETE_FAILED`).
    #   @return [Types::VpcEndpointSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeleteVpcEndpointResponse AWS API Documentation
    #
    class DeleteVpcEndpointResponse < Struct.new(
      :vpc_endpoint_summary)
      SENSITIVE = []
      include Aws::Structure
    end

    # An exception for when a failure in one of the dependencies results in
    # the service being unable to fetch details about the resource.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DependencyFailureException AWS API Documentation
    #
    class DependencyFailureException < Aws::EmptyStructure; end

    # Specifies the deployment strategy options for the domain.
    #
    # @!attribute [rw] deployment_strategy
    #   Specifies the deployment strategy for the domain. Valid values are
    #   `Default` and `CapacityOptimized`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeploymentStrategyOptions AWS API Documentation
    #
    class DeploymentStrategyOptions < Struct.new(
      :deployment_strategy)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of deployment strategy options for the domain.
    #
    # @!attribute [rw] options
    #   Deployment strategy options for the domain.
    #   @return [Types::DeploymentStrategyOptions]
    #
    # @!attribute [rw] status
    #   The current status of the deployment strategy options for the
    #   domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeploymentStrategyOptionsStatus AWS API Documentation
    #
    class DeploymentStrategyOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Overrides the deployment strategy for a single operation, such as a
    # version upgrade.
    #
    # @!attribute [rw] deployment_strategy
    #   The deployment strategy to use for this operation. The only valid
    #   value is `ClonedBlueGreen`, which creates a cloned cluster on the
    #   target version next to the primary cluster so that you can validate
    #   it and shift traffic to it before you cut over.
    #   @return [String]
    #
    # @!attribute [rw] cloned_blue_green_options
    #   Options that apply when `DeploymentStrategy` is `ClonedBlueGreen`.
    #   @return [Types::ClonedBlueGreenOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeploymentStrategyOverrideOptions AWS API Documentation
    #
    class DeploymentStrategyOverrideOptions < Struct.new(
      :deployment_strategy,
      :cloned_blue_green_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DeregisterCapability` operation.
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch UI application to deregister
    #   the capability from.
    #   @return [String]
    #
    # @!attribute [rw] capability_name
    #   The name of the capability to deregister.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeregisterCapabilityRequest AWS API Documentation
    #
    class DeregisterCapabilityRequest < Struct.new(
      :application_id,
      :capability_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `DeregisterCapability` request.
    #
    # @!attribute [rw] status
    #   The status of the deregistration operation. Returns `deleting` when
    #   the capability is being removed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DeregisterCapabilityResponse AWS API Documentation
    #
    class DeregisterCapabilityResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier or name of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDataSourceAttachmentRequest AWS API Documentation
    #
    class DescribeDataSourceAttachmentRequest < Struct.new(
      :id,
      :data_source_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The unique identifier assigned to the data source attachment.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the data source attachment. Valid values are
    #   `PENDING`, `ATTACHED`, and `FAILED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDataSourceAttachmentResponse AWS API Documentation
    #
    class DescribeDataSourceAttachmentResponse < Struct.new(
      :attachment_id,
      :id,
      :arn,
      :data_source_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeDomainAutoTunes`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   Name of the domain that you want Auto-Tune details about.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `DescribeDomainAutoTunes` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `DescribeDomainAutoTunes` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainAutoTunesRequest AWS API Documentation
    #
    class DescribeDomainAutoTunesRequest < Struct.new(
      :domain_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `DescribeDomainAutoTunes` request.
    #
    # @!attribute [rw] auto_tunes
    #   The list of setting adjustments that Auto-Tune has made to the
    #   domain.
    #   @return [Array<Types::AutoTune>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainAutoTunesResponse AWS API Documentation
    #
    class DescribeDomainAutoTunesResponse < Struct.new(
      :auto_tunes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeDomainChangeProgress`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain to get progress information for.
    #   @return [String]
    #
    # @!attribute [rw] change_id
    #   The specific change ID for which you want to get progress
    #   information. If omitted, the request returns information about the
    #   most recent configuration change.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainChangeProgressRequest AWS API Documentation
    #
    class DescribeDomainChangeProgressRequest < Struct.new(
      :domain_name,
      :change_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `DescribeDomainChangeProgress` request. Contains
    # progress information for the requested domain change.
    #
    # @!attribute [rw] change_progress_status
    #   Container for information about the stages of a configuration change
    #   happening on a domain.
    #   @return [Types::ChangeProgressStatusDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainChangeProgressResponse AWS API Documentation
    #
    class DescribeDomainChangeProgressResponse < Struct.new(
      :change_progress_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeDomainConfig` operation.
    #
    # @!attribute [rw] domain_name
    #   Name of the OpenSearch Service domain configuration that you want to
    #   describe.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainConfigRequest AWS API Documentation
    #
    class DescribeDomainConfigRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the configuration information of the requested domain.
    #
    # @!attribute [rw] domain_config
    #   Container for the configuration of the OpenSearch Service domain.
    #   @return [Types::DomainConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainConfigResponse AWS API Documentation
    #
    class DescribeDomainConfigResponse < Struct.new(
      :domain_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeDomainHealth` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainHealthRequest AWS API Documentation
    #
    class DescribeDomainHealthRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `DescribeDomainHealth` request. Contains health
    # information for the requested domain.
    #
    # @!attribute [rw] domain_state
    #   The current state of the domain.
    #
    #   * `Processing` - The domain has updates in progress.
    #
    #   * `Active` - Requested changes have been processed and deployed to
    #     the domain.
    #   @return [String]
    #
    # @!attribute [rw] availability_zone_count
    #   The number of Availability Zones configured for the domain. If the
    #   service is unable to fetch this information, it will return
    #   `NotAvailable`.
    #   @return [String]
    #
    # @!attribute [rw] active_availability_zone_count
    #   The number of active Availability Zones configured for the domain.
    #   If the service is unable to fetch this information, it will return
    #   `NotAvailable`.
    #   @return [String]
    #
    # @!attribute [rw] stand_by_availability_zone_count
    #   The number of standby Availability Zones configured for the domain.
    #   If the service is unable to fetch this information, it will return
    #   `NotAvailable`.
    #   @return [String]
    #
    # @!attribute [rw] data_node_count
    #   The number of data nodes configured for the domain. If the service
    #   is unable to fetch this information, it will return `NotAvailable`.
    #   @return [String]
    #
    # @!attribute [rw] dedicated_master
    #   A boolean that indicates if dedicated master nodes are activated for
    #   the domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] master_eligible_node_count
    #   The number of nodes that can be elected as a master node. If
    #   dedicated master nodes is turned on, this value is the number of
    #   dedicated master nodes configured for the domain. If the service is
    #   unable to fetch this information, it will return `NotAvailable`.
    #   @return [String]
    #
    # @!attribute [rw] warm_node_count
    #   The number of warm nodes configured for the domain.
    #   @return [String]
    #
    # @!attribute [rw] master_node
    #   Indicates whether the domain has an elected master node.
    #
    #   * **Available** - The domain has an elected master node.
    #
    #   * **UnAvailable** - The master node hasn't yet been elected, and a
    #     quorum to elect a new master node hasn't been reached.
    #   @return [String]
    #
    # @!attribute [rw] cluster_health
    #   The current health status of your cluster.
    #
    #   * `Red` - At least one primary shard is not allocated to any node.
    #
    #   * `Yellow` - All primary shards are allocated to nodes, but some
    #     replicas aren’t.
    #
    #   * `Green` - All primary shards and their replicas are allocated to
    #     nodes.
    #
    #   * `NotAvailable` - Unable to retrieve cluster health.
    #   @return [String]
    #
    # @!attribute [rw] total_shards
    #   The total number of primary and replica shards for the domain.
    #   @return [String]
    #
    # @!attribute [rw] total_un_assigned_shards
    #   The total number of primary and replica shards not allocated to any
    #   of the nodes for the cluster.
    #   @return [String]
    #
    # @!attribute [rw] environment_information
    #   A list of `EnvironmentInfo` for the domain.
    #   @return [Array<Types::EnvironmentInfo>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainHealthResponse AWS API Documentation
    #
    class DescribeDomainHealthResponse < Struct.new(
      :domain_state,
      :availability_zone_count,
      :active_availability_zone_count,
      :stand_by_availability_zone_count,
      :data_node_count,
      :dedicated_master,
      :master_eligible_node_count,
      :warm_node_count,
      :master_node,
      :cluster_health,
      :total_shards,
      :total_un_assigned_shards,
      :environment_information)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeDomainNodes` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainNodesRequest AWS API Documentation
    #
    class DescribeDomainNodesRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `DescribeDomainNodes` request. Contains information
    # about the nodes on the requested domain.
    #
    # @!attribute [rw] domain_nodes_status_list
    #   Contains nodes information list `DomainNodesStatusList` with details
    #   about the all nodes on the requested domain.
    #   @return [Array<Types::DomainNodesStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainNodesResponse AWS API Documentation
    #
    class DescribeDomainNodesResponse < Struct.new(
      :domain_nodes_status_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainReplicationRequest AWS API Documentation
    #
    class DescribeDomainReplicationRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain described.
    #   @return [String]
    #
    # @!attribute [rw] role
    #   The domain's role in the arrangement, either `PRIMARY` or
    #   `SECONDARY`. Absent when the domain is not replicating.
    #   @return [String]
    #
    # @!attribute [rw] peers
    #   The domains that this domain replicates with. Each entry carries the
    #   state of that one relationship. Empty when the domain is not
    #   replicating.
    #   @return [Array<Types::ReplicationPeer>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainReplicationResponse AWS API Documentation
    #
    class DescribeDomainReplicationResponse < Struct.new(
      :domain_arn,
      :role,
      :peers)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeDomain` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that you want information about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainRequest AWS API Documentation
    #
    class DescribeDomainRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the status of the domain specified in the request.
    #
    # @!attribute [rw] domain_status
    #   List that contains the status of each specified OpenSearch Service
    #   domain.
    #   @return [Types::DomainStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainResponse AWS API Documentation
    #
    class DescribeDomainResponse < Struct.new(
      :domain_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeDomains` operation.
    #
    # @!attribute [rw] domain_names
    #   Array of OpenSearch Service domain names that you want information
    #   about. You must specify at least one domain name.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainsRequest AWS API Documentation
    #
    class DescribeDomainsRequest < Struct.new(
      :domain_names)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the status of the specified domains or all domains owned by
    # the account.
    #
    # @!attribute [rw] domain_status_list
    #   The status of the requested domains.
    #   @return [Array<Types::DomainStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDomainsResponse AWS API Documentation
    #
    class DescribeDomainsResponse < Struct.new(
      :domain_status_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] dry_run_id
    #   The unique identifier of the dry run.
    #   @return [String]
    #
    # @!attribute [rw] load_dry_run_config
    #   Whether to include the configuration of the dry run in the response.
    #   The configuration specifies the updates that you're planning to
    #   make on the domain.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDryRunProgressRequest AWS API Documentation
    #
    class DescribeDryRunProgressRequest < Struct.new(
      :domain_name,
      :dry_run_id,
      :load_dry_run_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] dry_run_progress_status
    #   The current status of the dry run, including any validation errors.
    #   @return [Types::DryRunProgressStatus]
    #
    # @!attribute [rw] dry_run_config
    #   Details about the changes you're planning to make on the domain.
    #   @return [Types::DomainStatus]
    #
    # @!attribute [rw] dry_run_results
    #   The results of the dry run.
    #   @return [Types::DryRunResults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeDryRunProgressResponse AWS API Documentation
    #
    class DescribeDryRunProgressResponse < Struct.new(
      :dry_run_progress_status,
      :dry_run_config,
      :dry_run_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeInboundConnections`
    # operation.
    #
    # @!attribute [rw] filters
    #   A list of filters used to match properties for inbound cross-cluster
    #   connections.
    #   @return [Array<Types::Filter>]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `DescribeInboundConnections` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `DescribeInboundConnections` operations, which returns results in
    #   the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeInboundConnectionsRequest AWS API Documentation
    #
    class DescribeInboundConnectionsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a list of connections matching the filter criteria.
    #
    # @!attribute [rw] connections
    #   List of inbound connections.
    #   @return [Array<Types::InboundConnection>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeInboundConnectionsResponse AWS API Documentation
    #
    class DescribeInboundConnectionsResponse < Struct.new(
      :connections,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeInsightDetails`
    # operation.
    #
    # @!attribute [rw] entity
    #   The entity for which to retrieve insight details. Specifies the type
    #   and value of the entity, such as a domain name or Amazon Web
    #   Services account ID.
    #   @return [Types::InsightEntity]
    #
    # @!attribute [rw] insight_id
    #   The unique identifier of the insight to describe.
    #   @return [String]
    #
    # @!attribute [rw] show_html_content
    #   Specifies whether to show response with HTML content in response or
    #   not.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeInsightDetailsRequest AWS API Documentation
    #
    class DescribeInsightDetailsRequest < Struct.new(
      :entity,
      :insight_id,
      :show_html_content)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `DescribeInsightDetails` request. Contains the
    # detailed fields associated with the specified insight.
    #
    # @!attribute [rw] fields
    #   The list of fields that contain detailed information about the
    #   insight.
    #   @return [Array<Types::InsightField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeInsightDetailsResponse AWS API Documentation
    #
    class DescribeInsightDetailsResponse < Struct.new(
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeInstanceTypeLimits`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain. Only specify if you need the limits for an
    #   existing domain.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The OpenSearch Service instance type for which you need limit
    #   information.
    #   @return [String]
    #
    # @!attribute [rw] engine_version
    #   Version of OpenSearch or Elasticsearch, in the format
    #   Elasticsearch\_X.Y or OpenSearch\_X.Y. Defaults to the latest
    #   version of OpenSearch.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeInstanceTypeLimitsRequest AWS API Documentation
    #
    class DescribeInstanceTypeLimitsRequest < Struct.new(
      :domain_name,
      :instance_type,
      :engine_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters received from the
    # `DescribeInstanceTypeLimits` operation.
    #
    # @!attribute [rw] limits_by_role
    #   Map that contains all applicable instance type limits.`data` refers
    #   to data nodes.`master` refers to dedicated master nodes.
    #   @return [Hash<String,Types::Limits>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeInstanceTypeLimitsResponse AWS API Documentation
    #
    class DescribeInstanceTypeLimitsResponse < Struct.new(
      :limits_by_role)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `DescribeOutboundConnections`
    # operation.
    #
    # @!attribute [rw] filters
    #   List of filter names and values that you can use for requests.
    #   @return [Array<Types::Filter>]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `DescribeOutboundConnections` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `DescribeOutboundConnections` operations, which returns results in
    #   the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeOutboundConnectionsRequest AWS API Documentation
    #
    class DescribeOutboundConnectionsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a list of connections matching the filter criteria.
    #
    # @!attribute [rw] connections
    #   List of outbound connections that match the filter criteria.
    #   @return [Array<Types::OutboundConnection>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeOutboundConnectionsResponse AWS API Documentation
    #
    class DescribeOutboundConnectionsResponse < Struct.new(
      :connections,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter to apply to the `DescribePackage` response.
    #
    # @!attribute [rw] name
    #   Any field from `PackageDetails`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   A non-empty list of values for the specified filter field.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribePackagesFilter AWS API Documentation
    #
    class DescribePackagesFilter < Struct.new(
      :name,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `DescribePackage`
    # operation.
    #
    # @!attribute [rw] filters
    #   Only returns packages that match the `DescribePackagesFilterList`
    #   values.
    #   @return [Array<Types::DescribePackagesFilter>]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `DescribePackageFilters` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `DescribePackageFilters` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribePackagesRequest AWS API Documentation
    #
    class DescribePackagesRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `DescribePackages`
    # operation.
    #
    # @!attribute [rw] package_details_list
    #   Basic information about a package.
    #   @return [Array<Types::PackageDetails>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribePackagesResponse AWS API Documentation
    #
    class DescribePackagesResponse < Struct.new(
      :package_details_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to a
    # `DescribeReservedInstanceOfferings` operation.
    #
    # @!attribute [rw] reserved_instance_offering_id
    #   The Reserved Instance identifier filter value. Use this parameter to
    #   show only the available instance types that match the specified
    #   reservation identifier.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `DescribeReservedInstanceOfferings` operation
    #   returns a `nextToken`, you can include the returned `nextToken` in
    #   subsequent `DescribeReservedInstanceOfferings` operations, which
    #   returns results in the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeReservedInstanceOfferingsRequest AWS API Documentation
    #
    class DescribeReservedInstanceOfferingsRequest < Struct.new(
      :reserved_instance_offering_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for results of a `DescribeReservedInstanceOfferings`
    # request.
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] reserved_instance_offerings
    #   List of Reserved Instance offerings.
    #   @return [Array<Types::ReservedInstanceOffering>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeReservedInstanceOfferingsResponse AWS API Documentation
    #
    class DescribeReservedInstanceOfferingsResponse < Struct.new(
      :next_token,
      :reserved_instance_offerings)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the
    # `DescribeReservedInstances` operation.
    #
    # @!attribute [rw] reserved_instance_id
    #   The reserved instance identifier filter value. Use this parameter to
    #   show only the reservation that matches the specified reserved
    #   OpenSearch instance ID.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `DescribeReservedInstances` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `DescribeReservedInstances` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeReservedInstancesRequest AWS API Documentation
    #
    class DescribeReservedInstancesRequest < Struct.new(
      :reserved_instance_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for results from `DescribeReservedInstances`
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] reserved_instances
    #   List of Reserved Instances in the current Region.
    #   @return [Array<Types::ReservedInstance>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeReservedInstancesResponse AWS API Documentation
    #
    class DescribeReservedInstancesResponse < Struct.new(
      :next_token,
      :reserved_instances)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint_ids
    #   The unique identifiers of the endpoints to get information about.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeVpcEndpointsRequest AWS API Documentation
    #
    class DescribeVpcEndpointsRequest < Struct.new(
      :vpc_endpoint_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoints
    #   Information about each requested VPC endpoint.
    #   @return [Array<Types::VpcEndpoint>]
    #
    # @!attribute [rw] vpc_endpoint_errors
    #   Any errors associated with the request.
    #   @return [Array<Types::VpcEndpointError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DescribeVpcEndpointsResponse AWS API Documentation
    #
    class DescribeVpcEndpointsResponse < Struct.new(
      :vpc_endpoints,
      :vpc_endpoint_errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier or name of the OpenSearch application to
    #   detach the data source from.
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DetachDataSourceRequest AWS API Documentation
    #
    class DetachDataSourceRequest < Struct.new(
      :id,
      :data_source_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DetachDataSourceResponse AWS API Documentation
    #
    class DetachDataSourceResponse < Struct.new(
      :id,
      :arn,
      :data_source_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The items that differ within one metadata category.
    #
    # @!attribute [rw] source_only
    #   The names of items that exist only on the source domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] target_only
    #   The names of items that exist only on the target domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] diverged
    #   The items that exist on both domains but differ, with the diverging
    #   fields.
    #   @return [Array<Types::DivergentItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DiffItems AWS API Documentation
    #
    class DiffItems < Struct.new(
      :source_only,
      :target_only,
      :diverged)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration details for a data source that can be directly
    # queried.
    #
    # @!attribute [rw] data_source_name
    #   A unique, user-defined label to identify the data source within your
    #   OpenSearch Service environment.
    #   @return [String]
    #
    # @!attribute [rw] data_source_type
    #   The supported Amazon Web Services service that is used as the source
    #   for direct queries in OpenSearch Service.
    #   @return [Types::DirectQueryDataSourceType]
    #
    # @!attribute [rw] description
    #   A description that provides additional context and details about the
    #   data source.
    #   @return [String]
    #
    # @!attribute [rw] open_search_arns
    #   A list of Amazon Resource Names (ARNs) for the OpenSearch
    #   collections that are associated with the direct query data source.
    #   @return [Array<String>]
    #
    # @!attribute [rw] data_source_arn
    #   The unique, system-generated identifier that represents the data
    #   source.
    #   @return [String]
    #
    # @!attribute [rw] tag_list
    #   A list of tags attached to a direct query data source.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DirectQueryDataSource AWS API Documentation
    #
    class DirectQueryDataSource < Struct.new(
      :data_source_name,
      :data_source_type,
      :description,
      :open_search_arns,
      :data_source_arn,
      :tag_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # The type of data source that is used for direct queries. This is a
    # supported Amazon Web Services service, such as CloudWatch Logs or
    # Security Lake.
    #
    # @note DirectQueryDataSourceType is a union - when making an API calls you must set exactly one of the members.
    #
    # @note DirectQueryDataSourceType is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of DirectQueryDataSourceType corresponding to the set member.
    #
    # @!attribute [rw] cloud_watch_log
    #   Specifies CloudWatch Logs as a type of data source for direct
    #   queries.
    #   @return [Types::CloudWatchDirectQueryDataSource]
    #
    # @!attribute [rw] security_lake
    #   Specifies Security Lake as a type of data source for direct queries.
    #   @return [Types::SecurityLakeDirectQueryDataSource]
    #
    # @!attribute [rw] prometheus
    #   Specifies Prometheus as a type of data source for direct queries.
    #   @return [Types::PrometheusDirectQueryDataSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DirectQueryDataSourceType AWS API Documentation
    #
    class DirectQueryDataSourceType < Struct.new(
      :cloud_watch_log,
      :security_lake,
      :prometheus,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CloudWatchLog < DirectQueryDataSourceType; end
      class SecurityLake < DirectQueryDataSourceType; end
      class Prometheus < DirectQueryDataSourceType; end
      class Unknown < DirectQueryDataSourceType; end
    end

    # An error occured because the client wanted to access an unsupported
    # operation.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DisabledOperationException AWS API Documentation
    #
    class DisabledOperationException < Aws::EmptyStructure; end

    # Container for the request parameters to the `DissociatePackage`
    # operation.
    #
    # @!attribute [rw] package_id
    #   Internal ID of the package to dissociate from the domain. Use
    #   `ListPackagesForDomain` to find this value.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the domain to dissociate the package from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DissociatePackageRequest AWS API Documentation
    #
    class DissociatePackageRequest < Struct.new(
      :package_id,
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by an `DissociatePackage`
    # operation.
    #
    # @!attribute [rw] domain_package_details
    #   Information about a package that has been dissociated from the
    #   domain.
    #   @return [Types::DomainPackageDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DissociatePackageResponse AWS API Documentation
    #
    class DissociatePackageResponse < Struct.new(
      :domain_package_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] package_list
    #   A list of package IDs to be dissociated from a domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DissociatePackagesRequest AWS API Documentation
    #
    class DissociatePackagesRequest < Struct.new(
      :package_list,
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_package_details_list
    #   A list of package details for the packages that were dissociated
    #   from the domain.
    #   @return [Array<Types::DomainPackageDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DissociatePackagesResponse AWS API Documentation
    #
    class DissociatePackagesResponse < Struct.new(
      :domain_package_details_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single field that differs between the source and target copies of an
    # item.
    #
    # @!attribute [rw] path
    #   The location of the field within the item.
    #   @return [String]
    #
    # @!attribute [rw] source_value
    #   The field's value on the source domain.
    #   @return [String]
    #
    # @!attribute [rw] target_value
    #   The field's value on the target domain.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   How the comparison treats this field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DivergentField AWS API Documentation
    #
    class DivergentField < Struct.new(
      :path,
      :source_value,
      :target_value,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # An item that exists on both domains but whose contents differ.
    #
    # @!attribute [rw] name
    #   The name of the item.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   The fields of the item that differ.
    #   @return [Array<Types::DivergentField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DivergentItem AWS API Documentation
    #
    class DivergentItem < Struct.new(
      :name,
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the configuration of an OpenSearch Service domain.
    #
    # @!attribute [rw] engine_version
    #   The OpenSearch or Elasticsearch version that the domain is running.
    #   @return [Types::VersionStatus]
    #
    # @!attribute [rw] cluster_config
    #   Container for the cluster configuration of a the domain.
    #   @return [Types::ClusterConfigStatus]
    #
    # @!attribute [rw] ebs_options
    #   Container for EBS options configured for the domain.
    #   @return [Types::EBSOptionsStatus]
    #
    # @!attribute [rw] access_policies
    #   Specifies the access policies for the domain.
    #   @return [Types::AccessPoliciesStatus]
    #
    # @!attribute [rw] ip_address_type
    #   Choose either dual stack or IPv4 as your IP address type. Dual stack
    #   allows you to share domain resources across IPv4 and IPv6 address
    #   types, and is the recommended option. If you set your IP address
    #   type to dual stack, you can't change your address type later.
    #   @return [Types::IPAddressTypeStatus]
    #
    # @!attribute [rw] snapshot_options
    #   DEPRECATED. Container for parameters required to configure automated
    #   snapshots of domain indexes.
    #   @return [Types::SnapshotOptionsStatus]
    #
    # @!attribute [rw] vpc_options
    #   The current VPC options for the domain and the status of any updates
    #   to their configuration.
    #   @return [Types::VPCDerivedInfoStatus]
    #
    # @!attribute [rw] cognito_options
    #   Container for Amazon Cognito options for the domain.
    #   @return [Types::CognitoOptionsStatus]
    #
    # @!attribute [rw] encryption_at_rest_options
    #   Key-value pairs to enable encryption at rest.
    #   @return [Types::EncryptionAtRestOptionsStatus]
    #
    # @!attribute [rw] node_to_node_encryption_options
    #   Whether node-to-node encryption is enabled or disabled.
    #   @return [Types::NodeToNodeEncryptionOptionsStatus]
    #
    # @!attribute [rw] advanced_options
    #   Key-value pairs to specify advanced configuration options. For more
    #   information, see [Advanced options][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options
    #   @return [Types::AdvancedOptionsStatus]
    #
    # @!attribute [rw] log_publishing_options
    #   Key-value pairs to configure log publishing.
    #   @return [Types::LogPublishingOptionsStatus]
    #
    # @!attribute [rw] catalog_options
    #   The catalog options configured for the domain and their current
    #   status.
    #   @return [Types::CatalogOptionsStatus]
    #
    # @!attribute [rw] domain_endpoint_options
    #   Additional options for the domain endpoint, such as whether to
    #   require HTTPS for all traffic.
    #   @return [Types::DomainEndpointOptionsStatus]
    #
    # @!attribute [rw] advanced_security_options
    #   Container for fine-grained access control settings for the domain.
    #   @return [Types::AdvancedSecurityOptionsStatus]
    #
    # @!attribute [rw] identity_center_options
    #   Configuration options for enabling and managing IAM Identity Center
    #   integration within a domain.
    #   @return [Types::IdentityCenterOptionsStatus]
    #
    # @!attribute [rw] auto_tune_options
    #   Container for Auto-Tune settings for the domain.
    #   @return [Types::AutoTuneOptionsStatus]
    #
    # @!attribute [rw] change_progress_details
    #   Container for information about the progress of an existing
    #   configuration change.
    #   @return [Types::ChangeProgressDetails]
    #
    # @!attribute [rw] off_peak_window_options
    #   Container for off-peak window options for the domain.
    #   @return [Types::OffPeakWindowOptionsStatus]
    #
    # @!attribute [rw] software_update_options
    #   Software update options for the domain.
    #   @return [Types::SoftwareUpdateOptionsStatus]
    #
    # @!attribute [rw] modifying_properties
    #   Information about the domain properties that are currently being
    #   modified.
    #   @return [Array<Types::ModifyingProperties>]
    #
    # @!attribute [rw] aiml_options
    #   Container for parameters required to enable all machine learning
    #   features.
    #   @return [Types::AIMLOptionsStatus]
    #
    # @!attribute [rw] deployment_strategy_options
    #   Specifies `DeploymentStrategyOptions` for the domain.
    #   @return [Types::DeploymentStrategyOptionsStatus]
    #
    # @!attribute [rw] automated_snapshot_pause_options
    #   Specifies `AutomatedSnapshotPauseOptions` for the domain.
    #   @return [Types::AutomatedSnapshotPauseOptionsStatus]
    #
    # @!attribute [rw] use_case
    #   The use case configured for the domain.
    #   @return [Types::UseCaseStatus]
    #
    # @!attribute [rw] engine_mode
    #   The engine mode configured for the domain.
    #   @return [Types::EngineModeStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainConfig AWS API Documentation
    #
    class DomainConfig < Struct.new(
      :engine_version,
      :cluster_config,
      :ebs_options,
      :access_policies,
      :ip_address_type,
      :snapshot_options,
      :vpc_options,
      :cognito_options,
      :encryption_at_rest_options,
      :node_to_node_encryption_options,
      :advanced_options,
      :log_publishing_options,
      :catalog_options,
      :domain_endpoint_options,
      :advanced_security_options,
      :identity_center_options,
      :auto_tune_options,
      :change_progress_details,
      :off_peak_window_options,
      :software_update_options,
      :modifying_properties,
      :aiml_options,
      :deployment_strategy_options,
      :automated_snapshot_pause_options,
      :use_case,
      :engine_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options to configure a custom endpoint for an OpenSearch Service
    # domain.
    #
    # @!attribute [rw] enforce_https
    #   True to require that all traffic to the domain arrive over HTTPS.
    #   @return [Boolean]
    #
    # @!attribute [rw] tls_security_policy
    #   Specify the TLS security policy to apply to the HTTPS endpoint of
    #   the domain. The policy can be one of the following values:
    #
    #   * **Policy-Min-TLS-1-0-2019-07:** TLS security policy that supports
    #     TLS version 1.0 to TLS version 1.2
    #
    #   * **Policy-Min-TLS-1-2-2019-07:** TLS security policy that supports
    #     only TLS version 1.2
    #
    #   * **Policy-Min-TLS-1-2-PFS-2023-10:** TLS security policy that
    #     supports TLS version 1.2 to TLS version 1.3 with perfect forward
    #     secrecy cipher suites
    #
    #   * **Policy-Min-TLS-1-2-RFC9151-FIPS-2024-08:** TLS security policy
    #     that supports TLS version 1.3 with FIPS
    #
    #   * **Policy-Min-TLS-1-2-FIPS-PQ-2026-10:** TLS security policy that
    #     supports TLS version 1.2 to TLS version 1.3 with FIPS and
    #     post-quantum cipher suites
    #   @return [String]
    #
    # @!attribute [rw] custom_endpoint_enabled
    #   Whether to enable a custom endpoint for the domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] custom_endpoint
    #   The fully qualified URL for the custom endpoint.
    #   @return [String]
    #
    # @!attribute [rw] custom_endpoint_certificate_arn
    #   The ARN for your security certificate, managed in Amazon Web
    #   Services Certificate Manager (ACM).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainEndpointOptions AWS API Documentation
    #
    class DomainEndpointOptions < Struct.new(
      :enforce_https,
      :tls_security_policy,
      :custom_endpoint_enabled,
      :custom_endpoint,
      :custom_endpoint_certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configured endpoint options for a domain and their current status.
    #
    # @!attribute [rw] options
    #   Options to configure the endpoint for a domain.
    #   @return [Types::DomainEndpointOptions]
    #
    # @!attribute [rw] status
    #   The status of the endpoint options for a domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainEndpointOptionsStatus AWS API Documentation
    #
    class DomainEndpointOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an OpenSearch Service domain.
    #
    # @!attribute [rw] domain_name
    #   Name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] engine_type
    #   The type of search engine that the domain is running.`OpenSearch`
    #   for an OpenSearch engine, or `Elasticsearch` for a legacy
    #   Elasticsearch OSS engine.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainInfo AWS API Documentation
    #
    class DomainInfo < Struct.new(
      :domain_name,
      :engine_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for information about an OpenSearch Service domain.
    #
    # @!attribute [rw] aws_domain_information
    #   Information about an Amazon OpenSearch Service domain.
    #   @return [Types::AWSDomainInformation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainInformationContainer AWS API Documentation
    #
    class DomainInformationContainer < Struct.new(
      :aws_domain_information)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the domain maintenance details.
    #
    # @!attribute [rw] maintenance_id
    #   The ID of the requested action.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The name of the action.
    #   @return [String]
    #
    # @!attribute [rw] node_id
    #   The ID of the data node.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the action.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status message for the action.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the action was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the action was updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainMaintenanceDetails AWS API Documentation
    #
    class DomainMaintenanceDetails < Struct.new(
      :maintenance_id,
      :domain_name,
      :action,
      :node_id,
      :status,
      :status_message,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for information about nodes on the domain.
    #
    # @!attribute [rw] node_id
    #   The ID of the node.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   Indicates whether the nodes is a data, master, or UltraWarm node.
    #   @return [String]
    #
    # @!attribute [rw] availability_zone
    #   The Availability Zone of the node.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type information of the node.
    #   @return [String]
    #
    # @!attribute [rw] node_status
    #   Indicates if the node is active or in standby.
    #   @return [String]
    #
    # @!attribute [rw] storage_type
    #   Indicates if the node has EBS or instance storage.
    #   @return [String]
    #
    # @!attribute [rw] storage_volume_type
    #   If the nodes has EBS storage, indicates if the volume type is gp2 or
    #   gp3. Only applicable for data nodes.
    #   @return [String]
    #
    # @!attribute [rw] storage_size
    #   The storage size of the node, in GiB.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainNodesStatus AWS API Documentation
    #
    class DomainNodesStatus < Struct.new(
      :node_id,
      :node_type,
      :availability_zone,
      :instance_type,
      :node_status,
      :storage_type,
      :storage_volume_type,
      :storage_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a package that is associated with a domain. For more
    # information, see [Custom packages for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html
    #
    # @!attribute [rw] package_id
    #   Internal ID of the package.
    #   @return [String]
    #
    # @!attribute [rw] package_name
    #   User-specified name of the package.
    #   @return [String]
    #
    # @!attribute [rw] package_type
    #   The type of package.
    #   @return [String]
    #
    # @!attribute [rw] last_updated
    #   Timestamp of the most recent update to the package association
    #   status.
    #   @return [Time]
    #
    # @!attribute [rw] domain_name
    #   Name of the domain that the package is associated with.
    #   @return [String]
    #
    # @!attribute [rw] domain_package_status
    #   State of the association.
    #   @return [String]
    #
    # @!attribute [rw] package_version
    #   The current version of the package.
    #   @return [String]
    #
    # @!attribute [rw] prerequisite_package_id_list
    #   A list of package IDs that must be associated with the domain before
    #   or with the package can be associated.
    #   @return [Array<String>]
    #
    # @!attribute [rw] reference_path
    #   The relative path of the package on the OpenSearch Service cluster
    #   nodes. This is `synonym_path` when the package is for synonym files.
    #   @return [String]
    #
    # @!attribute [rw] error_details
    #   Additional information if the package is in an error state. Null
    #   otherwise.
    #   @return [Types::ErrorDetails]
    #
    # @!attribute [rw] association_configuration
    #   The configuration for associating a package with an Amazon
    #   OpenSearch Service domain.
    #   @return [Types::PackageAssociationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainPackageDetails AWS API Documentation
    #
    class DomainPackageDetails < Struct.new(
      :package_id,
      :package_name,
      :package_type,
      :last_updated,
      :domain_name,
      :domain_package_status,
      :package_version,
      :prerequisite_package_id_list,
      :reference_path,
      :error_details,
      :association_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current status of an OpenSearch Service domain.
    #
    # @!attribute [rw] domain_id
    #   Unique identifier for the domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the domain. Domain names are unique across all domains owned
    #   by the same account within an Amazon Web Services Region.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. For more information,
    #   see [IAM identifiers ][1] in the *Amazon Web Services Identity and
    #   Access Management User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html
    #   @return [String]
    #
    # @!attribute [rw] created
    #   Creation status of an OpenSearch Service domain. True if domain
    #   creation is complete. False if domain creation is still in progress.
    #   @return [Boolean]
    #
    # @!attribute [rw] deleted
    #   Deletion status of an OpenSearch Service domain. True if domain
    #   deletion is complete. False if domain deletion is still in progress.
    #   Once deletion is complete, the status of the domain is no longer
    #   returned.
    #   @return [Boolean]
    #
    # @!attribute [rw] endpoint
    #   Domain-specific endpoint used to submit index, search, and data
    #   upload requests to the domain.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_v2
    #   If `IPAddressType` to set to `dualstack`, a version 2 domain
    #   endpoint is provisioned. This endpoint functions like a normal
    #   endpoint, except that it works with both IPv4 and IPv6 IP addresses.
    #   Normal endpoints work only with IPv4 IP addresses.
    #   @return [String]
    #
    # @!attribute [rw] endpoints
    #   The key-value pair that exists if the OpenSearch Service domain uses
    #   VPC endpoints. For example:
    #
    #   * **IPv4 IP addresses** -
    #     `'vpc','vpc-endpoint-h2dsd34efgyghrtguk5gt6j2foh4.us-east-1.es.amazonaws.com'`
    #
    #   * **Dual stack IP addresses** -
    #     `'vpcv2':'vpc-endpoint-h2dsd34efgyghrtguk5gt6j2foh4.aos.us-east-1.on.aws'`
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] domain_endpoint_v2_hosted_zone_id
    #   The dual stack hosted zone ID for the domain.
    #   @return [String]
    #
    # @!attribute [rw] processing
    #   The status of the domain configuration. True if OpenSearch Service
    #   is processing configuration changes. False if the configuration is
    #   active.
    #   @return [Boolean]
    #
    # @!attribute [rw] upgrade_processing
    #   The status of a domain version upgrade to a new version of
    #   OpenSearch or Elasticsearch. True if OpenSearch Service is in the
    #   process of a version upgrade. False if the configuration is active.
    #   @return [Boolean]
    #
    # @!attribute [rw] engine_version
    #   Version of OpenSearch or Elasticsearch that the domain is running,
    #   in the format `Elasticsearch_X.Y` or `OpenSearch_X.Y`.
    #   @return [String]
    #
    # @!attribute [rw] cluster_config
    #   Container for the cluster configuration of the domain.
    #   @return [Types::ClusterConfig]
    #
    # @!attribute [rw] ebs_options
    #   Container for EBS-based storage settings for the domain.
    #   @return [Types::EBSOptions]
    #
    # @!attribute [rw] access_policies
    #   Identity and Access Management (IAM) policy document specifying the
    #   access policies for the domain.
    #   @return [String]
    #
    # @!attribute [rw] ip_address_type
    #   The type of IP addresses supported by the endpoint for the domain.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_options
    #   DEPRECATED. Container for parameters required to configure automated
    #   snapshots of domain indexes.
    #   @return [Types::SnapshotOptions]
    #
    # @!attribute [rw] vpc_options
    #   The VPC configuration for the domain.
    #   @return [Types::VPCDerivedInfo]
    #
    # @!attribute [rw] cognito_options
    #   Key-value pairs to configure Amazon Cognito authentication for
    #   OpenSearch Dashboards.
    #   @return [Types::CognitoOptions]
    #
    # @!attribute [rw] encryption_at_rest_options
    #   Encryption at rest settings for the domain.
    #   @return [Types::EncryptionAtRestOptions]
    #
    # @!attribute [rw] node_to_node_encryption_options
    #   Whether node-to-node encryption is enabled or disabled.
    #   @return [Types::NodeToNodeEncryptionOptions]
    #
    # @!attribute [rw] advanced_options
    #   Key-value pairs that specify advanced configuration options.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] log_publishing_options
    #   Log publishing options for the domain.
    #   @return [Hash<String,Types::LogPublishingOption>]
    #
    # @!attribute [rw] catalog_options
    #   The catalog options for the domain.
    #   @return [Types::CatalogOptions]
    #
    # @!attribute [rw] service_software_options
    #   The current status of the domain's service software.
    #   @return [Types::ServiceSoftwareOptions]
    #
    # @!attribute [rw] domain_endpoint_options
    #   Additional options for the domain endpoint, such as whether to
    #   require HTTPS for all traffic.
    #   @return [Types::DomainEndpointOptions]
    #
    # @!attribute [rw] advanced_security_options
    #   Settings for fine-grained access control.
    #   @return [Types::AdvancedSecurityOptions]
    #
    # @!attribute [rw] identity_center_options
    #   Configuration options for controlling IAM Identity Center
    #   integration within a domain.
    #   @return [Types::IdentityCenterOptions]
    #
    # @!attribute [rw] auto_tune_options
    #   Auto-Tune settings for the domain.
    #   @return [Types::AutoTuneOptionsOutput]
    #
    # @!attribute [rw] change_progress_details
    #   Information about a configuration change happening on the domain.
    #   @return [Types::ChangeProgressDetails]
    #
    # @!attribute [rw] off_peak_window_options
    #   Options that specify a custom 10-hour window during which OpenSearch
    #   Service can perform configuration changes on the domain.
    #   @return [Types::OffPeakWindowOptions]
    #
    # @!attribute [rw] software_update_options
    #   Service software update options for the domain.
    #   @return [Types::SoftwareUpdateOptions]
    #
    # @!attribute [rw] domain_processing_status
    #   The status of any changes that are currently in progress for the
    #   domain.
    #   @return [String]
    #
    # @!attribute [rw] modifying_properties
    #   Information about the domain properties that are currently being
    #   modified.
    #   @return [Array<Types::ModifyingProperties>]
    #
    # @!attribute [rw] aiml_options
    #   Container for parameters required to enable all machine learning
    #   features.
    #   @return [Types::AIMLOptionsOutput]
    #
    # @!attribute [rw] deployment_strategy_options
    #   The current status of the domain's deployment strategy options.
    #   @return [Types::DeploymentStrategyOptions]
    #
    # @!attribute [rw] automated_snapshot_pause_options
    #   The current status of the domain's automated snapshot pause
    #   options.
    #   @return [Types::AutomatedSnapshotPauseOptions]
    #
    # @!attribute [rw] use_case
    #   The primary use case for the domain.
    #   @return [String]
    #
    # @!attribute [rw] engine_mode
    #   The engine mode for the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DomainStatus AWS API Documentation
    #
    class DomainStatus < Struct.new(
      :domain_id,
      :domain_name,
      :arn,
      :created,
      :deleted,
      :endpoint,
      :endpoint_v2,
      :endpoints,
      :domain_endpoint_v2_hosted_zone_id,
      :processing,
      :upgrade_processing,
      :engine_version,
      :cluster_config,
      :ebs_options,
      :access_policies,
      :ip_address_type,
      :snapshot_options,
      :vpc_options,
      :cognito_options,
      :encryption_at_rest_options,
      :node_to_node_encryption_options,
      :advanced_options,
      :log_publishing_options,
      :catalog_options,
      :service_software_options,
      :domain_endpoint_options,
      :advanced_security_options,
      :identity_center_options,
      :auto_tune_options,
      :change_progress_details,
      :off_peak_window_options,
      :software_update_options,
      :domain_processing_status,
      :modifying_properties,
      :aiml_options,
      :deployment_strategy_options,
      :automated_snapshot_pause_options,
      :use_case,
      :engine_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the progress of a pre-upgrade dry run analysis.
    #
    # @!attribute [rw] dry_run_id
    #   The unique identifier of the dry run.
    #   @return [String]
    #
    # @!attribute [rw] dry_run_status
    #   The current status of the dry run.
    #   @return [String]
    #
    # @!attribute [rw] creation_date
    #   The timestamp when the dry run was initiated.
    #   @return [String]
    #
    # @!attribute [rw] update_date
    #   The timestamp when the dry run was last updated.
    #   @return [String]
    #
    # @!attribute [rw] validation_failures
    #   The validation failures that occurred as a result of the dry run.
    #   @return [Array<Types::ValidationFailure>]
    #
    # @!attribute [rw] accepted_warnings
    #   The list of advisory warning codes that were accepted for the
    #   configuration change.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DryRunProgressStatus AWS API Documentation
    #
    class DryRunProgressStatus < Struct.new(
      :dry_run_id,
      :dry_run_status,
      :creation_date,
      :update_date,
      :validation_failures,
      :accepted_warnings)
      SENSITIVE = []
      include Aws::Structure
    end

    # Results of a dry run performed in an update domain request.
    #
    # @!attribute [rw] deployment_type
    #   Specifies the way in which OpenSearch Service will apply an update.
    #   Possible values are:
    #
    #   * **Blue/Green** - The update requires a blue/green deployment.
    #
    #   * **DynamicUpdate** - No blue/green deployment required
    #
    #   * **Undetermined** - The domain is in the middle of an update and
    #     can't predict the deployment type. Try again after the update is
    #     complete.
    #
    #   * **None** - The request doesn't include any configuration changes.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message corresponding to the deployment type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/DryRunResults AWS API Documentation
    #
    class DryRunResults < Struct.new(
      :deployment_type,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The duration of a maintenance schedule. For more information, see
    # [Auto-Tune for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] value
    #   Integer to specify the value of a maintenance schedule duration.
    #   @return [Integer]
    #
    # @!attribute [rw] unit
    #   The unit of measurement for the duration of a maintenance schedule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/Duration AWS API Documentation
    #
    class Duration < Struct.new(
      :value,
      :unit)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters required to enable EBS-based storage for
    # an OpenSearch Service domain.
    #
    # @!attribute [rw] ebs_enabled
    #   Indicates whether EBS volumes are attached to data nodes in an
    #   OpenSearch Service domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] volume_type
    #   Specifies the type of EBS volumes attached to data nodes.
    #   @return [String]
    #
    # @!attribute [rw] volume_size
    #   Specifies the size (in GiB) of EBS volumes attached to data nodes.
    #   @return [Integer]
    #
    # @!attribute [rw] iops
    #   Specifies the baseline input/output (I/O) performance of EBS volumes
    #   attached to data nodes. Applicable only for the `gp3` and
    #   provisioned IOPS EBS volume types.
    #   @return [Integer]
    #
    # @!attribute [rw] throughput
    #   Specifies the throughput (in MiB/s) of the EBS volumes attached to
    #   data nodes. Applicable only for the `gp3` volume type.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/EBSOptions AWS API Documentation
    #
    class EBSOptions < Struct.new(
      :ebs_enabled,
      :volume_type,
      :volume_size,
      :iops,
      :throughput)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of the EBS options for the specified OpenSearch Service
    # domain.
    #
    # @!attribute [rw] options
    #   The configured EBS options for the specified domain.
    #   @return [Types::EBSOptions]
    #
    # @!attribute [rw] status
    #   The status of the EBS options for the specified domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/EBSOptionsStatus AWS API Documentation
    #
    class EBSOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies whether the domain should encrypt data at rest, and if so,
    # the Key Management Service (KMS) key to use. Can only be used when
    # creating a new domain or enabling encryption at rest for the first
    # time on an existing domain. You can't modify this parameter after
    # it's already been specified.
    #
    # @!attribute [rw] enabled
    #   True to enable encryption at rest.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_key_id
    #   The KMS key ID. Takes the form
    #   `1a2a3a4-1a2a-3a4a-5a6a-1a2a3a4a5a6a`.
    #   @return [String]
    #
    # @!attribute [rw] encryption_mode
    #   The type of encryption at rest applied to the domain's data. Valid
    #   values are `DISK` and `NATIVE`. `DISK` is the default and uses
    #   volume-level encryption. `NATIVE` uses engine-native, index-level
    #   encryption and requires encryption at rest to be enabled and
    #   OpenSearch version 3.3 or later. After the mode is set to `NATIVE`,
    #   it can't be changed back to `DISK`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/EncryptionAtRestOptions AWS API Documentation
    #
    class EncryptionAtRestOptions < Struct.new(
      :enabled,
      :kms_key_id,
      :encryption_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Status of the encryption at rest options for the specified OpenSearch
    # Service domain.
    #
    # @!attribute [rw] options
    #   Encryption at rest options for the specified domain.
    #   @return [Types::EncryptionAtRestOptions]
    #
    # @!attribute [rw] status
    #   The status of the encryption at rest options for the specified
    #   domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/EncryptionAtRestOptionsStatus AWS API Documentation
    #
    class EncryptionAtRestOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of the engine mode for the domain.
    #
    # @!attribute [rw] options
    #   The engine mode configured for the domain.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the engine mode for the domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/EngineModeStatus AWS API Documentation
    #
    class EngineModeStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the active domain environment.
    #
    # @!attribute [rw] availability_zone_information
    #   A list of `AvailabilityZoneInfo` for the domain.
    #   @return [Array<Types::AvailabilityZoneInfo>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/EnvironmentInfo AWS API Documentation
    #
    class EnvironmentInfo < Struct.new(
      :availability_zone_information)
      SENSITIVE = []
      include Aws::Structure
    end

    # Additional information if the package is in an error state. Null
    # otherwise.
    #
    # @!attribute [rw] error_type
    #   The type of error that occurred.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   A message describing the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ErrorDetails AWS API Documentation
    #
    class ErrorDetails < Struct.new(
      :error_type,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options to filter the scope of saved objects to export during a
    # migration.
    #
    # @!attribute [rw] types
    #   A list of saved object types to include in the migration. Valid
    #   values include `dashboard`, `visualization`, `index-pattern`,
    #   `search`, and `query`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] objects
    #   A list of specific saved objects to include in the migration,
    #   identified by type and ID.
    #   @return [Array<Types::SavedObjectIdentifier>]
    #
    # @!attribute [rw] include_references_deep
    #   Specifies whether to include all objects referenced by the exported
    #   objects, recursively.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ExportOptions AWS API Documentation
    #
    class ExportOptions < Struct.new(
      :types,
      :objects,
      :include_references_deep)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] peer_domain_arn
    #   The Amazon Resource Name (ARN) of the relationship's current
    #   primary. The request is rejected if this domain is no longer the
    #   peer of the domain you are calling.
    #   @return [String]
    #
    # @!attribute [rw] allow_data_loss
    #   Acknowledges that writes which had not yet replicated are lost. You
    #   must set this to `true`; the request is rejected otherwise.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/FailoverReplicationRequest AWS API Documentation
    #
    class FailoverReplicationRequest < Struct.new(
      :domain_name,
      :peer_domain_arn,
      :allow_data_loss)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain being promoted.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The state of the replication relationship. This is `FAILING_OVER`
    #   while the promotion is in progress.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/FailoverReplicationResponse AWS API Documentation
    #
    class FailoverReplicationResponse < Struct.new(
      :domain_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter used to limit results when describing inbound or outbound
    # cross-cluster connections. You can specify multiple values per filter.
    # A cross-cluster connection must match at least one of the specified
    # values for it to be returned from an operation.
    #
    # @!attribute [rw] name
    #   The name of the filter.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   One or more values for the filter.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/Filter AWS API Documentation
    #
    class Filter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier of the OpenSearch application to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetApplicationRequest AWS API Documentation
    #
    class GetApplicationRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] endpoint
    #   The endpoint URL of the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the OpenSearch application. Possible values:
    #   `CREATING`, `UPDATING`, `DELETING`, `FAILED`, `ACTIVE`, and
    #   `DELETED`.
    #   @return [String]
    #
    # @!attribute [rw] iam_identity_center_options
    #   The IAM Identity Center settings configured for the OpenSearch
    #   application.
    #   @return [Types::IamIdentityCenterOptions]
    #
    # @!attribute [rw] data_sources
    #   The data sources associated with the OpenSearch application.
    #   @return [Array<Types::DataSource>]
    #
    # @!attribute [rw] app_configs
    #   The configuration settings of the OpenSearch application.
    #   @return [Array<Types::AppConfig>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the OpenSearch application was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_at
    #   The timestamp of the last update to the OpenSearch application.
    #   @return [Time]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    #   application's data at rest.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetApplicationResponse AWS API Documentation
    #
    class GetApplicationResponse < Struct.new(
      :id,
      :arn,
      :name,
      :endpoint,
      :status,
      :iam_identity_center_options,
      :data_sources,
      :app_configs,
      :created_at,
      :last_updated_at,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `GetCapability` operation.
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch UI application.
    #   @return [String]
    #
    # @!attribute [rw] capability_name
    #   The name of the capability to retrieve information about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetCapabilityRequest AWS API Documentation
    #
    class GetCapabilityRequest < Struct.new(
      :application_id,
      :capability_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `GetCapability` request. Contains details about the
    # capability.
    #
    # @!attribute [rw] capability_name
    #   The name of the capability.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch UI application.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the capability. Possible values: `creating`,
    #   `create_failed`, `active`, `updating`, `update_failed`, `deleting`,
    #   `delete_failed`.
    #   @return [String]
    #
    # @!attribute [rw] capability_config
    #   The configuration settings for the capability, including
    #   capability-specific settings such as AI configuration.
    #   @return [Types::CapabilityExtendedResponseConfig]
    #
    # @!attribute [rw] failures
    #   A list of failures associated with the capability, if any. Each
    #   failure includes a reason and details about what went wrong.
    #   @return [Array<Types::CapabilityFailure>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetCapabilityResponse AWS API Documentation
    #
    class GetCapabilityResponse < Struct.new(
      :capability_name,
      :application_id,
      :status,
      :capability_config,
      :failures)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to `GetCompatibleVersions`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of an existing domain. Provide this parameter to limit the
    #   results to a single domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetCompatibleVersionsRequest AWS API Documentation
    #
    class GetCompatibleVersionsRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `GetCompatibleVersions`
    # operation.
    #
    # @!attribute [rw] compatible_versions
    #   A map of OpenSearch or Elasticsearch versions and the versions you
    #   can upgrade them to.
    #   @return [Array<Types::CompatibleVersionsMap>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetCompatibleVersionsResponse AWS API Documentation
    #
    class GetCompatibleVersionsResponse < Struct.new(
      :compatible_versions)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `GetDataSource` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the data source to get information about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDataSourceRequest AWS API Documentation
    #
    class GetDataSourceRequest < Struct.new(
      :domain_name,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `GetDataSource` operation.
    #
    # @!attribute [rw] data_source_type
    #   The type of data source.
    #   @return [Types::DataSourceType]
    #
    # @!attribute [rw] name
    #   The name of the data source.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the data source.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDataSourceResponse AWS API Documentation
    #
    class GetDataSourceResponse < Struct.new(
      :data_source_type,
      :name,
      :description,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDefaultApplicationSettingRequest AWS API Documentation
    #
    class GetDefaultApplicationSettingRequest < Aws::EmptyStructure; end

    # @!attribute [rw] application_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDefaultApplicationSettingResponse AWS API Documentation
    #
    class GetDefaultApplicationSettingResponse < Struct.new(
      :application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_source_name
    #   A unique, user-defined label that identifies the data source within
    #   your OpenSearch Service environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDirectQueryDataSourceRequest AWS API Documentation
    #
    class GetDirectQueryDataSourceRequest < Struct.new(
      :data_source_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_source_name
    #   A unique, user-defined label to identify the data source within your
    #   OpenSearch Service environment.
    #   @return [String]
    #
    # @!attribute [rw] data_source_type
    #   The supported Amazon Web Services service that is used as the source
    #   for direct queries in OpenSearch Service.
    #   @return [Types::DirectQueryDataSourceType]
    #
    # @!attribute [rw] description
    #   A description that provides additional context and details about the
    #   data source.
    #   @return [String]
    #
    # @!attribute [rw] open_search_arns
    #   A list of Amazon Resource Names (ARNs) for the OpenSearch
    #   collections that are associated with the direct query data source.
    #   @return [Array<String>]
    #
    # @!attribute [rw] data_source_access_policy
    #   The IAM access policy document that defines the permissions for
    #   accessing the direct query data source. Returns the current policy
    #   configuration in JSON format, or null if no custom policy is
    #   configured.
    #   @return [String]
    #
    # @!attribute [rw] data_source_arn
    #   The unique, system-generated identifier that represents the data
    #   source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDirectQueryDataSourceResponse AWS API Documentation
    #
    class GetDirectQueryDataSourceResponse < Struct.new(
      :data_source_name,
      :data_source_type,
      :description,
      :open_search_arns,
      :data_source_access_policy,
      :data_source_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `GetDomainMaintenanceStatus`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] maintenance_id
    #   The request ID of the maintenance action.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDomainMaintenanceStatusRequest AWS API Documentation
    #
    class GetDomainMaintenanceStatusRequest < Struct.new(
      :domain_name,
      :maintenance_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `GetDomainMaintenanceStatus` request that information
    # about the requested action.
    #
    # @!attribute [rw] status
    #   The status of the maintenance action.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status message of the maintenance action.
    #   @return [String]
    #
    # @!attribute [rw] node_id
    #   The node ID of the maintenance action.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The action name.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the action was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the action was updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetDomainMaintenanceStatusResponse AWS API Documentation
    #
    class GetDomainMaintenanceStatusResponse < Struct.new(
      :status,
      :status_message,
      :node_id,
      :action,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index to retrieve information about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetIndexRequest AWS API Documentation
    #
    class GetIndexRequest < Struct.new(
      :domain_name,
      :index_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] index_schema
    #   The JSON schema of the index including mappings, settings, and
    #   semantic enrichment configuration.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetIndexResponse AWS API Documentation
    #
    class GetIndexResponse < Struct.new(
      :index_schema)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion job belongs to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_job_id
    #   The unique identifier of the ingestion job to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetIngestionJobRequest AWS API Documentation
    #
    class GetIngestionJobRequest < Struct.new(
      :domain_name,
      :ingestion_job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_job_detail
    #   Details about the requested ingestion job.
    #   @return [Types::IngestionJobDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetIngestionJobResponse AWS API Documentation
    #
    class GetIngestionJobResponse < Struct.new(
      :ingestion_job_detail)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion stream belongs to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_stream_id
    #   The unique identifier of the ingestion stream to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetIngestionStreamRequest AWS API Documentation
    #
    class GetIngestionStreamRequest < Struct.new(
      :domain_name,
      :ingestion_stream_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_stream_detail
    #   Details about the requested ingestion stream.
    #   @return [Types::IngestionStreamDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetIngestionStreamResponse AWS API Documentation
    #
    class GetIngestionStreamResponse < Struct.new(
      :ingestion_stream_detail)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] migration_id
    #   The unique identifier of the migration job to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetMigrationRequest AWS API Documentation
    #
    class GetMigrationRequest < Struct.new(
      :migration_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] migration_id
    #   The unique identifier of the migration job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the migration job. Valid values are `PENDING`,
    #   `IN_PROGRESS`, `SUCCEEDED`, and `FAILED`.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch application associated with
    #   the migration.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source configuration for the migration, including the data
    #   source ARN.
    #   @return [Types::MigrationSource]
    #
    # @!attribute [rw] exported_count
    #   The number of saved objects exported from the source data source.
    #   @return [Integer]
    #
    # @!attribute [rw] imported_count
    #   The number of saved objects successfully imported into the target
    #   workspace.
    #   @return [Integer]
    #
    # @!attribute [rw] error
    #   Error details if the migration failed or completed with errors.
    #   @return [Types::MigrationError]
    #
    # @!attribute [rw] created_at
    #   The date and time when the migration job was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the migration job was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetMigrationResponse AWS API Documentation
    #
    class GetMigrationResponse < Struct.new(
      :migration_id,
      :status,
      :application_id,
      :source,
      :exported_count,
      :imported_count,
      :error,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `GetPackageVersionHistory`
    # operation.
    #
    # @!attribute [rw] package_id
    #   The unique identifier of the package.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `GetPackageVersionHistory` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `GetPackageVersionHistory` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetPackageVersionHistoryRequest AWS API Documentation
    #
    class GetPackageVersionHistoryRequest < Struct.new(
      :package_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for response returned by `GetPackageVersionHistory`
    # operation.
    #
    # @!attribute [rw] package_id
    #   The unique identifier of the package.
    #   @return [String]
    #
    # @!attribute [rw] package_version_history_list
    #   A list of package versions, along with their creation time and
    #   commit message.
    #   @return [Array<Types::PackageVersionHistory>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetPackageVersionHistoryResponse AWS API Documentation
    #
    class GetPackageVersionHistoryResponse < Struct.new(
      :package_id,
      :package_version_history_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `GetUpgradeHistory`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of an existing domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `GetUpgradeHistory` operation returns a `nextToken`,
    #   you can include the returned `nextToken` in subsequent
    #   `GetUpgradeHistory` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetUpgradeHistoryRequest AWS API Documentation
    #
    class GetUpgradeHistoryRequest < Struct.new(
      :domain_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `GetUpgradeHistory`
    # operation.
    #
    # @!attribute [rw] upgrade_histories
    #   A list of objects corresponding to each upgrade or upgrade
    #   eligibility check performed on a domain.
    #   @return [Array<Types::UpgradeHistory>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetUpgradeHistoryResponse AWS API Documentation
    #
    class GetUpgradeHistoryResponse < Struct.new(
      :upgrade_histories,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `GetUpgradeStatus`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The domain of the domain to get upgrade status information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetUpgradeStatusRequest AWS API Documentation
    #
    class GetUpgradeStatusRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `GetUpgradeStatus`
    # operation.
    #
    # @!attribute [rw] upgrade_step
    #   One of three steps that an upgrade or upgrade eligibility check goes
    #   through.
    #   @return [String]
    #
    # @!attribute [rw] step_status
    #   The status of the current step that an upgrade is on.
    #   @return [String]
    #
    # @!attribute [rw] upgrade_name
    #   A string that describes the update.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/GetUpgradeStatusResponse AWS API Documentation
    #
    class GetUpgradeStatusResponse < Struct.new(
      :upgrade_step,
      :step_status,
      :upgrade_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input parameters for configuring IAM identity federation settings.
    #
    # @!attribute [rw] enabled
    #   Specifies whether IAM identity federation is enabled for the
    #   OpenSearch domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] subject_key
    #   The key in the SAML assertion that contains the user's subject
    #   identifier.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   The key in the SAML assertion that contains the user's role
    #   information.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IAMFederationOptionsInput AWS API Documentation
    #
    class IAMFederationOptionsInput < Struct.new(
      :enabled,
      :subject_key,
      :roles_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output parameters showing the current IAM identity federation
    # configuration.
    #
    # @!attribute [rw] enabled
    #   Indicates whether IAM identity federation is currently enabled for
    #   the domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] subject_key
    #   The configured key in the SAML assertion for the user's subject
    #   identifier.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   The configured key in the SAML assertion for the user's role
    #   information.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IAMFederationOptionsOutput AWS API Documentation
    #
    class IAMFederationOptionsOutput < Struct.new(
      :enabled,
      :subject_key,
      :roles_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The IP address type status for the domain.
    #
    # @!attribute [rw] options
    #   The IP address options for the domain.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Provides the current status of an entity.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IPAddressTypeStatus AWS API Documentation
    #
    class IPAddressTypeStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration settings for IAM Identity Center in an OpenSearch
    # application.
    #
    # @!attribute [rw] enabled
    #   Indicates whether IAM Identity Center is enabled for the OpenSearch
    #   application.
    #   @return [Boolean]
    #
    # @!attribute [rw] iam_identity_center_instance_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] iam_role_for_identity_center_application_arn
    #   The Amazon Resource Name (ARN) of the IAM role assigned to the IAM
    #   Identity Center application for the OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] iam_identity_center_application_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IamIdentityCenterOptions AWS API Documentation
    #
    class IamIdentityCenterOptions < Struct.new(
      :enabled,
      :iam_identity_center_instance_arn,
      :iam_role_for_identity_center_application_arn,
      :iam_identity_center_application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration settings for enabling and managing IAM Identity Center.
    #
    # @!attribute [rw] enabled
    #   Specifies whether IAM Identity Center is enabled or disabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] iam_identity_center_instance_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] iam_role_for_identity_center_application_arn
    #   The ARN of the IAM role associated with the IAM Identity Center
    #   application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IamIdentityCenterOptionsInput AWS API Documentation
    #
    class IamIdentityCenterOptionsInput < Struct.new(
      :enabled,
      :iam_identity_center_instance_arn,
      :iam_role_for_identity_center_application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings container for integrating IAM Identity Center with OpenSearch
    # UI applications, which enables enabling secure user authentication and
    # access control across multiple data sources. This setup supports
    # single sign-on (SSO) through IAM Identity Center, allowing centralized
    # user management.
    #
    # @!attribute [rw] enabled_api_access
    #   Indicates whether IAM Identity Center is enabled for the
    #   application.
    #   @return [Boolean]
    #
    # @!attribute [rw] identity_center_instance_arn
    #   The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_instance_region
    #   The Region of the IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] subject_key
    #   Specifies the attribute that contains the subject identifier (such
    #   as username, user ID, or email) in IAM Identity Center.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   Specifies the attribute that contains the backend role identifier
    #   (such as group name or group ID) in IAM Identity Center.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_application_arn
    #   The ARN of the IAM Identity Center application that integrates with
    #   Amazon OpenSearch Service.
    #   @return [String]
    #
    # @!attribute [rw] identity_store_id
    #   The identifier of the IAM Identity Store.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IdentityCenterOptions AWS API Documentation
    #
    class IdentityCenterOptions < Struct.new(
      :enabled_api_access,
      :identity_center_instance_arn,
      :identity_center_instance_region,
      :subject_key,
      :roles_key,
      :identity_center_application_arn,
      :identity_store_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration settings for enabling and managing IAM Identity Center.
    #
    # @!attribute [rw] enabled_api_access
    #   Indicates whether IAM Identity Center is enabled for API access in
    #   Amazon OpenSearch Service.
    #   @return [Boolean]
    #
    # @!attribute [rw] identity_center_instance_arn
    #   The ARN of the IAM Identity Center instance used to create an
    #   OpenSearch UI application that uses IAM Identity Center for
    #   authentication.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_instance_region
    #   The Region of the IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] subject_key
    #   Specifies the attribute that contains the subject identifier (such
    #   as username, user ID, or email) in IAM Identity Center.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   Specifies the attribute that contains the backend role identifier
    #   (such as group name or group ID) in IAM Identity Center.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IdentityCenterOptionsInput AWS API Documentation
    #
    class IdentityCenterOptionsInput < Struct.new(
      :enabled_api_access,
      :identity_center_instance_arn,
      :identity_center_instance_region,
      :subject_key,
      :roles_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of IAM Identity Center configuration settings for a domain.
    #
    # @!attribute [rw] options
    #   Configuration settings for IAM Identity Center integration.
    #   @return [Types::IdentityCenterOptions]
    #
    # @!attribute [rw] status
    #   The status of IAM Identity Center configuration settings for a
    #   domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IdentityCenterOptionsStatus AWS API Documentation
    #
    class IdentityCenterOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an inbound cross-cluster connection for Amazon OpenSearch
    # Service. For more information, see [Cross-cluster search for Amazon
    # OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html
    #
    # @!attribute [rw] local_domain_info
    #   Information about the source (local) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] remote_domain_info
    #   Information about the destination (remote) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] connection_id
    #   The unique identifier of the connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_status
    #   The current status of the connection.
    #   @return [Types::InboundConnectionStatus]
    #
    # @!attribute [rw] connection_mode
    #   The connection mode.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InboundConnection AWS API Documentation
    #
    class InboundConnection < Struct.new(
      :local_domain_info,
      :remote_domain_info,
      :connection_id,
      :connection_status,
      :connection_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of an inbound cross-cluster connection for OpenSearch
    # Service.
    #
    # @!attribute [rw] status_code
    #   The status code for the connection. Can be one of the following:
    #
    #   * **PENDING\_ACCEPTANCE** - Inbound connection is not yet accepted
    #     by the remote domain owner.
    #
    #   * **APPROVED**: Inbound connection is pending acceptance by the
    #     remote domain owner.
    #
    #   * **PROVISIONING**: Inbound connection is being provisioned.
    #
    #   * **ACTIVE**: Inbound connection is active and ready to use.
    #
    #   * **REJECTING**: Inbound connection rejection is in process.
    #
    #   * **REJECTED**: Inbound connection is rejected.
    #
    #   * **DELETING**: Inbound connection deletion is in progress.
    #
    #   * **DELETED**: Inbound connection is deleted and can no longer be
    #     used.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   Information about the connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InboundConnectionStatus AWS API Documentation
    #
    class InboundConnectionStatus < Struct.new(
      :status_code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An issue that affects an ingestion job or ingestion stream. An issue
    # is either a reason that the ingestion reached a terminal failure state
    # or an active alert about an operational problem.
    #
    # @!attribute [rw] code
    #   The code that identifies the issue.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A description of the issue.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionIssue AWS API Documentation
    #
    class IngestionIssue < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about an ingestion job.
    #
    # @!attribute [rw] ingestion_job_id
    #   The unique identifier of the ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain that the ingestion job
    #   belongs to.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion job belongs to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_job_name
    #   The name of the ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index that documents are ingested into.
    #   @return [String]
    #
    # @!attribute [rw] failure_index_name
    #   The name of the index where documents that fail to be ingested are
    #   recorded.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The Amazon S3 source that the ingestion job ingests data from.
    #   @return [Types::IngestionJobSource]
    #
    # @!attribute [rw] status
    #   The current lifecycle status of the ingestion job can be one of the
    #   following values:
    #
    #   * `CREATING` - The ingestion job is being created.
    #
    #   * `ACTIVE` - The ingestion job is running.
    #
    #   * `COMPLETED` - The ingestion job finished processing the source.
    #
    #   * `CANCELLING` - The ingestion job is being cancelled.
    #
    #   * `CANCELLED` - The ingestion job was cancelled.
    #
    #   * `FAILED` - The ingestion job stopped because of an error. For
    #     details, see `FailureReasons`.
    #
    #   * `CREATE_FAILED` - The ingestion job could not be created.
    #
    #   * `CANCEL_FAILED` - The ingestion job could not be cancelled.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the ingestion job was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the ingestion job was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The current processing state of the ingestion job can be one of the
    #   following values:
    #
    #   * `STARTING` - The ingestion job is preparing to process the source.
    #
    #   * `SCANNING` - The ingestion job is listing objects in the Amazon S3
    #     source.
    #
    #   * `INGESTION_IN_PROGRESS` - The ingestion job is indexing documents.
    #
    #   * `INGESTION_COMPLETE` - The ingestion job finished indexing all
    #     discovered objects.
    #
    #   * `STOPPED` - Processing stopped, for example because the job was
    #     cancelled.
    #
    #   * `FAILED` - Processing stopped because of an error.
    #   @return [String]
    #
    # @!attribute [rw] statistics
    #   Processing statistics for the ingestion job, such as the number of
    #   Amazon S3 objects discovered, ingested, and failed.
    #   @return [Types::IngestionStatistics]
    #
    # @!attribute [rw] failure_reasons
    #   The reasons that the ingestion job reached a terminal failure state,
    #   if applicable.
    #   @return [Array<Types::IngestionIssue>]
    #
    # @!attribute [rw] active_alerts
    #   Active alerts about operational issues that currently affect the
    #   ingestion job. Alerts are cleared when the issue is resolved.
    #   @return [Array<Types::IngestionIssue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionJobDetail AWS API Documentation
    #
    class IngestionJobDetail < Struct.new(
      :ingestion_job_id,
      :arn,
      :domain_arn,
      :domain_name,
      :ingestion_job_name,
      :index_name,
      :failure_index_name,
      :source,
      :status,
      :created_at,
      :updated_at,
      :state,
      :statistics,
      :failure_reasons,
      :active_alerts)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 source configuration for an ingestion job.
    #
    # @!attribute [rw] bucket
    #   The name or Amazon Resource Name (ARN) of the Amazon S3 bucket to
    #   ingest data from.
    #   @return [String]
    #
    # @!attribute [rw] bucket_owner_account_id
    #   The Amazon Web Services account ID that owns the Amazon S3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] key_prefix
    #   A key prefix that limits ingestion to objects in the Amazon S3
    #   bucket whose keys begin with the prefix.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionJobS3Source AWS API Documentation
    #
    class IngestionJobS3Source < Struct.new(
      :bucket,
      :bucket_owner_account_id,
      :key_prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source that an ingestion job ingests data from.
    #
    # @!attribute [rw] s3
    #   The Amazon S3 source configuration for the ingestion job.
    #   @return [Types::IngestionJobS3Source]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionJobSource AWS API Documentation
    #
    class IngestionJobSource < Struct.new(
      :s3)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about an ingestion job.
    #
    # @!attribute [rw] ingestion_job_id
    #   The unique identifier of the ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_job_name
    #   The name of the ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index that documents are ingested into.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle status of the ingestion job.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the ingestion job was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the ingestion job was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionJobSummary AWS API Documentation
    #
    class IngestionJobSummary < Struct.new(
      :ingestion_job_id,
      :arn,
      :ingestion_job_name,
      :index_name,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Processing statistics for the Amazon S3 objects in an ingestion
    # source.
    #
    # @!attribute [rw] objects_discovered
    #   The number of Amazon S3 objects discovered for ingestion.
    #   @return [Integer]
    #
    # @!attribute [rw] objects_ingested
    #   The number of Amazon S3 objects successfully ingested.
    #   @return [Integer]
    #
    # @!attribute [rw] objects_failed
    #   The number of Amazon S3 objects that failed to be ingested.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionS3Statistics AWS API Documentation
    #
    class IngestionS3Statistics < Struct.new(
      :objects_discovered,
      :objects_ingested,
      :objects_failed)
      SENSITIVE = []
      include Aws::Structure
    end

    # Processing statistics for an ingestion job or ingestion stream.
    #
    # @!attribute [rw] s3
    #   Processing statistics for the Amazon S3 source.
    #   @return [Types::IngestionS3Statistics]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionStatistics AWS API Documentation
    #
    class IngestionStatistics < Struct.new(
      :s3)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for an Amazon S3 bucket that an ingestion stream
    # ingests data from.
    #
    # @!attribute [rw] bucket
    #   The name or Amazon Resource Name (ARN) of the Amazon S3 bucket to
    #   ingest data from.
    #   @return [String]
    #
    # @!attribute [rw] bucket_owner_account_id
    #   The Amazon Web Services account ID that owns the Amazon S3 bucket.
    #   If omitted, the bucket is assumed to be owned by the same account as
    #   the one in `SqsArn`. For cross-account buckets, you must set this
    #   value to the account ID of the bucket owner.
    #   @return [String]
    #
    # @!attribute [rw] initial_scan
    #   Specifies whether to perform a one-time scan of the objects that
    #   already exist in the bucket before the stream begins processing
    #   Amazon S3 event notifications. If `DISABLED`, only new objects are
    #   ingested.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionStreamBucketConfig AWS API Documentation
    #
    class IngestionStreamBucketConfig < Struct.new(
      :bucket,
      :bucket_owner_account_id,
      :initial_scan)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about an ingestion stream.
    #
    # @!attribute [rw] ingestion_stream_id
    #   The unique identifier of the ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain that the ingestion
    #   stream belongs to.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that the ingestion stream belongs to.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_stream_name
    #   The name of the ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index that documents are ingested into.
    #   @return [String]
    #
    # @!attribute [rw] failure_index_name
    #   The name of the index where documents that fail to be ingested are
    #   recorded.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The Amazon S3 source that the ingestion stream ingests data from.
    #   @return [Types::IngestionStreamSource]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that OpenSearch
    #   Service assumes to read data from the source.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle status of the ingestion stream can be one of
    #   the following values:
    #
    #   * `CREATING` - The ingestion stream is being created.
    #
    #   * `ACTIVE` - The ingestion stream is running.
    #
    #   * `DELETING` - The ingestion stream is being deleted.
    #
    #   * `DELETED` - The ingestion stream was deleted.
    #
    #   * `CREATE_FAILED` - The ingestion stream could not be created.
    #
    #   * `DELETE_FAILED` - The ingestion stream could not be deleted.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the ingestion stream was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the ingestion stream was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The current processing state of the ingestion stream can be one of
    #   the following values:
    #
    #   * `STARTING` - The ingestion stream is preparing to process the
    #     source.
    #
    #   * `SCANNING` - The ingestion stream is scanning existing objects in
    #     a bucket that has `InitialScan` enabled.
    #
    #   * `INGESTION_IN_PROGRESS` - The ingestion stream is indexing
    #     documents.
    #
    #   * `INGESTION_COMPLETE` - The ingestion stream finished indexing all
    #     objects received so far.
    #
    #   * `STOPPED` - Processing stopped, for example because the stream was
    #     deleted.
    #
    #   * `FAILED` - Processing stopped because of an error.
    #   @return [String]
    #
    # @!attribute [rw] statistics
    #   Processing statistics for the ingestion stream, such as the number
    #   of Amazon S3 objects discovered, ingested, and failed.
    #   @return [Types::IngestionStatistics]
    #
    # @!attribute [rw] failure_reasons
    #   The reasons that the ingestion stream reached a terminal failure
    #   state, if applicable.
    #   @return [Array<Types::IngestionIssue>]
    #
    # @!attribute [rw] active_alerts
    #   Active alerts about operational issues that currently affect the
    #   ingestion stream. Alerts are cleared when the issue is resolved.
    #   @return [Array<Types::IngestionIssue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionStreamDetail AWS API Documentation
    #
    class IngestionStreamDetail < Struct.new(
      :ingestion_stream_id,
      :arn,
      :domain_arn,
      :domain_name,
      :ingestion_stream_name,
      :index_name,
      :failure_index_name,
      :source,
      :role_arn,
      :status,
      :created_at,
      :updated_at,
      :state,
      :statistics,
      :failure_reasons,
      :active_alerts)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 source configuration for an ingestion stream.
    #
    # @!attribute [rw] sqs_arn
    #   The Amazon Resource Name (ARN) of the Amazon SQS queue that receives
    #   Amazon S3 event notifications for the source buckets.
    #   @return [String]
    #
    # @!attribute [rw] buckets
    #   The configuration for each Amazon S3 bucket that the ingestion
    #   stream ingests data from. You can specify up to 5 buckets.
    #   @return [Array<Types::IngestionStreamBucketConfig>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionStreamS3Source AWS API Documentation
    #
    class IngestionStreamS3Source < Struct.new(
      :sqs_arn,
      :buckets)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source that an ingestion stream ingests data from.
    #
    # @!attribute [rw] s3
    #   The Amazon S3 source configuration for the ingestion stream.
    #   @return [Types::IngestionStreamS3Source]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionStreamSource AWS API Documentation
    #
    class IngestionStreamSource < Struct.new(
      :s3)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about an ingestion stream.
    #
    # @!attribute [rw] ingestion_stream_id
    #   The unique identifier of the ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] ingestion_stream_name
    #   The name of the ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index that documents are ingested into.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle status of the ingestion stream.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the ingestion stream was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the ingestion stream was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/IngestionStreamSummary AWS API Documentation
    #
    class IngestionStreamSummary < Struct.new(
      :ingestion_stream_id,
      :arn,
      :ingestion_stream_name,
      :index_name,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents an insight returned by the `ListInsights` operation. An
    # insight is a notification about a domain event or recommendation that
    # helps you optimize your Amazon OpenSearch Service domain.
    #
    # @!attribute [rw] insight_id
    #   The unique identifier of the insight.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the insight.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the insight. Possible values are `EVENT` and
    #   `RECOMMENDATION`.
    #   @return [String]
    #
    # @!attribute [rw] priority
    #   The priority level of the insight. Possible values are `CRITICAL`,
    #   `HIGH`, `MEDIUM`, and `LOW`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the insight. Possible values are `ACTIVE`,
    #   `RESOLVED`, and `DISMISSED`.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The timestamp when the insight was created, in epoch milliseconds.
    #   @return [Time]
    #
    # @!attribute [rw] update_time
    #   The timestamp when the insight was last updated, in epoch
    #   milliseconds.
    #   @return [Time]
    #
    # @!attribute [rw] is_experimental
    #   Indicates whether the insight is experimental.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/Insight AWS API Documentation
    #
    class Insight < Struct.new(
      :insight_id,
      :display_name,
      :type,
      :priority,
      :status,
      :creation_time,
      :update_time,
      :is_experimental)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the entity for which to retrieve insights. An entity can be
    # an Amazon OpenSearch Service domain or an Amazon Web Services account.
    #
    # @!attribute [rw] type
    #   The type of the entity. Possible values are `Account` and
    #   `DomainName`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the entity. For `DomainName`, this is the domain name.
    #   For `Account`, this is the Amazon Web Services account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InsightEntity AWS API Documentation
    #
    class InsightEntity < Struct.new(
      :type,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the entity for which to submit insight feedback. An entity
    # represents an Amazon OpenSearch Service domain.
    #
    # @!attribute [rw] type
    #   The type of the entity. Possible values are `DomainName`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the entity, such as a domain name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InsightFeedbackEntity AWS API Documentation
    #
    class InsightFeedbackEntity < Struct.new(
      :type,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `InsightFeedback` operation.
    #
    # @!attribute [rw] entity
    #   The entity for which to submit insight feedback. Specifies the type
    #   and value of the entity, such as a domain name.
    #   @return [Types::InsightFeedbackEntity]
    #
    # @!attribute [rw] insight_id
    #   The unique identifier of the insight for which to submit feedback.
    #   @return [String]
    #
    # @!attribute [rw] thumbs
    #   The thumbs up or thumbs down feedback for the insight. Possible
    #   values are `Up` and `Down`.
    #   @return [String]
    #
    # @!attribute [rw] feedback_text
    #   Optional text feedback providing additional details about the
    #   insight. Maximum length is 1000 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InsightFeedbackRequest AWS API Documentation
    #
    class InsightFeedbackRequest < Struct.new(
      :entity,
      :insight_id,
      :thumbs,
      :feedback_text)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of an `InsightFeedback` request. Contains the status of the
    # feedback submission.
    #
    # @!attribute [rw] status
    #   The status of the feedback submission. Possible values are `SUCCESS`
    #   and `ERROR`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InsightFeedbackResponse AWS API Documentation
    #
    class InsightFeedbackResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a field in the detailed view of an insight, returned by the
    # `DescribeInsightDetails` operation.
    #
    # @!attribute [rw] name
    #   The name of the insight field.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the insight field. Possible values are `text` and
    #   `metric`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the insight field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InsightField AWS API Documentation
    #
    class InsightField < Struct.new(
      :name,
      :type,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the time range for filtering insights.
    #
    # @!attribute [rw] from
    #   The start of the time range, in epoch milliseconds.
    #   @return [Integer]
    #
    # @!attribute [rw] to
    #   The end of the time range, in epoch milliseconds.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InsightTimeRange AWS API Documentation
    #
    class InsightTimeRange < Struct.new(
      :from,
      :to)
      SENSITIVE = []
      include Aws::Structure
    end

    # Limits on the number of instances that can be created in OpenSearch
    # Service for a given instance type.
    #
    # @!attribute [rw] minimum_instance_count
    #   The maximum allowed number of instances.
    #   @return [Integer]
    #
    # @!attribute [rw] maximum_instance_count
    #   The minimum allowed number of instances.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InstanceCountLimits AWS API Documentation
    #
    class InstanceCountLimits < Struct.new(
      :minimum_instance_count,
      :maximum_instance_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Instance-related attributes that are available for a given instance
    # type.
    #
    # @!attribute [rw] instance_count_limits
    #   Limits on the number of instances that can be created for a given
    #   instance type.
    #   @return [Types::InstanceCountLimits]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InstanceLimits AWS API Documentation
    #
    class InstanceLimits < Struct.new(
      :instance_count_limits)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lists all instance types and available features for a given OpenSearch
    # or Elasticsearch version.
    #
    # @!attribute [rw] instance_type
    #   The instance type.
    #   @return [String]
    #
    # @!attribute [rw] encryption_enabled
    #   Whether encryption at rest and node-to-node encryption are supported
    #   for the instance type.
    #   @return [Boolean]
    #
    # @!attribute [rw] cognito_enabled
    #   Whether Amazon Cognito access is supported for the instance type.
    #   @return [Boolean]
    #
    # @!attribute [rw] app_logs_enabled
    #   Whether logging is supported for the instance type.
    #   @return [Boolean]
    #
    # @!attribute [rw] advanced_security_enabled
    #   Whether fine-grained access control is supported for the instance
    #   type.
    #   @return [Boolean]
    #
    # @!attribute [rw] warm_enabled
    #   Whether UltraWarm is supported for the instance type.
    #   @return [Boolean]
    #
    # @!attribute [rw] instance_role
    #   Whether the instance acts as a data node, a dedicated master node,
    #   or an UltraWarm node.
    #   @return [Array<String>]
    #
    # @!attribute [rw] availability_zones
    #   The supported Availability Zones for the instance type.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InstanceTypeDetails AWS API Documentation
    #
    class InstanceTypeDetails < Struct.new(
      :instance_type,
      :encryption_enabled,
      :cognito_enabled,
      :app_logs_enabled,
      :advanced_security_enabled,
      :warm_enabled,
      :instance_role,
      :availability_zones)
      SENSITIVE = []
      include Aws::Structure
    end

    # Request processing failed because of an unknown error, exception, or
    # internal failure.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InternalException AWS API Documentation
    #
    class InternalException < Aws::EmptyStructure; end

    # Request processing failed because you provided an invalid pagination
    # token.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InvalidPaginationTokenException AWS API Documentation
    #
    class InvalidPaginationTokenException < Aws::EmptyStructure; end

    # An exception for trying to create or access a sub-resource that's
    # either invalid or not supported.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/InvalidTypeException AWS API Documentation
    #
    class InvalidTypeException < Aws::EmptyStructure; end

    # The JWT authentication and authorization configuration for an Amazon
    # OpenSearch Service domain.
    #
    # @!attribute [rw] enabled
    #   True to enable JWT authentication and authorization for a domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] subject_key
    #   Element of the JWT assertion to use for the user name.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   Element of the JWT assertion to use for roles.
    #   @return [String]
    #
    # @!attribute [rw] jwks_url
    #   The URL endpoint that hosts the JSON Web Key Set (JWKS) containing
    #   public keys used to verify JWT signatures.
    #   @return [String]
    #
    # @!attribute [rw] public_key
    #   Element of the JWT assertion used by the cluster to verify JWT
    #   signatures.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/JWTOptionsInput AWS API Documentation
    #
    class JWTOptionsInput < Struct.new(
      :enabled,
      :subject_key,
      :roles_key,
      :jwks_url,
      :public_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the JWT options configured for the domain.
    #
    # @!attribute [rw] enabled
    #   True if JWT use is enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] subject_key
    #   The key used for matching the JWT subject attribute.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   The key used for matching the JWT roles attribute.
    #   @return [String]
    #
    # @!attribute [rw] jwks_url
    #   The configured JWKS URL endpoint from which the cluster retrieves
    #   public keys to verify JWT requests.
    #   @return [String]
    #
    # @!attribute [rw] public_key
    #   The key used to verify the signature of incoming JWT requests.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/JWTOptionsOutput AWS API Documentation
    #
    class JWTOptionsOutput < Struct.new(
      :enabled,
      :subject_key,
      :roles_key,
      :jwks_url,
      :public_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration parameters to enable access to the key store
    # required by the package.
    #
    # @!attribute [rw] key_access_role_arn
    #   Role ARN to access the KeyStore Key
    #   @return [String]
    #
    # @!attribute [rw] key_store_access_enabled
    #   This indicates whether Key Store access is enabled
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/KeyStoreAccessOption AWS API Documentation
    #
    class KeyStoreAccessOption < Struct.new(
      :key_access_role_arn,
      :key_store_access_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An exception for trying to create more than the allowed number of
    # resources or sub-resources.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/LimitExceededException AWS API Documentation
    #
    class LimitExceededException < Aws::EmptyStructure; end

    # Limits for a given instance type and for each of its roles.
    #
    # @!attribute [rw] storage_types
    #   Storage-related attributes that are available for a given instance
    #   type.
    #   @return [Array<Types::StorageType>]
    #
    # @!attribute [rw] instance_limits
    #   The limits for a given instance type.
    #   @return [Types::InstanceLimits]
    #
    # @!attribute [rw] additional_limits
    #   List of additional limits that are specific to a given instance type
    #   for each of its instance roles.
    #   @return [Array<Types::AdditionalLimit>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/Limits AWS API Documentation
    #
    class Limits < Struct.new(
      :storage_types,
      :instance_limits,
      :additional_limits)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] statuses
    #   Filters the list of OpenSearch applications by status. Possible
    #   values: `CREATING`, `UPDATING`, `DELETING`, `FAILED`, `ACTIVE`, and
    #   `DELETED`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return for a given request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListApplicationsRequest AWS API Documentation
    #
    class ListApplicationsRequest < Struct.new(
      :next_token,
      :statuses,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_summaries
    #   Summarizes OpenSearch applications, including ID, ARN, name,
    #   endpoint, status, creation time, and last update time.
    #   @return [Array<Types::ApplicationSummary>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListApplicationsResponse AWS API Documentation
    #
    class ListApplicationsResponse < Struct.new(
      :application_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier or name of the OpenSearch application to list
    #   attachments for.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token from a previous call to retrieve the next set
    #   of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page. The default is 50.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDataSourceAttachmentsRequest AWS API Documentation
    #
    class ListDataSourceAttachmentsRequest < Struct.new(
      :id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachments
    #   A list of data source attachment summaries for the specified
    #   application.
    #   @return [Array<Types::DataSourceAttachmentSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use in a subsequent call to retrieve the
    #   next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDataSourceAttachmentsResponse AWS API Documentation
    #
    class ListDataSourceAttachmentsResponse < Struct.new(
      :attachments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `ListDataSources` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDataSourcesRequest AWS API Documentation
    #
    class ListDataSourcesRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `ListDataSources` operation.
    #
    # @!attribute [rw] data_sources
    #   A list of data sources associated with specified domain.
    #   @return [Array<Types::DataSourceDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDataSourcesResponse AWS API Documentation
    #
    class ListDataSourcesResponse < Struct.new(
      :data_sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDirectQueryDataSourcesRequest AWS API Documentation
    #
    class ListDirectQueryDataSourcesRequest < Struct.new(
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] direct_query_data_sources
    #   A list of the direct query data sources that are returned by the
    #   `ListDirectQueryDataSources` API operation.
    #   @return [Array<Types::DirectQueryDataSource>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDirectQueryDataSourcesResponse AWS API Documentation
    #
    class ListDirectQueryDataSourcesResponse < Struct.new(
      :next_token,
      :direct_query_data_sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `ListDomainMaintenances`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The name of the action.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the action.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListDomainMaintenances` operation returns a
    #   `nextToken`, include the returned `nextToken` in subsequent
    #   `ListDomainMaintenances` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDomainMaintenancesRequest AWS API Documentation
    #
    class ListDomainMaintenancesRequest < Struct.new(
      :domain_name,
      :action,
      :status,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `ListDomainMaintenances` request that contains
    # information about the requested actions.
    #
    # @!attribute [rw] domain_maintenances
    #   A list of the submitted maintenance actions.
    #   @return [Array<Types::DomainMaintenanceDetails>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDomainMaintenancesResponse AWS API Documentation
    #
    class ListDomainMaintenancesResponse < Struct.new(
      :domain_maintenances,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `ListDomainNames` operation.
    #
    # @!attribute [rw] engine_type
    #   Filters the output by domain engine type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDomainNamesRequest AWS API Documentation
    #
    class ListDomainNamesRequest < Struct.new(
      :engine_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The results of a `ListDomainNames` operation. Contains the names of
    # all domains owned by this account and their respective engine types.
    #
    # @!attribute [rw] domain_names
    #   The names of all OpenSearch Service domains owned by the current
    #   user and their respective engine types.
    #   @return [Array<Types::DomainInfo>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDomainNamesResponse AWS API Documentation
    #
    class ListDomainNamesResponse < Struct.new(
      :domain_names)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `ListDomainsForPackage`
    # operation.
    #
    # @!attribute [rw] package_id
    #   The unique identifier of the package for which to list associated
    #   domains.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListDomainsForPackage` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `ListDomainsForPackage` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDomainsForPackageRequest AWS API Documentation
    #
    class ListDomainsForPackageRequest < Struct.new(
      :package_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response parameters to the `ListDomainsForPackage`
    # operation.
    #
    # @!attribute [rw] domain_package_details_list
    #   Information about all domains associated with a package.
    #   @return [Array<Types::DomainPackageDetails>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListDomainsForPackageResponse AWS API Documentation
    #
    class ListDomainsForPackageResponse < Struct.new(
      :domain_package_details_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain to list ingestion jobs for.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return. Valid values are 1 to 100.
    #   If you don't specify a value, the default is 100. You can use
    #   `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListIngestionJobs` operation returns a `nextToken`,
    #   you can include the returned `nextToken` in subsequent
    #   `ListIngestionJobs` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListIngestionJobsRequest AWS API Documentation
    #
    class ListIngestionJobsRequest < Struct.new(
      :domain_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_job_summaries
    #   Summary information about each ingestion job.
    #   @return [Array<Types::IngestionJobSummary>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListIngestionJobsResponse AWS API Documentation
    #
    class ListIngestionJobsResponse < Struct.new(
      :ingestion_job_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain to list ingestion streams for.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return. Valid values are 1 to 100.
    #   If you don't specify a value, the default is 100. You can use
    #   `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListIngestionStreams` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `ListIngestionStreams` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListIngestionStreamsRequest AWS API Documentation
    #
    class ListIngestionStreamsRequest < Struct.new(
      :domain_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingestion_stream_summaries
    #   Summary information about each ingestion stream.
    #   @return [Array<Types::IngestionStreamSummary>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListIngestionStreamsResponse AWS API Documentation
    #
    class ListIngestionStreamsResponse < Struct.new(
      :ingestion_stream_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `ListInsights` operation.
    #
    # @!attribute [rw] entity
    #   The entity for which to list insights. Specifies the type and value
    #   of the entity, such as a domain name or Amazon Web Services account
    #   ID.
    #   @return [Types::InsightEntity]
    #
    # @!attribute [rw] time_range
    #   The time range for filtering insights, specified as epoch
    #   millisecond timestamps.
    #   @return [Types::InsightTimeRange]
    #
    # @!attribute [rw] sort_order
    #   The sort order for the results. Possible values are `ASC`
    #   (ascending) and `DESC` (descending).
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `NextToken` to get the next page of results.
    #   Valid values are 1 to 500.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListInsights` operation returns a `NextToken`,
    #   include the returned `NextToken` in subsequent `ListInsights`
    #   operations to retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListInsightsRequest AWS API Documentation
    #
    class ListInsightsRequest < Struct.new(
      :entity,
      :time_range,
      :sort_order,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `ListInsights` request. Contains the list of insights
    # and a pagination token for retrieving the next page of results.
    #
    # @!attribute [rw] insights
    #   The list of insights returned for the specified entity.
    #   @return [Array<Types::Insight>]
    #
    # @!attribute [rw] next_token
    #   When `NextToken` is returned, there are more results available. The
    #   value of `NextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListInsightsResponse AWS API Documentation
    #
    class ListInsightsResponse < Struct.new(
      :insights,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] engine_version
    #   The version of OpenSearch or Elasticsearch, in the format
    #   Elasticsearch\_X.Y or OpenSearch\_X.Y. Defaults to the latest
    #   version of OpenSearch.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListInstanceTypeDetails` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `ListInstanceTypeDetails` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @!attribute [rw] retrieve_a_zs
    #   An optional parameter that specifies the Availability Zones for the
    #   domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] instance_type
    #   An optional parameter that lists information for a given instance
    #   type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListInstanceTypeDetailsRequest AWS API Documentation
    #
    class ListInstanceTypeDetailsRequest < Struct.new(
      :engine_version,
      :domain_name,
      :max_results,
      :next_token,
      :retrieve_a_zs,
      :instance_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] instance_type_details
    #   Lists all supported instance types and features for the given
    #   OpenSearch or Elasticsearch version.
    #   @return [Array<Types::InstanceTypeDetails>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListInstanceTypeDetailsResponse AWS API Documentation
    #
    class ListInstanceTypeDetailsResponse < Struct.new(
      :instance_type_details,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch application to list
    #   migrations for.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Filters the results by migration status. Valid values are `PENDING`,
    #   `IN_PROGRESS`, `SUCCEEDED`, and `FAILED`.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token from a previous call to retrieve the next set
    #   of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListMigrationsRequest AWS API Documentation
    #
    class ListMigrationsRequest < Struct.new(
      :application_id,
      :status,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] migrations
    #   A list of migration job summaries for the specified application.
    #   @return [Array<Types::MigrationSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use in a subsequent call to retrieve the
    #   next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListMigrationsResponse AWS API Documentation
    #
    class ListMigrationsResponse < Struct.new(
      :migrations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `ListPackagesForDomain`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain for which you want to list associated
    #   packages.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListPackagesForDomain` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `ListPackagesForDomain` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListPackagesForDomainRequest AWS API Documentation
    #
    class ListPackagesForDomainRequest < Struct.new(
      :domain_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response parameters to the `ListPackagesForDomain`
    # operation.
    #
    # @!attribute [rw] domain_package_details_list
    #   List of all packages associated with a domain.
    #   @return [Array<Types::DomainPackageDetails>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListPackagesForDomainResponse AWS API Documentation
    #
    class ListPackagesForDomainResponse < Struct.new(
      :domain_package_details_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListScheduledActions` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `ListScheduledActions` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListScheduledActionsRequest AWS API Documentation
    #
    class ListScheduledActionsRequest < Struct.new(
      :domain_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_actions
    #   A list of actions that are scheduled for the domain.
    #   @return [Array<Types::ScheduledAction>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListScheduledActionsResponse AWS API Documentation
    #
    class ListScheduledActionsResponse < Struct.new(
      :scheduled_actions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `ListTags` operation.
    #
    # @!attribute [rw] arn
    #   Amazon Resource Name (ARN) for the domain, data source, or
    #   application to view tags for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListTagsRequest AWS API Documentation
    #
    class ListTagsRequest < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The results of a `ListTags` operation.
    #
    # @!attribute [rw] tag_list
    #   List of resource tags associated with the specified domain, data
    #   source, or application.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListTagsResponse AWS API Documentation
    #
    class ListTagsResponse < Struct.new(
      :tag_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `ListVersions` operation.
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListVersions` operation returns a `nextToken`, you
    #   can include the returned `nextToken` in subsequent `ListVersions`
    #   operations, which returns results in the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVersionsRequest AWS API Documentation
    #
    class ListVersionsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters for response received from the
    # `ListVersions` operation.
    #
    # @!attribute [rw] versions
    #   A list of all versions of OpenSearch and Elasticsearch that Amazon
    #   OpenSearch Service supports.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVersionsResponse AWS API Documentation
    #
    class ListVersionsResponse < Struct.new(
      :versions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the OpenSearch Service domain to retrieve access
    #   information for.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListVpcEndpointAccess` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `ListVpcEndpointAccess` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVpcEndpointAccessRequest AWS API Documentation
    #
    class ListVpcEndpointAccessRequest < Struct.new(
      :domain_name,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] authorized_principal_list
    #   A list of [IAM principals][1] that can currently access the domain.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html
    #   @return [Array<Types::AuthorizedPrincipal>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVpcEndpointAccessResponse AWS API Documentation
    #
    class ListVpcEndpointAccessResponse < Struct.new(
      :authorized_principal_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain to list associated VPC endpoints for.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListEndpointsForDomain` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in subsequent
    #   `ListEndpointsForDomain` operations, which returns results in the
    #   next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVpcEndpointsForDomainRequest AWS API Documentation
    #
    class ListVpcEndpointsForDomainRequest < Struct.new(
      :domain_name,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint_summary_list
    #   Information about each endpoint associated with the domain.
    #   @return [Array<Types::VpcEndpointSummary>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVpcEndpointsForDomainResponse AWS API Documentation
    #
    class ListVpcEndpointsForDomainResponse < Struct.new(
      :vpc_endpoint_summary_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial `ListVpcEndpoints` operation returns a `nextToken`,
    #   you can include the returned `nextToken` in subsequent
    #   `ListVpcEndpoints` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVpcEndpointsRequest AWS API Documentation
    #
    class ListVpcEndpointsRequest < Struct.new(
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint_summary_list
    #   Information about each endpoint.
    #   @return [Array<Types::VpcEndpointSummary>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Send the request again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ListVpcEndpointsResponse AWS API Documentation
    #
    class ListVpcEndpointsResponse < Struct.new(
      :vpc_endpoint_summary_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies whether the Amazon OpenSearch Service domain publishes the
    # OpenSearch application and slow logs to Amazon CloudWatch. For more
    # information, see [Monitoring OpenSearch logs with Amazon CloudWatch
    # Logs][1].
    #
    # <note markdown="1"> After you enable log publishing, you still have to enable the
    # collection of slow logs using the OpenSearch REST API.
    #
    #  </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createdomain-configure-slow-logs.html
    #
    # @!attribute [rw] cloud_watch_logs_log_group_arn
    #   The Amazon Resource Name (ARN) of the CloudWatch Logs group to
    #   publish logs to.
    #   @return [String]
    #
    # @!attribute [rw] enabled
    #   Whether the log should be published.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/LogPublishingOption AWS API Documentation
    #
    class LogPublishingOption < Struct.new(
      :cloud_watch_logs_log_group_arn,
      :enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configured log publishing options for the domain and their current
    # status.
    #
    # @!attribute [rw] options
    #   The log publishing options configured for the domain.
    #   @return [Hash<String,Types::LogPublishingOption>]
    #
    # @!attribute [rw] status
    #   The status of the log publishing options for the domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/LogPublishingOptionsStatus AWS API Documentation
    #
    class LogPublishingOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Credentials for the master user for a domain.
    #
    # @!attribute [rw] master_user_arn
    #   Amazon Resource Name (ARN) for the master user. Only specify if
    #   `InternalUserDatabaseEnabled` is `false`.
    #   @return [String]
    #
    # @!attribute [rw] master_user_name
    #   User name for the master user. Only specify if
    #   `InternalUserDatabaseEnabled` is `true`.
    #   @return [String]
    #
    # @!attribute [rw] master_user_password
    #   Password for the master user. Only specify if
    #   `InternalUserDatabaseEnabled` is `true`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/MasterUserOptions AWS API Documentation
    #
    class MasterUserOptions < Struct.new(
      :master_user_arn,
      :master_user_name,
      :master_user_password)
      SENSITIVE = [:master_user_name, :master_user_password]
      include Aws::Structure
    end

    # Contains error details for a migration that failed or completed with
    # errors.
    #
    # @!attribute [rw] code
    #   The error code identifying the type of failure.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/MigrationError AWS API Documentation
    #
    class MigrationError < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration options for a saved objects migration job.
    #
    # @!attribute [rw] source
    #   The data source from which to export saved objects.
    #   @return [Types::MigrationSource]
    #
    # @!attribute [rw] workspace
    #   The target workspace configuration for importing saved objects. You
    #   can specify an existing workspace or request creation of a new
    #   workspace.
    #   @return [Types::MigrationWorkspace]
    #
    # @!attribute [rw] export_options
    #   Options to filter the scope of saved objects to export from the
    #   source.
    #   @return [Types::ExportOptions]
    #
    # @!attribute [rw] conflict_resolution
    #   The strategy for resolving conflicts when saved objects already
    #   exist in the target workspace. Valid values are `CREATE_NEW_COPIES`,
    #   which creates new objects with unique IDs, and `overwrite`, which
    #   replaces existing objects.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/MigrationOptions AWS API Documentation
    #
    class MigrationOptions < Struct.new(
      :source,
      :workspace,
      :export_options,
      :conflict_resolution)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source configuration for a migration, specifying the data source
    # from which to export saved objects.
    #
    # @!attribute [rw] datasource_arn
    #   The Amazon Resource Name (ARN) of the data source to migrate saved
    #   objects from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/MigrationSource AWS API Documentation
    #
    class MigrationSource < Struct.new(
      :datasource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a migration job, including its status and progress.
    #
    # @!attribute [rw] migration_id
    #   The unique identifier of the migration job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the migration job.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch application associated with
    #   the migration.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source configuration for the migration.
    #   @return [Types::MigrationSource]
    #
    # @!attribute [rw] exported_count
    #   The number of saved objects exported from the source data source.
    #   @return [Integer]
    #
    # @!attribute [rw] imported_count
    #   The number of saved objects successfully imported into the target
    #   workspace.
    #   @return [Integer]
    #
    # @!attribute [rw] error
    #   Error details if the migration failed or completed with errors.
    #   @return [Types::MigrationError]
    #
    # @!attribute [rw] created_at
    #   The date and time when the migration job was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the migration job was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/MigrationSummary AWS API Documentation
    #
    class MigrationSummary < Struct.new(
      :migration_id,
      :status,
      :application_id,
      :source,
      :exported_count,
      :imported_count,
      :error,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The target workspace configuration for a migration. You can specify an
    # existing workspace by ID or request creation of a new workspace.
    #
    # @!attribute [rw] workspace_id
    #   The unique identifier of an existing workspace to use as the
    #   migration target. Specify either this parameter or
    #   `createWorkspace`.
    #   @return [String]
    #
    # @!attribute [rw] create_workspace
    #   Specifies whether to create a new workspace as the migration target.
    #   If `true`, you must also specify `name`.
    #   @return [Boolean]
    #
    # @!attribute [rw] name
    #   The name of the new workspace to create. Required when
    #   `createWorkspace` is `true`.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the new workspace to create.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/MigrationWorkspace AWS API Documentation
    #
    class MigrationWorkspace < Struct.new(
      :workspace_id,
      :create_workspace,
      :name,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the domain properties that are currently being
    # modified.
    #
    # @!attribute [rw] name
    #   The name of the property that is currently being modified.
    #   @return [String]
    #
    # @!attribute [rw] active_value
    #   The current value of the domain property that is being modified.
    #   @return [String]
    #
    # @!attribute [rw] pending_value
    #   The value that the property that is currently being modified will
    #   eventually have.
    #   @return [String]
    #
    # @!attribute [rw] value_type
    #   The type of value that is currently being modified. Properties can
    #   have two types:
    #
    #   * `PLAIN_TEXT`: Contain direct values such as "1", "True", or
    #     "c5.large.search".
    #
    #   * `STRINGIFIED_JSON`: Contain content in JSON format, such as
    #     \{"Enabled":"True"}".
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ModifyingProperties AWS API Documentation
    #
    class ModifyingProperties < Struct.new(
      :name,
      :active_value,
      :pending_value,
      :value_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for parameters required to enable the natural language query
    # generation feature.
    #
    # @!attribute [rw] desired_state
    #   The desired state of the natural language query generation feature.
    #   Valid values are ENABLED and DISABLED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/NaturalLanguageQueryGenerationOptionsInput AWS API Documentation
    #
    class NaturalLanguageQueryGenerationOptionsInput < Struct.new(
      :desired_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for parameters representing the state of the natural
    # language query generation feature on the specified domain.
    #
    # @!attribute [rw] desired_state
    #   The desired state of the natural language query generation feature.
    #   Valid values are ENABLED and DISABLED.
    #   @return [String]
    #
    # @!attribute [rw] current_state
    #   The current state of the natural language query generation feature,
    #   indicating completion, in progress, or failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/NaturalLanguageQueryGenerationOptionsOutput AWS API Documentation
    #
    class NaturalLanguageQueryGenerationOptionsOutput < Struct.new(
      :desired_state,
      :current_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration options for defining the setup of any node type within
    # the cluster.
    #
    # @!attribute [rw] enabled
    #   A boolean value indicating whether a specific node type is active or
    #   inactive.
    #   @return [Boolean]
    #
    # @!attribute [rw] type
    #   The instance type of a particular node within the cluster.
    #   @return [String]
    #
    # @!attribute [rw] count
    #   The number of nodes of a specific type within the cluster.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/NodeConfig AWS API Documentation
    #
    class NodeConfig < Struct.new(
      :enabled,
      :type,
      :count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration settings for defining the node type within a cluster.
    #
    # @!attribute [rw] node_type
    #   Defines the type of node, such as coordinating nodes.
    #   @return [String]
    #
    # @!attribute [rw] node_config
    #   Configuration options for defining the setup of any node type.
    #   @return [Types::NodeConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/NodeOption AWS API Documentation
    #
    class NodeOption < Struct.new(
      :node_type,
      :node_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # Enables or disables node-to-node encryption. For more information, see
    # [Node-to-node encryption for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/ntn.html
    #
    # @!attribute [rw] enabled
    #   True to enable node-to-node encryption.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/NodeToNodeEncryptionOptions AWS API Documentation
    #
    class NodeToNodeEncryptionOptions < Struct.new(
      :enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Status of the node-to-node encryption options for the specified
    # domain.
    #
    # @!attribute [rw] options
    #   The node-to-node encryption options for the specified domain.
    #   @return [Types::NodeToNodeEncryptionOptions]
    #
    # @!attribute [rw] status
    #   The status of the node-to-node encryption options for the specified
    #   domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/NodeToNodeEncryptionOptionsStatus AWS API Documentation
    #
    class NodeToNodeEncryptionOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A custom 10-hour, low-traffic window during which OpenSearch Service
    # can perform mandatory configuration changes on the domain. These
    # actions can include scheduled service software updates and blue/green
    # Auto-Tune enhancements. OpenSearch Service will schedule these actions
    # during the window that you specify.
    #
    # If you don't specify a window start time, it defaults to 10:00 P.M.
    # local time.
    #
    # For more information, see [Defining off-peak maintenance windows for
    # Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html
    #
    # @!attribute [rw] window_start_time
    #   A custom start time for the off-peak window, in Coordinated
    #   Universal Time (UTC). The window length will always be 10 hours, so
    #   you can't specify an end time. For example, if you specify 11:00
    #   P.M. UTC as a start time, the end time will automatically be set to
    #   9:00 A.M.
    #   @return [Types::WindowStartTime]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/OffPeakWindow AWS API Documentation
    #
    class OffPeakWindow < Struct.new(
      :window_start_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for a domain's [off-peak window][1], during which OpenSearch
    # Service can perform mandatory configuration changes on the domain.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html
    #
    # @!attribute [rw] enabled
    #   Whether to enable an off-peak window.
    #
    #   This option is only available when modifying a domain created prior
    #   to February 16, 2023, not when creating a new domain. All domains
    #   created after this date have the off-peak window enabled by default.
    #   You can't disable the off-peak window after it's enabled for a
    #   domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] off_peak_window
    #   Off-peak window settings for the domain.
    #   @return [Types::OffPeakWindow]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/OffPeakWindowOptions AWS API Documentation
    #
    class OffPeakWindowOptions < Struct.new(
      :enabled,
      :off_peak_window)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of [off-peak window][1] options for a domain.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html
    #
    # @!attribute [rw] options
    #   The domain's off-peak window configuration.
    #   @return [Types::OffPeakWindowOptions]
    #
    # @!attribute [rw] status
    #   The current status of off-peak window options.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/OffPeakWindowOptionsStatus AWS API Documentation
    #
    class OffPeakWindowOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Provides the current status of an entity.
    #
    # @!attribute [rw] creation_date
    #   The timestamp when the entity was created.
    #   @return [Time]
    #
    # @!attribute [rw] update_date
    #   The timestamp of the last time the entity was updated.
    #   @return [Time]
    #
    # @!attribute [rw] update_version
    #   The latest version of the entity.
    #   @return [Integer]
    #
    # @!attribute [rw] state
    #   The state of the entity.
    #   @return [String]
    #
    # @!attribute [rw] pending_deletion
    #   Indicates whether the entity is being deleted.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/OptionStatus AWS API Documentation
    #
    class OptionStatus < Struct.new(
      :creation_date,
      :update_date,
      :update_version,
      :state,
      :pending_deletion)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies details about an outbound cross-cluster connection.
    #
    # @!attribute [rw] local_domain_info
    #   Information about the source (local) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] remote_domain_info
    #   Information about the destination (remote) domain.
    #   @return [Types::DomainInformationContainer]
    #
    # @!attribute [rw] connection_id
    #   Unique identifier of the connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_alias
    #   Name of the connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_status
    #   Status of the connection.
    #   @return [Types::OutboundConnectionStatus]
    #
    # @!attribute [rw] connection_mode
    #   The connection mode.
    #   @return [String]
    #
    # @!attribute [rw] connection_properties
    #   Properties for the outbound connection.
    #   @return [Types::ConnectionProperties]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/OutboundConnection AWS API Documentation
    #
    class OutboundConnection < Struct.new(
      :local_domain_info,
      :remote_domain_info,
      :connection_id,
      :connection_alias,
      :connection_status,
      :connection_mode,
      :connection_properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of an outbound cross-cluster connection.
    #
    # @!attribute [rw] status_code
    #   The status code for the outbound connection. Can be one of the
    #   following:
    #
    #   * **VALIDATING** - The outbound connection request is being
    #     validated.
    #
    #   * **VALIDATION\_FAILED** - Validation failed for the connection
    #     request.
    #
    #   * **PENDING\_ACCEPTANCE**: Outbound connection request is validated
    #     and is not yet accepted by the remote domain owner.
    #
    #   * **APPROVED** - Outbound connection has been approved by the remote
    #     domain owner for getting provisioned.
    #
    #   * **PROVISIONING** - Outbound connection request is in process.
    #
    #   * **ACTIVE** - Outbound connection is active and ready to use.
    #
    #   * **REJECTING** - Outbound connection rejection by remote domain
    #     owner is in progress.
    #
    #   * **REJECTED** - Outbound connection request is rejected by remote
    #     domain owner.
    #
    #   * **DELETING** - Outbound connection deletion is in progress.
    #
    #   * **DELETED** - Outbound connection is deleted and can no longer be
    #     used.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   Verbose information for the outbound connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/OutboundConnectionStatus AWS API Documentation
    #
    class OutboundConnectionStatus < Struct.new(
      :status_code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for associating a package with a domain.
    #
    # @!attribute [rw] key_store_access_option
    #   The configuration parameters to enable accessing the key store
    #   required by the package.
    #   @return [Types::KeyStoreAccessOption]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageAssociationConfiguration AWS API Documentation
    #
    class PackageAssociationConfiguration < Struct.new(
      :key_store_access_option)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration parameters for a package.
    #
    # @!attribute [rw] license_requirement
    #   The license requirements for the package.
    #   @return [String]
    #
    # @!attribute [rw] license_filepath
    #   The relative file path for the license associated with the package.
    #   @return [String]
    #
    # @!attribute [rw] configuration_requirement
    #   The configuration requirements for the package.
    #   @return [String]
    #
    # @!attribute [rw] requires_restart_for_configuration_update
    #   This indicates whether a B/G deployment is required for updating the
    #   configuration that the plugin is prerequisite for.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageConfiguration AWS API Documentation
    #
    class PackageConfiguration < Struct.new(
      :license_requirement,
      :license_filepath,
      :configuration_requirement,
      :requires_restart_for_configuration_update)
      SENSITIVE = []
      include Aws::Structure
    end

    # Basic information about a package.
    #
    # @!attribute [rw] package_id
    #   The unique identifier of the package.
    #   @return [String]
    #
    # @!attribute [rw] package_name
    #   The user-specified name of the package.
    #   @return [String]
    #
    # @!attribute [rw] package_type
    #   The type of package.
    #   @return [String]
    #
    # @!attribute [rw] package_description
    #   User-specified description of the package.
    #   @return [String]
    #
    # @!attribute [rw] package_status
    #   The current status of the package. The available options are
    #   `AVAILABLE`, `COPYING`, `COPY_FAILED`, `VALIDATNG`,
    #   `VALIDATION_FAILED`, `DELETING`, and `DELETE_FAILED`.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the package was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_at
    #   Date and time when the package was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] available_package_version
    #   The package version.
    #   @return [String]
    #
    # @!attribute [rw] error_details
    #   Additional information if the package is in an error state. Null
    #   otherwise.
    #   @return [Types::ErrorDetails]
    #
    # @!attribute [rw] engine_version
    #   Version of OpenSearch or Elasticsearch, in the format
    #   Elasticsearch\_X.Y or OpenSearch\_X.Y. Defaults to the latest
    #   version of OpenSearch.
    #   @return [String]
    #
    # @!attribute [rw] available_plugin_properties
    #   If the package is a `ZIP-PLUGIN` package, additional information
    #   about plugin properties.
    #   @return [Types::PluginProperties]
    #
    # @!attribute [rw] available_package_configuration
    #   This represents the available configuration parameters for the
    #   package.
    #   @return [Types::PackageConfiguration]
    #
    # @!attribute [rw] allow_listed_user_list
    #   A list of users who are allowed to view and associate the package.
    #   This field is only visible to the owner of a package.
    #   @return [Array<String>]
    #
    # @!attribute [rw] package_owner
    #   The owner of the package who is allowed to create and update a
    #   package and add users to the package scope.
    #   @return [String]
    #
    # @!attribute [rw] package_vending_options
    #   Package Vending Options for a package.
    #   @return [Types::PackageVendingOptions]
    #
    # @!attribute [rw] package_encryption_options
    #   Encryption options for a package.
    #   @return [Types::PackageEncryptionOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageDetails AWS API Documentation
    #
    class PackageDetails < Struct.new(
      :package_id,
      :package_name,
      :package_type,
      :package_description,
      :package_status,
      :created_at,
      :last_updated_at,
      :available_package_version,
      :error_details,
      :engine_version,
      :available_plugin_properties,
      :available_package_configuration,
      :allow_listed_user_list,
      :package_owner,
      :package_vending_options,
      :package_encryption_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of a package that is associated with a domain.
    #
    # @!attribute [rw] package_id
    #   Internal ID of the package that you want to associate with a domain.
    #   @return [String]
    #
    # @!attribute [rw] prerequisite_package_id_list
    #   List of package IDs that must be linked to the domain before or
    #   simultaneously with the package association.
    #   @return [Array<String>]
    #
    # @!attribute [rw] association_configuration
    #   The configuration parameters for associating the package with a
    #   domain.
    #   @return [Types::PackageAssociationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageDetailsForAssociation AWS API Documentation
    #
    class PackageDetailsForAssociation < Struct.new(
      :package_id,
      :prerequisite_package_id_list,
      :association_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Encryption options for a package.
    #
    # @!attribute [rw] kms_key_identifier
    #   KMS key ID for encrypting the package.
    #   @return [String]
    #
    # @!attribute [rw] encryption_enabled
    #   Whether encryption is enabled for the package.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageEncryptionOptions AWS API Documentation
    #
    class PackageEncryptionOptions < Struct.new(
      :kms_key_identifier,
      :encryption_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 location to import the package from.
    #
    # @!attribute [rw] s3_bucket_name
    #   The name of the Amazon S3 bucket containing the package.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   Key (file name) of the package.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageSource AWS API Documentation
    #
    class PackageSource < Struct.new(
      :s3_bucket_name,
      :s3_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration options for determining whether a package can be made
    # available for use by other users.
    #
    # @!attribute [rw] vending_enabled
    #   Indicates whether the package vending feature is enabled, allowing
    #   the package to be used by other users.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageVendingOptions AWS API Documentation
    #
    class PackageVendingOptions < Struct.new(
      :vending_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a package version.
    #
    # @!attribute [rw] package_version
    #   The package version.
    #   @return [String]
    #
    # @!attribute [rw] commit_message
    #   A message associated with the package version when it was uploaded.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the package was created.
    #   @return [Time]
    #
    # @!attribute [rw] plugin_properties
    #   Additional information about plugin properties if the package is a
    #   `ZIP-PLUGIN` package.
    #   @return [Types::PluginProperties]
    #
    # @!attribute [rw] package_configuration
    #   The configuration details for a specific version of a package.
    #   @return [Types::PackageConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PackageVersionHistory AWS API Documentation
    #
    class PackageVersionHistory < Struct.new(
      :package_version,
      :commit_message,
      :created_at,
      :plugin_properties,
      :package_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Basic information about the plugin.
    #
    # @!attribute [rw] name
    #   The name of the plugin.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the plugin.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of the plugin.
    #   @return [String]
    #
    # @!attribute [rw] class_name
    #   The name of the class to load.
    #   @return [String]
    #
    # @!attribute [rw] uncompressed_size_in_bytes
    #   The uncompressed size of the plugin.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PluginProperties AWS API Documentation
    #
    class PluginProperties < Struct.new(
      :name,
      :description,
      :version,
      :class_name,
      :uncompressed_size_in_bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration details for a Prometheus data source that can be used
    # for direct queries.
    #
    # @!attribute [rw] role_arn
    #   The unique identifier of the IAM role that grants OpenSearch Service
    #   permission to access the specified data source.
    #   @return [String]
    #
    # @!attribute [rw] workspace_arn
    #   The unique identifier of the Amazon Managed Prometheus Workspace
    #   that is associated with the specified data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PrometheusDirectQueryDataSource AWS API Documentation
    #
    class PrometheusDirectQueryDataSource < Struct.new(
      :role_arn,
      :workspace_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for request parameters to the
    # `PurchaseReservedInstanceOffering` operation.
    #
    # @!attribute [rw] reserved_instance_offering_id
    #   The ID of the Reserved Instance offering to purchase.
    #   @return [String]
    #
    # @!attribute [rw] reservation_name
    #   A customer-specified identifier to track this reservation.
    #   @return [String]
    #
    # @!attribute [rw] instance_count
    #   The number of OpenSearch instances to reserve.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PurchaseReservedInstanceOfferingRequest AWS API Documentation
    #
    class PurchaseReservedInstanceOfferingRequest < Struct.new(
      :reserved_instance_offering_id,
      :reservation_name,
      :instance_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the output of a `PurchaseReservedInstanceOffering`
    # operation.
    #
    # @!attribute [rw] reserved_instance_id
    #   The ID of the Reserved Instance offering that was purchased.
    #   @return [String]
    #
    # @!attribute [rw] reservation_name
    #   The customer-specified identifier used to track this reservation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PurchaseReservedInstanceOfferingResponse AWS API Documentation
    #
    class PurchaseReservedInstanceOfferingResponse < Struct.new(
      :reserved_instance_id,
      :reservation_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] set_as_default
    #   Set to true to set the specified ARN as the default application. Set
    #   to false to clear the default application.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PutDefaultApplicationSettingRequest AWS API Documentation
    #
    class PutDefaultApplicationSettingRequest < Struct.new(
      :application_arn,
      :set_as_default)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/PutDefaultApplicationSettingResponse AWS API Documentation
    #
    class PutDefaultApplicationSettingResponse < Struct.new(
      :application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the specific price and frequency of a recurring charges for
    # an OpenSearch Reserved Instance, or for a Reserved Instance offering.
    #
    # @!attribute [rw] recurring_charge_amount
    #   The monetary amount of the recurring charge.
    #   @return [Float]
    #
    # @!attribute [rw] recurring_charge_frequency
    #   The frequency of the recurring charge.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RecurringCharge AWS API Documentation
    #
    class RecurringCharge < Struct.new(
      :recurring_charge_amount,
      :recurring_charge_frequency)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `RegisterCapability` operation.
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch UI application to register
    #   the capability for.
    #   @return [String]
    #
    # @!attribute [rw] capability_name
    #   The name of the capability to register. Must be between 3 and 30
    #   characters and contain only alphanumeric characters and hyphens.
    #   This identifies the type of capability being enabled for the
    #   application. For registering AI Assistant capability, use
    #   `ai-capability`
    #   @return [String]
    #
    # @!attribute [rw] capability_config
    #   The configuration settings for the capability being registered. This
    #   includes capability-specific settings such as AI configuration.
    #   @return [Types::CapabilityBaseRequestConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RegisterCapabilityRequest AWS API Documentation
    #
    class RegisterCapabilityRequest < Struct.new(
      :application_id,
      :capability_name,
      :capability_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `RegisterCapability` request. Contains details about
    # the registered capability.
    #
    # @!attribute [rw] capability_name
    #   The name of the registered capability.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch UI application.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the capability. Possible values: `creating`,
    #   `create_failed`, `active`, `updating`, `update_failed`, `deleting`,
    #   `delete_failed`.
    #   @return [String]
    #
    # @!attribute [rw] capability_config
    #   The configuration settings for the registered capability.
    #   @return [Types::CapabilityBaseResponseConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RegisterCapabilityResponse AWS API Documentation
    #
    class RegisterCapabilityResponse < Struct.new(
      :capability_name,
      :application_id,
      :status,
      :capability_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `RejectInboundConnection`
    # operation.
    #
    # @!attribute [rw] connection_id
    #   The unique identifier of the inbound connection to reject.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RejectInboundConnectionRequest AWS API Documentation
    #
    class RejectInboundConnectionRequest < Struct.new(
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the output of a `RejectInboundConnection` operation.
    #
    # @!attribute [rw] connection
    #   Contains details about the rejected inbound connection.
    #   @return [Types::InboundConnection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RejectInboundConnectionResponse AWS API Documentation
    #
    class RejectInboundConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] peer_domain_arn
    #   The Amazon Resource Name (ARN) of the peer to stop replicating with.
    #   Both domains are named so that the request identifies exactly one
    #   replication relationship.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RemoveReplicationPeerRequest AWS API Documentation
    #
    class RemoveReplicationPeerRequest < Struct.new(
      :domain_name,
      :peer_domain_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain that is no longer
    #   replicating.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The state of the replication relationship. This is `PENDING_REMOVAL`
    #   while replication is being stopped.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RemoveReplicationPeerResponse AWS API Documentation
    #
    class RemoveReplicationPeerResponse < Struct.new(
      :domain_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `RemoveTags` operation.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain, data source, or
    #   application from which you want to delete the specified tags.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The list of tag keys to remove from the domain, data source, or
    #   application.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RemoveTagsRequest AWS API Documentation
    #
    class RemoveTagsRequest < Struct.new(
      :arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # A domain that another domain replicates with, and the state of that
    # relationship.
    #
    # @!attribute [rw] peer_domain_arn
    #   The Amazon Resource Name (ARN) of the peer domain.
    #   @return [String]
    #
    # @!attribute [rw] peer_role
    #   The peer's role in the relationship, either `PRIMARY` or
    #   `SECONDARY`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The state of the relationship:
    #
    #   * `PENDING_SETUP` - replication is being established.
    #
    #   * `ACTIVE` - replication is running.
    #
    #   * `SWITCHING_OVER` - a planned promotion is in progress.
    #
    #   * `FAILING_OVER` - an unplanned promotion is in progress.
    #
    #   * `PENDING_REMOVAL` - replication is being stopped.
    #
    #   * `DETACHED` - the relationship has ended.
    #
    #   * `EJECTED` - a failover promoted the other domain. The former
    #     primary keeps the data it had when it was ejected and stays
    #     read-only until you remove the peer, or discard that data and pair
    #     again.
    #
    #   * `FAILED` - setup or teardown could not complete. You can still
    #     remove the relationship.
    #
    #   A relationship that is removed successfully no longer appears in
    #   `Peers`.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   An explanation of why the relationship is in its current state, when
    #   more detail is available.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ReplicationPeer AWS API Documentation
    #
    class ReplicationPeer < Struct.new(
      :peer_domain_arn,
      :peer_role,
      :status,
      :status_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of an OpenSearch Reserved Instance.
    #
    # @!attribute [rw] reservation_name
    #   The customer-specified identifier to track this reservation.
    #   @return [String]
    #
    # @!attribute [rw] reserved_instance_id
    #   The unique identifier for the reservation.
    #   @return [String]
    #
    # @!attribute [rw] billing_subscription_id
    #   The unique identifier of the billing subscription.
    #   @return [Integer]
    #
    # @!attribute [rw] reserved_instance_offering_id
    #   The unique identifier of the Reserved Instance offering.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The OpenSearch instance type offered by theReserved Instance
    #   offering.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The date and time when the reservation was purchased.
    #   @return [Time]
    #
    # @!attribute [rw] duration
    #   The duration, in seconds, for which the OpenSearch instance is
    #   reserved.
    #   @return [Integer]
    #
    # @!attribute [rw] fixed_price
    #   The upfront fixed charge you will paid to purchase the specific
    #   Reserved Instance offering.
    #   @return [Float]
    #
    # @!attribute [rw] usage_price
    #   The hourly rate at which you're charged for the domain using this
    #   Reserved Instance.
    #   @return [Float]
    #
    # @!attribute [rw] currency_code
    #   The currency code for the offering.
    #   @return [String]
    #
    # @!attribute [rw] instance_count
    #   The number of OpenSearch instances that have been reserved.
    #   @return [Integer]
    #
    # @!attribute [rw] state
    #   The state of the Reserved Instance.
    #   @return [String]
    #
    # @!attribute [rw] payment_option
    #   The payment option as defined in the Reserved Instance offering.
    #   @return [String]
    #
    # @!attribute [rw] recurring_charges
    #   The recurring charge to your account, regardless of whether you
    #   create any domains using the Reserved Instance offering.
    #   @return [Array<Types::RecurringCharge>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ReservedInstance AWS API Documentation
    #
    class ReservedInstance < Struct.new(
      :reservation_name,
      :reserved_instance_id,
      :billing_subscription_id,
      :reserved_instance_offering_id,
      :instance_type,
      :start_time,
      :duration,
      :fixed_price,
      :usage_price,
      :currency_code,
      :instance_count,
      :state,
      :payment_option,
      :recurring_charges)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of an OpenSearch Reserved Instance offering.
    #
    # @!attribute [rw] reserved_instance_offering_id
    #   The unique identifier of the Reserved Instance offering.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The OpenSearch instance type offered by the Reserved Instance
    #   offering.
    #   @return [String]
    #
    # @!attribute [rw] duration
    #   The duration, in seconds, for which the offering will reserve the
    #   OpenSearch instance.
    #   @return [Integer]
    #
    # @!attribute [rw] fixed_price
    #   The upfront fixed charge you will pay to purchase the specific
    #   Reserved Instance offering.
    #   @return [Float]
    #
    # @!attribute [rw] usage_price
    #   The hourly rate at which you're charged for the domain using this
    #   Reserved Instance.
    #   @return [Float]
    #
    # @!attribute [rw] currency_code
    #   The currency code for the Reserved Instance offering.
    #   @return [String]
    #
    # @!attribute [rw] payment_option
    #   Payment option for the Reserved Instance offering
    #   @return [String]
    #
    # @!attribute [rw] recurring_charges
    #   The recurring charge to your account, regardless of whether you
    #   creates any domains using the offering.
    #   @return [Array<Types::RecurringCharge>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ReservedInstanceOffering AWS API Documentation
    #
    class ReservedInstanceOffering < Struct.new(
      :reserved_instance_offering_id,
      :instance_type,
      :duration,
      :fixed_price,
      :usage_price,
      :currency_code,
      :payment_option,
      :recurring_charges)
      SENSITIVE = []
      include Aws::Structure
    end

    # An exception for creating a resource that already exists.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ResourceAlreadyExistsException AWS API Documentation
    #
    class ResourceAlreadyExistsException < Aws::EmptyStructure; end

    # An exception for accessing or deleting a resource that doesn't exist.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Aws::EmptyStructure; end

    # Controls how long the cluster that you cut over from is kept after
    # cutover completes. Specify exactly one of `RetentionInHours` or
    # `RetentionAction`.
    #
    # @note RetentionOptions is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RetentionOptions is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RetentionOptions corresponding to the set member.
    #
    # @!attribute [rw] retention_in_hours
    #   The number of hours to keep the cluster that you cut over from. The
    #   retention period starts when cutover completes. The minimum is 1
    #   hour. In an `UpdateClone` response after cutover completes, this
    #   value is the number of hours remaining in the retention period,
    #   rounded up.
    #   @return [Integer]
    #
    # @!attribute [rw] retention_action
    #   Ends the retention period now. Valid only after cutover completes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RetentionOptions AWS API Documentation
    #
    class RetentionOptions < Struct.new(
      :retention_in_hours,
      :retention_action,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class RetentionInHours < RetentionOptions; end
      class RetentionAction < RetentionOptions; end
      class Unknown < RetentionOptions; end
    end

    # @!attribute [rw] domain_name
    #   The name of the OpenSearch Service domain.
    #   @return [String]
    #
    # @!attribute [rw] account
    #   The account ID to revoke access from.
    #   @return [String]
    #
    # @!attribute [rw] service
    #   The service SP to revoke access from.
    #   @return [String]
    #
    # @!attribute [rw] service_options
    #   The options for the service, including the supported Regions for the
    #   endpoint access.
    #   @return [Types::ServiceOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RevokeVpcEndpointAccessRequest AWS API Documentation
    #
    class RevokeVpcEndpointAccessRequest < Struct.new(
      :domain_name,
      :account,
      :service,
      :service_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RevokeVpcEndpointAccessResponse AWS API Documentation
    #
    class RevokeVpcEndpointAccessResponse < Aws::EmptyStructure; end

    # Details about the rollback options for a service software update.
    #
    # @!attribute [rw] current_version
    #   The current service software version on the domain.
    #   @return [String]
    #
    # @!attribute [rw] new_version
    #   The service software version that the domain will roll back to.
    #   @return [String]
    #
    # @!attribute [rw] rollback_available
    #   Whether a service software rollback is available for the domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] description
    #   A description of the rollback status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RollbackServiceSoftwareOptions AWS API Documentation
    #
    class RollbackServiceSoftwareOptions < Struct.new(
      :current_version,
      :new_version,
      :rollback_available,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the
    # `RollbackServiceSoftwareUpdate` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain to roll back the service software update on.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RollbackServiceSoftwareUpdateRequest AWS API Documentation
    #
    class RollbackServiceSoftwareUpdateRequest < Struct.new(
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains details about the rolled-back service software update.
    #
    # @!attribute [rw] rollback_service_software_options
    #   The rollback options for the service software update.
    #   @return [Types::RollbackServiceSoftwareOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/RollbackServiceSoftwareUpdateResponse AWS API Documentation
    #
    class RollbackServiceSoftwareUpdateResponse < Struct.new(
      :rollback_service_software_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the Amazon S3 Glue Data Catalog.
    #
    # @!attribute [rw] role_arn
    #   &gt;The Amazon Resource Name (ARN) for the S3 Glue Data Catalog.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/S3GlueDataCatalog AWS API Documentation
    #
    class S3GlueDataCatalog < Struct.new(
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Encryption settings for the tables in a service-managed Amazon S3
    # Tables catalog.
    #
    # @!attribute [rw] enabled
    #   Whether to encrypt the tables with the AWS KMS key specified in
    #   `KmsKeyArn`.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of the AWS KMS key to encrypt the tables with. Takes the
    #   form `arn:aws:kms:region:account-id:key/key-id`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/S3TablesEncryptionConfiguration AWS API Documentation
    #
    class S3TablesEncryptionConfiguration < Struct.new(
      :enabled,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for enabling S3 vectors engine features on the specified
    # domain.
    #
    # @!attribute [rw] enabled
    #   Enables S3 vectors engine features.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/S3VectorsEngine AWS API Documentation
    #
    class S3VectorsEngine < Struct.new(
      :enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # The SAML identity povider information.
    #
    # @!attribute [rw] metadata_content
    #   The metadata of the SAML application, in XML format.
    #   @return [String]
    #
    # @!attribute [rw] entity_id
    #   The unique entity ID of the application in the SAML identity
    #   provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SAMLIdp AWS API Documentation
    #
    class SAMLIdp < Struct.new(
      :metadata_content,
      :entity_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The SAML authentication configuration for an Amazon OpenSearch Service
    # domain.
    #
    # @!attribute [rw] enabled
    #   True to enable SAML authentication for a domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] idp
    #   The SAML Identity Provider's information.
    #   @return [Types::SAMLIdp]
    #
    # @!attribute [rw] master_user_name
    #   The SAML master user name, which is stored in the domain's internal
    #   user database.
    #   @return [String]
    #
    # @!attribute [rw] master_backend_role
    #   The backend role that the SAML master user is mapped to.
    #   @return [String]
    #
    # @!attribute [rw] subject_key
    #   Element of the SAML assertion to use for the user name. Default is
    #   `NameID`.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   Element of the SAML assertion to use for backend roles. Default is
    #   `roles`.
    #   @return [String]
    #
    # @!attribute [rw] session_timeout_minutes
    #   The duration, in minutes, after which a user session becomes
    #   inactive. Acceptable values are between 1 and 1440, and the default
    #   value is 60.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SAMLOptionsInput AWS API Documentation
    #
    class SAMLOptionsInput < Struct.new(
      :enabled,
      :idp,
      :master_user_name,
      :master_backend_role,
      :subject_key,
      :roles_key,
      :session_timeout_minutes)
      SENSITIVE = [:master_user_name]
      include Aws::Structure
    end

    # Describes the SAML application configured for the domain.
    #
    # @!attribute [rw] enabled
    #   True if SAML is enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] idp
    #   Describes the SAML identity provider's information.
    #   @return [Types::SAMLIdp]
    #
    # @!attribute [rw] subject_key
    #   The key used for matching the SAML subject attribute.
    #   @return [String]
    #
    # @!attribute [rw] roles_key
    #   The key used for matching the SAML roles attribute.
    #   @return [String]
    #
    # @!attribute [rw] session_timeout_minutes
    #   The duration, in minutes, after which a user session becomes
    #   inactive.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SAMLOptionsOutput AWS API Documentation
    #
    class SAMLOptionsOutput < Struct.new(
      :enabled,
      :idp,
      :subject_key,
      :roles_key,
      :session_timeout_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a specific saved object by its type and unique identifier.
    #
    # @!attribute [rw] type
    #   The type of the saved object, such as `dashboard`, `visualization`,
    #   `index-pattern`, `search`, or `query`.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the saved object.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SavedObjectIdentifier AWS API Documentation
    #
    class SavedObjectIdentifier < Struct.new(
      :type,
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a scheduled configuration change for an OpenSearch
    # Service domain. This actions can be a [service software update][1] or
    # a [blue/green Auto-Tune enhancement][2].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html
    # [2]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html#auto-tune-types
    #
    # @!attribute [rw] id
    #   The unique identifier of the scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of action that will be taken on the domain.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity of the action.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_time
    #   The time when the change is scheduled to happen.
    #   @return [Integer]
    #
    # @!attribute [rw] description
    #   A description of the action to be taken.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_by
    #   Whether the action was scheduled manually (`CUSTOMER`, or by
    #   OpenSearch Service automatically (`SYSTEM`).
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] mandatory
    #   Whether the action is required or optional.
    #   @return [Boolean]
    #
    # @!attribute [rw] cancellable
    #   Whether or not the scheduled action is cancellable.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ScheduledAction AWS API Documentation
    #
    class ScheduledAction < Struct.new(
      :id,
      :type,
      :severity,
      :scheduled_time,
      :description,
      :scheduled_by,
      :status,
      :mandatory,
      :cancellable)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies details about a scheduled Auto-Tune action. For more
    # information, see [Auto-Tune for Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html
    #
    # @!attribute [rw] date
    #   The date and time when the Auto-Tune action is scheduled for the
    #   domain.
    #   @return [Time]
    #
    # @!attribute [rw] action_type
    #   The type of Auto-Tune action.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   A description of the Auto-Tune action.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity of the Auto-Tune action. Valid values are `LOW`,
    #   `MEDIUM`, and `HIGH`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ScheduledAutoTuneDetails AWS API Documentation
    #
    class ScheduledAutoTuneDetails < Struct.new(
      :date,
      :action_type,
      :action,
      :severity)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration details for a Security Lake data source that can be used
    # for direct queries.
    #
    # @!attribute [rw] role_arn
    #   The unique identifier of the IAM role that grants OpenSearch Service
    #   permission to access the specified data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SecurityLakeDirectQueryDataSource AWS API Documentation
    #
    class SecurityLakeDirectQueryDataSource < Struct.new(
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for serverless vector acceleration, which provides
    # [GPU-accelerated][1] vector search capabilities for improved
    # performance on vector workloads.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/gpu-acceleration-vector-index.html
    #
    # @!attribute [rw] enabled
    #   Specifies whether serverless vector acceleration is enabled for the
    #   domain.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ServerlessVectorAcceleration AWS API Documentation
    #
    class ServerlessVectorAcceleration < Struct.new(
      :enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for an Amazon S3 Tables catalog that OpenSearch Service
    # creates and manages for the domain.
    #
    # @!attribute [rw] encryption_configuration
    #   Encryption settings for the tables in the catalog.
    #   @return [Types::S3TablesEncryptionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ServiceManagedS3TablesCatalog AWS API Documentation
    #
    class ServiceManagedS3TablesCatalog < Struct.new(
      :encryption_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for the service, such as the supported Regions.
    #
    # @!attribute [rw] supported_regions
    #   The list of supported Regions for the service.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ServiceOptions AWS API Documentation
    #
    class ServiceOptions < Struct.new(
      :supported_regions)
      SENSITIVE = []
      include Aws::Structure
    end

    # An exception for when a request would cause a service quota to be
    # exceeded.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Aws::EmptyStructure; end

    # The current status of the service software for an Amazon OpenSearch
    # Service domain. For more information, see [Service software updates in
    # Amazon OpenSearch Service][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html
    #
    # @!attribute [rw] current_version
    #   The current service software version present on the domain.
    #   @return [String]
    #
    # @!attribute [rw] new_version
    #   The new service software version, if one is available.
    #   @return [String]
    #
    # @!attribute [rw] update_available
    #   True if you're able to update your service software version. False
    #   if you can't update your service software version.
    #   @return [Boolean]
    #
    # @!attribute [rw] cancellable
    #   True if you're able to cancel your service software version update.
    #   False if you can't cancel your service software update.
    #   @return [Boolean]
    #
    # @!attribute [rw] update_status
    #   The status of your service software update.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the service software update status.
    #   @return [String]
    #
    # @!attribute [rw] automated_update_date
    #   The timestamp, in Epoch time, until which you can manually request a
    #   service software update. After this date, we automatically update
    #   your service software.
    #   @return [Time]
    #
    # @!attribute [rw] optional_deployment
    #   True if a service software is never automatically updated. False if
    #   a service software is automatically updated after the automated
    #   update date.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ServiceSoftwareOptions AWS API Documentation
    #
    class ServiceSoftwareOptions < Struct.new(
      :current_version,
      :new_version,
      :update_available,
      :cancellable,
      :update_status,
      :description,
      :automated_update_date,
      :optional_deployment)
      SENSITIVE = []
      include Aws::Structure
    end

    # An exception for attempting to schedule a domain action during an
    # unavailable time slot.
    #
    # @!attribute [rw] slot_suggestions
    #   Alternate time slots during which OpenSearch Service has available
    #   capacity to schedule a domain action.
    #   @return [Array<Integer>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SlotNotAvailableException AWS API Documentation
    #
    class SlotNotAvailableException < Struct.new(
      :slot_suggestions)
      SENSITIVE = []
      include Aws::Structure
    end

    # The time, in UTC format, when OpenSearch Service takes a daily
    # automated snapshot of the specified domain. Default is `0` hours.
    #
    # @!attribute [rw] automated_snapshot_start_hour
    #   The time, in UTC format, when OpenSearch Service takes a daily
    #   automated snapshot of the specified domain. Default is `0` hours.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SnapshotOptions AWS API Documentation
    #
    class SnapshotOptions < Struct.new(
      :automated_snapshot_start_hour)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for information about a daily automated snapshot for an
    # OpenSearch Service domain.
    #
    # @!attribute [rw] options
    #   The daily snapshot options specified for the domain.
    #   @return [Types::SnapshotOptions]
    #
    # @!attribute [rw] status
    #   The status of a daily automated snapshot.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SnapshotOptionsStatus AWS API Documentation
    #
    class SnapshotOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for configuring service software updates for a domain.
    #
    # @!attribute [rw] auto_software_update_enabled
    #   Whether automatic service software updates are enabled for the
    #   domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] use_latest_service_software_for_blue_green
    #   Whether the domain should use the latest service software version
    #   during a blue/green deployment. If enabled, the domain will
    #   automatically use the latest available service software when a
    #   blue/green deployment is triggered.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SoftwareUpdateOptions AWS API Documentation
    #
    class SoftwareUpdateOptions < Struct.new(
      :auto_software_update_enabled,
      :use_latest_service_software_for_blue_green)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of the service software options for a domain.
    #
    # @!attribute [rw] options
    #   The service software update options for a domain.
    #   @return [Types::SoftwareUpdateOptions]
    #
    # @!attribute [rw] status
    #   The status of service software update options, including creation
    #   date and last updated date.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SoftwareUpdateOptionsStatus AWS API Documentation
    #
    class SoftwareUpdateOptionsStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `StartDomainMaintenance`
    # operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The name of the action.
    #   @return [String]
    #
    # @!attribute [rw] node_id
    #   The ID of the data node.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StartDomainMaintenanceRequest AWS API Documentation
    #
    class StartDomainMaintenanceRequest < Struct.new(
      :domain_name,
      :action,
      :node_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `StartDomainMaintenance` request that information
    # about the requested action.
    #
    # @!attribute [rw] maintenance_id
    #   The request ID of requested action.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StartDomainMaintenanceResponse AWS API Documentation
    #
    class StartDomainMaintenanceResponse < Struct.new(
      :maintenance_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_id
    #   The unique identifier of the OpenSearch application to migrate saved
    #   objects into.
    #   @return [String]
    #
    # @!attribute [rw] migration_options
    #   The configuration options for the migration, including the source
    #   data source, target workspace, export filters, and conflict
    #   resolution strategy.
    #   @return [Types::MigrationOptions]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, Amazon OpenSearch Service ignores the request but does not
    #   return an error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StartMigrationRequest AWS API Documentation
    #
    class StartMigrationRequest < Struct.new(
      :application_id,
      :migration_options,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] migration_id
    #   The unique identifier of the migration job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The initial status of the migration job. The status is `PENDING`
    #   when a migration is first created.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StartMigrationResponse AWS API Documentation
    #
    class StartMigrationResponse < Struct.new(
      :migration_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the
    # `StartServiceSoftwareUpdate` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that you want to update to the latest service
    #   software.
    #   @return [String]
    #
    # @!attribute [rw] schedule_at
    #   When to start the service software update.
    #
    #   * `NOW` - Immediately schedules the update to happen in the current
    #     hour if there's capacity available.
    #
    #   * `TIMESTAMP` - Lets you specify a custom date and time to apply the
    #     update. If you specify this value, you must also provide a value
    #     for `DesiredStartTime`.
    #
    #   * `OFF_PEAK_WINDOW` - Marks the update to be picked up during an
    #     upcoming off-peak window. There's no guarantee that the update
    #     will happen during the next immediate window. Depending on
    #     capacity, it might happen in subsequent days.
    #
    #   Default: `NOW` if you don't specify a value for `DesiredStartTime`,
    #   and `TIMESTAMP` if you do.
    #   @return [String]
    #
    # @!attribute [rw] desired_start_time
    #   The Epoch timestamp when you want the service software update to
    #   start. You only need to specify this parameter if you set
    #   `ScheduleAt` to `TIMESTAMP`.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StartServiceSoftwareUpdateRequest AWS API Documentation
    #
    class StartServiceSoftwareUpdateRequest < Struct.new(
      :domain_name,
      :schedule_at,
      :desired_start_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the output of a `StartServiceSoftwareUpdate` operation.
    # Contains the status of the update.
    #
    # @!attribute [rw] service_software_options
    #   The current status of the OpenSearch Service software update.
    #   @return [Types::ServiceSoftwareOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StartServiceSoftwareUpdateResponse AWS API Documentation
    #
    class StartServiceSoftwareUpdateResponse < Struct.new(
      :service_software_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of storage types for an Amazon OpenSearch Service domain that
    # are available for a given intance type.
    #
    # @!attribute [rw] storage_type_name
    #   The name of the storage type.
    #   @return [String]
    #
    # @!attribute [rw] storage_sub_type_name
    #   The storage sub-type, such as `gp3` or `io1`.
    #   @return [String]
    #
    # @!attribute [rw] storage_type_limits
    #   Limits that are applicable for the given storage type.
    #   @return [Array<Types::StorageTypeLimit>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StorageType AWS API Documentation
    #
    class StorageType < Struct.new(
      :storage_type_name,
      :storage_sub_type_name,
      :storage_type_limits)
      SENSITIVE = []
      include Aws::Structure
    end

    # Limits that are applicable for the given Amazon OpenSearch Service
    # storage type.
    #
    # @!attribute [rw] limit_name
    #   Name of storage limits that are applicable for the given storage
    #   type. If `StorageType` is `ebs`, the following options are
    #   available:
    #
    #   * **MinimumVolumeSize** - Minimum volume size that is available for
    #     the given storage type. Can be empty if not applicable.
    #
    #   * **MaximumVolumeSize** - Maximum volume size that is available for
    #     the given storage type. Can be empty if not applicable.
    #
    #   * **MaximumIops** - Maximum amount of IOPS that is available for the
    #     given the storage type. Can be empty if not applicable.
    #
    #   * **MinimumIops** - Minimum amount of IOPS that is available for the
    #     given the storage type. Can be empty if not applicable.
    #
    #   * **MaximumThroughput** - Maximum amount of throughput that is
    #     available for the given the storage type. Can be empty if not
    #     applicable.
    #
    #   * **MinimumThroughput** - Minimum amount of throughput that is
    #     available for the given the storage type. Can be empty if not
    #     applicable.
    #   @return [String]
    #
    # @!attribute [rw] limit_values
    #   The limit values.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/StorageTypeLimit AWS API Documentation
    #
    class StorageTypeLimit < Struct.new(
      :limit_name,
      :limit_values)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] peer_domain_arn
    #   The Amazon Resource Name (ARN) of the relationship's current
    #   primary. The request is rejected if this domain is no longer the
    #   peer of the domain you are calling.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SwitchoverReplicationRequest AWS API Documentation
    #
    class SwitchoverReplicationRequest < Struct.new(
      :domain_name,
      :peer_domain_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain being promoted.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The state of the replication relationship. This is `SWITCHING_OVER`
    #   while the promotion is in progress.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/SwitchoverReplicationResponse AWS API Documentation
    #
    class SwitchoverReplicationResponse < Struct.new(
      :domain_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A tag (key-value pair) for an Amazon OpenSearch Service resource.
    #
    # @!attribute [rw] key
    #   The tag key. Tag keys must be unique for the domain to which they
    #   are attached.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value assigned to the corresponding tag key. Tag values can be
    #   null and don't have to be unique in a tag set. For example, you can
    #   have a key value pair in a tag set of `project : Trinity` and
    #   `cost-center : Trinity`
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied due to request throttling. Reduce the frequency
    # of your requests and try again.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Aws::EmptyStructure; end

    # The split of search traffic between the primary and cloned clusters.
    #
    # @!attribute [rw] primary_read_traffic_percent
    #   The percentage of search traffic sent to the primary cluster.
    #   @return [Integer]
    #
    # @!attribute [rw] clone_read_traffic_percent
    #   The percentage of search traffic sent to the cloned cluster.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/TrafficPercents AWS API Documentation
    #
    class TrafficPercents < Struct.new(
      :primary_read_traffic_percent,
      :clone_read_traffic_percent)
      SENSITIVE = []
      include Aws::Structure
    end

    # The traffic split and status for a cloned blue/green upgrade.
    #
    # @!attribute [rw] current
    #   The traffic split currently in effect.
    #   @return [Types::TrafficPercents]
    #
    # @!attribute [rw] target
    #   The requested traffic split.
    #   @return [Types::TrafficPercents]
    #
    # @!attribute [rw] status
    #   The status of the traffic shift.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/TrafficSplitOptions AWS API Documentation
    #
    class TrafficSplitOptions < Struct.new(
      :current,
      :target,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The traffic shift to perform for a cloned blue/green upgrade.
    #
    # @!attribute [rw] strategy
    #   The traffic shifting strategy. The only valid value is
    #   `ShiftReadTrafficPercent`.
    #   @return [String]
    #
    # @!attribute [rw] clone_read_traffic_percent
    #   The percentage of search traffic, from 0 to 100, to send to the
    #   cloned cluster. The rest goes to the primary cluster.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/TrafficSplitRequestOptions AWS API Documentation
    #
    class TrafficSplitRequestOptions < Struct.new(
      :strategy,
      :clone_read_traffic_percent)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier for the OpenSearch application to be updated.
    #   @return [String]
    #
    # @!attribute [rw] data_sources
    #   The data sources to associate with the OpenSearch application.
    #   @return [Array<Types::DataSource>]
    #
    # @!attribute [rw] app_configs
    #   The configuration settings to modify for the OpenSearch application.
    #   @return [Array<Types::AppConfig>]
    #
    # @!attribute [rw] iam_identity_center_options
    #   Configuration settings for integrating IAM Identity Center with the
    #   OpenSearch application.
    #   @return [Types::IamIdentityCenterOptionsInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateApplicationRequest AWS API Documentation
    #
    class UpdateApplicationRequest < Struct.new(
      :id,
      :data_sources,
      :app_configs,
      :iam_identity_center_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The unique identifier of the updated OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the updated OpenSearch application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the domain. See [Identifiers for
    #   IAM Entities ][1] in *Using Amazon Web Services Identity and Access
    #   Management* for more information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/index.html
    #   @return [String]
    #
    # @!attribute [rw] data_sources
    #   The data sources associated with the updated OpenSearch application.
    #   @return [Array<Types::DataSource>]
    #
    # @!attribute [rw] iam_identity_center_options
    #   The IAM Identity Center configuration for the updated OpenSearch
    #   application.
    #   @return [Types::IamIdentityCenterOptions]
    #
    # @!attribute [rw] app_configs
    #   The configuration settings for the updated OpenSearch application.
    #   @return [Array<Types::AppConfig>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the OpenSearch application was originally
    #   created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_at
    #   The timestamp when the OpenSearch application was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateApplicationResponse AWS API Documentation
    #
    class UpdateApplicationResponse < Struct.new(
      :id,
      :name,
      :arn,
      :data_sources,
      :iam_identity_center_options,
      :app_configs,
      :created_at,
      :last_updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `UpdateClone` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that has a cloned blue/green upgrade in
    #   progress.
    #   @return [String]
    #
    # @!attribute [rw] traffic_split_options
    #   Shifts a percentage of search traffic from the primary cluster to
    #   the cloned cluster.
    #   @return [Types::TrafficSplitRequestOptions]
    #
    # @!attribute [rw] cutover_options
    #   Cuts the domain over to the cloned cluster or back to the primary
    #   cluster.
    #   @return [Types::CutoverRequestOptions]
    #
    # @!attribute [rw] retention_options
    #   Changes the retention period, or ends it after cutover completes.
    #   @return [Types::RetentionOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateCloneRequest AWS API Documentation
    #
    class UpdateCloneRequest < Struct.new(
      :domain_name,
      :traffic_split_options,
      :cutover_options,
      :retention_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `UpdateClone` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] change_id
    #   The unique identifier of the configuration change. Use it with
    #   `DescribeDomainChangeProgress` to track the change.
    #   @return [String]
    #
    # @!attribute [rw] cutover_options
    #   The requested cutover target and the status of the cutover.
    #   @return [Types::CutoverOptions]
    #
    # @!attribute [rw] traffic_split_options
    #   The current and requested traffic split, and the status of the
    #   traffic shift.
    #   @return [Types::TrafficSplitOptions]
    #
    # @!attribute [rw] retention_options
    #   The retention settings for the upgrade.
    #   @return [Types::RetentionOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateCloneResponse AWS API Documentation
    #
    class UpdateCloneResponse < Struct.new(
      :domain_name,
      :change_id,
      :cutover_options,
      :traffic_split_options,
      :retention_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the parameters to the `UpdateDataSource` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the data source to modify.
    #   @return [String]
    #
    # @!attribute [rw] data_source_type
    #   The type of data source.
    #   @return [Types::DataSourceType]
    #
    # @!attribute [rw] description
    #   A new description of the data source.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the data source update.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateDataSourceRequest AWS API Documentation
    #
    class UpdateDataSourceRequest < Struct.new(
      :domain_name,
      :name,
      :data_source_type,
      :description,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of an `UpdateDataSource` operation.
    #
    # @!attribute [rw] message
    #   A message associated with the updated data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateDataSourceResponse AWS API Documentation
    #
    class UpdateDataSourceResponse < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_source_name
    #   A unique, user-defined label to identify the data source within your
    #   OpenSearch Service environment.
    #   @return [String]
    #
    # @!attribute [rw] data_source_type
    #   The supported Amazon Web Services service that you want to use as
    #   the source for direct queries in OpenSearch Service.
    #   @return [Types::DirectQueryDataSourceType]
    #
    # @!attribute [rw] description
    #   An optional text field for providing additional context and details
    #   about the data source.
    #   @return [String]
    #
    # @!attribute [rw] open_search_arns
    #   An optional list of Amazon Resource Names (ARNs) for the OpenSearch
    #   collections that are associated with the direct query data source.
    #   This field is required for CloudWatchLogs and SecurityLake
    #   datasource types.
    #   @return [Array<String>]
    #
    # @!attribute [rw] data_source_access_policy
    #   An optional IAM access policy document that defines the updated
    #   permissions for accessing the direct query data source. The policy
    #   document must be in valid JSON format and follow IAM policy syntax.
    #   If not specified, the existing access policy if present remains
    #   unchanged.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateDirectQueryDataSourceRequest AWS API Documentation
    #
    class UpdateDirectQueryDataSourceRequest < Struct.new(
      :data_source_name,
      :data_source_type,
      :description,
      :open_search_arns,
      :data_source_access_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_source_arn
    #   The unique, system-generated identifier that represents the data
    #   source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateDirectQueryDataSourceResponse AWS API Documentation
    #
    class UpdateDirectQueryDataSourceResponse < Struct.new(
      :data_source_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `UpdateDomain` operation.
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that you're updating.
    #   @return [String]
    #
    # @!attribute [rw] cluster_config
    #   Changes that you want to make to the cluster configuration, such as
    #   the instance type and number of EC2 instances.
    #   @return [Types::ClusterConfig]
    #
    # @!attribute [rw] ebs_options
    #   The type and size of the EBS volume to attach to instances in the
    #   domain.
    #   @return [Types::EBSOptions]
    #
    # @!attribute [rw] snapshot_options
    #   Option to set the time, in UTC format, for the daily automated
    #   snapshot. Default value is `0` hours.
    #   @return [Types::SnapshotOptions]
    #
    # @!attribute [rw] vpc_options
    #   Options to specify the subnets and security groups for a VPC
    #   endpoint. For more information, see [Launching your Amazon
    #   OpenSearch Service domains using a VPC][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html
    #   @return [Types::VPCOptions]
    #
    # @!attribute [rw] cognito_options
    #   Key-value pairs to configure Amazon Cognito authentication for
    #   OpenSearch Dashboards.
    #   @return [Types::CognitoOptions]
    #
    # @!attribute [rw] advanced_options
    #   Key-value pairs to specify advanced configuration options. The
    #   following key-value pairs are supported:
    #
    #   * `"rest.action.multi.allow_explicit_index": "true" | "false"` -
    #     Note the use of a string rather than a boolean. Specifies whether
    #     explicit references to indexes are allowed inside the body of HTTP
    #     requests. If you want to configure access policies for domain
    #     sub-resources, such as specific indexes and domain APIs, you must
    #     disable this property. Default is true.
    #
    #   * `"indices.fielddata.cache.size": "80" ` - Note the use of a string
    #     rather than a boolean. Specifies the percentage of heap space
    #     allocated to field data. Default is unbounded.
    #
    #   * `"indices.query.bool.max_clause_count": "1024"` - Note the use of
    #     a string rather than a boolean. Specifies the maximum number of
    #     clauses allowed in a Lucene boolean query. Default is 1,024.
    #     Queries with more than the permitted number of clauses result in a
    #     `TooManyClauses` error.
    #
    #   For more information, see [Advanced cluster parameters][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] access_policies
    #   Identity and Access Management (IAM) access policy as a
    #   JSON-formatted string.
    #   @return [String]
    #
    # @!attribute [rw] ip_address_type
    #   Specify either dual stack or IPv4 as your IP address type. Dual
    #   stack allows you to share domain resources across IPv4 and IPv6
    #   address types, and is the recommended option. If your IP address
    #   type is currently set to dual stack, you can't change it.
    #   @return [String]
    #
    # @!attribute [rw] log_publishing_options
    #   Options to publish OpenSearch logs to Amazon CloudWatch Logs.
    #   @return [Hash<String,Types::LogPublishingOption>]
    #
    # @!attribute [rw] catalog_options
    #   Options for publishing the domain's data to a data catalog, such as
    #   a service-managed Amazon S3 Tables catalog.
    #   @return [Types::CatalogOptions]
    #
    # @!attribute [rw] encryption_at_rest_options
    #   Encryption at rest options for the domain.
    #   @return [Types::EncryptionAtRestOptions]
    #
    # @!attribute [rw] domain_endpoint_options
    #   Additional options for the domain endpoint, such as whether to
    #   require HTTPS for all traffic.
    #   @return [Types::DomainEndpointOptions]
    #
    # @!attribute [rw] node_to_node_encryption_options
    #   Node-to-node encryption options for the domain.
    #   @return [Types::NodeToNodeEncryptionOptions]
    #
    # @!attribute [rw] advanced_security_options
    #   Options for fine-grained access control.
    #   @return [Types::AdvancedSecurityOptionsInput]
    #
    # @!attribute [rw] identity_center_options
    #   Configuration settings for enabling and managing IAM Identity
    #   Center.
    #   @return [Types::IdentityCenterOptionsInput]
    #
    # @!attribute [rw] auto_tune_options
    #   Options for Auto-Tune.
    #   @return [Types::AutoTuneOptions]
    #
    # @!attribute [rw] dry_run
    #   This flag, when set to True, specifies whether the `UpdateDomain`
    #   request should return the results of a dry run analysis without
    #   actually applying the change. A dry run determines what type of
    #   deployment the update will cause.
    #   @return [Boolean]
    #
    # @!attribute [rw] dry_run_mode
    #   The type of dry run to perform.
    #
    #   * `Basic` only returns the type of deployment (blue/green or
    #     dynamic) that the update will cause.
    #
    #   * `Verbose` runs an additional check to validate the changes you're
    #     making. For more information, see [Validating a domain update][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes#validation-check
    #   @return [String]
    #
    # @!attribute [rw] off_peak_window_options
    #   Off-peak window options for the domain.
    #   @return [Types::OffPeakWindowOptions]
    #
    # @!attribute [rw] software_update_options
    #   Service software update options for the domain.
    #   @return [Types::SoftwareUpdateOptions]
    #
    # @!attribute [rw] aiml_options
    #   Options for all machine learning features for the specified domain.
    #   @return [Types::AIMLOptionsInput]
    #
    # @!attribute [rw] deployment_strategy_options
    #   Specifies the deployment strategy options for the domain.
    #   @return [Types::DeploymentStrategyOptions]
    #
    # @!attribute [rw] automated_snapshot_pause_options
    #   Specifies the automated snapshot pause options for the domain.
    #
    #   Suspending snapshots reduces data protection. You cannot restore
    #   your domain to points in time when snapshots are suspended. Use this
    #   feature only for short-term operational needs such as migrations or
    #   maintenance windows.
    #
    #   Maximum suspension duration: 3 days.
    #   @return [Types::AutomatedSnapshotPauseRequestOptions]
    #
    # @!attribute [rw] use_case
    #   The primary use case for the domain. For valid values, see
    #   `DomainUseCase`.
    #   @return [String]
    #
    # @!attribute [rw] engine_mode
    #   The engine mode for the domain. The engine mode can't be changed
    #   after the domain is created. For valid values, see `EngineMode`.
    #   @return [String]
    #
    # @!attribute [rw] accepted_warnings
    #   A list of advisory warning codes to accept for this configuration
    #   change. By default, any advisory warning blocks the change. Include
    #   the code of each warning you want to accept so the change can
    #   proceed. You can find warning codes in the `ValidationFailures` list
    #   returned by `DescribeDomainChangeProgress` and
    #   `DescribeDryRunProgress`. Critical validation failures cannot be
    #   accepted and always block the change. If you omit this parameter or
    #   pass an empty list, all warnings block the change. For more
    #   information, see [Validating a domain update][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes#validation-check
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateDomainConfigRequest AWS API Documentation
    #
    class UpdateDomainConfigRequest < Struct.new(
      :domain_name,
      :cluster_config,
      :ebs_options,
      :snapshot_options,
      :vpc_options,
      :cognito_options,
      :advanced_options,
      :access_policies,
      :ip_address_type,
      :log_publishing_options,
      :catalog_options,
      :encryption_at_rest_options,
      :domain_endpoint_options,
      :node_to_node_encryption_options,
      :advanced_security_options,
      :identity_center_options,
      :auto_tune_options,
      :dry_run,
      :dry_run_mode,
      :off_peak_window_options,
      :software_update_options,
      :aiml_options,
      :deployment_strategy_options,
      :automated_snapshot_pause_options,
      :use_case,
      :engine_mode,
      :accepted_warnings)
      SENSITIVE = []
      include Aws::Structure
    end

    # The results of an `UpdateDomain` request. Contains the status of the
    # domain being updated.
    #
    # @!attribute [rw] domain_config
    #   The status of the updated domain.
    #   @return [Types::DomainConfig]
    #
    # @!attribute [rw] dry_run_results
    #   Results of the dry run performed in the update domain request.
    #   @return [Types::DryRunResults]
    #
    # @!attribute [rw] dry_run_progress_status
    #   The status of the dry run being performed on the domain, if any.
    #   @return [Types::DryRunProgressStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateDomainConfigResponse AWS API Documentation
    #
    class UpdateDomainConfigResponse < Struct.new(
      :domain_config,
      :dry_run_results,
      :dry_run_progress_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of an OpenSearch Service domain. Domain names are unique
    #   across the domains owned by an account within an Amazon Web Services
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the index to update.
    #   @return [String]
    #
    # @!attribute [rw] index_schema
    #   The updated JSON schema for the index including any changes to
    #   mappings, settings, and semantic enrichment configuration.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateIndexRequest AWS API Documentation
    #
    class UpdateIndexRequest < Struct.new(
      :domain_name,
      :index_name,
      :index_schema)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the index update operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateIndexResponse AWS API Documentation
    #
    class UpdateIndexResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for request parameters to the `UpdatePackage` operation.
    #
    # @!attribute [rw] package_id
    #   The unique identifier for the package.
    #   @return [String]
    #
    # @!attribute [rw] package_source
    #   Amazon S3 bucket and key for the package.
    #   @return [Types::PackageSource]
    #
    # @!attribute [rw] package_description
    #   A new description of the package.
    #   @return [String]
    #
    # @!attribute [rw] commit_message
    #   Commit message for the updated file, which is shown as part of
    #   `GetPackageVersionHistoryResponse`.
    #   @return [String]
    #
    # @!attribute [rw] package_configuration
    #   The updated configuration details for a package.
    #   @return [Types::PackageConfiguration]
    #
    # @!attribute [rw] package_encryption_options
    #   Encryption options for a package.
    #   @return [Types::PackageEncryptionOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdatePackageRequest AWS API Documentation
    #
    class UpdatePackageRequest < Struct.new(
      :package_id,
      :package_source,
      :package_description,
      :commit_message,
      :package_configuration,
      :package_encryption_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by the `UpdatePackage` operation.
    #
    # @!attribute [rw] package_details
    #   Information about a package.
    #   @return [Types::PackageDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdatePackageResponse AWS API Documentation
    #
    class UpdatePackageResponse < Struct.new(
      :package_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] package_id
    #   ID of the package whose scope is being updated.
    #   @return [String]
    #
    # @!attribute [rw] operation
    #   The operation to perform on the package scope (e.g.,
    #   add/remove/override users).
    #   @return [String]
    #
    # @!attribute [rw] package_user_list
    #   List of users to be added or removed from the package scope.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdatePackageScopeRequest AWS API Documentation
    #
    class UpdatePackageScopeRequest < Struct.new(
      :package_id,
      :operation,
      :package_user_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] package_id
    #   ID of the package whose scope was updated.
    #   @return [String]
    #
    # @!attribute [rw] operation
    #   The operation that was performed on the package scope.
    #   @return [String]
    #
    # @!attribute [rw] package_user_list
    #   List of users who have access to the package after the scope update.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdatePackageScopeResponse AWS API Documentation
    #
    class UpdatePackageScopeResponse < Struct.new(
      :package_id,
      :operation,
      :package_user_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   The name of the domain to reschedule an action for.
    #   @return [String]
    #
    # @!attribute [rw] action_id
    #   The unique identifier of the action to reschedule. To retrieve this
    #   ID, send a [ListScheduledActions][1] request.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_ListScheduledActions.html
    #   @return [String]
    #
    # @!attribute [rw] action_type
    #   The type of action to reschedule. Can be one of
    #   `SERVICE_SOFTWARE_UPDATE`, `JVM_HEAP_SIZE_TUNING`, or
    #   `JVM_YOUNG_GEN_TUNING`. To retrieve this value, send a
    #   [ListScheduledActions][1] request.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_ListScheduledActions.html
    #   @return [String]
    #
    # @!attribute [rw] schedule_at
    #   When to schedule the action.
    #
    #   * `NOW` - Immediately schedules the update to happen in the current
    #     hour if there's capacity available.
    #
    #   * `TIMESTAMP` - Lets you specify a custom date and time to apply the
    #     update. If you specify this value, you must also provide a value
    #     for `DesiredStartTime`.
    #
    #   * `OFF_PEAK_WINDOW` - Marks the action to be picked up during an
    #     upcoming off-peak window. There's no guarantee that the change
    #     will be implemented during the next immediate window. Depending on
    #     capacity, it might happen in subsequent days.
    #   @return [String]
    #
    # @!attribute [rw] desired_start_time
    #   The time to implement the change, in Coordinated Universal Time
    #   (UTC). Only specify this parameter if you set `ScheduleAt` to
    #   `TIMESTAMP`.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateScheduledActionRequest AWS API Documentation
    #
    class UpdateScheduledActionRequest < Struct.new(
      :domain_name,
      :action_id,
      :action_type,
      :schedule_at,
      :desired_start_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action
    #   Information about the rescheduled action.
    #   @return [Types::ScheduledAction]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateScheduledActionResponse AWS API Documentation
    #
    class UpdateScheduledActionResponse < Struct.new(
      :scheduled_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint_id
    #   The unique identifier of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] vpc_options
    #   The security groups and/or subnets to add, remove, or modify.
    #   @return [Types::VPCOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateVpcEndpointRequest AWS API Documentation
    #
    class UpdateVpcEndpointRequest < Struct.new(
      :vpc_endpoint_id,
      :vpc_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_endpoint
    #   The endpoint to be updated.
    #   @return [Types::VpcEndpoint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpdateVpcEndpointResponse AWS API Documentation
    #
    class UpdateVpcEndpointResponse < Struct.new(
      :vpc_endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the request parameters to the `UpgradeDomain` operation.
    #
    # @!attribute [rw] domain_name
    #   Name of the OpenSearch Service domain that you want to upgrade.
    #   @return [String]
    #
    # @!attribute [rw] target_version
    #   OpenSearch or Elasticsearch version to which you want to upgrade, in
    #   the format Opensearch\_X.Y or Elasticsearch\_X.Y.
    #   @return [String]
    #
    # @!attribute [rw] perform_check_only
    #   When true, indicates that an upgrade eligibility check needs to be
    #   performed. Does not actually perform the upgrade.
    #   @return [Boolean]
    #
    # @!attribute [rw] advanced_options
    #   Only supports the `override_main_response_version` parameter and not
    #   other advanced options. You can only include this option when
    #   upgrading to an OpenSearch version. Specifies whether the domain
    #   reports its version as 7.10 so that it continues to work with
    #   Elasticsearch OSS clients and plugins.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] deployment_strategy_options
    #   Overrides the deployment strategy for this upgrade. To run a cloned
    #   blue/green upgrade, set `DeploymentStrategy` to `ClonedBlueGreen`.
    #   @return [Types::DeploymentStrategyOverrideOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpgradeDomainRequest AWS API Documentation
    #
    class UpgradeDomainRequest < Struct.new(
      :domain_name,
      :target_version,
      :perform_check_only,
      :advanced_options,
      :deployment_strategy_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Container for the response returned by `UpgradeDomain` operation.
    #
    # @!attribute [rw] upgrade_id
    #   The unique identifier of the domain upgrade.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The name of the domain that was upgraded.
    #   @return [String]
    #
    # @!attribute [rw] target_version
    #   OpenSearch or Elasticsearch version that the domain was upgraded to.
    #   @return [String]
    #
    # @!attribute [rw] perform_check_only
    #   When true, indicates that an upgrade eligibility check was
    #   performed.
    #   @return [Boolean]
    #
    # @!attribute [rw] advanced_options
    #   The advanced options configuration for the domain.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] deployment_strategy_options
    #   The deployment strategy override used for the upgrade.
    #   @return [Types::DeploymentStrategyOverrideOptions]
    #
    # @!attribute [rw] change_progress_details
    #   Container for information about a configuration change happening on
    #   a domain.
    #   @return [Types::ChangeProgressDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpgradeDomainResponse AWS API Documentation
    #
    class UpgradeDomainResponse < Struct.new(
      :upgrade_id,
      :domain_name,
      :target_version,
      :perform_check_only,
      :advanced_options,
      :deployment_strategy_options,
      :change_progress_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # History of the last 10 upgrades and upgrade eligibility checks for an
    # Amazon OpenSearch Service domain.
    #
    # @!attribute [rw] upgrade_name
    #   A string that describes the upgrade.
    #   @return [String]
    #
    # @!attribute [rw] start_timestamp
    #   UTC timestamp at which the upgrade API call was made, in the format
    #   `yyyy-MM-ddTHH:mm:ssZ`.
    #   @return [Time]
    #
    # @!attribute [rw] upgrade_status
    #   The current status of the upgrade. The status can take one of the
    #   following values:
    #
    #   * In Progress
    #
    #   * Succeeded
    #
    #   * Succeeded with Issues
    #
    #   * Failed
    #   @return [String]
    #
    # @!attribute [rw] steps_list
    #   A list of each step performed as part of a specific upgrade or
    #   upgrade eligibility check.
    #   @return [Array<Types::UpgradeStepItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpgradeHistory AWS API Documentation
    #
    class UpgradeHistory < Struct.new(
      :upgrade_name,
      :start_timestamp,
      :upgrade_status,
      :steps_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a single step of an upgrade or upgrade eligibility check
    # workflow.
    #
    # @!attribute [rw] upgrade_step
    #   One of three steps that an upgrade or upgrade eligibility check goes
    #   through:
    #
    #   * PreUpgradeCheck
    #
    #   * Snapshot
    #
    #   * Upgrade
    #   @return [String]
    #
    # @!attribute [rw] upgrade_step_status
    #   The current status of the upgrade. The status can take one of the
    #   following values:
    #
    #   * In Progress
    #
    #   * Succeeded
    #
    #   * Succeeded with Issues
    #
    #   * Failed
    #   @return [String]
    #
    # @!attribute [rw] issues
    #   A list of strings containing detailed information about the errors
    #   encountered in a particular step.
    #   @return [Array<String>]
    #
    # @!attribute [rw] progress_percent
    #   The floating point value representing the progress percentage of a
    #   particular step.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UpgradeStepItem AWS API Documentation
    #
    class UpgradeStepItem < Struct.new(
      :upgrade_step,
      :upgrade_step_status,
      :issues,
      :progress_percent)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of the use case for the domain.
    #
    # @!attribute [rw] options
    #   The use case configured for the domain.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the use case for the domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/UseCaseStatus AWS API Documentation
    #
    class UseCaseStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the subnets and security groups for an Amazon
    # OpenSearch Service domain provisioned within a virtual private cloud
    # (VPC). For more information, see [Launching your Amazon OpenSearch
    # Service domains using a VPC][1]. This information only exists if the
    # domain was created with `VPCOptions`.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html
    #
    # @!attribute [rw] vpc_id
    #   The ID for your VPC. Amazon VPC generates this value when you create
    #   a VPC.
    #   @return [String]
    #
    # @!attribute [rw] subnet_ids
    #   A list of subnet IDs associated with the VPC endpoints for the
    #   domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] availability_zones
    #   The list of Availability Zones associated with the VPC subnets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] security_group_ids
    #   The list of security group IDs associated with the VPC endpoints for
    #   the domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] egress_enabled
    #   Indicates whether egress traffic from the domain is routed through
    #   the customer VPC. When `true`, outbound traffic flows through the
    #   VPC. When `false`, outbound traffic goes through the public
    #   internet.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/VPCDerivedInfo AWS API Documentation
    #
    class VPCDerivedInfo < Struct.new(
      :vpc_id,
      :subnet_ids,
      :availability_zones,
      :security_group_ids,
      :egress_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Status of the VPC options for a specified domain.
    #
    # @!attribute [rw] options
    #   The VPC options for the specified domain.
    #   @return [Types::VPCDerivedInfo]
    #
    # @!attribute [rw] status
    #   The status of the VPC options for the specified domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/VPCDerivedInfoStatus AWS API Documentation
    #
    class VPCDerivedInfoStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options to specify the subnets and security groups for an Amazon
    # OpenSearch Service VPC endpoint. For more information, see [Launching
    # your Amazon OpenSearch Service domains using a VPC][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html
    #
    # @!attribute [rw] subnet_ids
    #   A list of subnet IDs associated with the VPC endpoints for the
    #   domain. If your domain uses multiple Availability Zones, you need to
    #   provide two subnet IDs, one per zone. Otherwise, provide only one.
    #   @return [Array<String>]
    #
    # @!attribute [rw] security_group_ids
    #   The list of security group IDs associated with the VPC endpoints for
    #   the domain. If you do not provide a security group ID, OpenSearch
    #   Service uses the default security group for the VPC.
    #   @return [Array<String>]
    #
    # @!attribute [rw] egress_enabled
    #   Controls whether egress traffic from the domain is routed through
    #   the customer VPC. When `true`, outbound traffic flows through the
    #   VPC. When `false`, outbound traffic goes through the public
    #   internet.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/VPCOptions AWS API Documentation
    #
    class VPCOptions < Struct.new(
      :subnet_ids,
      :security_group_ids,
      :egress_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An exception for accessing or deleting a resource that doesn't exist.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ValidationException AWS API Documentation
    #
    class ValidationException < Aws::EmptyStructure; end

    # A validation failure that occurred as the result of a pre-update
    # validation check (verbose dry run) on a domain.
    #
    # @!attribute [rw] code
    #   The error code of the failure.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message corresponding to the failure.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity of the validation failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ValidationFailure AWS API Documentation
    #
    class ValidationFailure < Struct.new(
      :code,
      :message,
      :severity)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of the the OpenSearch or Elasticsearch version options for
    # the specified Amazon OpenSearch Service domain.
    #
    # @!attribute [rw] options
    #   The OpenSearch or Elasticsearch version for the specified domain.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the version options for the specified domain.
    #   @return [Types::OptionStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/VersionStatus AWS API Documentation
    #
    class VersionStatus < Struct.new(
      :options,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The connection endpoint for connecting to an Amazon OpenSearch Service
    # domain through a proxy.
    #
    # @!attribute [rw] vpc_endpoint_id
    #   The unique identifier of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] vpc_endpoint_owner
    #   The creator of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain associated with the
    #   endpoint.
    #   @return [String]
    #
    # @!attribute [rw] vpc_options
    #   Options to specify the subnets and security groups for an Amazon
    #   OpenSearch Service VPC endpoint.
    #   @return [Types::VPCDerivedInfo]
    #
    # @!attribute [rw] status
    #   The current status of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] endpoint
    #   The connection endpoint ID for connecting to the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/VpcEndpoint AWS API Documentation
    #
    class VpcEndpoint < Struct.new(
      :vpc_endpoint_id,
      :vpc_endpoint_owner,
      :domain_arn,
      :vpc_options,
      :status,
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # Error information when attempting to describe an Amazon OpenSearch
    # Service-managed VPC endpoint.
    #
    # @!attribute [rw] vpc_endpoint_id
    #   The unique identifier of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The code associated with the error.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   A message describing the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/VpcEndpointError AWS API Documentation
    #
    class VpcEndpointError < Struct.new(
      :vpc_endpoint_id,
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for an Amazon OpenSearch Service-managed VPC
    # endpoint.
    #
    # @!attribute [rw] vpc_endpoint_id
    #   The unique identifier of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] vpc_endpoint_owner
    #   The creator of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain associated with the
    #   endpoint.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/VpcEndpointSummary AWS API Documentation
    #
    class VpcEndpointSummary < Struct.new(
      :vpc_endpoint_id,
      :vpc_endpoint_owner,
      :domain_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The desired start time for an [off-peak maintenance window][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html
    #
    # @!attribute [rw] hours
    #   The start hour of the window in Coordinated Universal Time (UTC),
    #   using 24-hour time. For example, `17` refers to 5:00 P.M. UTC.
    #   @return [Integer]
    #
    # @!attribute [rw] minutes
    #   The start minute of the window, in UTC.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/WindowStartTime AWS API Documentation
    #
    class WindowStartTime < Struct.new(
      :hours,
      :minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for creating a new workspace when attaching a data
    # source to an OpenSearch application. The workspace is created after
    # the data source is successfully attached.
    #
    # @!attribute [rw] name
    #   The name of the workspace to create. Must be between 1 and 40
    #   characters and can contain alphanumeric characters, parentheses,
    #   brackets, hyphens, underscores, and spaces.
    #   @return [String]
    #
    # @!attribute [rw] workspace_type
    #   The type of workspace to create, which determines the use-case
    #   features enabled for the workspace. Valid values are
    #   `OBSERVABILITY`, `SECURITY_ANALYTICS`, and `SEARCH`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/WorkspaceConfigurationInput AWS API Documentation
    #
    class WorkspaceConfigurationInput < Struct.new(
      :name,
      :workspace_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The zone awareness configuration for an Amazon OpenSearch Service
    # domain.
    #
    # @!attribute [rw] availability_zone_count
    #   If you enabled multiple Availability Zones, this value is the number
    #   of zones that you want the domain to use. Valid values are `2` and
    #   `3`. If your domain is provisioned within a VPC, this value be equal
    #   to number of subnets.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/opensearch-2021-01-01/ZoneAwarenessConfig AWS API Documentation
    #
    class ZoneAwarenessConfig < Struct.new(
      :availability_zone_count)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

