# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::EMRContainers
  module Types

    # Contains the authentication settings for a security configuration,
    # including Identity Center and IAM configuration options.
    #
    # @!attribute [rw] identity_center_configuration
    #   The IAM Identity Center configuration to use for authentication.
    #   @return [Types::IdentityCenterConfiguration]
    #
    # @!attribute [rw] iam_configuration
    #   The IAM configuration to use for authentication.
    #   @return [Types::IAMConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/AuthenticationConfiguration AWS API Documentation
    #
    class AuthenticationConfiguration < Struct.new(
      :identity_center_configuration,
      :iam_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Authorization-related configuration inputs for the security
    # configuration.
    #
    # @!attribute [rw] lake_formation_configuration
    #   Lake Formation related configuration inputs for the security
    #   configuration.
    #   @return [Types::LakeFormationConfiguration]
    #
    # @!attribute [rw] encryption_configuration
    #   Encryption-related configuration input for the security
    #   configuration.
    #   @return [Types::EncryptionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/AuthorizationConfiguration AWS API Documentation
    #
    class AuthorizationConfiguration < Struct.new(
      :lake_formation_configuration,
      :encryption_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the job run to cancel.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The ID of the virtual cluster for which the job run will be
    #   canceled.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CancelJobRunRequest AWS API Documentation
    #
    class CancelJobRunRequest < Struct.new(
      :id,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The output contains the ID of the cancelled job run.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The output contains the virtual cluster ID for which the job run is
    #   cancelled.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CancelJobRunResponse AWS API Documentation
    #
    class CancelJobRunResponse < Struct.new(
      :id,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The entity representing certificate data generated for managed
    # endpoint.
    #
    # @!attribute [rw] certificate_arn
    #   The ARN of the certificate generated for managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] certificate_data
    #   The base64 encoded PEM certificate data generated for managed
    #   endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/Certificate AWS API Documentation
    #
    class Certificate < Struct.new(
      :certificate_arn,
      :certificate_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # A configuration for CloudWatch monitoring. You can configure your jobs
    # to send log information to CloudWatch Logs.
    #
    # @!attribute [rw] log_group_name
    #   The name of the log group for log publishing.
    #   @return [String]
    #
    # @!attribute [rw] log_stream_name_prefix
    #   The specified name prefix for log streams.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CloudWatchMonitoringConfiguration AWS API Documentation
    #
    class CloudWatchMonitoringConfiguration < Struct.new(
      :log_group_name,
      :log_stream_name_prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # A configuration specification to be used when provisioning virtual
    # clusters, which can include configurations for applications and
    # software bundled with Amazon EMR on EKS. A configuration consists of a
    # classification, properties, and optional nested configurations. A
    # classification refers to an application-specific configuration file.
    # Properties are the settings you want to change in that file.
    #
    # @!attribute [rw] classification
    #   The classification within a configuration.
    #   @return [String]
    #
    # @!attribute [rw] properties
    #   A set of properties specified within a configuration classification.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] configurations
    #   A list of additional configurations to apply within a configuration
    #   object.
    #   @return [Array<Types::Configuration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/Configuration AWS API Documentation
    #
    class Configuration < Struct.new(
      :classification,
      :properties,
      :configurations)
      SENSITIVE = [:properties]
      include Aws::Structure
    end

    # A configuration specification to be used to override existing
    # configurations.
    #
    # @!attribute [rw] application_configuration
    #   The configurations for the application running by the job run.
    #   @return [Array<Types::Configuration>]
    #
    # @!attribute [rw] monitoring_configuration
    #   The configurations for monitoring.
    #   @return [Types::MonitoringConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ConfigurationOverrides AWS API Documentation
    #
    class ConfigurationOverrides < Struct.new(
      :application_configuration,
      :monitoring_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The information about the container used for a job run or a managed
    # endpoint.
    #
    # @note ContainerInfo is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ContainerInfo is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ContainerInfo corresponding to the set member.
    #
    # @!attribute [rw] eks_info
    #   The information about the Amazon EKS cluster.
    #   @return [Types::EksInfo]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ContainerInfo AWS API Documentation
    #
    class ContainerInfo < Struct.new(
      :eks_info,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class EksInfo < ContainerInfo; end
      class Unknown < ContainerInfo; end
    end

    # The settings for container log rotation.
    #
    # @!attribute [rw] rotation_size
    #   The file size at which to rotate logs. Minimum of 2KB, Maximum of
    #   2GB.
    #   @return [String]
    #
    # @!attribute [rw] max_files_to_keep
    #   The number of files to keep in container after rotation.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ContainerLogRotationConfiguration AWS API Documentation
    #
    class ContainerLogRotationConfiguration < Struct.new(
      :rotation_size,
      :max_files_to_keep)
      SENSITIVE = []
      include Aws::Structure
    end

    # The information about the container provider.
    #
    # @!attribute [rw] type
    #   The type of the container provider. Amazon EKS is the only supported
    #   type as of now.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The ID of the container cluster.
    #   @return [String]
    #
    # @!attribute [rw] info
    #   The information about the container cluster.
    #   @return [Types::ContainerInfo]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ContainerProvider AWS API Documentation
    #
    class ContainerProvider < Struct.new(
      :type,
      :id,
      :info)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The specified name of the job template.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   The client token of the job template.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] job_template_data
    #   The job template data which holds values of StartJobRun API request.
    #   @return [Types::JobTemplateData]
    #
    # @!attribute [rw] tags
    #   The tags that are associated with the job template.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] kms_key_arn
    #   The KMS key ARN used to encrypt the job template.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateJobTemplateRequest AWS API Documentation
    #
    class CreateJobTemplateRequest < Struct.new(
      :name,
      :client_token,
      :job_template_data,
      :tags,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   This output display the created job template ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   This output displays the name of the created job template.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   This output display the ARN of the created job template.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   This output displays the date and time when the job template was
    #   created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateJobTemplateResponse AWS API Documentation
    #
    class CreateJobTemplateResponse < Struct.new(
      :id,
      :name,
      :arn,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The ID of the virtual cluster for which a managed endpoint is
    #   created.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] release_label
    #   The Amazon EMR release version.
    #   @return [String]
    #
    # @!attribute [rw] execution_role_arn
    #   The ARN of the execution role.
    #   @return [String]
    #
    # @!attribute [rw] certificate_arn
    #   The certificate ARN provided by users for the managed endpoint. This
    #   field is under deprecation and will be removed in future releases.
    #   @return [String]
    #
    # @!attribute [rw] configuration_overrides
    #   The configuration settings that will be used to override existing
    #   configurations.
    #   @return [Types::ConfigurationOverrides]
    #
    # @!attribute [rw] client_token
    #   The client idempotency token for this create call.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags of the managed endpoint.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] session_idle_timeout_in_minutes
    #   The number of idle minutes before the managed endpoint session times
    #   out.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateManagedEndpointRequest AWS API Documentation
    #
    class CreateManagedEndpointRequest < Struct.new(
      :name,
      :virtual_cluster_id,
      :type,
      :release_label,
      :execution_role_arn,
      :certificate_arn,
      :configuration_overrides,
      :client_token,
      :tags,
      :session_idle_timeout_in_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The output contains the ID of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The output contains the name of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The output contains the ARN of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The output contains the ID of the virtual cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateManagedEndpointResponse AWS API Documentation
    #
    class CreateManagedEndpointResponse < Struct.new(
      :id,
      :name,
      :arn,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   The client idempotency token to use when creating the security
    #   configuration.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] container_provider
    #   The container provider associated with the security configuration.
    #   @return [Types::ContainerProvider]
    #
    # @!attribute [rw] security_configuration_data
    #   Security configuration input for the request.
    #   @return [Types::SecurityConfigurationData]
    #
    # @!attribute [rw] tags
    #   The tags to add to the security configuration.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateSecurityConfigurationRequest AWS API Documentation
    #
    class CreateSecurityConfigurationRequest < Struct.new(
      :client_token,
      :name,
      :container_provider,
      :security_configuration_data,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN (Amazon Resource Name) of the security configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateSecurityConfigurationResponse AWS API Documentation
    #
    class CreateSecurityConfigurationResponse < Struct.new(
      :id,
      :name,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The specified name of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] container_provider
    #   The container provider of the virtual cluster.
    #   @return [Types::ContainerProvider]
    #
    # @!attribute [rw] client_token
    #   The client token of the virtual cluster.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags assigned to the virtual cluster.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] security_configuration_id
    #   The ID of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] session_enabled
    #   Indicates whether the virtual cluster has session support enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] scheduler_configuration
    #   The scheduler configuration (concurrency and queue limits) to apply
    #   to the virtual cluster at creation time. If you omit this field, the
    #   service applies a default limit of 1,000 concurrent job runs and
    #   does not limit queue depth.
    #   @return [Types::SchedulerConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateVirtualClusterRequest AWS API Documentation
    #
    class CreateVirtualClusterRequest < Struct.new(
      :name,
      :container_provider,
      :client_token,
      :tags,
      :security_configuration_id,
      :session_enabled,
      :scheduler_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   This output contains the virtual cluster ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   This output contains the name of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   This output contains the ARN of virtual cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/CreateVirtualClusterResponse AWS API Documentation
    #
    class CreateVirtualClusterResponse < Struct.new(
      :id,
      :name,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The structure containing the session token being returned.
    #
    # @note Credentials is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Credentials corresponding to the set member.
    #
    # @!attribute [rw] token
    #   The actual session token being returned.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/Credentials AWS API Documentation
    #
    class Credentials < Struct.new(
      :token,
      :unknown)
      SENSITIVE = [:token]
      include Aws::Structure
      include Aws::Structure::Union

      class Token < Credentials; end
      class Unknown < Credentials; end
    end

    # @!attribute [rw] id
    #   The ID of the job template that will be deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteJobTemplateRequest AWS API Documentation
    #
    class DeleteJobTemplateRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   This output contains the ID of the job template that was deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteJobTemplateResponse AWS API Documentation
    #
    class DeleteJobTemplateResponse < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The ID of the endpoint's virtual cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteManagedEndpointRequest AWS API Documentation
    #
    class DeleteManagedEndpointRequest < Struct.new(
      :id,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The output displays the ID of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The output displays the ID of the endpoint's virtual cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteManagedEndpointResponse AWS API Documentation
    #
    class DeleteManagedEndpointResponse < Struct.new(
      :id,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the security configuration to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteSecurityConfigurationRequest AWS API Documentation
    #
    class DeleteSecurityConfigurationRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the deleted security configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteSecurityConfigurationResponse AWS API Documentation
    #
    class DeleteSecurityConfigurationResponse < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the virtual cluster that will be deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteVirtualClusterRequest AWS API Documentation
    #
    class DeleteVirtualClusterRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   This output contains the ID of the virtual cluster that will be
    #   deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DeleteVirtualClusterResponse AWS API Documentation
    #
    class DeleteVirtualClusterResponse < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the job run request.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The ID of the virtual cluster for which the job run is submitted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeJobRunRequest AWS API Documentation
    #
    class DescribeJobRunRequest < Struct.new(
      :id,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_run
    #   The output displays information about a job run.
    #   @return [Types::JobRun]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeJobRunResponse AWS API Documentation
    #
    class DescribeJobRunResponse < Struct.new(
      :job_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the job template that will be described.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeJobTemplateRequest AWS API Documentation
    #
    class DescribeJobTemplateRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_template
    #   This output displays information about the specified job template.
    #   @return [Types::JobTemplate]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeJobTemplateResponse AWS API Documentation
    #
    class DescribeJobTemplateResponse < Struct.new(
      :job_template)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   This output displays ID of the managed endpoint.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The ID of the endpoint's virtual cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeManagedEndpointRequest AWS API Documentation
    #
    class DescribeManagedEndpointRequest < Struct.new(
      :id,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint
    #   This output displays information about a managed endpoint.
    #   @return [Types::Endpoint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeManagedEndpointResponse AWS API Documentation
    #
    class DescribeManagedEndpointResponse < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the security configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeSecurityConfigurationRequest AWS API Documentation
    #
    class DescribeSecurityConfigurationRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] security_configuration
    #   Details of the security configuration.
    #   @return [Types::SecurityConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeSecurityConfigurationResponse AWS API Documentation
    #
    class DescribeSecurityConfigurationResponse < Struct.new(
      :security_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the virtual cluster that will be described.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeVirtualClusterRequest AWS API Documentation
    #
    class DescribeVirtualClusterRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] virtual_cluster
    #   This output displays information about the specified virtual
    #   cluster.
    #   @return [Types::VirtualCluster]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/DescribeVirtualClusterResponse AWS API Documentation
    #
    class DescribeVirtualClusterResponse < Struct.new(
      :virtual_cluster)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request exceeded the Amazon EKS API operation limits.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/EKSRequestThrottledException AWS API Documentation
    #
    class EKSRequestThrottledException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The information about the Amazon EKS cluster.
    #
    # @!attribute [rw] namespace
    #   The namespaces of the Amazon EKS cluster.
    #   @return [String]
    #
    # @!attribute [rw] node_label
    #   The nodeLabel of the nodes where the resources of this virtual
    #   cluster can get scheduled. It requires relevant scaling and policy
    #   engine addons.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/EksInfo AWS API Documentation
    #
    class EksInfo < Struct.new(
      :namespace,
      :node_label)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configurations related to encryption for the security configuration.
    #
    # @!attribute [rw] in_transit_encryption_configuration
    #   In-transit encryption-related input for the security configuration.
    #   @return [Types::InTransitEncryptionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/EncryptionConfiguration AWS API Documentation
    #
    class EncryptionConfiguration < Struct.new(
      :in_transit_encryption_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # This entity represents the endpoint that is managed by Amazon EMR on
    # EKS.
    #
    # @!attribute [rw] id
    #   The ID of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The ID of the endpoint's virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] release_label
    #   The EMR release version to be used for the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] execution_role_arn
    #   The execution role ARN of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] certificate_arn
    #   The certificate ARN of the endpoint. This field is under deprecation
    #   and will be removed in future.
    #   @return [String]
    #
    # @!attribute [rw] certificate_authority
    #   The certificate generated by emr control plane on customer behalf to
    #   secure the managed endpoint.
    #   @return [Types::Certificate]
    #
    # @!attribute [rw] configuration_overrides
    #   The configuration settings that are used to override existing
    #   configurations for endpoints.
    #   @return [Types::ConfigurationOverrides]
    #
    # @!attribute [rw] server_url
    #   The server URL of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] auth_proxy_url
    #   The authentication proxy URL of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the endpoint was created.
    #   @return [Time]
    #
    # @!attribute [rw] security_group
    #   The security group configuration of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] subnet_ids
    #   The subnet IDs of the endpoint.
    #   @return [Array<String>]
    #
    # @!attribute [rw] state_details
    #   Additional details of the endpoint state.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reasons why the endpoint has failed.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags of the endpoint.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/Endpoint AWS API Documentation
    #
    class Endpoint < Struct.new(
      :id,
      :name,
      :arn,
      :virtual_cluster_id,
      :type,
      :state,
      :release_label,
      :execution_role_arn,
      :certificate_arn,
      :certificate_authority,
      :configuration_overrides,
      :server_url,
      :auth_proxy_url,
      :created_at,
      :security_group,
      :subnet_ids,
      :state_details,
      :failure_reason,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint_identifier
    #   The ARN of the managed endpoint for which the request is submitted.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_identifier
    #   The ARN of the Virtual Cluster which the Managed Endpoint belongs
    #   to.
    #   @return [String]
    #
    # @!attribute [rw] execution_role_arn
    #   The IAM Execution Role ARN that will be used by the job run.
    #   @return [String]
    #
    # @!attribute [rw] credential_type
    #   Type of the token requested. Currently supported and default value
    #   of this field is “TOKEN.”
    #   @return [String]
    #
    # @!attribute [rw] duration_in_seconds
    #   Duration in seconds for which the session token is valid. The
    #   default duration is 15 minutes and the maximum is 12 hours.
    #   @return [Integer]
    #
    # @!attribute [rw] log_context
    #   String identifier used to separate sections of the execution logs
    #   uploaded to S3.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   The client idempotency token of the job run request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/GetManagedEndpointSessionCredentialsRequest AWS API Documentation
    #
    class GetManagedEndpointSessionCredentialsRequest < Struct.new(
      :endpoint_identifier,
      :virtual_cluster_identifier,
      :execution_role_arn,
      :credential_type,
      :duration_in_seconds,
      :log_context,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The identifier of the session token returned.
    #   @return [String]
    #
    # @!attribute [rw] credentials
    #   The structure containing the session credentials.
    #   @return [Types::Credentials]
    #
    # @!attribute [rw] endpoint_credentials
    #   The session credentials that the operation returns.
    #   @return [Types::Credentials]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the session token will expire.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/GetManagedEndpointSessionCredentialsResponse AWS API Documentation
    #
    class GetManagedEndpointSessionCredentialsResponse < Struct.new(
      :id,
      :credentials,
      :endpoint_credentials,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the IAM settings for a security configuration, including the
    # system role used for authentication.
    #
    # @!attribute [rw] system_role
    #   The Amazon Resource Name (ARN) of the system role used by the
    #   security configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/IAMConfiguration AWS API Documentation
    #
    class IAMConfiguration < Struct.new(
      :system_role)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the IAM Identity Center settings for a security
    # configuration, including instance ARN, application assignment
    # requirements, and application ARN.
    #
    # @!attribute [rw] enable_identity_center
    #   Specifies whether Identity Center is enabled for the security
    #   configuration.
    #   @return [Boolean]
    #
    # @!attribute [rw] identity_center_application_assignment_required
    #   Specifies whether user assignment is required for the Identity
    #   Center application.
    #   @return [Boolean]
    #
    # @!attribute [rw] identity_center_instance_arn
    #   The Amazon Resource Name (ARN) of the Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] emr_identity_center_application_arn
    #   The Amazon Resource Name (ARN) of the Amazon EMR Identity Center
    #   application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/IdentityCenterConfiguration AWS API Documentation
    #
    class IdentityCenterConfiguration < Struct.new(
      :enable_identity_center,
      :identity_center_application_assignment_required,
      :identity_center_instance_arn,
      :emr_identity_center_application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configurations related to in-transit encryption for the security
    # configuration.
    #
    # @!attribute [rw] tls_certificate_configuration
    #   TLS certificate-related configuration input for the security
    #   configuration.
    #   @return [Types::TLSCertificateConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/InTransitEncryptionConfiguration AWS API Documentation
    #
    class InTransitEncryptionConfiguration < Struct.new(
      :tls_certificate_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # This is an internal server exception.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specify the driver that the job runs on. Exactly one of the two
    # available job drivers is required, either sparkSqlJobDriver or
    # sparkSubmitJobDriver.
    #
    # @!attribute [rw] spark_submit_job_driver
    #   The job driver parameters specified for spark submit.
    #   @return [Types::SparkSubmitJobDriver]
    #
    # @!attribute [rw] spark_sql_job_driver
    #   The job driver for job type.
    #   @return [Types::SparkSqlJobDriver]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/JobDriver AWS API Documentation
    #
    class JobDriver < Struct.new(
      :spark_submit_job_driver,
      :spark_sql_job_driver)
      SENSITIVE = []
      include Aws::Structure
    end

    # This entity describes a job run. A job run is a unit of work, such as
    # a Spark jar, PySpark script, or SparkSQL query, that you submit to
    # Amazon EMR on EKS.
    #
    # @!attribute [rw] id
    #   The ID of the job run.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the job run.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The ID of the job run's virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of job run.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the job run.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   The client token used to start a job run.
    #   @return [String]
    #
    # @!attribute [rw] execution_role_arn
    #   The execution role ARN of the job run.
    #   @return [String]
    #
    # @!attribute [rw] release_label
    #   The release version of Amazon EMR.
    #   @return [String]
    #
    # @!attribute [rw] configuration_overrides
    #   The configuration settings that are used to override default
    #   configuration.
    #   @return [Types::ConfigurationOverrides]
    #
    # @!attribute [rw] job_driver
    #   Parameters of job driver for the job run.
    #   @return [Types::JobDriver]
    #
    # @!attribute [rw] created_at
    #   The date and time when the job run was created.
    #   @return [Time]
    #
    # @!attribute [rw] created_by
    #   The user who created the job run.
    #   @return [String]
    #
    # @!attribute [rw] finished_at
    #   The date and time when the job run has finished.
    #   @return [Time]
    #
    # @!attribute [rw] state_details
    #   Additional details of the job run state.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reasons why the job run has failed.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The assigned tags of the job run.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] retry_policy_configuration
    #   The configuration of the retry policy that the job runs on.
    #   @return [Types::RetryPolicyConfiguration]
    #
    # @!attribute [rw] retry_policy_execution
    #   The current status of the retry policy executed on the job.
    #   @return [Types::RetryPolicyExecution]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/JobRun AWS API Documentation
    #
    class JobRun < Struct.new(
      :id,
      :name,
      :virtual_cluster_id,
      :arn,
      :state,
      :client_token,
      :execution_role_arn,
      :release_label,
      :configuration_overrides,
      :job_driver,
      :created_at,
      :created_by,
      :finished_at,
      :state_details,
      :failure_reason,
      :tags,
      :retry_policy_configuration,
      :retry_policy_execution)
      SENSITIVE = []
      include Aws::Structure
    end

    # This entity describes a job template. Job template stores values of
    # StartJobRun API request in a template and can be used to start a job
    # run. Job template allows two use cases: avoid repeating recurring
    # StartJobRun API request values, enforcing certain values in
    # StartJobRun API request.
    #
    # @!attribute [rw] name
    #   The name of the job template.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The ID of the job template.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the job template.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the job template was created.
    #   @return [Time]
    #
    # @!attribute [rw] created_by
    #   The user who created the job template.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags assigned to the job template.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] job_template_data
    #   The job template data which holds values of StartJobRun API request.
    #   @return [Types::JobTemplateData]
    #
    # @!attribute [rw] kms_key_arn
    #   The KMS key ARN used to encrypt the job template.
    #   @return [String]
    #
    # @!attribute [rw] decryption_error
    #   The error message in case the decryption of job template fails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/JobTemplate AWS API Documentation
    #
    class JobTemplate < Struct.new(
      :name,
      :id,
      :arn,
      :created_at,
      :created_by,
      :tags,
      :job_template_data,
      :kms_key_arn,
      :decryption_error)
      SENSITIVE = []
      include Aws::Structure
    end

    # The values of StartJobRun API requests used in job runs started using
    # the job template.
    #
    # @!attribute [rw] execution_role_arn
    #   The execution role ARN of the job run.
    #   @return [String]
    #
    # @!attribute [rw] release_label
    #   The release version of Amazon EMR.
    #   @return [String]
    #
    # @!attribute [rw] configuration_overrides
    #   The configuration settings that are used to override defaults
    #   configuration.
    #   @return [Types::ParametricConfigurationOverrides]
    #
    # @!attribute [rw] job_driver
    #   Specify the driver that the job runs on. Exactly one of the two
    #   available job drivers is required, either sparkSqlJobDriver or
    #   sparkSubmitJobDriver.
    #   @return [Types::JobDriver]
    #
    # @!attribute [rw] parameter_configuration
    #   The configuration of parameters existing in the job template.
    #   @return [Hash<String,Types::TemplateParameterConfiguration>]
    #
    # @!attribute [rw] job_tags
    #   The tags assigned to jobs started using the job template.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/JobTemplateData AWS API Documentation
    #
    class JobTemplateData < Struct.new(
      :execution_role_arn,
      :release_label,
      :configuration_overrides,
      :job_driver,
      :parameter_configuration,
      :job_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lake Formation related configuration inputs for the security
    # configuration.
    #
    # @!attribute [rw] authorized_session_tag_value
    #   The session tag to authorize Amazon EMR on EKS for API calls to Lake
    #   Formation.
    #   @return [String]
    #
    # @!attribute [rw] secure_namespace_info
    #   The namespace input of the system job.
    #   @return [Types::SecureNamespaceInfo]
    #
    # @!attribute [rw] query_engine_role_arn
    #   The query engine IAM role ARN that is tied to the secure Spark job.
    #   The `QueryEngine` role assumes the `JobExecutionRole` to execute all
    #   the Lake Formation calls.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/LakeFormationConfiguration AWS API Documentation
    #
    class LakeFormationConfiguration < Struct.new(
      :authorized_session_tag_value,
      :secure_namespace_info,
      :query_engine_role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] virtual_cluster_id
    #   The ID of the virtual cluster for which to list the job run.
    #   @return [String]
    #
    # @!attribute [rw] created_before
    #   The date and time before which the job runs were submitted.
    #   @return [Time]
    #
    # @!attribute [rw] created_after
    #   The date and time after which the job runs were submitted.
    #   @return [Time]
    #
    # @!attribute [rw] name
    #   The name of the job run.
    #   @return [String]
    #
    # @!attribute [rw] states
    #   The states of the job run.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of job runs that can be listed.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of job runs to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListJobRunsRequest AWS API Documentation
    #
    class ListJobRunsRequest < Struct.new(
      :virtual_cluster_id,
      :created_before,
      :created_after,
      :name,
      :states,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_runs
    #   This output lists information about the specified job runs.
    #   @return [Array<Types::JobRun>]
    #
    # @!attribute [rw] next_token
    #   This output displays the token for the next set of job runs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListJobRunsResponse AWS API Documentation
    #
    class ListJobRunsResponse < Struct.new(
      :job_runs,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] created_after
    #   The date and time after which the job templates were created.
    #   @return [Time]
    #
    # @!attribute [rw] created_before
    #   The date and time before which the job templates were created.
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of job templates that can be listed.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of job templates to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListJobTemplatesRequest AWS API Documentation
    #
    class ListJobTemplatesRequest < Struct.new(
      :created_after,
      :created_before,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] templates
    #   This output lists information about the specified job templates.
    #   @return [Array<Types::JobTemplate>]
    #
    # @!attribute [rw] next_token
    #   This output displays the token for the next set of job templates.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListJobTemplatesResponse AWS API Documentation
    #
    class ListJobTemplatesResponse < Struct.new(
      :templates,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] virtual_cluster_id
    #   The ID of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] created_before
    #   The date and time before which the endpoints are created.
    #   @return [Time]
    #
    # @!attribute [rw] created_after
    #   The date and time after which the endpoints are created.
    #   @return [Time]
    #
    # @!attribute [rw] types
    #   The types of the managed endpoints.
    #   @return [Array<String>]
    #
    # @!attribute [rw] states
    #   The states of the managed endpoints.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of managed endpoints that can be listed.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of managed endpoints to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListManagedEndpointsRequest AWS API Documentation
    #
    class ListManagedEndpointsRequest < Struct.new(
      :virtual_cluster_id,
      :created_before,
      :created_after,
      :types,
      :states,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoints
    #   The managed endpoints to be listed.
    #   @return [Array<Types::Endpoint>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of endpoints to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListManagedEndpointsResponse AWS API Documentation
    #
    class ListManagedEndpointsResponse < Struct.new(
      :endpoints,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] created_after
    #   The date and time after which the security configuration was
    #   created.
    #   @return [Time]
    #
    # @!attribute [rw] created_before
    #   The date and time before which the security configuration was
    #   created.
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of security configurations the operation can
    #   list.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of security configurations to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListSecurityConfigurationsRequest AWS API Documentation
    #
    class ListSecurityConfigurationsRequest < Struct.new(
      :created_after,
      :created_before,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] security_configurations
    #   The list of returned security configurations.
    #   @return [Array<Types::SecurityConfiguration>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of security configurations to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListSecurityConfigurationsResponse AWS API Documentation
    #
    class ListSecurityConfigurationsResponse < Struct.new(
      :security_configurations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of tagged resources.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags assigned to resources.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] container_provider_id
    #   The container provider ID of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] container_provider_type
    #   The container provider type of the virtual cluster. Amazon EKS is
    #   the only supported type as of now.
    #   @return [String]
    #
    # @!attribute [rw] created_after
    #   The date and time after which the virtual clusters are created.
    #   @return [Time]
    #
    # @!attribute [rw] created_before
    #   The date and time before which the virtual clusters are created.
    #   @return [Time]
    #
    # @!attribute [rw] states
    #   The states of the requested virtual clusters.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of virtual clusters that can be listed.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of virtual clusters to return.
    #   @return [String]
    #
    # @!attribute [rw] eks_access_entry_integrated
    #   Optional Boolean that specifies whether the operation should return
    #   the virtual clusters that have the access entry integration enabled
    #   or disabled. If not specified, the operation returns all applicable
    #   virtual clusters.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListVirtualClustersRequest AWS API Documentation
    #
    class ListVirtualClustersRequest < Struct.new(
      :container_provider_id,
      :container_provider_type,
      :created_after,
      :created_before,
      :states,
      :max_results,
      :next_token,
      :eks_access_entry_integrated)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] virtual_clusters
    #   This output lists the specified virtual clusters.
    #   @return [Array<Types::VirtualCluster>]
    #
    # @!attribute [rw] next_token
    #   This output displays the token for the next set of virtual clusters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ListVirtualClustersResponse AWS API Documentation
    #
    class ListVirtualClustersResponse < Struct.new(
      :virtual_clusters,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The entity that provides configuration control over managed logs.
    #
    # @!attribute [rw] allow_aws_to_retain_logs
    #   Determines whether Amazon Web Services can retain logs.
    #   @return [String]
    #
    # @!attribute [rw] encryption_key_arn
    #   The Amazon resource name (ARN) of the encryption key for logs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ManagedLogs AWS API Documentation
    #
    class ManagedLogs < Struct.new(
      :allow_aws_to_retain_logs,
      :encryption_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration setting for monitoring.
    #
    # @!attribute [rw] managed_logs
    #   The entity that controls configuration for managed logs.
    #   @return [Types::ManagedLogs]
    #
    # @!attribute [rw] persistent_app_ui
    #   Monitoring configurations for the persistent application UI.
    #   @return [String]
    #
    # @!attribute [rw] cloud_watch_monitoring_configuration
    #   Monitoring configurations for CloudWatch.
    #   @return [Types::CloudWatchMonitoringConfiguration]
    #
    # @!attribute [rw] s3_monitoring_configuration
    #   Amazon S3 configuration for monitoring log publishing.
    #   @return [Types::S3MonitoringConfiguration]
    #
    # @!attribute [rw] container_log_rotation_configuration
    #   Enable or disable container log rotation.
    #   @return [Types::ContainerLogRotationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/MonitoringConfiguration AWS API Documentation
    #
    class MonitoringConfiguration < Struct.new(
      :managed_logs,
      :persistent_app_ui,
      :cloud_watch_monitoring_configuration,
      :s3_monitoring_configuration,
      :container_log_rotation_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A configuration for CloudWatch monitoring. You can configure your jobs
    # to send log information to CloudWatch Logs. This data type allows job
    # template parameters to be specified within.
    #
    # @!attribute [rw] log_group_name
    #   The name of the log group for log publishing.
    #   @return [String]
    #
    # @!attribute [rw] log_stream_name_prefix
    #   The specified name prefix for log streams.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ParametricCloudWatchMonitoringConfiguration AWS API Documentation
    #
    class ParametricCloudWatchMonitoringConfiguration < Struct.new(
      :log_group_name,
      :log_stream_name_prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # A configuration specification to be used to override existing
    # configurations. This data type allows job template parameters to be
    # specified within.
    #
    # @!attribute [rw] application_configuration
    #   The configurations for the application running by the job run.
    #   @return [Array<Types::Configuration>]
    #
    # @!attribute [rw] monitoring_configuration
    #   The configurations for monitoring.
    #   @return [Types::ParametricMonitoringConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ParametricConfigurationOverrides AWS API Documentation
    #
    class ParametricConfigurationOverrides < Struct.new(
      :application_configuration,
      :monitoring_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration setting for monitoring. This data type allows job
    # template parameters to be specified within.
    #
    # @!attribute [rw] persistent_app_ui
    #   Monitoring configurations for the persistent application UI.
    #   @return [String]
    #
    # @!attribute [rw] cloud_watch_monitoring_configuration
    #   Monitoring configurations for CloudWatch.
    #   @return [Types::ParametricCloudWatchMonitoringConfiguration]
    #
    # @!attribute [rw] s3_monitoring_configuration
    #   Amazon S3 configuration for monitoring log publishing.
    #   @return [Types::ParametricS3MonitoringConfiguration]
    #
    # @!attribute [rw] managed_logs
    #   The managed logs configuration for the job run. Use this parameter
    #   to configure managed logs settings, such as whether logs can be
    #   retained by Amazon Web Services and the encryption key to use,
    #   through job template parameters.
    #   @return [Types::ManagedLogs]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ParametricMonitoringConfiguration AWS API Documentation
    #
    class ParametricMonitoringConfiguration < Struct.new(
      :persistent_app_ui,
      :cloud_watch_monitoring_configuration,
      :s3_monitoring_configuration,
      :managed_logs)
      SENSITIVE = []
      include Aws::Structure
    end

    # Amazon S3 configuration for monitoring log publishing. You can
    # configure your jobs to send log information to Amazon S3. This data
    # type allows job template parameters to be specified within.
    #
    # @!attribute [rw] log_uri
    #   Amazon S3 destination URI for log publishing.
    #   @return [String]
    #
    # @!attribute [rw] encryption_key_arn
    #   The Amazon Resource Name (ARN) of the encryption key used to encrypt
    #   the logs stored in Amazon S3, specified using job template
    #   parameters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ParametricS3MonitoringConfiguration AWS API Documentation
    #
    class ParametricS3MonitoringConfiguration < Struct.new(
      :log_uri,
      :encryption_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request throttled.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/RequestThrottledException AWS API Documentation
    #
    class RequestThrottledException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource was not found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration of the retry policy that the job runs on.
    #
    # @!attribute [rw] max_attempts
    #   The maximum number of attempts on the job's driver.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/RetryPolicyConfiguration AWS API Documentation
    #
    class RetryPolicyConfiguration < Struct.new(
      :max_attempts)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current status of the retry policy executed on the job.
    #
    # @!attribute [rw] current_attempt_count
    #   The current number of attempts made on the driver of the job.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/RetryPolicyExecution AWS API Documentation
    #
    class RetryPolicyExecution < Struct.new(
      :current_attempt_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Amazon S3 configuration for monitoring log publishing. You can
    # configure your jobs to send log information to Amazon S3.
    #
    # @!attribute [rw] log_uri
    #   Amazon S3 destination URI for log publishing.
    #   @return [String]
    #
    # @!attribute [rw] encryption_key_arn
    #   The Amazon Resource Name (ARN) of the encryption key for logs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/S3MonitoringConfiguration AWS API Documentation
    #
    class S3MonitoringConfiguration < Struct.new(
      :log_uri,
      :encryption_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The scheduler configuration for a virtual cluster on Amazon EMR on
    # EKS. It controls how many job runs can run concurrently and how many
    # can wait in the queue. If you omit this configuration, the service
    # applies a default limit of 1,000 concurrent job runs and does not
    # limit queue depth.
    #
    # @!attribute [rw] max_in_queue_job_runs
    #   The maximum number of job runs that can be in the `PENDING` or
    #   `SUBMITTED` state at any time for the virtual cluster. When the
    #   queue is full, the service rejects `StartJobRun` requests with a
    #   `ValidationException`. If you omit this field, the service applies
    #   no queue-depth limit.
    #   @return [Integer]
    #
    # @!attribute [rw] max_concurrent_job_runs
    #   The maximum number of job runs that can be in the `RUNNING` state at
    #   any time for the virtual cluster. As running slots free up, queued
    #   job runs start automatically. If you omit this field, the service
    #   applies a default limit of 1,000 concurrent job runs to the virtual
    #   cluster.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/SchedulerConfiguration AWS API Documentation
    #
    class SchedulerConfiguration < Struct.new(
      :max_in_queue_job_runs,
      :max_concurrent_job_runs)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current job-run counts for a virtual cluster, reflecting how much
    # of the configured scheduler capacity is in use.
    #
    # @!attribute [rw] current_in_queue_job_runs
    #   The number of job runs currently waiting in the queue (`PENDING` or
    #   `SUBMITTED`) for the virtual cluster.
    #   @return [Integer]
    #
    # @!attribute [rw] current_concurrent_job_runs
    #   The number of job runs currently in the `RUNNING` state for the
    #   virtual cluster.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/SchedulerStatus AWS API Documentation
    #
    class SchedulerStatus < Struct.new(
      :current_in_queue_job_runs,
      :current_concurrent_job_runs)
      SENSITIVE = []
      include Aws::Structure
    end

    # Namespace inputs for the system job.
    #
    # @!attribute [rw] cluster_id
    #   The ID of the Amazon EKS cluster where Amazon EMR on EKS jobs run.
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   The namespace of the Amazon EKS cluster where the system jobs run.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/SecureNamespaceInfo AWS API Documentation
    #
    class SecureNamespaceInfo < Struct.new(
      :cluster_id,
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # Inputs related to the security configuration. Security configurations
    # in Amazon EMR on EKS are templates for different security setups. You
    # can use security configurations to configure the Lake Formation
    # integration setup. You can also create a security configuration to
    # re-use a security setup each time you create a virtual cluster.
    #
    # @!attribute [rw] id
    #   The ID of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN (Amazon Resource Name) of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the job run was created.
    #   @return [Time]
    #
    # @!attribute [rw] created_by
    #   The user who created the job run.
    #   @return [String]
    #
    # @!attribute [rw] security_configuration_data
    #   Security configuration inputs for the request.
    #   @return [Types::SecurityConfigurationData]
    #
    # @!attribute [rw] tags
    #   The tags to assign to the security configuration.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/SecurityConfiguration AWS API Documentation
    #
    class SecurityConfiguration < Struct.new(
      :id,
      :name,
      :arn,
      :created_at,
      :created_by,
      :security_configuration_data,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configurations related to the security configuration for the request.
    #
    # @!attribute [rw] authorization_configuration
    #   Authorization-related configuration input for the security
    #   configuration.
    #   @return [Types::AuthorizationConfiguration]
    #
    # @!attribute [rw] authentication_configuration
    #   Authentication-related configuration input for the security
    #   configuration.
    #   @return [Types::AuthenticationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/SecurityConfigurationData AWS API Documentation
    #
    class SecurityConfigurationData < Struct.new(
      :authorization_configuration,
      :authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The job driver for job type.
    #
    # @!attribute [rw] entry_point
    #   The SQL file to be executed.
    #   @return [String]
    #
    # @!attribute [rw] spark_sql_parameters
    #   The Spark parameters to be included in the Spark SQL command.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/SparkSqlJobDriver AWS API Documentation
    #
    class SparkSqlJobDriver < Struct.new(
      :entry_point,
      :spark_sql_parameters)
      SENSITIVE = [:entry_point, :spark_sql_parameters]
      include Aws::Structure
    end

    # The information about job driver for Spark submit.
    #
    # @!attribute [rw] entry_point
    #   The entry point of job application.
    #   @return [String]
    #
    # @!attribute [rw] entry_point_arguments
    #   The arguments for job application.
    #   @return [Array<String>]
    #
    # @!attribute [rw] spark_submit_parameters
    #   The Spark submit parameters that are used for job runs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/SparkSubmitJobDriver AWS API Documentation
    #
    class SparkSubmitJobDriver < Struct.new(
      :entry_point,
      :entry_point_arguments,
      :spark_submit_parameters)
      SENSITIVE = [:entry_point, :entry_point_arguments, :spark_submit_parameters]
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the job run.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   The virtual cluster ID for which the job run request is submitted.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   The client idempotency token of the job run request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] execution_role_arn
    #   The execution role ARN for the job run.
    #   @return [String]
    #
    # @!attribute [rw] release_label
    #   The Amazon EMR release version to use for the job run.
    #   @return [String]
    #
    # @!attribute [rw] job_driver
    #   The job driver for the job run.
    #   @return [Types::JobDriver]
    #
    # @!attribute [rw] configuration_overrides
    #   The configuration overrides for the job run.
    #   @return [Types::ConfigurationOverrides]
    #
    # @!attribute [rw] tags
    #   The tags assigned to job runs.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] job_template_id
    #   The job template ID to be used to start the job run.
    #   @return [String]
    #
    # @!attribute [rw] job_template_parameters
    #   The values of job template parameters to start a job run.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] retry_policy_configuration
    #   The retry policy configuration for the job run.
    #   @return [Types::RetryPolicyConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/StartJobRunRequest AWS API Documentation
    #
    class StartJobRunRequest < Struct.new(
      :name,
      :virtual_cluster_id,
      :client_token,
      :execution_role_arn,
      :release_label,
      :job_driver,
      :configuration_overrides,
      :tags,
      :job_template_id,
      :job_template_parameters,
      :retry_policy_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   This output displays the started job run ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   This output displays the name of the started job run.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   This output lists the ARN of job run.
    #   @return [String]
    #
    # @!attribute [rw] virtual_cluster_id
    #   This output displays the virtual cluster ID for which the job run
    #   was submitted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/StartJobRunResponse AWS API Documentation
    #
    class StartJobRunResponse < Struct.new(
      :id,
      :name,
      :arn,
      :virtual_cluster_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configurations related to the TLS certificate for the security
    # configuration.
    #
    # @!attribute [rw] certificate_provider_type
    #   The TLS certificate type. Acceptable values: `PEM` or `Custom`.
    #   @return [String]
    #
    # @!attribute [rw] public_certificate_secret_arn
    #   Secrets Manager ARN that contains the public TLS certificate
    #   contents, used for communication between the user job and the system
    #   job.
    #   @return [String]
    #
    # @!attribute [rw] private_certificate_secret_arn
    #   Secrets Manager ARN that contains the private TLS certificate
    #   contents, used for communication between the user job and the system
    #   job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/TLSCertificateConfiguration AWS API Documentation
    #
    class TLSCertificateConfiguration < Struct.new(
      :certificate_provider_type,
      :public_certificate_secret_arn,
      :private_certificate_secret_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of resources.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags assigned to resources.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The configuration of a job template parameter.
    #
    # @!attribute [rw] type
    #   The type of the job template parameter. Allowed values are:
    #   ‘STRING’, ‘NUMBER’.
    #   @return [String]
    #
    # @!attribute [rw] default_value
    #   The default value for the job template parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/TemplateParameterConfiguration AWS API Documentation
    #
    class TemplateParameterConfiguration < Struct.new(
      :type,
      :default_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of resources.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The tag keys of the resources.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # Contains the parameters for a request to update a virtual cluster on
    # Amazon EMR on EKS.
    #
    # @!attribute [rw] id
    #   The ID of the virtual cluster to update.
    #   @return [String]
    #
    # @!attribute [rw] scheduler_configuration
    #   The scheduler configuration to apply to the virtual cluster. The new
    #   configuration fully replaces the existing one. If you omit
    #   `maxInQueueJobRuns`, the service removes the queue-depth limit. If
    #   you omit `maxConcurrentJobRuns`, the service applies the default
    #   limit of 1,000 concurrent job runs.
    #   @return [Types::SchedulerConfiguration]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If this token matches
    #   a previous request, the service ignores the request, but does not
    #   return an error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/UpdateVirtualClusterRequest AWS API Documentation
    #
    class UpdateVirtualClusterRequest < Struct.new(
      :id,
      :scheduler_configuration,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the virtual cluster returned after a successful update
    # request.
    #
    # @!attribute [rw] virtual_cluster
    #   The updated virtual cluster.
    #   @return [Types::VirtualCluster]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/UpdateVirtualClusterResponse AWS API Documentation
    #
    class UpdateVirtualClusterResponse < Struct.new(
      :virtual_cluster)
      SENSITIVE = []
      include Aws::Structure
    end

    # There are invalid parameters in the client request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # This entity describes a virtual cluster. A virtual cluster is a
    # Kubernetes namespace that Amazon EMR is registered with. Amazon EMR
    # uses virtual clusters to run jobs and host endpoints. Multiple virtual
    # clusters can be backed by the same physical cluster. However, each
    # virtual cluster maps to one namespace on an Amazon EKS cluster.
    # Virtual clusters do not create any active resources that contribute to
    # your bill or that require lifecycle management outside the service.
    #
    # @!attribute [rw] id
    #   The ID of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the virtual cluster. Virtual clusters that are created
    #   asynchronously start in `SUBMITTED` and move through `BOOTSTRAPPING`
    #   to `RUNNING`. Valid values:
    #
    #   * `SUBMITTED` - The service accepted the request to create the
    #     virtual cluster, and creation hasn't started yet.
    #
    #   * `BOOTSTRAPPING` - The service is provisioning the virtual cluster.
    #
    #   * `RUNNING` - The virtual cluster is ready.
    #
    #   * `TERMINATING` - The virtual cluster is being deleted, or is being
    #     cleaned up after its creation failed.
    #
    #   * `TERMINATED` - The virtual cluster is deleted. This is a terminal
    #     state.
    #
    #   * `TERMINATED_WITH_ERRORS` - The virtual cluster terminated with
    #     errors. This is a terminal state. For the cause, see
    #     `stateDetails` and `failureReason`.
    #
    #   * `ARRESTED` - The virtual cluster can't be used, and action is
    #     required before it can return to service.
    #   @return [String]
    #
    # @!attribute [rw] container_provider
    #   The container provider of the virtual cluster.
    #   @return [Types::ContainerProvider]
    #
    # @!attribute [rw] created_at
    #   The date and time when the virtual cluster is created.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The assigned tags of the virtual cluster.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] security_configuration_id
    #   The ID of the security configuration.
    #   @return [String]
    #
    # @!attribute [rw] session_enabled
    #   Specifies whether the virtual cluster has session support enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] scheduler_configuration
    #   The scheduler configuration (concurrency and queue limits) applied
    #   to the virtual cluster. The service does not return this field when
    #   no scheduler limits are configured.
    #   @return [Types::SchedulerConfiguration]
    #
    # @!attribute [rw] scheduler_status
    #   The current in-queue and concurrent job-run counts for the virtual
    #   cluster.
    #   @return [Types::SchedulerStatus]
    #
    # @!attribute [rw] state_details
    #   The details about the current state of the virtual cluster.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason for the virtual cluster to be in its current state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/emr-containers-2020-10-01/VirtualCluster AWS API Documentation
    #
    class VirtualCluster < Struct.new(
      :id,
      :name,
      :arn,
      :state,
      :container_provider,
      :created_at,
      :tags,
      :security_configuration_id,
      :session_enabled,
      :scheduler_configuration,
      :scheduler_status,
      :state_details,
      :failure_reason)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

