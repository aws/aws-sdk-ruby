# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::Mgn
  module Types

    # Operation denied due to a file permission or access check error.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :code)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_id
    #   Application ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Application ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Application name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Application description.
    #   @return [String]
    #
    # @!attribute [rw] is_archived
    #   Application archival status.
    #   @return [Boolean]
    #
    # @!attribute [rw] application_aggregated_status
    #   Application aggregated status.
    #   @return [Types::ApplicationAggregatedStatus]
    #
    # @!attribute [rw] creation_date_time
    #   Application creation dateTime.
    #   @return [String]
    #
    # @!attribute [rw] last_modified_date_time
    #   Application last modified dateTime.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Application tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] wave_id
    #   Application wave ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/Application AWS API Documentation
    #
    class Application < Struct.new(
      :application_id,
      :arn,
      :name,
      :description,
      :is_archived,
      :application_aggregated_status,
      :creation_date_time,
      :last_modified_date_time,
      :tags,
      :wave_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Application aggregated status.
    #
    # @!attribute [rw] last_update_date_time
    #   Application aggregated status last update dateTime.
    #   @return [String]
    #
    # @!attribute [rw] health_status
    #   Application aggregated status health status.
    #   @return [String]
    #
    # @!attribute [rw] progress_status
    #   Application aggregated status progress status.
    #   @return [String]
    #
    # @!attribute [rw] total_source_servers
    #   Application aggregated status total source servers amount.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ApplicationAggregatedStatus AWS API Documentation
    #
    class ApplicationAggregatedStatus < Struct.new(
      :last_update_date_time,
      :health_status,
      :progress_status,
      :total_source_servers)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_id
    #   Application ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ArchiveApplicationRequest AWS API Documentation
    #
    class ArchiveApplicationRequest < Struct.new(
      :application_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] wave_id
    #   Wave ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ArchiveWaveRequest AWS API Documentation
    #
    class ArchiveWaveRequest < Struct.new(
      :wave_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] wave_id
    #   Wave ID.
    #   @return [String]
    #
    # @!attribute [rw] application_i_ds
    #   Application IDs list.
    #   @return [Array<String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/AssociateApplicationsRequest AWS API Documentation
    #
    class AssociateApplicationsRequest < Struct.new(
      :wave_id,
      :application_i_ds,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/AssociateApplicationsResponse AWS API Documentation
    #
    class AssociateApplicationsResponse < Aws::EmptyStructure; end

    # @!attribute [rw] application_id
    #   Application ID.
    #   @return [String]
    #
    # @!attribute [rw] source_server_i_ds
    #   Source server IDs list.
    #   @return [Array<String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/AssociateSourceServersRequest AWS API Documentation
    #
    class AssociateSourceServersRequest < Struct.new(
      :application_id,
      :source_server_i_ds,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/AssociateSourceServersResponse AWS API Documentation
    #
    class AssociateSourceServersResponse < Aws::EmptyStructure; end

    # Source server CPU information.
    #
    # @!attribute [rw] cores
    #   The number of CPU cores on the source server.
    #   @return [Integer]
    #
    # @!attribute [rw] model_name
    #   The source server's CPU model name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CPU AWS API Documentation
    #
    class CPU < Struct.new(
      :cores,
      :model_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   The request to change the source server migration lifecycle state by
    #   source server ID.
    #   @return [String]
    #
    # @!attribute [rw] life_cycle
    #   The request to change the source server migration lifecycle state.
    #   @return [Types::ChangeServerLifeCycleStateSourceServerLifecycle]
    #
    # @!attribute [rw] account_id
    #   The request to change the source server migration account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ChangeServerLifeCycleStateRequest AWS API Documentation
    #
    class ChangeServerLifeCycleStateRequest < Struct.new(
      :source_server_id,
      :life_cycle,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to change the source server migration lifecycle state.
    #
    # @!attribute [rw] state
    #   The request to change the source server migration lifecycle state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ChangeServerLifeCycleStateSourceServerLifecycle AWS API Documentation
    #
    class ChangeServerLifeCycleStateSourceServerLifecycle < Struct.new(
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # A checksum structure used to verify data integrity.
    #
    # @!attribute [rw] encryption_algorithm
    #   The encryption algorithm used to generate the checksum.
    #   @return [String]
    #
    # @!attribute [rw] hash
    #   The hash value of the checksum.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/Checksum AWS API Documentation
    #
    class Checksum < Struct.new(
      :encryption_algorithm,
      :hash)
      SENSITIVE = []
      include Aws::Structure
    end

    # Maps a source CIDR range to the corresponding target CIDR range to use
    # in the target network.
    #
    # @!attribute [rw] original_cidr
    #   The original CIDR range in the source network.
    #   @return [String]
    #
    # @!attribute [rw] updated_cidr
    #   The updated CIDR range to use in the target network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CidrMapping AWS API Documentation
    #
    class CidrMapping < Struct.new(
      :original_cidr,
      :updated_cidr)
      SENSITIVE = []
      include Aws::Structure
    end

    # Status details for a specific code generation output format.
    #
    # @!attribute [rw] status
    #   The status of the code generation for this output format.
    #   @return [String]
    #
    # @!attribute [rw] status_detail_list
    #   A list of detailed status information for the code generation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CodeGenerationOutputFormatStatusDetails AWS API Documentation
    #
    class CodeGenerationOutputFormatStatusDetails < Struct.new(
      :status,
      :status_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request could not be completed due to a conflict with the current
    # state of the target resource.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   A conflict occurred when prompting for the Resource ID.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   A conflict occurred when prompting for resource type.
    #   @return [String]
    #
    # @!attribute [rw] errors
    #   Conflict Exception specific errors.
    #   @return [Array<Types::ErrorDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :code,
      :resource_id,
      :resource_type,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_id
    #   Connector ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Connector name.
    #   @return [String]
    #
    # @!attribute [rw] ssm_instance_id
    #   Connector SSM instance ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Connector arn.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Connector tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] ssm_command_config
    #   Connector SSM command config.
    #   @return [Types::ConnectorSsmCommandConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/Connector AWS API Documentation
    #
    class Connector < Struct.new(
      :connector_id,
      :name,
      :ssm_instance_id,
      :arn,
      :tags,
      :ssm_command_config)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Connector SSM command config.
    #
    # @!attribute [rw] s3_output_enabled
    #   Connector SSM command config S3 output enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] output_s3_bucket_name
    #   Connector SSM command config output S3 bucket name.
    #   @return [String]
    #
    # @!attribute [rw] cloud_watch_output_enabled
    #   Connector SSM command config CloudWatch output enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] cloud_watch_log_group_name
    #   Connector SSM command config CloudWatch log group name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ConnectorSsmCommandConfig AWS API Documentation
    #
    class ConnectorSsmCommandConfig < Struct.new(
      :s3_output_enabled,
      :output_s3_bucket_name,
      :cloud_watch_output_enabled,
      :cloud_watch_log_group_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   Application name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Application description.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Application tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateApplicationRequest AWS API Documentation
    #
    class CreateApplicationRequest < Struct.new(
      :name,
      :description,
      :tags,
      :account_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   Create Connector request name.
    #   @return [String]
    #
    # @!attribute [rw] ssm_instance_id
    #   Create Connector request SSM instance ID.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Create Connector request tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] ssm_command_config
    #   Create Connector request SSM command config.
    #   @return [Types::ConnectorSsmCommandConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateConnectorRequest AWS API Documentation
    #
    class CreateConnectorRequest < Struct.new(
      :name,
      :ssm_instance_id,
      :tags,
      :ssm_command_config)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] post_launch_actions
    #   Launch configuration template post launch actions.
    #   @return [Types::PostLaunchActions]
    #
    # @!attribute [rw] enable_map_auto_tagging
    #   Enable map auto tagging.
    #   @return [Boolean]
    #
    # @!attribute [rw] map_auto_tagging_mpe_id
    #   Launch configuration template map auto tagging MPE ID.
    #   @return [String]
    #
    # @!attribute [rw] map_auto_tagging_key
    #   Launch configuration template map auto tagging key.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Request to associate tags during creation of a Launch Configuration
    #   Template.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] launch_disposition
    #   Launch disposition.
    #   @return [String]
    #
    # @!attribute [rw] target_instance_type_right_sizing_method
    #   Target instance type right-sizing method.
    #   @return [String]
    #
    # @!attribute [rw] copy_private_ip
    #   Copy private Ip.
    #   @return [Boolean]
    #
    # @!attribute [rw] associate_public_ip_address
    #   Associate public Ip address.
    #   @return [Boolean]
    #
    # @!attribute [rw] copy_tags
    #   Copy tags.
    #   @return [Boolean]
    #
    # @!attribute [rw] licensing
    #   Configure Licensing.
    #   @return [Types::Licensing]
    #
    # @!attribute [rw] boot_mode
    #   Launch configuration template boot mode.
    #   @return [String]
    #
    # @!attribute [rw] small_volume_max_size
    #   Small volume maximum size.
    #   @return [Integer]
    #
    # @!attribute [rw] small_volume_conf
    #   Small volume config.
    #   @return [Types::LaunchTemplateDiskConf]
    #
    # @!attribute [rw] large_volume_conf
    #   Large volume config.
    #   @return [Types::LaunchTemplateDiskConf]
    #
    # @!attribute [rw] enable_parameters_encryption
    #   Enable parameters encryption.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters_encryption_key
    #   Parameters encryption key.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateLaunchConfigurationTemplateRequest AWS API Documentation
    #
    class CreateLaunchConfigurationTemplateRequest < Struct.new(
      :post_launch_actions,
      :enable_map_auto_tagging,
      :map_auto_tagging_mpe_id,
      :map_auto_tagging_key,
      :tags,
      :launch_disposition,
      :target_instance_type_right_sizing_method,
      :copy_private_ip,
      :associate_public_ip_address,
      :copy_tags,
      :licensing,
      :boot_mode,
      :small_volume_max_size,
      :small_volume_conf,
      :large_volume_conf,
      :enable_parameters_encryption,
      :parameters_encryption_key)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] source_configurations
    #   A list of source configurations for the network migration.
    #   @return [Array<Types::SourceConfiguration>]
    #
    # @!attribute [rw] definition_type
    #   Specifies the type of the definition. `MIGRATION` migrates an
    #   existing network. `NEW_NETWORK` designs a new network. If you omit
    #   this value, the definition type is `MIGRATION`.
    #   @return [String]
    #
    # @!attribute [rw] target_s3_configuration
    #   The S3 configuration for storing the target network artifacts.
    #   @return [Types::TargetS3Configuration]
    #
    # @!attribute [rw] target_network
    #   The target network configuration including topology and CIDR ranges.
    #   @return [Types::TargetNetwork]
    #
    # @!attribute [rw] target_deployment
    #   The target deployment configuration for the migrated network.
    #   @return [String]
    #
    # @!attribute [rw] vpc_provisioning_strategy
    #   Specifies whether to create new target VPCs or use existing ones.
    #   Set to `CREATE_NEW` to provision new target VPCs as part of the
    #   migration, or `USE_EXISTING` to migrate into existing VPCs in the
    #   target account.
    #   @return [String]
    #
    # @!attribute [rw] cidr_mappings
    #   A list of CIDR mappings that map original source CIDR ranges to
    #   updated target CIDR ranges. CIDR mappings can be provided only when
    #   `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    #   @return [Array<Types::CidrMapping>]
    #
    # @!attribute [rw] tags
    #   Tags to assign to the network migration definition.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] scope_tags
    #   Scope tags for the network migration definition to control access
    #   and organization.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateNetworkMigrationDefinitionRequest AWS API Documentation
    #
    class CreateNetworkMigrationDefinitionRequest < Struct.new(
      :client_token,
      :name,
      :description,
      :source_configurations,
      :definition_type,
      :target_s3_configuration,
      :target_network,
      :target_deployment,
      :vpc_provisioning_strategy,
      :cidr_mappings,
      :tags,
      :scope_tags)
      SENSITIVE = [:tags, :scope_tags]
      include Aws::Structure
    end

    # An operation that creates a new construct in the segment.
    #
    # @!attribute [rw] name
    #   The name for the new construct.
    #   @return [String]
    #
    # @!attribute [rw] excluded
    #   Whether the new construct is excluded from the migration.
    #   @return [Boolean]
    #
    # @!attribute [rw] properties
    #   The properties of the new construct, using their native value types.
    #   @return [Hash<String,Hash,Array,String,Numeric,Boolean>]
    #
    # @!attribute [rw] configuration
    #   The initial construct-type-specific behavioral configuration for the
    #   new construct.
    #   @return [Types::OperationConfigurationUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateOperation AWS API Documentation
    #
    class CreateOperation < Struct.new(
      :name,
      :excluded,
      :properties,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the source action.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the source action.
    #   @return [String]
    #
    # @!attribute [rw] ssm_parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #   @return [String]
    #
    # @!attribute [rw] timeout_seconds
    #   The maximum time, in seconds, that the script can run on each source
    #   server.
    #   @return [Integer]
    #
    # @!attribute [rw] operating_system
    #   The operating system of the source servers that the script runs on.
    #   Set to `linux` or `windows` to run the script only on source servers
    #   with that operating system, or `all` to run it on both.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to assign to the source action.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateRemoteSourceActionRequest AWS API Documentation
    #
    class CreateRemoteSourceActionRequest < Struct.new(
      :name,
      :description,
      :ssm_parameter_name,
      :timeout_seconds,
      :operating_system,
      :tags,
      :account_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] remote_source_action_id
    #   The unique identifier of the source action.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the source action.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the source action.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the source action.
    #   @return [String]
    #
    # @!attribute [rw] ssm_parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #   @return [String]
    #
    # @!attribute [rw] timeout_seconds
    #   The maximum time, in seconds, that the script can run on each source
    #   server.
    #   @return [Integer]
    #
    # @!attribute [rw] operating_system
    #   The operating system of the source servers that the script runs on.
    #   Absent when the script runs on both Linux and Windows.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags assigned to the source action.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateRemoteSourceActionResponse AWS API Documentation
    #
    class CreateRemoteSourceActionResponse < Struct.new(
      :remote_source_action_id,
      :arn,
      :name,
      :description,
      :ssm_parameter_name,
      :timeout_seconds,
      :operating_system,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] staging_area_subnet_id
    #   Request to configure the Staging Area subnet ID during Replication
    #   Settings template creation.
    #   @return [String]
    #
    # @!attribute [rw] associate_default_security_group
    #   Request to associate the default Application Migration Service
    #   Security group with the Replication Settings template.
    #   @return [Boolean]
    #
    # @!attribute [rw] replication_servers_security_groups_i_ds
    #   Request to configure the Replication Server Security group ID during
    #   Replication Settings template creation.
    #   @return [Array<String>]
    #
    # @!attribute [rw] replication_server_instance_type
    #   Request to configure the Replication Server instance type during
    #   Replication Settings template creation.
    #   @return [String]
    #
    # @!attribute [rw] use_dedicated_replication_server
    #   Request to use Dedicated Replication Servers during Replication
    #   Settings template creation.
    #   @return [Boolean]
    #
    # @!attribute [rw] default_large_staging_disk_type
    #   Request to configure the default large staging disk EBS volume type
    #   during Replication Settings template creation.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption
    #   Request to configure EBS encryption during Replication Settings
    #   template creation.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption_key_arn
    #   Request to configure an EBS encryption key during Replication
    #   Settings template creation.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth_throttling
    #   Request to configure bandwidth throttling during Replication
    #   Settings template creation.
    #   @return [Integer]
    #
    # @!attribute [rw] data_plane_routing
    #   Request to configure data plane routing during Replication Settings
    #   template creation.
    #   @return [String]
    #
    # @!attribute [rw] create_public_ip
    #   Request to create Public IP during Replication Settings template
    #   creation.
    #   @return [Boolean]
    #
    # @!attribute [rw] staging_area_tags
    #   Request to configure Staging Area tags during Replication Settings
    #   template creation.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] use_fips_endpoint
    #   Request to use Fips Endpoint during Replication Settings template
    #   creation.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   Request to configure tags during Replication Settings template
    #   creation.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] internet_protocol
    #   Request to configure the internet protocol to IPv4 or IPv6.
    #   @return [String]
    #
    # @!attribute [rw] store_snapshot_on_local_zone
    #   Request to store snapshot on local zone during Replication Settings
    #   template creation.
    #   @return [Boolean]
    #
    # @!attribute [rw] outpost_snapshot_location
    #   Request to set the location of replication snapshots when the
    #   staging area subnet is on an AWS Outpost during Replication Settings
    #   template creation. Set to `OUTPOST` to keep replication snapshots on
    #   the Outpost, or `REGION` to store them in the AWS Region. Required
    #   when the staging area subnet is on an Outpost, and not allowed
    #   otherwise.
    #   @return [String]
    #
    # @!attribute [rw] storage_configuration
    #   Request to configure storage during Replication Settings template
    #   creation.
    #   @return [Types::StorageConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateReplicationConfigurationTemplateRequest AWS API Documentation
    #
    class CreateReplicationConfigurationTemplateRequest < Struct.new(
      :staging_area_subnet_id,
      :associate_default_security_group,
      :replication_servers_security_groups_i_ds,
      :replication_server_instance_type,
      :use_dedicated_replication_server,
      :default_large_staging_disk_type,
      :ebs_encryption,
      :ebs_encryption_key_arn,
      :bandwidth_throttling,
      :data_plane_routing,
      :create_public_ip,
      :staging_area_tags,
      :use_fips_endpoint,
      :tags,
      :internet_protocol,
      :store_snapshot_on_local_zone,
      :outpost_snapshot_location,
      :storage_configuration)
      SENSITIVE = [:staging_area_tags, :tags]
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   Wave name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Wave description.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Wave tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/CreateWaveRequest AWS API Documentation
    #
    class CreateWaveRequest < Struct.new(
      :name,
      :description,
      :tags,
      :account_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Error in data replication.
    #
    # @!attribute [rw] error
    #   Error in data replication.
    #   @return [String]
    #
    # @!attribute [rw] raw_error
    #   Error in data replication.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DataReplicationError AWS API Documentation
    #
    class DataReplicationError < Struct.new(
      :error,
      :raw_error)
      SENSITIVE = []
      include Aws::Structure
    end

    # Request data replication info.
    #
    # @!attribute [rw] lag_duration
    #   Request to query data replication lag duration.
    #   @return [String]
    #
    # @!attribute [rw] eta_date_time
    #   Request to query the time when data replication will be complete.
    #   @return [String]
    #
    # @!attribute [rw] replicated_disks
    #   Request to query disks replicated.
    #   @return [Array<Types::DataReplicationInfoReplicatedDisk>]
    #
    # @!attribute [rw] data_replication_state
    #   Request to query the data replication state.
    #   @return [String]
    #
    # @!attribute [rw] data_replication_initiation
    #   Request to query whether data replication has been initiated.
    #   @return [Types::DataReplicationInitiation]
    #
    # @!attribute [rw] data_replication_error
    #   Error in obtaining data replication info.
    #   @return [Types::DataReplicationError]
    #
    # @!attribute [rw] last_snapshot_date_time
    #   Request to query data replication last snapshot time.
    #   @return [String]
    #
    # @!attribute [rw] replicator_id
    #   Replication server instance ID.
    #   @return [String]
    #
    # @!attribute [rw] staging_outpost_arn
    #   The ARN of the AWS Outpost that hosts the staging area, when the
    #   staging area subnet is on an Outpost.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DataReplicationInfo AWS API Documentation
    #
    class DataReplicationInfo < Struct.new(
      :lag_duration,
      :eta_date_time,
      :replicated_disks,
      :data_replication_state,
      :data_replication_initiation,
      :data_replication_error,
      :last_snapshot_date_time,
      :replicator_id,
      :staging_outpost_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Request to query disks replicated.
    #
    # @!attribute [rw] device_name
    #   Request to query device name.
    #   @return [String]
    #
    # @!attribute [rw] total_storage_bytes
    #   Request to query total amount of data replicated in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] replicated_storage_bytes
    #   Request to query amount of data replicated in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] rescanned_storage_bytes
    #   Request to query amount of data rescanned in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] backlogged_storage_bytes
    #   Request to query data replication backlog size in bytes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DataReplicationInfoReplicatedDisk AWS API Documentation
    #
    class DataReplicationInfoReplicatedDisk < Struct.new(
      :device_name,
      :total_storage_bytes,
      :replicated_storage_bytes,
      :rescanned_storage_bytes,
      :backlogged_storage_bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Data replication initiation.
    #
    # @!attribute [rw] start_date_time
    #   Request to query data initiation start date and time.
    #   @return [String]
    #
    # @!attribute [rw] next_attempt_date_time
    #   Request to query next data initiation date and time.
    #   @return [String]
    #
    # @!attribute [rw] steps
    #   Request to query data initiation steps.
    #   @return [Array<Types::DataReplicationInitiationStep>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DataReplicationInitiation AWS API Documentation
    #
    class DataReplicationInitiation < Struct.new(
      :start_date_time,
      :next_attempt_date_time,
      :steps)
      SENSITIVE = []
      include Aws::Structure
    end

    # Data replication initiation step.
    #
    # @!attribute [rw] name
    #   Request to query data initiation step name.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Request to query data initiation status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DataReplicationInitiationStep AWS API Documentation
    #
    class DataReplicationInitiationStep < Struct.new(
      :name,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_id
    #   Application ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteApplicationRequest AWS API Documentation
    #
    class DeleteApplicationRequest < Struct.new(
      :application_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteApplicationResponse AWS API Documentation
    #
    class DeleteApplicationResponse < Aws::EmptyStructure; end

    # @!attribute [rw] connector_id
    #   Delete Connector request connector ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteConnectorRequest AWS API Documentation
    #
    class DeleteConnectorRequest < Struct.new(
      :connector_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   Request to delete Job from service by Job ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to delete Job from service by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteJobRequest AWS API Documentation
    #
    class DeleteJobRequest < Struct.new(
      :job_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteJobResponse AWS API Documentation
    #
    class DeleteJobResponse < Aws::EmptyStructure; end

    # @!attribute [rw] launch_configuration_template_id
    #   ID of resource to be deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteLaunchConfigurationTemplateRequest AWS API Documentation
    #
    class DeleteLaunchConfigurationTemplateRequest < Struct.new(
      :launch_configuration_template_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteLaunchConfigurationTemplateResponse AWS API Documentation
    #
    class DeleteLaunchConfigurationTemplateResponse < Aws::EmptyStructure; end

    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteNetworkMigrationDefinitionRequest AWS API Documentation
    #
    class DeleteNetworkMigrationDefinitionRequest < Struct.new(
      :network_migration_definition_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteNetworkMigrationDefinitionResponse AWS API Documentation
    #
    class DeleteNetworkMigrationDefinitionResponse < Aws::EmptyStructure; end

    # An operation that deletes a construct from the mapping.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteOperation AWS API Documentation
    #
    class DeleteOperation < Aws::EmptyStructure; end

    # @!attribute [rw] remote_source_action_id
    #   The unique identifier of the source action to delete.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteRemoteSourceActionRequest AWS API Documentation
    #
    class DeleteRemoteSourceActionRequest < Struct.new(
      :remote_source_action_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteRemoteSourceActionResponse AWS API Documentation
    #
    class DeleteRemoteSourceActionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] replication_configuration_template_id
    #   Request to delete Replication Configuration Template from service by
    #   Replication Configuration Template ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteReplicationConfigurationTemplateRequest AWS API Documentation
    #
    class DeleteReplicationConfigurationTemplateRequest < Struct.new(
      :replication_configuration_template_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteReplicationConfigurationTemplateResponse AWS API Documentation
    #
    class DeleteReplicationConfigurationTemplateResponse < Aws::EmptyStructure; end

    # @!attribute [rw] source_server_id
    #   Request to delete Source Server from service by Server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to delete Source Server from service by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteSourceServerRequest AWS API Documentation
    #
    class DeleteSourceServerRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteSourceServerResponse AWS API Documentation
    #
    class DeleteSourceServerResponse < Aws::EmptyStructure; end

    # @!attribute [rw] vcenter_client_id
    #   ID of resource to be deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteVcenterClientRequest AWS API Documentation
    #
    class DeleteVcenterClientRequest < Struct.new(
      :vcenter_client_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] wave_id
    #   Wave ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteWaveRequest AWS API Documentation
    #
    class DeleteWaveRequest < Struct.new(
      :wave_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DeleteWaveResponse AWS API Documentation
    #
    class DeleteWaveResponse < Aws::EmptyStructure; end

    # @!attribute [rw] job_id
    #   Request to describe Job log job ID.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Request to describe Job log item maximum results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Request to describe Job log next token.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to describe Job log Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeJobLogItemsRequest AWS API Documentation
    #
    class DescribeJobLogItemsRequest < Struct.new(
      :job_id,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   Request to describe Job log response items.
    #   @return [Array<Types::JobLog>]
    #
    # @!attribute [rw] next_token
    #   Request to describe Job log response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeJobLogItemsResponse AWS API Documentation
    #
    class DescribeJobLogItemsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Request to describe Job log filters.
    #   @return [Types::DescribeJobsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   Request to describe job log items by max results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Request to describe job log items by next token.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to describe job log items by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeJobsRequest AWS API Documentation
    #
    class DescribeJobsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Request to describe Job log filters.
    #
    # @!attribute [rw] job_i_ds
    #   Request to describe Job log filters by job ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] from_date
    #   Request to describe Job log filters by date.
    #   @return [String]
    #
    # @!attribute [rw] to_date
    #   Request to describe job log items by last date.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeJobsRequestFilters AWS API Documentation
    #
    class DescribeJobsRequestFilters < Struct.new(
      :job_i_ds,
      :from_date,
      :to_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   Request to describe Job log items.
    #   @return [Array<Types::Job>]
    #
    # @!attribute [rw] next_token
    #   Request to describe Job response by next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeJobsResponse AWS API Documentation
    #
    class DescribeJobsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] launch_configuration_template_i_ds
    #   Request to filter Launch Configuration Templates list by Launch
    #   Configuration Template ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   Maximum results to be returned in
    #   DescribeLaunchConfigurationTemplates.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Next pagination token returned from
    #   DescribeLaunchConfigurationTemplates.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeLaunchConfigurationTemplatesRequest AWS API Documentation
    #
    class DescribeLaunchConfigurationTemplatesRequest < Struct.new(
      :launch_configuration_template_i_ds,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   List of items returned by DescribeLaunchConfigurationTemplates.
    #   @return [Array<Types::LaunchConfigurationTemplate>]
    #
    # @!attribute [rw] next_token
    #   Next pagination token returned from
    #   DescribeLaunchConfigurationTemplates.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeLaunchConfigurationTemplatesResponse AWS API Documentation
    #
    class DescribeLaunchConfigurationTemplatesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] replication_configuration_template_i_ds
    #   Request to describe Replication Configuration template by template
    #   IDs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   Request to describe Replication Configuration template by max
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Request to describe Replication Configuration template by next
    #   token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeReplicationConfigurationTemplatesRequest AWS API Documentation
    #
    class DescribeReplicationConfigurationTemplatesRequest < Struct.new(
      :replication_configuration_template_i_ds,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   Request to describe Replication Configuration template by items.
    #   @return [Array<Types::ReplicationConfigurationTemplate>]
    #
    # @!attribute [rw] next_token
    #   Request to describe Replication Configuration template by next
    #   token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeReplicationConfigurationTemplatesResponse AWS API Documentation
    #
    class DescribeReplicationConfigurationTemplatesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Request to filter Source Servers list.
    #   @return [Types::DescribeSourceServersRequestFilters]
    #
    # @!attribute [rw] max_results
    #   Request to filter Source Servers list by maximum results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Request to filter Source Servers list by next token.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to filter Source Servers list by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeSourceServersRequest AWS API Documentation
    #
    class DescribeSourceServersRequest < Struct.new(
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Request to filter Source Servers list.
    #
    # @!attribute [rw] source_server_i_ds
    #   Request to filter Source Servers list by Source Server ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] is_archived
    #   Request to filter Source Servers list by archived.
    #   @return [Boolean]
    #
    # @!attribute [rw] replication_types
    #   Request to filter Source Servers list by replication type.
    #   @return [Array<String>]
    #
    # @!attribute [rw] life_cycle_states
    #   Request to filter Source Servers list by life cycle states.
    #   @return [Array<String>]
    #
    # @!attribute [rw] application_i_ds
    #   Request to filter Source Servers list by application IDs.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeSourceServersRequestFilters AWS API Documentation
    #
    class DescribeSourceServersRequestFilters < Struct.new(
      :source_server_i_ds,
      :is_archived,
      :replication_types,
      :life_cycle_states,
      :application_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of returned Source Servers.
    #   @return [Array<Types::SourceServer>]
    #
    # @!attribute [rw] next_token
    #   The token of the next Source Server to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeSourceServersResponse AWS API Documentation
    #
    class DescribeSourceServersResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   Maximum results to be returned in DescribeVcenterClients.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Next pagination token to be provided for DescribeVcenterClients.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeVcenterClientsRequest AWS API Documentation
    #
    class DescribeVcenterClientsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   List of items returned by DescribeVcenterClients.
    #   @return [Array<Types::VcenterClient>]
    #
    # @!attribute [rw] next_token
    #   Next pagination token returned from DescribeVcenterClients.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DescribeVcenterClientsResponse AWS API Documentation
    #
    class DescribeVcenterClientsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] wave_id
    #   Wave ID.
    #   @return [String]
    #
    # @!attribute [rw] application_i_ds
    #   Application IDs list.
    #   @return [Array<String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisassociateApplicationsRequest AWS API Documentation
    #
    class DisassociateApplicationsRequest < Struct.new(
      :wave_id,
      :application_i_ds,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisassociateApplicationsResponse AWS API Documentation
    #
    class DisassociateApplicationsResponse < Aws::EmptyStructure; end

    # @!attribute [rw] application_id
    #   Application ID.
    #   @return [String]
    #
    # @!attribute [rw] source_server_i_ds
    #   Source server IDs list.
    #   @return [Array<String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisassociateSourceServersRequest AWS API Documentation
    #
    class DisassociateSourceServersRequest < Struct.new(
      :application_id,
      :source_server_i_ds,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisassociateSourceServersResponse AWS API Documentation
    #
    class DisassociateSourceServersResponse < Aws::EmptyStructure; end

    # @!attribute [rw] source_server_id
    #   Request to disconnect Source Server from service by Server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to disconnect Source Server from service by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/DisconnectFromServiceRequest AWS API Documentation
    #
    class DisconnectFromServiceRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The disk identifier.
    #
    # @!attribute [rw] device_name
    #   The disk or device name.
    #   @return [String]
    #
    # @!attribute [rw] bytes
    #   The amount of storage on the disk in bytes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/Disk AWS API Documentation
    #
    class Disk < Struct.new(
      :device_name,
      :bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # S3 configuration for the source import file to be enriched.
    #
    # @!attribute [rw] s3_bucket
    #   The name of the S3 bucket containing the source import file.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   The AWS account ID of the S3 bucket owner.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   The S3 key (path) for the source import file.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/EnrichmentSourceS3Configuration AWS API Documentation
    #
    class EnrichmentSourceS3Configuration < Struct.new(
      :s3_bucket,
      :s3_bucket_owner,
      :s3_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # S3 configuration for storing the enriched import file.
    #
    # @!attribute [rw] s3_bucket
    #   The name of the S3 bucket where the enriched import file will be
    #   stored.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   The AWS account ID of the target S3 bucket owner.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   The S3 key (path) where the enriched import file will be stored.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/EnrichmentTargetS3Configuration AWS API Documentation
    #
    class EnrichmentTargetS3Configuration < Struct.new(
      :s3_bucket,
      :s3_bucket_owner,
      :s3_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # Error details.
    #
    # @!attribute [rw] message
    #   Error details message.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   Error details code.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Error details resourceId.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Error details resourceType.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ErrorDetails AWS API Documentation
    #
    class ErrorDetails < Struct.new(
      :message,
      :code,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Export errors data.
    #
    # @!attribute [rw] raw_error
    #   Export errors data raw error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ExportErrorData AWS API Documentation
    #
    class ExportErrorData < Struct.new(
      :raw_error)
      SENSITIVE = []
      include Aws::Structure
    end

    # Export task.
    #
    # @!attribute [rw] export_id
    #   Export task id.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   ExportTask arn.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket
    #   Export task s3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   Export task s3 key.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   Export task s3 bucket owner.
    #   @return [String]
    #
    # @!attribute [rw] creation_date_time
    #   Export task creation datetime.
    #   @return [String]
    #
    # @!attribute [rw] end_date_time
    #   Export task end datetime.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Export task status.
    #   @return [String]
    #
    # @!attribute [rw] progress_percentage
    #   Export task progress percentage.
    #   @return [Float]
    #
    # @!attribute [rw] summary
    #   Export task summary.
    #   @return [Types::ExportTaskSummary]
    #
    # @!attribute [rw] tags
    #   Export task tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ExportTask AWS API Documentation
    #
    class ExportTask < Struct.new(
      :export_id,
      :arn,
      :s3_bucket,
      :s3_key,
      :s3_bucket_owner,
      :creation_date_time,
      :end_date_time,
      :status,
      :progress_percentage,
      :summary,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Export task error.
    #
    # @!attribute [rw] error_date_time
    #   Export task error datetime.
    #   @return [String]
    #
    # @!attribute [rw] error_data
    #   Export task error data.
    #   @return [Types::ExportErrorData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ExportTaskError AWS API Documentation
    #
    class ExportTaskError < Struct.new(
      :error_date_time,
      :error_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Export task summary.
    #
    # @!attribute [rw] servers_count
    #   Export task summary servers count.
    #   @return [Integer]
    #
    # @!attribute [rw] applications_count
    #   Export task summary applications count.
    #   @return [Integer]
    #
    # @!attribute [rw] waves_count
    #   Export task summary waves count.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ExportTaskSummary AWS API Documentation
    #
    class ExportTaskSummary < Struct.new(
      :servers_count,
      :applications_count,
      :waves_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Request to finalize Cutover by Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to finalize Cutover by Source Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/FinalizeCutoverRequest AWS API Documentation
    #
    class FinalizeCutoverRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # FSx for ONTAP storage configuration.
    #
    # @!attribute [rw] storage_virtual_machine_id
    #   FSx ONTAP configuration storage virtual machine ID.
    #   @return [String]
    #
    # @!attribute [rw] credentials_secret_arn
    #   FSx ONTAP configuration credentials secret ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/FsxOntapConfiguration AWS API Documentation
    #
    class FsxOntapConfiguration < Struct.new(
      :storage_virtual_machine_id,
      :credentials_secret_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Request to get the launch configuration defaults by Source Server
    #   ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to get the launch configuration defaults by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetLaunchConfigurationDefaultsRequest AWS API Documentation
    #
    class GetLaunchConfigurationDefaultsRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Source Server ID of the launch configuration defaults.
    #   @return [String]
    #
    # @!attribute [rw] small_volume_max_size
    #   Disks up to this size, in GiB, use the small volume configuration,
    #   and larger disks use the large one. `0` means every disk uses the
    #   large one.
    #   @return [Integer]
    #
    # @!attribute [rw] small_volume_configuration
    #   Volume configuration for disks up to `smallVolumeMaxSize`. Omitted
    #   when none of its fields is set.
    #   @return [Types::SourceServerVolumeConfiguration]
    #
    # @!attribute [rw] large_volume_configuration
    #   Volume configuration for disks larger than `smallVolumeMaxSize`.
    #   Omitted when none of its fields is set.
    #   @return [Types::SourceServerVolumeConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetLaunchConfigurationDefaultsResponse AWS API Documentation
    #
    class GetLaunchConfigurationDefaultsResponse < Struct.new(
      :source_server_id,
      :small_volume_max_size,
      :small_volume_configuration,
      :large_volume_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Request to get Launch Configuration information by Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to get Launch Configuration information by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetLaunchConfigurationRequest AWS API Documentation
    #
    class GetLaunchConfigurationRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition to
    #   retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetNetworkMigrationDefinitionRequest AWS API Documentation
    #
    class GetNetworkMigrationDefinitionRequest < Struct.new(
      :network_migration_definition_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The unique identifier of the mapper segment.
    #   @return [String]
    #
    # @!attribute [rw] construct_id
    #   The unique identifier of the construct within the segment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetNetworkMigrationMapperSegmentConstructRequest AWS API Documentation
    #
    class GetNetworkMigrationMapperSegmentConstructRequest < Struct.new(
      :network_migration_definition_id,
      :network_migration_execution_id,
      :segment_id,
      :construct_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] construct
    #   The construct metadata including type, name, and configuration.
    #   @return [Types::NetworkMigrationMapperSegmentConstruct]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetNetworkMigrationMapperSegmentConstructResponse AWS API Documentation
    #
    class GetNetworkMigrationMapperSegmentConstructResponse < Struct.new(
      :construct)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Request to get Replication Configuration by Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to get Replication Configuration by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/GetReplicationConfigurationRequest AWS API Documentation
    #
    class GetReplicationConfigurationRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identification hints.
    #
    # @!attribute [rw] fqdn
    #   FQDN address identification hint.
    #   @return [String]
    #
    # @!attribute [rw] hostname
    #   Hostname identification hint.
    #   @return [String]
    #
    # @!attribute [rw] vm_ware_uuid
    #   vmWare UUID identification hint.
    #   @return [String]
    #
    # @!attribute [rw] aws_instance_id
    #   AWS Instance ID identification hint.
    #   @return [String]
    #
    # @!attribute [rw] vm_path
    #   vCenter VM path identification hint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/IdentificationHints AWS API Documentation
    #
    class IdentificationHints < Struct.new(
      :fqdn,
      :hostname,
      :vm_ware_uuid,
      :aws_instance_id,
      :vm_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Import error data.
    #
    # @!attribute [rw] source_server_id
    #   Import error data source server ID.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   Import error data application ID.
    #   @return [String]
    #
    # @!attribute [rw] wave_id
    #   Import error data wave id.
    #   @return [String]
    #
    # @!attribute [rw] ec2_launch_template_id
    #   Import error data ec2 LaunchTemplate ID.
    #   @return [String]
    #
    # @!attribute [rw] row_number
    #   Import error data row number.
    #   @return [Integer]
    #
    # @!attribute [rw] raw_error
    #   Import error data raw error.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Import error data source account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportErrorData AWS API Documentation
    #
    class ImportErrorData < Struct.new(
      :source_server_id,
      :application_id,
      :wave_id,
      :ec2_launch_template_id,
      :row_number,
      :raw_error,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about an import file enrichment job.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the import file enrichment job.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the enrichment job was created.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the enrichment job completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the import file enrichment job.
    #   @return [String]
    #
    # @!attribute [rw] status_details
    #   Detailed status information about the enrichment job.
    #   @return [String]
    #
    # @!attribute [rw] checksum
    #   The checksum of the enriched file for integrity verification.
    #   @return [Types::Checksum]
    #
    # @!attribute [rw] s3_bucket_target
    #   The target S3 configuration for the enriched import file.
    #   @return [Types::EnrichmentTargetS3Configuration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportFileEnrichment AWS API Documentation
    #
    class ImportFileEnrichment < Struct.new(
      :job_id,
      :created_at,
      :ended_at,
      :status,
      :status_details,
      :checksum,
      :s3_bucket_target)
      SENSITIVE = []
      include Aws::Structure
    end

    # Import task.
    #
    # @!attribute [rw] import_id
    #   Import task id.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   ImportTask arn.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_source
    #   Import task s3 bucket source.
    #   @return [Types::S3BucketSource]
    #
    # @!attribute [rw] creation_date_time
    #   Import task creation datetime.
    #   @return [String]
    #
    # @!attribute [rw] end_date_time
    #   Import task end datetime.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Import task status.
    #   @return [String]
    #
    # @!attribute [rw] progress_percentage
    #   Import task progress percentage.
    #   @return [Float]
    #
    # @!attribute [rw] summary
    #   Import task summary.
    #   @return [Types::ImportTaskSummary]
    #
    # @!attribute [rw] tags
    #   Import task tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportTask AWS API Documentation
    #
    class ImportTask < Struct.new(
      :import_id,
      :arn,
      :s3_bucket_source,
      :creation_date_time,
      :end_date_time,
      :status,
      :progress_percentage,
      :summary,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Import task error.
    #
    # @!attribute [rw] error_date_time
    #   Import task error datetime.
    #   @return [String]
    #
    # @!attribute [rw] error_type
    #   Import task error type.
    #   @return [String]
    #
    # @!attribute [rw] error_data
    #   Import task error data.
    #   @return [Types::ImportErrorData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportTaskError AWS API Documentation
    #
    class ImportTaskError < Struct.new(
      :error_date_time,
      :error_type,
      :error_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Import task summary.
    #
    # @!attribute [rw] waves
    #   Import task summary waves.
    #   @return [Types::ImportTaskSummaryWaves]
    #
    # @!attribute [rw] applications
    #   Import task summary applications.
    #   @return [Types::ImportTaskSummaryApplications]
    #
    # @!attribute [rw] servers
    #   Import task summary servers.
    #   @return [Types::ImportTaskSummaryServers]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportTaskSummary AWS API Documentation
    #
    class ImportTaskSummary < Struct.new(
      :waves,
      :applications,
      :servers)
      SENSITIVE = []
      include Aws::Structure
    end

    # Import task summary applications.
    #
    # @!attribute [rw] created_count
    #   Import task summary applications created count.
    #   @return [Integer]
    #
    # @!attribute [rw] modified_count
    #   Import task summary applications modified count.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportTaskSummaryApplications AWS API Documentation
    #
    class ImportTaskSummaryApplications < Struct.new(
      :created_count,
      :modified_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Import task summary servers.
    #
    # @!attribute [rw] created_count
    #   Import task summary servers created count.
    #   @return [Integer]
    #
    # @!attribute [rw] modified_count
    #   Import task summary servers modified count.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportTaskSummaryServers AWS API Documentation
    #
    class ImportTaskSummaryServers < Struct.new(
      :created_count,
      :modified_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Import task summary waves.
    #
    # @!attribute [rw] created_count
    #   Import task summary waves created count.
    #   @return [Integer]
    #
    # @!attribute [rw] modified_count
    #   Import task summary waves modified count.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ImportTaskSummaryWaves AWS API Documentation
    #
    class ImportTaskSummaryWaves < Struct.new(
      :created_count,
      :modified_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/InitializeServiceRequest AWS API Documentation
    #
    class InitializeServiceRequest < Aws::EmptyStructure; end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/InitializeServiceResponse AWS API Documentation
    #
    class InitializeServiceResponse < Aws::EmptyStructure; end

    # The content of a network migration insight.
    #
    # @!attribute [rw] code
    #   A stable identifier for the kind of insight.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The human-readable insight message.
    #   @return [String]
    #
    # @!attribute [rw] topic
    #   The topic that the insight relates to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/InsightMessage AWS API Documentation
    #
    class InsightMessage < Struct.new(
      :code,
      :message,
      :topic)
      SENSITIVE = []
      include Aws::Structure
    end

    # The server encountered an unexpected condition that prevented it from
    # fulfilling the request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The server encountered an unexpected condition that prevented it
    #   from fulfilling the request. The request will be retried again after
    #   x seconds.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Job.
    #
    # @!attribute [rw] job_id
    #   Job ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   the ARN of the specific Job.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Job type.
    #   @return [String]
    #
    # @!attribute [rw] initiated_by
    #   Job initiated by field.
    #   @return [String]
    #
    # @!attribute [rw] creation_date_time
    #   Job creation time.
    #   @return [String]
    #
    # @!attribute [rw] end_date_time
    #   Job end time.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Job status.
    #   @return [String]
    #
    # @!attribute [rw] participating_servers
    #   Servers participating in a specific Job.
    #   @return [Array<Types::ParticipatingServer>]
    #
    # @!attribute [rw] tags
    #   Tags associated with specific Job.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/Job AWS API Documentation
    #
    class Job < Struct.new(
      :job_id,
      :arn,
      :type,
      :initiated_by,
      :creation_date_time,
      :end_date_time,
      :status,
      :participating_servers,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Job log.
    #
    # @!attribute [rw] log_date_time
    #   Job log event date and time.
    #   @return [String]
    #
    # @!attribute [rw] event
    #   Job log event.
    #   @return [String]
    #
    # @!attribute [rw] event_data
    #   Job event data
    #   @return [Types::JobLogEventData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/JobLog AWS API Documentation
    #
    class JobLog < Struct.new(
      :log_date_time,
      :event,
      :event_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Job log data
    #
    # @!attribute [rw] source_server_id
    #   Job Event Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] conversion_server_id
    #   Job Event conversion Server ID.
    #   @return [String]
    #
    # @!attribute [rw] target_instance_id
    #   Job Event Target instance ID.
    #   @return [String]
    #
    # @!attribute [rw] raw_error
    #   Job error.
    #   @return [String]
    #
    # @!attribute [rw] attempt_count
    #   Retries for this operation.
    #   @return [Integer]
    #
    # @!attribute [rw] max_attempts_count
    #   The maximum number of retries that will be attempted if this
    #   operation failed.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/JobLogEventData AWS API Documentation
    #
    class JobLogEventData < Struct.new(
      :source_server_id,
      :conversion_server_id,
      :target_instance_id,
      :raw_error,
      :attempt_count,
      :max_attempts_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Launch Status of the Job Post Launch Actions.
    #
    # @!attribute [rw] ssm_document
    #   AWS Systems Manager's Document of the Job Post Launch Actions.
    #   @return [Types::SsmDocument]
    #
    # @!attribute [rw] ssm_document_type
    #   AWS Systems Manager Document type.
    #   @return [String]
    #
    # @!attribute [rw] execution_id
    #   AWS Systems Manager Document's execution ID of the Job Post Launch
    #   Actions.
    #   @return [String]
    #
    # @!attribute [rw] execution_status
    #   AWS Systems Manager Document's execution status.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   AWS Systems Manager Document's failure reason.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/JobPostLaunchActionsLaunchStatus AWS API Documentation
    #
    class JobPostLaunchActionsLaunchStatus < Struct.new(
      :ssm_document,
      :ssm_document_type,
      :execution_id,
      :execution_status,
      :failure_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Last known check performed on a launched instance.
    #
    # @!attribute [rw] type
    #   Last known check type.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Last known check name.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Last known check status.
    #   @return [String]
    #
    # @!attribute [rw] error
    #   Last known check error.
    #   @return [String]
    #
    # @!attribute [rw] checked_at
    #   Last known check timestamp.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LastKnownCheck AWS API Documentation
    #
    class LastKnownCheck < Struct.new(
      :type,
      :name,
      :status,
      :error,
      :checked_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Launch configuration Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Launch configuration name.
    #   @return [String]
    #
    # @!attribute [rw] ec2_launch_template_id
    #   Launch configuration EC2 Launch template ID.
    #   @return [String]
    #
    # @!attribute [rw] launch_disposition
    #   Launch disposition for launch configuration.
    #   @return [String]
    #
    # @!attribute [rw] target_instance_type_right_sizing_method
    #   Launch configuration Target instance type right sizing method.
    #   @return [String]
    #
    # @!attribute [rw] copy_private_ip
    #   Copy Private IP during Launch Configuration.
    #   @return [Boolean]
    #
    # @!attribute [rw] copy_tags
    #   Copy Tags during Launch Configuration.
    #   @return [Boolean]
    #
    # @!attribute [rw] licensing
    #   Launch configuration OS licensing.
    #   @return [Types::Licensing]
    #
    # @!attribute [rw] boot_mode
    #   Launch configuration boot mode.
    #   @return [String]
    #
    # @!attribute [rw] post_launch_actions
    #   Post Launch Actions to be executed on the Test or Cutover instance.
    #   @return [Types::PostLaunchActions]
    #
    # @!attribute [rw] enable_map_auto_tagging
    #   Enable map auto tagging.
    #   @return [Boolean]
    #
    # @!attribute [rw] map_auto_tagging_mpe_id
    #   Map auto tagging MPE ID.
    #   @return [String]
    #
    # @!attribute [rw] map_auto_tagging_key
    #   Map auto tagging key.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LaunchConfiguration AWS API Documentation
    #
    class LaunchConfiguration < Struct.new(
      :source_server_id,
      :name,
      :ec2_launch_template_id,
      :launch_disposition,
      :target_instance_type_right_sizing_method,
      :copy_private_ip,
      :copy_tags,
      :licensing,
      :boot_mode,
      :post_launch_actions,
      :enable_map_auto_tagging,
      :map_auto_tagging_mpe_id,
      :map_auto_tagging_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] launch_configuration_template_id
    #   ID of the Launch Configuration Template.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   ARN of the Launch Configuration Template.
    #   @return [String]
    #
    # @!attribute [rw] post_launch_actions
    #   Post Launch Actions of the Launch Configuration Template.
    #   @return [Types::PostLaunchActions]
    #
    # @!attribute [rw] enable_map_auto_tagging
    #   Enable map auto tagging.
    #   @return [Boolean]
    #
    # @!attribute [rw] map_auto_tagging_mpe_id
    #   Launch configuration template map auto tagging MPE ID.
    #   @return [String]
    #
    # @!attribute [rw] map_auto_tagging_key
    #   Launch configuration template map auto tagging key.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags of the Launch Configuration Template.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] ec2_launch_template_id
    #   EC2 launch template ID.
    #   @return [String]
    #
    # @!attribute [rw] launch_disposition
    #   Launch disposition.
    #   @return [String]
    #
    # @!attribute [rw] target_instance_type_right_sizing_method
    #   Target instance type right-sizing method.
    #   @return [String]
    #
    # @!attribute [rw] copy_private_ip
    #   Copy private Ip.
    #   @return [Boolean]
    #
    # @!attribute [rw] associate_public_ip_address
    #   Associate public Ip address.
    #   @return [Boolean]
    #
    # @!attribute [rw] copy_tags
    #   Copy tags.
    #   @return [Boolean]
    #
    # @!attribute [rw] licensing
    #   Configure Licensing.
    #   @return [Types::Licensing]
    #
    # @!attribute [rw] boot_mode
    #   Launch configuration template boot mode.
    #   @return [String]
    #
    # @!attribute [rw] small_volume_max_size
    #   Small volume maximum size.
    #   @return [Integer]
    #
    # @!attribute [rw] small_volume_conf
    #   Small volume config.
    #   @return [Types::LaunchTemplateDiskConf]
    #
    # @!attribute [rw] large_volume_conf
    #   Large volume config.
    #   @return [Types::LaunchTemplateDiskConf]
    #
    # @!attribute [rw] enable_parameters_encryption
    #   Enable parameters encryption.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters_encryption_key
    #   Parameters encryption key.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LaunchConfigurationTemplate AWS API Documentation
    #
    class LaunchConfigurationTemplate < Struct.new(
      :launch_configuration_template_id,
      :arn,
      :post_launch_actions,
      :enable_map_auto_tagging,
      :map_auto_tagging_mpe_id,
      :map_auto_tagging_key,
      :tags,
      :ec2_launch_template_id,
      :launch_disposition,
      :target_instance_type_right_sizing_method,
      :copy_private_ip,
      :associate_public_ip_address,
      :copy_tags,
      :licensing,
      :boot_mode,
      :small_volume_max_size,
      :small_volume_conf,
      :large_volume_conf,
      :enable_parameters_encryption,
      :parameters_encryption_key)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Launch template disk configuration.
    #
    # @!attribute [rw] volume_type
    #   Launch template disk volume type configuration.
    #   @return [String]
    #
    # @!attribute [rw] iops
    #   Launch template disk iops configuration.
    #   @return [Integer]
    #
    # @!attribute [rw] throughput
    #   Launch template disk throughput configuration.
    #   @return [Integer]
    #
    # @!attribute [rw] volume_initialization_rate
    #   Launch template disk volume initialization rate configuration.
    #   @return [Integer]
    #
    # @!attribute [rw] delete_on_termination
    #   Launch template disk delete on termination configuration.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LaunchTemplateDiskConf AWS API Documentation
    #
    class LaunchTemplateDiskConf < Struct.new(
      :volume_type,
      :iops,
      :throughput,
      :volume_initialization_rate,
      :delete_on_termination)
      SENSITIVE = []
      include Aws::Structure
    end

    # Launched instance.
    #
    # @!attribute [rw] ec2_instance_id
    #   Launched instance EC2 ID.
    #   @return [String]
    #
    # @!attribute [rw] job_id
    #   Launched instance Job ID.
    #   @return [String]
    #
    # @!attribute [rw] first_boot
    #   Launched instance first boot.
    #   @return [String]
    #
    # @!attribute [rw] last_known_checks
    #   Launched instance last known checks.
    #   @return [Array<Types::LastKnownCheck>]
    #
    # @!attribute [rw] last_known_fsx_checks_status
    #   Launched instance last known FSx checks status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LaunchedInstance AWS API Documentation
    #
    class LaunchedInstance < Struct.new(
      :ec2_instance_id,
      :job_id,
      :first_boot,
      :last_known_checks,
      :last_known_fsx_checks_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configure Licensing.
    #
    # @!attribute [rw] os_byol
    #   Configure BYOL OS licensing.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/Licensing AWS API Documentation
    #
    class Licensing < Struct.new(
      :os_byol)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle.
    #
    # @!attribute [rw] added_to_service_date_time
    #   Lifecycle added to service date and time.
    #   @return [String]
    #
    # @!attribute [rw] first_byte_date_time
    #   Lifecycle replication initiation date and time.
    #   @return [String]
    #
    # @!attribute [rw] elapsed_replication_duration
    #   Lifecycle elapsed time and duration.
    #   @return [String]
    #
    # @!attribute [rw] last_seen_by_service_date_time
    #   Lifecycle last seen date and time.
    #   @return [String]
    #
    # @!attribute [rw] last_test
    #   Lifecycle last Test.
    #   @return [Types::LifeCycleLastTest]
    #
    # @!attribute [rw] last_cutover
    #   Lifecycle last Cutover.
    #   @return [Types::LifeCycleLastCutover]
    #
    # @!attribute [rw] state
    #   Lifecycle state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycle AWS API Documentation
    #
    class LifeCycle < Struct.new(
      :added_to_service_date_time,
      :first_byte_date_time,
      :elapsed_replication_duration,
      :last_seen_by_service_date_time,
      :last_test,
      :last_cutover,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle last Cutover .
    #
    # @!attribute [rw] initiated
    #   Lifecycle last Cutover initiated.
    #   @return [Types::LifeCycleLastCutoverInitiated]
    #
    # @!attribute [rw] reverted
    #   Lifecycle last Cutover reverted.
    #   @return [Types::LifeCycleLastCutoverReverted]
    #
    # @!attribute [rw] finalized
    #   Lifecycle Cutover finalized date and time.
    #   @return [Types::LifeCycleLastCutoverFinalized]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastCutover AWS API Documentation
    #
    class LifeCycleLastCutover < Struct.new(
      :initiated,
      :reverted,
      :finalized)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle Cutover finalized
    #
    # @!attribute [rw] api_call_date_time
    #   Lifecycle Cutover finalized date and time.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastCutoverFinalized AWS API Documentation
    #
    class LifeCycleLastCutoverFinalized < Struct.new(
      :api_call_date_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle last Cutover initiated.
    #
    # @!attribute [rw] api_call_date_time
    #   @return [String]
    #
    # @!attribute [rw] job_id
    #   Lifecycle last Cutover initiated by Job ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastCutoverInitiated AWS API Documentation
    #
    class LifeCycleLastCutoverInitiated < Struct.new(
      :api_call_date_time,
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle last Cutover reverted.
    #
    # @!attribute [rw] api_call_date_time
    #   Lifecycle last Cutover reverted API call date time.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastCutoverReverted AWS API Documentation
    #
    class LifeCycleLastCutoverReverted < Struct.new(
      :api_call_date_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle last Test.
    #
    # @!attribute [rw] initiated
    #   Lifecycle last Test initiated.
    #   @return [Types::LifeCycleLastTestInitiated]
    #
    # @!attribute [rw] reverted
    #   Lifecycle last Test reverted.
    #   @return [Types::LifeCycleLastTestReverted]
    #
    # @!attribute [rw] finalized
    #   Lifecycle last Test finalized.
    #   @return [Types::LifeCycleLastTestFinalized]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastTest AWS API Documentation
    #
    class LifeCycleLastTest < Struct.new(
      :initiated,
      :reverted,
      :finalized)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle last Test finalized.
    #
    # @!attribute [rw] api_call_date_time
    #   Lifecycle Test finalized API call date and time.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastTestFinalized AWS API Documentation
    #
    class LifeCycleLastTestFinalized < Struct.new(
      :api_call_date_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle last Test initiated.
    #
    # @!attribute [rw] api_call_date_time
    #   Lifecycle last Test initiated API call date and time.
    #   @return [String]
    #
    # @!attribute [rw] job_id
    #   Lifecycle last Test initiated Job ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastTestInitiated AWS API Documentation
    #
    class LifeCycleLastTestInitiated < Struct.new(
      :api_call_date_time,
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lifecycle last Test reverted.
    #
    # @!attribute [rw] api_call_date_time
    #   Lifecycle last Test reverted API call date and time.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/LifeCycleLastTestReverted AWS API Documentation
    #
    class LifeCycleLastTestReverted < Struct.new(
      :api_call_date_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Applications list filters.
    #   @return [Types::ListApplicationsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   Maximum results to return when listing applications.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Request next token.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Applications list Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListApplicationsRequest AWS API Documentation
    #
    class ListApplicationsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Applications list filters.
    #
    # @!attribute [rw] application_i_ds
    #   Filter applications list by application ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] is_archived
    #   Filter applications list by archival status.
    #   @return [Boolean]
    #
    # @!attribute [rw] wave_i_ds
    #   Filter applications list by wave ID.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListApplicationsRequestFilters AWS API Documentation
    #
    class ListApplicationsRequestFilters < Struct.new(
      :application_i_ds,
      :is_archived,
      :wave_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   Applications list.
    #   @return [Array<Types::Application>]
    #
    # @!attribute [rw] next_token
    #   Response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListApplicationsResponse AWS API Documentation
    #
    class ListApplicationsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   List Connectors Request filters.
    #   @return [Types::ListConnectorsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   List Connectors Request max results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   List Connectors Request next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListConnectorsRequest AWS API Documentation
    #
    class ListConnectorsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List Connectors Request Filters.
    #
    # @!attribute [rw] connector_i_ds
    #   List Connectors Request Filters connector IDs.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListConnectorsRequestFilters AWS API Documentation
    #
    class ListConnectorsRequestFilters < Struct.new(
      :connector_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   List connectors response items.
    #   @return [Array<Types::Connector>]
    #
    # @!attribute [rw] next_token
    #   List connectors response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListConnectorsResponse AWS API Documentation
    #
    class ListConnectorsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List export errors request.
    #
    # @!attribute [rw] export_id
    #   List export errors request export id.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   List export errors request max results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   List export errors request next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListExportErrorsRequest AWS API Documentation
    #
    class ListExportErrorsRequest < Struct.new(
      :export_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List export errors response.
    #
    # @!attribute [rw] items
    #   List export errors response items.
    #   @return [Array<Types::ExportTaskError>]
    #
    # @!attribute [rw] next_token
    #   List export errors response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListExportErrorsResponse AWS API Documentation
    #
    class ListExportErrorsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List export request.
    #
    # @!attribute [rw] filters
    #   List exports request filters.
    #   @return [Types::ListExportsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   List export request max results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   List export request next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListExportsRequest AWS API Documentation
    #
    class ListExportsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List exports request filters.
    #
    # @!attribute [rw] export_i_ds
    #   List exports request filters export ids.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListExportsRequestFilters AWS API Documentation
    #
    class ListExportsRequestFilters < Struct.new(
      :export_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # List export response.
    #
    # @!attribute [rw] items
    #   List export response items.
    #   @return [Array<Types::ExportTask>]
    #
    # @!attribute [rw] next_token
    #   List export response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListExportsResponse AWS API Documentation
    #
    class ListExportsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List import errors request.
    #
    # @!attribute [rw] import_id
    #   List import errors request import id.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   List import errors request max results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   List import errors request next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportErrorsRequest AWS API Documentation
    #
    class ListImportErrorsRequest < Struct.new(
      :import_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List imports errors response.
    #
    # @!attribute [rw] items
    #   List imports errors response items.
    #   @return [Array<Types::ImportTaskError>]
    #
    # @!attribute [rw] next_token
    #   List imports errors response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportErrorsResponse AWS API Documentation
    #
    class ListImportErrorsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing import file enrichment jobs.
    #
    # @!attribute [rw] job_i_ds
    #   A list of job IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportFileEnrichmentsFilters AWS API Documentation
    #
    class ListImportFileEnrichmentsFilters < Struct.new(
      :job_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Filters to apply when listing import file enrichment jobs.
    #   @return [Types::ListImportFileEnrichmentsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportFileEnrichmentsRequest AWS API Documentation
    #
    class ListImportFileEnrichmentsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of import file enrichment jobs.
    #   @return [Array<Types::ImportFileEnrichment>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportFileEnrichmentsResponse AWS API Documentation
    #
    class ListImportFileEnrichmentsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List imports request.
    #
    # @!attribute [rw] filters
    #   List imports request filters.
    #   @return [Types::ListImportsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   List imports request max results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   List imports request next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportsRequest AWS API Documentation
    #
    class ListImportsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List imports request filters.
    #
    # @!attribute [rw] import_i_ds
    #   List imports request filters import IDs.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportsRequestFilters AWS API Documentation
    #
    class ListImportsRequestFilters < Struct.new(
      :import_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # List import response.
    #
    # @!attribute [rw] items
    #   List import response items.
    #   @return [Array<Types::ImportTask>]
    #
    # @!attribute [rw] next_token
    #   List import response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListImportsResponse AWS API Documentation
    #
    class ListImportsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List managed accounts request.
    #
    # @!attribute [rw] max_results
    #   List managed accounts request max results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   List managed accounts request next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListManagedAccountsRequest AWS API Documentation
    #
    class ListManagedAccountsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # List managed accounts response.
    #
    # @!attribute [rw] items
    #   List managed accounts response items.
    #   @return [Array<Types::ManagedAccount>]
    #
    # @!attribute [rw] next_token
    #   List managed accounts response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListManagedAccountsResponse AWS API Documentation
    #
    class ListManagedAccountsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing network migration analysis jobs.
    #
    # @!attribute [rw] job_i_ds
    #   A list of job IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalysesFilters AWS API Documentation
    #
    class ListNetworkMigrationAnalysesFilters < Struct.new(
      :job_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution to list
    #   analyses for.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing analysis jobs.
    #   @return [Types::ListNetworkMigrationAnalysesFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalysesRequest AWS API Documentation
    #
    class ListNetworkMigrationAnalysesRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration analysis job details.
    #   @return [Array<Types::NetworkMigrationAnalysisJobDetails>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalysesResponse AWS API Documentation
    #
    class ListNetworkMigrationAnalysesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing network migration analysis results.
    #
    # @!attribute [rw] vpc_i_ds
    #   A list of VPC IDs to filter results by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalysisResultsFilters AWS API Documentation
    #
    class ListNetworkMigrationAnalysisResultsFilters < Struct.new(
      :vpc_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing analysis results, such as VPC IDs.
    #   @return [Types::ListNetworkMigrationAnalysisResultsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalysisResultsRequest AWS API Documentation
    #
    class ListNetworkMigrationAnalysisResultsRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration analysis results.
    #   @return [Array<Types::NetworkMigrationAnalysisResult>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationAnalysisResultsResponse AWS API Documentation
    #
    class ListNetworkMigrationAnalysisResultsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing code generation segments.
    #
    # @!attribute [rw] segment_i_ds
    #   A list of segment IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerationSegmentsFilters AWS API Documentation
    #
    class ListNetworkMigrationCodeGenerationSegmentsFilters < Struct.new(
      :segment_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing code generation segments.
    #   @return [Types::ListNetworkMigrationCodeGenerationSegmentsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerationSegmentsRequest AWS API Documentation
    #
    class ListNetworkMigrationCodeGenerationSegmentsRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration code generation segments.
    #   @return [Array<Types::NetworkMigrationCodeGenerationSegment>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerationSegmentsResponse AWS API Documentation
    #
    class ListNetworkMigrationCodeGenerationSegmentsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing code generation jobs.
    #
    # @!attribute [rw] job_i_ds
    #   A list of job IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerationsFilters AWS API Documentation
    #
    class ListNetworkMigrationCodeGenerationsFilters < Struct.new(
      :job_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing code generation jobs.
    #   @return [Types::ListNetworkMigrationCodeGenerationsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerationsRequest AWS API Documentation
    #
    class ListNetworkMigrationCodeGenerationsRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration code generation job details.
    #   @return [Array<Types::NetworkMigrationCodeGenerationJobDetails>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationCodeGenerationsResponse AWS API Documentation
    #
    class ListNetworkMigrationCodeGenerationsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Filters to apply when listing network migration definitions.
    #   @return [Types::ListNetworkMigrationDefinitionsRequestFilters]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDefinitionsRequest AWS API Documentation
    #
    class ListNetworkMigrationDefinitionsRequest < Struct.new(
      :filters,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing network migration definitions.
    #
    # @!attribute [rw] network_migration_definition_i_ds
    #   A list of definition IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDefinitionsRequestFilters AWS API Documentation
    #
    class ListNetworkMigrationDefinitionsRequestFilters < Struct.new(
      :network_migration_definition_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration definition summaries.
    #   @return [Array<Types::NetworkMigrationDefinitionSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDefinitionsResponse AWS API Documentation
    #
    class ListNetworkMigrationDefinitionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDeployedStacksRequest AWS API Documentation
    #
    class ListNetworkMigrationDeployedStacksRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of deployed stack details including status and resources.
    #   @return [Array<Types::NetworkMigrationDeployedStackDetails>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDeployedStacksResponse AWS API Documentation
    #
    class ListNetworkMigrationDeployedStacksResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing deployer jobs.
    #
    # @!attribute [rw] job_i_ds
    #   A list of job IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDeployerJobFilters AWS API Documentation
    #
    class ListNetworkMigrationDeployerJobFilters < Struct.new(
      :job_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of deployer job details.
    #   @return [Array<Types::NetworkMigrationDeployerJobDetails>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDeployerJobResponse AWS API Documentation
    #
    class ListNetworkMigrationDeployerJobResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing deployment jobs.
    #   @return [Types::ListNetworkMigrationDeployerJobFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationDeploymentsRequest AWS API Documentation
    #
    class ListNetworkMigrationDeploymentsRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing network migration executions.
    #
    # @!attribute [rw] network_migration_execution_i_ds
    #   A list of execution IDs to filter by.
    #   @return [Array<String>]
    #
    # @!attribute [rw] network_migration_execution_statuses
    #   A list of execution statuses to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationExecutionRequestFilters AWS API Documentation
    #
    class ListNetworkMigrationExecutionRequestFilters < Struct.new(
      :network_migration_execution_i_ds,
      :network_migration_execution_statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition to list
    #   executions for.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing executions, such as status or
    #   execution ID.
    #   @return [Types::ListNetworkMigrationExecutionRequestFilters]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationExecutionsRequest AWS API Documentation
    #
    class ListNetworkMigrationExecutionsRequest < Struct.new(
      :network_migration_definition_id,
      :filters,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration execution details.
    #   @return [Array<Types::NetworkMigrationExecution>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationExecutionsResponse AWS API Documentation
    #
    class ListNetworkMigrationExecutionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing network migration insights.
    #
    # @!attribute [rw] insight_types
    #   The insight types to include in the results.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationInsightsFilters AWS API Documentation
    #
    class ListNetworkMigrationInsightsFilters < Struct.new(
      :insight_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution to narrow
    #   the results to.
    #   @return [String]
    #
    # @!attribute [rw] producer_id
    #   The identifier of the job or API request to narrow the results to.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The unique identifier of the segment to narrow the results to.
    #   @return [String]
    #
    # @!attribute [rw] construct_id
    #   The unique identifier of the construct to narrow the results to.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing insights.
    #   @return [Types::ListNetworkMigrationInsightsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationInsightsRequest AWS API Documentation
    #
    class ListNetworkMigrationInsightsRequest < Struct.new(
      :network_migration_definition_id,
      :network_migration_execution_id,
      :producer_id,
      :segment_id,
      :construct_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration insights.
    #   @return [Array<Types::NetworkMigrationInsight>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationInsightsResponse AWS API Documentation
    #
    class ListNetworkMigrationInsightsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing mapper segment constructs.
    #
    # @!attribute [rw] construct_i_ds
    #   A list of construct IDs to filter by.
    #   @return [Array<String>]
    #
    # @!attribute [rw] construct_types
    #   A list of construct types to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegmentConstructsFilters AWS API Documentation
    #
    class ListNetworkMigrationMapperSegmentConstructsFilters < Struct.new(
      :construct_i_ds,
      :construct_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The unique identifier of the segment to list constructs for.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing constructs, such as construct type or
    #   ID.
    #   @return [Types::ListNetworkMigrationMapperSegmentConstructsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] include_enriched_properties
    #   Whether to return construct properties using their native value
    #   types.
    #   @return [Boolean]
    #
    # @!attribute [rw] include_configuration
    #   Whether to return construct-type-specific behavioral configuration.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegmentConstructsRequest AWS API Documentation
    #
    class ListNetworkMigrationMapperSegmentConstructsRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :segment_id,
      :filters,
      :max_results,
      :next_token,
      :include_enriched_properties,
      :include_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of mapper segment constructs.
    #   @return [Array<Types::NetworkMigrationMapperSegmentConstruct>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegmentConstructsResponse AWS API Documentation
    #
    class ListNetworkMigrationMapperSegmentConstructsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing mapper segments.
    #
    # @!attribute [rw] segment_i_ds
    #   A list of segment IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegmentsFilters AWS API Documentation
    #
    class ListNetworkMigrationMapperSegmentsFilters < Struct.new(
      :segment_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing segments.
    #   @return [Types::ListNetworkMigrationMapperSegmentsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegmentsRequest AWS API Documentation
    #
    class ListNetworkMigrationMapperSegmentsRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of mapper segments.
    #   @return [Array<Types::NetworkMigrationMapperSegment>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMapperSegmentsResponse AWS API Documentation
    #
    class ListNetworkMigrationMapperSegmentsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing mapping update jobs.
    #
    # @!attribute [rw] job_i_ds
    #   A list of job IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappingUpdatesFilters AWS API Documentation
    #
    class ListNetworkMigrationMappingUpdatesFilters < Struct.new(
      :job_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing mapping update jobs.
    #   @return [Types::ListNetworkMigrationMappingUpdatesFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappingUpdatesRequest AWS API Documentation
    #
    class ListNetworkMigrationMappingUpdatesRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of mapping update job details.
    #   @return [Array<Types::NetworkMigrationMappingUpdateJobDetails>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappingUpdatesResponse AWS API Documentation
    #
    class ListNetworkMigrationMappingUpdatesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing network migration mapping jobs.
    #
    # @!attribute [rw] job_i_ds
    #   A list of job IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappingsFilters AWS API Documentation
    #
    class ListNetworkMigrationMappingsFilters < Struct.new(
      :job_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing mapping jobs.
    #   @return [Types::ListNetworkMigrationMappingsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappingsRequest AWS API Documentation
    #
    class ListNetworkMigrationMappingsRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of network migration mapping job details.
    #   @return [Array<Types::NetworkMigrationMappingJobDetails>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListNetworkMigrationMappingsResponse AWS API Documentation
    #
    class ListNetworkMigrationMappingsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   The unique identifier of the source server to list invocation
    #   results for.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionInvocationResultsRequest AWS API Documentation
    #
    class ListRemoteSourceActionInvocationResultsRequest < Struct.new(
      :source_server_id,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of source action invocation results.
    #   @return [Array<Types::RemoteSourceActionInvocationResult>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionInvocationResultsResponse AWS API Documentation
    #
    class ListRemoteSourceActionInvocationResultsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] remote_source_action_job_id
    #   The unique identifier of the job to list invocations for.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing invocations, such as source server or
    #   status.
    #   @return [Types::ListRemoteSourceActionInvocationsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionInvocationsRequest AWS API Documentation
    #
    class ListRemoteSourceActionInvocationsRequest < Struct.new(
      :remote_source_action_job_id,
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing source action invocations.
    #
    # @!attribute [rw] source_server_arns
    #   A list of source server ARNs to filter by.
    #   @return [Array<String>]
    #
    # @!attribute [rw] remote_source_action_arns
    #   A list of source action ARNs to filter by.
    #   @return [Array<String>]
    #
    # @!attribute [rw] statuses
    #   A list of invocation statuses to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionInvocationsRequestFilters AWS API Documentation
    #
    class ListRemoteSourceActionInvocationsRequestFilters < Struct.new(
      :source_server_arns,
      :remote_source_action_arns,
      :statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of source action invocations.
    #   @return [Array<Types::RemoteSourceActionInvocation>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionInvocationsResponse AWS API Documentation
    #
    class ListRemoteSourceActionInvocationsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Filters to apply when listing source action jobs.
    #   @return [Types::ListRemoteSourceActionJobsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionJobsRequest AWS API Documentation
    #
    class ListRemoteSourceActionJobsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing source action jobs.
    #
    # @!attribute [rw] remote_source_action_job_i_ds
    #   A list of job IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionJobsRequestFilters AWS API Documentation
    #
    class ListRemoteSourceActionJobsRequestFilters < Struct.new(
      :remote_source_action_job_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of source action jobs.
    #   @return [Array<Types::RemoteSourceActionJob>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionJobsResponse AWS API Documentation
    #
    class ListRemoteSourceActionJobsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Filters to apply when listing source actions.
    #   @return [Types::ListRemoteSourceActionsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionsRequest AWS API Documentation
    #
    class ListRemoteSourceActionsRequest < Struct.new(
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for listing source actions.
    #
    # @!attribute [rw] remote_source_action_i_ds
    #   A list of source action IDs to filter by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionsRequestFilters AWS API Documentation
    #
    class ListRemoteSourceActionsRequestFilters < Struct.new(
      :remote_source_action_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A list of source actions.
    #   @return [Array<Types::RemoteSourceAction>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListRemoteSourceActionsResponse AWS API Documentation
    #
    class ListRemoteSourceActionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Source server ID.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing source server post migration custom
    #   actions.
    #   @return [Types::SourceServerActionsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   Maximum amount of items to return when listing source server post
    #   migration custom actions.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Next token to use when listing source server post migration custom
    #   actions.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID to return when listing source server post migration
    #   custom actions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListSourceServerActionsRequest AWS API Documentation
    #
    class ListSourceServerActionsRequest < Struct.new(
      :source_server_id,
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   List of source server post migration custom actions.
    #   @return [Array<Types::SourceServerActionDocument>]
    #
    # @!attribute [rw] next_token
    #   Next token returned when listing source server post migration custom
    #   actions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListSourceServerActionsResponse AWS API Documentation
    #
    class ListSourceServerActionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   List tags for resource request by ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   List tags for resource response.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] launch_configuration_template_id
    #   Launch configuration template ID.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Filters to apply when listing template post migration custom
    #   actions.
    #   @return [Types::TemplateActionsRequestFilters]
    #
    # @!attribute [rw] max_results
    #   Maximum amount of items to return when listing template post
    #   migration custom actions.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Next token to use when listing template post migration custom
    #   actions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListTemplateActionsRequest AWS API Documentation
    #
    class ListTemplateActionsRequest < Struct.new(
      :launch_configuration_template_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   List of template post migration custom actions.
    #   @return [Array<Types::TemplateActionDocument>]
    #
    # @!attribute [rw] next_token
    #   Next token returned when listing template post migration custom
    #   actions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListTemplateActionsResponse AWS API Documentation
    #
    class ListTemplateActionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Waves list filters.
    #   @return [Types::ListWavesRequestFilters]
    #
    # @!attribute [rw] max_results
    #   Maximum results to return when listing waves.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Request next token.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListWavesRequest AWS API Documentation
    #
    class ListWavesRequest < Struct.new(
      :filters,
      :max_results,
      :next_token,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Waves list filters.
    #
    # @!attribute [rw] wave_i_ds
    #   Filter waves list by wave ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] is_archived
    #   Filter waves list by archival status.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListWavesRequestFilters AWS API Documentation
    #
    class ListWavesRequestFilters < Struct.new(
      :wave_i_ds,
      :is_archived)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   Waves list.
    #   @return [Array<Types::Wave>]
    #
    # @!attribute [rw] next_token
    #   Response next token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ListWavesResponse AWS API Documentation
    #
    class ListWavesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Managed account.
    #
    # @!attribute [rw] account_id
    #   Managed account, account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ManagedAccount AWS API Documentation
    #
    class ManagedAccount < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Mark as archived by Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Mark as archived by Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/MarkAsArchivedRequest AWS API Documentation
    #
    class MarkAsArchivedRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A construct reference specifying the source segment and construct to
    # merge.
    #
    # @!attribute [rw] segment_id
    #   The segment ID of the construct to merge.
    #   @return [String]
    #
    # @!attribute [rw] construct_id
    #   The construct ID to merge.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/MergeConstruct AWS API Documentation
    #
    class MergeConstruct < Struct.new(
      :segment_id,
      :construct_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An operation that merges constructs from different segments into the
    # target construct.
    #
    # @!attribute [rw] merge_constructs
    #   The list of constructs to merge into the target.
    #   @return [Array<Types::MergeConstruct>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/MergeOperation AWS API Documentation
    #
    class MergeOperation < Struct.new(
      :merge_constructs)
      SENSITIVE = []
      include Aws::Structure
    end

    # Network interface.
    #
    # @!attribute [rw] mac_address
    #   Network interface Mac address.
    #   @return [String]
    #
    # @!attribute [rw] ips
    #   Network interface IPs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] is_primary
    #   Network interface primary IP.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkInterface AWS API Documentation
    #
    class NetworkInterface < Struct.new(
      :mac_address,
      :ips,
      :is_primary)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a network migration analysis job.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the analysis job.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the job was created.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the job completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the analysis job.
    #   @return [String]
    #
    # @!attribute [rw] status_details
    #   Detailed status information about the job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationAnalysisJobDetails AWS API Documentation
    #
    class NetworkMigrationAnalysisJobDetails < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :created_at,
      :ended_at,
      :status,
      :status_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a network migration analysis operation.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the analysis job that generated this
    #   result.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] analyzer_type
    #   The type of analyzer that generated this result.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source resource that was analyzed.
    #   @return [Types::NetworkMigrationAnalysisResultSource]
    #
    # @!attribute [rw] target
    #   The target resource in the analysis.
    #   @return [Types::NetworkMigrationAnalysisResultTarget]
    #
    # @!attribute [rw] status
    #   The status of the analysis result.
    #   @return [String]
    #
    # @!attribute [rw] analysis_result
    #   The detailed analysis findings and recommendations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationAnalysisResult AWS API Documentation
    #
    class NetworkMigrationAnalysisResult < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :analyzer_type,
      :source,
      :target,
      :status,
      :analysis_result)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source resource information for an analysis result.
    #
    # @!attribute [rw] vpc_id
    #   The VPC ID of the source resource.
    #   @return [String]
    #
    # @!attribute [rw] subnet_id
    #   The subnet ID of the source resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationAnalysisResultSource AWS API Documentation
    #
    class NetworkMigrationAnalysisResultSource < Struct.new(
      :vpc_id,
      :subnet_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The target resource information for an analysis result.
    #
    # @!attribute [rw] vpc_id
    #   The VPC ID of the target resource.
    #   @return [String]
    #
    # @!attribute [rw] subnet_id
    #   The subnet ID of the target resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationAnalysisResultTarget AWS API Documentation
    #
    class NetworkMigrationAnalysisResultTarget < Struct.new(
      :vpc_id,
      :subnet_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An artifact generated during code generation, such as a CloudFormation
    # template or Terraform file.
    #
    # @!attribute [rw] artifact_id
    #   The unique identifier of the artifact.
    #   @return [String]
    #
    # @!attribute [rw] artifact_type
    #   The type of the generated artifact.
    #   @return [String]
    #
    # @!attribute [rw] artifact_sub_type
    #   The sub-type of the artifact for further classification.
    #   @return [String]
    #
    # @!attribute [rw] logical_id
    #   The logical identifier for the artifact.
    #   @return [String]
    #
    # @!attribute [rw] output_s3_configuration
    #   The S3 location where the artifact is stored.
    #   @return [Types::S3Configuration]
    #
    # @!attribute [rw] checksum
    #   The checksum of the artifact for integrity verification.
    #   @return [Types::Checksum]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the artifact was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationCodeGenerationArtifact AWS API Documentation
    #
    class NetworkMigrationCodeGenerationArtifact < Struct.new(
      :artifact_id,
      :artifact_type,
      :artifact_sub_type,
      :logical_id,
      :output_s3_configuration,
      :checksum,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a network migration code generation job.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the code generation job.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the job was created.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the job completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the code generation job.
    #   @return [String]
    #
    # @!attribute [rw] status_details
    #   Detailed status information about the job.
    #   @return [String]
    #
    # @!attribute [rw] code_generation_output_format_status_details_map
    #   A map of output format types to their status details.
    #   @return [Hash<String,Types::CodeGenerationOutputFormatStatusDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationCodeGenerationJobDetails AWS API Documentation
    #
    class NetworkMigrationCodeGenerationJobDetails < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :created_at,
      :ended_at,
      :status,
      :status_details,
      :code_generation_output_format_status_details_map)
      SENSITIVE = []
      include Aws::Structure
    end

    # A segment of generated code representing a logical grouping of
    # infrastructure resources.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the code generation job.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The unique identifier of the segment.
    #   @return [String]
    #
    # @!attribute [rw] segment_type
    #   The type of the segment.
    #   @return [String]
    #
    # @!attribute [rw] logical_id
    #   The logical identifier for the segment.
    #   @return [String]
    #
    # @!attribute [rw] mapper_segment_id
    #   The ID of the mapper segment that this code generation segment was
    #   created from.
    #   @return [String]
    #
    # @!attribute [rw] artifacts
    #   A list of artifacts generated for this segment.
    #   @return [Array<Types::NetworkMigrationCodeGenerationArtifact>]
    #
    # @!attribute [rw] referenced_segments
    #   A list of other segments that this segment depends on or references.
    #   @return [Array<String>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the segment was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationCodeGenerationSegment AWS API Documentation
    #
    class NetworkMigrationCodeGenerationSegment < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :segment_id,
      :segment_type,
      :logical_id,
      :mapper_segment_id,
      :artifacts,
      :referenced_segments,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] source_configurations
    #   A list of source configurations for the network migration.
    #   @return [Array<Types::SourceConfiguration>]
    #
    # @!attribute [rw] definition_type
    #   Specifies the type of the definition. `MIGRATION` migrates an
    #   existing network. `NEW_NETWORK` designs a new network.
    #   @return [String]
    #
    # @!attribute [rw] target_s3_configuration
    #   The S3 configuration for storing the target network artifacts.
    #   @return [Types::TargetS3Configuration]
    #
    # @!attribute [rw] target_network
    #   The target network configuration including topology and CIDR ranges.
    #   @return [Types::TargetNetwork]
    #
    # @!attribute [rw] target_deployment
    #   The target deployment configuration for the migrated network.
    #   @return [String]
    #
    # @!attribute [rw] vpc_provisioning_strategy
    #   Indicates whether the migration creates new target VPCs or uses
    #   existing ones. `CREATE_NEW` provisions new target VPCs;
    #   `USE_EXISTING` migrates into existing VPCs in the target account.
    #   @return [String]
    #
    # @!attribute [rw] cidr_mappings
    #   A list of CIDR mappings that map original source CIDR ranges to
    #   updated target CIDR ranges. CIDR mappings apply only when
    #   `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    #   @return [Array<Types::CidrMapping>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the network migration definition was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the network migration definition was last
    #   updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   Tags assigned to the network migration definition.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] scope_tags
    #   Scope tags for the network migration definition.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationDefinition AWS API Documentation
    #
    class NetworkMigrationDefinition < Struct.new(
      :arn,
      :network_migration_definition_id,
      :name,
      :description,
      :source_configurations,
      :definition_type,
      :target_s3_configuration,
      :target_network,
      :target_deployment,
      :vpc_provisioning_strategy,
      :cidr_mappings,
      :created_at,
      :updated_at,
      :tags,
      :scope_tags)
      SENSITIVE = [:tags, :scope_tags]
      include Aws::Structure
    end

    # A summary of a network migration definition.
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] source_environment
    #   The source environment configuration.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags assigned to the network migration definition.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] scope_tags
    #   Scope tags for the network migration definition.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] definition_type
    #   The type of the network migration definition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationDefinitionSummary AWS API Documentation
    #
    class NetworkMigrationDefinitionSummary < Struct.new(
      :network_migration_definition_id,
      :name,
      :source_environment,
      :arn,
      :tags,
      :scope_tags,
      :definition_type)
      SENSITIVE = [:tags, :scope_tags]
      include Aws::Structure
    end

    # Details about a CloudFormation stack that has been deployed as part of
    # the network migration.
    #
    # @!attribute [rw] status
    #   The current status of the deployed stack.
    #   @return [String]
    #
    # @!attribute [rw] stack_physical_id
    #   The physical ID of the CloudFormation stack.
    #   @return [String]
    #
    # @!attribute [rw] stack_logical_id
    #   The logical ID of the stack.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The ID of the segment that this stack was deployed for.
    #   @return [String]
    #
    # @!attribute [rw] target_account
    #   The target AWS account where the stack was deployed.
    #   @return [String]
    #
    # @!attribute [rw] failed_resources
    #   A list of resources that failed to deploy.
    #   @return [Array<Types::NetworkMigrationFailedResourceDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationDeployedStackDetails AWS API Documentation
    #
    class NetworkMigrationDeployedStackDetails < Struct.new(
      :status,
      :stack_physical_id,
      :stack_logical_id,
      :segment_id,
      :target_account,
      :failed_resources)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a network migration deployer job.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the deployer job.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the job was created.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the job completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the deployer job.
    #   @return [String]
    #
    # @!attribute [rw] status_details
    #   Detailed status information about the job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationDeployerJobDetails AWS API Documentation
    #
    class NetworkMigrationDeployerJobDetails < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :created_at,
      :ended_at,
      :status,
      :status_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a network migration execution instance.
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition used by
    #   this execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the execution.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the execution.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The current stage of the execution in the migration workflow.
    #   @return [String]
    #
    # @!attribute [rw] activity
    #   The current activity being performed in the execution.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the execution was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the execution was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   Tags assigned to the execution.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationExecution AWS API Documentation
    #
    class NetworkMigrationExecution < Struct.new(
      :network_migration_definition_id,
      :network_migration_execution_id,
      :status,
      :stage,
      :activity,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Details about a resource that failed to deploy.
    #
    # @!attribute [rw] logical_id
    #   The logical ID of the failed resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the failed resource.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason why the resource failed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationFailedResourceDetails AWS API Documentation
    #
    class NetworkMigrationFailedResourceDetails < Struct.new(
      :logical_id,
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # An insight produced during a network migration, such as a warning,
    # decision, question, or other context beyond the migrated output.
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition the
    #   insight belongs to.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution the insight
    #   belongs to.
    #   @return [String]
    #
    # @!attribute [rw] producer_id
    #   The identifier of the job or API request that produced the insight.
    #   @return [String]
    #
    # @!attribute [rw] producer_type
    #   Whether the insight was produced by a job or by an API request.
    #   @return [String]
    #
    # @!attribute [rw] producer_name
    #   The job type or API name that produced the insight.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The unique identifier of the segment the insight relates to; absent
    #   for run-level insights.
    #   @return [String]
    #
    # @!attribute [rw] construct_id
    #   The unique identifier of the construct the insight relates to;
    #   absent for run-level and segment-level insights.
    #   @return [String]
    #
    # @!attribute [rw] insight_id
    #   The unique identifier of the insight.
    #   @return [String]
    #
    # @!attribute [rw] insight_level
    #   The level that the insight applies to: the run, a segment, or a
    #   construct.
    #   @return [String]
    #
    # @!attribute [rw] insight_type
    #   The type of the insight.
    #   @return [String]
    #
    # @!attribute [rw] insight_message
    #   The content of the insight.
    #   @return [Types::InsightMessage]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the insight was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationInsight AWS API Documentation
    #
    class NetworkMigrationInsight < Struct.new(
      :network_migration_definition_id,
      :network_migration_execution_id,
      :producer_id,
      :producer_type,
      :producer_name,
      :segment_id,
      :construct_id,
      :insight_id,
      :insight_level,
      :insight_type,
      :insight_message,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The unique identifier of the job that created this segment.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The unique identifier of the segment.
    #   @return [String]
    #
    # @!attribute [rw] segment_type
    #   The category of the network migration segment. A segment groups the
    #   network constructs (such as VPCs, subnets, and security groups) that
    #   are migrated together. Valid values: `WORKLOAD`, `APPLIANCE`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the segment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the segment.
    #   @return [String]
    #
    # @!attribute [rw] logical_id
    #   The logical identifier for the segment in the infrastructure code.
    #   @return [String]
    #
    # @!attribute [rw] checksum
    #   The checksum of the segment data for integrity verification.
    #   @return [Types::Checksum]
    #
    # @!attribute [rw] output_s3_configuration
    #   The S3 location where segment artifacts are stored.
    #   @return [Types::S3Configuration]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the segment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the segment was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] scope_tags
    #   Scope tags for the segment.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] target_account
    #   The target AWS account where this segment will be deployed.
    #   @return [String]
    #
    # @!attribute [rw] referenced_segments
    #   A list of other segments that this segment depends on or references.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationMapperSegment AWS API Documentation
    #
    class NetworkMigrationMapperSegment < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :segment_id,
      :segment_type,
      :name,
      :description,
      :logical_id,
      :checksum,
      :output_s3_configuration,
      :created_at,
      :updated_at,
      :scope_tags,
      :target_account,
      :referenced_segments)
      SENSITIVE = [:scope_tags]
      include Aws::Structure
    end

    # Represents a construct within a mapper segment. A construct is an
    # individual infrastructure component such as a VPC, subnet, security
    # group, route table, or other network resource that is part of the
    # network migration.
    #
    # @!attribute [rw] construct_id
    #   The unique identifier of the construct.
    #   @return [String]
    #
    # @!attribute [rw] construct_type
    #   The type of the construct, such as VPC, subnet, security group, or
    #   route table.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the construct.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the construct.
    #   @return [String]
    #
    # @!attribute [rw] logical_id
    #   The logical identifier for the construct in the infrastructure code.
    #   @return [String]
    #
    # @!attribute [rw] excluded
    #   Whether this construct is excluded from the migration.
    #   @return [Boolean]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the construct was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the construct was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] properties
    #   The properties and configuration of the construct.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] enriched_properties
    #   The construct properties using their native value types. Returned by
    #   Get, and by List when includeEnrichedProperties is true.
    #   @return [Hash<String,Hash,Array,String,Numeric,Boolean>]
    #
    # @!attribute [rw] configuration
    #   The construct-type-specific behavioral configuration. Returned by
    #   Get, and by List when includeConfiguration is true.
    #   @return [Types::OperationConfigurationUnion]
    #
    # @!attribute [rw] resource_configuration
    #   Details of the AWS resource that the construct represents.
    #   @return [Types::ResourceConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationMapperSegmentConstruct AWS API Documentation
    #
    class NetworkMigrationMapperSegmentConstruct < Struct.new(
      :construct_id,
      :construct_type,
      :name,
      :description,
      :logical_id,
      :excluded,
      :created_at,
      :updated_at,
      :properties,
      :enriched_properties,
      :configuration,
      :resource_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a network migration mapping job.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the mapping job.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the job was created.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the job completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the mapping job.
    #   @return [String]
    #
    # @!attribute [rw] status_details
    #   Detailed status information about the job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationMappingJobDetails AWS API Documentation
    #
    class NetworkMigrationMappingJobDetails < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :created_at,
      :ended_at,
      :status,
      :status_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a network migration mapping update job.
    #
    # @!attribute [rw] job_id
    #   The unique identifier of the mapping update job.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the job was created.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the job completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the mapping update job.
    #   @return [String]
    #
    # @!attribute [rw] status_details
    #   Detailed status information about the job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/NetworkMigrationMappingUpdateJobDetails AWS API Documentation
    #
    class NetworkMigrationMappingUpdateJobDetails < Struct.new(
      :job_id,
      :network_migration_execution_id,
      :network_migration_definition_id,
      :created_at,
      :ended_at,
      :status,
      :status_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Operating System.
    #
    # @!attribute [rw] full_string
    #   OS full string.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/OS AWS API Documentation
    #
    class OS < Struct.new(
      :full_string)
      SENSITIVE = []
      include Aws::Structure
    end

    # Construct-type-specific behavioral configuration. The variant provided
    # must match the construct type.
    #
    # @note OperationConfigurationUnion is a union - when making an API calls you must set exactly one of the members.
    #
    # @note OperationConfigurationUnion is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of OperationConfigurationUnion corresponding to the set member.
    #
    # @!attribute [rw] security_group
    #   Behavioral configuration for a security group construct.
    #   @return [Types::SecurityGroupConfiguration]
    #
    # @!attribute [rw] security_group_rule
    #   Behavioral configuration for a security group rule construct.
    #   @return [Types::SecurityGroupRuleConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/OperationConfigurationUnion AWS API Documentation
    #
    class OperationConfigurationUnion < Struct.new(
      :security_group,
      :security_group_rule,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class SecurityGroup < OperationConfigurationUnion; end
      class SecurityGroupRule < OperationConfigurationUnion; end
      class Unknown < OperationConfigurationUnion; end
    end

    # A union type representing the operation to perform on a construct
    # during a mapping update.
    #
    # @note OperationUnion is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] merge
    #   A merge operation to combine constructs from different segments.
    #   @return [Types::MergeOperation]
    #
    # @!attribute [rw] split
    #   A split operation to divide a construct into multiple constructs
    #   with specified CIDR blocks.
    #   @return [Types::SplitOperation]
    #
    # @!attribute [rw] delete
    #   A delete operation to remove a construct from the mapping.
    #   @return [Types::DeleteOperation]
    #
    # @!attribute [rw] update
    #   An update operation to modify construct properties.
    #   @return [Types::UpdateOperation]
    #
    # @!attribute [rw] update_v2
    #   An update operation that modifies a construct using native property
    #   value types and behavioral configuration, with partial updates and
    #   property removal.
    #   @return [Types::UpdateOperationV2]
    #
    # @!attribute [rw] create
    #   A create operation that adds a new construct to the segment,
    #   identified by the constructLogicalID on the parent construct entry.
    #   @return [Types::CreateOperation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/OperationUnion AWS API Documentation
    #
    class OperationUnion < Struct.new(
      :merge,
      :split,
      :delete,
      :update,
      :update_v2,
      :create,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Merge < OperationUnion; end
      class Split < OperationUnion; end
      class Delete < OperationUnion; end
      class Update < OperationUnion; end
      class UpdateV2 < OperationUnion; end
      class Create < OperationUnion; end
      class Unknown < OperationUnion; end
    end

    # Server participating in Job.
    #
    # @!attribute [rw] source_server_id
    #   Participating server Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] launch_status
    #   Participating server launch status.
    #   @return [String]
    #
    # @!attribute [rw] launched_ec2_instance_id
    #   Participating server's launched ec2 instance ID.
    #   @return [String]
    #
    # @!attribute [rw] post_launch_actions_status
    #   Participating server's Post Launch Actions Status.
    #   @return [Types::PostLaunchActionsStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ParticipatingServer AWS API Documentation
    #
    class ParticipatingServer < Struct.new(
      :source_server_id,
      :launch_status,
      :launched_ec2_instance_id,
      :post_launch_actions_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Pause Replication Request source server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Pause Replication Request account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PauseReplicationRequest AWS API Documentation
    #
    class PauseReplicationRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Post Launch Actions to be executed on the Test or Cutover instance.
    #
    # @!attribute [rw] deployment
    #   Deployment type in which AWS Systems Manager Documents will be
    #   executed.
    #   @return [String]
    #
    # @!attribute [rw] s3_log_bucket
    #   AWS Systems Manager Command's logs S3 log bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_output_key_prefix
    #   AWS Systems Manager Command's logs S3 output key prefix.
    #   @return [String]
    #
    # @!attribute [rw] cloud_watch_log_group_name
    #   AWS Systems Manager Command's CloudWatch log group name.
    #   @return [String]
    #
    # @!attribute [rw] ssm_documents
    #   AWS Systems Manager Documents.
    #   @return [Array<Types::SsmDocument>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PostLaunchActions AWS API Documentation
    #
    class PostLaunchActions < Struct.new(
      :deployment,
      :s3_log_bucket,
      :s3_output_key_prefix,
      :cloud_watch_log_group_name,
      :ssm_documents)
      SENSITIVE = []
      include Aws::Structure
    end

    # Status of the Post Launch Actions running on the Test or Cutover
    # instance.
    #
    # @!attribute [rw] ssm_agent_discovery_datetime
    #   Time where the AWS Systems Manager was detected as running on the
    #   Test or Cutover instance.
    #   @return [String]
    #
    # @!attribute [rw] post_launch_actions_launch_status_list
    #   List of Post Launch Action status.
    #   @return [Array<Types::JobPostLaunchActionsLaunchStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PostLaunchActionsStatus AWS API Documentation
    #
    class PostLaunchActionsStatus < Struct.new(
      :ssm_agent_discovery_datetime,
      :post_launch_actions_launch_status_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Source server ID.
    #   @return [String]
    #
    # @!attribute [rw] action_name
    #   Source server post migration custom action name.
    #   @return [String]
    #
    # @!attribute [rw] document_identifier
    #   Source server post migration custom action document identifier.
    #   @return [String]
    #
    # @!attribute [rw] order
    #   Source server post migration custom action order.
    #   @return [Integer]
    #
    # @!attribute [rw] action_id
    #   Source server post migration custom action ID.
    #   @return [String]
    #
    # @!attribute [rw] document_version
    #   Source server post migration custom action document version.
    #   @return [String]
    #
    # @!attribute [rw] active
    #   Source server post migration custom action active status.
    #   @return [Boolean]
    #
    # @!attribute [rw] timeout_seconds
    #   Source server post migration custom action timeout in seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] must_succeed_for_cutover
    #   Source server post migration custom action must succeed for cutover.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters
    #   Source server post migration custom action parameters.
    #   @return [Hash<String,Array<Types::SsmParameterStoreParameter>>]
    #
    # @!attribute [rw] external_parameters
    #   Source server post migration custom action external parameters.
    #   @return [Hash<String,Types::SsmExternalParameter>]
    #
    # @!attribute [rw] description
    #   Source server post migration custom action description.
    #   @return [String]
    #
    # @!attribute [rw] category
    #   Source server post migration custom action category.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Source server post migration custom account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PutSourceServerActionRequest AWS API Documentation
    #
    class PutSourceServerActionRequest < Struct.new(
      :source_server_id,
      :action_name,
      :document_identifier,
      :order,
      :action_id,
      :document_version,
      :active,
      :timeout_seconds,
      :must_succeed_for_cutover,
      :parameters,
      :external_parameters,
      :description,
      :category,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] launch_configuration_template_id
    #   Launch configuration template ID.
    #   @return [String]
    #
    # @!attribute [rw] action_name
    #   Template post migration custom action name.
    #   @return [String]
    #
    # @!attribute [rw] document_identifier
    #   Template post migration custom action document identifier.
    #   @return [String]
    #
    # @!attribute [rw] order
    #   Template post migration custom action order.
    #   @return [Integer]
    #
    # @!attribute [rw] action_id
    #   Template post migration custom action ID.
    #   @return [String]
    #
    # @!attribute [rw] document_version
    #   Template post migration custom action document version.
    #   @return [String]
    #
    # @!attribute [rw] active
    #   Template post migration custom action active status.
    #   @return [Boolean]
    #
    # @!attribute [rw] timeout_seconds
    #   Template post migration custom action timeout in seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] must_succeed_for_cutover
    #   Template post migration custom action must succeed for cutover.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters
    #   Template post migration custom action parameters.
    #   @return [Hash<String,Array<Types::SsmParameterStoreParameter>>]
    #
    # @!attribute [rw] operating_system
    #   Operating system eligible for this template post migration custom
    #   action.
    #   @return [String]
    #
    # @!attribute [rw] external_parameters
    #   Template post migration custom action external parameters.
    #   @return [Hash<String,Types::SsmExternalParameter>]
    #
    # @!attribute [rw] description
    #   Template post migration custom action description.
    #   @return [String]
    #
    # @!attribute [rw] category
    #   Template post migration custom action category.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/PutTemplateActionRequest AWS API Documentation
    #
    class PutTemplateActionRequest < Struct.new(
      :launch_configuration_template_id,
      :action_name,
      :document_identifier,
      :order,
      :action_id,
      :document_version,
      :active,
      :timeout_seconds,
      :must_succeed_for_cutover,
      :parameters,
      :operating_system,
      :external_parameters,
      :description,
      :category)
      SENSITIVE = []
      include Aws::Structure
    end

    # A source action, which references a script in AWS Systems Manager
    # Parameter Store that Application Migration Service runs on source
    # servers through a connector.
    #
    # @!attribute [rw] remote_source_action_id
    #   The unique identifier of the source action.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the source action.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the source action.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the source action.
    #   @return [String]
    #
    # @!attribute [rw] ssm_parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #   @return [String]
    #
    # @!attribute [rw] timeout_seconds
    #   The maximum time, in seconds, that the script can run on each source
    #   server.
    #   @return [Integer]
    #
    # @!attribute [rw] operating_system
    #   The operating system of the source servers that the script runs on.
    #   Absent when the script runs on both Linux and Windows.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags assigned to the source action.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoteSourceAction AWS API Documentation
    #
    class RemoteSourceAction < Struct.new(
      :remote_source_action_id,
      :arn,
      :name,
      :description,
      :ssm_parameter_name,
      :timeout_seconds,
      :operating_system,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # The run of a source action on one source server as part of a job.
    #
    # @!attribute [rw] source_server_arn
    #   The ARN of the source server.
    #   @return [String]
    #
    # @!attribute [rw] remote_source_action_arn
    #   The ARN of the source action.
    #   @return [String]
    #
    # @!attribute [rw] ssm_command_invocation_id
    #   The ID of the AWS Systems Manager command that runs the source
    #   action on the connector.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the invocation.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the command started running.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the command finished.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoteSourceActionInvocation AWS API Documentation
    #
    class RemoteSourceActionInvocation < Struct.new(
      :source_server_arn,
      :remote_source_action_arn,
      :ssm_command_invocation_id,
      :status,
      :started_at,
      :ended_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The latest invocation result of a source action on a source server.
    #
    # @!attribute [rw] remote_source_action_id
    #   The unique identifier of the source action.
    #   @return [String]
    #
    # @!attribute [rw] connector_owner_account_id
    #   The ID of the account that owns the connector that ran the source
    #   action.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the latest invocation.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the command started running.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the command finished.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoteSourceActionInvocationResult AWS API Documentation
    #
    class RemoteSourceActionInvocationResult < Struct.new(
      :remote_source_action_id,
      :connector_owner_account_id,
      :status,
      :started_at,
      :ended_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A job that runs a source action on source servers through a connector.
    #
    # @!attribute [rw] remote_source_action_job_id
    #   The unique identifier of the job.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the job.
    #   @return [String]
    #
    # @!attribute [rw] source_server_arns
    #   The ARNs of the source servers that the job runs on.
    #   @return [Array<String>]
    #
    # @!attribute [rw] remote_source_action_arns
    #   The ARNs of the source actions that the job runs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] connector_arn
    #   The ARN of the connector that runs the job.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the job started running.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the job completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason
    #   The reason the job failed.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags assigned to the job.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoteSourceActionJob AWS API Documentation
    #
    class RemoteSourceActionJob < Struct.new(
      :remote_source_action_job_id,
      :arn,
      :status,
      :source_server_arns,
      :remote_source_action_arns,
      :connector_arn,
      :started_at,
      :ended_at,
      :status_reason,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Source server ID of the post migration custom action to remove.
    #   @return [String]
    #
    # @!attribute [rw] action_id
    #   Source server post migration custom action ID to remove.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Source server post migration account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoveSourceServerActionRequest AWS API Documentation
    #
    class RemoveSourceServerActionRequest < Struct.new(
      :source_server_id,
      :action_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoveSourceServerActionResponse AWS API Documentation
    #
    class RemoveSourceServerActionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] launch_configuration_template_id
    #   Launch configuration template ID of the post migration custom action
    #   to remove.
    #   @return [String]
    #
    # @!attribute [rw] action_id
    #   Template post migration custom action ID to remove.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoveTemplateActionRequest AWS API Documentation
    #
    class RemoveTemplateActionRequest < Struct.new(
      :launch_configuration_template_id,
      :action_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RemoveTemplateActionResponse AWS API Documentation
    #
    class RemoveTemplateActionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] source_server_id
    #   Replication Configuration Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Replication Configuration name.
    #   @return [String]
    #
    # @!attribute [rw] staging_area_subnet_id
    #   Replication Configuration Staging Area subnet ID.
    #   @return [String]
    #
    # @!attribute [rw] associate_default_security_group
    #   Replication Configuration associate default Application Migration
    #   Service Security Group.
    #   @return [Boolean]
    #
    # @!attribute [rw] replication_servers_security_groups_i_ds
    #   Replication Configuration Replication Server Security Group IDs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] replication_server_instance_type
    #   Replication Configuration Replication Server instance type.
    #   @return [String]
    #
    # @!attribute [rw] use_dedicated_replication_server
    #   Replication Configuration use Dedicated Replication Server.
    #   @return [Boolean]
    #
    # @!attribute [rw] default_large_staging_disk_type
    #   Replication Configuration use default large Staging Disks.
    #   @return [String]
    #
    # @!attribute [rw] replicated_disks
    #   Replication Configuration replicated disks.
    #   @return [Array<Types::ReplicationConfigurationReplicatedDisk>]
    #
    # @!attribute [rw] ebs_encryption
    #   Replication Configuration EBS encryption.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption_key_arn
    #   Replication Configuration EBS encryption key ARN.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth_throttling
    #   Replication Configuration set bandwidth throttling.
    #   @return [Integer]
    #
    # @!attribute [rw] data_plane_routing
    #   Replication Configuration data plane routing.
    #   @return [String]
    #
    # @!attribute [rw] create_public_ip
    #   Replication Configuration create Public IP.
    #   @return [Boolean]
    #
    # @!attribute [rw] staging_area_tags
    #   Replication Configuration Staging Area tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] use_fips_endpoint
    #   Replication Configuration use Fips Endpoint.
    #   @return [Boolean]
    #
    # @!attribute [rw] internet_protocol
    #   Replication Configuration internet protocol.
    #   @return [String]
    #
    # @!attribute [rw] store_snapshot_on_local_zone
    #   Replication Configuration store snapshot on local zone.
    #   @return [Boolean]
    #
    # @!attribute [rw] outpost_snapshot_location
    #   Indicates the location of replication snapshots when the staging
    #   area subnet is on an AWS Outpost. `OUTPOST` keeps replication
    #   snapshots on the Outpost, and `REGION` stores them in the AWS
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] storage_configuration
    #   Replication Configuration storage configuration.
    #   @return [Types::StorageConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ReplicationConfiguration AWS API Documentation
    #
    class ReplicationConfiguration < Struct.new(
      :source_server_id,
      :name,
      :staging_area_subnet_id,
      :associate_default_security_group,
      :replication_servers_security_groups_i_ds,
      :replication_server_instance_type,
      :use_dedicated_replication_server,
      :default_large_staging_disk_type,
      :replicated_disks,
      :ebs_encryption,
      :ebs_encryption_key_arn,
      :bandwidth_throttling,
      :data_plane_routing,
      :create_public_ip,
      :staging_area_tags,
      :use_fips_endpoint,
      :internet_protocol,
      :store_snapshot_on_local_zone,
      :outpost_snapshot_location,
      :storage_configuration)
      SENSITIVE = [:staging_area_tags]
      include Aws::Structure
    end

    # Replication Configuration replicated disk.
    #
    # @!attribute [rw] device_name
    #   Replication Configuration replicated disk device name.
    #   @return [String]
    #
    # @!attribute [rw] is_boot_disk
    #   Replication Configuration replicated disk boot disk.
    #   @return [Boolean]
    #
    # @!attribute [rw] staging_disk_type
    #   Replication Configuration replicated disk staging disk type.
    #   @return [String]
    #
    # @!attribute [rw] iops
    #   Replication Configuration replicated disk IOPs.
    #   @return [Integer]
    #
    # @!attribute [rw] throughput
    #   Replication Configuration replicated disk throughput.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ReplicationConfigurationReplicatedDisk AWS API Documentation
    #
    class ReplicationConfigurationReplicatedDisk < Struct.new(
      :device_name,
      :is_boot_disk,
      :staging_disk_type,
      :iops,
      :throughput)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] replication_configuration_template_id
    #   Replication Configuration template ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Replication Configuration template ARN.
    #   @return [String]
    #
    # @!attribute [rw] staging_area_subnet_id
    #   Replication Configuration template Staging Area subnet ID.
    #   @return [String]
    #
    # @!attribute [rw] associate_default_security_group
    #   Replication Configuration template associate default Application
    #   Migration Service Security group.
    #   @return [Boolean]
    #
    # @!attribute [rw] replication_servers_security_groups_i_ds
    #   Replication Configuration template server Security Groups IDs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] replication_server_instance_type
    #   Replication Configuration template server instance type.
    #   @return [String]
    #
    # @!attribute [rw] use_dedicated_replication_server
    #   Replication Configuration template use Dedicated Replication Server.
    #   @return [Boolean]
    #
    # @!attribute [rw] default_large_staging_disk_type
    #   Replication Configuration template use default large Staging Disk
    #   type.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption
    #   Replication Configuration template EBS encryption.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption_key_arn
    #   Replication Configuration template EBS encryption key ARN.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth_throttling
    #   Replication Configuration template bandwidth throttling.
    #   @return [Integer]
    #
    # @!attribute [rw] data_plane_routing
    #   Replication Configuration template data plane routing.
    #   @return [String]
    #
    # @!attribute [rw] create_public_ip
    #   Replication Configuration template create Public IP.
    #   @return [Boolean]
    #
    # @!attribute [rw] staging_area_tags
    #   Replication Configuration template Staging Area Tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] use_fips_endpoint
    #   Replication Configuration template use Fips Endpoint.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   Replication Configuration template Tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] internet_protocol
    #   Replication Configuration template internet protocol.
    #   @return [String]
    #
    # @!attribute [rw] store_snapshot_on_local_zone
    #   Replication Configuration template store snapshot on local zone.
    #   @return [Boolean]
    #
    # @!attribute [rw] outpost_snapshot_location
    #   Indicates the location of replication snapshots in the Replication
    #   Configuration template when the staging area subnet is on an AWS
    #   Outpost. `OUTPOST` keeps replication snapshots on the Outpost, and
    #   `REGION` stores them in the AWS Region.
    #   @return [String]
    #
    # @!attribute [rw] storage_configuration
    #   Replication Configuration template storage configuration.
    #   @return [Types::StorageConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ReplicationConfigurationTemplate AWS API Documentation
    #
    class ReplicationConfigurationTemplate < Struct.new(
      :replication_configuration_template_id,
      :arn,
      :staging_area_subnet_id,
      :associate_default_security_group,
      :replication_servers_security_groups_i_ds,
      :replication_server_instance_type,
      :use_dedicated_replication_server,
      :default_large_staging_disk_type,
      :ebs_encryption,
      :ebs_encryption_key_arn,
      :bandwidth_throttling,
      :data_plane_routing,
      :create_public_ip,
      :staging_area_tags,
      :use_fips_endpoint,
      :tags,
      :internet_protocol,
      :store_snapshot_on_local_zone,
      :outpost_snapshot_location,
      :storage_configuration)
      SENSITIVE = [:staging_area_tags, :tags]
      include Aws::Structure
    end

    # Details of the AWS resource that a mapper segment construct
    # represents.
    #
    # @!attribute [rw] subnet
    #   Details of the subnet, if the construct is a subnet.
    #   @return [Types::SubnetConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ResourceConfiguration AWS API Documentation
    #
    class ResourceConfiguration < Struct.new(
      :subnet)
      SENSITIVE = []
      include Aws::Structure
    end

    # Resource not found exception.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Resource ID not found error.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Resource type not found error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :code,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Resume Replication Request source server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Resume Replication Request account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ResumeReplicationRequest AWS API Documentation
    #
    class ResumeReplicationRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Retry data replication for Source Server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Retry data replication for Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/RetryDataReplicationRequest AWS API Documentation
    #
    class RetryDataReplicationRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # S3 bucket source.
    #
    # @!attribute [rw] s3_bucket
    #   S3 bucket source s3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   S3 bucket source s3 key.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   S3 bucket source s3 bucket owner.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/S3BucketSource AWS API Documentation
    #
    class S3BucketSource < Struct.new(
      :s3_bucket,
      :s3_key,
      :s3_bucket_owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for an S3 location.
    #
    # @!attribute [rw] s3_bucket
    #   The name of the S3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   The AWS account ID of the S3 bucket owner.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   The S3 key (path) for the object.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/S3Configuration AWS API Documentation
    #
    class S3Configuration < Struct.new(
      :s3_bucket,
      :s3_bucket_owner,
      :s3_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The associations that bind a security group to source machines before
    # they are provisioned.
    #
    # @!attribute [rw] cidrs
    #   The CIDR ranges associated with the security group. A provided list
    #   replaces the stored list; an empty list clears it, and omitting the
    #   field leaves it unchanged.
    #   @return [Array<String>]
    #
    # @!attribute [rw] vm_uui_ds
    #   The UUIDs of the source machines associated with the security group.
    #   @return [Array<String>]
    #
    # @!attribute [rw] user_provided_i_ds
    #   The user-provided identifiers of the source machines associated with
    #   the security group.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SecurityGroupAssociations AWS API Documentation
    #
    class SecurityGroupAssociations < Struct.new(
      :cidrs,
      :vm_uui_ds,
      :user_provided_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Behavioral configuration for a security group construct.
    #
    # @!attribute [rw] associations
    #   The CIDR ranges and machine identifiers that associate source
    #   machines with the security group. Each list provided replaces the
    #   stored list rather than merging into it.
    #   @return [Types::SecurityGroupAssociations]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SecurityGroupConfiguration AWS API Documentation
    #
    class SecurityGroupConfiguration < Struct.new(
      :associations)
      SENSITIVE = []
      include Aws::Structure
    end

    # Behavioral configuration for a security group rule construct.
    #
    # @!attribute [rw] enable_referencing
    #   Whether automatic conversion of CIDR-based sources and destinations
    #   to security group references applies to this rule.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SecurityGroupRuleConfiguration AWS API Documentation
    #
    class SecurityGroupRuleConfiguration < Struct.new(
      :enable_referencing)
      SENSITIVE = []
      include Aws::Structure
    end

    # An operation that creates a segment.
    #
    # @!attribute [rw] name
    #   The name of the new segment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the new segment.
    #   @return [String]
    #
    # @!attribute [rw] target_account
    #   The target AWS account for the new segment.
    #   @return [String]
    #
    # @!attribute [rw] scope_tags
    #   Scope tags for the new segment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SegmentCreateOperation AWS API Documentation
    #
    class SegmentCreateOperation < Struct.new(
      :name,
      :description,
      :target_account,
      :scope_tags)
      SENSITIVE = [:scope_tags]
      include Aws::Structure
    end

    # An operation that deletes a segment from the mapping.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SegmentDeleteOperation AWS API Documentation
    #
    class SegmentDeleteOperation < Aws::EmptyStructure; end

    # Specifies the operation to perform on a segment during a mapping
    # update. Specify one of a create, update, or delete operation.
    #
    # @note SegmentOperation is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] create
    #   A create operation to add a new segment.
    #   @return [Types::SegmentCreateOperation]
    #
    # @!attribute [rw] update
    #   An update operation to modify segment properties.
    #   @return [Types::SegmentUpdateOperation]
    #
    # @!attribute [rw] delete
    #   A delete operation to remove a segment from the mapping.
    #   @return [Types::SegmentDeleteOperation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SegmentOperation AWS API Documentation
    #
    class SegmentOperation < Struct.new(
      :create,
      :update,
      :delete,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Create < SegmentOperation; end
      class Update < SegmentOperation; end
      class Delete < SegmentOperation; end
      class Unknown < SegmentOperation; end
    end

    # An operation that updates the properties of a segment.
    #
    # @!attribute [rw] name
    #   The updated name for the segment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The updated description for the segment.
    #   @return [String]
    #
    # @!attribute [rw] target_account
    #   The updated target AWS account for the segment.
    #   @return [String]
    #
    # @!attribute [rw] scope_tags
    #   The updated scope tags for the segment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SegmentUpdateOperation AWS API Documentation
    #
    class SegmentUpdateOperation < Struct.new(
      :name,
      :description,
      :target_account,
      :scope_tags)
      SENSITIVE = [:scope_tags]
      include Aws::Structure
    end

    # The request could not be completed because it exceeded the service
    # quota.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Exceeded the service quota resource ID.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Exceeded the service quota resource type.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   Exceeded the service quota service code.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   Exceeded the service quota code.
    #   @return [String]
    #
    # @!attribute [rw] quota_value
    #   Exceeded the service quota value.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :code,
      :resource_id,
      :resource_type,
      :service_code,
      :quota_code,
      :quota_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for a migration source environment.
    #
    # @!attribute [rw] source_environment
    #   The source environment type.
    #   @return [String]
    #
    # @!attribute [rw] source_s3_configuration
    #   The S3 configuration for the source data.
    #   @return [Types::SourceS3Configuration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceConfiguration AWS API Documentation
    #
    class SourceConfiguration < Struct.new(
      :source_environment,
      :source_s3_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Source server properties.
    #
    # @!attribute [rw] last_updated_date_time
    #   Source server last update date and time.
    #   @return [String]
    #
    # @!attribute [rw] recommended_instance_type
    #   Source server recommended instance type.
    #   @return [String]
    #
    # @!attribute [rw] identification_hints
    #   Source server identification hints.
    #   @return [Types::IdentificationHints]
    #
    # @!attribute [rw] network_interfaces
    #   Source server network interfaces.
    #   @return [Array<Types::NetworkInterface>]
    #
    # @!attribute [rw] disks
    #   Source Server disks.
    #   @return [Array<Types::Disk>]
    #
    # @!attribute [rw] cpus
    #   Source Server CPUs.
    #   @return [Array<Types::CPU>]
    #
    # @!attribute [rw] ram_bytes
    #   Source server RAM in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] os
    #   Source server OS.
    #   @return [Types::OS]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceProperties AWS API Documentation
    #
    class SourceProperties < Struct.new(
      :last_updated_date_time,
      :recommended_instance_type,
      :identification_hints,
      :network_interfaces,
      :disks,
      :cpus,
      :ram_bytes,
      :os)
      SENSITIVE = []
      include Aws::Structure
    end

    # S3 configuration for source network data.
    #
    # @!attribute [rw] s3_bucket
    #   The name of the S3 bucket containing source data.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   The AWS account ID of the S3 bucket owner.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   The S3 key (path) for the source data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceS3Configuration AWS API Documentation
    #
    class SourceS3Configuration < Struct.new(
      :s3_bucket,
      :s3_bucket_owner,
      :s3_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Source server ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Source server ARN.
    #   @return [String]
    #
    # @!attribute [rw] is_archived
    #   Source server archived status.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   Source server Tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] launched_instance
    #   Source server launched instance.
    #   @return [Types::LaunchedInstance]
    #
    # @!attribute [rw] data_replication_info
    #   Source server data replication info.
    #   @return [Types::DataReplicationInfo]
    #
    # @!attribute [rw] life_cycle
    #   Source server lifecycle state.
    #   @return [Types::LifeCycle]
    #
    # @!attribute [rw] source_properties
    #   Source server properties.
    #   @return [Types::SourceProperties]
    #
    # @!attribute [rw] replication_type
    #   Source server replication type.
    #   @return [String]
    #
    # @!attribute [rw] vcenter_client_id
    #   Source server vCenter client id.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   Source server application ID.
    #   @return [String]
    #
    # @!attribute [rw] user_provided_id
    #   Source server user provided ID.
    #   @return [String]
    #
    # @!attribute [rw] fqdn_for_action_framework
    #   Source server fqdn for action framework.
    #   @return [String]
    #
    # @!attribute [rw] connector_action
    #   Source Server connector action.
    #   @return [Types::SourceServerConnectorAction]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceServer AWS API Documentation
    #
    class SourceServer < Struct.new(
      :source_server_id,
      :arn,
      :is_archived,
      :tags,
      :launched_instance,
      :data_replication_info,
      :life_cycle,
      :source_properties,
      :replication_type,
      :vcenter_client_id,
      :application_id,
      :user_provided_id,
      :fqdn_for_action_framework,
      :connector_action)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] action_id
    #   Source server post migration custom action ID.
    #   @return [String]
    #
    # @!attribute [rw] action_name
    #   Source server post migration custom action name.
    #   @return [String]
    #
    # @!attribute [rw] document_identifier
    #   Source server post migration custom action document identifier.
    #   @return [String]
    #
    # @!attribute [rw] order
    #   Source server post migration custom action order.
    #   @return [Integer]
    #
    # @!attribute [rw] document_version
    #   Source server post migration custom action document version.
    #   @return [String]
    #
    # @!attribute [rw] active
    #   Source server post migration custom action active status.
    #   @return [Boolean]
    #
    # @!attribute [rw] timeout_seconds
    #   Source server post migration custom action timeout in seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] must_succeed_for_cutover
    #   Source server post migration custom action must succeed for cutover.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters
    #   Source server post migration custom action parameters.
    #   @return [Hash<String,Array<Types::SsmParameterStoreParameter>>]
    #
    # @!attribute [rw] external_parameters
    #   Source server post migration custom action external parameters.
    #   @return [Hash<String,Types::SsmExternalParameter>]
    #
    # @!attribute [rw] description
    #   Source server post migration custom action description.
    #   @return [String]
    #
    # @!attribute [rw] category
    #   Source server post migration custom action category.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceServerActionDocument AWS API Documentation
    #
    class SourceServerActionDocument < Struct.new(
      :action_id,
      :action_name,
      :document_identifier,
      :order,
      :document_version,
      :active,
      :timeout_seconds,
      :must_succeed_for_cutover,
      :parameters,
      :external_parameters,
      :description,
      :category)
      SENSITIVE = []
      include Aws::Structure
    end

    # Source server post migration custom action filters.
    #
    # @!attribute [rw] action_i_ds
    #   Action IDs to filter source server post migration custom actions by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceServerActionsRequestFilters AWS API Documentation
    #
    class SourceServerActionsRequestFilters < Struct.new(
      :action_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Source Server connector action.
    #
    # @!attribute [rw] credentials_secret_arn
    #   Source Server connector action credentials secret arn.
    #   @return [String]
    #
    # @!attribute [rw] connector_arn
    #   Source Server connector action connector arn.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceServerConnectorAction AWS API Documentation
    #
    class SourceServerConnectorAction < Struct.new(
      :credentials_secret_arn,
      :connector_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the Amazon Elastic Block Store (Amazon EBS) volume
    # configuration for the disk mappings created later in the source
    # server's Amazon Elastic Compute Cloud (Amazon EC2) launch template.
    # Fields that aren't set get the service's default values.
    #
    # @!attribute [rw] volume_type
    #   EBS volume type.
    #   @return [String]
    #
    # @!attribute [rw] iops
    #   Provisioned IOPS, for io1, io2, io2a, gp3 and gp3a volumes.
    #   @return [Integer]
    #
    # @!attribute [rw] throughput
    #   Throughput in MiB/s, for gp3 and gp3a volumes only.
    #   @return [Integer]
    #
    # @!attribute [rw] volume_initialization_rate
    #   Provisioned rate for volume initialization, in MiB/s.
    #   @return [Integer]
    #
    # @!attribute [rw] delete_on_termination
    #   Specifies whether the volume is deleted when the launched instance
    #   terminates.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SourceServerVolumeConfiguration AWS API Documentation
    #
    class SourceServerVolumeConfiguration < Struct.new(
      :volume_type,
      :iops,
      :throughput,
      :volume_initialization_rate,
      :delete_on_termination)
      SENSITIVE = []
      include Aws::Structure
    end

    # A split target specifying the CIDR block for the new construct.
    #
    # @!attribute [rw] cidr_block
    #   The CIDR block for the split construct.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SplitConstruct AWS API Documentation
    #
    class SplitConstruct < Struct.new(
      :cidr_block)
      SENSITIVE = []
      include Aws::Structure
    end

    # An operation that splits a construct into multiple constructs with
    # different CIDR blocks.
    #
    # @!attribute [rw] split_constructs
    #   The list of split targets with their CIDR blocks.
    #   @return [Array<Types::SplitConstruct>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SplitOperation AWS API Documentation
    #
    class SplitOperation < Struct.new(
      :split_constructs)
      SENSITIVE = []
      include Aws::Structure
    end

    # AWS Systems Manager Document.
    #
    # @!attribute [rw] action_name
    #   User-friendly name for the AWS Systems Manager Document.
    #   @return [String]
    #
    # @!attribute [rw] ssm_document_name
    #   AWS Systems Manager Document name or full ARN.
    #   @return [String]
    #
    # @!attribute [rw] timeout_seconds
    #   AWS Systems Manager Document timeout seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] must_succeed_for_cutover
    #   If true, Cutover will not be enabled if the document has failed.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters
    #   AWS Systems Manager Document parameters.
    #   @return [Hash<String,Array<Types::SsmParameterStoreParameter>>]
    #
    # @!attribute [rw] external_parameters
    #   AWS Systems Manager Document external parameters.
    #   @return [Hash<String,Types::SsmExternalParameter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SsmDocument AWS API Documentation
    #
    class SsmDocument < Struct.new(
      :action_name,
      :ssm_document_name,
      :timeout_seconds,
      :must_succeed_for_cutover,
      :parameters,
      :external_parameters)
      SENSITIVE = []
      include Aws::Structure
    end

    # AWS Systems Manager Document external parameter.
    #
    # @note SsmExternalParameter is a union - when making an API calls you must set exactly one of the members.
    #
    # @note SsmExternalParameter is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SsmExternalParameter corresponding to the set member.
    #
    # @!attribute [rw] dynamic_path
    #   AWS Systems Manager Document external parameters dynamic path.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SsmExternalParameter AWS API Documentation
    #
    class SsmExternalParameter < Struct.new(
      :dynamic_path,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DynamicPath < SsmExternalParameter; end
      class Unknown < SsmExternalParameter; end
    end

    # AWS Systems Manager Parameter Store parameter.
    #
    # @!attribute [rw] parameter_type
    #   AWS Systems Manager Parameter Store parameter type.
    #   @return [String]
    #
    # @!attribute [rw] parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SsmParameterStoreParameter AWS API Documentation
    #
    class SsmParameterStoreParameter < Struct.new(
      :parameter_type,
      :parameter_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_i_ds
    #   Start Cutover by Source Server IDs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   Start Cutover by Tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] account_id
    #   Start Cutover by Account IDs
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartCutoverRequest AWS API Documentation
    #
    class StartCutoverRequest < Struct.new(
      :source_server_i_ds,
      :tags,
      :account_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] job
    #   Start Cutover Job response.
    #   @return [Types::Job]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartCutoverResponse AWS API Documentation
    #
    class StartCutoverResponse < Struct.new(
      :job)
      SENSITIVE = []
      include Aws::Structure
    end

    # Start export request.
    #
    # @!attribute [rw] s3_bucket
    #   Start export request s3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   Start export request s3key.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   Start export request s3 bucket owner.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Start export request tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartExportRequest AWS API Documentation
    #
    class StartExportRequest < Struct.new(
      :s3_bucket,
      :s3_key,
      :s3_bucket_owner,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Start export response.
    #
    # @!attribute [rw] export_task
    #   Start export response export task.
    #   @return [Types::ExportTask]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartExportResponse AWS API Documentation
    #
    class StartExportResponse < Struct.new(
      :export_task)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_source
    #   The S3 configuration specifying the source location of the import
    #   file to be enriched.
    #   @return [Types::EnrichmentSourceS3Configuration]
    #
    # @!attribute [rw] s3_bucket_target
    #   The S3 configuration specifying the target location where the
    #   enriched import file will be stored.
    #   @return [Types::EnrichmentTargetS3Configuration]
    #
    # @!attribute [rw] ip_assignment_strategy
    #   The IP assignment strategy to use when enriching the import file.
    #   Can be STATIC or DYNAMIC.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartImportFileEnrichmentRequest AWS API Documentation
    #
    class StartImportFileEnrichmentRequest < Struct.new(
      :client_token,
      :s3_bucket_source,
      :s3_bucket_target,
      :ip_assignment_strategy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The unique identifier of the import file enrichment job that was
    #   started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartImportFileEnrichmentResponse AWS API Documentation
    #
    class StartImportFileEnrichmentResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Start import request.
    #
    # @!attribute [rw] client_token
    #   Start import request client token.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_source
    #   Start import request s3 bucket source.
    #   @return [Types::S3BucketSource]
    #
    # @!attribute [rw] tags
    #   Start import request tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartImportRequest AWS API Documentation
    #
    class StartImportRequest < Struct.new(
      :client_token,
      :s3_bucket_source,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Start import response.
    #
    # @!attribute [rw] import_task
    #   Start import response import task.
    #   @return [Types::ImportTask]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartImportResponse AWS API Documentation
    #
    class StartImportResponse < Struct.new(
      :import_task)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution to analyze.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationAnalysisRequest AWS API Documentation
    #
    class StartNetworkMigrationAnalysisRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The unique identifier of the analysis job that was started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationAnalysisResponse AWS API Documentation
    #
    class StartNetworkMigrationAnalysisResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] code_generation_output_format_types
    #   The output format types for code generation, such as CloudFormation
    #   or Terraform.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationCodeGenerationRequest AWS API Documentation
    #
    class StartNetworkMigrationCodeGenerationRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :code_generation_output_format_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The unique identifier of the code generation job that was started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationCodeGenerationResponse AWS API Documentation
    #
    class StartNetworkMigrationCodeGenerationResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The unique identifier of the deployer job that was started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationDeployerJobResponse AWS API Documentation
    #
    class StartNetworkMigrationDeployerJobResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationDeploymentRequest AWS API Documentation
    #
    class StartNetworkMigrationDeploymentRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] security_group_mapping_strategy
    #   The security group mapping strategy to use.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMappingRequest AWS API Documentation
    #
    class StartNetworkMigrationMappingRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :security_group_mapping_strategy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The unique identifier of the mapping job that was started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMappingResponse AWS API Documentation
    #
    class StartNetworkMigrationMappingResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A construct update to apply during a mapping update operation.
    #
    # @!attribute [rw] segment_id
    #   The ID of the segment containing the construct.
    #   @return [String]
    #
    # @!attribute [rw] segment_logical_id
    #   The identifier of a segment created in the same request that this
    #   construct belongs to. Use it instead of `segmentID` for a new
    #   segment.
    #   @return [String]
    #
    # @!attribute [rw] construct_id
    #   The ID of the construct to update.
    #   @return [String]
    #
    # @!attribute [rw] construct_type
    #   The type of the construct.
    #   @return [String]
    #
    # @!attribute [rw] construct_logical_id
    #   The logical identifier for a construct created by a create
    #   operation; other operations identify the construct by constructID.
    #   Other entries in the same request can reference the new construct as
    #   \{"Ref": "&lt;constructLogicalID&gt;"}.
    #   @return [String]
    #
    # @!attribute [rw] operation
    #   The operation to perform on the construct.
    #   @return [Types::OperationUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMappingUpdateConstruct AWS API Documentation
    #
    class StartNetworkMigrationMappingUpdateConstruct < Struct.new(
      :segment_id,
      :segment_logical_id,
      :construct_id,
      :construct_type,
      :construct_logical_id,
      :operation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] constructs
    #   A list of construct updates to apply.
    #   @return [Array<Types::StartNetworkMigrationMappingUpdateConstruct>]
    #
    # @!attribute [rw] segments
    #   A list of segment updates to apply.
    #   @return [Array<Types::StartNetworkMigrationMappingUpdateSegment>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMappingUpdateRequest AWS API Documentation
    #
    class StartNetworkMigrationMappingUpdateRequest < Struct.new(
      :network_migration_execution_id,
      :network_migration_definition_id,
      :constructs,
      :segments)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The unique identifier of the mapping update job that was started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMappingUpdateResponse AWS API Documentation
    #
    class StartNetworkMigrationMappingUpdateResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A segment update to apply during a mapping update operation.
    #
    # @!attribute [rw] segment_id
    #   The ID of the segment to update.
    #   @return [String]
    #
    # @!attribute [rw] segment_logical_id
    #   An identifier that you choose for a segment created by this request.
    #   You can use it in other constructs in the same request to refer to
    #   the new segment.
    #   @return [String]
    #
    # @!attribute [rw] operation
    #   The operation to perform on the segment.
    #   @return [Types::SegmentOperation]
    #
    # @!attribute [rw] target_account
    #   The updated target AWS account for the segment.
    #   @return [String]
    #
    # @!attribute [rw] scope_tags
    #   The updated scope tags for the segment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartNetworkMigrationMappingUpdateSegment AWS API Documentation
    #
    class StartNetworkMigrationMappingUpdateSegment < Struct.new(
      :segment_id,
      :segment_logical_id,
      :operation,
      :target_account,
      :scope_tags)
      SENSITIVE = [:scope_tags]
      include Aws::Structure
    end

    # @!attribute [rw] remote_source_action_arns
    #   The ARNs of the source actions to run.
    #   @return [Array<String>]
    #
    # @!attribute [rw] connector_arn
    #   The ARN of the connector that runs the source actions.
    #   @return [String]
    #
    # @!attribute [rw] source_server_arns
    #   The ARNs of the source servers to run the source actions on.
    #   @return [Array<String>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to assign to the job.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartRemoteSourceActionJobRequest AWS API Documentation
    #
    class StartRemoteSourceActionJobRequest < Struct.new(
      :remote_source_action_arns,
      :connector_arn,
      :source_server_arns,
      :client_token,
      :tags,
      :account_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] remote_source_action_job
    #   The job that was started.
    #   @return [Types::RemoteSourceActionJob]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartRemoteSourceActionJobResponse AWS API Documentation
    #
    class StartRemoteSourceActionJobResponse < Struct.new(
      :remote_source_action_job)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   ID of source server on which to start replication.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID on which to start replication.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartReplicationRequest AWS API Documentation
    #
    class StartReplicationRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_i_ds
    #   Start Test for Source Server IDs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   Start Test by Tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] account_id
    #   Start Test for Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartTestRequest AWS API Documentation
    #
    class StartTestRequest < Struct.new(
      :source_server_i_ds,
      :tags,
      :account_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] job
    #   Start Test Job response.
    #   @return [Types::Job]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StartTestResponse AWS API Documentation
    #
    class StartTestResponse < Struct.new(
      :job)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Stop Replication Request source server ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Stop Replication Request account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StopReplicationRequest AWS API Documentation
    #
    class StopReplicationRequest < Struct.new(
      :source_server_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Storage configuration for replication.
    #
    # @!attribute [rw] storage_type
    #   Storage configuration storage type.
    #   @return [String]
    #
    # @!attribute [rw] fsx_ontap_configuration
    #   Storage configuration FSx ONTAP configuration.
    #   @return [Types::FsxOntapConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/StorageConfiguration AWS API Documentation
    #
    class StorageConfiguration < Struct.new(
      :storage_type,
      :fsx_ontap_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of a subnet construct.
    #
    # @!attribute [rw] availability_zone_id
    #   The ID of the subnet's Availability Zone.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/SubnetConfiguration AWS API Documentation
    #
    class SubnetConfiguration < Struct.new(
      :availability_zone_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   Tag resource by ARN.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tag resource by Tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Configuration for the target network topology and addressing.
    #
    # @!attribute [rw] topology
    #   The network topology type for the target environment.
    #   @return [String]
    #
    # @!attribute [rw] inbound_cidr
    #   The CIDR block for inbound traffic in the target network.
    #   @return [String]
    #
    # @!attribute [rw] outbound_cidr
    #   The CIDR block for outbound traffic in the target network.
    #   @return [String]
    #
    # @!attribute [rw] inspection_cidr
    #   The CIDR block for inspection traffic in the target network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TargetNetwork AWS API Documentation
    #
    class TargetNetwork < Struct.new(
      :topology,
      :inbound_cidr,
      :outbound_cidr,
      :inspection_cidr)
      SENSITIVE = []
      include Aws::Structure
    end

    # Updated configuration for the target network topology and addressing.
    #
    # @!attribute [rw] topology
    #   The updated network topology type.
    #   @return [String]
    #
    # @!attribute [rw] inbound_cidr
    #   The updated CIDR block for inbound traffic.
    #   @return [String]
    #
    # @!attribute [rw] outbound_cidr
    #   The updated CIDR block for outbound traffic.
    #   @return [String]
    #
    # @!attribute [rw] inspection_cidr
    #   The updated CIDR block for inspection traffic.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TargetNetworkUpdate AWS API Documentation
    #
    class TargetNetworkUpdate < Struct.new(
      :topology,
      :inbound_cidr,
      :outbound_cidr,
      :inspection_cidr)
      SENSITIVE = []
      include Aws::Structure
    end

    # S3 configuration for storing target network artifacts.
    #
    # @!attribute [rw] s3_bucket
    #   The name of the S3 bucket for target artifacts.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   The AWS account ID of the S3 bucket owner.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TargetS3Configuration AWS API Documentation
    #
    class TargetS3Configuration < Struct.new(
      :s3_bucket,
      :s3_bucket_owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # Updated S3 configuration for storing target network artifacts.
    #
    # @!attribute [rw] s3_bucket
    #   The updated name of the S3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_owner
    #   The updated AWS account ID of the S3 bucket owner.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TargetS3ConfigurationUpdate AWS API Documentation
    #
    class TargetS3ConfigurationUpdate < Struct.new(
      :s3_bucket,
      :s3_bucket_owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] action_id
    #   Template post migration custom action ID.
    #   @return [String]
    #
    # @!attribute [rw] action_name
    #   Template post migration custom action name.
    #   @return [String]
    #
    # @!attribute [rw] document_identifier
    #   Template post migration custom action document identifier.
    #   @return [String]
    #
    # @!attribute [rw] order
    #   Template post migration custom action order.
    #   @return [Integer]
    #
    # @!attribute [rw] document_version
    #   Template post migration custom action document version.
    #   @return [String]
    #
    # @!attribute [rw] active
    #   Template post migration custom action active status.
    #   @return [Boolean]
    #
    # @!attribute [rw] timeout_seconds
    #   Template post migration custom action timeout in seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] must_succeed_for_cutover
    #   Template post migration custom action must succeed for cutover.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters
    #   Template post migration custom action parameters.
    #   @return [Hash<String,Array<Types::SsmParameterStoreParameter>>]
    #
    # @!attribute [rw] operating_system
    #   Operating system eligible for this template post migration custom
    #   action.
    #   @return [String]
    #
    # @!attribute [rw] external_parameters
    #   Template post migration custom action external parameters.
    #   @return [Hash<String,Types::SsmExternalParameter>]
    #
    # @!attribute [rw] description
    #   Template post migration custom action description.
    #   @return [String]
    #
    # @!attribute [rw] category
    #   Template post migration custom action category.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TemplateActionDocument AWS API Documentation
    #
    class TemplateActionDocument < Struct.new(
      :action_id,
      :action_name,
      :document_identifier,
      :order,
      :document_version,
      :active,
      :timeout_seconds,
      :must_succeed_for_cutover,
      :parameters,
      :operating_system,
      :external_parameters,
      :description,
      :category)
      SENSITIVE = []
      include Aws::Structure
    end

    # Template post migration custom action filters.
    #
    # @!attribute [rw] action_i_ds
    #   Action IDs to filter template post migration custom actions by.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TemplateActionsRequestFilters AWS API Documentation
    #
    class TemplateActionsRequestFilters < Struct.new(
      :action_i_ds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_i_ds
    #   Terminate Target instance by Source Server IDs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   Terminate Target instance by Tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] account_id
    #   Terminate Target instance by Account ID
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TerminateTargetInstancesRequest AWS API Documentation
    #
    class TerminateTargetInstancesRequest < Struct.new(
      :source_server_i_ds,
      :tags,
      :account_id)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] job
    #   Terminate Target instance Job response.
    #   @return [Types::Job]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/TerminateTargetInstancesResponse AWS API Documentation
    #
    class TerminateTargetInstancesResponse < Struct.new(
      :job)
      SENSITIVE = []
      include Aws::Structure
    end

    # Reached throttling quota exception.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   Reached throttling quota exception service code.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   Reached throttling quota exception.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Reached throttling quota exception will retry after x seconds.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :service_code,
      :quota_code,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_id
    #   Application ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UnarchiveApplicationRequest AWS API Documentation
    #
    class UnarchiveApplicationRequest < Struct.new(
      :application_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] wave_id
    #   Wave ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UnarchiveWaveRequest AWS API Documentation
    #
    class UnarchiveWaveRequest < Struct.new(
      :wave_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Uninitialized account exception.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UninitializedAccountException AWS API Documentation
    #
    class UninitializedAccountException < Struct.new(
      :message,
      :code)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   Untag resource by ARN.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   Untag resource by Keys.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = [:tag_keys]
      include Aws::Structure
    end

    # @!attribute [rw] application_id
    #   Application ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Application name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Application description.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateApplicationRequest AWS API Documentation
    #
    class UpdateApplicationRequest < Struct.new(
      :application_id,
      :name,
      :description,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_id
    #   Update Connector request connector ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Update Connector request name.
    #   @return [String]
    #
    # @!attribute [rw] ssm_command_config
    #   Update Connector request SSM command config.
    #   @return [Types::ConnectorSsmCommandConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateConnectorRequest AWS API Documentation
    #
    class UpdateConnectorRequest < Struct.new(
      :connector_id,
      :name,
      :ssm_command_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Request to update the launch configuration defaults by Source Server
    #   ID.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Request to update the launch configuration defaults by Account ID.
    #   @return [String]
    #
    # @!attribute [rw] small_volume_max_size
    #   Disks up to this size, in GiB, use the small volume configuration,
    #   and larger disks use the large one. `0` means every disk uses the
    #   large one. If you omit it, the current value is kept.
    #   @return [Integer]
    #
    # @!attribute [rw] small_volume_configuration
    #   Volume configuration for disks up to `smallVolumeMaxSize`. If you
    #   omit it, the current one is kept. If you send it, it replaces the
    #   current one: fields you omit are cleared, and an empty
    #   configuration, `{}`, clears all of them.
    #   @return [Types::SourceServerVolumeConfiguration]
    #
    # @!attribute [rw] large_volume_configuration
    #   Volume configuration for disks larger than `smallVolumeMaxSize`. If
    #   you omit it, the current one is kept. If you send it, it replaces
    #   the current one: fields you omit are cleared, and an empty
    #   configuration, `{}`, clears all of them.
    #   @return [Types::SourceServerVolumeConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateLaunchConfigurationDefaultsRequest AWS API Documentation
    #
    class UpdateLaunchConfigurationDefaultsRequest < Struct.new(
      :source_server_id,
      :account_id,
      :small_volume_max_size,
      :small_volume_configuration,
      :large_volume_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Source Server ID of the launch configuration defaults.
    #   @return [String]
    #
    # @!attribute [rw] small_volume_max_size
    #   Disks up to this size, in GiB, use the small volume configuration,
    #   and larger disks use the large one. `0` means every disk uses the
    #   large one.
    #   @return [Integer]
    #
    # @!attribute [rw] small_volume_configuration
    #   Volume configuration for disks up to `smallVolumeMaxSize`. Omitted
    #   when none of its fields is set.
    #   @return [Types::SourceServerVolumeConfiguration]
    #
    # @!attribute [rw] large_volume_configuration
    #   Volume configuration for disks larger than `smallVolumeMaxSize`.
    #   Omitted when none of its fields is set.
    #   @return [Types::SourceServerVolumeConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateLaunchConfigurationDefaultsResponse AWS API Documentation
    #
    class UpdateLaunchConfigurationDefaultsResponse < Struct.new(
      :source_server_id,
      :small_volume_max_size,
      :small_volume_configuration,
      :large_volume_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Update Launch configuration by Source Server ID request.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Update Launch configuration name request.
    #   @return [String]
    #
    # @!attribute [rw] launch_disposition
    #   Update Launch configuration launch disposition request.
    #   @return [String]
    #
    # @!attribute [rw] target_instance_type_right_sizing_method
    #   Update Launch configuration Target instance right sizing request.
    #   @return [String]
    #
    # @!attribute [rw] copy_private_ip
    #   Update Launch configuration copy Private IP request.
    #   @return [Boolean]
    #
    # @!attribute [rw] copy_tags
    #   Update Launch configuration copy Tags request.
    #   @return [Boolean]
    #
    # @!attribute [rw] licensing
    #   Update Launch configuration licensing request.
    #   @return [Types::Licensing]
    #
    # @!attribute [rw] boot_mode
    #   Update Launch configuration boot mode request.
    #   @return [String]
    #
    # @!attribute [rw] post_launch_actions
    #   Post Launch Actions to be executed on the Test or Cutover instance.
    #   @return [Types::PostLaunchActions]
    #
    # @!attribute [rw] enable_map_auto_tagging
    #   Enable map auto tagging.
    #   @return [Boolean]
    #
    # @!attribute [rw] map_auto_tagging_mpe_id
    #   Launch configuration map auto tagging MPE ID.
    #   @return [String]
    #
    # @!attribute [rw] map_auto_tagging_key
    #   Launch configuration map auto tagging key.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Update Launch configuration Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateLaunchConfigurationRequest AWS API Documentation
    #
    class UpdateLaunchConfigurationRequest < Struct.new(
      :source_server_id,
      :name,
      :launch_disposition,
      :target_instance_type_right_sizing_method,
      :copy_private_ip,
      :copy_tags,
      :licensing,
      :boot_mode,
      :post_launch_actions,
      :enable_map_auto_tagging,
      :map_auto_tagging_mpe_id,
      :map_auto_tagging_key,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] launch_configuration_template_id
    #   Launch Configuration Template ID.
    #   @return [String]
    #
    # @!attribute [rw] post_launch_actions
    #   Post Launch Action to execute on the Test or Cutover instance.
    #   @return [Types::PostLaunchActions]
    #
    # @!attribute [rw] enable_map_auto_tagging
    #   Enable map auto tagging.
    #   @return [Boolean]
    #
    # @!attribute [rw] map_auto_tagging_mpe_id
    #   Launch configuration template map auto tagging MPE ID.
    #   @return [String]
    #
    # @!attribute [rw] map_auto_tagging_key
    #   Launch configuration template map auto tagging key.
    #   @return [String]
    #
    # @!attribute [rw] launch_disposition
    #   Launch disposition.
    #   @return [String]
    #
    # @!attribute [rw] target_instance_type_right_sizing_method
    #   Target instance type right-sizing method.
    #   @return [String]
    #
    # @!attribute [rw] copy_private_ip
    #   Copy private Ip.
    #   @return [Boolean]
    #
    # @!attribute [rw] associate_public_ip_address
    #   Associate public Ip address.
    #   @return [Boolean]
    #
    # @!attribute [rw] copy_tags
    #   Copy tags.
    #   @return [Boolean]
    #
    # @!attribute [rw] licensing
    #   Configure Licensing.
    #   @return [Types::Licensing]
    #
    # @!attribute [rw] boot_mode
    #   Launch configuration template boot mode.
    #   @return [String]
    #
    # @!attribute [rw] small_volume_max_size
    #   Small volume maximum size.
    #   @return [Integer]
    #
    # @!attribute [rw] small_volume_conf
    #   Small volume config.
    #   @return [Types::LaunchTemplateDiskConf]
    #
    # @!attribute [rw] large_volume_conf
    #   Large volume config.
    #   @return [Types::LaunchTemplateDiskConf]
    #
    # @!attribute [rw] enable_parameters_encryption
    #   Enable parameters encryption.
    #   @return [Boolean]
    #
    # @!attribute [rw] parameters_encryption_key
    #   Parameters encryption key.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateLaunchConfigurationTemplateRequest AWS API Documentation
    #
    class UpdateLaunchConfigurationTemplateRequest < Struct.new(
      :launch_configuration_template_id,
      :post_launch_actions,
      :enable_map_auto_tagging,
      :map_auto_tagging_mpe_id,
      :map_auto_tagging_key,
      :launch_disposition,
      :target_instance_type_right_sizing_method,
      :copy_private_ip,
      :associate_public_ip_address,
      :copy_tags,
      :licensing,
      :boot_mode,
      :small_volume_max_size,
      :small_volume_conf,
      :large_volume_conf,
      :enable_parameters_encryption,
      :parameters_encryption_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The updated name of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The updated description of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] source_configurations
    #   The updated list of source configurations.
    #   @return [Array<Types::SourceConfiguration>]
    #
    # @!attribute [rw] target_s3_configuration
    #   The updated S3 configuration for storing the target network
    #   artifacts.
    #   @return [Types::TargetS3ConfigurationUpdate]
    #
    # @!attribute [rw] target_network
    #   The updated target network configuration.
    #   @return [Types::TargetNetworkUpdate]
    #
    # @!attribute [rw] target_deployment
    #   The updated target deployment configuration.
    #   @return [String]
    #
    # @!attribute [rw] vpc_provisioning_strategy
    #   Updates whether the migration creates new target VPCs or uses
    #   existing ones. Set to `USE_EXISTING` to migrate into existing VPCs
    #   in the target account, or to `CREATE_NEW` to provision new target
    #   VPCs.
    #   @return [String]
    #
    # @!attribute [rw] cidr_mappings
    #   The updated list of CIDR mappings that map original source CIDR
    #   ranges to updated target CIDR ranges. CIDR mappings can be provided
    #   only when `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    #   @return [Array<Types::CidrMapping>]
    #
    # @!attribute [rw] scope_tags
    #   The updated scope tags for the network migration definition.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] definition_type
    #   The updated type of the network migration definition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateNetworkMigrationDefinitionRequest AWS API Documentation
    #
    class UpdateNetworkMigrationDefinitionRequest < Struct.new(
      :network_migration_definition_id,
      :name,
      :description,
      :source_configurations,
      :target_s3_configuration,
      :target_network,
      :target_deployment,
      :vpc_provisioning_strategy,
      :cidr_mappings,
      :scope_tags,
      :definition_type)
      SENSITIVE = [:scope_tags]
      include Aws::Structure
    end

    # @!attribute [rw] network_migration_definition_id
    #   The unique identifier of the network migration definition.
    #   @return [String]
    #
    # @!attribute [rw] network_migration_execution_id
    #   The unique identifier of the network migration execution.
    #   @return [String]
    #
    # @!attribute [rw] segment_id
    #   The unique identifier of the segment to update.
    #   @return [String]
    #
    # @!attribute [rw] scope_tags
    #   The updated scope tags for the segment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateNetworkMigrationMapperSegmentRequest AWS API Documentation
    #
    class UpdateNetworkMigrationMapperSegmentRequest < Struct.new(
      :network_migration_definition_id,
      :network_migration_execution_id,
      :segment_id,
      :scope_tags)
      SENSITIVE = [:scope_tags]
      include Aws::Structure
    end

    # An operation that updates the properties of a construct.
    #
    # @!attribute [rw] name
    #   The updated name for the construct.
    #   @return [String]
    #
    # @!attribute [rw] excluded
    #   Whether to exclude this construct from the migration.
    #   @return [Boolean]
    #
    # @!attribute [rw] properties
    #   The properties to update on the construct.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateOperation AWS API Documentation
    #
    class UpdateOperation < Struct.new(
      :name,
      :excluded,
      :properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # An operation that updates a construct using native property value
    # types and construct-type-specific behavioral configuration.
    #
    # @!attribute [rw] name
    #   The updated name for the construct.
    #   @return [String]
    #
    # @!attribute [rw] excluded
    #   Whether to exclude this construct from the migration.
    #   @return [Boolean]
    #
    # @!attribute [rw] properties
    #   The properties to set or overwrite on the construct, using their
    #   native value types; omitted keys are unchanged.
    #   @return [Hash<String,Hash,Array,String,Numeric,Boolean>]
    #
    # @!attribute [rw] properties_to_delete
    #   The property keys to remove from the construct.
    #   @return [Array<String>]
    #
    # @!attribute [rw] configuration
    #   Construct-type-specific behavioral configuration to apply, such as
    #   security group associations or security group rule referencing.
    #   @return [Types::OperationConfigurationUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateOperationV2 AWS API Documentation
    #
    class UpdateOperationV2 < Struct.new(
      :name,
      :excluded,
      :properties,
      :properties_to_delete,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] remote_source_action_id
    #   The unique identifier of the source action to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The updated name of the source action.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The updated description of the source action.
    #   @return [String]
    #
    # @!attribute [rw] ssm_parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #   @return [String]
    #
    # @!attribute [rw] timeout_seconds
    #   The updated maximum time, in seconds, that the script can run on
    #   each source server.
    #   @return [Integer]
    #
    # @!attribute [rw] operating_system
    #   The updated operating system of the source servers that the script
    #   runs on. Set to `linux` or `windows` to run the script only on
    #   source servers with that operating system, or `all` to run it on
    #   both.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateRemoteSourceActionRequest AWS API Documentation
    #
    class UpdateRemoteSourceActionRequest < Struct.new(
      :remote_source_action_id,
      :name,
      :description,
      :ssm_parameter_name,
      :timeout_seconds,
      :operating_system,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] remote_source_action_id
    #   The unique identifier of the source action.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the source action.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the source action.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the source action.
    #   @return [String]
    #
    # @!attribute [rw] ssm_parameter_name
    #   AWS Systems Manager Parameter Store parameter name.
    #   @return [String]
    #
    # @!attribute [rw] timeout_seconds
    #   The maximum time, in seconds, that the script can run on each source
    #   server.
    #   @return [Integer]
    #
    # @!attribute [rw] operating_system
    #   The operating system of the source servers that the script runs on.
    #   Absent when the script runs on both Linux and Windows.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags assigned to the source action.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateRemoteSourceActionResponse AWS API Documentation
    #
    class UpdateRemoteSourceActionResponse < Struct.new(
      :remote_source_action_id,
      :arn,
      :name,
      :description,
      :ssm_parameter_name,
      :timeout_seconds,
      :operating_system,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   Update replication configuration Source Server ID request.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Update replication configuration name request.
    #   @return [String]
    #
    # @!attribute [rw] staging_area_subnet_id
    #   Update replication configuration Staging Area subnet request.
    #   @return [String]
    #
    # @!attribute [rw] associate_default_security_group
    #   Update replication configuration associate default Application
    #   Migration Service Security group request.
    #   @return [Boolean]
    #
    # @!attribute [rw] replication_servers_security_groups_i_ds
    #   Update replication configuration Replication Server Security Groups
    #   IDs request.
    #   @return [Array<String>]
    #
    # @!attribute [rw] replication_server_instance_type
    #   Update replication configuration Replication Server instance type
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] use_dedicated_replication_server
    #   Update replication configuration use dedicated Replication Server
    #   request.
    #   @return [Boolean]
    #
    # @!attribute [rw] default_large_staging_disk_type
    #   Update replication configuration use default large Staging Disk type
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] replicated_disks
    #   Update replication configuration replicated disks request.
    #   @return [Array<Types::ReplicationConfigurationReplicatedDisk>]
    #
    # @!attribute [rw] ebs_encryption
    #   Update replication configuration EBS encryption request.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption_key_arn
    #   Update replication configuration EBS encryption key ARN request.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth_throttling
    #   Update replication configuration bandwidth throttling request.
    #   @return [Integer]
    #
    # @!attribute [rw] data_plane_routing
    #   Update replication configuration data plane routing request.
    #   @return [String]
    #
    # @!attribute [rw] create_public_ip
    #   Update replication configuration create Public IP request.
    #   @return [Boolean]
    #
    # @!attribute [rw] staging_area_tags
    #   Update replication configuration Staging Area Tags request.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] use_fips_endpoint
    #   Update replication configuration use Fips Endpoint.
    #   @return [Boolean]
    #
    # @!attribute [rw] account_id
    #   Update replication configuration Account ID request.
    #   @return [String]
    #
    # @!attribute [rw] internet_protocol
    #   Update replication configuration internet protocol.
    #   @return [String]
    #
    # @!attribute [rw] store_snapshot_on_local_zone
    #   Update replication configuration store snapshot on local zone.
    #   @return [Boolean]
    #
    # @!attribute [rw] outpost_snapshot_location
    #   Updates the location of replication snapshots when the staging area
    #   subnet is on an AWS Outpost. Set to `OUTPOST` to keep replication
    #   snapshots on the Outpost, or `REGION` to store them in the AWS
    #   Region. Required when the staging area subnet is on an Outpost, and
    #   not allowed otherwise.
    #   @return [String]
    #
    # @!attribute [rw] storage_configuration
    #   Update replication configuration storage configuration.
    #   @return [Types::StorageConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateReplicationConfigurationRequest AWS API Documentation
    #
    class UpdateReplicationConfigurationRequest < Struct.new(
      :source_server_id,
      :name,
      :staging_area_subnet_id,
      :associate_default_security_group,
      :replication_servers_security_groups_i_ds,
      :replication_server_instance_type,
      :use_dedicated_replication_server,
      :default_large_staging_disk_type,
      :replicated_disks,
      :ebs_encryption,
      :ebs_encryption_key_arn,
      :bandwidth_throttling,
      :data_plane_routing,
      :create_public_ip,
      :staging_area_tags,
      :use_fips_endpoint,
      :account_id,
      :internet_protocol,
      :store_snapshot_on_local_zone,
      :outpost_snapshot_location,
      :storage_configuration)
      SENSITIVE = [:staging_area_tags]
      include Aws::Structure
    end

    # @!attribute [rw] replication_configuration_template_id
    #   Update replication configuration template template ID request.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Update replication configuration template ARN request.
    #   @return [String]
    #
    # @!attribute [rw] staging_area_subnet_id
    #   Update replication configuration template Staging Area subnet ID
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] associate_default_security_group
    #   Update replication configuration template associate default
    #   Application Migration Service Security group request.
    #   @return [Boolean]
    #
    # @!attribute [rw] replication_servers_security_groups_i_ds
    #   Update replication configuration template Replication Server
    #   Security groups IDs request.
    #   @return [Array<String>]
    #
    # @!attribute [rw] replication_server_instance_type
    #   Update replication configuration template Replication Server
    #   instance type request.
    #   @return [String]
    #
    # @!attribute [rw] use_dedicated_replication_server
    #   Update replication configuration template use dedicated Replication
    #   Server request.
    #   @return [Boolean]
    #
    # @!attribute [rw] default_large_staging_disk_type
    #   Update replication configuration template use default large Staging
    #   Disk type request.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption
    #   Update replication configuration template EBS encryption request.
    #   @return [String]
    #
    # @!attribute [rw] ebs_encryption_key_arn
    #   Update replication configuration template EBS encryption key ARN
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth_throttling
    #   Update replication configuration template bandwidth throttling
    #   request.
    #   @return [Integer]
    #
    # @!attribute [rw] data_plane_routing
    #   Update replication configuration template data plane routing
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] create_public_ip
    #   Update replication configuration template create Public IP request.
    #   @return [Boolean]
    #
    # @!attribute [rw] staging_area_tags
    #   Update replication configuration template Staging Area Tags request.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] use_fips_endpoint
    #   Update replication configuration template use Fips Endpoint request.
    #   @return [Boolean]
    #
    # @!attribute [rw] internet_protocol
    #   Update replication configuration template internet protocol request.
    #   @return [String]
    #
    # @!attribute [rw] store_snapshot_on_local_zone
    #   Update replication configuration template store snapshot on local
    #   zone request.
    #   @return [Boolean]
    #
    # @!attribute [rw] outpost_snapshot_location
    #   Updates the location of replication snapshots in the Replication
    #   Configuration template when the staging area subnet is on an AWS
    #   Outpost. Set to `OUTPOST` to keep replication snapshots on the
    #   Outpost, or `REGION` to store them in the AWS Region. Required when
    #   the staging area subnet is on an Outpost, and not allowed otherwise.
    #   @return [String]
    #
    # @!attribute [rw] storage_configuration
    #   Update replication configuration template storage configuration
    #   request.
    #   @return [Types::StorageConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateReplicationConfigurationTemplateRequest AWS API Documentation
    #
    class UpdateReplicationConfigurationTemplateRequest < Struct.new(
      :replication_configuration_template_id,
      :arn,
      :staging_area_subnet_id,
      :associate_default_security_group,
      :replication_servers_security_groups_i_ds,
      :replication_server_instance_type,
      :use_dedicated_replication_server,
      :default_large_staging_disk_type,
      :ebs_encryption,
      :ebs_encryption_key_arn,
      :bandwidth_throttling,
      :data_plane_routing,
      :create_public_ip,
      :staging_area_tags,
      :use_fips_endpoint,
      :internet_protocol,
      :store_snapshot_on_local_zone,
      :outpost_snapshot_location,
      :storage_configuration)
      SENSITIVE = [:staging_area_tags]
      include Aws::Structure
    end

    # @!attribute [rw] source_server_id
    #   ID of source server on which to update replication type.
    #   @return [String]
    #
    # @!attribute [rw] replication_type
    #   Replication type to which to update source server.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID on which to update replication type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateSourceServerReplicationTypeRequest AWS API Documentation
    #
    class UpdateSourceServerReplicationTypeRequest < Struct.new(
      :source_server_id,
      :replication_type,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Update Source Server request account ID.
    #   @return [String]
    #
    # @!attribute [rw] source_server_id
    #   Update Source Server request source server ID.
    #   @return [String]
    #
    # @!attribute [rw] connector_action
    #   Update Source Server request connector action.
    #   @return [Types::SourceServerConnectorAction]
    #
    # @!attribute [rw] user_provided_id
    #   Update Source Server request user provided ID.
    #   @return [String]
    #
    # @!attribute [rw] fqdn_for_action_framework
    #   Update Source Server request FQDN for action framework.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   Update Source Server request platform operating system.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateSourceServerRequest AWS API Documentation
    #
    class UpdateSourceServerRequest < Struct.new(
      :account_id,
      :source_server_id,
      :connector_action,
      :user_provided_id,
      :fqdn_for_action_framework,
      :platform)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] wave_id
    #   Wave ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Wave name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Wave description.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Account ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/UpdateWaveRequest AWS API Documentation
    #
    class UpdateWaveRequest < Struct.new(
      :wave_id,
      :name,
      :description,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Validate exception.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Validate exception reason.
    #   @return [String]
    #
    # @!attribute [rw] field_list
    #   Validate exception field list.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :code,
      :reason,
      :field_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Validate exception field.
    #
    # @!attribute [rw] name
    #   Validate exception field name.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   Validate exception field message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :name,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # vCenter client.
    #
    # @!attribute [rw] vcenter_client_id
    #   ID of vCenter client.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Arn of vCenter client.
    #   @return [String]
    #
    # @!attribute [rw] hostname
    #   Hostname of vCenter client .
    #   @return [String]
    #
    # @!attribute [rw] vcenter_uuid
    #   Vcenter UUID of vCenter client.
    #   @return [String]
    #
    # @!attribute [rw] datacenter_name
    #   Datacenter name of vCenter client.
    #   @return [String]
    #
    # @!attribute [rw] last_seen_datetime
    #   Last seen time of vCenter client.
    #   @return [String]
    #
    # @!attribute [rw] source_server_tags
    #   Tags for Source Server of vCenter client.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] tags
    #   Tags for vCenter client.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/VcenterClient AWS API Documentation
    #
    class VcenterClient < Struct.new(
      :vcenter_client_id,
      :arn,
      :hostname,
      :vcenter_uuid,
      :datacenter_name,
      :last_seen_datetime,
      :source_server_tags,
      :tags)
      SENSITIVE = [:source_server_tags, :tags]
      include Aws::Structure
    end

    # @!attribute [rw] wave_id
    #   Wave ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Wave ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Wave name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Wave description.
    #   @return [String]
    #
    # @!attribute [rw] is_archived
    #   Wave archival status.
    #   @return [Boolean]
    #
    # @!attribute [rw] wave_aggregated_status
    #   Wave aggregated status.
    #   @return [Types::WaveAggregatedStatus]
    #
    # @!attribute [rw] creation_date_time
    #   Wave creation dateTime.
    #   @return [String]
    #
    # @!attribute [rw] last_modified_date_time
    #   Wave last modified dateTime.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Wave tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/Wave AWS API Documentation
    #
    class Wave < Struct.new(
      :wave_id,
      :arn,
      :name,
      :description,
      :is_archived,
      :wave_aggregated_status,
      :creation_date_time,
      :last_modified_date_time,
      :tags)
      SENSITIVE = [:tags]
      include Aws::Structure
    end

    # Wave aggregated status.
    #
    # @!attribute [rw] last_update_date_time
    #   Wave aggregated status last update dateTime.
    #   @return [String]
    #
    # @!attribute [rw] replication_started_date_time
    #   DateTime marking when the first source server in the wave started
    #   replication.
    #   @return [String]
    #
    # @!attribute [rw] health_status
    #   Wave aggregated status health status.
    #   @return [String]
    #
    # @!attribute [rw] progress_status
    #   Wave aggregated status progress status.
    #   @return [String]
    #
    # @!attribute [rw] total_applications
    #   Wave aggregated status total applications amount.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mgn-2020-02-26/WaveAggregatedStatus AWS API Documentation
    #
    class WaveAggregatedStatus < Struct.new(
      :last_update_date_time,
      :replication_started_date_time,
      :health_status,
      :progress_status,
      :total_applications)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

