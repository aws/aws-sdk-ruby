# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::BackupExternal
  module Types

    # The request was denied because you do not have permission to perform
    # the requested operation.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about an appliance.
    #
    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_name
    #   The name of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] environment_type
    #   The environment in which the appliance runs.
    #   @return [String]
    #
    # @!attribute [rw] appliance_management_status
    #   The management status of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_operation_mode
    #   The operation mode of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] health_status
    #   The health status of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] notifications
    #   The notifications for the appliance.
    #   @return [Array<Types::Notification>]
    #
    # @!attribute [rw] created_at
    #   The date and time that the appliance was created.
    #   @return [Time]
    #
    # @!attribute [rw] deleted_at
    #   The date and time that the appliance was deleted.
    #   @return [Time]
    #
    # @!attribute [rw] patched_at
    #   The date and time that the appliance was last patched.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ApplianceListMember AWS API Documentation
    #
    class ApplianceListMember < Struct.new(
      :appliance_arn,
      :appliance_name,
      :environment_type,
      :appliance_management_status,
      :appliance_operation_mode,
      :health_status,
      :notifications,
      :created_at,
      :deleted_at,
      :patched_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The network configuration for creating an appliance.
    #
    # @!attribute [rw] subnet_gateway
    #   The subnet gateway for the appliance.
    #   @return [String]
    #
    # @!attribute [rw] subnet_mask
    #   The subnet mask for the appliance.
    #   @return [String]
    #
    # @!attribute [rw] dns_servers
    #   The Domain Name System (DNS) servers for the appliance.
    #   @return [Array<String>]
    #
    # @!attribute [rw] ntp_servers
    #   The Network Time Protocol (NTP) servers for the appliance.
    #   @return [Array<String>]
    #
    # @!attribute [rw] domain_name
    #   The domain name for the appliance.
    #   @return [String]
    #
    # @!attribute [rw] search_domains
    #   The domain search list for the appliance.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ApplianceNetworkConfigurationForCreate AWS API Documentation
    #
    class ApplianceNetworkConfigurationForCreate < Struct.new(
      :subnet_gateway,
      :subnet_mask,
      :dns_servers,
      :ntp_servers,
      :domain_name,
      :search_domains)
      SENSITIVE = []
      include Aws::Structure
    end

    # The network configuration of an appliance.
    #
    # @!attribute [rw] domain_name
    #   The domain name for the appliance.
    #   @return [String]
    #
    # @!attribute [rw] search_domains
    #   The domain search list for the appliance.
    #   @return [Array<String>]
    #
    # @!attribute [rw] dns_servers
    #   The Domain Name System (DNS) servers for the appliance.
    #   @return [Array<String>]
    #
    # @!attribute [rw] ntp_servers
    #   The Network Time Protocol (NTP) servers for the appliance.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_gateway
    #   The subnet gateway for the appliance.
    #   @return [String]
    #
    # @!attribute [rw] subnet_mask
    #   The subnet mask for the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ApplianceNetworkConfigurationForGetAppliance AWS API Documentation
    #
    class ApplianceNetworkConfigurationForGetAppliance < Struct.new(
      :domain_name,
      :search_domains,
      :dns_servers,
      :ntp_servers,
      :subnet_gateway,
      :subnet_mask)
      SENSITIVE = []
      include Aws::Structure
    end

    # The network configuration to update for an appliance.
    #
    # @!attribute [rw] domain_name
    #   The domain name for the appliance.
    #   @return [String]
    #
    # @!attribute [rw] search_domains
    #   The domain search list for the appliance.
    #   @return [Array<String>]
    #
    # @!attribute [rw] dns_servers
    #   The Domain Name System (DNS) servers for the appliance.
    #   @return [Array<String>]
    #
    # @!attribute [rw] ntp_servers
    #   The Network Time Protocol (NTP) servers for the appliance.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ApplianceNetworkConfigurationForUpdate AWS API Documentation
    #
    class ApplianceNetworkConfigurationForUpdate < Struct.new(
      :domain_name,
      :search_domains,
      :dns_servers,
      :ntp_servers)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about an appliance node.
    #
    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] ip_address
    #   The IP address of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] environment_type
    #   The environment in which the appliance runs.
    #   @return [String]
    #
    # @!attribute [rw] node_management_status
    #   The management status of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] health_status
    #   The health status of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] notifications
    #   The notifications for the appliance node.
    #   @return [Array<Types::Notification>]
    #
    # @!attribute [rw] created_at
    #   The date and time that the appliance node was created.
    #   @return [Time]
    #
    # @!attribute [rw] deleted_at
    #   The date and time that the appliance node was deleted.
    #   @return [Time]
    #
    # @!attribute [rw] software_version
    #   The software version of the appliance node.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ApplianceNodeListMember AWS API Documentation
    #
    class ApplianceNodeListMember < Struct.new(
      :appliance_arn,
      :node_arn,
      :ip_address,
      :environment_type,
      :node_management_status,
      :health_status,
      :notifications,
      :created_at,
      :deleted_at,
      :software_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] disk_identifier
    #   The identifier of the disk attached to the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] disk_type
    #   The type of storage provided by the disk.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/AssociateDiskInput AWS API Documentation
    #
    class AssociateDiskInput < Struct.new(
      :appliance_arn,
      :node_arn,
      :disk_identifier,
      :disk_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/AssociateDiskOutput AWS API Documentation
    #
    class AssociateDiskOutput < Aws::EmptyStructure; end

    # The request conflicts with the current state of the specified
    # resource.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_name
    #   The name of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] environment_type
    #   The environment in which the appliance runs.
    #   @return [String]
    #
    # @!attribute [rw] appliance_iam_role_arn
    #   The Amazon Resource Name (ARN) of the AWS Identity and Access
    #   Management (IAM) role used by the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_fault_tolerance
    #   The number of node failures that the appliance can tolerate.
    #   @return [Integer]
    #
    # @!attribute [rw] network_configuration
    #   The network configuration of the appliance.
    #   @return [Types::ApplianceNetworkConfigurationForCreate]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the request is idempotent.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the appliance.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/CreateApplianceInput AWS API Documentation
    #
    class CreateApplianceInput < Struct.new(
      :appliance_name,
      :environment_type,
      :appliance_iam_role_arn,
      :node_fault_tolerance,
      :network_configuration,
      :client_token,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the appliance was created.
    #   @return [Time]
    #
    # @!attribute [rw] image
    #   The appliance image to deploy: the Amazon Machine Image (AMI) ID for
    #   an `EC2` appliance, or the URL to download the Open Virtual
    #   Appliance (OVA) image for a `VMWARE` appliance.
    #   @return [String]
    #
    # @!attribute [rw] aws_ova_image_root_certificate_download_url
    #   The URL to download the root certificate for the appliance's Open
    #   Virtual Appliance (OVA) image.
    #   @return [String]
    #
    # @!attribute [rw] activation_token
    #   The token used to activate the appliance.
    #   @return [String]
    #
    # @!attribute [rw] activation_token_expires_at
    #   The date and time that the activation token expires.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/CreateApplianceOutput AWS API Documentation
    #
    class CreateApplianceOutput < Struct.new(
      :appliance_arn,
      :created_at,
      :image,
      :aws_ova_image_root_certificate_download_url,
      :activation_token,
      :activation_token_expires_at)
      SENSITIVE = [:image, :aws_ova_image_root_certificate_download_url, :activation_token]
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the request is idempotent.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   The configuration of the resource provider.
    #   @return [Types::ResourceProviderConfiguration]
    #
    # @!attribute [rw] provider_type
    #   The type of resource provider.
    #   @return [String]
    #
    # @!attribute [rw] secret_configuration_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    #   used to access the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the resource provider.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] target_configuration
    #   The default backup configurations for the resource provider's
    #   resource targets, by target type.
    #   @return [Types::ResourceTargetConfigurations]
    #
    # @!attribute [rw] target_tags_on_create
    #   The tags to apply when the resource provider's resource targets are
    #   created.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] target_tag_keys_to_sync
    #   The tag keys whose values are synchronized from external resources
    #   to their resource targets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] auto_delete_not_found_targets_after_days
    #   The number of days after which resource targets with a status of
    #   `NOT_FOUND` are automatically deleted.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/CreateResourceProviderInput AWS API Documentation
    #
    class CreateResourceProviderInput < Struct.new(
      :appliance_arn,
      :client_token,
      :name,
      :provider_configuration,
      :provider_type,
      :secret_configuration_arn,
      :tags,
      :target_configuration,
      :target_tags_on_create,
      :target_tag_keys_to_sync,
      :auto_delete_not_found_targets_after_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/CreateResourceProviderOutput AWS API Documentation
    #
    class CreateResourceProviderOutput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] force
    #   Specifies whether to delete the appliance without waiting for the
    #   appliance to confirm the deletion. You can force deletion only when
    #   the appliance management status is `DISCONNECTED` or
    #   `DELETE_FAILED`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteApplianceInput AWS API Documentation
    #
    class DeleteApplianceInput < Struct.new(
      :appliance_arn,
      :force)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_management_status
    #   The management status of the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteApplianceOutput AWS API Documentation
    #
    class DeleteApplianceOutput < Struct.new(
      :appliance_arn,
      :appliance_management_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteNodeInput AWS API Documentation
    #
    class DeleteNodeInput < Struct.new(
      :appliance_arn,
      :node_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] node_management_status
    #   The management status of the appliance node.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteNodeOutput AWS API Documentation
    #
    class DeleteNodeOutput < Struct.new(
      :appliance_arn,
      :node_arn,
      :node_management_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteResourceProviderInput AWS API Documentation
    #
    class DeleteResourceProviderInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteResourceProviderOutput AWS API Documentation
    #
    class DeleteResourceProviderOutput < Aws::EmptyStructure; end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteResourceTargetInput AWS API Documentation
    #
    class DeleteResourceTargetInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/DeleteResourceTargetOutput AWS API Documentation
    #
    class DeleteResourceTargetOutput < Aws::EmptyStructure; end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetActivationCredentialsInput AWS API Documentation
    #
    class GetActivationCredentialsInput < Struct.new(
      :appliance_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image
    #   The appliance image to deploy: the Amazon Machine Image (AMI) ID for
    #   an `EC2` appliance, or the URL to download the Open Virtual
    #   Appliance (OVA) image for a `VMWARE` appliance.
    #   @return [String]
    #
    # @!attribute [rw] aws_ova_image_root_certificate_download_url
    #   The URL to download the root certificate for the appliance's Open
    #   Virtual Appliance (OVA) image.
    #   @return [String]
    #
    # @!attribute [rw] activation_token_expires_at
    #   The date and time that the activation token expires.
    #   @return [Time]
    #
    # @!attribute [rw] activation_token
    #   The token used to activate the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetActivationCredentialsOutput AWS API Documentation
    #
    class GetActivationCredentialsOutput < Struct.new(
      :image,
      :aws_ova_image_root_certificate_download_url,
      :activation_token_expires_at,
      :activation_token)
      SENSITIVE = [:image, :aws_ova_image_root_certificate_download_url, :activation_token]
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The platform and installation format for the agent download.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetAgentDownloadInput AWS API Documentation
    #
    class GetAgentDownloadInput < Struct.new(
      :appliance_arn,
      :platform)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_download_url
    #   The URL to download the agent installer.
    #   @return [String]
    #
    # @!attribute [rw] agent_version
    #   The version of the agent available for download.
    #   @return [String]
    #
    # @!attribute [rw] signing_certificate_download_url
    #   Public URL of the certificate that signed the installer.
    #   @return [String]
    #
    # @!attribute [rw] agent_certificate_bundle_download_url
    #   Presigned URL for this appliance's agent certificate bundle, passed
    #   to the agent installer. Valid for 15 minutes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetAgentDownloadOutput AWS API Documentation
    #
    class GetAgentDownloadOutput < Struct.new(
      :agent_download_url,
      :agent_version,
      :signing_certificate_download_url,
      :agent_certificate_bundle_download_url)
      SENSITIVE = [:agent_download_url, :signing_certificate_download_url, :agent_certificate_bundle_download_url]
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetAgentUpgradeSettingsInput AWS API Documentation
    #
    class GetAgentUpgradeSettingsInput < Struct.new(
      :appliance_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] enable_auto_upgrade
    #   Specifies whether automatic agent upgrades are enabled for the
    #   appliance.
    #   @return [Boolean]
    #
    # @!attribute [rw] start_hour_utc
    #   Hour of day in UTC (0-23 inclusive).
    #   @return [Integer]
    #
    # @!attribute [rw] end_hour_utc
    #   Hour of day in UTC (0-23 inclusive).
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetAgentUpgradeSettingsOutput AWS API Documentation
    #
    class GetAgentUpgradeSettingsOutput < Struct.new(
      :enable_auto_upgrade,
      :start_hour_utc,
      :end_hour_utc)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetApplianceInput AWS API Documentation
    #
    class GetApplianceInput < Struct.new(
      :appliance_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_name
    #   The name of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] environment_type
    #   The environment in which the appliance runs.
    #   @return [String]
    #
    # @!attribute [rw] appliance_iam_role_arn
    #   The Amazon Resource Name (ARN) of the AWS Identity and Access
    #   Management (IAM) role used by the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_fault_tolerance
    #   The number of node failures that the appliance can tolerate.
    #   @return [Integer]
    #
    # @!attribute [rw] network_configuration
    #   The network configuration of the appliance.
    #   @return [Types::ApplianceNetworkConfigurationForGetAppliance]
    #
    # @!attribute [rw] appliance_management_status
    #   The management status of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_operation_mode
    #   The operation mode of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] health_status
    #   The health status of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] notifications
    #   The notifications for the appliance.
    #   @return [Array<Types::Notification>]
    #
    # @!attribute [rw] created_at
    #   The date and time that the appliance was created.
    #   @return [Time]
    #
    # @!attribute [rw] deleted_at
    #   The date and time that the appliance was deleted.
    #   @return [Time]
    #
    # @!attribute [rw] patched_at
    #   The date and time that the appliance was last patched.
    #   @return [Time]
    #
    # @!attribute [rw] software_version
    #   The software version of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags associated with the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetApplianceOutput AWS API Documentation
    #
    class GetApplianceOutput < Struct.new(
      :appliance_arn,
      :appliance_name,
      :environment_type,
      :appliance_iam_role_arn,
      :node_fault_tolerance,
      :network_configuration,
      :appliance_management_status,
      :appliance_operation_mode,
      :health_status,
      :notifications,
      :created_at,
      :deleted_at,
      :patched_at,
      :software_version,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workloads
    #   The workloads for which to calculate appliance sizing
    #   recommendations.
    #   @return [Array<Types::SizingWorkload>]
    #
    # @!attribute [rw] projection_years
    #   The number of years for which to calculate appliance sizing
    #   projections.
    #   @return [Integer]
    #
    # @!attribute [rw] node_fault_tolerance
    #   The number of node failures that the appliance can tolerate.
    #   @return [Integer]
    #
    # @!attribute [rw] node_type
    #   The type of appliance node to use in the sizing calculation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetApplianceSizingRecommendationInput AWS API Documentation
    #
    class GetApplianceSizingRecommendationInput < Struct.new(
      :workloads,
      :projection_years,
      :node_fault_tolerance,
      :node_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] projections
    #   The yearly appliance sizing projections for the specified workloads.
    #   @return [Array<Types::SizingProjection>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetApplianceSizingRecommendationOutput AWS API Documentation
    #
    class GetApplianceSizingRecommendationOutput < Struct.new(
      :projections)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetNodeInput AWS API Documentation
    #
    class GetNodeInput < Struct.new(
      :appliance_arn,
      :node_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] ip_address
    #   The IP address of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] environment_type
    #   The environment in which the appliance runs.
    #   @return [String]
    #
    # @!attribute [rw] node_management_status
    #   The management status of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] health_status
    #   The health status of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] notifications
    #   The notifications for the appliance node.
    #   @return [Array<Types::Notification>]
    #
    # @!attribute [rw] created_at
    #   The date and time that the appliance node was created.
    #   @return [Time]
    #
    # @!attribute [rw] deleted_at
    #   The date and time that the appliance node was deleted.
    #   @return [Time]
    #
    # @!attribute [rw] software_version
    #   The software version of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags associated with the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetNodeOutput AWS API Documentation
    #
    class GetNodeOutput < Struct.new(
      :appliance_arn,
      :node_arn,
      :ip_address,
      :environment_type,
      :node_management_status,
      :health_status,
      :notifications,
      :created_at,
      :deleted_at,
      :software_version,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetResourceProviderInput AWS API Documentation
    #
    class GetResourceProviderInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_compliance_status
    #   The compliance status of the resource provider's agent version.
    #   @return [String]
    #
    # @!attribute [rw] agent_upgrade_status
    #   The status of the resource provider's agent upgrade.
    #   @return [String]
    #
    # @!attribute [rw] agent_upgrade_status_message
    #   The message describing the status of the resource provider's agent
    #   upgrade.
    #   @return [String]
    #
    # @!attribute [rw] agent_version_current
    #   The current version of the resource provider's agent.
    #   @return [String]
    #
    # @!attribute [rw] agent_version_latest
    #   The latest version of the agent available for the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the resource provider was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_sync_started_at
    #   The date and time that the resource provider's most recent
    #   synchronization started.
    #   @return [Time]
    #
    # @!attribute [rw] last_sync_completed_at
    #   The date and time that the resource provider's most recent
    #   synchronization completed.
    #   @return [Time]
    #
    # @!attribute [rw] name
    #   The name of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   The configuration of the resource provider.
    #   @return [Types::ResourceProviderConfiguration]
    #
    # @!attribute [rw] provider_metadata
    #   The metadata describing the resource provider.
    #   @return [Types::ResourceProviderMetadata]
    #
    # @!attribute [rw] provider_type
    #   The type of resource provider.
    #   @return [String]
    #
    # @!attribute [rw] secret_configuration_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    #   used to access the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The message describing the status of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] target_configuration
    #   The default backup configurations for the resource provider's
    #   resource targets, by target type.
    #   @return [Types::ResourceTargetConfigurations]
    #
    # @!attribute [rw] target_tags_on_create
    #   The tags to apply when the resource provider's resource targets are
    #   created.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] target_tag_keys_to_sync
    #   The tag keys whose values are synchronized from external resources
    #   to their resource targets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] auto_delete_not_found_targets_after_days
    #   The number of days after which resource targets with a status of
    #   `NOT_FOUND` are automatically deleted.
    #   @return [Integer]
    #
    # @!attribute [rw] updated_at
    #   The date and time that the resource provider was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetResourceProviderOutput AWS API Documentation
    #
    class GetResourceProviderOutput < Struct.new(
      :agent_compliance_status,
      :agent_upgrade_status,
      :agent_upgrade_status_message,
      :agent_version_current,
      :agent_version_latest,
      :appliance_arn,
      :arn,
      :created_at,
      :last_sync_started_at,
      :last_sync_completed_at,
      :name,
      :provider_configuration,
      :provider_metadata,
      :provider_type,
      :secret_configuration_arn,
      :status,
      :status_message,
      :target_configuration,
      :target_tags_on_create,
      :target_tag_keys_to_sync,
      :auto_delete_not_found_targets_after_days,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetResourceTargetInput AWS API Documentation
    #
    class GetResourceTargetInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the resource target was created.
    #   @return [Time]
    #
    # @!attribute [rw] external_identifier
    #   The identifier of the resource target in the external system.
    #   @return [String]
    #
    # @!attribute [rw] external_name
    #   The name of the resource target in the external system.
    #   @return [String]
    #
    # @!attribute [rw] last_synced_at
    #   The date and time that the resource target was last synchronized
    #   with its resource provider.
    #   @return [Time]
    #
    # @!attribute [rw] name
    #   The name of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] provider_arn
    #   The Amazon Resource Name (ARN) of the resource target's provider.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The type of resource provider.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The message describing the status of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] target_configuration
    #   The backup configuration for the resource target.
    #   @return [Types::ResourceTargetConfiguration]
    #
    # @!attribute [rw] target_configuration_source
    #   The source of the resource target's backup configuration.
    #   @return [String]
    #
    # @!attribute [rw] target_metadata
    #   The metadata describing the resource target.
    #   @return [Types::ResourceTargetMetadata]
    #
    # @!attribute [rw] target_type
    #   The type of resource target.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time that the resource target was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/GetResourceTargetOutput AWS API Documentation
    #
    class GetResourceTargetOutput < Struct.new(
      :arn,
      :created_at,
      :external_identifier,
      :external_name,
      :last_synced_at,
      :name,
      :provider_arn,
      :provider_type,
      :status,
      :status_message,
      :target_configuration,
      :target_configuration_source,
      :target_metadata,
      :target_type,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request failed because of an internal server error.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListAppliancesInput AWS API Documentation
    #
    class ListAppliancesInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliances
    #   The list of appliance summaries.
    #   @return [Array<Types::ApplianceListMember>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. If there are
    #   no additional results, this value is not returned.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListAppliancesOutput AWS API Documentation
    #
    class ListAppliancesOutput < Struct.new(
      :appliances,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a disk attached to an appliance node.
    #
    # @!attribute [rw] disk_identifier
    #   The identifier of the disk attached to the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] device_path
    #   The device path of the disk on the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] size_in_bytes
    #   The size of the disk, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   The association status of the disk.
    #   @return [String]
    #
    # @!attribute [rw] associated_at
    #   The date and time that the disk was associated with the appliance
    #   node.
    #   @return [Time]
    #
    # @!attribute [rw] disk_type
    #   The type of storage provided by the disk.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListDisksDiskSummary AWS API Documentation
    #
    class ListDisksDiskSummary < Struct.new(
      :disk_identifier,
      :device_path,
      :size_in_bytes,
      :status,
      :associated_at,
      :disk_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListDisksInput AWS API Documentation
    #
    class ListDisksInput < Struct.new(
      :appliance_arn,
      :node_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] disks
    #   The list of disks attached to the appliance node.
    #   @return [Array<Types::ListDisksDiskSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. If there are
    #   no additional results, this value is not returned.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListDisksOutput AWS API Documentation
    #
    class ListDisksOutput < Struct.new(
      :disks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListNodesInput AWS API Documentation
    #
    class ListNodesInput < Struct.new(
      :appliance_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] nodes
    #   The list of nodes belonging to the appliance.
    #   @return [Array<Types::ApplianceNodeListMember>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. If there are
    #   no additional results, this value is not returned.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListNodesOutput AWS API Documentation
    #
    class ListNodesOutput < Struct.new(
      :nodes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance by which to filter
    #   the results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] resource_provider_type
    #   The resource provider type by which to filter the results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListResourceProvidersInput AWS API Documentation
    #
    class ListResourceProvidersInput < Struct.new(
      :appliance_arn,
      :max_results,
      :next_token,
      :resource_provider_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. If there are
    #   no additional results, this value is not returned.
    #   @return [String]
    #
    # @!attribute [rw] items
    #   The list of resource provider summaries.
    #   @return [Array<Types::ResourceProviderListItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListResourceProvidersOutput AWS API Documentation
    #
    class ListResourceProvidersOutput < Struct.new(
      :next_token,
      :items)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] resource_provider_arn
    #   The Amazon Resource Name (ARN) of the resource provider by which to
    #   filter the results.
    #   @return [String]
    #
    # @!attribute [rw] resource_target_type
    #   The resource target type by which to filter the results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListResourceTargetsInput AWS API Documentation
    #
    class ListResourceTargetsInput < Struct.new(
      :max_results,
      :next_token,
      :resource_provider_arn,
      :resource_target_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of resource target summaries.
    #   @return [Array<Types::ResourceTargetListItem>]
    #
    # @!attribute [rw] next_token
    #   The token to use to retrieve the next page of results. If there are
    #   no additional results, this value is not returned.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListResourceTargetsOutput AWS API Documentation
    #
    class ListResourceTargetsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListTagsInput AWS API Documentation
    #
    class ListTagsInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags associated with the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ListTagsOutput AWS API Documentation
    #
    class ListTagsOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a notification about an appliance or node.
    #
    # @!attribute [rw] message
    #   The notification message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/Notification AWS API Documentation
    #
    class Notification < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] enable_auto_upgrade
    #   Specifies whether automatic agent upgrades are enabled for the
    #   appliance.
    #   @return [Boolean]
    #
    # @!attribute [rw] start_hour_utc
    #   Hour of day in UTC (0-23 inclusive).
    #   @return [Integer]
    #
    # @!attribute [rw] end_hour_utc
    #   Hour of day in UTC (0-23 inclusive).
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/PutAgentUpgradeSettingsInput AWS API Documentation
    #
    class PutAgentUpgradeSettingsInput < Struct.new(
      :appliance_arn,
      :enable_auto_upgrade,
      :start_hour_utc,
      :end_hour_utc)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/PutAgentUpgradeSettingsOutput AWS API Documentation
    #
    class PutAgentUpgradeSettingsOutput < Aws::EmptyStructure; end

    # The specified resource was not found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for a resource provider, according to its type.
    #
    # @note ResourceProviderConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ResourceProviderConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ResourceProviderConfiguration corresponding to the set member.
    #
    # @!attribute [rw] mssql_server
    #   The configuration for a Microsoft SQL Server.
    #   @return [Types::ResourceProviderConfigurationForMssqlServer]
    #
    # @!attribute [rw] nas_share
    #   The configuration for a network-attached storage (NAS) share.
    #   @return [Types::ResourceProviderConfigurationForNasShare]
    #
    # @!attribute [rw] oracledb_server
    #   The configuration for an Oracle database server.
    #   @return [Types::ResourceProviderConfigurationForOracledbServer]
    #
    # @!attribute [rw] oracledb_cluster
    #   The configuration for an Oracle database cluster.
    #   @return [Types::ResourceProviderConfigurationForOracledbCluster]
    #
    # @!attribute [rw] server_host
    #   The configuration for a server host.
    #   @return [Types::ResourceProviderConfigurationForServerHost]
    #
    # @!attribute [rw] vmware_esxi
    #   The configuration for a VMware ESXi host.
    #   @return [Types::ResourceProviderConfigurationForVmwareEsxi]
    #
    # @!attribute [rw] vmware_vcenter
    #   The configuration for a VMware vCenter Server.
    #   @return [Types::ResourceProviderConfigurationForVmwareVcenter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfiguration AWS API Documentation
    #
    class ResourceProviderConfiguration < Struct.new(
      :mssql_server,
      :nas_share,
      :oracledb_server,
      :oracledb_cluster,
      :server_host,
      :vmware_esxi,
      :vmware_vcenter,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class MssqlServer < ResourceProviderConfiguration; end
      class NasShare < ResourceProviderConfiguration; end
      class OracledbServer < ResourceProviderConfiguration; end
      class OracledbCluster < ResourceProviderConfiguration; end
      class ServerHost < ResourceProviderConfiguration; end
      class VmwareEsxi < ResourceProviderConfiguration; end
      class VmwareVcenter < ResourceProviderConfiguration; end
      class Unknown < ResourceProviderConfiguration; end
    end

    # The configuration for a Microsoft SQL Server.
    #
    # @!attribute [rw] endpoint
    #   A network endpoint used to connect to a resource — can be an IP
    #   address, hostname, or FQDN. IPv6 addresses are unbracketed. Ports
    #   are not allowed. Max length of 253 as per RFC 1035.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfigurationForMssqlServer AWS API Documentation
    #
    class ResourceProviderConfigurationForMssqlServer < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for a network-attached storage (NAS) share.
    #
    # @!attribute [rw] share_path
    #   NAS share path (e.g., "10.0.0.1:/nfs\_share" or
    #   "//10.0.0.1/smb\_share").
    #   @return [String]
    #
    # @!attribute [rw] protocol
    #   The network protocol used to access the network-attached storage
    #   (NAS) share.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfigurationForNasShare AWS API Documentation
    #
    class ResourceProviderConfigurationForNasShare < Struct.new(
      :share_path,
      :protocol)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for an Oracle database cluster.
    #
    # @!attribute [rw] alternative_endpoint
    #   Alternative endpoint used if the SCAN endpoint is not directly
    #   reachable.
    #   @return [String]
    #
    # @!attribute [rw] endpoint
    #   SCAN endpoint used to connect to the cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfigurationForOracledbCluster AWS API Documentation
    #
    class ResourceProviderConfigurationForOracledbCluster < Struct.new(
      :alternative_endpoint,
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for an Oracle database server.
    #
    # @!attribute [rw] endpoint
    #   A network endpoint used to connect to a resource — can be an IP
    #   address, hostname, or FQDN. IPv6 addresses are unbracketed. Ports
    #   are not allowed. Max length of 253 as per RFC 1035.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfigurationForOracledbServer AWS API Documentation
    #
    class ResourceProviderConfigurationForOracledbServer < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for a server host.
    #
    # @!attribute [rw] endpoint
    #   A network endpoint used to connect to a resource — can be an IP
    #   address, hostname, or FQDN. IPv6 addresses are unbracketed. Ports
    #   are not allowed. Max length of 253 as per RFC 1035.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfigurationForServerHost AWS API Documentation
    #
    class ResourceProviderConfigurationForServerHost < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for a VMware ESXi host.
    #
    # @!attribute [rw] endpoint
    #   A network endpoint used to connect to a resource — can be an IP
    #   address, hostname, or FQDN. IPv6 addresses are unbracketed. Ports
    #   are not allowed. Max length of 253 as per RFC 1035.
    #   @return [String]
    #
    # @!attribute [rw] max_concurrent_streams_per_datastore
    #   Maximum number of concurrent backup streams per datastore.
    #   @return [Integer]
    #
    # @!attribute [rw] min_free_datastore_space_for_backup_percentage
    #   Minimum percentage of free datastore space required for a backup to
    #   proceed. Only one of percentage or GB may be passed.
    #   @return [Float]
    #
    # @!attribute [rw] min_free_datastore_space_for_backup_gb
    #   Minimum GB of free datastore space required for a backup to proceed.
    #   Only one of percentage or GB may be passed.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfigurationForVmwareEsxi AWS API Documentation
    #
    class ResourceProviderConfigurationForVmwareEsxi < Struct.new(
      :endpoint,
      :max_concurrent_streams_per_datastore,
      :min_free_datastore_space_for_backup_percentage,
      :min_free_datastore_space_for_backup_gb)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for a VMware vCenter Server.
    #
    # @!attribute [rw] endpoint
    #   A network endpoint used to connect to a resource — can be an IP
    #   address, hostname, or FQDN. IPv6 addresses are unbracketed. Ports
    #   are not allowed. Max length of 253 as per RFC 1035.
    #   @return [String]
    #
    # @!attribute [rw] max_concurrent_streams_per_datastore
    #   Maximum number of concurrent backup streams per datastore.
    #   @return [Integer]
    #
    # @!attribute [rw] min_free_datastore_space_for_backup_percentage
    #   Minimum percentage of free datastore space required for a backup to
    #   proceed. Only one of percentage or GB may be passed.
    #   @return [Float]
    #
    # @!attribute [rw] min_free_datastore_space_for_backup_gb
    #   Minimum GB of free datastore space required for a backup to proceed.
    #   Only one of percentage or GB may be passed.
    #   @return [Float]
    #
    # @!attribute [rw] max_concurrent_vm_backups
    #   Maximum number of VMs that can be backed up concurrently from a
    #   vCenter.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderConfigurationForVmwareVcenter AWS API Documentation
    #
    class ResourceProviderConfigurationForVmwareVcenter < Struct.new(
      :endpoint,
      :max_concurrent_streams_per_datastore,
      :min_free_datastore_space_for_backup_percentage,
      :min_free_datastore_space_for_backup_gb,
      :max_concurrent_vm_backups)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about a resource provider.
    #
    # @!attribute [rw] agent_compliance_status
    #   The compliance status of the resource provider's agent version.
    #   @return [String]
    #
    # @!attribute [rw] agent_upgrade_status
    #   The status of the resource provider's agent upgrade.
    #   @return [String]
    #
    # @!attribute [rw] agent_upgrade_status_message
    #   The message describing the status of the resource provider's agent
    #   upgrade.
    #   @return [String]
    #
    # @!attribute [rw] agent_version_current
    #   The current version of the resource provider's agent.
    #   @return [String]
    #
    # @!attribute [rw] agent_version_latest
    #   The latest version of the agent available for the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the resource provider was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_sync_started_at
    #   The date and time that the resource provider's most recent
    #   synchronization started.
    #   @return [Time]
    #
    # @!attribute [rw] last_sync_completed_at
    #   The date and time that the resource provider's most recent
    #   synchronization completed.
    #   @return [Time]
    #
    # @!attribute [rw] name
    #   The name of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The type of resource provider.
    #   @return [String]
    #
    # @!attribute [rw] secret_configuration_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    #   used to access the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The message describing the status of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time that the resource provider was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderListItem AWS API Documentation
    #
    class ResourceProviderListItem < Struct.new(
      :agent_compliance_status,
      :agent_upgrade_status,
      :agent_upgrade_status_message,
      :agent_version_current,
      :agent_version_latest,
      :appliance_arn,
      :arn,
      :created_at,
      :last_sync_started_at,
      :last_sync_completed_at,
      :name,
      :provider_type,
      :secret_configuration_arn,
      :status,
      :status_message,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a resource provider, according to its type.
    #
    # @note ResourceProviderMetadata is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ResourceProviderMetadata corresponding to the set member.
    #
    # @!attribute [rw] mssql_server
    #   The metadata for a Microsoft SQL Server.
    #   @return [Types::ResourceProviderMetadataForMssqlServer]
    #
    # @!attribute [rw] nas_share
    #   The metadata for a network-attached storage (NAS) share.
    #   @return [Types::ResourceProviderMetadataForNasShare]
    #
    # @!attribute [rw] oracledb_server
    #   The metadata for an Oracle database server.
    #   @return [Types::ResourceProviderMetadataForOracledbServer]
    #
    # @!attribute [rw] oracledb_cluster
    #   The metadata for an Oracle database cluster.
    #   @return [Types::ResourceProviderMetadataForOracledbCluster]
    #
    # @!attribute [rw] server_host
    #   The metadata for a server host.
    #   @return [Types::ResourceProviderMetadataForServerHost]
    #
    # @!attribute [rw] vmware_esxi
    #   The metadata for a VMware ESXi host.
    #   @return [Types::ResourceProviderMetadataForVmwareEsxi]
    #
    # @!attribute [rw] vmware_vcenter
    #   The metadata for a VMware vCenter Server.
    #   @return [Types::ResourceProviderMetadataForVmwareVcenter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadata AWS API Documentation
    #
    class ResourceProviderMetadata < Struct.new(
      :mssql_server,
      :nas_share,
      :oracledb_server,
      :oracledb_cluster,
      :server_host,
      :vmware_esxi,
      :vmware_vcenter,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class MssqlServer < ResourceProviderMetadata; end
      class NasShare < ResourceProviderMetadata; end
      class OracledbServer < ResourceProviderMetadata; end
      class OracledbCluster < ResourceProviderMetadata; end
      class ServerHost < ResourceProviderMetadata; end
      class VmwareEsxi < ResourceProviderMetadata; end
      class VmwareVcenter < ResourceProviderMetadata; end
      class Unknown < ResourceProviderMetadata; end
    end

    # Contains metadata about a Microsoft SQL Server.
    #
    # @!attribute [rw] database_count
    #   The number of databases on the resource provider.
    #   @return [Integer]
    #
    # @!attribute [rw] instance_count
    #   The number of Microsoft SQL Server instances on the resource
    #   provider.
    #   @return [Integer]
    #
    # @!attribute [rw] os_name
    #   The name of the operating system on the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] os_type
    #   The type of operating system on the resource provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadataForMssqlServer AWS API Documentation
    #
    class ResourceProviderMetadataForMssqlServer < Struct.new(
      :database_count,
      :instance_count,
      :os_name,
      :os_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a network-attached storage (NAS) share.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadataForNasShare AWS API Documentation
    #
    class ResourceProviderMetadataForNasShare < Aws::EmptyStructure; end

    # Contains metadata about an Oracle database cluster.
    #
    # @!attribute [rw] cluster_node_count
    #   The number of nodes in the Oracle database cluster.
    #   @return [Integer]
    #
    # @!attribute [rw] database_count
    #   The number of databases on the resource provider.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadataForOracledbCluster AWS API Documentation
    #
    class ResourceProviderMetadataForOracledbCluster < Struct.new(
      :cluster_node_count,
      :database_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about an Oracle database server.
    #
    # @!attribute [rw] database_count
    #   The number of databases on the resource provider.
    #   @return [Integer]
    #
    # @!attribute [rw] os_name
    #   The name of the operating system on the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] software_version
    #   The software version of the Oracle database.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadataForOracledbServer AWS API Documentation
    #
    class ResourceProviderMetadataForOracledbServer < Struct.new(
      :database_count,
      :os_name,
      :software_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a server host.
    #
    # @!attribute [rw] logical_size_in_bytes
    #   The logical size of the server host, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] os_name
    #   The name of the operating system on the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] os_type
    #   The type of operating system on the resource provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadataForServerHost AWS API Documentation
    #
    class ResourceProviderMetadataForServerHost < Struct.new(
      :logical_size_in_bytes,
      :os_name,
      :os_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a VMware ESXi host.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadataForVmwareEsxi AWS API Documentation
    #
    class ResourceProviderMetadataForVmwareEsxi < Aws::EmptyStructure; end

    # Contains metadata about a VMware vCenter Server.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceProviderMetadataForVmwareVcenter AWS API Documentation
    #
    class ResourceProviderMetadataForVmwareVcenter < Aws::EmptyStructure; end

    # The backup configuration for a resource target, according to its type.
    #
    # @note ResourceTargetConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ResourceTargetConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ResourceTargetConfiguration corresponding to the set member.
    #
    # @!attribute [rw] mssql_database
    #   The backup configuration for a Microsoft SQL Server database.
    #   @return [Types::ResourceTargetConfigurationForMssqlDatabase]
    #
    # @!attribute [rw] nas_filesystem
    #   The backup configuration for a network-attached storage (NAS)
    #   filesystem.
    #   @return [Types::ResourceTargetConfigurationForNasFilesystem]
    #
    # @!attribute [rw] oracledb_database
    #   The backup configuration for an Oracle database.
    #   @return [Types::ResourceTargetConfigurationForOracledbDatabase]
    #
    # @!attribute [rw] server_filesystem
    #   The backup configuration for a server filesystem.
    #   @return [Types::ResourceTargetConfigurationForServerFilesystem]
    #
    # @!attribute [rw] vmware_vm
    #   The backup configuration for a VMware virtual machine.
    #   @return [Types::ResourceTargetConfigurationForVmwareVm]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetConfiguration AWS API Documentation
    #
    class ResourceTargetConfiguration < Struct.new(
      :mssql_database,
      :nas_filesystem,
      :oracledb_database,
      :server_filesystem,
      :vmware_vm,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class MssqlDatabase < ResourceTargetConfiguration; end
      class NasFilesystem < ResourceTargetConfiguration; end
      class OracledbDatabase < ResourceTargetConfiguration; end
      class ServerFilesystem < ResourceTargetConfiguration; end
      class VmwareVm < ResourceTargetConfiguration; end
      class Unknown < ResourceTargetConfiguration; end
    end

    # The backup configuration for a Microsoft SQL Server database.
    #
    # @!attribute [rw] full_backup_after_days
    #   A required threshold, in days, that decides whether a backup job
    #   takes a full or an incremental backup. When an on-demand or
    #   scheduled backup job runs, the job takes a full backup if the
    #   target's most recent full backup is older than this many days;
    #   otherwise it takes an incremental backup, falling back to a full
    #   backup if an incremental is not possible.
    #   @return [Integer]
    #
    # @!attribute [rw] full_backup_after_schedule_expression
    #   An optional schedule expression that decides whether a backup job
    #   takes a full or an incremental backup. When a backup job runs, the
    #   job takes a full backup if none has been taken since the most recent
    #   point this expression matched. It is evaluated alongside
    #   `FullBackupAfterDays`; if either matches, a full backup is taken.
    #   This is not a backup schedule and does not start backup jobs. Only
    #   cron expressions are supported. Example: `cron(0 3 ? * SUN *)` for
    #   every Sunday at 03:00 UTC.
    #   @return [String]
    #
    # @!attribute [rw] backup_stream_count
    #   Number of parallel streams to use for the backup.
    #   @return [Integer]
    #
    # @!attribute [rw] is_copy_only_full
    #   Whether to take a copy-only backup, which does not disturb the
    #   normal backup sequence (it does not reset the differential base or
    #   truncate the transaction log). Used during migration from another
    #   backup solution.
    #   @return [Boolean]
    #
    # @!attribute [rw] log_backup_frequency_in_minutes
    #   If log backup is enabled, the frequency for log backup in minutes
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetConfigurationForMssqlDatabase AWS API Documentation
    #
    class ResourceTargetConfigurationForMssqlDatabase < Struct.new(
      :full_backup_after_days,
      :full_backup_after_schedule_expression,
      :backup_stream_count,
      :is_copy_only_full,
      :log_backup_frequency_in_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backup configuration for a network-attached storage (NAS)
    # filesystem.
    #
    # @!attribute [rw] allow_unencrypted_data_transfer
    #   Specifies whether unencrypted data transfer is allowed for the
    #   network-attached storage (NAS) filesystem.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetConfigurationForNasFilesystem AWS API Documentation
    #
    class ResourceTargetConfigurationForNasFilesystem < Struct.new(
      :allow_unencrypted_data_transfer)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backup configuration for an Oracle database.
    #
    # @!attribute [rw] full_backup_after_days
    #   A required threshold, in days, that decides whether a backup job
    #   takes a full or an incremental backup. When an on-demand or
    #   scheduled backup job runs, the job takes a full backup if the
    #   target's most recent full backup is older than this many days;
    #   otherwise it takes an incremental backup, falling back to a full
    #   backup if an incremental is not possible.
    #   @return [Integer]
    #
    # @!attribute [rw] full_backup_after_schedule_expression
    #   An optional schedule expression that decides whether a backup job
    #   takes a full or an incremental backup. When a backup job runs, the
    #   job takes a full backup if none has been taken since the most recent
    #   point this expression matched. It is evaluated alongside
    #   `FullBackupAfterDays`; if either matches, a full backup is taken.
    #   This is not a backup schedule and does not start backup jobs. Only
    #   cron expressions are supported. Example: `cron(0 3 ? * SUN *)` for
    #   every Sunday at 03:00 UTC.
    #   @return [String]
    #
    # @!attribute [rw] backup_channel_count
    #   The number of backup channels to use for the Oracle database.
    #   @return [Integer]
    #
    # @!attribute [rw] backup_node_host_name
    #   Hostname of the node to use as the backup leader.
    #   @return [String]
    #
    # @!attribute [rw] log_backup_frequency_in_minutes
    #   If log backup is enabled, the frequency for log backup in minutes
    #   @return [Integer]
    #
    # @!attribute [rw] log_retention_on_host_in_hours
    #   The log retention period for the host in hours.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetConfigurationForOracledbDatabase AWS API Documentation
    #
    class ResourceTargetConfigurationForOracledbDatabase < Struct.new(
      :full_backup_after_days,
      :full_backup_after_schedule_expression,
      :backup_channel_count,
      :backup_node_host_name,
      :log_backup_frequency_in_minutes,
      :log_retention_on_host_in_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backup configuration for a server filesystem.
    #
    # @!attribute [rw] backup_consistency
    #   Backup consistency behavior for a server filesystem backup.
    #   CRASH\_CONSISTENT\_* is only applicable to Windows servers.
    #   @return [String]
    #
    # @!attribute [rw] post_backup_script
    #   Script to run after a backup.
    #   @return [Types::ServerFilesystemPostBackupScript]
    #
    # @!attribute [rw] pre_backup_script
    #   Script to run before a backup.
    #   @return [Types::ServerFilesystemPreBackupScript]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetConfigurationForServerFilesystem AWS API Documentation
    #
    class ResourceTargetConfigurationForServerFilesystem < Struct.new(
      :backup_consistency,
      :post_backup_script,
      :pre_backup_script)
      SENSITIVE = [:post_backup_script, :pre_backup_script]
      include Aws::Structure
    end

    # The backup configuration for a VMware virtual machine.
    #
    # @!attribute [rw] backup_consistency
    #   The consistency behavior for the VMware virtual machine backup.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetConfigurationForVmwareVm AWS API Documentation
    #
    class ResourceTargetConfigurationForVmwareVm < Struct.new(
      :backup_consistency)
      SENSITIVE = []
      include Aws::Structure
    end

    # The default backup configurations for resource targets associated with
    # a resource provider, by target type.
    #
    # @!attribute [rw] mssql_database
    #   The default backup configuration for a Microsoft SQL Server
    #   database.
    #   @return [Types::ResourceTargetConfigurationForMssqlDatabase]
    #
    # @!attribute [rw] nas_filesystem
    #   The default backup configuration for a network-attached storage
    #   (NAS) filesystem.
    #   @return [Types::ResourceTargetConfigurationForNasFilesystem]
    #
    # @!attribute [rw] oracledb_database
    #   The default backup configuration for an Oracle database.
    #   @return [Types::ResourceTargetConfigurationForOracledbDatabase]
    #
    # @!attribute [rw] server_filesystem
    #   The default backup configuration for a server filesystem.
    #   @return [Types::ResourceTargetConfigurationForServerFilesystem]
    #
    # @!attribute [rw] vmware_vm
    #   The default backup configuration for a VMware virtual machine.
    #   @return [Types::ResourceTargetConfigurationForVmwareVm]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetConfigurations AWS API Documentation
    #
    class ResourceTargetConfigurations < Struct.new(
      :mssql_database,
      :nas_filesystem,
      :oracledb_database,
      :server_filesystem,
      :vmware_vm)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about a resource target.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the resource target was created.
    #   @return [Time]
    #
    # @!attribute [rw] external_identifier
    #   The identifier of the resource target in the external system.
    #   @return [String]
    #
    # @!attribute [rw] external_name
    #   The name of the resource target in the external system.
    #   @return [String]
    #
    # @!attribute [rw] last_synced_at
    #   The date and time that the resource target was last synchronized
    #   with its resource provider.
    #   @return [Time]
    #
    # @!attribute [rw] name
    #   The name of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] provider_arn
    #   The Amazon Resource Name (ARN) of the resource target's provider.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The type of resource provider.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The message describing the status of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] target_type
    #   The type of resource target.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time that the resource target was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetListItem AWS API Documentation
    #
    class ResourceTargetListItem < Struct.new(
      :arn,
      :created_at,
      :external_identifier,
      :external_name,
      :last_synced_at,
      :name,
      :provider_arn,
      :provider_type,
      :status,
      :status_message,
      :target_type,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a resource target, according to its type.
    #
    # @note ResourceTargetMetadata is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ResourceTargetMetadata corresponding to the set member.
    #
    # @!attribute [rw] mssql_database
    #   The metadata for a Microsoft SQL Server database.
    #   @return [Types::ResourceTargetMetadataForMssqlDatabase]
    #
    # @!attribute [rw] nas_filesystem
    #   The metadata for a network-attached storage (NAS) filesystem.
    #   @return [Types::ResourceTargetMetadataForNasFilesystem]
    #
    # @!attribute [rw] oracledb_database
    #   The metadata for an Oracle database.
    #   @return [Types::ResourceTargetMetadataForOracledbDatabase]
    #
    # @!attribute [rw] server_filesystem
    #   The metadata for a server filesystem.
    #   @return [Types::ResourceTargetMetadataForServerFilesystem]
    #
    # @!attribute [rw] vmware_vm
    #   The metadata for a VMware virtual machine.
    #   @return [Types::ResourceTargetMetadataForVmwareVm]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetMetadata AWS API Documentation
    #
    class ResourceTargetMetadata < Struct.new(
      :mssql_database,
      :nas_filesystem,
      :oracledb_database,
      :server_filesystem,
      :vmware_vm,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class MssqlDatabase < ResourceTargetMetadata; end
      class NasFilesystem < ResourceTargetMetadata; end
      class OracledbDatabase < ResourceTargetMetadata; end
      class ServerFilesystem < ResourceTargetMetadata; end
      class VmwareVm < ResourceTargetMetadata; end
      class Unknown < ResourceTargetMetadata; end
    end

    # Contains metadata about a Microsoft SQL Server database.
    #
    # @!attribute [rw] compatibility_level
    #   The compatibility level of the Microsoft SQL Server database.
    #   @return [String]
    #
    # @!attribute [rw] database_name
    #   The name of the database.
    #   @return [String]
    #
    # @!attribute [rw] database_identifier
    #   The identifier of the database.
    #   @return [String]
    #
    # @!attribute [rw] filestream_status
    #   The FILESTREAM status of the Microsoft SQL Server database.
    #   @return [String]
    #
    # @!attribute [rw] instance_name
    #   The name of the Microsoft SQL Server instance that contains the
    #   database.
    #   @return [String]
    #
    # @!attribute [rw] is_system_db
    #   Specifies whether the database is a system database.
    #   @return [Boolean]
    #
    # @!attribute [rw] logical_size_in_bytes
    #   The logical size of the database, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] recovery_model
    #   The recovery model of the Microsoft SQL Server database.
    #   @return [String]
    #
    # @!attribute [rw] software_version
    #   The software version of Microsoft SQL Server.
    #   @return [String]
    #
    # @!attribute [rw] transparent_data_encryption_enabled
    #   Specifies whether transparent data encryption is enabled for the
    #   database.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetMetadataForMssqlDatabase AWS API Documentation
    #
    class ResourceTargetMetadataForMssqlDatabase < Struct.new(
      :compatibility_level,
      :database_name,
      :database_identifier,
      :filestream_status,
      :instance_name,
      :is_system_db,
      :logical_size_in_bytes,
      :recovery_model,
      :software_version,
      :transparent_data_encryption_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a network-attached storage (NAS) filesystem.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetMetadataForNasFilesystem AWS API Documentation
    #
    class ResourceTargetMetadataForNasFilesystem < Aws::EmptyStructure; end

    # Contains metadata about an Oracle database.
    #
    # @!attribute [rw] database_name
    #   The name of the database.
    #   @return [String]
    #
    # @!attribute [rw] database_identifier
    #   The identifier of the database.
    #   @return [String]
    #
    # @!attribute [rw] logical_size_in_bytes
    #   The logical size of the database, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] software_version
    #   The software version of the Oracle database.
    #   @return [String]
    #
    # @!attribute [rw] transparent_data_encryption_enabled
    #   Specifies whether transparent data encryption is enabled for the
    #   database.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetMetadataForOracledbDatabase AWS API Documentation
    #
    class ResourceTargetMetadataForOracledbDatabase < Struct.new(
      :database_name,
      :database_identifier,
      :logical_size_in_bytes,
      :software_version,
      :transparent_data_encryption_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a server filesystem.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetMetadataForServerFilesystem AWS API Documentation
    #
    class ResourceTargetMetadataForServerFilesystem < Aws::EmptyStructure; end

    # Contains metadata about a VMware virtual machine.
    #
    # @!attribute [rw] guest_os_type
    #   The type of guest operating system on the virtual machine.
    #   @return [String]
    #
    # @!attribute [rw] ip_address
    #   The IP address of the virtual machine.
    #   @return [String]
    #
    # @!attribute [rw] logical_size_in_bytes
    #   The logical size of the virtual machine, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] resource_pool_path
    #   The path of the resource pool that contains the virtual machine.
    #   @return [String]
    #
    # @!attribute [rw] virtual_hardware_version
    #   The virtual hardware version of the virtual machine.
    #   @return [String]
    #
    # @!attribute [rw] vm_folder_path
    #   The path of the folder that contains the virtual machine.
    #   @return [String]
    #
    # @!attribute [rw] vm_name
    #   The name of the virtual machine.
    #   @return [String]
    #
    # @!attribute [rw] vm_mo_id
    #   VMware managed object ID (e.g., `host-1`, `vm-1`, etc.)
    #   @return [String]
    #
    # @!attribute [rw] vmware_tools_status
    #   The status of VMware Tools on the virtual machine.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ResourceTargetMetadataForVmwareVm AWS API Documentation
    #
    class ResourceTargetMetadataForVmwareVm < Struct.new(
      :guest_os_type,
      :ip_address,
      :logical_size_in_bytes,
      :resource_pool_path,
      :virtual_hardware_version,
      :vm_folder_path,
      :vm_name,
      :vm_mo_id,
      :vmware_tools_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Script to run after a backup.
    #
    # @!attribute [rw] script_params
    #   The parameters to pass to the backup script.
    #   @return [String]
    #
    # @!attribute [rw] script_path
    #   A relative path to a script within the `user_scripts` folder in the
    #   agent installation directory on the server.
    #   @return [String]
    #
    # @!attribute [rw] timeout_in_minutes
    #   The timeout for the backup script, in minutes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ServerFilesystemPostBackupScript AWS API Documentation
    #
    class ServerFilesystemPostBackupScript < Struct.new(
      :script_params,
      :script_path,
      :timeout_in_minutes)
      SENSITIVE = [:script_path]
      include Aws::Structure
    end

    # Script to run before a backup.
    #
    # @!attribute [rw] continue_backup_on_script_failure
    #   Specifies whether to continue the backup if the pre-backup script
    #   fails.
    #   @return [Boolean]
    #
    # @!attribute [rw] script_params
    #   The parameters to pass to the backup script.
    #   @return [String]
    #
    # @!attribute [rw] script_path
    #   A relative path to a script within the `user_scripts` folder in the
    #   agent installation directory on the server.
    #   @return [String]
    #
    # @!attribute [rw] timeout_in_minutes
    #   The timeout for the backup script, in minutes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ServerFilesystemPreBackupScript AWS API Documentation
    #
    class ServerFilesystemPreBackupScript < Struct.new(
      :continue_backup_on_script_failure,
      :script_params,
      :script_path,
      :timeout_in_minutes)
      SENSITIVE = [:script_path]
      include Aws::Structure
    end

    # The request would exceed a service quota.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Type of the resource that ResourceId identifies.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Identifier of the resource the quota is counted within. For a
    #   per-account quota, the account ID.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   Service code of the originating service.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :resource_type,
      :resource_id,
      :service_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backup configuration for a workload used to calculate appliance
    # sizing recommendations.
    #
    # @note SizingBackupConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] vmware_vm
    #   The backup configuration for a VMware virtual machine workload.
    #   @return [Types::SizingStandardBackupConfiguration]
    #
    # @!attribute [rw] mssql_database
    #   The backup configuration for a Microsoft SQL Server database
    #   workload.
    #   @return [Types::SizingDatabaseBackupConfiguration]
    #
    # @!attribute [rw] oracle_database
    #   The backup configuration for an Oracle database workload.
    #   @return [Types::SizingDatabaseBackupConfiguration]
    #
    # @!attribute [rw] nas
    #   The backup configuration for a network-attached storage (NAS)
    #   workload.
    #   @return [Types::SizingNasBackupConfiguration]
    #
    # @!attribute [rw] physical_server
    #   The backup configuration for a physical server workload.
    #   @return [Types::SizingStandardBackupConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/SizingBackupConfiguration AWS API Documentation
    #
    class SizingBackupConfiguration < Struct.new(
      :vmware_vm,
      :mssql_database,
      :oracle_database,
      :nas,
      :physical_server,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class VmwareVm < SizingBackupConfiguration; end
      class MssqlDatabase < SizingBackupConfiguration; end
      class OracleDatabase < SizingBackupConfiguration; end
      class Nas < SizingBackupConfiguration; end
      class PhysicalServer < SizingBackupConfiguration; end
      class Unknown < SizingBackupConfiguration; end
    end

    # Describes a backup rule used to calculate appliance sizing
    # recommendations.
    #
    # @!attribute [rw] frequency
    #   The interval between backups, in the units specified by
    #   `FrequencyUnit`. Specify `Frequency` and `FrequencyUnit` together.
    #   @return [Integer]
    #
    # @!attribute [rw] frequency_unit
    #   The unit of the backup frequency specified by `Frequency`.
    #   @return [String]
    #
    # @!attribute [rw] delete_after_days
    #   The backup retention period used in the sizing calculation, in days.
    #   @return [Integer]
    #
    # @!attribute [rw] enable_continuous_backup
    #   Specifies whether continuous backup is included in the sizing
    #   calculation.
    #   @return [Boolean]
    #
    # @!attribute [rw] log_backup_frequency_in_minutes
    #   The interval between log backups used in the sizing calculation, in
    #   minutes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/SizingBackupRule AWS API Documentation
    #
    class SizingBackupRule < Struct.new(
      :frequency,
      :frequency_unit,
      :delete_after_days,
      :enable_continuous_backup,
      :log_backup_frequency_in_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The database backup configuration used to calculate appliance sizing
    # recommendations.
    #
    # @!attribute [rw] backup_rules
    #   The backup rules used in the sizing calculation.
    #   @return [Array<Types::SizingBackupRule>]
    #
    # @!attribute [rw] full_backup_after_days
    #   The full backup threshold used in the sizing calculation, in days.
    #   @return [Integer]
    #
    # @!attribute [rw] log_change_rate_percent
    #   The amount of transaction log data that the database generates each
    #   day, as a percentage of the database size. Required when a backup
    #   rule has `EnableContinuousBackup` set to `true`, and not allowed
    #   otherwise.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/SizingDatabaseBackupConfiguration AWS API Documentation
    #
    class SizingDatabaseBackupConfiguration < Struct.new(
      :backup_rules,
      :full_backup_after_days,
      :log_change_rate_percent)
      SENSITIVE = []
      include Aws::Structure
    end

    # The network-attached storage (NAS) backup configuration used to
    # calculate appliance sizing recommendations.
    #
    # @!attribute [rw] data_profile
    #   The data profile of the network-attached storage (NAS) workload used
    #   in the sizing calculation.
    #   @return [String]
    #
    # @!attribute [rw] initial_file_count_in_millions
    #   The initial number of files in the network-attached storage (NAS)
    #   workload, in millions.
    #   @return [Float]
    #
    # @!attribute [rw] backup_rules
    #   The backup rules used in the sizing calculation.
    #   @return [Array<Types::SizingBackupRule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/SizingNasBackupConfiguration AWS API Documentation
    #
    class SizingNasBackupConfiguration < Struct.new(
      :data_profile,
      :initial_file_count_in_millions,
      :backup_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the recommended node count and storage capacity for one year
    # of a sizing projection.
    #
    # @!attribute [rw] year
    #   The year of the projection period that this projection describes,
    #   numbered from 1 to the value of `ProjectionYears`.
    #   @return [Integer]
    #
    # @!attribute [rw] required_node_count
    #   The recommended number of appliance nodes for the projection year.
    #   @return [Integer]
    #
    # @!attribute [rw] data_storage_size_ti_b_per_node
    #   The recommended data storage capacity per node, in tebibytes (TiB).
    #   @return [Float]
    #
    # @!attribute [rw] metadata_storage_size_ti_b_per_node
    #   The recommended metadata storage capacity per node, in tebibytes
    #   (TiB).
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/SizingProjection AWS API Documentation
    #
    class SizingProjection < Struct.new(
      :year,
      :required_node_count,
      :data_storage_size_ti_b_per_node,
      :metadata_storage_size_ti_b_per_node)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backup configuration for a virtual machine or physical server
    # workload used for appliance sizing.
    #
    # @!attribute [rw] backup_rules
    #   The backup rules used in the sizing calculation.
    #   @return [Array<Types::SizingBackupRule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/SizingStandardBackupConfiguration AWS API Documentation
    #
    class SizingStandardBackupConfiguration < Struct.new(
      :backup_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a workload used to calculate appliance sizing
    # recommendations.
    #
    # @!attribute [rw] initial_size_ti_b
    #   The initial size of the workload, in tebibytes (TiB).
    #   @return [Float]
    #
    # @!attribute [rw] change_rate_percent
    #   The percentage of the workload's data that changes each day.
    #   @return [Float]
    #
    # @!attribute [rw] annual_growth_rate_percent
    #   The annual growth rate of the workload, as a percentage.
    #   @return [Float]
    #
    # @!attribute [rw] completion_window_minutes
    #   The backup completion window for the workload, in minutes.
    #   @return [Integer]
    #
    # @!attribute [rw] enable_copy_to_cloud
    #   Specifies whether copying backups to the cloud is included in the
    #   sizing calculation.
    #   @return [Boolean]
    #
    # @!attribute [rw] backup_configuration
    #   The backup configuration for the workload used in the sizing
    #   calculation.
    #   @return [Types::SizingBackupConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/SizingWorkload AWS API Documentation
    #
    class SizingWorkload < Struct.new(
      :initial_size_ti_b,
      :change_rate_percent,
      :annual_growth_rate_percent,
      :completion_window_minutes,
      :enable_copy_to_cloud,
      :backup_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderAgentUpgradeInput AWS API Documentation
    #
    class StartResourceProviderAgentUpgradeInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] upgrade_started_at
    #   The date and time that the resource provider's agent upgrade
    #   started.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderAgentUpgradeOutput AWS API Documentation
    #
    class StartResourceProviderAgentUpgradeOutput < Struct.new(
      :upgrade_started_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] destination_appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance to which the
    #   resource provider is migrated.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderMigrationInput AWS API Documentation
    #
    class StartResourceProviderMigrationInput < Struct.new(
      :arn,
      :destination_appliance_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] migration_started_at
    #   The date and time that migration of the resource provider started.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderMigrationOutput AWS API Documentation
    #
    class StartResourceProviderMigrationOutput < Struct.new(
      :migration_started_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderSyncInput AWS API Documentation
    #
    class StartResourceProviderSyncInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sync_started_at
    #   The date and time that synchronization of the resource provider's
    #   resource targets started.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/StartResourceProviderSyncOutput AWS API Documentation
    #
    class StartResourceProviderSyncOutput < Struct.new(
      :sync_started_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add or update on the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # The request was denied because the request rate is too high.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to remove from the resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_name
    #   The name of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_iam_role_arn
    #   The Amazon Resource Name (ARN) of the AWS Identity and Access
    #   Management (IAM) role used by the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_fault_tolerance
    #   The number of node failures that the appliance can tolerate.
    #   @return [Integer]
    #
    # @!attribute [rw] network_configuration
    #   The network configuration of the appliance.
    #   @return [Types::ApplianceNetworkConfigurationForUpdate]
    #
    # @!attribute [rw] appliance_operation_mode
    #   The operation mode of the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateApplianceInput AWS API Documentation
    #
    class UpdateApplianceInput < Struct.new(
      :appliance_arn,
      :appliance_name,
      :appliance_iam_role_arn,
      :node_fault_tolerance,
      :network_configuration,
      :appliance_operation_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_name
    #   The name of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] appliance_operation_mode
    #   The operation mode of the appliance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateApplianceOutput AWS API Documentation
    #
    class UpdateApplianceOutput < Struct.new(
      :appliance_arn,
      :appliance_name,
      :appliance_operation_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   The configuration of the resource provider.
    #   @return [Types::ResourceProviderConfiguration]
    #
    # @!attribute [rw] secret_configuration_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    #   used to access the resource provider.
    #   @return [String]
    #
    # @!attribute [rw] target_configuration
    #   The default backup configurations for the resource provider's
    #   resource targets, by target type.
    #   @return [Types::ResourceTargetConfigurations]
    #
    # @!attribute [rw] target_tags_on_create
    #   The tags to apply when the resource provider's resource targets are
    #   created.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] target_tag_keys_to_sync
    #   The tag keys whose values are synchronized from external resources
    #   to their resource targets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] auto_delete_not_found_targets_after_days
    #   The number of days after which resource targets with a status of
    #   `NOT_FOUND` are automatically deleted. Specify `-1` to disable
    #   automatic deletion.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateResourceProviderInput AWS API Documentation
    #
    class UpdateResourceProviderInput < Struct.new(
      :arn,
      :name,
      :provider_configuration,
      :secret_configuration_arn,
      :target_configuration,
      :target_tags_on_create,
      :target_tag_keys_to_sync,
      :auto_delete_not_found_targets_after_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateResourceProviderOutput AWS API Documentation
    #
    class UpdateResourceProviderOutput < Aws::EmptyStructure; end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource target.
    #   @return [String]
    #
    # @!attribute [rw] target_configuration
    #   The backup configuration for the resource target.
    #   @return [Types::ResourceTargetConfiguration]
    #
    # @!attribute [rw] target_configuration_source
    #   The source of the resource target's backup configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateResourceTargetInput AWS API Documentation
    #
    class UpdateResourceTargetInput < Struct.new(
      :arn,
      :name,
      :target_configuration,
      :target_configuration_source)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/UpdateResourceTargetOutput AWS API Documentation
    #
    class UpdateResourceTargetOutput < Aws::EmptyStructure; end

    # The request contains invalid parameters.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the management status of a verified appliance node.
    #
    # @!attribute [rw] node_arn
    #   The Amazon Resource Name (ARN) of the appliance node.
    #   @return [String]
    #
    # @!attribute [rw] node_management_status
    #   The management status of the appliance node.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/VerifiedApplianceNodeListMember AWS API Documentation
    #
    class VerifiedApplianceNodeListMember < Struct.new(
      :node_arn,
      :node_management_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] appliance_arn
    #   The Amazon Resource Name (ARN) of the appliance.
    #   @return [String]
    #
    # @!attribute [rw] node_arns
    #   The Amazon Resource Names (ARNs) of the appliance nodes to verify.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/VerifyNodesInput AWS API Documentation
    #
    class VerifyNodesInput < Struct.new(
      :appliance_arn,
      :node_arns)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] verified_nodes
    #   The verification results for the specified appliance nodes.
    #   @return [Array<Types::VerifiedApplianceNodeListMember>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/backup-external-2026-01-01/VerifyNodesOutput AWS API Documentation
    #
    class VerifyNodesOutput < Struct.new(
      :verified_nodes)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

