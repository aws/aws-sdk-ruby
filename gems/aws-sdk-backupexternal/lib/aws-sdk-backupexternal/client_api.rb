# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::BackupExternal
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AgentPlatform = Shapes::StringShape.new(name: 'AgentPlatform')
    ApplianceArn = Shapes::StringShape.new(name: 'ApplianceArn')
    ApplianceEnvironmentType = Shapes::StringShape.new(name: 'ApplianceEnvironmentType')
    ApplianceHealthStatus = Shapes::StringShape.new(name: 'ApplianceHealthStatus')
    ApplianceListMember = Shapes::StructureShape.new(name: 'ApplianceListMember')
    ApplianceListMemberList = Shapes::ListShape.new(name: 'ApplianceListMemberList')
    ApplianceManagementStatus = Shapes::StringShape.new(name: 'ApplianceManagementStatus')
    ApplianceNetworkConfigurationForCreate = Shapes::StructureShape.new(name: 'ApplianceNetworkConfigurationForCreate')
    ApplianceNetworkConfigurationForGetAppliance = Shapes::StructureShape.new(name: 'ApplianceNetworkConfigurationForGetAppliance')
    ApplianceNetworkConfigurationForUpdate = Shapes::StructureShape.new(name: 'ApplianceNetworkConfigurationForUpdate')
    ApplianceNodeListMember = Shapes::StructureShape.new(name: 'ApplianceNodeListMember')
    ApplianceNodeListMemberList = Shapes::ListShape.new(name: 'ApplianceNodeListMemberList')
    ApplianceOperationMode = Shapes::StringShape.new(name: 'ApplianceOperationMode')
    ApplianceOperationModeForUpdate = Shapes::StringShape.new(name: 'ApplianceOperationModeForUpdate')
    AssociateDiskInput = Shapes::StructureShape.new(name: 'AssociateDiskInput')
    AssociateDiskOutput = Shapes::StructureShape.new(name: 'AssociateDiskOutput')
    AwsTagMap = Shapes::MapShape.new(name: 'AwsTagMap')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    CreateApplianceInput = Shapes::StructureShape.new(name: 'CreateApplianceInput')
    CreateApplianceOutput = Shapes::StructureShape.new(name: 'CreateApplianceOutput')
    CreateResourceProviderInput = Shapes::StructureShape.new(name: 'CreateResourceProviderInput')
    CreateResourceProviderInputAutoDeleteNotFoundTargetsAfterDaysInteger = Shapes::IntegerShape.new(name: 'CreateResourceProviderInputAutoDeleteNotFoundTargetsAfterDaysInteger')
    CreateResourceProviderOutput = Shapes::StructureShape.new(name: 'CreateResourceProviderOutput')
    DeleteApplianceInput = Shapes::StructureShape.new(name: 'DeleteApplianceInput')
    DeleteApplianceOutput = Shapes::StructureShape.new(name: 'DeleteApplianceOutput')
    DeleteNodeInput = Shapes::StructureShape.new(name: 'DeleteNodeInput')
    DeleteNodeOutput = Shapes::StructureShape.new(name: 'DeleteNodeOutput')
    DeleteResourceProviderInput = Shapes::StructureShape.new(name: 'DeleteResourceProviderInput')
    DeleteResourceProviderOutput = Shapes::StructureShape.new(name: 'DeleteResourceProviderOutput')
    DeleteResourceTargetInput = Shapes::StructureShape.new(name: 'DeleteResourceTargetInput')
    DeleteResourceTargetOutput = Shapes::StructureShape.new(name: 'DeleteResourceTargetOutput')
    DiskStatus = Shapes::StringShape.new(name: 'DiskStatus')
    DiskSummaryList = Shapes::ListShape.new(name: 'DiskSummaryList')
    DiskType = Shapes::StringShape.new(name: 'DiskType')
    Double = Shapes::FloatShape.new(name: 'Double')
    Endpoint = Shapes::StringShape.new(name: 'Endpoint')
    GetActivationCredentialsInput = Shapes::StructureShape.new(name: 'GetActivationCredentialsInput')
    GetActivationCredentialsOutput = Shapes::StructureShape.new(name: 'GetActivationCredentialsOutput')
    GetAgentDownloadInput = Shapes::StructureShape.new(name: 'GetAgentDownloadInput')
    GetAgentDownloadOutput = Shapes::StructureShape.new(name: 'GetAgentDownloadOutput')
    GetAgentUpgradeSettingsInput = Shapes::StructureShape.new(name: 'GetAgentUpgradeSettingsInput')
    GetAgentUpgradeSettingsOutput = Shapes::StructureShape.new(name: 'GetAgentUpgradeSettingsOutput')
    GetApplianceInput = Shapes::StructureShape.new(name: 'GetApplianceInput')
    GetApplianceOutput = Shapes::StructureShape.new(name: 'GetApplianceOutput')
    GetApplianceSizingRecommendationInput = Shapes::StructureShape.new(name: 'GetApplianceSizingRecommendationInput')
    GetApplianceSizingRecommendationInputNodeFaultToleranceInteger = Shapes::IntegerShape.new(name: 'GetApplianceSizingRecommendationInputNodeFaultToleranceInteger')
    GetApplianceSizingRecommendationInputProjectionYearsInteger = Shapes::IntegerShape.new(name: 'GetApplianceSizingRecommendationInputProjectionYearsInteger')
    GetApplianceSizingRecommendationOutput = Shapes::StructureShape.new(name: 'GetApplianceSizingRecommendationOutput')
    GetNodeInput = Shapes::StructureShape.new(name: 'GetNodeInput')
    GetNodeOutput = Shapes::StructureShape.new(name: 'GetNodeOutput')
    GetResourceProviderInput = Shapes::StructureShape.new(name: 'GetResourceProviderInput')
    GetResourceProviderOutput = Shapes::StructureShape.new(name: 'GetResourceProviderOutput')
    GetResourceTargetInput = Shapes::StructureShape.new(name: 'GetResourceTargetInput')
    GetResourceTargetOutput = Shapes::StructureShape.new(name: 'GetResourceTargetOutput')
    HostName = Shapes::StringShape.new(name: 'HostName')
    HourOfDayUtc = Shapes::IntegerShape.new(name: 'HourOfDayUtc')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    ListAppliancesInput = Shapes::StructureShape.new(name: 'ListAppliancesInput')
    ListAppliancesInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListAppliancesInputMaxResultsInteger')
    ListAppliancesOutput = Shapes::StructureShape.new(name: 'ListAppliancesOutput')
    ListDisksDiskSummary = Shapes::StructureShape.new(name: 'ListDisksDiskSummary')
    ListDisksInput = Shapes::StructureShape.new(name: 'ListDisksInput')
    ListDisksOutput = Shapes::StructureShape.new(name: 'ListDisksOutput')
    ListNodesInput = Shapes::StructureShape.new(name: 'ListNodesInput')
    ListNodesInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListNodesInputMaxResultsInteger')
    ListNodesOutput = Shapes::StructureShape.new(name: 'ListNodesOutput')
    ListResourceProvidersInput = Shapes::StructureShape.new(name: 'ListResourceProvidersInput')
    ListResourceProvidersInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListResourceProvidersInputMaxResultsInteger')
    ListResourceProvidersOutput = Shapes::StructureShape.new(name: 'ListResourceProvidersOutput')
    ListResourceTargetsInput = Shapes::StructureShape.new(name: 'ListResourceTargetsInput')
    ListResourceTargetsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListResourceTargetsInputMaxResultsInteger')
    ListResourceTargetsOutput = Shapes::StructureShape.new(name: 'ListResourceTargetsOutput')
    ListTagsInput = Shapes::StructureShape.new(name: 'ListTagsInput')
    ListTagsOutput = Shapes::StructureShape.new(name: 'ListTagsOutput')
    Long = Shapes::IntegerShape.new(name: 'Long')
    MoId = Shapes::StringShape.new(name: 'MoId')
    MssqlDatabaseRecoveryModel = Shapes::StringShape.new(name: 'MssqlDatabaseRecoveryModel')
    NasProtocol = Shapes::StringShape.new(name: 'NasProtocol')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    NodeArn = Shapes::StringShape.new(name: 'NodeArn')
    NodeArnList = Shapes::ListShape.new(name: 'NodeArnList')
    NodeHealthStatus = Shapes::StringShape.new(name: 'NodeHealthStatus')
    NodeManagementStatus = Shapes::StringShape.new(name: 'NodeManagementStatus')
    Notification = Shapes::StructureShape.new(name: 'Notification')
    NotificationList = Shapes::ListShape.new(name: 'NotificationList')
    NotificationMessageString = Shapes::StringShape.new(name: 'NotificationMessageString')
    PutAgentUpgradeSettingsInput = Shapes::StructureShape.new(name: 'PutAgentUpgradeSettingsInput')
    PutAgentUpgradeSettingsOutput = Shapes::StructureShape.new(name: 'PutAgentUpgradeSettingsOutput')
    ResourceName = Shapes::StringShape.new(name: 'ResourceName')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceProviderAgentComplianceStatus = Shapes::StringShape.new(name: 'ResourceProviderAgentComplianceStatus')
    ResourceProviderAgentUpgradeStatus = Shapes::StringShape.new(name: 'ResourceProviderAgentUpgradeStatus')
    ResourceProviderArn = Shapes::StringShape.new(name: 'ResourceProviderArn')
    ResourceProviderConfiguration = Shapes::UnionShape.new(name: 'ResourceProviderConfiguration')
    ResourceProviderConfigurationForMssqlServer = Shapes::StructureShape.new(name: 'ResourceProviderConfigurationForMssqlServer')
    ResourceProviderConfigurationForNasShare = Shapes::StructureShape.new(name: 'ResourceProviderConfigurationForNasShare')
    ResourceProviderConfigurationForNasShareSharePathString = Shapes::StringShape.new(name: 'ResourceProviderConfigurationForNasShareSharePathString')
    ResourceProviderConfigurationForOracledbCluster = Shapes::StructureShape.new(name: 'ResourceProviderConfigurationForOracledbCluster')
    ResourceProviderConfigurationForOracledbServer = Shapes::StructureShape.new(name: 'ResourceProviderConfigurationForOracledbServer')
    ResourceProviderConfigurationForServerHost = Shapes::StructureShape.new(name: 'ResourceProviderConfigurationForServerHost')
    ResourceProviderConfigurationForVmwareEsxi = Shapes::StructureShape.new(name: 'ResourceProviderConfigurationForVmwareEsxi')
    ResourceProviderConfigurationForVmwareEsxiMaxConcurrentStreamsPerDatastoreInteger = Shapes::IntegerShape.new(name: 'ResourceProviderConfigurationForVmwareEsxiMaxConcurrentStreamsPerDatastoreInteger')
    ResourceProviderConfigurationForVmwareEsxiMinFreeDatastoreSpaceForBackupGBDouble = Shapes::FloatShape.new(name: 'ResourceProviderConfigurationForVmwareEsxiMinFreeDatastoreSpaceForBackupGBDouble')
    ResourceProviderConfigurationForVmwareEsxiMinFreeDatastoreSpaceForBackupPercentageDouble = Shapes::FloatShape.new(name: 'ResourceProviderConfigurationForVmwareEsxiMinFreeDatastoreSpaceForBackupPercentageDouble')
    ResourceProviderConfigurationForVmwareVcenter = Shapes::StructureShape.new(name: 'ResourceProviderConfigurationForVmwareVcenter')
    ResourceProviderConfigurationForVmwareVcenterMaxConcurrentStreamsPerDatastoreInteger = Shapes::IntegerShape.new(name: 'ResourceProviderConfigurationForVmwareVcenterMaxConcurrentStreamsPerDatastoreInteger')
    ResourceProviderConfigurationForVmwareVcenterMaxConcurrentVmBackupsInteger = Shapes::IntegerShape.new(name: 'ResourceProviderConfigurationForVmwareVcenterMaxConcurrentVmBackupsInteger')
    ResourceProviderConfigurationForVmwareVcenterMinFreeDatastoreSpaceForBackupGBDouble = Shapes::FloatShape.new(name: 'ResourceProviderConfigurationForVmwareVcenterMinFreeDatastoreSpaceForBackupGBDouble')
    ResourceProviderConfigurationForVmwareVcenterMinFreeDatastoreSpaceForBackupPercentageDouble = Shapes::FloatShape.new(name: 'ResourceProviderConfigurationForVmwareVcenterMinFreeDatastoreSpaceForBackupPercentageDouble')
    ResourceProviderList = Shapes::ListShape.new(name: 'ResourceProviderList')
    ResourceProviderListItem = Shapes::StructureShape.new(name: 'ResourceProviderListItem')
    ResourceProviderMetadata = Shapes::UnionShape.new(name: 'ResourceProviderMetadata')
    ResourceProviderMetadataForMssqlServer = Shapes::StructureShape.new(name: 'ResourceProviderMetadataForMssqlServer')
    ResourceProviderMetadataForMssqlServerInstanceCountInteger = Shapes::IntegerShape.new(name: 'ResourceProviderMetadataForMssqlServerInstanceCountInteger')
    ResourceProviderMetadataForNasShare = Shapes::StructureShape.new(name: 'ResourceProviderMetadataForNasShare')
    ResourceProviderMetadataForOracledbCluster = Shapes::StructureShape.new(name: 'ResourceProviderMetadataForOracledbCluster')
    ResourceProviderMetadataForOracledbServer = Shapes::StructureShape.new(name: 'ResourceProviderMetadataForOracledbServer')
    ResourceProviderMetadataForServerHost = Shapes::StructureShape.new(name: 'ResourceProviderMetadataForServerHost')
    ResourceProviderMetadataForVmwareEsxi = Shapes::StructureShape.new(name: 'ResourceProviderMetadataForVmwareEsxi')
    ResourceProviderMetadataForVmwareVcenter = Shapes::StructureShape.new(name: 'ResourceProviderMetadataForVmwareVcenter')
    ResourceProviderStatus = Shapes::StringShape.new(name: 'ResourceProviderStatus')
    ResourceProviderType = Shapes::StringShape.new(name: 'ResourceProviderType')
    ResourceTargetArn = Shapes::StringShape.new(name: 'ResourceTargetArn')
    ResourceTargetConfiguration = Shapes::UnionShape.new(name: 'ResourceTargetConfiguration')
    ResourceTargetConfigurationForMssqlDatabase = Shapes::StructureShape.new(name: 'ResourceTargetConfigurationForMssqlDatabase')
    ResourceTargetConfigurationForMssqlDatabaseBackupStreamCountInteger = Shapes::IntegerShape.new(name: 'ResourceTargetConfigurationForMssqlDatabaseBackupStreamCountInteger')
    ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterDaysInteger = Shapes::IntegerShape.new(name: 'ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterDaysInteger')
    ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterScheduleExpressionString = Shapes::StringShape.new(name: 'ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterScheduleExpressionString')
    ResourceTargetConfigurationForMssqlDatabaseLogBackupFrequencyInMinutesInteger = Shapes::IntegerShape.new(name: 'ResourceTargetConfigurationForMssqlDatabaseLogBackupFrequencyInMinutesInteger')
    ResourceTargetConfigurationForNasFilesystem = Shapes::StructureShape.new(name: 'ResourceTargetConfigurationForNasFilesystem')
    ResourceTargetConfigurationForOracledbDatabase = Shapes::StructureShape.new(name: 'ResourceTargetConfigurationForOracledbDatabase')
    ResourceTargetConfigurationForOracledbDatabaseBackupChannelCountInteger = Shapes::IntegerShape.new(name: 'ResourceTargetConfigurationForOracledbDatabaseBackupChannelCountInteger')
    ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterDaysInteger = Shapes::IntegerShape.new(name: 'ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterDaysInteger')
    ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterScheduleExpressionString = Shapes::StringShape.new(name: 'ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterScheduleExpressionString')
    ResourceTargetConfigurationForOracledbDatabaseLogBackupFrequencyInMinutesInteger = Shapes::IntegerShape.new(name: 'ResourceTargetConfigurationForOracledbDatabaseLogBackupFrequencyInMinutesInteger')
    ResourceTargetConfigurationForOracledbDatabaseLogRetentionOnHostInHoursInteger = Shapes::IntegerShape.new(name: 'ResourceTargetConfigurationForOracledbDatabaseLogRetentionOnHostInHoursInteger')
    ResourceTargetConfigurationForServerFilesystem = Shapes::StructureShape.new(name: 'ResourceTargetConfigurationForServerFilesystem')
    ResourceTargetConfigurationForVmwareVm = Shapes::StructureShape.new(name: 'ResourceTargetConfigurationForVmwareVm')
    ResourceTargetConfigurationSource = Shapes::StringShape.new(name: 'ResourceTargetConfigurationSource')
    ResourceTargetConfigurations = Shapes::StructureShape.new(name: 'ResourceTargetConfigurations')
    ResourceTargetList = Shapes::ListShape.new(name: 'ResourceTargetList')
    ResourceTargetListItem = Shapes::StructureShape.new(name: 'ResourceTargetListItem')
    ResourceTargetMetadata = Shapes::UnionShape.new(name: 'ResourceTargetMetadata')
    ResourceTargetMetadataForMssqlDatabase = Shapes::StructureShape.new(name: 'ResourceTargetMetadataForMssqlDatabase')
    ResourceTargetMetadataForNasFilesystem = Shapes::StructureShape.new(name: 'ResourceTargetMetadataForNasFilesystem')
    ResourceTargetMetadataForOracledbDatabase = Shapes::StructureShape.new(name: 'ResourceTargetMetadataForOracledbDatabase')
    ResourceTargetMetadataForServerFilesystem = Shapes::StructureShape.new(name: 'ResourceTargetMetadataForServerFilesystem')
    ResourceTargetMetadataForVmwareVm = Shapes::StructureShape.new(name: 'ResourceTargetMetadataForVmwareVm')
    ResourceTargetStatus = Shapes::StringShape.new(name: 'ResourceTargetStatus')
    ResourceTargetTagKeyToSync = Shapes::StringShape.new(name: 'ResourceTargetTagKeyToSync')
    ResourceTargetTagKeyToSyncList = Shapes::ListShape.new(name: 'ResourceTargetTagKeyToSyncList')
    ResourceTargetTagsOnCreate = Shapes::MapShape.new(name: 'ResourceTargetTagsOnCreate')
    ResourceTargetType = Shapes::StringShape.new(name: 'ResourceTargetType')
    RoleArn = Shapes::StringShape.new(name: 'RoleArn')
    SecretConfigurationArn = Shapes::StringShape.new(name: 'SecretConfigurationArn')
    SensitiveString = Shapes::StringShape.new(name: 'SensitiveString')
    ServerFilesystemBackupConsistency = Shapes::StringShape.new(name: 'ServerFilesystemBackupConsistency')
    ServerFilesystemBackupScriptPath = Shapes::StringShape.new(name: 'ServerFilesystemBackupScriptPath')
    ServerFilesystemPostBackupScript = Shapes::StructureShape.new(name: 'ServerFilesystemPostBackupScript')
    ServerFilesystemPostBackupScriptTimeoutInMinutesInteger = Shapes::IntegerShape.new(name: 'ServerFilesystemPostBackupScriptTimeoutInMinutesInteger')
    ServerFilesystemPreBackupScript = Shapes::StructureShape.new(name: 'ServerFilesystemPreBackupScript')
    ServerFilesystemPreBackupScriptTimeoutInMinutesInteger = Shapes::IntegerShape.new(name: 'ServerFilesystemPreBackupScriptTimeoutInMinutesInteger')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    ServiceQuotaResourceType = Shapes::StringShape.new(name: 'ServiceQuotaResourceType')
    SizingBackupConfiguration = Shapes::UnionShape.new(name: 'SizingBackupConfiguration')
    SizingBackupRule = Shapes::StructureShape.new(name: 'SizingBackupRule')
    SizingBackupRuleDeleteAfterDaysLong = Shapes::IntegerShape.new(name: 'SizingBackupRuleDeleteAfterDaysLong')
    SizingBackupRuleFrequencyInteger = Shapes::IntegerShape.new(name: 'SizingBackupRuleFrequencyInteger')
    SizingBackupRuleLogBackupFrequencyInMinutesInteger = Shapes::IntegerShape.new(name: 'SizingBackupRuleLogBackupFrequencyInMinutesInteger')
    SizingDatabaseBackupConfiguration = Shapes::StructureShape.new(name: 'SizingDatabaseBackupConfiguration')
    SizingDatabaseBackupConfigurationBackupRulesList = Shapes::ListShape.new(name: 'SizingDatabaseBackupConfigurationBackupRulesList')
    SizingDatabaseBackupConfigurationFullBackupAfterDaysInteger = Shapes::IntegerShape.new(name: 'SizingDatabaseBackupConfigurationFullBackupAfterDaysInteger')
    SizingDatabaseBackupConfigurationLogChangeRatePercentDouble = Shapes::FloatShape.new(name: 'SizingDatabaseBackupConfigurationLogChangeRatePercentDouble')
    SizingIntervalUnit = Shapes::StringShape.new(name: 'SizingIntervalUnit')
    SizingNasBackupConfiguration = Shapes::StructureShape.new(name: 'SizingNasBackupConfiguration')
    SizingNasBackupConfigurationBackupRulesList = Shapes::ListShape.new(name: 'SizingNasBackupConfigurationBackupRulesList')
    SizingNasBackupConfigurationInitialFileCountInMillionsDouble = Shapes::FloatShape.new(name: 'SizingNasBackupConfigurationInitialFileCountInMillionsDouble')
    SizingNasDataProfile = Shapes::StringShape.new(name: 'SizingNasDataProfile')
    SizingNodeType = Shapes::StringShape.new(name: 'SizingNodeType')
    SizingProjection = Shapes::StructureShape.new(name: 'SizingProjection')
    SizingProjectionList = Shapes::ListShape.new(name: 'SizingProjectionList')
    SizingStandardBackupConfiguration = Shapes::StructureShape.new(name: 'SizingStandardBackupConfiguration')
    SizingStandardBackupConfigurationBackupRulesList = Shapes::ListShape.new(name: 'SizingStandardBackupConfigurationBackupRulesList')
    SizingWorkload = Shapes::StructureShape.new(name: 'SizingWorkload')
    SizingWorkloadAnnualGrowthRatePercentDouble = Shapes::FloatShape.new(name: 'SizingWorkloadAnnualGrowthRatePercentDouble')
    SizingWorkloadChangeRatePercentDouble = Shapes::FloatShape.new(name: 'SizingWorkloadChangeRatePercentDouble')
    SizingWorkloadCompletionWindowMinutesInteger = Shapes::IntegerShape.new(name: 'SizingWorkloadCompletionWindowMinutesInteger')
    SizingWorkloadInitialSizeTiBDouble = Shapes::FloatShape.new(name: 'SizingWorkloadInitialSizeTiBDouble')
    SizingWorkloadList = Shapes::ListShape.new(name: 'SizingWorkloadList')
    StartResourceProviderAgentUpgradeInput = Shapes::StructureShape.new(name: 'StartResourceProviderAgentUpgradeInput')
    StartResourceProviderAgentUpgradeOutput = Shapes::StructureShape.new(name: 'StartResourceProviderAgentUpgradeOutput')
    StartResourceProviderMigrationInput = Shapes::StructureShape.new(name: 'StartResourceProviderMigrationInput')
    StartResourceProviderMigrationOutput = Shapes::StructureShape.new(name: 'StartResourceProviderMigrationOutput')
    StartResourceProviderSyncInput = Shapes::StructureShape.new(name: 'StartResourceProviderSyncInput')
    StartResourceProviderSyncOutput = Shapes::StructureShape.new(name: 'StartResourceProviderSyncOutput')
    String = Shapes::StringShape.new(name: 'String')
    StringList = Shapes::ListShape.new(name: 'StringList')
    StringMax256 = Shapes::StringShape.new(name: 'StringMax256')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagResourceInput = Shapes::StructureShape.new(name: 'TagResourceInput')
    TagResourceOutput = Shapes::StructureShape.new(name: 'TagResourceOutput')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TaggableResourceArn = Shapes::StringShape.new(name: 'TaggableResourceArn')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    UntagResourceInput = Shapes::StructureShape.new(name: 'UntagResourceInput')
    UntagResourceOutput = Shapes::StructureShape.new(name: 'UntagResourceOutput')
    UpdateApplianceInput = Shapes::StructureShape.new(name: 'UpdateApplianceInput')
    UpdateApplianceOutput = Shapes::StructureShape.new(name: 'UpdateApplianceOutput')
    UpdateResourceProviderInput = Shapes::StructureShape.new(name: 'UpdateResourceProviderInput')
    UpdateResourceProviderInputAutoDeleteNotFoundTargetsAfterDaysInteger = Shapes::IntegerShape.new(name: 'UpdateResourceProviderInputAutoDeleteNotFoundTargetsAfterDaysInteger')
    UpdateResourceProviderOutput = Shapes::StructureShape.new(name: 'UpdateResourceProviderOutput')
    UpdateResourceTargetInput = Shapes::StructureShape.new(name: 'UpdateResourceTargetInput')
    UpdateResourceTargetOutput = Shapes::StructureShape.new(name: 'UpdateResourceTargetOutput')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    VerifiedApplianceNodeList = Shapes::ListShape.new(name: 'VerifiedApplianceNodeList')
    VerifiedApplianceNodeListMember = Shapes::StructureShape.new(name: 'VerifiedApplianceNodeListMember')
    VerifyNodesInput = Shapes::StructureShape.new(name: 'VerifyNodesInput')
    VerifyNodesOutput = Shapes::StructureShape.new(name: 'VerifyNodesOutput')
    VmwareVmBackupConsistency = Shapes::StringShape.new(name: 'VmwareVmBackupConsistency')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    ApplianceListMember.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    ApplianceListMember.add_member(:appliance_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "ApplianceName"))
    ApplianceListMember.add_member(:environment_type, Shapes::ShapeRef.new(shape: ApplianceEnvironmentType, required: true, location_name: "EnvironmentType"))
    ApplianceListMember.add_member(:appliance_management_status, Shapes::ShapeRef.new(shape: ApplianceManagementStatus, required: true, location_name: "ApplianceManagementStatus"))
    ApplianceListMember.add_member(:appliance_operation_mode, Shapes::ShapeRef.new(shape: ApplianceOperationMode, required: true, location_name: "ApplianceOperationMode"))
    ApplianceListMember.add_member(:health_status, Shapes::ShapeRef.new(shape: ApplianceHealthStatus, location_name: "HealthStatus"))
    ApplianceListMember.add_member(:notifications, Shapes::ShapeRef.new(shape: NotificationList, location_name: "Notifications"))
    ApplianceListMember.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    ApplianceListMember.add_member(:deleted_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "DeletedAt"))
    ApplianceListMember.add_member(:patched_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "PatchedAt"))
    ApplianceListMember.struct_class = Types::ApplianceListMember

    ApplianceListMemberList.member = Shapes::ShapeRef.new(shape: ApplianceListMember)

    ApplianceNetworkConfigurationForCreate.add_member(:subnet_gateway, Shapes::ShapeRef.new(shape: String, required: true, location_name: "SubnetGateway"))
    ApplianceNetworkConfigurationForCreate.add_member(:subnet_mask, Shapes::ShapeRef.new(shape: String, required: true, location_name: "SubnetMask"))
    ApplianceNetworkConfigurationForCreate.add_member(:dns_servers, Shapes::ShapeRef.new(shape: StringList, required: true, location_name: "DnsServers"))
    ApplianceNetworkConfigurationForCreate.add_member(:ntp_servers, Shapes::ShapeRef.new(shape: StringList, required: true, location_name: "NtpServers"))
    ApplianceNetworkConfigurationForCreate.add_member(:domain_name, Shapes::ShapeRef.new(shape: String, location_name: "DomainName"))
    ApplianceNetworkConfigurationForCreate.add_member(:search_domains, Shapes::ShapeRef.new(shape: StringList, location_name: "SearchDomains"))
    ApplianceNetworkConfigurationForCreate.struct_class = Types::ApplianceNetworkConfigurationForCreate

    ApplianceNetworkConfigurationForGetAppliance.add_member(:domain_name, Shapes::ShapeRef.new(shape: String, location_name: "DomainName"))
    ApplianceNetworkConfigurationForGetAppliance.add_member(:search_domains, Shapes::ShapeRef.new(shape: StringList, location_name: "SearchDomains"))
    ApplianceNetworkConfigurationForGetAppliance.add_member(:dns_servers, Shapes::ShapeRef.new(shape: StringList, location_name: "DnsServers"))
    ApplianceNetworkConfigurationForGetAppliance.add_member(:ntp_servers, Shapes::ShapeRef.new(shape: StringList, location_name: "NtpServers"))
    ApplianceNetworkConfigurationForGetAppliance.add_member(:subnet_gateway, Shapes::ShapeRef.new(shape: String, required: true, location_name: "SubnetGateway"))
    ApplianceNetworkConfigurationForGetAppliance.add_member(:subnet_mask, Shapes::ShapeRef.new(shape: String, required: true, location_name: "SubnetMask"))
    ApplianceNetworkConfigurationForGetAppliance.struct_class = Types::ApplianceNetworkConfigurationForGetAppliance

    ApplianceNetworkConfigurationForUpdate.add_member(:domain_name, Shapes::ShapeRef.new(shape: String, location_name: "DomainName"))
    ApplianceNetworkConfigurationForUpdate.add_member(:search_domains, Shapes::ShapeRef.new(shape: StringList, location_name: "SearchDomains"))
    ApplianceNetworkConfigurationForUpdate.add_member(:dns_servers, Shapes::ShapeRef.new(shape: StringList, location_name: "DnsServers"))
    ApplianceNetworkConfigurationForUpdate.add_member(:ntp_servers, Shapes::ShapeRef.new(shape: StringList, location_name: "NtpServers"))
    ApplianceNetworkConfigurationForUpdate.struct_class = Types::ApplianceNetworkConfigurationForUpdate

    ApplianceNodeListMember.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    ApplianceNodeListMember.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location_name: "NodeArn"))
    ApplianceNodeListMember.add_member(:ip_address, Shapes::ShapeRef.new(shape: String, required: true, location_name: "IpAddress"))
    ApplianceNodeListMember.add_member(:environment_type, Shapes::ShapeRef.new(shape: ApplianceEnvironmentType, required: true, location_name: "EnvironmentType"))
    ApplianceNodeListMember.add_member(:node_management_status, Shapes::ShapeRef.new(shape: NodeManagementStatus, required: true, location_name: "NodeManagementStatus"))
    ApplianceNodeListMember.add_member(:health_status, Shapes::ShapeRef.new(shape: NodeHealthStatus, location_name: "HealthStatus"))
    ApplianceNodeListMember.add_member(:notifications, Shapes::ShapeRef.new(shape: NotificationList, location_name: "Notifications"))
    ApplianceNodeListMember.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    ApplianceNodeListMember.add_member(:deleted_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "DeletedAt"))
    ApplianceNodeListMember.add_member(:software_version, Shapes::ShapeRef.new(shape: String, location_name: "SoftwareVersion"))
    ApplianceNodeListMember.struct_class = Types::ApplianceNodeListMember

    ApplianceNodeListMemberList.member = Shapes::ShapeRef.new(shape: ApplianceNodeListMember)

    AssociateDiskInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    AssociateDiskInput.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location: "uri", location_name: "NodeArn"))
    AssociateDiskInput.add_member(:disk_identifier, Shapes::ShapeRef.new(shape: String, required: true, location_name: "DiskIdentifier"))
    AssociateDiskInput.add_member(:disk_type, Shapes::ShapeRef.new(shape: DiskType, required: true, location_name: "DiskType"))
    AssociateDiskInput.struct_class = Types::AssociateDiskInput

    AssociateDiskOutput.struct_class = Types::AssociateDiskOutput

    AwsTagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    AwsTagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Message"))
    ConflictException.struct_class = Types::ConflictException

    CreateApplianceInput.add_member(:appliance_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "ApplianceName"))
    CreateApplianceInput.add_member(:environment_type, Shapes::ShapeRef.new(shape: ApplianceEnvironmentType, required: true, location_name: "EnvironmentType"))
    CreateApplianceInput.add_member(:appliance_iam_role_arn, Shapes::ShapeRef.new(shape: RoleArn, required: true, location_name: "ApplianceIamRoleArn"))
    CreateApplianceInput.add_member(:node_fault_tolerance, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "NodeFaultTolerance"))
    CreateApplianceInput.add_member(:network_configuration, Shapes::ShapeRef.new(shape: ApplianceNetworkConfigurationForCreate, required: true, location_name: "NetworkConfiguration"))
    CreateApplianceInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateApplianceInput.add_member(:tags, Shapes::ShapeRef.new(shape: AwsTagMap, location_name: "Tags"))
    CreateApplianceInput.struct_class = Types::CreateApplianceInput

    CreateApplianceOutput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    CreateApplianceOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    CreateApplianceOutput.add_member(:image, Shapes::ShapeRef.new(shape: SensitiveString, location_name: "Image"))
    CreateApplianceOutput.add_member(:aws_ova_image_root_certificate_download_url, Shapes::ShapeRef.new(shape: SensitiveString, location_name: "AwsOvaImageRootCertificateDownloadUrl"))
    CreateApplianceOutput.add_member(:activation_token, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "ActivationToken"))
    CreateApplianceOutput.add_member(:activation_token_expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ActivationTokenExpiresAt"))
    CreateApplianceOutput.struct_class = Types::CreateApplianceOutput

    CreateResourceProviderInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    CreateResourceProviderInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateResourceProviderInput.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "Name"))
    CreateResourceProviderInput.add_member(:provider_configuration, Shapes::ShapeRef.new(shape: ResourceProviderConfiguration, required: true, location_name: "ProviderConfiguration"))
    CreateResourceProviderInput.add_member(:provider_type, Shapes::ShapeRef.new(shape: ResourceProviderType, required: true, location_name: "ProviderType"))
    CreateResourceProviderInput.add_member(:secret_configuration_arn, Shapes::ShapeRef.new(shape: SecretConfigurationArn, location_name: "SecretConfigurationArn"))
    CreateResourceProviderInput.add_member(:tags, Shapes::ShapeRef.new(shape: AwsTagMap, location_name: "Tags"))
    CreateResourceProviderInput.add_member(:target_configuration, Shapes::ShapeRef.new(shape: ResourceTargetConfigurations, required: true, location_name: "TargetConfiguration"))
    CreateResourceProviderInput.add_member(:target_tags_on_create, Shapes::ShapeRef.new(shape: ResourceTargetTagsOnCreate, location_name: "TargetTagsOnCreate"))
    CreateResourceProviderInput.add_member(:target_tag_keys_to_sync, Shapes::ShapeRef.new(shape: ResourceTargetTagKeyToSyncList, location_name: "TargetTagKeysToSync"))
    CreateResourceProviderInput.add_member(:auto_delete_not_found_targets_after_days, Shapes::ShapeRef.new(shape: CreateResourceProviderInputAutoDeleteNotFoundTargetsAfterDaysInteger, location_name: "AutoDeleteNotFoundTargetsAfterDays"))
    CreateResourceProviderInput.struct_class = Types::CreateResourceProviderInput

    CreateResourceProviderOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location_name: "Arn"))
    CreateResourceProviderOutput.struct_class = Types::CreateResourceProviderOutput

    DeleteApplianceInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    DeleteApplianceInput.add_member(:force, Shapes::ShapeRef.new(shape: Boolean, location: "querystring", location_name: "force"))
    DeleteApplianceInput.struct_class = Types::DeleteApplianceInput

    DeleteApplianceOutput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    DeleteApplianceOutput.add_member(:appliance_management_status, Shapes::ShapeRef.new(shape: ApplianceManagementStatus, required: true, location_name: "ApplianceManagementStatus"))
    DeleteApplianceOutput.struct_class = Types::DeleteApplianceOutput

    DeleteNodeInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    DeleteNodeInput.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location: "uri", location_name: "NodeArn"))
    DeleteNodeInput.struct_class = Types::DeleteNodeInput

    DeleteNodeOutput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    DeleteNodeOutput.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location_name: "NodeArn"))
    DeleteNodeOutput.add_member(:node_management_status, Shapes::ShapeRef.new(shape: NodeManagementStatus, required: true, location_name: "NodeManagementStatus"))
    DeleteNodeOutput.struct_class = Types::DeleteNodeOutput

    DeleteResourceProviderInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location: "uri", location_name: "Arn"))
    DeleteResourceProviderInput.struct_class = Types::DeleteResourceProviderInput

    DeleteResourceProviderOutput.struct_class = Types::DeleteResourceProviderOutput

    DeleteResourceTargetInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceTargetArn, required: true, location: "uri", location_name: "Arn"))
    DeleteResourceTargetInput.struct_class = Types::DeleteResourceTargetInput

    DeleteResourceTargetOutput.struct_class = Types::DeleteResourceTargetOutput

    DiskSummaryList.member = Shapes::ShapeRef.new(shape: ListDisksDiskSummary)

    GetActivationCredentialsInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    GetActivationCredentialsInput.struct_class = Types::GetActivationCredentialsInput

    GetActivationCredentialsOutput.add_member(:image, Shapes::ShapeRef.new(shape: SensitiveString, location_name: "Image"))
    GetActivationCredentialsOutput.add_member(:aws_ova_image_root_certificate_download_url, Shapes::ShapeRef.new(shape: SensitiveString, location_name: "AwsOvaImageRootCertificateDownloadUrl"))
    GetActivationCredentialsOutput.add_member(:activation_token_expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ActivationTokenExpiresAt"))
    GetActivationCredentialsOutput.add_member(:activation_token, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "ActivationToken"))
    GetActivationCredentialsOutput.struct_class = Types::GetActivationCredentialsOutput

    GetAgentDownloadInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    GetAgentDownloadInput.add_member(:platform, Shapes::ShapeRef.new(shape: AgentPlatform, required: true, location: "querystring", location_name: "platform"))
    GetAgentDownloadInput.struct_class = Types::GetAgentDownloadInput

    GetAgentDownloadOutput.add_member(:agent_download_url, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "AgentDownloadUrl"))
    GetAgentDownloadOutput.add_member(:agent_version, Shapes::ShapeRef.new(shape: String, required: true, location_name: "AgentVersion"))
    GetAgentDownloadOutput.add_member(:signing_certificate_download_url, Shapes::ShapeRef.new(shape: SensitiveString, location_name: "SigningCertificateDownloadUrl"))
    GetAgentDownloadOutput.add_member(:agent_certificate_bundle_download_url, Shapes::ShapeRef.new(shape: SensitiveString, location_name: "AgentCertificateBundleDownloadUrl"))
    GetAgentDownloadOutput.struct_class = Types::GetAgentDownloadOutput

    GetAgentUpgradeSettingsInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    GetAgentUpgradeSettingsInput.struct_class = Types::GetAgentUpgradeSettingsInput

    GetAgentUpgradeSettingsOutput.add_member(:enable_auto_upgrade, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "EnableAutoUpgrade"))
    GetAgentUpgradeSettingsOutput.add_member(:start_hour_utc, Shapes::ShapeRef.new(shape: HourOfDayUtc, location_name: "StartHourUtc"))
    GetAgentUpgradeSettingsOutput.add_member(:end_hour_utc, Shapes::ShapeRef.new(shape: HourOfDayUtc, location_name: "EndHourUtc"))
    GetAgentUpgradeSettingsOutput.struct_class = Types::GetAgentUpgradeSettingsOutput

    GetApplianceInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    GetApplianceInput.struct_class = Types::GetApplianceInput

    GetApplianceOutput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    GetApplianceOutput.add_member(:appliance_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "ApplianceName"))
    GetApplianceOutput.add_member(:environment_type, Shapes::ShapeRef.new(shape: ApplianceEnvironmentType, required: true, location_name: "EnvironmentType"))
    GetApplianceOutput.add_member(:appliance_iam_role_arn, Shapes::ShapeRef.new(shape: RoleArn, required: true, location_name: "ApplianceIamRoleArn"))
    GetApplianceOutput.add_member(:node_fault_tolerance, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "NodeFaultTolerance"))
    GetApplianceOutput.add_member(:network_configuration, Shapes::ShapeRef.new(shape: ApplianceNetworkConfigurationForGetAppliance, required: true, location_name: "NetworkConfiguration"))
    GetApplianceOutput.add_member(:appliance_management_status, Shapes::ShapeRef.new(shape: ApplianceManagementStatus, required: true, location_name: "ApplianceManagementStatus"))
    GetApplianceOutput.add_member(:appliance_operation_mode, Shapes::ShapeRef.new(shape: ApplianceOperationMode, required: true, location_name: "ApplianceOperationMode"))
    GetApplianceOutput.add_member(:health_status, Shapes::ShapeRef.new(shape: ApplianceHealthStatus, location_name: "HealthStatus"))
    GetApplianceOutput.add_member(:notifications, Shapes::ShapeRef.new(shape: NotificationList, location_name: "Notifications"))
    GetApplianceOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetApplianceOutput.add_member(:deleted_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "DeletedAt"))
    GetApplianceOutput.add_member(:patched_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "PatchedAt"))
    GetApplianceOutput.add_member(:software_version, Shapes::ShapeRef.new(shape: String, location_name: "SoftwareVersion"))
    GetApplianceOutput.add_member(:tags, Shapes::ShapeRef.new(shape: AwsTagMap, location_name: "Tags"))
    GetApplianceOutput.struct_class = Types::GetApplianceOutput

    GetApplianceSizingRecommendationInput.add_member(:workloads, Shapes::ShapeRef.new(shape: SizingWorkloadList, required: true, location_name: "Workloads"))
    GetApplianceSizingRecommendationInput.add_member(:projection_years, Shapes::ShapeRef.new(shape: GetApplianceSizingRecommendationInputProjectionYearsInteger, required: true, location_name: "ProjectionYears"))
    GetApplianceSizingRecommendationInput.add_member(:node_fault_tolerance, Shapes::ShapeRef.new(shape: GetApplianceSizingRecommendationInputNodeFaultToleranceInteger, location_name: "NodeFaultTolerance"))
    GetApplianceSizingRecommendationInput.add_member(:node_type, Shapes::ShapeRef.new(shape: SizingNodeType, required: true, location_name: "NodeType"))
    GetApplianceSizingRecommendationInput.struct_class = Types::GetApplianceSizingRecommendationInput

    GetApplianceSizingRecommendationOutput.add_member(:projections, Shapes::ShapeRef.new(shape: SizingProjectionList, required: true, location_name: "Projections"))
    GetApplianceSizingRecommendationOutput.struct_class = Types::GetApplianceSizingRecommendationOutput

    GetNodeInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    GetNodeInput.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location: "uri", location_name: "NodeArn"))
    GetNodeInput.struct_class = Types::GetNodeInput

    GetNodeOutput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    GetNodeOutput.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location_name: "NodeArn"))
    GetNodeOutput.add_member(:ip_address, Shapes::ShapeRef.new(shape: String, required: true, location_name: "IpAddress"))
    GetNodeOutput.add_member(:environment_type, Shapes::ShapeRef.new(shape: ApplianceEnvironmentType, required: true, location_name: "EnvironmentType"))
    GetNodeOutput.add_member(:node_management_status, Shapes::ShapeRef.new(shape: NodeManagementStatus, required: true, location_name: "NodeManagementStatus"))
    GetNodeOutput.add_member(:health_status, Shapes::ShapeRef.new(shape: NodeHealthStatus, location_name: "HealthStatus"))
    GetNodeOutput.add_member(:notifications, Shapes::ShapeRef.new(shape: NotificationList, location_name: "Notifications"))
    GetNodeOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetNodeOutput.add_member(:deleted_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "DeletedAt"))
    GetNodeOutput.add_member(:software_version, Shapes::ShapeRef.new(shape: String, location_name: "SoftwareVersion"))
    GetNodeOutput.add_member(:tags, Shapes::ShapeRef.new(shape: AwsTagMap, location_name: "Tags"))
    GetNodeOutput.struct_class = Types::GetNodeOutput

    GetResourceProviderInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location: "uri", location_name: "Arn"))
    GetResourceProviderInput.struct_class = Types::GetResourceProviderInput

    GetResourceProviderOutput.add_member(:agent_compliance_status, Shapes::ShapeRef.new(shape: ResourceProviderAgentComplianceStatus, location_name: "AgentComplianceStatus"))
    GetResourceProviderOutput.add_member(:agent_upgrade_status, Shapes::ShapeRef.new(shape: ResourceProviderAgentUpgradeStatus, location_name: "AgentUpgradeStatus"))
    GetResourceProviderOutput.add_member(:agent_upgrade_status_message, Shapes::ShapeRef.new(shape: String, location_name: "AgentUpgradeStatusMessage"))
    GetResourceProviderOutput.add_member(:agent_version_current, Shapes::ShapeRef.new(shape: String, location_name: "AgentVersionCurrent"))
    GetResourceProviderOutput.add_member(:agent_version_latest, Shapes::ShapeRef.new(shape: String, location_name: "AgentVersionLatest"))
    GetResourceProviderOutput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    GetResourceProviderOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location_name: "Arn"))
    GetResourceProviderOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetResourceProviderOutput.add_member(:last_sync_started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastSyncStartedAt"))
    GetResourceProviderOutput.add_member(:last_sync_completed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastSyncCompletedAt"))
    GetResourceProviderOutput.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "Name"))
    GetResourceProviderOutput.add_member(:provider_configuration, Shapes::ShapeRef.new(shape: ResourceProviderConfiguration, required: true, location_name: "ProviderConfiguration"))
    GetResourceProviderOutput.add_member(:provider_metadata, Shapes::ShapeRef.new(shape: ResourceProviderMetadata, location_name: "ProviderMetadata"))
    GetResourceProviderOutput.add_member(:provider_type, Shapes::ShapeRef.new(shape: ResourceProviderType, required: true, location_name: "ProviderType"))
    GetResourceProviderOutput.add_member(:secret_configuration_arn, Shapes::ShapeRef.new(shape: SecretConfigurationArn, location_name: "SecretConfigurationArn"))
    GetResourceProviderOutput.add_member(:status, Shapes::ShapeRef.new(shape: ResourceProviderStatus, required: true, location_name: "Status"))
    GetResourceProviderOutput.add_member(:status_message, Shapes::ShapeRef.new(shape: String, location_name: "StatusMessage"))
    GetResourceProviderOutput.add_member(:target_configuration, Shapes::ShapeRef.new(shape: ResourceTargetConfigurations, required: true, location_name: "TargetConfiguration"))
    GetResourceProviderOutput.add_member(:target_tags_on_create, Shapes::ShapeRef.new(shape: ResourceTargetTagsOnCreate, location_name: "TargetTagsOnCreate"))
    GetResourceProviderOutput.add_member(:target_tag_keys_to_sync, Shapes::ShapeRef.new(shape: ResourceTargetTagKeyToSyncList, location_name: "TargetTagKeysToSync"))
    GetResourceProviderOutput.add_member(:auto_delete_not_found_targets_after_days, Shapes::ShapeRef.new(shape: Integer, location_name: "AutoDeleteNotFoundTargetsAfterDays"))
    GetResourceProviderOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetResourceProviderOutput.struct_class = Types::GetResourceProviderOutput

    GetResourceTargetInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceTargetArn, required: true, location: "uri", location_name: "Arn"))
    GetResourceTargetInput.struct_class = Types::GetResourceTargetInput

    GetResourceTargetOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceTargetArn, required: true, location_name: "Arn"))
    GetResourceTargetOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetResourceTargetOutput.add_member(:external_identifier, Shapes::ShapeRef.new(shape: String, location_name: "ExternalIdentifier"))
    GetResourceTargetOutput.add_member(:external_name, Shapes::ShapeRef.new(shape: String, location_name: "ExternalName"))
    GetResourceTargetOutput.add_member(:last_synced_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastSyncedAt"))
    GetResourceTargetOutput.add_member(:name, Shapes::ShapeRef.new(shape: String, location_name: "Name"))
    GetResourceTargetOutput.add_member(:provider_arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location_name: "ProviderArn"))
    GetResourceTargetOutput.add_member(:provider_type, Shapes::ShapeRef.new(shape: ResourceProviderType, required: true, location_name: "ProviderType"))
    GetResourceTargetOutput.add_member(:status, Shapes::ShapeRef.new(shape: ResourceTargetStatus, required: true, location_name: "Status"))
    GetResourceTargetOutput.add_member(:status_message, Shapes::ShapeRef.new(shape: String, location_name: "StatusMessage"))
    GetResourceTargetOutput.add_member(:target_configuration, Shapes::ShapeRef.new(shape: ResourceTargetConfiguration, location_name: "TargetConfiguration"))
    GetResourceTargetOutput.add_member(:target_configuration_source, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationSource, required: true, location_name: "TargetConfigurationSource"))
    GetResourceTargetOutput.add_member(:target_metadata, Shapes::ShapeRef.new(shape: ResourceTargetMetadata, location_name: "TargetMetadata"))
    GetResourceTargetOutput.add_member(:target_type, Shapes::ShapeRef.new(shape: ResourceTargetType, required: true, location_name: "TargetType"))
    GetResourceTargetOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetResourceTargetOutput.struct_class = Types::GetResourceTargetOutput

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Message"))
    InternalServerException.struct_class = Types::InternalServerException

    ListAppliancesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAppliancesInputMaxResultsInteger, location: "querystring", location_name: "maxResults"))
    ListAppliancesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListAppliancesInput.struct_class = Types::ListAppliancesInput

    ListAppliancesOutput.add_member(:appliances, Shapes::ShapeRef.new(shape: ApplianceListMemberList, required: true, location_name: "Appliances"))
    ListAppliancesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "NextToken"))
    ListAppliancesOutput.struct_class = Types::ListAppliancesOutput

    ListDisksDiskSummary.add_member(:disk_identifier, Shapes::ShapeRef.new(shape: String, required: true, location_name: "DiskIdentifier"))
    ListDisksDiskSummary.add_member(:device_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "DevicePath"))
    ListDisksDiskSummary.add_member(:size_in_bytes, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "SizeInBytes"))
    ListDisksDiskSummary.add_member(:status, Shapes::ShapeRef.new(shape: DiskStatus, required: true, location_name: "Status"))
    ListDisksDiskSummary.add_member(:associated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "AssociatedAt"))
    ListDisksDiskSummary.add_member(:disk_type, Shapes::ShapeRef.new(shape: DiskType, location_name: "DiskType"))
    ListDisksDiskSummary.struct_class = Types::ListDisksDiskSummary

    ListDisksInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    ListDisksInput.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location: "uri", location_name: "NodeArn"))
    ListDisksInput.add_member(:max_results, Shapes::ShapeRef.new(shape: Integer, location: "querystring", location_name: "maxResults"))
    ListDisksInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListDisksInput.struct_class = Types::ListDisksInput

    ListDisksOutput.add_member(:disks, Shapes::ShapeRef.new(shape: DiskSummaryList, required: true, location_name: "Disks"))
    ListDisksOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "NextToken"))
    ListDisksOutput.struct_class = Types::ListDisksOutput

    ListNodesInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    ListNodesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListNodesInputMaxResultsInteger, location: "querystring", location_name: "maxResults"))
    ListNodesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListNodesInput.struct_class = Types::ListNodesInput

    ListNodesOutput.add_member(:nodes, Shapes::ShapeRef.new(shape: ApplianceNodeListMemberList, required: true, location_name: "Nodes"))
    ListNodesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "NextToken"))
    ListNodesOutput.struct_class = Types::ListNodesOutput

    ListResourceProvidersInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, location: "querystring", location_name: "applianceArn"))
    ListResourceProvidersInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListResourceProvidersInputMaxResultsInteger, location: "querystring", location_name: "maxResults"))
    ListResourceProvidersInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListResourceProvidersInput.add_member(:resource_provider_type, Shapes::ShapeRef.new(shape: ResourceProviderType, location: "querystring", location_name: "resourceProviderType"))
    ListResourceProvidersInput.struct_class = Types::ListResourceProvidersInput

    ListResourceProvidersOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "NextToken"))
    ListResourceProvidersOutput.add_member(:items, Shapes::ShapeRef.new(shape: ResourceProviderList, required: true, location_name: "Items"))
    ListResourceProvidersOutput.struct_class = Types::ListResourceProvidersOutput

    ListResourceTargetsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListResourceTargetsInputMaxResultsInteger, location: "querystring", location_name: "maxResults"))
    ListResourceTargetsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListResourceTargetsInput.add_member(:resource_provider_arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, location: "querystring", location_name: "resourceProviderArn"))
    ListResourceTargetsInput.add_member(:resource_target_type, Shapes::ShapeRef.new(shape: ResourceTargetType, location: "querystring", location_name: "resourceTargetType"))
    ListResourceTargetsInput.struct_class = Types::ListResourceTargetsInput

    ListResourceTargetsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ResourceTargetList, required: true, location_name: "Items"))
    ListResourceTargetsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "NextToken"))
    ListResourceTargetsOutput.struct_class = Types::ListResourceTargetsOutput

    ListTagsInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location: "uri", location_name: "ResourceArn"))
    ListTagsInput.struct_class = Types::ListTagsInput

    ListTagsOutput.add_member(:tags, Shapes::ShapeRef.new(shape: AwsTagMap, required: true, location_name: "Tags"))
    ListTagsOutput.struct_class = Types::ListTagsOutput

    NodeArnList.member = Shapes::ShapeRef.new(shape: NodeArn)

    Notification.add_member(:message, Shapes::ShapeRef.new(shape: NotificationMessageString, required: true, location_name: "Message"))
    Notification.struct_class = Types::Notification

    NotificationList.member = Shapes::ShapeRef.new(shape: Notification)

    PutAgentUpgradeSettingsInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    PutAgentUpgradeSettingsInput.add_member(:enable_auto_upgrade, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "EnableAutoUpgrade"))
    PutAgentUpgradeSettingsInput.add_member(:start_hour_utc, Shapes::ShapeRef.new(shape: HourOfDayUtc, location_name: "StartHourUtc"))
    PutAgentUpgradeSettingsInput.add_member(:end_hour_utc, Shapes::ShapeRef.new(shape: HourOfDayUtc, location_name: "EndHourUtc"))
    PutAgentUpgradeSettingsInput.struct_class = Types::PutAgentUpgradeSettingsInput

    PutAgentUpgradeSettingsOutput.struct_class = Types::PutAgentUpgradeSettingsOutput

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Message"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ResourceProviderConfiguration.add_member(:mssql_server, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForMssqlServer, location_name: "MssqlServer"))
    ResourceProviderConfiguration.add_member(:nas_share, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForNasShare, location_name: "NasShare"))
    ResourceProviderConfiguration.add_member(:oracledb_server, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForOracledbServer, location_name: "OracledbServer"))
    ResourceProviderConfiguration.add_member(:oracledb_cluster, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForOracledbCluster, location_name: "OracledbCluster"))
    ResourceProviderConfiguration.add_member(:server_host, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForServerHost, location_name: "ServerHost"))
    ResourceProviderConfiguration.add_member(:vmware_esxi, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareEsxi, location_name: "VmwareEsxi"))
    ResourceProviderConfiguration.add_member(:vmware_vcenter, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareVcenter, location_name: "VmwareVcenter"))
    ResourceProviderConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ResourceProviderConfiguration.add_member_subclass(:mssql_server, Types::ResourceProviderConfiguration::MssqlServer)
    ResourceProviderConfiguration.add_member_subclass(:nas_share, Types::ResourceProviderConfiguration::NasShare)
    ResourceProviderConfiguration.add_member_subclass(:oracledb_server, Types::ResourceProviderConfiguration::OracledbServer)
    ResourceProviderConfiguration.add_member_subclass(:oracledb_cluster, Types::ResourceProviderConfiguration::OracledbCluster)
    ResourceProviderConfiguration.add_member_subclass(:server_host, Types::ResourceProviderConfiguration::ServerHost)
    ResourceProviderConfiguration.add_member_subclass(:vmware_esxi, Types::ResourceProviderConfiguration::VmwareEsxi)
    ResourceProviderConfiguration.add_member_subclass(:vmware_vcenter, Types::ResourceProviderConfiguration::VmwareVcenter)
    ResourceProviderConfiguration.add_member_subclass(:unknown, Types::ResourceProviderConfiguration::Unknown)
    ResourceProviderConfiguration.struct_class = Types::ResourceProviderConfiguration

    ResourceProviderConfigurationForMssqlServer.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, required: true, location_name: "Endpoint"))
    ResourceProviderConfigurationForMssqlServer.struct_class = Types::ResourceProviderConfigurationForMssqlServer

    ResourceProviderConfigurationForNasShare.add_member(:share_path, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForNasShareSharePathString, required: true, location_name: "SharePath"))
    ResourceProviderConfigurationForNasShare.add_member(:protocol, Shapes::ShapeRef.new(shape: NasProtocol, required: true, location_name: "Protocol"))
    ResourceProviderConfigurationForNasShare.struct_class = Types::ResourceProviderConfigurationForNasShare

    ResourceProviderConfigurationForOracledbCluster.add_member(:alternative_endpoint, Shapes::ShapeRef.new(shape: Endpoint, location_name: "AlternativeEndpoint"))
    ResourceProviderConfigurationForOracledbCluster.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, required: true, location_name: "Endpoint"))
    ResourceProviderConfigurationForOracledbCluster.struct_class = Types::ResourceProviderConfigurationForOracledbCluster

    ResourceProviderConfigurationForOracledbServer.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, required: true, location_name: "Endpoint"))
    ResourceProviderConfigurationForOracledbServer.struct_class = Types::ResourceProviderConfigurationForOracledbServer

    ResourceProviderConfigurationForServerHost.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, required: true, location_name: "Endpoint"))
    ResourceProviderConfigurationForServerHost.struct_class = Types::ResourceProviderConfigurationForServerHost

    ResourceProviderConfigurationForVmwareEsxi.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, required: true, location_name: "Endpoint"))
    ResourceProviderConfigurationForVmwareEsxi.add_member(:max_concurrent_streams_per_datastore, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareEsxiMaxConcurrentStreamsPerDatastoreInteger, location_name: "MaxConcurrentStreamsPerDatastore"))
    ResourceProviderConfigurationForVmwareEsxi.add_member(:min_free_datastore_space_for_backup_percentage, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareEsxiMinFreeDatastoreSpaceForBackupPercentageDouble, location_name: "MinFreeDatastoreSpaceForBackupPercentage"))
    ResourceProviderConfigurationForVmwareEsxi.add_member(:min_free_datastore_space_for_backup_gb, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareEsxiMinFreeDatastoreSpaceForBackupGBDouble, location_name: "MinFreeDatastoreSpaceForBackupGB"))
    ResourceProviderConfigurationForVmwareEsxi.struct_class = Types::ResourceProviderConfigurationForVmwareEsxi

    ResourceProviderConfigurationForVmwareVcenter.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, required: true, location_name: "Endpoint"))
    ResourceProviderConfigurationForVmwareVcenter.add_member(:max_concurrent_streams_per_datastore, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareVcenterMaxConcurrentStreamsPerDatastoreInteger, location_name: "MaxConcurrentStreamsPerDatastore"))
    ResourceProviderConfigurationForVmwareVcenter.add_member(:min_free_datastore_space_for_backup_percentage, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareVcenterMinFreeDatastoreSpaceForBackupPercentageDouble, location_name: "MinFreeDatastoreSpaceForBackupPercentage"))
    ResourceProviderConfigurationForVmwareVcenter.add_member(:min_free_datastore_space_for_backup_gb, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareVcenterMinFreeDatastoreSpaceForBackupGBDouble, location_name: "MinFreeDatastoreSpaceForBackupGB"))
    ResourceProviderConfigurationForVmwareVcenter.add_member(:max_concurrent_vm_backups, Shapes::ShapeRef.new(shape: ResourceProviderConfigurationForVmwareVcenterMaxConcurrentVmBackupsInteger, location_name: "MaxConcurrentVmBackups"))
    ResourceProviderConfigurationForVmwareVcenter.struct_class = Types::ResourceProviderConfigurationForVmwareVcenter

    ResourceProviderList.member = Shapes::ShapeRef.new(shape: ResourceProviderListItem)

    ResourceProviderListItem.add_member(:agent_compliance_status, Shapes::ShapeRef.new(shape: ResourceProviderAgentComplianceStatus, location_name: "AgentComplianceStatus"))
    ResourceProviderListItem.add_member(:agent_upgrade_status, Shapes::ShapeRef.new(shape: ResourceProviderAgentUpgradeStatus, location_name: "AgentUpgradeStatus"))
    ResourceProviderListItem.add_member(:agent_upgrade_status_message, Shapes::ShapeRef.new(shape: String, location_name: "AgentUpgradeStatusMessage"))
    ResourceProviderListItem.add_member(:agent_version_current, Shapes::ShapeRef.new(shape: String, location_name: "AgentVersionCurrent"))
    ResourceProviderListItem.add_member(:agent_version_latest, Shapes::ShapeRef.new(shape: String, location_name: "AgentVersionLatest"))
    ResourceProviderListItem.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    ResourceProviderListItem.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location_name: "Arn"))
    ResourceProviderListItem.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    ResourceProviderListItem.add_member(:last_sync_started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastSyncStartedAt"))
    ResourceProviderListItem.add_member(:last_sync_completed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastSyncCompletedAt"))
    ResourceProviderListItem.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "Name"))
    ResourceProviderListItem.add_member(:provider_type, Shapes::ShapeRef.new(shape: ResourceProviderType, required: true, location_name: "ProviderType"))
    ResourceProviderListItem.add_member(:secret_configuration_arn, Shapes::ShapeRef.new(shape: SecretConfigurationArn, location_name: "SecretConfigurationArn"))
    ResourceProviderListItem.add_member(:status, Shapes::ShapeRef.new(shape: ResourceProviderStatus, required: true, location_name: "Status"))
    ResourceProviderListItem.add_member(:status_message, Shapes::ShapeRef.new(shape: String, location_name: "StatusMessage"))
    ResourceProviderListItem.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    ResourceProviderListItem.struct_class = Types::ResourceProviderListItem

    ResourceProviderMetadata.add_member(:mssql_server, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForMssqlServer, location_name: "MssqlServer"))
    ResourceProviderMetadata.add_member(:nas_share, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForNasShare, location_name: "NasShare"))
    ResourceProviderMetadata.add_member(:oracledb_server, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForOracledbServer, location_name: "OracledbServer"))
    ResourceProviderMetadata.add_member(:oracledb_cluster, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForOracledbCluster, location_name: "OracledbCluster"))
    ResourceProviderMetadata.add_member(:server_host, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForServerHost, location_name: "ServerHost"))
    ResourceProviderMetadata.add_member(:vmware_esxi, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForVmwareEsxi, location_name: "VmwareEsxi"))
    ResourceProviderMetadata.add_member(:vmware_vcenter, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForVmwareVcenter, location_name: "VmwareVcenter"))
    ResourceProviderMetadata.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ResourceProviderMetadata.add_member_subclass(:mssql_server, Types::ResourceProviderMetadata::MssqlServer)
    ResourceProviderMetadata.add_member_subclass(:nas_share, Types::ResourceProviderMetadata::NasShare)
    ResourceProviderMetadata.add_member_subclass(:oracledb_server, Types::ResourceProviderMetadata::OracledbServer)
    ResourceProviderMetadata.add_member_subclass(:oracledb_cluster, Types::ResourceProviderMetadata::OracledbCluster)
    ResourceProviderMetadata.add_member_subclass(:server_host, Types::ResourceProviderMetadata::ServerHost)
    ResourceProviderMetadata.add_member_subclass(:vmware_esxi, Types::ResourceProviderMetadata::VmwareEsxi)
    ResourceProviderMetadata.add_member_subclass(:vmware_vcenter, Types::ResourceProviderMetadata::VmwareVcenter)
    ResourceProviderMetadata.add_member_subclass(:unknown, Types::ResourceProviderMetadata::Unknown)
    ResourceProviderMetadata.struct_class = Types::ResourceProviderMetadata

    ResourceProviderMetadataForMssqlServer.add_member(:database_count, Shapes::ShapeRef.new(shape: Integer, location_name: "DatabaseCount"))
    ResourceProviderMetadataForMssqlServer.add_member(:instance_count, Shapes::ShapeRef.new(shape: ResourceProviderMetadataForMssqlServerInstanceCountInteger, location_name: "InstanceCount"))
    ResourceProviderMetadataForMssqlServer.add_member(:os_name, Shapes::ShapeRef.new(shape: String, location_name: "OsName"))
    ResourceProviderMetadataForMssqlServer.add_member(:os_type, Shapes::ShapeRef.new(shape: String, location_name: "OsType"))
    ResourceProviderMetadataForMssqlServer.struct_class = Types::ResourceProviderMetadataForMssqlServer

    ResourceProviderMetadataForNasShare.struct_class = Types::ResourceProviderMetadataForNasShare

    ResourceProviderMetadataForOracledbCluster.add_member(:cluster_node_count, Shapes::ShapeRef.new(shape: Integer, location_name: "ClusterNodeCount"))
    ResourceProviderMetadataForOracledbCluster.add_member(:database_count, Shapes::ShapeRef.new(shape: Integer, location_name: "DatabaseCount"))
    ResourceProviderMetadataForOracledbCluster.struct_class = Types::ResourceProviderMetadataForOracledbCluster

    ResourceProviderMetadataForOracledbServer.add_member(:database_count, Shapes::ShapeRef.new(shape: Integer, location_name: "DatabaseCount"))
    ResourceProviderMetadataForOracledbServer.add_member(:os_name, Shapes::ShapeRef.new(shape: String, location_name: "OsName"))
    ResourceProviderMetadataForOracledbServer.add_member(:software_version, Shapes::ShapeRef.new(shape: String, location_name: "SoftwareVersion"))
    ResourceProviderMetadataForOracledbServer.struct_class = Types::ResourceProviderMetadataForOracledbServer

    ResourceProviderMetadataForServerHost.add_member(:logical_size_in_bytes, Shapes::ShapeRef.new(shape: Long, location_name: "LogicalSizeInBytes"))
    ResourceProviderMetadataForServerHost.add_member(:os_name, Shapes::ShapeRef.new(shape: String, location_name: "OsName"))
    ResourceProviderMetadataForServerHost.add_member(:os_type, Shapes::ShapeRef.new(shape: String, location_name: "OsType"))
    ResourceProviderMetadataForServerHost.struct_class = Types::ResourceProviderMetadataForServerHost

    ResourceProviderMetadataForVmwareEsxi.struct_class = Types::ResourceProviderMetadataForVmwareEsxi

    ResourceProviderMetadataForVmwareVcenter.struct_class = Types::ResourceProviderMetadataForVmwareVcenter

    ResourceTargetConfiguration.add_member(:mssql_database, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForMssqlDatabase, location_name: "MssqlDatabase"))
    ResourceTargetConfiguration.add_member(:nas_filesystem, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForNasFilesystem, location_name: "NasFilesystem"))
    ResourceTargetConfiguration.add_member(:oracledb_database, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForOracledbDatabase, location_name: "OracledbDatabase"))
    ResourceTargetConfiguration.add_member(:server_filesystem, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForServerFilesystem, location_name: "ServerFilesystem"))
    ResourceTargetConfiguration.add_member(:vmware_vm, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForVmwareVm, location_name: "VmwareVm"))
    ResourceTargetConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ResourceTargetConfiguration.add_member_subclass(:mssql_database, Types::ResourceTargetConfiguration::MssqlDatabase)
    ResourceTargetConfiguration.add_member_subclass(:nas_filesystem, Types::ResourceTargetConfiguration::NasFilesystem)
    ResourceTargetConfiguration.add_member_subclass(:oracledb_database, Types::ResourceTargetConfiguration::OracledbDatabase)
    ResourceTargetConfiguration.add_member_subclass(:server_filesystem, Types::ResourceTargetConfiguration::ServerFilesystem)
    ResourceTargetConfiguration.add_member_subclass(:vmware_vm, Types::ResourceTargetConfiguration::VmwareVm)
    ResourceTargetConfiguration.add_member_subclass(:unknown, Types::ResourceTargetConfiguration::Unknown)
    ResourceTargetConfiguration.struct_class = Types::ResourceTargetConfiguration

    ResourceTargetConfigurationForMssqlDatabase.add_member(:full_backup_after_days, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterDaysInteger, required: true, location_name: "FullBackupAfterDays"))
    ResourceTargetConfigurationForMssqlDatabase.add_member(:full_backup_after_schedule_expression, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForMssqlDatabaseFullBackupAfterScheduleExpressionString, location_name: "FullBackupAfterScheduleExpression"))
    ResourceTargetConfigurationForMssqlDatabase.add_member(:backup_stream_count, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForMssqlDatabaseBackupStreamCountInteger, location_name: "BackupStreamCount"))
    ResourceTargetConfigurationForMssqlDatabase.add_member(:is_copy_only_full, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "IsCopyOnlyFull"))
    ResourceTargetConfigurationForMssqlDatabase.add_member(:log_backup_frequency_in_minutes, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForMssqlDatabaseLogBackupFrequencyInMinutesInteger, location_name: "LogBackupFrequencyInMinutes"))
    ResourceTargetConfigurationForMssqlDatabase.struct_class = Types::ResourceTargetConfigurationForMssqlDatabase

    ResourceTargetConfigurationForNasFilesystem.add_member(:allow_unencrypted_data_transfer, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "AllowUnencryptedDataTransfer"))
    ResourceTargetConfigurationForNasFilesystem.struct_class = Types::ResourceTargetConfigurationForNasFilesystem

    ResourceTargetConfigurationForOracledbDatabase.add_member(:full_backup_after_days, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterDaysInteger, required: true, location_name: "FullBackupAfterDays"))
    ResourceTargetConfigurationForOracledbDatabase.add_member(:full_backup_after_schedule_expression, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForOracledbDatabaseFullBackupAfterScheduleExpressionString, location_name: "FullBackupAfterScheduleExpression"))
    ResourceTargetConfigurationForOracledbDatabase.add_member(:backup_channel_count, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForOracledbDatabaseBackupChannelCountInteger, location_name: "BackupChannelCount"))
    ResourceTargetConfigurationForOracledbDatabase.add_member(:backup_node_host_name, Shapes::ShapeRef.new(shape: HostName, location_name: "BackupNodeHostName"))
    ResourceTargetConfigurationForOracledbDatabase.add_member(:log_backup_frequency_in_minutes, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForOracledbDatabaseLogBackupFrequencyInMinutesInteger, location_name: "LogBackupFrequencyInMinutes"))
    ResourceTargetConfigurationForOracledbDatabase.add_member(:log_retention_on_host_in_hours, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForOracledbDatabaseLogRetentionOnHostInHoursInteger, location_name: "LogRetentionOnHostInHours"))
    ResourceTargetConfigurationForOracledbDatabase.struct_class = Types::ResourceTargetConfigurationForOracledbDatabase

    ResourceTargetConfigurationForServerFilesystem.add_member(:backup_consistency, Shapes::ShapeRef.new(shape: ServerFilesystemBackupConsistency, location_name: "BackupConsistency"))
    ResourceTargetConfigurationForServerFilesystem.add_member(:post_backup_script, Shapes::ShapeRef.new(shape: ServerFilesystemPostBackupScript, location_name: "PostBackupScript"))
    ResourceTargetConfigurationForServerFilesystem.add_member(:pre_backup_script, Shapes::ShapeRef.new(shape: ServerFilesystemPreBackupScript, location_name: "PreBackupScript"))
    ResourceTargetConfigurationForServerFilesystem.struct_class = Types::ResourceTargetConfigurationForServerFilesystem

    ResourceTargetConfigurationForVmwareVm.add_member(:backup_consistency, Shapes::ShapeRef.new(shape: VmwareVmBackupConsistency, location_name: "BackupConsistency"))
    ResourceTargetConfigurationForVmwareVm.struct_class = Types::ResourceTargetConfigurationForVmwareVm

    ResourceTargetConfigurations.add_member(:mssql_database, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForMssqlDatabase, location_name: "MssqlDatabase"))
    ResourceTargetConfigurations.add_member(:nas_filesystem, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForNasFilesystem, location_name: "NasFilesystem"))
    ResourceTargetConfigurations.add_member(:oracledb_database, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForOracledbDatabase, location_name: "OracledbDatabase"))
    ResourceTargetConfigurations.add_member(:server_filesystem, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForServerFilesystem, location_name: "ServerFilesystem"))
    ResourceTargetConfigurations.add_member(:vmware_vm, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationForVmwareVm, location_name: "VmwareVm"))
    ResourceTargetConfigurations.struct_class = Types::ResourceTargetConfigurations

    ResourceTargetList.member = Shapes::ShapeRef.new(shape: ResourceTargetListItem)

    ResourceTargetListItem.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceTargetArn, required: true, location_name: "Arn"))
    ResourceTargetListItem.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    ResourceTargetListItem.add_member(:external_identifier, Shapes::ShapeRef.new(shape: String, location_name: "ExternalIdentifier"))
    ResourceTargetListItem.add_member(:external_name, Shapes::ShapeRef.new(shape: String, location_name: "ExternalName"))
    ResourceTargetListItem.add_member(:last_synced_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastSyncedAt"))
    ResourceTargetListItem.add_member(:name, Shapes::ShapeRef.new(shape: String, location_name: "Name"))
    ResourceTargetListItem.add_member(:provider_arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location_name: "ProviderArn"))
    ResourceTargetListItem.add_member(:provider_type, Shapes::ShapeRef.new(shape: ResourceProviderType, required: true, location_name: "ProviderType"))
    ResourceTargetListItem.add_member(:status, Shapes::ShapeRef.new(shape: ResourceTargetStatus, required: true, location_name: "Status"))
    ResourceTargetListItem.add_member(:status_message, Shapes::ShapeRef.new(shape: String, location_name: "StatusMessage"))
    ResourceTargetListItem.add_member(:target_type, Shapes::ShapeRef.new(shape: ResourceTargetType, required: true, location_name: "TargetType"))
    ResourceTargetListItem.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    ResourceTargetListItem.struct_class = Types::ResourceTargetListItem

    ResourceTargetMetadata.add_member(:mssql_database, Shapes::ShapeRef.new(shape: ResourceTargetMetadataForMssqlDatabase, location_name: "MssqlDatabase"))
    ResourceTargetMetadata.add_member(:nas_filesystem, Shapes::ShapeRef.new(shape: ResourceTargetMetadataForNasFilesystem, location_name: "NasFilesystem"))
    ResourceTargetMetadata.add_member(:oracledb_database, Shapes::ShapeRef.new(shape: ResourceTargetMetadataForOracledbDatabase, location_name: "OracledbDatabase"))
    ResourceTargetMetadata.add_member(:server_filesystem, Shapes::ShapeRef.new(shape: ResourceTargetMetadataForServerFilesystem, location_name: "ServerFilesystem"))
    ResourceTargetMetadata.add_member(:vmware_vm, Shapes::ShapeRef.new(shape: ResourceTargetMetadataForVmwareVm, location_name: "VmwareVm"))
    ResourceTargetMetadata.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ResourceTargetMetadata.add_member_subclass(:mssql_database, Types::ResourceTargetMetadata::MssqlDatabase)
    ResourceTargetMetadata.add_member_subclass(:nas_filesystem, Types::ResourceTargetMetadata::NasFilesystem)
    ResourceTargetMetadata.add_member_subclass(:oracledb_database, Types::ResourceTargetMetadata::OracledbDatabase)
    ResourceTargetMetadata.add_member_subclass(:server_filesystem, Types::ResourceTargetMetadata::ServerFilesystem)
    ResourceTargetMetadata.add_member_subclass(:vmware_vm, Types::ResourceTargetMetadata::VmwareVm)
    ResourceTargetMetadata.add_member_subclass(:unknown, Types::ResourceTargetMetadata::Unknown)
    ResourceTargetMetadata.struct_class = Types::ResourceTargetMetadata

    ResourceTargetMetadataForMssqlDatabase.add_member(:compatibility_level, Shapes::ShapeRef.new(shape: String, location_name: "CompatibilityLevel"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:database_name, Shapes::ShapeRef.new(shape: String, location_name: "DatabaseName"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:database_identifier, Shapes::ShapeRef.new(shape: String, location_name: "DatabaseIdentifier"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:filestream_status, Shapes::ShapeRef.new(shape: String, location_name: "FilestreamStatus"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:instance_name, Shapes::ShapeRef.new(shape: String, location_name: "InstanceName"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:is_system_db, Shapes::ShapeRef.new(shape: Boolean, location_name: "IsSystemDb"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:logical_size_in_bytes, Shapes::ShapeRef.new(shape: Long, location_name: "LogicalSizeInBytes"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:recovery_model, Shapes::ShapeRef.new(shape: MssqlDatabaseRecoveryModel, location_name: "RecoveryModel"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:software_version, Shapes::ShapeRef.new(shape: String, location_name: "SoftwareVersion"))
    ResourceTargetMetadataForMssqlDatabase.add_member(:transparent_data_encryption_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "TransparentDataEncryptionEnabled"))
    ResourceTargetMetadataForMssqlDatabase.struct_class = Types::ResourceTargetMetadataForMssqlDatabase

    ResourceTargetMetadataForNasFilesystem.struct_class = Types::ResourceTargetMetadataForNasFilesystem

    ResourceTargetMetadataForOracledbDatabase.add_member(:database_name, Shapes::ShapeRef.new(shape: String, location_name: "DatabaseName"))
    ResourceTargetMetadataForOracledbDatabase.add_member(:database_identifier, Shapes::ShapeRef.new(shape: String, location_name: "DatabaseIdentifier"))
    ResourceTargetMetadataForOracledbDatabase.add_member(:logical_size_in_bytes, Shapes::ShapeRef.new(shape: Long, location_name: "LogicalSizeInBytes"))
    ResourceTargetMetadataForOracledbDatabase.add_member(:software_version, Shapes::ShapeRef.new(shape: String, location_name: "SoftwareVersion"))
    ResourceTargetMetadataForOracledbDatabase.add_member(:transparent_data_encryption_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "TransparentDataEncryptionEnabled"))
    ResourceTargetMetadataForOracledbDatabase.struct_class = Types::ResourceTargetMetadataForOracledbDatabase

    ResourceTargetMetadataForServerFilesystem.struct_class = Types::ResourceTargetMetadataForServerFilesystem

    ResourceTargetMetadataForVmwareVm.add_member(:guest_os_type, Shapes::ShapeRef.new(shape: String, location_name: "GuestOsType"))
    ResourceTargetMetadataForVmwareVm.add_member(:ip_address, Shapes::ShapeRef.new(shape: String, location_name: "IpAddress"))
    ResourceTargetMetadataForVmwareVm.add_member(:logical_size_in_bytes, Shapes::ShapeRef.new(shape: Long, location_name: "LogicalSizeInBytes"))
    ResourceTargetMetadataForVmwareVm.add_member(:resource_pool_path, Shapes::ShapeRef.new(shape: String, location_name: "ResourcePoolPath"))
    ResourceTargetMetadataForVmwareVm.add_member(:virtual_hardware_version, Shapes::ShapeRef.new(shape: String, location_name: "VirtualHardwareVersion"))
    ResourceTargetMetadataForVmwareVm.add_member(:vm_folder_path, Shapes::ShapeRef.new(shape: String, location_name: "VmFolderPath"))
    ResourceTargetMetadataForVmwareVm.add_member(:vm_name, Shapes::ShapeRef.new(shape: String, location_name: "VmName"))
    ResourceTargetMetadataForVmwareVm.add_member(:vm_mo_id, Shapes::ShapeRef.new(shape: MoId, location_name: "VmMoId"))
    ResourceTargetMetadataForVmwareVm.add_member(:vmware_tools_status, Shapes::ShapeRef.new(shape: String, location_name: "VmwareToolsStatus"))
    ResourceTargetMetadataForVmwareVm.struct_class = Types::ResourceTargetMetadataForVmwareVm

    ResourceTargetTagKeyToSyncList.member = Shapes::ShapeRef.new(shape: ResourceTargetTagKeyToSync)

    ResourceTargetTagsOnCreate.key = Shapes::ShapeRef.new(shape: TagKey)
    ResourceTargetTagsOnCreate.value = Shapes::ShapeRef.new(shape: TagValue)

    ServerFilesystemPostBackupScript.add_member(:script_params, Shapes::ShapeRef.new(shape: StringMax256, location_name: "ScriptParams"))
    ServerFilesystemPostBackupScript.add_member(:script_path, Shapes::ShapeRef.new(shape: ServerFilesystemBackupScriptPath, required: true, location_name: "ScriptPath"))
    ServerFilesystemPostBackupScript.add_member(:timeout_in_minutes, Shapes::ShapeRef.new(shape: ServerFilesystemPostBackupScriptTimeoutInMinutesInteger, location_name: "TimeoutInMinutes"))
    ServerFilesystemPostBackupScript.struct_class = Types::ServerFilesystemPostBackupScript

    ServerFilesystemPreBackupScript.add_member(:continue_backup_on_script_failure, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "ContinueBackupOnScriptFailure"))
    ServerFilesystemPreBackupScript.add_member(:script_params, Shapes::ShapeRef.new(shape: StringMax256, location_name: "ScriptParams"))
    ServerFilesystemPreBackupScript.add_member(:script_path, Shapes::ShapeRef.new(shape: ServerFilesystemBackupScriptPath, required: true, location_name: "ScriptPath"))
    ServerFilesystemPreBackupScript.add_member(:timeout_in_minutes, Shapes::ShapeRef.new(shape: ServerFilesystemPreBackupScriptTimeoutInMinutesInteger, location_name: "TimeoutInMinutes"))
    ServerFilesystemPreBackupScript.struct_class = Types::ServerFilesystemPreBackupScript

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Message"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ServiceQuotaResourceType, location_name: "ResourceType"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "ResourceId"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "ServiceCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SizingBackupConfiguration.add_member(:vmware_vm, Shapes::ShapeRef.new(shape: SizingStandardBackupConfiguration, location_name: "VmwareVm"))
    SizingBackupConfiguration.add_member(:mssql_database, Shapes::ShapeRef.new(shape: SizingDatabaseBackupConfiguration, location_name: "MssqlDatabase"))
    SizingBackupConfiguration.add_member(:oracle_database, Shapes::ShapeRef.new(shape: SizingDatabaseBackupConfiguration, location_name: "OracleDatabase"))
    SizingBackupConfiguration.add_member(:nas, Shapes::ShapeRef.new(shape: SizingNasBackupConfiguration, location_name: "Nas"))
    SizingBackupConfiguration.add_member(:physical_server, Shapes::ShapeRef.new(shape: SizingStandardBackupConfiguration, location_name: "PhysicalServer"))
    SizingBackupConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SizingBackupConfiguration.add_member_subclass(:vmware_vm, Types::SizingBackupConfiguration::VmwareVm)
    SizingBackupConfiguration.add_member_subclass(:mssql_database, Types::SizingBackupConfiguration::MssqlDatabase)
    SizingBackupConfiguration.add_member_subclass(:oracle_database, Types::SizingBackupConfiguration::OracleDatabase)
    SizingBackupConfiguration.add_member_subclass(:nas, Types::SizingBackupConfiguration::Nas)
    SizingBackupConfiguration.add_member_subclass(:physical_server, Types::SizingBackupConfiguration::PhysicalServer)
    SizingBackupConfiguration.add_member_subclass(:unknown, Types::SizingBackupConfiguration::Unknown)
    SizingBackupConfiguration.struct_class = Types::SizingBackupConfiguration

    SizingBackupRule.add_member(:frequency, Shapes::ShapeRef.new(shape: SizingBackupRuleFrequencyInteger, location_name: "Frequency"))
    SizingBackupRule.add_member(:frequency_unit, Shapes::ShapeRef.new(shape: SizingIntervalUnit, location_name: "FrequencyUnit"))
    SizingBackupRule.add_member(:delete_after_days, Shapes::ShapeRef.new(shape: SizingBackupRuleDeleteAfterDaysLong, location_name: "DeleteAfterDays"))
    SizingBackupRule.add_member(:enable_continuous_backup, Shapes::ShapeRef.new(shape: Boolean, location_name: "EnableContinuousBackup"))
    SizingBackupRule.add_member(:log_backup_frequency_in_minutes, Shapes::ShapeRef.new(shape: SizingBackupRuleLogBackupFrequencyInMinutesInteger, location_name: "LogBackupFrequencyInMinutes"))
    SizingBackupRule.struct_class = Types::SizingBackupRule

    SizingDatabaseBackupConfiguration.add_member(:backup_rules, Shapes::ShapeRef.new(shape: SizingDatabaseBackupConfigurationBackupRulesList, required: true, location_name: "BackupRules"))
    SizingDatabaseBackupConfiguration.add_member(:full_backup_after_days, Shapes::ShapeRef.new(shape: SizingDatabaseBackupConfigurationFullBackupAfterDaysInteger, required: true, location_name: "FullBackupAfterDays"))
    SizingDatabaseBackupConfiguration.add_member(:log_change_rate_percent, Shapes::ShapeRef.new(shape: SizingDatabaseBackupConfigurationLogChangeRatePercentDouble, location_name: "LogChangeRatePercent"))
    SizingDatabaseBackupConfiguration.struct_class = Types::SizingDatabaseBackupConfiguration

    SizingDatabaseBackupConfigurationBackupRulesList.member = Shapes::ShapeRef.new(shape: SizingBackupRule)

    SizingNasBackupConfiguration.add_member(:data_profile, Shapes::ShapeRef.new(shape: SizingNasDataProfile, required: true, location_name: "DataProfile"))
    SizingNasBackupConfiguration.add_member(:initial_file_count_in_millions, Shapes::ShapeRef.new(shape: SizingNasBackupConfigurationInitialFileCountInMillionsDouble, required: true, location_name: "InitialFileCountInMillions"))
    SizingNasBackupConfiguration.add_member(:backup_rules, Shapes::ShapeRef.new(shape: SizingNasBackupConfigurationBackupRulesList, required: true, location_name: "BackupRules"))
    SizingNasBackupConfiguration.struct_class = Types::SizingNasBackupConfiguration

    SizingNasBackupConfigurationBackupRulesList.member = Shapes::ShapeRef.new(shape: SizingBackupRule)

    SizingProjection.add_member(:year, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "Year"))
    SizingProjection.add_member(:required_node_count, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "RequiredNodeCount"))
    SizingProjection.add_member(:data_storage_size_ti_b_per_node, Shapes::ShapeRef.new(shape: Double, required: true, location_name: "DataStorageSizeTiBPerNode"))
    SizingProjection.add_member(:metadata_storage_size_ti_b_per_node, Shapes::ShapeRef.new(shape: Double, required: true, location_name: "MetadataStorageSizeTiBPerNode"))
    SizingProjection.struct_class = Types::SizingProjection

    SizingProjectionList.member = Shapes::ShapeRef.new(shape: SizingProjection)

    SizingStandardBackupConfiguration.add_member(:backup_rules, Shapes::ShapeRef.new(shape: SizingStandardBackupConfigurationBackupRulesList, required: true, location_name: "BackupRules"))
    SizingStandardBackupConfiguration.struct_class = Types::SizingStandardBackupConfiguration

    SizingStandardBackupConfigurationBackupRulesList.member = Shapes::ShapeRef.new(shape: SizingBackupRule)

    SizingWorkload.add_member(:initial_size_ti_b, Shapes::ShapeRef.new(shape: SizingWorkloadInitialSizeTiBDouble, required: true, location_name: "InitialSizeTiB"))
    SizingWorkload.add_member(:change_rate_percent, Shapes::ShapeRef.new(shape: SizingWorkloadChangeRatePercentDouble, required: true, location_name: "ChangeRatePercent"))
    SizingWorkload.add_member(:annual_growth_rate_percent, Shapes::ShapeRef.new(shape: SizingWorkloadAnnualGrowthRatePercentDouble, required: true, location_name: "AnnualGrowthRatePercent"))
    SizingWorkload.add_member(:completion_window_minutes, Shapes::ShapeRef.new(shape: SizingWorkloadCompletionWindowMinutesInteger, location_name: "CompletionWindowMinutes"))
    SizingWorkload.add_member(:enable_copy_to_cloud, Shapes::ShapeRef.new(shape: Boolean, location_name: "EnableCopyToCloud"))
    SizingWorkload.add_member(:backup_configuration, Shapes::ShapeRef.new(shape: SizingBackupConfiguration, required: true, location_name: "BackupConfiguration"))
    SizingWorkload.struct_class = Types::SizingWorkload

    SizingWorkloadList.member = Shapes::ShapeRef.new(shape: SizingWorkload)

    StartResourceProviderAgentUpgradeInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location: "uri", location_name: "Arn"))
    StartResourceProviderAgentUpgradeInput.struct_class = Types::StartResourceProviderAgentUpgradeInput

    StartResourceProviderAgentUpgradeOutput.add_member(:upgrade_started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpgradeStartedAt"))
    StartResourceProviderAgentUpgradeOutput.struct_class = Types::StartResourceProviderAgentUpgradeOutput

    StartResourceProviderMigrationInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location: "uri", location_name: "Arn"))
    StartResourceProviderMigrationInput.add_member(:destination_appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "DestinationApplianceArn"))
    StartResourceProviderMigrationInput.struct_class = Types::StartResourceProviderMigrationInput

    StartResourceProviderMigrationOutput.add_member(:migration_started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "MigrationStartedAt"))
    StartResourceProviderMigrationOutput.struct_class = Types::StartResourceProviderMigrationOutput

    StartResourceProviderSyncInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location: "uri", location_name: "Arn"))
    StartResourceProviderSyncInput.struct_class = Types::StartResourceProviderSyncInput

    StartResourceProviderSyncOutput.add_member(:sync_started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "SyncStartedAt"))
    StartResourceProviderSyncOutput.struct_class = Types::StartResourceProviderSyncOutput

    StringList.member = Shapes::ShapeRef.new(shape: String)

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location: "uri", location_name: "ResourceArn"))
    TagResourceInput.add_member(:tags, Shapes::ShapeRef.new(shape: AwsTagMap, required: true, location_name: "Tags"))
    TagResourceInput.struct_class = Types::TagResourceInput

    TagResourceOutput.struct_class = Types::TagResourceOutput

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UntagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location: "uri", location_name: "ResourceArn"))
    UntagResourceInput.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location_name: "TagKeys"))
    UntagResourceInput.struct_class = Types::UntagResourceInput

    UntagResourceOutput.struct_class = Types::UntagResourceOutput

    UpdateApplianceInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location: "uri", location_name: "ApplianceArn"))
    UpdateApplianceInput.add_member(:appliance_name, Shapes::ShapeRef.new(shape: String, location_name: "ApplianceName"))
    UpdateApplianceInput.add_member(:appliance_iam_role_arn, Shapes::ShapeRef.new(shape: RoleArn, location_name: "ApplianceIamRoleArn"))
    UpdateApplianceInput.add_member(:node_fault_tolerance, Shapes::ShapeRef.new(shape: Integer, location_name: "NodeFaultTolerance"))
    UpdateApplianceInput.add_member(:network_configuration, Shapes::ShapeRef.new(shape: ApplianceNetworkConfigurationForUpdate, location_name: "NetworkConfiguration"))
    UpdateApplianceInput.add_member(:appliance_operation_mode, Shapes::ShapeRef.new(shape: ApplianceOperationModeForUpdate, location_name: "ApplianceOperationMode"))
    UpdateApplianceInput.struct_class = Types::UpdateApplianceInput

    UpdateApplianceOutput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    UpdateApplianceOutput.add_member(:appliance_name, Shapes::ShapeRef.new(shape: String, location_name: "ApplianceName"))
    UpdateApplianceOutput.add_member(:appliance_operation_mode, Shapes::ShapeRef.new(shape: ApplianceOperationMode, location_name: "ApplianceOperationMode"))
    UpdateApplianceOutput.struct_class = Types::UpdateApplianceOutput

    UpdateResourceProviderInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceProviderArn, required: true, location: "uri", location_name: "Arn"))
    UpdateResourceProviderInput.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "Name"))
    UpdateResourceProviderInput.add_member(:provider_configuration, Shapes::ShapeRef.new(shape: ResourceProviderConfiguration, location_name: "ProviderConfiguration"))
    UpdateResourceProviderInput.add_member(:secret_configuration_arn, Shapes::ShapeRef.new(shape: SecretConfigurationArn, location_name: "SecretConfigurationArn"))
    UpdateResourceProviderInput.add_member(:target_configuration, Shapes::ShapeRef.new(shape: ResourceTargetConfigurations, location_name: "TargetConfiguration"))
    UpdateResourceProviderInput.add_member(:target_tags_on_create, Shapes::ShapeRef.new(shape: ResourceTargetTagsOnCreate, location_name: "TargetTagsOnCreate"))
    UpdateResourceProviderInput.add_member(:target_tag_keys_to_sync, Shapes::ShapeRef.new(shape: ResourceTargetTagKeyToSyncList, location_name: "TargetTagKeysToSync"))
    UpdateResourceProviderInput.add_member(:auto_delete_not_found_targets_after_days, Shapes::ShapeRef.new(shape: UpdateResourceProviderInputAutoDeleteNotFoundTargetsAfterDaysInteger, location_name: "AutoDeleteNotFoundTargetsAfterDays"))
    UpdateResourceProviderInput.struct_class = Types::UpdateResourceProviderInput

    UpdateResourceProviderOutput.struct_class = Types::UpdateResourceProviderOutput

    UpdateResourceTargetInput.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceTargetArn, required: true, location: "uri", location_name: "Arn"))
    UpdateResourceTargetInput.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "Name"))
    UpdateResourceTargetInput.add_member(:target_configuration, Shapes::ShapeRef.new(shape: ResourceTargetConfiguration, location_name: "TargetConfiguration"))
    UpdateResourceTargetInput.add_member(:target_configuration_source, Shapes::ShapeRef.new(shape: ResourceTargetConfigurationSource, location_name: "TargetConfigurationSource"))
    UpdateResourceTargetInput.struct_class = Types::UpdateResourceTargetInput

    UpdateResourceTargetOutput.struct_class = Types::UpdateResourceTargetOutput

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Message"))
    ValidationException.struct_class = Types::ValidationException

    VerifiedApplianceNodeList.member = Shapes::ShapeRef.new(shape: VerifiedApplianceNodeListMember)

    VerifiedApplianceNodeListMember.add_member(:node_arn, Shapes::ShapeRef.new(shape: NodeArn, required: true, location_name: "NodeArn"))
    VerifiedApplianceNodeListMember.add_member(:node_management_status, Shapes::ShapeRef.new(shape: NodeManagementStatus, required: true, location_name: "NodeManagementStatus"))
    VerifiedApplianceNodeListMember.struct_class = Types::VerifiedApplianceNodeListMember

    VerifyNodesInput.add_member(:appliance_arn, Shapes::ShapeRef.new(shape: ApplianceArn, required: true, location_name: "ApplianceArn"))
    VerifyNodesInput.add_member(:node_arns, Shapes::ShapeRef.new(shape: NodeArnList, required: true, location_name: "NodeArns"))
    VerifyNodesInput.struct_class = Types::VerifyNodesInput

    VerifyNodesOutput.add_member(:verified_nodes, Shapes::ShapeRef.new(shape: VerifiedApplianceNodeList, required: true, location_name: "VerifiedNodes"))
    VerifyNodesOutput.struct_class = Types::VerifyNodesOutput


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-01-01"

      api.metadata = {
        "apiVersion" => "2026-01-01",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "backup-external",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS Backup External",
        "serviceId" => "Backup External",
        "signatureVersion" => "v4",
        "signingName" => "backup-external",
        "uid" => "backup-external-2026-01-01",
      }

      api.add_operation(:associate_disk, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateDisk"
        o.http_method = "POST"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/node/{NodeArn}/associate-disk"
        o.input = Shapes::ShapeRef.new(shape: AssociateDiskInput)
        o.output = Shapes::ShapeRef.new(shape: AssociateDiskOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_appliance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAppliance"
        o.http_method = "POST"
        o.http_request_uri = "/appliances/appliance"
        o.input = Shapes::ShapeRef.new(shape: CreateApplianceInput)
        o.output = Shapes::ShapeRef.new(shape: CreateApplianceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_resource_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateResourceProvider"
        o.http_method = "POST"
        o.http_request_uri = "/resources/providers"
        o.input = Shapes::ShapeRef.new(shape: CreateResourceProviderInput)
        o.output = Shapes::ShapeRef.new(shape: CreateResourceProviderOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_appliance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAppliance"
        o.http_method = "DELETE"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}"
        o.input = Shapes::ShapeRef.new(shape: DeleteApplianceInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteApplianceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_node, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteNode"
        o.http_method = "DELETE"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/node/{NodeArn}"
        o.input = Shapes::ShapeRef.new(shape: DeleteNodeInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteNodeOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_resource_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteResourceProvider"
        o.http_method = "DELETE"
        o.http_request_uri = "/resources/providers/{Arn}"
        o.input = Shapes::ShapeRef.new(shape: DeleteResourceProviderInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteResourceProviderOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_resource_target, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteResourceTarget"
        o.http_method = "DELETE"
        o.http_request_uri = "/resources/targets/{Arn}"
        o.input = Shapes::ShapeRef.new(shape: DeleteResourceTargetInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteResourceTargetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_activation_credentials, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetActivationCredentials"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/activation-credentials/{ApplianceArn}"
        o.input = Shapes::ShapeRef.new(shape: GetActivationCredentialsInput)
        o.output = Shapes::ShapeRef.new(shape: GetActivationCredentialsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_agent_download, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAgentDownload"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/agent"
        o.input = Shapes::ShapeRef.new(shape: GetAgentDownloadInput)
        o.output = Shapes::ShapeRef.new(shape: GetAgentDownloadOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_agent_upgrade_settings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAgentUpgradeSettings"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/agent-upgrade-settings"
        o.input = Shapes::ShapeRef.new(shape: GetAgentUpgradeSettingsInput)
        o.output = Shapes::ShapeRef.new(shape: GetAgentUpgradeSettingsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_appliance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAppliance"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}"
        o.input = Shapes::ShapeRef.new(shape: GetApplianceInput)
        o.output = Shapes::ShapeRef.new(shape: GetApplianceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_appliance_sizing_recommendation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetApplianceSizingRecommendation"
        o.http_method = "POST"
        o.http_request_uri = "/appliances/sizing-recommendation"
        o.input = Shapes::ShapeRef.new(shape: GetApplianceSizingRecommendationInput)
        o.output = Shapes::ShapeRef.new(shape: GetApplianceSizingRecommendationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_node, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNode"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/node/{NodeArn}"
        o.input = Shapes::ShapeRef.new(shape: GetNodeInput)
        o.output = Shapes::ShapeRef.new(shape: GetNodeOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_resource_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourceProvider"
        o.http_method = "GET"
        o.http_request_uri = "/resources/providers/{Arn}"
        o.input = Shapes::ShapeRef.new(shape: GetResourceProviderInput)
        o.output = Shapes::ShapeRef.new(shape: GetResourceProviderOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_resource_target, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourceTarget"
        o.http_method = "GET"
        o.http_request_uri = "/resources/targets/{Arn}"
        o.input = Shapes::ShapeRef.new(shape: GetResourceTargetInput)
        o.output = Shapes::ShapeRef.new(shape: GetResourceTargetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:list_appliances, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAppliances"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/appliance"
        o.input = Shapes::ShapeRef.new(shape: ListAppliancesInput)
        o.output = Shapes::ShapeRef.new(shape: ListAppliancesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_disks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDisks"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/node/{NodeArn}/disks"
        o.input = Shapes::ShapeRef.new(shape: ListDisksInput)
        o.output = Shapes::ShapeRef.new(shape: ListDisksOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_nodes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListNodes"
        o.http_method = "GET"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/nodes"
        o.input = Shapes::ShapeRef.new(shape: ListNodesInput)
        o.output = Shapes::ShapeRef.new(shape: ListNodesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_resource_providers, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListResourceProviders"
        o.http_method = "GET"
        o.http_request_uri = "/resources/providers"
        o.input = Shapes::ShapeRef.new(shape: ListResourceProvidersInput)
        o.output = Shapes::ShapeRef.new(shape: ListResourceProvidersOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_resource_targets, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListResourceTargets"
        o.http_method = "GET"
        o.http_request_uri = "/resources/targets"
        o.input = Shapes::ShapeRef.new(shape: ListResourceTargetsInput)
        o.output = Shapes::ShapeRef.new(shape: ListResourceTargetsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_tags, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTags"
        o.http_method = "GET"
        o.http_request_uri = "/tags/{ResourceArn}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsInput)
        o.output = Shapes::ShapeRef.new(shape: ListTagsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_agent_upgrade_settings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutAgentUpgradeSettings"
        o.http_method = "PUT"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}/agent-upgrade-settings"
        o.input = Shapes::ShapeRef.new(shape: PutAgentUpgradeSettingsInput)
        o.output = Shapes::ShapeRef.new(shape: PutAgentUpgradeSettingsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_resource_provider_agent_upgrade, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartResourceProviderAgentUpgrade"
        o.http_method = "PUT"
        o.http_request_uri = "/resources/providers/{Arn}/agent-upgrade"
        o.input = Shapes::ShapeRef.new(shape: StartResourceProviderAgentUpgradeInput)
        o.output = Shapes::ShapeRef.new(shape: StartResourceProviderAgentUpgradeOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_resource_provider_migration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartResourceProviderMigration"
        o.http_method = "PUT"
        o.http_request_uri = "/resources/providers/{Arn}/migrate"
        o.input = Shapes::ShapeRef.new(shape: StartResourceProviderMigrationInput)
        o.output = Shapes::ShapeRef.new(shape: StartResourceProviderMigrationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_resource_provider_sync, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartResourceProviderSync"
        o.http_method = "PUT"
        o.http_request_uri = "/resources/providers/{Arn}/sync"
        o.input = Shapes::ShapeRef.new(shape: StartResourceProviderSyncInput)
        o.output = Shapes::ShapeRef.new(shape: StartResourceProviderSyncOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{ResourceArn}/add"
        o.input = Shapes::ShapeRef.new(shape: TagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: TagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{ResourceArn}/remove"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_appliance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAppliance"
        o.http_method = "PATCH"
        o.http_request_uri = "/appliances/appliance/{ApplianceArn}"
        o.input = Shapes::ShapeRef.new(shape: UpdateApplianceInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateApplianceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_resource_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateResourceProvider"
        o.http_method = "PATCH"
        o.http_request_uri = "/resources/providers/{Arn}"
        o.input = Shapes::ShapeRef.new(shape: UpdateResourceProviderInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateResourceProviderOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_resource_target, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateResourceTarget"
        o.http_method = "PATCH"
        o.http_request_uri = "/resources/targets/{Arn}"
        o.input = Shapes::ShapeRef.new(shape: UpdateResourceTargetInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateResourceTargetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:verify_nodes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "VerifyNodes"
        o.http_method = "POST"
        o.http_request_uri = "/appliances/node/verify-nodes"
        o.input = Shapes::ShapeRef.new(shape: VerifyNodesInput)
        o.output = Shapes::ShapeRef.new(shape: VerifyNodesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)
    end

  end
end
