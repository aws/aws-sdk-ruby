# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::AmplifyGen3
  # @api private
  module ClientApi

    include Seahorse::Model

    AcceptForkPullRequestDeploymentRequest = Shapes::StructureShape.new(name: 'AcceptForkPullRequestDeploymentRequest')
    AcceptForkPullRequestDeploymentResponse = Shapes::StructureShape.new(name: 'AcceptForkPullRequestDeploymentResponse')
    AccessControlGrantType = Shapes::StringShape.new(name: 'AccessControlGrantType')
    AccessControlRule = Shapes::UnionShape.new(name: 'AccessControlRule')
    AccessControlScope = Shapes::StringShape.new(name: 'AccessControlScope')
    AccessControlStatus = Shapes::StringShape.new(name: 'AccessControlStatus')
    AccessControlSummary = Shapes::StructureShape.new(name: 'AccessControlSummary')
    AccessControlSummaryList = Shapes::ListShape.new(name: 'AccessControlSummaryList')
    AccessControlTokenType = Shapes::StringShape.new(name: 'AccessControlTokenType')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessLogConfig = Shapes::StructureShape.new(name: 'AccessLogConfig')
    AccessLogConfigRequest = Shapes::StructureShape.new(name: 'AccessLogConfigRequest')
    AccessRuleCondition = Shapes::StructureShape.new(name: 'AccessRuleCondition')
    AccessRuleConditionKeyString = Shapes::StringShape.new(name: 'AccessRuleConditionKeyString')
    AccessRuleConditionList = Shapes::ListShape.new(name: 'AccessRuleConditionList')
    AccessRuleConditionValueString = Shapes::StringShape.new(name: 'AccessRuleConditionValueString')
    AccessRuleOperator = Shapes::StringShape.new(name: 'AccessRuleOperator')
    AliasArn = Shapes::StringShape.new(name: 'AliasArn')
    AliasName = Shapes::StringShape.new(name: 'AliasName')
    AliasRouting = Shapes::StructureShape.new(name: 'AliasRouting')
    AliasSummary = Shapes::StructureShape.new(name: 'AliasSummary')
    AliasSummaryList = Shapes::ListShape.new(name: 'AliasSummaryList')
    AliasType = Shapes::StringShape.new(name: 'AliasType')
    AliasUrl = Shapes::StringShape.new(name: 'AliasUrl')
    ApiKey = Shapes::StringShape.new(name: 'ApiKey')
    ApiKeyId = Shapes::StringShape.new(name: 'ApiKeyId')
    ApiKeyStatus = Shapes::StringShape.new(name: 'ApiKeyStatus')
    ApiKeySummary = Shapes::StructureShape.new(name: 'ApiKeySummary')
    ApiKeySummaryList = Shapes::ListShape.new(name: 'ApiKeySummaryList')
    AppArn = Shapes::StringShape.new(name: 'AppArn')
    AppBackend = Shapes::StructureShape.new(name: 'AppBackend')
    AppBackendRequest = Shapes::StructureShape.new(name: 'AppBackendRequest')
    AppBackendRequestMigrationsDirectoryString = Shapes::StringShape.new(name: 'AppBackendRequestMigrationsDirectoryString')
    AppBuildConfig = Shapes::StructureShape.new(name: 'AppBuildConfig')
    AppBuildConfigBuildCommandString = Shapes::StringShape.new(name: 'AppBuildConfigBuildCommandString')
    AppBuildConfigInstallCommandString = Shapes::StringShape.new(name: 'AppBuildConfigInstallCommandString')
    AppBuildConfigOutputDirectoryString = Shapes::StringShape.new(name: 'AppBuildConfigOutputDirectoryString')
    AppBuildConfigRequest = Shapes::StructureShape.new(name: 'AppBuildConfigRequest')
    AppBuildConfigRequestBuildCommandString = Shapes::StringShape.new(name: 'AppBuildConfigRequestBuildCommandString')
    AppBuildConfigRequestInstallCommandString = Shapes::StringShape.new(name: 'AppBuildConfigRequestInstallCommandString')
    AppBuildConfigRequestOutputDirectoryString = Shapes::StringShape.new(name: 'AppBuildConfigRequestOutputDirectoryString')
    AppBuildConfigRequestRootDirectoryString = Shapes::StringShape.new(name: 'AppBuildConfigRequestRootDirectoryString')
    AppBuildConfigRootDirectoryString = Shapes::StringShape.new(name: 'AppBuildConfigRootDirectoryString')
    AppEnvironmentType = Shapes::StringShape.new(name: 'AppEnvironmentType')
    AppGitHubSource = Shapes::StructureShape.new(name: 'AppGitHubSource')
    AppGitHubSourceRepositoryUrlString = Shapes::StringShape.new(name: 'AppGitHubSourceRepositoryUrlString')
    AppGitHubSourceRequest = Shapes::StructureShape.new(name: 'AppGitHubSourceRequest')
    AppGitHubSourceRequestProductionBranchString = Shapes::StringShape.new(name: 'AppGitHubSourceRequestProductionBranchString')
    AppGitHubSourceRequestRepositoryUrlString = Shapes::StringShape.new(name: 'AppGitHubSourceRequestRepositoryUrlString')
    AppGitLabSource = Shapes::StructureShape.new(name: 'AppGitLabSource')
    AppGitLabSourceOwnerString = Shapes::StringShape.new(name: 'AppGitLabSourceOwnerString')
    AppGitLabSourceRepositoryUrlString = Shapes::StringShape.new(name: 'AppGitLabSourceRepositoryUrlString')
    AppGitLabSourceRequest = Shapes::StructureShape.new(name: 'AppGitLabSourceRequest')
    AppGitLabSourceRequestOwnerString = Shapes::StringShape.new(name: 'AppGitLabSourceRequestOwnerString')
    AppGitLabSourceRequestProductionBranchString = Shapes::StringShape.new(name: 'AppGitLabSourceRequestProductionBranchString')
    AppGitLabSourceRequestRepositoryUrlString = Shapes::StringShape.new(name: 'AppGitLabSourceRequestRepositoryUrlString')
    AppLimit = Shapes::StructureShape.new(name: 'AppLimit')
    AppLimitList = Shapes::ListShape.new(name: 'AppLimitList')
    AppName = Shapes::StringShape.new(name: 'AppName')
    AppSourceConfig = Shapes::UnionShape.new(name: 'AppSourceConfig')
    AppSourceConfigRequest = Shapes::UnionShape.new(name: 'AppSourceConfigRequest')
    AppSummary = Shapes::StructureShape.new(name: 'AppSummary')
    AppSummaryList = Shapes::ListShape.new(name: 'AppSummaryList')
    AppUpdateBuildConfigRequest = Shapes::StructureShape.new(name: 'AppUpdateBuildConfigRequest')
    AppUpdateBuildConfigRequestBuildCommandString = Shapes::StringShape.new(name: 'AppUpdateBuildConfigRequestBuildCommandString')
    AppUpdateBuildConfigRequestInstallCommandString = Shapes::StringShape.new(name: 'AppUpdateBuildConfigRequestInstallCommandString')
    AppUpdateBuildConfigRequestOutputDirectoryString = Shapes::StringShape.new(name: 'AppUpdateBuildConfigRequestOutputDirectoryString')
    AppUpdateBuildConfigRequestRootDirectoryString = Shapes::StringShape.new(name: 'AppUpdateBuildConfigRequestRootDirectoryString')
    AppUpdateGitHubSourceRequest = Shapes::StructureShape.new(name: 'AppUpdateGitHubSourceRequest')
    AppUpdateGitHubSourceRequestRepositoryUrlString = Shapes::StringShape.new(name: 'AppUpdateGitHubSourceRequestRepositoryUrlString')
    AppUpdateGitLabSourceRequest = Shapes::StructureShape.new(name: 'AppUpdateGitLabSourceRequest')
    AppUpdateGitLabSourceRequestOwnerString = Shapes::StringShape.new(name: 'AppUpdateGitLabSourceRequestOwnerString')
    AppUpdateGitLabSourceRequestRepositoryUrlString = Shapes::StringShape.new(name: 'AppUpdateGitLabSourceRequestRepositoryUrlString')
    AppUpdateSourceConfigRequest = Shapes::UnionShape.new(name: 'AppUpdateSourceConfigRequest')
    AppUpdateWebConfigRequest = Shapes::StructureShape.new(name: 'AppUpdateWebConfigRequest')
    AppWebConfig = Shapes::StructureShape.new(name: 'AppWebConfig')
    AppWebConfigRequest = Shapes::StructureShape.new(name: 'AppWebConfigRequest')
    AuthConfigDocument = Shapes::StringShape.new(name: 'AuthConfigDocument')
    BackendDatabaseUsage = Shapes::StructureShape.new(name: 'BackendDatabaseUsage')
    BackendStatus = Shapes::StringShape.new(name: 'BackendStatus')
    BedrockConfiguration = Shapes::StructureShape.new(name: 'BedrockConfiguration')
    BedrockConfigurationModelIdString = Shapes::StringShape.new(name: 'BedrockConfigurationModelIdString')
    BedrockConfigurationRegionNameString = Shapes::StringShape.new(name: 'BedrockConfigurationRegionNameString')
    Blob = Shapes::BlobShape.new(name: 'Blob')
    BranchArn = Shapes::StringShape.new(name: 'BranchArn')
    BranchBackend = Shapes::StructureShape.new(name: 'BranchBackend')
    BranchDatabaseConfiguration = Shapes::StructureShape.new(name: 'BranchDatabaseConfiguration')
    BranchDatabaseConnection = Shapes::StructureShape.new(name: 'BranchDatabaseConnection')
    BranchDatabaseUsage = Shapes::StructureShape.new(name: 'BranchDatabaseUsage')
    BranchList = Shapes::ListShape.new(name: 'BranchList')
    BranchMatchPatterns = Shapes::ListShape.new(name: 'BranchMatchPatterns')
    BranchMatchPatternsMemberString = Shapes::StringShape.new(name: 'BranchMatchPatternsMemberString')
    BranchName = Shapes::StringShape.new(name: 'BranchName')
    BranchStatus = Shapes::StringShape.new(name: 'BranchStatus')
    BranchSummary = Shapes::StructureShape.new(name: 'BranchSummary')
    BranchUrl = Shapes::StringShape.new(name: 'BranchUrl')
    BuildStep = Shapes::StructureShape.new(name: 'BuildStep')
    CacheTag = Shapes::StringShape.new(name: 'CacheTag')
    CacheTagList = Shapes::ListShape.new(name: 'CacheTagList')
    CancelGradualRolloutRequest = Shapes::StructureShape.new(name: 'CancelGradualRolloutRequest')
    CancelGradualRolloutResponse = Shapes::StructureShape.new(name: 'CancelGradualRolloutResponse')
    CertificateStatus = Shapes::StringShape.new(name: 'CertificateStatus')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    CloudWatchLogsDeliveryConfig = Shapes::StructureShape.new(name: 'CloudWatchLogsDeliveryConfig')
    CloudWatchLogsDeliveryConfigLogGroupArnString = Shapes::StringShape.new(name: 'CloudWatchLogsDeliveryConfigLogGroupArnString')
    CloudWatchLogsDeliveryConfigRequest = Shapes::StructureShape.new(name: 'CloudWatchLogsDeliveryConfigRequest')
    CloudWatchLogsDeliveryStatus = Shapes::StringShape.new(name: 'CloudWatchLogsDeliveryStatus')
    CommitSha = Shapes::StringShape.new(name: 'CommitSha')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConnectionId = Shapes::StringShape.new(name: 'ConnectionId')
    ConnectionType = Shapes::StringShape.new(name: 'ConnectionType')
    ConnectionTypeList = Shapes::ListShape.new(name: 'ConnectionTypeList')
    ConnectorReferenceSummary = Shapes::StructureShape.new(name: 'ConnectorReferenceSummary')
    ConnectorReferenceSummaryList = Shapes::ListShape.new(name: 'ConnectorReferenceSummaryList')
    CookieMaxAgeSeconds = Shapes::IntegerShape.new(name: 'CookieMaxAgeSeconds')
    CreateAppRequest = Shapes::StructureShape.new(name: 'CreateAppRequest')
    CreateAppResponse = Shapes::StructureShape.new(name: 'CreateAppResponse')
    CreateDeploymentRequest = Shapes::StructureShape.new(name: 'CreateDeploymentRequest')
    CreateDeploymentResponse = Shapes::StructureShape.new(name: 'CreateDeploymentResponse')
    CreateDomainAssociationRequest = Shapes::StructureShape.new(name: 'CreateDomainAssociationRequest')
    CreateDomainAssociationResponse = Shapes::StructureShape.new(name: 'CreateDomainAssociationResponse')
    CreateEnvironmentRequest = Shapes::StructureShape.new(name: 'CreateEnvironmentRequest')
    CreateEnvironmentResponse = Shapes::StructureShape.new(name: 'CreateEnvironmentResponse')
    CreateIntegrationConfigurationRequest = Shapes::StructureShape.new(name: 'CreateIntegrationConfigurationRequest')
    CreateIntegrationConfigurationResponse = Shapes::StructureShape.new(name: 'CreateIntegrationConfigurationResponse')
    CreateIntegrationConnectionRequest = Shapes::StructureShape.new(name: 'CreateIntegrationConnectionRequest')
    CreateIntegrationConnectionResponse = Shapes::StructureShape.new(name: 'CreateIntegrationConnectionResponse')
    CreateNetworkConnectorRequest = Shapes::StructureShape.new(name: 'CreateNetworkConnectorRequest')
    CreateNetworkConnectorResponse = Shapes::StructureShape.new(name: 'CreateNetworkConnectorResponse')
    CreateSourceUploadRequest = Shapes::StructureShape.new(name: 'CreateSourceUploadRequest')
    CreateSourceUploadResponse = Shapes::StructureShape.new(name: 'CreateSourceUploadResponse')
    CustomConfiguration = Shapes::StructureShape.new(name: 'CustomConfiguration')
    CustomConfigurationResourceArnString = Shapes::StringShape.new(name: 'CustomConfigurationResourceArnString')
    CustomDomainName = Shapes::StringShape.new(name: 'CustomDomainName')
    DatabaseCloudWatchLogsDeliveryConfig = Shapes::StructureShape.new(name: 'DatabaseCloudWatchLogsDeliveryConfig')
    DatabaseCloudWatchLogsDeliveryConfigLogGroupArnString = Shapes::StringShape.new(name: 'DatabaseCloudWatchLogsDeliveryConfigLogGroupArnString')
    DatabaseCloudWatchLogsDeliveryConfigRequest = Shapes::StructureShape.new(name: 'DatabaseCloudWatchLogsDeliveryConfigRequest')
    DatabaseCloudWatchLogsDeliveryStatus = Shapes::StringShape.new(name: 'DatabaseCloudWatchLogsDeliveryStatus')
    DatabaseConfig = Shapes::StructureShape.new(name: 'DatabaseConfig')
    DatabaseConfigRequest = Shapes::StructureShape.new(name: 'DatabaseConfigRequest')
    DatabaseConfigRequestBackupRetentionDaysInteger = Shapes::IntegerShape.new(name: 'DatabaseConfigRequestBackupRetentionDaysInteger')
    DatabaseConfigRequestMaxBackendCapacityUnitsInteger = Shapes::IntegerShape.new(name: 'DatabaseConfigRequestMaxBackendCapacityUnitsInteger')
    DatabaseLogConfig = Shapes::StructureShape.new(name: 'DatabaseLogConfig')
    DatabaseLogConfigRequest = Shapes::StructureShape.new(name: 'DatabaseLogConfigRequest')
    DatabaseS3DeliveryConfig = Shapes::StructureShape.new(name: 'DatabaseS3DeliveryConfig')
    DatabaseS3DeliveryConfigBucketArnString = Shapes::StringShape.new(name: 'DatabaseS3DeliveryConfigBucketArnString')
    DatabaseS3DeliveryConfigRequest = Shapes::StructureShape.new(name: 'DatabaseS3DeliveryConfigRequest')
    DatabaseS3DeliveryConfigRequestBucketArnString = Shapes::StringShape.new(name: 'DatabaseS3DeliveryConfigRequestBucketArnString')
    DatabaseS3DeliveryStatus = Shapes::StringShape.new(name: 'DatabaseS3DeliveryStatus')
    DefaultEnvironmentConfiguration = Shapes::StructureShape.new(name: 'DefaultEnvironmentConfiguration')
    DefaultEnvironmentsConfiguration = Shapes::ListShape.new(name: 'DefaultEnvironmentsConfiguration')
    DeleteAliasRequest = Shapes::StructureShape.new(name: 'DeleteAliasRequest')
    DeleteAliasResponse = Shapes::StructureShape.new(name: 'DeleteAliasResponse')
    DeleteAppRequest = Shapes::StructureShape.new(name: 'DeleteAppRequest')
    DeleteAppResponse = Shapes::StructureShape.new(name: 'DeleteAppResponse')
    DeleteBackendFromAppRequest = Shapes::StructureShape.new(name: 'DeleteBackendFromAppRequest')
    DeleteBackendFromAppResponse = Shapes::StructureShape.new(name: 'DeleteBackendFromAppResponse')
    DeleteBranchRequest = Shapes::StructureShape.new(name: 'DeleteBranchRequest')
    DeleteBranchResponse = Shapes::StructureShape.new(name: 'DeleteBranchResponse')
    DeleteDeploymentRequest = Shapes::StructureShape.new(name: 'DeleteDeploymentRequest')
    DeleteDeploymentResponse = Shapes::StructureShape.new(name: 'DeleteDeploymentResponse')
    DeleteDomainAssociationRequest = Shapes::StructureShape.new(name: 'DeleteDomainAssociationRequest')
    DeleteDomainAssociationResponse = Shapes::StructureShape.new(name: 'DeleteDomainAssociationResponse')
    DeleteEnvironmentRequest = Shapes::StructureShape.new(name: 'DeleteEnvironmentRequest')
    DeleteEnvironmentResponse = Shapes::StructureShape.new(name: 'DeleteEnvironmentResponse')
    DeleteEnvironmentVariablesRequest = Shapes::StructureShape.new(name: 'DeleteEnvironmentVariablesRequest')
    DeleteEnvironmentVariablesResponse = Shapes::StructureShape.new(name: 'DeleteEnvironmentVariablesResponse')
    DeleteGitConnectionRequest = Shapes::StructureShape.new(name: 'DeleteGitConnectionRequest')
    DeleteIdentityProviderConfigRequest = Shapes::StructureShape.new(name: 'DeleteIdentityProviderConfigRequest')
    DeleteIdentityProviderConfigResponse = Shapes::StructureShape.new(name: 'DeleteIdentityProviderConfigResponse')
    DeleteIntegrationConfigurationRequest = Shapes::StructureShape.new(name: 'DeleteIntegrationConfigurationRequest')
    DeleteIntegrationConfigurationResponse = Shapes::StructureShape.new(name: 'DeleteIntegrationConfigurationResponse')
    DeleteIntegrationConnectionRequest = Shapes::StructureShape.new(name: 'DeleteIntegrationConnectionRequest')
    DeleteIntegrationConnectionResponse = Shapes::StructureShape.new(name: 'DeleteIntegrationConnectionResponse')
    DeleteNetworkConnectorRequest = Shapes::StructureShape.new(name: 'DeleteNetworkConnectorRequest')
    DeleteNetworkConnectorResponse = Shapes::StructureShape.new(name: 'DeleteNetworkConnectorResponse')
    DeleteSourceUploadRequest = Shapes::StructureShape.new(name: 'DeleteSourceUploadRequest')
    DeployStep = Shapes::StructureShape.new(name: 'DeployStep')
    DeploymentArn = Shapes::StringShape.new(name: 'DeploymentArn')
    DeploymentBackend = Shapes::StructureShape.new(name: 'DeploymentBackend')
    DeploymentBranch = Shapes::StructureShape.new(name: 'DeploymentBranch')
    DeploymentBranchBackend = Shapes::StructureShape.new(name: 'DeploymentBranchBackend')
    DeploymentGitSource = Shapes::StructureShape.new(name: 'DeploymentGitSource')
    DeploymentGitSourceRequest = Shapes::StructureShape.new(name: 'DeploymentGitSourceRequest')
    DeploymentGitSourceRequestGitRefString = Shapes::StringShape.new(name: 'DeploymentGitSourceRequestGitRefString')
    DeploymentId = Shapes::StringShape.new(name: 'DeploymentId')
    DeploymentManualUploadSource = Shapes::StructureShape.new(name: 'DeploymentManualUploadSource')
    DeploymentManualUploadSourceRequest = Shapes::StructureShape.new(name: 'DeploymentManualUploadSourceRequest')
    DeploymentSourceConfig = Shapes::UnionShape.new(name: 'DeploymentSourceConfig')
    DeploymentSourceConfigRequest = Shapes::UnionShape.new(name: 'DeploymentSourceConfigRequest')
    DeploymentStatus = Shapes::StringShape.new(name: 'DeploymentStatus')
    DeploymentStatusReasonCode = Shapes::StringShape.new(name: 'DeploymentStatusReasonCode')
    DeploymentStepStatus = Shapes::StringShape.new(name: 'DeploymentStepStatus')
    DeploymentSteps = Shapes::StructureShape.new(name: 'DeploymentSteps')
    DeploymentSummary = Shapes::StructureShape.new(name: 'DeploymentSummary')
    DeploymentSummaryList = Shapes::ListShape.new(name: 'DeploymentSummaryList')
    DeploymentTriggerEvent = Shapes::StringShape.new(name: 'DeploymentTriggerEvent')
    DeploymentTriggerEvents = Shapes::ListShape.new(name: 'DeploymentTriggerEvents')
    Description = Shapes::StringShape.new(name: 'Description')
    Digest = Shapes::StringShape.new(name: 'Digest')
    DisableAccessControlRequest = Shapes::StructureShape.new(name: 'DisableAccessControlRequest')
    DisableAccessControlResponse = Shapes::StructureShape.new(name: 'DisableAccessControlResponse')
    DnsManagementType = Shapes::StringShape.new(name: 'DnsManagementType')
    DnsRecord = Shapes::StructureShape.new(name: 'DnsRecord')
    DnsRecordList = Shapes::ListShape.new(name: 'DnsRecordList')
    DnsRecordPurpose = Shapes::StringShape.new(name: 'DnsRecordPurpose')
    DnsRecordType = Shapes::StringShape.new(name: 'DnsRecordType')
    DomainAssociationAccountSummary = Shapes::StructureShape.new(name: 'DomainAssociationAccountSummary')
    DomainAssociationAccountSummaryList = Shapes::ListShape.new(name: 'DomainAssociationAccountSummaryList')
    DomainAssociationArn = Shapes::StringShape.new(name: 'DomainAssociationArn')
    DomainAssociationStatus = Shapes::StringShape.new(name: 'DomainAssociationStatus')
    DomainAssociationSummary = Shapes::StructureShape.new(name: 'DomainAssociationSummary')
    DomainAssociationSummaryList = Shapes::ListShape.new(name: 'DomainAssociationSummaryList')
    DomainConnectCallbackUrl = Shapes::StringShape.new(name: 'DomainConnectCallbackUrl')
    DomainConnectProviderDisplayName = Shapes::StringShape.new(name: 'DomainConnectProviderDisplayName')
    DomainConnectProviderId = Shapes::StringShape.new(name: 'DomainConnectProviderId')
    DomainConnectRedirectUrl = Shapes::StringShape.new(name: 'DomainConnectRedirectUrl')
    DomainConnectStatus = Shapes::StringShape.new(name: 'DomainConnectStatus')
    DomainName = Shapes::StringShape.new(name: 'DomainName')
    DomainStatusReasonCode = Shapes::StringShape.new(name: 'DomainStatusReasonCode')
    Double = Shapes::FloatShape.new(name: 'Double')
    DsqlConfiguration = Shapes::StructureShape.new(name: 'DsqlConfiguration')
    DsqlConfigurationClusterArnString = Shapes::StringShape.new(name: 'DsqlConfigurationClusterArnString')
    DsqlConfigurationDatabaseUserString = Shapes::StringShape.new(name: 'DsqlConfigurationDatabaseUserString')
    EnableAccessControlRequest = Shapes::StructureShape.new(name: 'EnableAccessControlRequest')
    EnableAccessControlResponse = Shapes::StructureShape.new(name: 'EnableAccessControlResponse')
    EnvironmentAliasConfig = Shapes::StructureShape.new(name: 'EnvironmentAliasConfig')
    EnvironmentAliasRoutingMode = Shapes::StringShape.new(name: 'EnvironmentAliasRoutingMode')
    EnvironmentArn = Shapes::StringShape.new(name: 'EnvironmentArn')
    EnvironmentBackend = Shapes::StructureShape.new(name: 'EnvironmentBackend')
    EnvironmentBackendConfigRequest = Shapes::StructureShape.new(name: 'EnvironmentBackendConfigRequest')
    EnvironmentBackendSummary = Shapes::StructureShape.new(name: 'EnvironmentBackendSummary')
    EnvironmentGitSource = Shapes::StructureShape.new(name: 'EnvironmentGitSource')
    EnvironmentGitSourceRequest = Shapes::StructureShape.new(name: 'EnvironmentGitSourceRequest')
    EnvironmentName = Shapes::StringShape.new(name: 'EnvironmentName')
    EnvironmentNetworkConfig = Shapes::StructureShape.new(name: 'EnvironmentNetworkConfig')
    EnvironmentNetworkConfigRequest = Shapes::StructureShape.new(name: 'EnvironmentNetworkConfigRequest')
    EnvironmentPermissionsConfigRequest = Shapes::StructureShape.new(name: 'EnvironmentPermissionsConfigRequest')
    EnvironmentRoleArn = Shapes::StringShape.new(name: 'EnvironmentRoleArn')
    EnvironmentRolePermissionMode = Shapes::StringShape.new(name: 'EnvironmentRolePermissionMode')
    EnvironmentSourceConfig = Shapes::UnionShape.new(name: 'EnvironmentSourceConfig')
    EnvironmentSourceConfigRequest = Shapes::UnionShape.new(name: 'EnvironmentSourceConfigRequest')
    EnvironmentSummary = Shapes::StructureShape.new(name: 'EnvironmentSummary')
    EnvironmentSummaryList = Shapes::ListShape.new(name: 'EnvironmentSummaryList')
    EnvironmentType = Shapes::StringShape.new(name: 'EnvironmentType')
    EnvironmentUpdateBackendRequest = Shapes::StructureShape.new(name: 'EnvironmentUpdateBackendRequest')
    EnvironmentUpdateNetworkConfigRequest = Shapes::StructureShape.new(name: 'EnvironmentUpdateNetworkConfigRequest')
    EnvironmentUpdateSourceConfigRequest = Shapes::UnionShape.new(name: 'EnvironmentUpdateSourceConfigRequest')
    EnvironmentUpdateWebConfigRequest = Shapes::StructureShape.new(name: 'EnvironmentUpdateWebConfigRequest')
    EnvironmentVariableComment = Shapes::StringShape.new(name: 'EnvironmentVariableComment')
    EnvironmentVariableInput = Shapes::StructureShape.new(name: 'EnvironmentVariableInput')
    EnvironmentVariableInputList = Shapes::ListShape.new(name: 'EnvironmentVariableInputList')
    EnvironmentVariableKey = Shapes::StringShape.new(name: 'EnvironmentVariableKey')
    EnvironmentVariableKeyList = Shapes::ListShape.new(name: 'EnvironmentVariableKeyList')
    EnvironmentVariableOutput = Shapes::StructureShape.new(name: 'EnvironmentVariableOutput')
    EnvironmentVariableOutputList = Shapes::ListShape.new(name: 'EnvironmentVariableOutputList')
    EnvironmentVariableScope = Shapes::StringShape.new(name: 'EnvironmentVariableScope')
    EnvironmentVariableSourceIntegrationArn = Shapes::StringShape.new(name: 'EnvironmentVariableSourceIntegrationArn')
    EnvironmentVariableType = Shapes::StringShape.new(name: 'EnvironmentVariableType')
    EnvironmentVariableValue = Shapes::StringShape.new(name: 'EnvironmentVariableValue')
    EnvironmentWebConfig = Shapes::StructureShape.new(name: 'EnvironmentWebConfig')
    EnvironmentWebConfigRequest = Shapes::StructureShape.new(name: 'EnvironmentWebConfigRequest')
    EnvironmentWebConfigSummary = Shapes::StructureShape.new(name: 'EnvironmentWebConfigSummary')
    ExpirationPeriodSeconds = Shapes::IntegerShape.new(name: 'ExpirationPeriodSeconds')
    FileReference = Shapes::StructureShape.new(name: 'FileReference')
    FileReferenceList = Shapes::ListShape.new(name: 'FileReferenceList')
    FolderReference = Shapes::StructureShape.new(name: 'FolderReference')
    FolderReferenceList = Shapes::ListShape.new(name: 'FolderReferenceList')
    ForkPullRequestAcceptanceOutcome = Shapes::StringShape.new(name: 'ForkPullRequestAcceptanceOutcome')
    GetAccessControlRequest = Shapes::StructureShape.new(name: 'GetAccessControlRequest')
    GetAccessControlResponse = Shapes::StructureShape.new(name: 'GetAccessControlResponse')
    GetAliasRequest = Shapes::StructureShape.new(name: 'GetAliasRequest')
    GetAliasResponse = Shapes::StructureShape.new(name: 'GetAliasResponse')
    GetApiKeyRequest = Shapes::StructureShape.new(name: 'GetApiKeyRequest')
    GetApiKeyResponse = Shapes::StructureShape.new(name: 'GetApiKeyResponse')
    GetAppRequest = Shapes::StructureShape.new(name: 'GetAppRequest')
    GetAppResponse = Shapes::StructureShape.new(name: 'GetAppResponse')
    GetBranchRequest = Shapes::StructureShape.new(name: 'GetBranchRequest')
    GetBranchResponse = Shapes::StructureShape.new(name: 'GetBranchResponse')
    GetDeploymentRequest = Shapes::StructureShape.new(name: 'GetDeploymentRequest')
    GetDeploymentResponse = Shapes::StructureShape.new(name: 'GetDeploymentResponse')
    GetDomainAssociationRequest = Shapes::StructureShape.new(name: 'GetDomainAssociationRequest')
    GetDomainAssociationResponse = Shapes::StructureShape.new(name: 'GetDomainAssociationResponse')
    GetDomainConnectUrlRequest = Shapes::StructureShape.new(name: 'GetDomainConnectUrlRequest')
    GetDomainConnectUrlResponse = Shapes::StructureShape.new(name: 'GetDomainConnectUrlResponse')
    GetEnvironmentRequest = Shapes::StructureShape.new(name: 'GetEnvironmentRequest')
    GetEnvironmentResponse = Shapes::StructureShape.new(name: 'GetEnvironmentResponse')
    GetEnvironmentsForNetworkConnectorRequest = Shapes::StructureShape.new(name: 'GetEnvironmentsForNetworkConnectorRequest')
    GetEnvironmentsForNetworkConnectorResponse = Shapes::StructureShape.new(name: 'GetEnvironmentsForNetworkConnectorResponse')
    GetFileRequest = Shapes::StructureShape.new(name: 'GetFileRequest')
    GetFileResponse = Shapes::StructureShape.new(name: 'GetFileResponse')
    GetFolderRequest = Shapes::StructureShape.new(name: 'GetFolderRequest')
    GetFolderResponse = Shapes::StructureShape.new(name: 'GetFolderResponse')
    GetIdentityProviderConfigRequest = Shapes::StructureShape.new(name: 'GetIdentityProviderConfigRequest')
    GetIdentityProviderConfigResponse = Shapes::StructureShape.new(name: 'GetIdentityProviderConfigResponse')
    GetIntegrationConfigurationRequest = Shapes::StructureShape.new(name: 'GetIntegrationConfigurationRequest')
    GetIntegrationConfigurationResponse = Shapes::StructureShape.new(name: 'GetIntegrationConfigurationResponse')
    GetIntegrationConnectionRequest = Shapes::StructureShape.new(name: 'GetIntegrationConnectionRequest')
    GetIntegrationConnectionResponse = Shapes::StructureShape.new(name: 'GetIntegrationConnectionResponse')
    GetNetworkConnectorRequest = Shapes::StructureShape.new(name: 'GetNetworkConnectorRequest')
    GetNetworkConnectorResponse = Shapes::StructureShape.new(name: 'GetNetworkConnectorResponse')
    GetRestoreWindowRequest = Shapes::StructureShape.new(name: 'GetRestoreWindowRequest')
    GetRestoreWindowResponse = Shapes::StructureShape.new(name: 'GetRestoreWindowResponse')
    GetSourceUploadRequest = Shapes::StructureShape.new(name: 'GetSourceUploadRequest')
    GetSourceUploadResponse = Shapes::StructureShape.new(name: 'GetSourceUploadResponse')
    GitBranchList = Shapes::ListShape.new(name: 'GitBranchList')
    GitBranchName = Shapes::StringShape.new(name: 'GitBranchName')
    GitBranchSummary = Shapes::StructureShape.new(name: 'GitBranchSummary')
    GitConnectionDisconnectedException = Shapes::StructureShape.new(name: 'GitConnectionDisconnectedException')
    GitConnectionList = Shapes::ListShape.new(name: 'GitConnectionList')
    GitConnectionSummary = Shapes::StructureShape.new(name: 'GitConnectionSummary')
    GitFilePath = Shapes::StringShape.new(name: 'GitFilePath')
    GitOwnerName = Shapes::StringShape.new(name: 'GitOwnerName')
    GitProvider = Shapes::StringShape.new(name: 'GitProvider')
    GitRepositoryName = Shapes::StringShape.new(name: 'GitRepositoryName')
    GitRepositoryPath = Shapes::StringShape.new(name: 'GitRepositoryPath')
    GradualRolloutConfig = Shapes::UnionShape.new(name: 'GradualRolloutConfig')
    GradualRolloutState = Shapes::StructureShape.new(name: 'GradualRolloutState')
    GradualRolloutStateCurrentStageIndexInteger = Shapes::IntegerShape.new(name: 'GradualRolloutStateCurrentStageIndexInteger')
    GradualRolloutStatus = Shapes::StringShape.new(name: 'GradualRolloutStatus')
    IamIdentityCenterConfig = Shapes::StructureShape.new(name: 'IamIdentityCenterConfig')
    IdentityProviderConfig = Shapes::UnionShape.new(name: 'IdentityProviderConfig')
    IdentityProviderConfigRequest = Shapes::UnionShape.new(name: 'IdentityProviderConfigRequest')
    IdentityProviderName = Shapes::StringShape.new(name: 'IdentityProviderName')
    IdentityProviderStatus = Shapes::StringShape.new(name: 'IdentityProviderStatus')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    IntegrationArn = Shapes::StringShape.new(name: 'IntegrationArn')
    IntegrationConfigurationSummary = Shapes::StructureShape.new(name: 'IntegrationConfigurationSummary')
    IntegrationConfigurationSummaryList = Shapes::ListShape.new(name: 'IntegrationConfigurationSummaryList')
    IntegrationConnectionSummary = Shapes::StructureShape.new(name: 'IntegrationConnectionSummary')
    IntegrationConnectionSummaryList = Shapes::ListShape.new(name: 'IntegrationConnectionSummaryList')
    IntegrationEnvironmentVariable = Shapes::StructureShape.new(name: 'IntegrationEnvironmentVariable')
    IntegrationEnvironmentVariableDescriptor = Shapes::StructureShape.new(name: 'IntegrationEnvironmentVariableDescriptor')
    IntegrationEnvironmentVariableDescriptorList = Shapes::ListShape.new(name: 'IntegrationEnvironmentVariableDescriptorList')
    IntegrationEnvironmentVariableInput = Shapes::StructureShape.new(name: 'IntegrationEnvironmentVariableInput')
    IntegrationEnvironmentVariableInputList = Shapes::ListShape.new(name: 'IntegrationEnvironmentVariableInputList')
    IntegrationEnvironmentVariableKeyList = Shapes::ListShape.new(name: 'IntegrationEnvironmentVariableKeyList')
    IntegrationEnvironmentVariableList = Shapes::ListShape.new(name: 'IntegrationEnvironmentVariableList')
    IntegrationName = Shapes::StringShape.new(name: 'IntegrationName')
    IntegrationType = Shapes::StructureShape.new(name: 'IntegrationType')
    IntegrationTypeId = Shapes::StringShape.new(name: 'IntegrationTypeId')
    IntegrationTypeList = Shapes::ListShape.new(name: 'IntegrationTypeList')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    ListAccessControlsRequest = Shapes::StructureShape.new(name: 'ListAccessControlsRequest')
    ListAccessControlsResponse = Shapes::StructureShape.new(name: 'ListAccessControlsResponse')
    ListAliasesRequest = Shapes::StructureShape.new(name: 'ListAliasesRequest')
    ListAliasesResponse = Shapes::StructureShape.new(name: 'ListAliasesResponse')
    ListApiKeysRequest = Shapes::StructureShape.new(name: 'ListApiKeysRequest')
    ListApiKeysResponse = Shapes::StructureShape.new(name: 'ListApiKeysResponse')
    ListAppsRequest = Shapes::StructureShape.new(name: 'ListAppsRequest')
    ListAppsResponse = Shapes::StructureShape.new(name: 'ListAppsResponse')
    ListBranchesRequest = Shapes::StructureShape.new(name: 'ListBranchesRequest')
    ListBranchesResponse = Shapes::StructureShape.new(name: 'ListBranchesResponse')
    ListDeploymentsForAppRequest = Shapes::StructureShape.new(name: 'ListDeploymentsForAppRequest')
    ListDeploymentsForAppResponse = Shapes::StructureShape.new(name: 'ListDeploymentsForAppResponse')
    ListDeploymentsForEnvironmentRequest = Shapes::StructureShape.new(name: 'ListDeploymentsForEnvironmentRequest')
    ListDeploymentsForEnvironmentResponse = Shapes::StructureShape.new(name: 'ListDeploymentsForEnvironmentResponse')
    ListDomainAssociationsForAccountRequest = Shapes::StructureShape.new(name: 'ListDomainAssociationsForAccountRequest')
    ListDomainAssociationsForAccountResponse = Shapes::StructureShape.new(name: 'ListDomainAssociationsForAccountResponse')
    ListDomainAssociationsForAppRequest = Shapes::StructureShape.new(name: 'ListDomainAssociationsForAppRequest')
    ListDomainAssociationsForAppResponse = Shapes::StructureShape.new(name: 'ListDomainAssociationsForAppResponse')
    ListEnvironmentVariablesRequest = Shapes::StructureShape.new(name: 'ListEnvironmentVariablesRequest')
    ListEnvironmentVariablesResponse = Shapes::StructureShape.new(name: 'ListEnvironmentVariablesResponse')
    ListEnvironmentsRequest = Shapes::StructureShape.new(name: 'ListEnvironmentsRequest')
    ListEnvironmentsResponse = Shapes::StructureShape.new(name: 'ListEnvironmentsResponse')
    ListGitBranchesRequest = Shapes::StructureShape.new(name: 'ListGitBranchesRequest')
    ListGitBranchesResponse = Shapes::StructureShape.new(name: 'ListGitBranchesResponse')
    ListGitConnectionsRequest = Shapes::StructureShape.new(name: 'ListGitConnectionsRequest')
    ListGitConnectionsResponse = Shapes::StructureShape.new(name: 'ListGitConnectionsResponse')
    ListIntegrationConfigurationsRequest = Shapes::StructureShape.new(name: 'ListIntegrationConfigurationsRequest')
    ListIntegrationConfigurationsResponse = Shapes::StructureShape.new(name: 'ListIntegrationConfigurationsResponse')
    ListIntegrationConnectionsRequest = Shapes::StructureShape.new(name: 'ListIntegrationConnectionsRequest')
    ListIntegrationConnectionsResponse = Shapes::StructureShape.new(name: 'ListIntegrationConnectionsResponse')
    ListIntegrationTypesRequest = Shapes::StructureShape.new(name: 'ListIntegrationTypesRequest')
    ListIntegrationTypesResponse = Shapes::StructureShape.new(name: 'ListIntegrationTypesResponse')
    ListNetworkConnectorsRequest = Shapes::StructureShape.new(name: 'ListNetworkConnectorsRequest')
    ListNetworkConnectorsResponse = Shapes::StructureShape.new(name: 'ListNetworkConnectorsResponse')
    ListPlanViolationsRequest = Shapes::StructureShape.new(name: 'ListPlanViolationsRequest')
    ListPlanViolationsResponse = Shapes::StructureShape.new(name: 'ListPlanViolationsResponse')
    ListRepositoriesRequest = Shapes::StructureShape.new(name: 'ListRepositoriesRequest')
    ListRepositoriesResponse = Shapes::StructureShape.new(name: 'ListRepositoriesResponse')
    ListSourceUploadsRequest = Shapes::StructureShape.new(name: 'ListSourceUploadsRequest')
    ListSourceUploadsResponse = Shapes::StructureShape.new(name: 'ListSourceUploadsResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    Long = Shapes::IntegerShape.new(name: 'Long')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    MigrationName = Shapes::StringShape.new(name: 'MigrationName')
    MigrationNameList = Shapes::ListShape.new(name: 'MigrationNameList')
    MigrationStep = Shapes::StructureShape.new(name: 'MigrationStep')
    MigrationsDirectory = Shapes::StringShape.new(name: 'MigrationsDirectory')
    NetworkConnectorArn = Shapes::StringShape.new(name: 'NetworkConnectorArn')
    NetworkConnectorName = Shapes::StringShape.new(name: 'NetworkConnectorName')
    NetworkConnectorRoleArn = Shapes::StringShape.new(name: 'NetworkConnectorRoleArn')
    NetworkConnectorStatus = Shapes::StringShape.new(name: 'NetworkConnectorStatus')
    NetworkConnectorSummary = Shapes::StructureShape.new(name: 'NetworkConnectorSummary')
    NetworkConnectorSummaryList = Shapes::ListShape.new(name: 'NetworkConnectorSummaryList')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    NoSource = Shapes::StructureShape.new(name: 'NoSource')
    OidcClientSecret = Shapes::StringShape.new(name: 'OidcClientSecret')
    OidcConfig = Shapes::StructureShape.new(name: 'OidcConfig')
    OidcConfigAuthorizationEndpointString = Shapes::StringShape.new(name: 'OidcConfigAuthorizationEndpointString')
    OidcConfigClientIdString = Shapes::StringShape.new(name: 'OidcConfigClientIdString')
    OidcConfigIssuerUrlString = Shapes::StringShape.new(name: 'OidcConfigIssuerUrlString')
    OidcConfigOutput = Shapes::StructureShape.new(name: 'OidcConfigOutput')
    OidcConfigTokenEndpointString = Shapes::StringShape.new(name: 'OidcConfigTokenEndpointString')
    OptionalNetworkConnectorArn = Shapes::StringShape.new(name: 'OptionalNetworkConnectorArn')
    OwnershipVerificationStatus = Shapes::StringShape.new(name: 'OwnershipVerificationStatus')
    PlanTier = Shapes::StringShape.new(name: 'PlanTier')
    PlanViolation = Shapes::StructureShape.new(name: 'PlanViolation')
    PlanViolationList = Shapes::ListShape.new(name: 'PlanViolationList')
    PlanViolationMessageString = Shapes::StringShape.new(name: 'PlanViolationMessageString')
    PresetConfig = Shapes::StructureShape.new(name: 'PresetConfig')
    PresignedUrl = Shapes::StringShape.new(name: 'PresignedUrl')
    ProviderType = Shapes::StringShape.new(name: 'ProviderType')
    PublishableKeyAction = Shapes::StringShape.new(name: 'PublishableKeyAction')
    PullRequestNumber = Shapes::StringShape.new(name: 'PullRequestNumber')
    PutEnvironmentVariablesRequest = Shapes::StructureShape.new(name: 'PutEnvironmentVariablesRequest')
    PutEnvironmentVariablesResponse = Shapes::StructureShape.new(name: 'PutEnvironmentVariablesResponse')
    PutIdentityProviderConfigRequest = Shapes::StructureShape.new(name: 'PutIdentityProviderConfigRequest')
    PutIdentityProviderConfigResponse = Shapes::StructureShape.new(name: 'PutIdentityProviderConfigResponse')
    RedirectRouting = Shapes::StructureShape.new(name: 'RedirectRouting')
    RedirectStatusCode = Shapes::StringShape.new(name: 'RedirectStatusCode')
    RedirectTargetUrl = Shapes::StringShape.new(name: 'RedirectTargetUrl')
    RefreshTokenStrategy = Shapes::StringShape.new(name: 'RefreshTokenStrategy')
    RegionLimit = Shapes::StructureShape.new(name: 'RegionLimit')
    RegionLimitList = Shapes::ListShape.new(name: 'RegionLimitList')
    RepositoryList = Shapes::ListShape.new(name: 'RepositoryList')
    RepositorySummary = Shapes::StructureShape.new(name: 'RepositorySummary')
    RequestParamsMap = Shapes::MapShape.new(name: 'RequestParamsMap')
    ResetCacheInput = Shapes::StructureShape.new(name: 'ResetCacheInput')
    ResetCacheOutput = Shapes::StructureShape.new(name: 'ResetCacheOutput')
    ResourceArn = Shapes::StringShape.new(name: 'ResourceArn')
    ResourceConfiguration = Shapes::UnionShape.new(name: 'ResourceConfiguration')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    RestoreBranchRequest = Shapes::StructureShape.new(name: 'RestoreBranchRequest')
    RestoreBranchResponse = Shapes::StructureShape.new(name: 'RestoreBranchResponse')
    RestoreSourceBranch = Shapes::StructureShape.new(name: 'RestoreSourceBranch')
    ResumeBackendRequest = Shapes::StructureShape.new(name: 'ResumeBackendRequest')
    ResumeBackendResponse = Shapes::StructureShape.new(name: 'ResumeBackendResponse')
    RevokeApiKeyRequest = Shapes::StructureShape.new(name: 'RevokeApiKeyRequest')
    RevokeApiKeyResponse = Shapes::StructureShape.new(name: 'RevokeApiKeyResponse')
    RoleNotAssumableException = Shapes::StructureShape.new(name: 'RoleNotAssumableException')
    RolloutPreset = Shapes::StringShape.new(name: 'RolloutPreset')
    RolloutStage = Shapes::StructureShape.new(name: 'RolloutStage')
    RolloutStageList = Shapes::ListShape.new(name: 'RolloutStageList')
    RolloutStageWeightInteger = Shapes::IntegerShape.new(name: 'RolloutStageWeightInteger')
    RotateIdentityProviderSecretRequest = Shapes::StructureShape.new(name: 'RotateIdentityProviderSecretRequest')
    RotateIdentityProviderSecretResponse = Shapes::StructureShape.new(name: 'RotateIdentityProviderSecretResponse')
    Routing = Shapes::UnionShape.new(name: 'Routing')
    RoutingConfig = Shapes::ListShape.new(name: 'RoutingConfig')
    RoutingConfigEntry = Shapes::StructureShape.new(name: 'RoutingConfigEntry')
    RoutingConfigEntryWeightInteger = Shapes::IntegerShape.new(name: 'RoutingConfigEntryWeightInteger')
    S3Configuration = Shapes::StructureShape.new(name: 'S3Configuration')
    S3ConfigurationBucketArnString = Shapes::StringShape.new(name: 'S3ConfigurationBucketArnString')
    S3DeliveryConfig = Shapes::StructureShape.new(name: 'S3DeliveryConfig')
    S3DeliveryConfigBucketArnString = Shapes::StringShape.new(name: 'S3DeliveryConfigBucketArnString')
    S3DeliveryConfigRequest = Shapes::StructureShape.new(name: 'S3DeliveryConfigRequest')
    S3DeliveryConfigRequestBucketArnString = Shapes::StringShape.new(name: 'S3DeliveryConfigRequestBucketArnString')
    S3DeliveryStatus = Shapes::StringShape.new(name: 'S3DeliveryStatus')
    SamplingPercentage = Shapes::IntegerShape.new(name: 'SamplingPercentage')
    SecurityGroupId = Shapes::StringShape.new(name: 'SecurityGroupId')
    SecurityGroupIdList = Shapes::ListShape.new(name: 'SecurityGroupIdList')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SessionPolicy = Shapes::StringShape.new(name: 'SessionPolicy')
    SizeInBytes = Shapes::IntegerShape.new(name: 'SizeInBytes')
    SkewProtectionConfig = Shapes::StructureShape.new(name: 'SkewProtectionConfig')
    SkewProtectionStatus = Shapes::StringShape.new(name: 'SkewProtectionStatus')
    SourceType = Shapes::StringShape.new(name: 'SourceType')
    SourceUploadId = Shapes::StringShape.new(name: 'SourceUploadId')
    SourceUploadSummary = Shapes::StructureShape.new(name: 'SourceUploadSummary')
    SourceUploadSummaryList = Shapes::ListShape.new(name: 'SourceUploadSummaryList')
    StartAuthorizationFlowRequest = Shapes::StructureShape.new(name: 'StartAuthorizationFlowRequest')
    StartAuthorizationFlowResponse = Shapes::StructureShape.new(name: 'StartAuthorizationFlowResponse')
    StartCacheRevalidationInput = Shapes::StructureShape.new(name: 'StartCacheRevalidationInput')
    StartCacheRevalidationOutput = Shapes::StructureShape.new(name: 'StartCacheRevalidationOutput')
    StatusReason = Shapes::StringShape.new(name: 'StatusReason')
    String = Shapes::StringShape.new(name: 'String')
    SubnetId = Shapes::StringShape.new(name: 'SubnetId')
    SubnetIdList = Shapes::ListShape.new(name: 'SubnetIdList')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagMapKeyString = Shapes::StringShape.new(name: 'TagMapKeyString')
    TagMapValueString = Shapes::StringShape.new(name: 'TagMapValueString')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagResourceResponse = Shapes::StructureShape.new(name: 'TagResourceResponse')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    TokenValidationList = Shapes::ListShape.new(name: 'TokenValidationList')
    Unit = Shapes::StructureShape.new(name: 'Unit')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UntagResourceResponse = Shapes::StructureShape.new(name: 'UntagResourceResponse')
    UpdateAccessControlRequest = Shapes::StructureShape.new(name: 'UpdateAccessControlRequest')
    UpdateAccessControlResponse = Shapes::StructureShape.new(name: 'UpdateAccessControlResponse')
    UpdateAliasRoutingRequest = Shapes::StructureShape.new(name: 'UpdateAliasRoutingRequest')
    UpdateAliasRoutingResponse = Shapes::StructureShape.new(name: 'UpdateAliasRoutingResponse')
    UpdateAppRequest = Shapes::StructureShape.new(name: 'UpdateAppRequest')
    UpdateAppResponse = Shapes::StructureShape.new(name: 'UpdateAppResponse')
    UpdateDomainAssociationRequest = Shapes::StructureShape.new(name: 'UpdateDomainAssociationRequest')
    UpdateDomainAssociationResponse = Shapes::StructureShape.new(name: 'UpdateDomainAssociationResponse')
    UpdateEnvironmentRequest = Shapes::StructureShape.new(name: 'UpdateEnvironmentRequest')
    UpdateEnvironmentResponse = Shapes::StructureShape.new(name: 'UpdateEnvironmentResponse')
    UpdateIntegrationConfigurationRequest = Shapes::StructureShape.new(name: 'UpdateIntegrationConfigurationRequest')
    UpdateIntegrationConfigurationResponse = Shapes::StructureShape.new(name: 'UpdateIntegrationConfigurationResponse')
    UpdateNetworkConnectorRequest = Shapes::StructureShape.new(name: 'UpdateNetworkConnectorRequest')
    UpdateNetworkConnectorResponse = Shapes::StructureShape.new(name: 'UpdateNetworkConnectorResponse')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ViolationCode = Shapes::StringShape.new(name: 'ViolationCode')
    ViolationResource = Shapes::StructureShape.new(name: 'ViolationResource')
    ViolationResourceArn = Shapes::StringShape.new(name: 'ViolationResourceArn')
    ViolationResourceList = Shapes::ListShape.new(name: 'ViolationResourceList')
    WafCloudWatchLogsDeliveryConfig = Shapes::StructureShape.new(name: 'WafCloudWatchLogsDeliveryConfig')
    WafCloudWatchLogsDeliveryConfigLogGroupArnString = Shapes::StringShape.new(name: 'WafCloudWatchLogsDeliveryConfigLogGroupArnString')
    WafCloudWatchLogsDeliveryConfigRequest = Shapes::StructureShape.new(name: 'WafCloudWatchLogsDeliveryConfigRequest')
    WafCloudWatchLogsDeliveryStatus = Shapes::StringShape.new(name: 'WafCloudWatchLogsDeliveryStatus')
    WafConfig = Shapes::StructureShape.new(name: 'WafConfig')
    WafConfigList = Shapes::ListShape.new(name: 'WafConfigList')
    WafConfigStatusReasonString = Shapes::StringShape.new(name: 'WafConfigStatusReasonString')
    WafLogConfig = Shapes::StructureShape.new(name: 'WafLogConfig')
    WafLogConfigList = Shapes::ListShape.new(name: 'WafLogConfigList')
    WafLogConfigRequest = Shapes::StructureShape.new(name: 'WafLogConfigRequest')
    WafLogConfigRequestList = Shapes::ListShape.new(name: 'WafLogConfigRequestList')
    WafLogScope = Shapes::StringShape.new(name: 'WafLogScope')
    WafS3DeliveryConfig = Shapes::StructureShape.new(name: 'WafS3DeliveryConfig')
    WafS3DeliveryConfigBucketArnString = Shapes::StringShape.new(name: 'WafS3DeliveryConfigBucketArnString')
    WafS3DeliveryConfigRequest = Shapes::StructureShape.new(name: 'WafS3DeliveryConfigRequest')
    WafS3DeliveryConfigRequestBucketArnString = Shapes::StringShape.new(name: 'WafS3DeliveryConfigRequestBucketArnString')
    WafS3DeliveryStatus = Shapes::StringShape.new(name: 'WafS3DeliveryStatus')
    WafStatus = Shapes::StringShape.new(name: 'WafStatus')
    WafStatusReasonCode = Shapes::StringShape.new(name: 'WafStatusReasonCode')
    WebAclArn = Shapes::StringShape.new(name: 'WebAclArn')
    ZipUpload = Shapes::StructureShape.new(name: 'ZipUpload')
    ZipUploadRequest = Shapes::StructureShape.new(name: 'ZipUploadRequest')

    AcceptForkPullRequestDeploymentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    AcceptForkPullRequestDeploymentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    AcceptForkPullRequestDeploymentRequest.add_member(:commit_sha, Shapes::ShapeRef.new(shape: CommitSha, required: true, location_name: "CommitSha"))
    AcceptForkPullRequestDeploymentRequest.add_member(:pull_request_number, Shapes::ShapeRef.new(shape: PullRequestNumber, location_name: "PullRequestNumber"))
    AcceptForkPullRequestDeploymentRequest.struct_class = Types::AcceptForkPullRequestDeploymentRequest

    AcceptForkPullRequestDeploymentResponse.add_member(:outcome, Shapes::ShapeRef.new(shape: ForkPullRequestAcceptanceOutcome, required: true, location_name: "Outcome"))
    AcceptForkPullRequestDeploymentResponse.struct_class = Types::AcceptForkPullRequestDeploymentResponse

    AccessControlRule.add_member(:any_authenticated_user, Shapes::ShapeRef.new(shape: Unit, location_name: "AnyAuthenticatedUser"))
    AccessControlRule.add_member(:user_claims, Shapes::ShapeRef.new(shape: AccessRuleConditionList, location_name: "UserClaims"))
    AccessControlRule.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AccessControlRule.add_member_subclass(:any_authenticated_user, Types::AccessControlRule::AnyAuthenticatedUser)
    AccessControlRule.add_member_subclass(:user_claims, Types::AccessControlRule::UserClaims)
    AccessControlRule.add_member_subclass(:unknown, Types::AccessControlRule::Unknown)
    AccessControlRule.struct_class = Types::AccessControlRule

    AccessControlSummary.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    AccessControlSummary.add_member(:provider_type, Shapes::ShapeRef.new(shape: ProviderType, location_name: "ProviderType"))
    AccessControlSummary.add_member(:scope, Shapes::ShapeRef.new(shape: AccessControlScope, location_name: "Scope"))
    AccessControlSummary.add_member(:rule, Shapes::ShapeRef.new(shape: AccessControlRule, location_name: "Rule"))
    AccessControlSummary.add_member(:status, Shapes::ShapeRef.new(shape: AccessControlStatus, required: true, location_name: "Status"))
    AccessControlSummary.add_member(:enabled_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EnabledAt"))
    AccessControlSummary.struct_class = Types::AccessControlSummary

    AccessControlSummaryList.member = Shapes::ShapeRef.new(shape: AccessControlSummary)

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AccessLogConfig.add_member(:cloud_watch_logs_config, Shapes::ShapeRef.new(shape: CloudWatchLogsDeliveryConfig, location_name: "CloudWatchLogsConfig"))
    AccessLogConfig.add_member(:s3_config, Shapes::ShapeRef.new(shape: S3DeliveryConfig, location_name: "S3Config"))
    AccessLogConfig.struct_class = Types::AccessLogConfig

    AccessLogConfigRequest.add_member(:cloud_watch_logs_config, Shapes::ShapeRef.new(shape: CloudWatchLogsDeliveryConfigRequest, location_name: "CloudWatchLogsConfig"))
    AccessLogConfigRequest.add_member(:s3_config, Shapes::ShapeRef.new(shape: S3DeliveryConfigRequest, location_name: "S3Config"))
    AccessLogConfigRequest.struct_class = Types::AccessLogConfigRequest

    AccessRuleCondition.add_member(:key, Shapes::ShapeRef.new(shape: AccessRuleConditionKeyString, required: true, location_name: "Key"))
    AccessRuleCondition.add_member(:operator, Shapes::ShapeRef.new(shape: AccessRuleOperator, location_name: "Operator"))
    AccessRuleCondition.add_member(:value, Shapes::ShapeRef.new(shape: AccessRuleConditionValueString, required: true, location_name: "Value"))
    AccessRuleCondition.struct_class = Types::AccessRuleCondition

    AccessRuleConditionList.member = Shapes::ShapeRef.new(shape: AccessRuleCondition)

    AliasRouting.add_member(:alias_arn, Shapes::ShapeRef.new(shape: AliasArn, required: true, location_name: "AliasArn"))
    AliasRouting.struct_class = Types::AliasRouting

    AliasSummary.add_member(:alias_name, Shapes::ShapeRef.new(shape: AliasName, required: true, location_name: "AliasName"))
    AliasSummary.add_member(:alias_arn, Shapes::ShapeRef.new(shape: AliasArn, required: true, location_name: "AliasArn"))
    AliasSummary.add_member(:type, Shapes::ShapeRef.new(shape: AliasType, required: true, location_name: "Type"))
    AliasSummary.add_member(:url, Shapes::ShapeRef.new(shape: AliasUrl, location_name: "Url"))
    AliasSummary.add_member(:routing_config, Shapes::ShapeRef.new(shape: RoutingConfig, location_name: "RoutingConfig"))
    AliasSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    AliasSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    AliasSummary.struct_class = Types::AliasSummary

    AliasSummaryList.member = Shapes::ShapeRef.new(shape: AliasSummary)

    ApiKeySummary.add_member(:api_key_id, Shapes::ShapeRef.new(shape: ApiKeyId, required: true, location_name: "ApiKeyId"))
    ApiKeySummary.add_member(:status, Shapes::ShapeRef.new(shape: ApiKeyStatus, required: true, location_name: "Status"))
    ApiKeySummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    ApiKeySummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    ApiKeySummary.struct_class = Types::ApiKeySummary

    ApiKeySummaryList.member = Shapes::ShapeRef.new(shape: ApiKeySummary)

    AppBackend.add_member(:migrations_directory, Shapes::ShapeRef.new(shape: MigrationsDirectory, location_name: "MigrationsDirectory"))
    AppBackend.add_member(:status, Shapes::ShapeRef.new(shape: BackendStatus, location_name: "Status"))
    AppBackend.add_member(:database_usage, Shapes::ShapeRef.new(shape: BackendDatabaseUsage, location_name: "DatabaseUsage"))
    AppBackend.struct_class = Types::AppBackend

    AppBackendRequest.add_member(:migrations_directory, Shapes::ShapeRef.new(shape: AppBackendRequestMigrationsDirectoryString, location_name: "MigrationsDirectory"))
    AppBackendRequest.struct_class = Types::AppBackendRequest

    AppBuildConfig.add_member(:install_command, Shapes::ShapeRef.new(shape: AppBuildConfigInstallCommandString, required: true, location_name: "InstallCommand"))
    AppBuildConfig.add_member(:build_command, Shapes::ShapeRef.new(shape: AppBuildConfigBuildCommandString, required: true, location_name: "BuildCommand"))
    AppBuildConfig.add_member(:root_directory, Shapes::ShapeRef.new(shape: AppBuildConfigRootDirectoryString, location_name: "RootDirectory"))
    AppBuildConfig.add_member(:output_directory, Shapes::ShapeRef.new(shape: AppBuildConfigOutputDirectoryString, required: true, location_name: "OutputDirectory"))
    AppBuildConfig.struct_class = Types::AppBuildConfig

    AppBuildConfigRequest.add_member(:install_command, Shapes::ShapeRef.new(shape: AppBuildConfigRequestInstallCommandString, location_name: "InstallCommand"))
    AppBuildConfigRequest.add_member(:build_command, Shapes::ShapeRef.new(shape: AppBuildConfigRequestBuildCommandString, location_name: "BuildCommand"))
    AppBuildConfigRequest.add_member(:root_directory, Shapes::ShapeRef.new(shape: AppBuildConfigRequestRootDirectoryString, location_name: "RootDirectory"))
    AppBuildConfigRequest.add_member(:output_directory, Shapes::ShapeRef.new(shape: AppBuildConfigRequestOutputDirectoryString, location_name: "OutputDirectory"))
    AppBuildConfigRequest.struct_class = Types::AppBuildConfigRequest

    AppGitHubSource.add_member(:repository_url, Shapes::ShapeRef.new(shape: AppGitHubSourceRepositoryUrlString, required: true, location_name: "RepositoryUrl"))
    AppGitHubSource.struct_class = Types::AppGitHubSource

    AppGitHubSourceRequest.add_member(:repository_url, Shapes::ShapeRef.new(shape: AppGitHubSourceRequestRepositoryUrlString, required: true, location_name: "RepositoryUrl"))
    AppGitHubSourceRequest.add_member(:production_branch, Shapes::ShapeRef.new(shape: AppGitHubSourceRequestProductionBranchString, required: true, location_name: "ProductionBranch"))
    AppGitHubSourceRequest.struct_class = Types::AppGitHubSourceRequest

    AppGitLabSource.add_member(:repository_url, Shapes::ShapeRef.new(shape: AppGitLabSourceRepositoryUrlString, required: true, location_name: "RepositoryUrl"))
    AppGitLabSource.add_member(:owner, Shapes::ShapeRef.new(shape: AppGitLabSourceOwnerString, required: true, location_name: "Owner"))
    AppGitLabSource.struct_class = Types::AppGitLabSource

    AppGitLabSourceRequest.add_member(:repository_url, Shapes::ShapeRef.new(shape: AppGitLabSourceRequestRepositoryUrlString, required: true, location_name: "RepositoryUrl"))
    AppGitLabSourceRequest.add_member(:owner, Shapes::ShapeRef.new(shape: AppGitLabSourceRequestOwnerString, required: true, location_name: "Owner"))
    AppGitLabSourceRequest.add_member(:production_branch, Shapes::ShapeRef.new(shape: AppGitLabSourceRequestProductionBranchString, required: true, location_name: "ProductionBranch"))
    AppGitLabSourceRequest.struct_class = Types::AppGitLabSourceRequest

    AppLimit.add_member(:arn, Shapes::ShapeRef.new(shape: ViolationResourceArn, required: true, location_name: "Arn"))
    AppLimit.add_member(:region, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Region"))
    AppLimit.add_member(:current, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "Current"))
    AppLimit.add_member(:target_limit, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "TargetLimit"))
    AppLimit.struct_class = Types::AppLimit

    AppLimitList.member = Shapes::ShapeRef.new(shape: AppLimit)

    AppSourceConfig.add_member(:git_hub_source, Shapes::ShapeRef.new(shape: AppGitHubSource, location_name: "GitHubSource"))
    AppSourceConfig.add_member(:git_lab_source, Shapes::ShapeRef.new(shape: AppGitLabSource, location_name: "GitLabSource"))
    AppSourceConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AppSourceConfig.add_member_subclass(:git_hub_source, Types::AppSourceConfig::GitHubSource)
    AppSourceConfig.add_member_subclass(:git_lab_source, Types::AppSourceConfig::GitLabSource)
    AppSourceConfig.add_member_subclass(:unknown, Types::AppSourceConfig::Unknown)
    AppSourceConfig.struct_class = Types::AppSourceConfig

    AppSourceConfigRequest.add_member(:git_hub_source, Shapes::ShapeRef.new(shape: AppGitHubSourceRequest, location_name: "GitHubSource"))
    AppSourceConfigRequest.add_member(:git_lab_source, Shapes::ShapeRef.new(shape: AppGitLabSourceRequest, location_name: "GitLabSource"))
    AppSourceConfigRequest.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AppSourceConfigRequest.add_member_subclass(:git_hub_source, Types::AppSourceConfigRequest::GitHubSource)
    AppSourceConfigRequest.add_member_subclass(:git_lab_source, Types::AppSourceConfigRequest::GitLabSource)
    AppSourceConfigRequest.add_member_subclass(:unknown, Types::AppSourceConfigRequest::Unknown)
    AppSourceConfigRequest.struct_class = Types::AppSourceConfigRequest

    AppSummary.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    AppSummary.add_member(:app_arn, Shapes::ShapeRef.new(shape: AppArn, required: true, location_name: "AppArn"))
    AppSummary.add_member(:source_config, Shapes::ShapeRef.new(shape: AppSourceConfig, location_name: "SourceConfig"))
    AppSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    AppSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    AppSummary.struct_class = Types::AppSummary

    AppSummaryList.member = Shapes::ShapeRef.new(shape: AppSummary)

    AppUpdateBuildConfigRequest.add_member(:install_command, Shapes::ShapeRef.new(shape: AppUpdateBuildConfigRequestInstallCommandString, location_name: "InstallCommand"))
    AppUpdateBuildConfigRequest.add_member(:build_command, Shapes::ShapeRef.new(shape: AppUpdateBuildConfigRequestBuildCommandString, location_name: "BuildCommand"))
    AppUpdateBuildConfigRequest.add_member(:root_directory, Shapes::ShapeRef.new(shape: AppUpdateBuildConfigRequestRootDirectoryString, location_name: "RootDirectory"))
    AppUpdateBuildConfigRequest.add_member(:output_directory, Shapes::ShapeRef.new(shape: AppUpdateBuildConfigRequestOutputDirectoryString, location_name: "OutputDirectory"))
    AppUpdateBuildConfigRequest.struct_class = Types::AppUpdateBuildConfigRequest

    AppUpdateGitHubSourceRequest.add_member(:repository_url, Shapes::ShapeRef.new(shape: AppUpdateGitHubSourceRequestRepositoryUrlString, required: true, location_name: "RepositoryUrl"))
    AppUpdateGitHubSourceRequest.struct_class = Types::AppUpdateGitHubSourceRequest

    AppUpdateGitLabSourceRequest.add_member(:repository_url, Shapes::ShapeRef.new(shape: AppUpdateGitLabSourceRequestRepositoryUrlString, required: true, location_name: "RepositoryUrl"))
    AppUpdateGitLabSourceRequest.add_member(:owner, Shapes::ShapeRef.new(shape: AppUpdateGitLabSourceRequestOwnerString, required: true, location_name: "Owner"))
    AppUpdateGitLabSourceRequest.struct_class = Types::AppUpdateGitLabSourceRequest

    AppUpdateSourceConfigRequest.add_member(:git_hub_source, Shapes::ShapeRef.new(shape: AppUpdateGitHubSourceRequest, location_name: "GitHubSource"))
    AppUpdateSourceConfigRequest.add_member(:git_lab_source, Shapes::ShapeRef.new(shape: AppUpdateGitLabSourceRequest, location_name: "GitLabSource"))
    AppUpdateSourceConfigRequest.add_member(:no_source, Shapes::ShapeRef.new(shape: NoSource, location_name: "NoSource"))
    AppUpdateSourceConfigRequest.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AppUpdateSourceConfigRequest.add_member_subclass(:git_hub_source, Types::AppUpdateSourceConfigRequest::GitHubSource)
    AppUpdateSourceConfigRequest.add_member_subclass(:git_lab_source, Types::AppUpdateSourceConfigRequest::GitLabSource)
    AppUpdateSourceConfigRequest.add_member_subclass(:no_source, Types::AppUpdateSourceConfigRequest::NoSource)
    AppUpdateSourceConfigRequest.add_member_subclass(:unknown, Types::AppUpdateSourceConfigRequest::Unknown)
    AppUpdateSourceConfigRequest.struct_class = Types::AppUpdateSourceConfigRequest

    AppUpdateWebConfigRequest.add_member(:build_config, Shapes::ShapeRef.new(shape: AppUpdateBuildConfigRequest, location_name: "BuildConfig"))
    AppUpdateWebConfigRequest.struct_class = Types::AppUpdateWebConfigRequest

    AppWebConfig.add_member(:build_config, Shapes::ShapeRef.new(shape: AppBuildConfig, required: true, location_name: "BuildConfig"))
    AppWebConfig.struct_class = Types::AppWebConfig

    AppWebConfigRequest.add_member(:build_config, Shapes::ShapeRef.new(shape: AppBuildConfigRequest, location_name: "BuildConfig"))
    AppWebConfigRequest.struct_class = Types::AppWebConfigRequest

    BackendDatabaseUsage.add_member(:last_used_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastUsedAt"))
    BackendDatabaseUsage.add_member(:monthly_backend_capacity_unit_hours, Shapes::ShapeRef.new(shape: Double, location_name: "MonthlyBackendCapacityUnitHours"))
    BackendDatabaseUsage.struct_class = Types::BackendDatabaseUsage

    BedrockConfiguration.add_member(:region_name, Shapes::ShapeRef.new(shape: BedrockConfigurationRegionNameString, required: true, location_name: "RegionName"))
    BedrockConfiguration.add_member(:model_id, Shapes::ShapeRef.new(shape: BedrockConfigurationModelIdString, location_name: "ModelId"))
    BedrockConfiguration.struct_class = Types::BedrockConfiguration

    BranchBackend.add_member(:url, Shapes::ShapeRef.new(shape: BranchUrl, location_name: "Url"))
    BranchBackend.add_member(:status, Shapes::ShapeRef.new(shape: BranchStatus, location_name: "Status"))
    BranchBackend.add_member(:database_config, Shapes::ShapeRef.new(shape: BranchDatabaseConfiguration, location_name: "DatabaseConfig"))
    BranchBackend.add_member(:auth, Shapes::ShapeRef.new(shape: AuthConfigDocument, location_name: "Auth"))
    BranchBackend.add_member(:database_usage, Shapes::ShapeRef.new(shape: BranchDatabaseUsage, location_name: "DatabaseUsage"))
    BranchBackend.add_member(:database_connection, Shapes::ShapeRef.new(shape: BranchDatabaseConnection, location_name: "DatabaseConnection"))
    BranchBackend.struct_class = Types::BranchBackend

    BranchDatabaseConfiguration.add_member(:max_backend_capacity_units, Shapes::ShapeRef.new(shape: Integer, location_name: "MaxBackendCapacityUnits"))
    BranchDatabaseConfiguration.add_member(:backup_retention_days, Shapes::ShapeRef.new(shape: Integer, location_name: "BackupRetentionDays"))
    BranchDatabaseConfiguration.struct_class = Types::BranchDatabaseConfiguration

    BranchDatabaseConnection.add_member(:host, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Host"))
    BranchDatabaseConnection.add_member(:port, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "Port"))
    BranchDatabaseConnection.add_member(:username, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Username"))
    BranchDatabaseConnection.add_member(:database_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "DatabaseName"))
    BranchDatabaseConnection.struct_class = Types::BranchDatabaseConnection

    BranchDatabaseUsage.add_member(:storage_bytes, Shapes::ShapeRef.new(shape: Long, location_name: "StorageBytes"))
    BranchDatabaseUsage.add_member(:connections, Shapes::ShapeRef.new(shape: Integer, location_name: "Connections"))
    BranchDatabaseUsage.add_member(:last_used_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LastUsedAt"))
    BranchDatabaseUsage.add_member(:sampled_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "SampledAt"))
    BranchDatabaseUsage.add_member(:monthly_backend_capacity_unit_hours, Shapes::ShapeRef.new(shape: Double, location_name: "MonthlyBackendCapacityUnitHours"))
    BranchDatabaseUsage.struct_class = Types::BranchDatabaseUsage

    BranchList.member = Shapes::ShapeRef.new(shape: BranchSummary)

    BranchMatchPatterns.member = Shapes::ShapeRef.new(shape: BranchMatchPatternsMemberString)

    BranchSummary.add_member(:branch_name, Shapes::ShapeRef.new(shape: BranchName, required: true, location_name: "BranchName"))
    BranchSummary.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location_name: "BranchArn"))
    BranchSummary.add_member(:git_branch_name, Shapes::ShapeRef.new(shape: GitBranchName, location_name: "GitBranchName"))
    BranchSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    BranchSummary.add_member(:source_branch, Shapes::ShapeRef.new(shape: RestoreSourceBranch, location_name: "SourceBranch"))
    BranchSummary.struct_class = Types::BranchSummary

    BuildStep.add_member(:status, Shapes::ShapeRef.new(shape: DeploymentStepStatus, required: true, location_name: "Status"))
    BuildStep.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "StartedAt"))
    BuildStep.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EndedAt"))
    BuildStep.struct_class = Types::BuildStep

    CacheTagList.member = Shapes::ShapeRef.new(shape: CacheTag)

    CancelGradualRolloutRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    CancelGradualRolloutRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    CancelGradualRolloutRequest.add_member(:alias_name, Shapes::ShapeRef.new(shape: AliasName, required: true, location: "uri", location_name: "AliasName"))
    CancelGradualRolloutRequest.struct_class = Types::CancelGradualRolloutRequest

    CancelGradualRolloutResponse.struct_class = Types::CancelGradualRolloutResponse

    CloudWatchLogsDeliveryConfig.add_member(:status, Shapes::ShapeRef.new(shape: CloudWatchLogsDeliveryStatus, required: true, location_name: "Status"))
    CloudWatchLogsDeliveryConfig.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    CloudWatchLogsDeliveryConfig.add_member(:log_group_arn, Shapes::ShapeRef.new(shape: CloudWatchLogsDeliveryConfigLogGroupArnString, location_name: "LogGroupArn"))
    CloudWatchLogsDeliveryConfig.struct_class = Types::CloudWatchLogsDeliveryConfig

    CloudWatchLogsDeliveryConfigRequest.add_member(:status, Shapes::ShapeRef.new(shape: CloudWatchLogsDeliveryStatus, required: true, location_name: "Status"))
    CloudWatchLogsDeliveryConfigRequest.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    CloudWatchLogsDeliveryConfigRequest.struct_class = Types::CloudWatchLogsDeliveryConfigRequest

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.struct_class = Types::ConflictException

    ConnectionTypeList.member = Shapes::ShapeRef.new(shape: ConnectionType)

    ConnectorReferenceSummary.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    ConnectorReferenceSummary.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "EnvironmentArn"))
    ConnectorReferenceSummary.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    ConnectorReferenceSummary.add_member(:app_arn, Shapes::ShapeRef.new(shape: AppArn, required: true, location_name: "AppArn"))
    ConnectorReferenceSummary.add_member(:connection_types, Shapes::ShapeRef.new(shape: ConnectionTypeList, required: true, location_name: "ConnectionTypes"))
    ConnectorReferenceSummary.struct_class = Types::ConnectorReferenceSummary

    ConnectorReferenceSummaryList.member = Shapes::ShapeRef.new(shape: ConnectorReferenceSummary)

    CreateAppRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    CreateAppRequest.add_member(:source_config, Shapes::ShapeRef.new(shape: AppSourceConfigRequest, location_name: "SourceConfig"))
    CreateAppRequest.add_member(:web, Shapes::ShapeRef.new(shape: AppWebConfigRequest, location_name: "Web"))
    CreateAppRequest.add_member(:backend, Shapes::ShapeRef.new(shape: AppBackendRequest, location_name: "Backend"))
    CreateAppRequest.add_member(:default_environments_configuration, Shapes::ShapeRef.new(shape: DefaultEnvironmentsConfiguration, required: true, location_name: "DefaultEnvironmentsConfiguration"))
    CreateAppRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateAppRequest.struct_class = Types::CreateAppRequest

    CreateAppResponse.add_member(:app_arn, Shapes::ShapeRef.new(shape: AppArn, required: true, location_name: "AppArn"))
    CreateAppResponse.struct_class = Types::CreateAppResponse

    CreateDeploymentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    CreateDeploymentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    CreateDeploymentRequest.add_member(:source_config, Shapes::ShapeRef.new(shape: DeploymentSourceConfigRequest, location_name: "SourceConfig"))
    CreateDeploymentRequest.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    CreateDeploymentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateDeploymentRequest.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, location_name: "BranchArn"))
    CreateDeploymentRequest.add_member(:publishable_key_action, Shapes::ShapeRef.new(shape: PublishableKeyAction, location_name: "PublishableKeyAction"))
    CreateDeploymentRequest.struct_class = Types::CreateDeploymentRequest

    CreateDeploymentResponse.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location_name: "DeploymentId"))
    CreateDeploymentResponse.add_member(:deployment_arn, Shapes::ShapeRef.new(shape: DeploymentArn, required: true, location_name: "DeploymentArn"))
    CreateDeploymentResponse.add_member(:status, Shapes::ShapeRef.new(shape: DeploymentStatus, required: true, location_name: "Status"))
    CreateDeploymentResponse.struct_class = Types::CreateDeploymentResponse

    CreateDomainAssociationRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    CreateDomainAssociationRequest.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location_name: "DomainName"))
    CreateDomainAssociationRequest.add_member(:routing, Shapes::ShapeRef.new(shape: Routing, required: true, location_name: "Routing"))
    CreateDomainAssociationRequest.add_member(:dns_management_type, Shapes::ShapeRef.new(shape: DnsManagementType, required: true, location_name: "DnsManagementType"))
    CreateDomainAssociationRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateDomainAssociationRequest.struct_class = Types::CreateDomainAssociationRequest

    CreateDomainAssociationResponse.add_member(:domain_association_arn, Shapes::ShapeRef.new(shape: DomainAssociationArn, required: true, location_name: "DomainAssociationArn"))
    CreateDomainAssociationResponse.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainAssociationStatus, required: true, location_name: "DomainStatus"))
    CreateDomainAssociationResponse.add_member(:dns_records, Shapes::ShapeRef.new(shape: DnsRecordList, required: true, location_name: "DnsRecords"))
    CreateDomainAssociationResponse.struct_class = Types::CreateDomainAssociationResponse

    CreateEnvironmentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    CreateEnvironmentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    CreateEnvironmentRequest.add_member(:environment_role_arn, Shapes::ShapeRef.new(shape: EnvironmentRoleArn, required: true, location_name: "EnvironmentRoleArn"))
    CreateEnvironmentRequest.add_member(:environment_role_permission_mode, Shapes::ShapeRef.new(shape: EnvironmentRolePermissionMode, location_name: "EnvironmentRolePermissionMode"))
    CreateEnvironmentRequest.add_member(:source_config, Shapes::ShapeRef.new(shape: EnvironmentSourceConfigRequest, location_name: "SourceConfig"))
    CreateEnvironmentRequest.add_member(:gradual_rollout_config, Shapes::ShapeRef.new(shape: GradualRolloutConfig, location_name: "GradualRolloutConfig"))
    CreateEnvironmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateEnvironmentRequest.add_member(:web, Shapes::ShapeRef.new(shape: EnvironmentWebConfigRequest, location_name: "Web"))
    CreateEnvironmentRequest.add_member(:network_config, Shapes::ShapeRef.new(shape: EnvironmentNetworkConfigRequest, location_name: "NetworkConfig"))
    CreateEnvironmentRequest.add_member(:backend, Shapes::ShapeRef.new(shape: EnvironmentBackendConfigRequest, location_name: "Backend"))
    CreateEnvironmentRequest.struct_class = Types::CreateEnvironmentRequest

    CreateEnvironmentResponse.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "EnvironmentArn"))
    CreateEnvironmentResponse.struct_class = Types::CreateEnvironmentResponse

    CreateIntegrationConfigurationRequest.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location_name: "IntegrationName"))
    CreateIntegrationConfigurationRequest.add_member(:integration_type_id, Shapes::ShapeRef.new(shape: IntegrationTypeId, required: true, location_name: "IntegrationTypeId"))
    CreateIntegrationConfigurationRequest.add_member(:resource_configuration, Shapes::ShapeRef.new(shape: ResourceConfiguration, location_name: "ResourceConfiguration"))
    CreateIntegrationConfigurationRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateIntegrationConfigurationRequest.add_member(:environment_variables, Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableInputList, location_name: "EnvironmentVariables"))
    CreateIntegrationConfigurationRequest.struct_class = Types::CreateIntegrationConfigurationRequest

    CreateIntegrationConfigurationResponse.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, required: true, location_name: "IntegrationArn"))
    CreateIntegrationConfigurationResponse.struct_class = Types::CreateIntegrationConfigurationResponse

    CreateIntegrationConnectionRequest.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, required: true, location_name: "IntegrationArn"))
    CreateIntegrationConnectionRequest.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "EnvironmentArn"))
    CreateIntegrationConnectionRequest.struct_class = Types::CreateIntegrationConnectionRequest

    CreateIntegrationConnectionResponse.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location_name: "ConnectionId"))
    CreateIntegrationConnectionResponse.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location_name: "IntegrationName"))
    CreateIntegrationConnectionResponse.struct_class = Types::CreateIntegrationConnectionResponse

    CreateNetworkConnectorRequest.add_member(:network_connector_name, Shapes::ShapeRef.new(shape: NetworkConnectorName, required: true, location_name: "NetworkConnectorName"))
    CreateNetworkConnectorRequest.add_member(:subnet_ids, Shapes::ShapeRef.new(shape: SubnetIdList, required: true, location_name: "SubnetIds"))
    CreateNetworkConnectorRequest.add_member(:security_group_ids, Shapes::ShapeRef.new(shape: SecurityGroupIdList, required: true, location_name: "SecurityGroupIds"))
    CreateNetworkConnectorRequest.add_member(:network_connector_role_arn, Shapes::ShapeRef.new(shape: NetworkConnectorRoleArn, required: true, location_name: "NetworkConnectorRoleArn"))
    CreateNetworkConnectorRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateNetworkConnectorRequest.struct_class = Types::CreateNetworkConnectorRequest

    CreateNetworkConnectorResponse.add_member(:status, Shapes::ShapeRef.new(shape: NetworkConnectorStatus, required: true, location_name: "Status"))
    CreateNetworkConnectorResponse.struct_class = Types::CreateNetworkConnectorResponse

    CreateSourceUploadRequest.add_member(:zip_upload, Shapes::ShapeRef.new(shape: ZipUploadRequest, required: true, location_name: "ZipUpload"))
    CreateSourceUploadRequest.struct_class = Types::CreateSourceUploadRequest

    CreateSourceUploadResponse.add_member(:source_upload_id, Shapes::ShapeRef.new(shape: SourceUploadId, required: true, location_name: "SourceUploadId"))
    CreateSourceUploadResponse.add_member(:zip_upload, Shapes::ShapeRef.new(shape: ZipUpload, required: true, location_name: "ZipUpload"))
    CreateSourceUploadResponse.add_member(:upload_expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UploadExpiresAt"))
    CreateSourceUploadResponse.struct_class = Types::CreateSourceUploadResponse

    CustomConfiguration.add_member(:resource_arn, Shapes::ShapeRef.new(shape: CustomConfigurationResourceArnString, location_name: "ResourceArn"))
    CustomConfiguration.struct_class = Types::CustomConfiguration

    DatabaseCloudWatchLogsDeliveryConfig.add_member(:status, Shapes::ShapeRef.new(shape: DatabaseCloudWatchLogsDeliveryStatus, required: true, location_name: "Status"))
    DatabaseCloudWatchLogsDeliveryConfig.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    DatabaseCloudWatchLogsDeliveryConfig.add_member(:log_group_arn, Shapes::ShapeRef.new(shape: DatabaseCloudWatchLogsDeliveryConfigLogGroupArnString, location_name: "LogGroupArn"))
    DatabaseCloudWatchLogsDeliveryConfig.struct_class = Types::DatabaseCloudWatchLogsDeliveryConfig

    DatabaseCloudWatchLogsDeliveryConfigRequest.add_member(:status, Shapes::ShapeRef.new(shape: DatabaseCloudWatchLogsDeliveryStatus, required: true, location_name: "Status"))
    DatabaseCloudWatchLogsDeliveryConfigRequest.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    DatabaseCloudWatchLogsDeliveryConfigRequest.struct_class = Types::DatabaseCloudWatchLogsDeliveryConfigRequest

    DatabaseConfig.add_member(:max_backend_capacity_units, Shapes::ShapeRef.new(shape: Integer, location_name: "MaxBackendCapacityUnits"))
    DatabaseConfig.add_member(:backup_retention_days, Shapes::ShapeRef.new(shape: Integer, location_name: "BackupRetentionDays"))
    DatabaseConfig.struct_class = Types::DatabaseConfig

    DatabaseConfigRequest.add_member(:max_backend_capacity_units, Shapes::ShapeRef.new(shape: DatabaseConfigRequestMaxBackendCapacityUnitsInteger, location_name: "MaxBackendCapacityUnits"))
    DatabaseConfigRequest.add_member(:backup_retention_days, Shapes::ShapeRef.new(shape: DatabaseConfigRequestBackupRetentionDaysInteger, location_name: "BackupRetentionDays"))
    DatabaseConfigRequest.struct_class = Types::DatabaseConfigRequest

    DatabaseLogConfig.add_member(:cloud_watch_logs_config, Shapes::ShapeRef.new(shape: DatabaseCloudWatchLogsDeliveryConfig, location_name: "CloudWatchLogsConfig"))
    DatabaseLogConfig.add_member(:s3_config, Shapes::ShapeRef.new(shape: DatabaseS3DeliveryConfig, location_name: "S3Config"))
    DatabaseLogConfig.struct_class = Types::DatabaseLogConfig

    DatabaseLogConfigRequest.add_member(:cloud_watch_logs_config, Shapes::ShapeRef.new(shape: DatabaseCloudWatchLogsDeliveryConfigRequest, location_name: "CloudWatchLogsConfig"))
    DatabaseLogConfigRequest.add_member(:s3_config, Shapes::ShapeRef.new(shape: DatabaseS3DeliveryConfigRequest, location_name: "S3Config"))
    DatabaseLogConfigRequest.struct_class = Types::DatabaseLogConfigRequest

    DatabaseS3DeliveryConfig.add_member(:status, Shapes::ShapeRef.new(shape: DatabaseS3DeliveryStatus, required: true, location_name: "Status"))
    DatabaseS3DeliveryConfig.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    DatabaseS3DeliveryConfig.add_member(:bucket_arn, Shapes::ShapeRef.new(shape: DatabaseS3DeliveryConfigBucketArnString, location_name: "BucketArn"))
    DatabaseS3DeliveryConfig.struct_class = Types::DatabaseS3DeliveryConfig

    DatabaseS3DeliveryConfigRequest.add_member(:status, Shapes::ShapeRef.new(shape: DatabaseS3DeliveryStatus, required: true, location_name: "Status"))
    DatabaseS3DeliveryConfigRequest.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    DatabaseS3DeliveryConfigRequest.add_member(:bucket_arn, Shapes::ShapeRef.new(shape: DatabaseS3DeliveryConfigRequestBucketArnString, location_name: "BucketArn"))
    DatabaseS3DeliveryConfigRequest.struct_class = Types::DatabaseS3DeliveryConfigRequest

    DefaultEnvironmentConfiguration.add_member(:environment_type, Shapes::ShapeRef.new(shape: AppEnvironmentType, required: true, location_name: "EnvironmentType"))
    DefaultEnvironmentConfiguration.add_member(:environment_permissions_config, Shapes::ShapeRef.new(shape: EnvironmentPermissionsConfigRequest, required: true, location_name: "EnvironmentPermissionsConfig"))
    DefaultEnvironmentConfiguration.add_member(:environment_network_config, Shapes::ShapeRef.new(shape: EnvironmentNetworkConfigRequest, location_name: "EnvironmentNetworkConfig"))
    DefaultEnvironmentConfiguration.add_member(:backend, Shapes::ShapeRef.new(shape: EnvironmentBackendConfigRequest, location_name: "Backend"))
    DefaultEnvironmentConfiguration.struct_class = Types::DefaultEnvironmentConfiguration

    DefaultEnvironmentsConfiguration.member = Shapes::ShapeRef.new(shape: DefaultEnvironmentConfiguration)

    DeleteAliasRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteAliasRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    DeleteAliasRequest.add_member(:alias_name, Shapes::ShapeRef.new(shape: AliasName, required: true, location: "uri", location_name: "AliasName"))
    DeleteAliasRequest.struct_class = Types::DeleteAliasRequest

    DeleteAliasResponse.struct_class = Types::DeleteAliasResponse

    DeleteAppRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteAppRequest.struct_class = Types::DeleteAppRequest

    DeleteAppResponse.struct_class = Types::DeleteAppResponse

    DeleteBackendFromAppRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteBackendFromAppRequest.struct_class = Types::DeleteBackendFromAppRequest

    DeleteBackendFromAppResponse.struct_class = Types::DeleteBackendFromAppResponse

    DeleteBranchRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteBranchRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    DeleteBranchRequest.add_member(:branch_name, Shapes::ShapeRef.new(shape: BranchName, required: true, location: "uri", location_name: "BranchName"))
    DeleteBranchRequest.struct_class = Types::DeleteBranchRequest

    DeleteBranchResponse.struct_class = Types::DeleteBranchResponse

    DeleteDeploymentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteDeploymentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    DeleteDeploymentRequest.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location: "uri", location_name: "DeploymentId"))
    DeleteDeploymentRequest.struct_class = Types::DeleteDeploymentRequest

    DeleteDeploymentResponse.struct_class = Types::DeleteDeploymentResponse

    DeleteDomainAssociationRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteDomainAssociationRequest.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location: "uri", location_name: "DomainName"))
    DeleteDomainAssociationRequest.struct_class = Types::DeleteDomainAssociationRequest

    DeleteDomainAssociationResponse.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainAssociationStatus, required: true, location_name: "DomainStatus"))
    DeleteDomainAssociationResponse.struct_class = Types::DeleteDomainAssociationResponse

    DeleteEnvironmentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteEnvironmentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    DeleteEnvironmentRequest.struct_class = Types::DeleteEnvironmentRequest

    DeleteEnvironmentResponse.struct_class = Types::DeleteEnvironmentResponse

    DeleteEnvironmentVariablesRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteEnvironmentVariablesRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    DeleteEnvironmentVariablesRequest.add_member(:keys, Shapes::ShapeRef.new(shape: EnvironmentVariableKeyList, required: true, location: "querystring", location_name: "keys"))
    DeleteEnvironmentVariablesRequest.struct_class = Types::DeleteEnvironmentVariablesRequest

    DeleteEnvironmentVariablesResponse.struct_class = Types::DeleteEnvironmentVariablesResponse

    DeleteGitConnectionRequest.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location: "querystring", location_name: "provider"))
    DeleteGitConnectionRequest.add_member(:owner, Shapes::ShapeRef.new(shape: GitOwnerName, required: true, location: "querystring", location_name: "owner"))
    DeleteGitConnectionRequest.struct_class = Types::DeleteGitConnectionRequest

    DeleteIdentityProviderConfigRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DeleteIdentityProviderConfigRequest.struct_class = Types::DeleteIdentityProviderConfigRequest

    DeleteIdentityProviderConfigResponse.struct_class = Types::DeleteIdentityProviderConfigResponse

    DeleteIntegrationConfigurationRequest.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location: "uri", location_name: "IntegrationName"))
    DeleteIntegrationConfigurationRequest.struct_class = Types::DeleteIntegrationConfigurationRequest

    DeleteIntegrationConfigurationResponse.struct_class = Types::DeleteIntegrationConfigurationResponse

    DeleteIntegrationConnectionRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location: "uri", location_name: "ConnectionId"))
    DeleteIntegrationConnectionRequest.struct_class = Types::DeleteIntegrationConnectionRequest

    DeleteIntegrationConnectionResponse.struct_class = Types::DeleteIntegrationConnectionResponse

    DeleteNetworkConnectorRequest.add_member(:network_connector_name, Shapes::ShapeRef.new(shape: NetworkConnectorName, required: true, location: "uri", location_name: "NetworkConnectorName"))
    DeleteNetworkConnectorRequest.struct_class = Types::DeleteNetworkConnectorRequest

    DeleteNetworkConnectorResponse.add_member(:status, Shapes::ShapeRef.new(shape: NetworkConnectorStatus, required: true, location_name: "Status"))
    DeleteNetworkConnectorResponse.struct_class = Types::DeleteNetworkConnectorResponse

    DeleteSourceUploadRequest.add_member(:source_upload_id, Shapes::ShapeRef.new(shape: SourceUploadId, required: true, location: "uri", location_name: "SourceUploadId"))
    DeleteSourceUploadRequest.struct_class = Types::DeleteSourceUploadRequest

    DeployStep.add_member(:status, Shapes::ShapeRef.new(shape: DeploymentStepStatus, required: true, location_name: "Status"))
    DeployStep.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "StartedAt"))
    DeployStep.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EndedAt"))
    DeployStep.struct_class = Types::DeployStep

    DeploymentBackend.add_member(:migrations_directory, Shapes::ShapeRef.new(shape: MigrationsDirectory, location_name: "MigrationsDirectory"))
    DeploymentBackend.add_member(:auth, Shapes::ShapeRef.new(shape: AuthConfigDocument, location_name: "Auth"))
    DeploymentBackend.add_member(:database, Shapes::ShapeRef.new(shape: DatabaseConfig, location_name: "Database"))
    DeploymentBackend.struct_class = Types::DeploymentBackend

    DeploymentBranch.add_member(:branch_name, Shapes::ShapeRef.new(shape: BranchName, required: true, location_name: "BranchName"))
    DeploymentBranch.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location_name: "BranchArn"))
    DeploymentBranch.add_member(:backend, Shapes::ShapeRef.new(shape: DeploymentBranchBackend, location_name: "Backend"))
    DeploymentBranch.struct_class = Types::DeploymentBranch

    DeploymentBranchBackend.add_member(:url, Shapes::ShapeRef.new(shape: BranchUrl, location_name: "Url"))
    DeploymentBranchBackend.add_member(:publishable_key_id, Shapes::ShapeRef.new(shape: ApiKeyId, location_name: "PublishableKeyId"))
    DeploymentBranchBackend.struct_class = Types::DeploymentBranchBackend

    DeploymentGitSource.add_member(:git_ref, Shapes::ShapeRef.new(shape: String, required: true, location_name: "GitRef"))
    DeploymentGitSource.add_member(:repository_url, Shapes::ShapeRef.new(shape: String, required: true, location_name: "RepositoryUrl"))
    DeploymentGitSource.add_member(:commit_id, Shapes::ShapeRef.new(shape: String, location_name: "CommitId"))
    DeploymentGitSource.add_member(:commit_message, Shapes::ShapeRef.new(shape: String, location_name: "CommitMessage"))
    DeploymentGitSource.add_member(:author, Shapes::ShapeRef.new(shape: String, location_name: "Author"))
    DeploymentGitSource.struct_class = Types::DeploymentGitSource

    DeploymentGitSourceRequest.add_member(:git_ref, Shapes::ShapeRef.new(shape: DeploymentGitSourceRequestGitRefString, required: true, location_name: "GitRef"))
    DeploymentGitSourceRequest.struct_class = Types::DeploymentGitSourceRequest

    DeploymentManualUploadSource.add_member(:source_upload_id, Shapes::ShapeRef.new(shape: SourceUploadId, required: true, location_name: "SourceUploadId"))
    DeploymentManualUploadSource.add_member(:source_type, Shapes::ShapeRef.new(shape: SourceType, required: true, location_name: "SourceType"))
    DeploymentManualUploadSource.struct_class = Types::DeploymentManualUploadSource

    DeploymentManualUploadSourceRequest.add_member(:source_upload_id, Shapes::ShapeRef.new(shape: SourceUploadId, required: true, location_name: "SourceUploadId"))
    DeploymentManualUploadSourceRequest.add_member(:source_type, Shapes::ShapeRef.new(shape: SourceType, required: true, location_name: "SourceType"))
    DeploymentManualUploadSourceRequest.struct_class = Types::DeploymentManualUploadSourceRequest

    DeploymentSourceConfig.add_member(:git_source, Shapes::ShapeRef.new(shape: DeploymentGitSource, location_name: "GitSource"))
    DeploymentSourceConfig.add_member(:manual_upload_source, Shapes::ShapeRef.new(shape: DeploymentManualUploadSource, location_name: "ManualUploadSource"))
    DeploymentSourceConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    DeploymentSourceConfig.add_member_subclass(:git_source, Types::DeploymentSourceConfig::GitSource)
    DeploymentSourceConfig.add_member_subclass(:manual_upload_source, Types::DeploymentSourceConfig::ManualUploadSource)
    DeploymentSourceConfig.add_member_subclass(:unknown, Types::DeploymentSourceConfig::Unknown)
    DeploymentSourceConfig.struct_class = Types::DeploymentSourceConfig

    DeploymentSourceConfigRequest.add_member(:git_source, Shapes::ShapeRef.new(shape: DeploymentGitSourceRequest, location_name: "GitSource"))
    DeploymentSourceConfigRequest.add_member(:manual_upload_source, Shapes::ShapeRef.new(shape: DeploymentManualUploadSourceRequest, location_name: "ManualUploadSource"))
    DeploymentSourceConfigRequest.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    DeploymentSourceConfigRequest.add_member_subclass(:git_source, Types::DeploymentSourceConfigRequest::GitSource)
    DeploymentSourceConfigRequest.add_member_subclass(:manual_upload_source, Types::DeploymentSourceConfigRequest::ManualUploadSource)
    DeploymentSourceConfigRequest.add_member_subclass(:unknown, Types::DeploymentSourceConfigRequest::Unknown)
    DeploymentSourceConfigRequest.struct_class = Types::DeploymentSourceConfigRequest

    DeploymentSteps.add_member(:build, Shapes::ShapeRef.new(shape: BuildStep, location_name: "Build"))
    DeploymentSteps.add_member(:migration, Shapes::ShapeRef.new(shape: MigrationStep, location_name: "Migration"))
    DeploymentSteps.add_member(:deploy, Shapes::ShapeRef.new(shape: DeployStep, location_name: "Deploy"))
    DeploymentSteps.struct_class = Types::DeploymentSteps

    DeploymentSummary.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, location_name: "AppName"))
    DeploymentSummary.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location_name: "DeploymentId"))
    DeploymentSummary.add_member(:deployment_arn, Shapes::ShapeRef.new(shape: DeploymentArn, required: true, location_name: "DeploymentArn"))
    DeploymentSummary.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    DeploymentSummary.add_member(:status, Shapes::ShapeRef.new(shape: DeploymentStatus, required: true, location_name: "Status"))
    DeploymentSummary.add_member(:source_config, Shapes::ShapeRef.new(shape: DeploymentSourceConfig, location_name: "SourceConfig"))
    DeploymentSummary.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    DeploymentSummary.add_member(:domain_name, Shapes::ShapeRef.new(shape: DomainName, location_name: "DomainName"))
    DeploymentSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    DeploymentSummary.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "StartedAt"))
    DeploymentSummary.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EndedAt"))
    DeploymentSummary.add_member(:expired_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "ExpiredAt"))
    DeploymentSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "StatusReason"))
    DeploymentSummary.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: DeploymentStatusReasonCode, location_name: "StatusReasonCode"))
    DeploymentSummary.add_member(:branch_name, Shapes::ShapeRef.new(shape: BranchName, location_name: "BranchName"))
    DeploymentSummary.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, location_name: "BranchArn"))
    DeploymentSummary.struct_class = Types::DeploymentSummary

    DeploymentSummaryList.member = Shapes::ShapeRef.new(shape: DeploymentSummary)

    DeploymentTriggerEvents.member = Shapes::ShapeRef.new(shape: DeploymentTriggerEvent)

    DisableAccessControlRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    DisableAccessControlRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    DisableAccessControlRequest.struct_class = Types::DisableAccessControlRequest

    DisableAccessControlResponse.struct_class = Types::DisableAccessControlResponse

    DnsRecord.add_member(:type, Shapes::ShapeRef.new(shape: DnsRecordType, required: true, location_name: "Type"))
    DnsRecord.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Name"))
    DnsRecord.add_member(:value, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Value"))
    DnsRecord.add_member(:purpose, Shapes::ShapeRef.new(shape: DnsRecordPurpose, required: true, location_name: "Purpose"))
    DnsRecord.struct_class = Types::DnsRecord

    DnsRecordList.member = Shapes::ShapeRef.new(shape: DnsRecord)

    DomainAssociationAccountSummary.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location_name: "DomainName"))
    DomainAssociationAccountSummary.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    DomainAssociationAccountSummary.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainAssociationStatus, required: true, location_name: "DomainStatus"))
    DomainAssociationAccountSummary.add_member(:routing, Shapes::ShapeRef.new(shape: Routing, required: true, location_name: "Routing"))
    DomainAssociationAccountSummary.struct_class = Types::DomainAssociationAccountSummary

    DomainAssociationAccountSummaryList.member = Shapes::ShapeRef.new(shape: DomainAssociationAccountSummary)

    DomainAssociationSummary.add_member(:domain_association_arn, Shapes::ShapeRef.new(shape: DomainAssociationArn, required: true, location_name: "DomainAssociationArn"))
    DomainAssociationSummary.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location_name: "DomainName"))
    DomainAssociationSummary.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainAssociationStatus, required: true, location_name: "DomainStatus"))
    DomainAssociationSummary.add_member(:routing, Shapes::ShapeRef.new(shape: Routing, required: true, location_name: "Routing"))
    DomainAssociationSummary.struct_class = Types::DomainAssociationSummary

    DomainAssociationSummaryList.member = Shapes::ShapeRef.new(shape: DomainAssociationSummary)

    DsqlConfiguration.add_member(:cluster_arn, Shapes::ShapeRef.new(shape: DsqlConfigurationClusterArnString, required: true, location_name: "ClusterArn"))
    DsqlConfiguration.add_member(:database_user, Shapes::ShapeRef.new(shape: DsqlConfigurationDatabaseUserString, required: true, location_name: "DatabaseUser"))
    DsqlConfiguration.struct_class = Types::DsqlConfiguration

    EnableAccessControlRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    EnableAccessControlRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    EnableAccessControlRequest.add_member(:scope, Shapes::ShapeRef.new(shape: AccessControlScope, location_name: "Scope"))
    EnableAccessControlRequest.add_member(:rule, Shapes::ShapeRef.new(shape: AccessControlRule, location_name: "Rule"))
    EnableAccessControlRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken"))
    EnableAccessControlRequest.struct_class = Types::EnableAccessControlRequest

    EnableAccessControlResponse.add_member(:status, Shapes::ShapeRef.new(shape: AccessControlStatus, required: true, location_name: "Status"))
    EnableAccessControlResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "StatusReason"))
    EnableAccessControlResponse.struct_class = Types::EnableAccessControlResponse

    EnvironmentAliasConfig.add_member(:routing_mode, Shapes::ShapeRef.new(shape: EnvironmentAliasRoutingMode, location_name: "RoutingMode"))
    EnvironmentAliasConfig.struct_class = Types::EnvironmentAliasConfig

    EnvironmentBackend.add_member(:auth, Shapes::ShapeRef.new(shape: AuthConfigDocument, location_name: "Auth"))
    EnvironmentBackend.add_member(:database, Shapes::ShapeRef.new(shape: DatabaseConfig, location_name: "Database"))
    EnvironmentBackend.add_member(:database_log_config, Shapes::ShapeRef.new(shape: DatabaseLogConfig, location_name: "DatabaseLogConfig"))
    EnvironmentBackend.struct_class = Types::EnvironmentBackend

    EnvironmentBackendConfigRequest.add_member(:auth, Shapes::ShapeRef.new(shape: AuthConfigDocument, location_name: "Auth"))
    EnvironmentBackendConfigRequest.add_member(:database, Shapes::ShapeRef.new(shape: DatabaseConfigRequest, location_name: "Database"))
    EnvironmentBackendConfigRequest.struct_class = Types::EnvironmentBackendConfigRequest

    EnvironmentBackendSummary.add_member(:database_log_config, Shapes::ShapeRef.new(shape: DatabaseLogConfig, location_name: "DatabaseLogConfig"))
    EnvironmentBackendSummary.struct_class = Types::EnvironmentBackendSummary

    EnvironmentGitSource.add_member(:branch_match_patterns, Shapes::ShapeRef.new(shape: BranchMatchPatterns, required: true, location_name: "BranchMatchPatterns"))
    EnvironmentGitSource.add_member(:deployment_trigger_events, Shapes::ShapeRef.new(shape: DeploymentTriggerEvents, location_name: "DeploymentTriggerEvents"))
    EnvironmentGitSource.struct_class = Types::EnvironmentGitSource

    EnvironmentGitSourceRequest.add_member(:branch_match_patterns, Shapes::ShapeRef.new(shape: BranchMatchPatterns, required: true, location_name: "BranchMatchPatterns"))
    EnvironmentGitSourceRequest.add_member(:deployment_trigger_events, Shapes::ShapeRef.new(shape: DeploymentTriggerEvents, location_name: "DeploymentTriggerEvents"))
    EnvironmentGitSourceRequest.struct_class = Types::EnvironmentGitSourceRequest

    EnvironmentNetworkConfig.add_member(:build_network_connector_arn, Shapes::ShapeRef.new(shape: NetworkConnectorArn, location_name: "BuildNetworkConnectorArn"))
    EnvironmentNetworkConfig.add_member(:compute_network_connector_arn, Shapes::ShapeRef.new(shape: NetworkConnectorArn, location_name: "ComputeNetworkConnectorArn"))
    EnvironmentNetworkConfig.struct_class = Types::EnvironmentNetworkConfig

    EnvironmentNetworkConfigRequest.add_member(:build_network_connector_arn, Shapes::ShapeRef.new(shape: NetworkConnectorArn, location_name: "BuildNetworkConnectorArn"))
    EnvironmentNetworkConfigRequest.add_member(:compute_network_connector_arn, Shapes::ShapeRef.new(shape: NetworkConnectorArn, location_name: "ComputeNetworkConnectorArn"))
    EnvironmentNetworkConfigRequest.struct_class = Types::EnvironmentNetworkConfigRequest

    EnvironmentPermissionsConfigRequest.add_member(:execution_role_arn, Shapes::ShapeRef.new(shape: EnvironmentRoleArn, required: true, location_name: "ExecutionRoleArn"))
    EnvironmentPermissionsConfigRequest.add_member(:permission_mode, Shapes::ShapeRef.new(shape: EnvironmentRolePermissionMode, location_name: "PermissionMode"))
    EnvironmentPermissionsConfigRequest.struct_class = Types::EnvironmentPermissionsConfigRequest

    EnvironmentSourceConfig.add_member(:git_source, Shapes::ShapeRef.new(shape: EnvironmentGitSource, location_name: "GitSource"))
    EnvironmentSourceConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EnvironmentSourceConfig.add_member_subclass(:git_source, Types::EnvironmentSourceConfig::GitSource)
    EnvironmentSourceConfig.add_member_subclass(:unknown, Types::EnvironmentSourceConfig::Unknown)
    EnvironmentSourceConfig.struct_class = Types::EnvironmentSourceConfig

    EnvironmentSourceConfigRequest.add_member(:git_source, Shapes::ShapeRef.new(shape: EnvironmentGitSourceRequest, location_name: "GitSource"))
    EnvironmentSourceConfigRequest.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EnvironmentSourceConfigRequest.add_member_subclass(:git_source, Types::EnvironmentSourceConfigRequest::GitSource)
    EnvironmentSourceConfigRequest.add_member_subclass(:unknown, Types::EnvironmentSourceConfigRequest::Unknown)
    EnvironmentSourceConfigRequest.struct_class = Types::EnvironmentSourceConfigRequest

    EnvironmentSummary.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    EnvironmentSummary.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    EnvironmentSummary.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "EnvironmentArn"))
    EnvironmentSummary.add_member(:type, Shapes::ShapeRef.new(shape: EnvironmentType, required: true, location_name: "Type"))
    EnvironmentSummary.add_member(:source_config, Shapes::ShapeRef.new(shape: EnvironmentSourceConfig, location_name: "SourceConfig"))
    EnvironmentSummary.add_member(:waf_log_configs, Shapes::ShapeRef.new(shape: WafLogConfigList, location_name: "WafLogConfigs"))
    EnvironmentSummary.add_member(:web, Shapes::ShapeRef.new(shape: EnvironmentWebConfigSummary, location_name: "Web"))
    EnvironmentSummary.add_member(:backend, Shapes::ShapeRef.new(shape: EnvironmentBackendSummary, location_name: "Backend"))
    EnvironmentSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    EnvironmentSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    EnvironmentSummary.struct_class = Types::EnvironmentSummary

    EnvironmentSummaryList.member = Shapes::ShapeRef.new(shape: EnvironmentSummary)

    EnvironmentUpdateBackendRequest.add_member(:auth, Shapes::ShapeRef.new(shape: AuthConfigDocument, location_name: "Auth"))
    EnvironmentUpdateBackendRequest.add_member(:database, Shapes::ShapeRef.new(shape: DatabaseConfigRequest, location_name: "Database"))
    EnvironmentUpdateBackendRequest.add_member(:database_log_config, Shapes::ShapeRef.new(shape: DatabaseLogConfigRequest, location_name: "DatabaseLogConfig"))
    EnvironmentUpdateBackendRequest.struct_class = Types::EnvironmentUpdateBackendRequest

    EnvironmentUpdateNetworkConfigRequest.add_member(:build_network_connector_arn, Shapes::ShapeRef.new(shape: OptionalNetworkConnectorArn, location_name: "BuildNetworkConnectorArn"))
    EnvironmentUpdateNetworkConfigRequest.add_member(:compute_network_connector_arn, Shapes::ShapeRef.new(shape: OptionalNetworkConnectorArn, location_name: "ComputeNetworkConnectorArn"))
    EnvironmentUpdateNetworkConfigRequest.struct_class = Types::EnvironmentUpdateNetworkConfigRequest

    EnvironmentUpdateSourceConfigRequest.add_member(:git_source, Shapes::ShapeRef.new(shape: EnvironmentGitSourceRequest, location_name: "GitSource"))
    EnvironmentUpdateSourceConfigRequest.add_member(:no_source, Shapes::ShapeRef.new(shape: NoSource, location_name: "NoSource"))
    EnvironmentUpdateSourceConfigRequest.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EnvironmentUpdateSourceConfigRequest.add_member_subclass(:git_source, Types::EnvironmentUpdateSourceConfigRequest::GitSource)
    EnvironmentUpdateSourceConfigRequest.add_member_subclass(:no_source, Types::EnvironmentUpdateSourceConfigRequest::NoSource)
    EnvironmentUpdateSourceConfigRequest.add_member_subclass(:unknown, Types::EnvironmentUpdateSourceConfigRequest::Unknown)
    EnvironmentUpdateSourceConfigRequest.struct_class = Types::EnvironmentUpdateSourceConfigRequest

    EnvironmentUpdateWebConfigRequest.add_member(:access_log_config, Shapes::ShapeRef.new(shape: AccessLogConfigRequest, location_name: "AccessLogConfig"))
    EnvironmentUpdateWebConfigRequest.add_member(:environment_alias_config, Shapes::ShapeRef.new(shape: EnvironmentAliasConfig, location_name: "EnvironmentAliasConfig"))
    EnvironmentUpdateWebConfigRequest.add_member(:skew_protection_config, Shapes::ShapeRef.new(shape: SkewProtectionConfig, location_name: "SkewProtectionConfig"))
    EnvironmentUpdateWebConfigRequest.struct_class = Types::EnvironmentUpdateWebConfigRequest

    EnvironmentVariableInput.add_member(:key, Shapes::ShapeRef.new(shape: EnvironmentVariableKey, required: true, location_name: "Key"))
    EnvironmentVariableInput.add_member(:value, Shapes::ShapeRef.new(shape: EnvironmentVariableValue, required: true, location_name: "Value"))
    EnvironmentVariableInput.add_member(:type, Shapes::ShapeRef.new(shape: EnvironmentVariableType, required: true, location_name: "Type"))
    EnvironmentVariableInput.add_member(:comment, Shapes::ShapeRef.new(shape: EnvironmentVariableComment, location_name: "Comment"))
    EnvironmentVariableInput.add_member(:scope, Shapes::ShapeRef.new(shape: EnvironmentVariableScope, location_name: "Scope"))
    EnvironmentVariableInput.struct_class = Types::EnvironmentVariableInput

    EnvironmentVariableInputList.member = Shapes::ShapeRef.new(shape: EnvironmentVariableInput)

    EnvironmentVariableKeyList.member = Shapes::ShapeRef.new(shape: EnvironmentVariableKey)

    EnvironmentVariableOutput.add_member(:key, Shapes::ShapeRef.new(shape: EnvironmentVariableKey, required: true, location_name: "Key"))
    EnvironmentVariableOutput.add_member(:value, Shapes::ShapeRef.new(shape: EnvironmentVariableValue, location_name: "Value"))
    EnvironmentVariableOutput.add_member(:type, Shapes::ShapeRef.new(shape: EnvironmentVariableType, required: true, location_name: "Type"))
    EnvironmentVariableOutput.add_member(:comment, Shapes::ShapeRef.new(shape: EnvironmentVariableComment, location_name: "Comment"))
    EnvironmentVariableOutput.add_member(:source_integration_arn, Shapes::ShapeRef.new(shape: EnvironmentVariableSourceIntegrationArn, location_name: "SourceIntegrationArn"))
    EnvironmentVariableOutput.add_member(:scope, Shapes::ShapeRef.new(shape: EnvironmentVariableScope, location_name: "Scope"))
    EnvironmentVariableOutput.struct_class = Types::EnvironmentVariableOutput

    EnvironmentVariableOutputList.member = Shapes::ShapeRef.new(shape: EnvironmentVariableOutput)

    EnvironmentWebConfig.add_member(:access_log_config, Shapes::ShapeRef.new(shape: AccessLogConfig, location_name: "AccessLogConfig"))
    EnvironmentWebConfig.add_member(:environment_alias_config, Shapes::ShapeRef.new(shape: EnvironmentAliasConfig, location_name: "EnvironmentAliasConfig"))
    EnvironmentWebConfig.add_member(:skew_protection_config, Shapes::ShapeRef.new(shape: SkewProtectionConfig, location_name: "SkewProtectionConfig"))
    EnvironmentWebConfig.struct_class = Types::EnvironmentWebConfig

    EnvironmentWebConfigRequest.add_member(:environment_alias_config, Shapes::ShapeRef.new(shape: EnvironmentAliasConfig, location_name: "EnvironmentAliasConfig"))
    EnvironmentWebConfigRequest.add_member(:skew_protection_config, Shapes::ShapeRef.new(shape: SkewProtectionConfig, location_name: "SkewProtectionConfig"))
    EnvironmentWebConfigRequest.struct_class = Types::EnvironmentWebConfigRequest

    EnvironmentWebConfigSummary.add_member(:access_log_config, Shapes::ShapeRef.new(shape: AccessLogConfig, location_name: "AccessLogConfig"))
    EnvironmentWebConfigSummary.struct_class = Types::EnvironmentWebConfigSummary

    FileReference.add_member(:absolute_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "AbsolutePath"))
    FileReference.add_member(:relative_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "RelativePath"))
    FileReference.struct_class = Types::FileReference

    FileReferenceList.member = Shapes::ShapeRef.new(shape: FileReference)

    FolderReference.add_member(:absolute_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "AbsolutePath"))
    FolderReference.add_member(:relative_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "RelativePath"))
    FolderReference.struct_class = Types::FolderReference

    FolderReferenceList.member = Shapes::ShapeRef.new(shape: FolderReference)

    GetAccessControlRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetAccessControlRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    GetAccessControlRequest.struct_class = Types::GetAccessControlRequest

    GetAccessControlResponse.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    GetAccessControlResponse.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    GetAccessControlResponse.add_member(:provider_type, Shapes::ShapeRef.new(shape: ProviderType, location_name: "ProviderType"))
    GetAccessControlResponse.add_member(:scope, Shapes::ShapeRef.new(shape: AccessControlScope, location_name: "Scope"))
    GetAccessControlResponse.add_member(:rule, Shapes::ShapeRef.new(shape: AccessControlRule, location_name: "Rule"))
    GetAccessControlResponse.add_member(:status, Shapes::ShapeRef.new(shape: AccessControlStatus, required: true, location_name: "Status"))
    GetAccessControlResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "StatusReason"))
    GetAccessControlResponse.add_member(:enabled_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EnabledAt"))
    GetAccessControlResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetAccessControlResponse.struct_class = Types::GetAccessControlResponse

    GetAliasRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetAliasRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    GetAliasRequest.add_member(:alias_name, Shapes::ShapeRef.new(shape: AliasName, required: true, location: "uri", location_name: "AliasName"))
    GetAliasRequest.struct_class = Types::GetAliasRequest

    GetAliasResponse.add_member(:alias_name, Shapes::ShapeRef.new(shape: AliasName, required: true, location_name: "AliasName"))
    GetAliasResponse.add_member(:alias_arn, Shapes::ShapeRef.new(shape: AliasArn, required: true, location_name: "AliasArn"))
    GetAliasResponse.add_member(:type, Shapes::ShapeRef.new(shape: AliasType, required: true, location_name: "Type"))
    GetAliasResponse.add_member(:url, Shapes::ShapeRef.new(shape: AliasUrl, location_name: "Url"))
    GetAliasResponse.add_member(:routing_config, Shapes::ShapeRef.new(shape: RoutingConfig, location_name: "RoutingConfig"))
    GetAliasResponse.add_member(:gradual_rollout_config, Shapes::ShapeRef.new(shape: GradualRolloutConfig, location_name: "GradualRolloutConfig"))
    GetAliasResponse.add_member(:gradual_rollout_state, Shapes::ShapeRef.new(shape: GradualRolloutState, location_name: "GradualRolloutState"))
    GetAliasResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetAliasResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetAliasResponse.struct_class = Types::GetAliasResponse

    GetApiKeyRequest.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location: "querystring", location_name: "branchArn"))
    GetApiKeyRequest.add_member(:api_key_id, Shapes::ShapeRef.new(shape: ApiKeyId, required: true, location: "uri", location_name: "ApiKeyId"))
    GetApiKeyRequest.struct_class = Types::GetApiKeyRequest

    GetApiKeyResponse.add_member(:api_key, Shapes::ShapeRef.new(shape: ApiKey, required: true, location_name: "ApiKey"))
    GetApiKeyResponse.add_member(:api_key_id, Shapes::ShapeRef.new(shape: ApiKeyId, required: true, location_name: "ApiKeyId"))
    GetApiKeyResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetApiKeyResponse.add_member(:status, Shapes::ShapeRef.new(shape: ApiKeyStatus, required: true, location_name: "Status"))
    GetApiKeyResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    GetApiKeyResponse.struct_class = Types::GetApiKeyResponse

    GetAppRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetAppRequest.struct_class = Types::GetAppRequest

    GetAppResponse.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    GetAppResponse.add_member(:app_arn, Shapes::ShapeRef.new(shape: AppArn, required: true, location_name: "AppArn"))
    GetAppResponse.add_member(:source_config, Shapes::ShapeRef.new(shape: AppSourceConfig, location_name: "SourceConfig"))
    GetAppResponse.add_member(:web, Shapes::ShapeRef.new(shape: AppWebConfig, location_name: "Web"))
    GetAppResponse.add_member(:backend, Shapes::ShapeRef.new(shape: AppBackend, location_name: "Backend"))
    GetAppResponse.add_member(:waf_configs, Shapes::ShapeRef.new(shape: WafConfigList, location_name: "WafConfigs"))
    GetAppResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetAppResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetAppResponse.struct_class = Types::GetAppResponse

    GetBranchRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetBranchRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    GetBranchRequest.add_member(:branch_name, Shapes::ShapeRef.new(shape: BranchName, required: true, location: "uri", location_name: "BranchName"))
    GetBranchRequest.struct_class = Types::GetBranchRequest

    GetBranchResponse.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    GetBranchResponse.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    GetBranchResponse.add_member(:branch_name, Shapes::ShapeRef.new(shape: BranchName, required: true, location_name: "BranchName"))
    GetBranchResponse.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location_name: "BranchArn"))
    GetBranchResponse.add_member(:git_branch_name, Shapes::ShapeRef.new(shape: GitBranchName, location_name: "GitBranchName"))
    GetBranchResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetBranchResponse.add_member(:backend, Shapes::ShapeRef.new(shape: BranchBackend, location_name: "Backend"))
    GetBranchResponse.add_member(:source_branch, Shapes::ShapeRef.new(shape: RestoreSourceBranch, location_name: "SourceBranch"))
    GetBranchResponse.struct_class = Types::GetBranchResponse

    GetDeploymentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetDeploymentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    GetDeploymentRequest.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location: "uri", location_name: "DeploymentId"))
    GetDeploymentRequest.struct_class = Types::GetDeploymentRequest

    GetDeploymentResponse.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    GetDeploymentResponse.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location_name: "DeploymentId"))
    GetDeploymentResponse.add_member(:deployment_arn, Shapes::ShapeRef.new(shape: DeploymentArn, required: true, location_name: "DeploymentArn"))
    GetDeploymentResponse.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    GetDeploymentResponse.add_member(:source_config, Shapes::ShapeRef.new(shape: DeploymentSourceConfig, location_name: "SourceConfig"))
    GetDeploymentResponse.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    GetDeploymentResponse.add_member(:status, Shapes::ShapeRef.new(shape: DeploymentStatus, required: true, location_name: "Status"))
    GetDeploymentResponse.add_member(:domain_name, Shapes::ShapeRef.new(shape: DomainName, location_name: "DomainName"))
    GetDeploymentResponse.add_member(:aliases, Shapes::ShapeRef.new(shape: AliasSummaryList, location_name: "Aliases"))
    GetDeploymentResponse.add_member(:environment_variables, Shapes::ShapeRef.new(shape: EnvironmentVariableOutputList, location_name: "EnvironmentVariables"))
    GetDeploymentResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetDeploymentResponse.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "StartedAt"))
    GetDeploymentResponse.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EndedAt"))
    GetDeploymentResponse.add_member(:expired_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "ExpiredAt"))
    GetDeploymentResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "StatusReason"))
    GetDeploymentResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: DeploymentStatusReasonCode, location_name: "StatusReasonCode"))
    GetDeploymentResponse.add_member(:session_policy, Shapes::ShapeRef.new(shape: SessionPolicy, location_name: "SessionPolicy"))
    GetDeploymentResponse.add_member(:branch, Shapes::ShapeRef.new(shape: DeploymentBranch, location_name: "Branch"))
    GetDeploymentResponse.add_member(:backend, Shapes::ShapeRef.new(shape: DeploymentBackend, location_name: "Backend"))
    GetDeploymentResponse.add_member(:steps, Shapes::ShapeRef.new(shape: DeploymentSteps, location_name: "Steps"))
    GetDeploymentResponse.struct_class = Types::GetDeploymentResponse

    GetDomainAssociationRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetDomainAssociationRequest.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location: "uri", location_name: "DomainName"))
    GetDomainAssociationRequest.struct_class = Types::GetDomainAssociationRequest

    GetDomainAssociationResponse.add_member(:domain_association_arn, Shapes::ShapeRef.new(shape: DomainAssociationArn, required: true, location_name: "DomainAssociationArn"))
    GetDomainAssociationResponse.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location_name: "DomainName"))
    GetDomainAssociationResponse.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    GetDomainAssociationResponse.add_member(:routing, Shapes::ShapeRef.new(shape: Routing, required: true, location_name: "Routing"))
    GetDomainAssociationResponse.add_member(:dns_management_type, Shapes::ShapeRef.new(shape: DnsManagementType, required: true, location_name: "DnsManagementType"))
    GetDomainAssociationResponse.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainAssociationStatus, required: true, location_name: "DomainStatus"))
    GetDomainAssociationResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: DomainStatusReasonCode, location_name: "StatusReasonCode"))
    GetDomainAssociationResponse.add_member(:status_message, Shapes::ShapeRef.new(shape: String, location_name: "StatusMessage"))
    GetDomainAssociationResponse.add_member(:ownership_verification_status, Shapes::ShapeRef.new(shape: OwnershipVerificationStatus, location_name: "OwnershipVerificationStatus"))
    GetDomainAssociationResponse.add_member(:certificate_status, Shapes::ShapeRef.new(shape: CertificateStatus, location_name: "CertificateStatus"))
    GetDomainAssociationResponse.add_member(:dns_records, Shapes::ShapeRef.new(shape: DnsRecordList, required: true, location_name: "DnsRecords"))
    GetDomainAssociationResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetDomainAssociationResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    GetDomainAssociationResponse.struct_class = Types::GetDomainAssociationResponse

    GetDomainConnectUrlRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetDomainConnectUrlRequest.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location: "uri", location_name: "DomainName"))
    GetDomainConnectUrlRequest.add_member(:callback_url, Shapes::ShapeRef.new(shape: DomainConnectCallbackUrl, location: "querystring", location_name: "callbackUrl"))
    GetDomainConnectUrlRequest.struct_class = Types::GetDomainConnectUrlRequest

    GetDomainConnectUrlResponse.add_member(:status, Shapes::ShapeRef.new(shape: DomainConnectStatus, required: true, location_name: "Status"))
    GetDomainConnectUrlResponse.add_member(:signed_redirect_url, Shapes::ShapeRef.new(shape: DomainConnectRedirectUrl, location_name: "SignedRedirectUrl"))
    GetDomainConnectUrlResponse.add_member(:provider_id, Shapes::ShapeRef.new(shape: DomainConnectProviderId, location_name: "ProviderId"))
    GetDomainConnectUrlResponse.add_member(:provider_display_name, Shapes::ShapeRef.new(shape: DomainConnectProviderDisplayName, location_name: "ProviderDisplayName"))
    GetDomainConnectUrlResponse.struct_class = Types::GetDomainConnectUrlResponse

    GetEnvironmentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetEnvironmentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    GetEnvironmentRequest.struct_class = Types::GetEnvironmentRequest

    GetEnvironmentResponse.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    GetEnvironmentResponse.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    GetEnvironmentResponse.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "EnvironmentArn"))
    GetEnvironmentResponse.add_member(:type, Shapes::ShapeRef.new(shape: EnvironmentType, required: true, location_name: "Type"))
    GetEnvironmentResponse.add_member(:environment_role_arn, Shapes::ShapeRef.new(shape: EnvironmentRoleArn, required: true, location_name: "EnvironmentRoleArn"))
    GetEnvironmentResponse.add_member(:environment_role_permission_mode, Shapes::ShapeRef.new(shape: EnvironmentRolePermissionMode, location_name: "EnvironmentRolePermissionMode"))
    GetEnvironmentResponse.add_member(:source_config, Shapes::ShapeRef.new(shape: EnvironmentSourceConfig, location_name: "SourceConfig"))
    GetEnvironmentResponse.add_member(:waf_log_configs, Shapes::ShapeRef.new(shape: WafLogConfigList, location_name: "WafLogConfigs"))
    GetEnvironmentResponse.add_member(:gradual_rollout_config, Shapes::ShapeRef.new(shape: GradualRolloutConfig, location_name: "GradualRolloutConfig"))
    GetEnvironmentResponse.add_member(:web, Shapes::ShapeRef.new(shape: EnvironmentWebConfig, location_name: "Web"))
    GetEnvironmentResponse.add_member(:backend, Shapes::ShapeRef.new(shape: EnvironmentBackend, location_name: "Backend"))
    GetEnvironmentResponse.add_member(:network_config, Shapes::ShapeRef.new(shape: EnvironmentNetworkConfig, location_name: "NetworkConfig"))
    GetEnvironmentResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetEnvironmentResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetEnvironmentResponse.struct_class = Types::GetEnvironmentResponse

    GetEnvironmentsForNetworkConnectorRequest.add_member(:network_connector_name, Shapes::ShapeRef.new(shape: NetworkConnectorName, required: true, location: "uri", location_name: "NetworkConnectorName"))
    GetEnvironmentsForNetworkConnectorRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetEnvironmentsForNetworkConnectorRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetEnvironmentsForNetworkConnectorRequest.struct_class = Types::GetEnvironmentsForNetworkConnectorRequest

    GetEnvironmentsForNetworkConnectorResponse.add_member(:connector_references, Shapes::ShapeRef.new(shape: ConnectorReferenceSummaryList, required: true, location_name: "ConnectorReferences"))
    GetEnvironmentsForNetworkConnectorResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetEnvironmentsForNetworkConnectorResponse.struct_class = Types::GetEnvironmentsForNetworkConnectorResponse

    GetFileRequest.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location: "querystring", location_name: "provider"))
    GetFileRequest.add_member(:owner, Shapes::ShapeRef.new(shape: GitOwnerName, required: true, location: "querystring", location_name: "owner"))
    GetFileRequest.add_member(:repository_name, Shapes::ShapeRef.new(shape: GitRepositoryName, location: "querystring", location_name: "repositoryName"))
    GetFileRequest.add_member(:repository_path, Shapes::ShapeRef.new(shape: GitRepositoryPath, required: true, location: "querystring", location_name: "repositoryPath"))
    GetFileRequest.add_member(:file_path, Shapes::ShapeRef.new(shape: GitFilePath, required: true, location: "querystring", location_name: "filePath"))
    GetFileRequest.add_member(:branch, Shapes::ShapeRef.new(shape: GitBranchName, required: true, location: "querystring", location_name: "branch"))
    GetFileRequest.struct_class = Types::GetFileRequest

    GetFileResponse.add_member(:file_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "FilePath"))
    GetFileResponse.add_member(:content, Shapes::ShapeRef.new(shape: Blob, required: true, location_name: "Content"))
    GetFileResponse.add_member(:sha, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Sha"))
    GetFileResponse.add_member(:size, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "Size"))
    GetFileResponse.struct_class = Types::GetFileResponse

    GetFolderRequest.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location: "querystring", location_name: "provider"))
    GetFolderRequest.add_member(:owner, Shapes::ShapeRef.new(shape: GitOwnerName, required: true, location: "querystring", location_name: "owner"))
    GetFolderRequest.add_member(:repository_name, Shapes::ShapeRef.new(shape: GitRepositoryName, location: "querystring", location_name: "repositoryName"))
    GetFolderRequest.add_member(:repository_path, Shapes::ShapeRef.new(shape: GitRepositoryPath, required: true, location: "querystring", location_name: "repositoryPath"))
    GetFolderRequest.add_member(:folder_path, Shapes::ShapeRef.new(shape: GitFilePath, required: true, location: "querystring", location_name: "folderPath"))
    GetFolderRequest.add_member(:branch, Shapes::ShapeRef.new(shape: GitBranchName, required: true, location: "querystring", location_name: "branch"))
    GetFolderRequest.struct_class = Types::GetFolderRequest

    GetFolderResponse.add_member(:folder_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "FolderPath"))
    GetFolderResponse.add_member(:sub_folders, Shapes::ShapeRef.new(shape: FolderReferenceList, required: true, location_name: "SubFolders"))
    GetFolderResponse.add_member(:files, Shapes::ShapeRef.new(shape: FileReferenceList, required: true, location_name: "Files"))
    GetFolderResponse.struct_class = Types::GetFolderResponse

    GetIdentityProviderConfigRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    GetIdentityProviderConfigRequest.struct_class = Types::GetIdentityProviderConfigRequest

    GetIdentityProviderConfigResponse.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    GetIdentityProviderConfigResponse.add_member(:identity_provider_name, Shapes::ShapeRef.new(shape: IdentityProviderName, required: true, location_name: "IdentityProviderName"))
    GetIdentityProviderConfigResponse.add_member(:identity_provider_config, Shapes::ShapeRef.new(shape: IdentityProviderConfig, required: true, location_name: "IdentityProviderConfig"))
    GetIdentityProviderConfigResponse.add_member(:status, Shapes::ShapeRef.new(shape: IdentityProviderStatus, required: true, location_name: "Status"))
    GetIdentityProviderConfigResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "StatusReason"))
    GetIdentityProviderConfigResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetIdentityProviderConfigResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    GetIdentityProviderConfigResponse.struct_class = Types::GetIdentityProviderConfigResponse

    GetIntegrationConfigurationRequest.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location: "uri", location_name: "IntegrationName"))
    GetIntegrationConfigurationRequest.struct_class = Types::GetIntegrationConfigurationRequest

    GetIntegrationConfigurationResponse.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location_name: "IntegrationName"))
    GetIntegrationConfigurationResponse.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, required: true, location_name: "IntegrationArn"))
    GetIntegrationConfigurationResponse.add_member(:integration_type_id, Shapes::ShapeRef.new(shape: IntegrationTypeId, required: true, location_name: "IntegrationTypeId"))
    GetIntegrationConfigurationResponse.add_member(:resource_configuration, Shapes::ShapeRef.new(shape: ResourceConfiguration, location_name: "ResourceConfiguration"))
    GetIntegrationConfigurationResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetIntegrationConfigurationResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetIntegrationConfigurationResponse.add_member(:environment_variables, Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableList, required: true, location_name: "EnvironmentVariables"))
    GetIntegrationConfigurationResponse.struct_class = Types::GetIntegrationConfigurationResponse

    GetIntegrationConnectionRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location: "uri", location_name: "ConnectionId"))
    GetIntegrationConnectionRequest.struct_class = Types::GetIntegrationConnectionRequest

    GetIntegrationConnectionResponse.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location_name: "ConnectionId"))
    GetIntegrationConnectionResponse.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location_name: "IntegrationName"))
    GetIntegrationConnectionResponse.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, required: true, location_name: "IntegrationArn"))
    GetIntegrationConnectionResponse.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "EnvironmentArn"))
    GetIntegrationConnectionResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetIntegrationConnectionResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetIntegrationConnectionResponse.struct_class = Types::GetIntegrationConnectionResponse

    GetNetworkConnectorRequest.add_member(:network_connector_name, Shapes::ShapeRef.new(shape: NetworkConnectorName, required: true, location: "uri", location_name: "NetworkConnectorName"))
    GetNetworkConnectorRequest.struct_class = Types::GetNetworkConnectorRequest

    GetNetworkConnectorResponse.add_member(:network_connector_name, Shapes::ShapeRef.new(shape: NetworkConnectorName, required: true, location_name: "NetworkConnectorName"))
    GetNetworkConnectorResponse.add_member(:network_connector_arn, Shapes::ShapeRef.new(shape: NetworkConnectorArn, required: true, location_name: "NetworkConnectorArn"))
    GetNetworkConnectorResponse.add_member(:subnet_ids, Shapes::ShapeRef.new(shape: SubnetIdList, required: true, location_name: "SubnetIds"))
    GetNetworkConnectorResponse.add_member(:security_group_ids, Shapes::ShapeRef.new(shape: SecurityGroupIdList, required: true, location_name: "SecurityGroupIds"))
    GetNetworkConnectorResponse.add_member(:network_connector_role_arn, Shapes::ShapeRef.new(shape: NetworkConnectorRoleArn, required: true, location_name: "NetworkConnectorRoleArn"))
    GetNetworkConnectorResponse.add_member(:status, Shapes::ShapeRef.new(shape: NetworkConnectorStatus, required: true, location_name: "Status"))
    GetNetworkConnectorResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "StatusReason"))
    GetNetworkConnectorResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetNetworkConnectorResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetNetworkConnectorResponse.struct_class = Types::GetNetworkConnectorResponse

    GetRestoreWindowRequest.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location: "querystring", location_name: "branchArn"))
    GetRestoreWindowRequest.struct_class = Types::GetRestoreWindowRequest

    GetRestoreWindowResponse.add_member(:earliest_restorable_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EarliestRestorableTime"))
    GetRestoreWindowResponse.add_member(:latest_restorable_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "LatestRestorableTime"))
    GetRestoreWindowResponse.struct_class = Types::GetRestoreWindowResponse

    GetSourceUploadRequest.add_member(:source_upload_id, Shapes::ShapeRef.new(shape: SourceUploadId, required: true, location: "uri", location_name: "SourceUploadId"))
    GetSourceUploadRequest.struct_class = Types::GetSourceUploadRequest

    GetSourceUploadResponse.add_member(:source_upload_id, Shapes::ShapeRef.new(shape: SourceUploadId, required: true, location_name: "SourceUploadId"))
    GetSourceUploadResponse.add_member(:zip_upload, Shapes::ShapeRef.new(shape: ZipUpload, required: true, location_name: "ZipUpload"))
    GetSourceUploadResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    GetSourceUploadResponse.add_member(:upload_expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UploadExpiresAt"))
    GetSourceUploadResponse.add_member(:size_in_bytes, Shapes::ShapeRef.new(shape: SizeInBytes, required: true, location_name: "SizeInBytes"))
    GetSourceUploadResponse.struct_class = Types::GetSourceUploadResponse

    GitBranchList.member = Shapes::ShapeRef.new(shape: GitBranchSummary)

    GitBranchSummary.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Name"))
    GitBranchSummary.struct_class = Types::GitBranchSummary

    GitConnectionDisconnectedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    GitConnectionDisconnectedException.struct_class = Types::GitConnectionDisconnectedException

    GitConnectionList.member = Shapes::ShapeRef.new(shape: GitConnectionSummary)

    GitConnectionSummary.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location_name: "Provider"))
    GitConnectionSummary.add_member(:owner, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Owner"))
    GitConnectionSummary.struct_class = Types::GitConnectionSummary

    GradualRolloutConfig.add_member(:preset_config, Shapes::ShapeRef.new(shape: PresetConfig, location_name: "PresetConfig"))
    GradualRolloutConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    GradualRolloutConfig.add_member_subclass(:preset_config, Types::GradualRolloutConfig::PresetConfig)
    GradualRolloutConfig.add_member_subclass(:unknown, Types::GradualRolloutConfig::Unknown)
    GradualRolloutConfig.struct_class = Types::GradualRolloutConfig

    GradualRolloutState.add_member(:status, Shapes::ShapeRef.new(shape: GradualRolloutStatus, required: true, location_name: "Status"))
    GradualRolloutState.add_member(:source_routing_config, Shapes::ShapeRef.new(shape: RoutingConfig, required: true, location_name: "SourceRoutingConfig"))
    GradualRolloutState.add_member(:target_routing_config, Shapes::ShapeRef.new(shape: RoutingConfig, required: true, location_name: "TargetRoutingConfig"))
    GradualRolloutState.add_member(:schedule, Shapes::ShapeRef.new(shape: RolloutStageList, required: true, location_name: "Schedule"))
    GradualRolloutState.add_member(:current_stage_index, Shapes::ShapeRef.new(shape: GradualRolloutStateCurrentStageIndexInteger, required: true, location_name: "CurrentStageIndex"))
    GradualRolloutState.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "StartedAt"))
    GradualRolloutState.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EndedAt"))
    GradualRolloutState.struct_class = Types::GradualRolloutState

    IamIdentityCenterConfig.add_member(:instance_arn, Shapes::ShapeRef.new(shape: String, location_name: "InstanceArn"))
    IamIdentityCenterConfig.add_member(:group_id, Shapes::ShapeRef.new(shape: String, location_name: "GroupId"))
    IamIdentityCenterConfig.struct_class = Types::IamIdentityCenterConfig

    IdentityProviderConfig.add_member(:oidc, Shapes::ShapeRef.new(shape: OidcConfigOutput, location_name: "Oidc"))
    IdentityProviderConfig.add_member(:iam_identity_center, Shapes::ShapeRef.new(shape: IamIdentityCenterConfig, location_name: "IamIdentityCenter"))
    IdentityProviderConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IdentityProviderConfig.add_member_subclass(:oidc, Types::IdentityProviderConfig::Oidc)
    IdentityProviderConfig.add_member_subclass(:iam_identity_center, Types::IdentityProviderConfig::IamIdentityCenter)
    IdentityProviderConfig.add_member_subclass(:unknown, Types::IdentityProviderConfig::Unknown)
    IdentityProviderConfig.struct_class = Types::IdentityProviderConfig

    IdentityProviderConfigRequest.add_member(:oidc, Shapes::ShapeRef.new(shape: OidcConfig, location_name: "Oidc"))
    IdentityProviderConfigRequest.add_member(:iam_identity_center, Shapes::ShapeRef.new(shape: IamIdentityCenterConfig, location_name: "IamIdentityCenter"))
    IdentityProviderConfigRequest.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IdentityProviderConfigRequest.add_member_subclass(:oidc, Types::IdentityProviderConfigRequest::Oidc)
    IdentityProviderConfigRequest.add_member_subclass(:iam_identity_center, Types::IdentityProviderConfigRequest::IamIdentityCenter)
    IdentityProviderConfigRequest.add_member_subclass(:unknown, Types::IdentityProviderConfigRequest::Unknown)
    IdentityProviderConfigRequest.struct_class = Types::IdentityProviderConfigRequest

    IntegrationConfigurationSummary.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location_name: "IntegrationName"))
    IntegrationConfigurationSummary.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, required: true, location_name: "IntegrationArn"))
    IntegrationConfigurationSummary.add_member(:integration_type_id, Shapes::ShapeRef.new(shape: IntegrationTypeId, required: true, location_name: "IntegrationTypeId"))
    IntegrationConfigurationSummary.add_member(:resource_configuration, Shapes::ShapeRef.new(shape: ResourceConfiguration, location_name: "ResourceConfiguration"))
    IntegrationConfigurationSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    IntegrationConfigurationSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    IntegrationConfigurationSummary.add_member(:environment_variables, Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableList, required: true, location_name: "EnvironmentVariables"))
    IntegrationConfigurationSummary.struct_class = Types::IntegrationConfigurationSummary

    IntegrationConfigurationSummaryList.member = Shapes::ShapeRef.new(shape: IntegrationConfigurationSummary)

    IntegrationConnectionSummary.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location_name: "ConnectionId"))
    IntegrationConnectionSummary.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location_name: "IntegrationName"))
    IntegrationConnectionSummary.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, required: true, location_name: "IntegrationArn"))
    IntegrationConnectionSummary.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "EnvironmentArn"))
    IntegrationConnectionSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    IntegrationConnectionSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    IntegrationConnectionSummary.struct_class = Types::IntegrationConnectionSummary

    IntegrationConnectionSummaryList.member = Shapes::ShapeRef.new(shape: IntegrationConnectionSummary)

    IntegrationEnvironmentVariable.add_member(:key, Shapes::ShapeRef.new(shape: EnvironmentVariableKey, required: true, location_name: "Key"))
    IntegrationEnvironmentVariable.add_member(:key_override, Shapes::ShapeRef.new(shape: EnvironmentVariableKey, location_name: "KeyOverride"))
    IntegrationEnvironmentVariable.add_member(:value, Shapes::ShapeRef.new(shape: EnvironmentVariableValue, location_name: "Value"))
    IntegrationEnvironmentVariable.add_member(:type, Shapes::ShapeRef.new(shape: EnvironmentVariableType, location_name: "Type"))
    IntegrationEnvironmentVariable.struct_class = Types::IntegrationEnvironmentVariable

    IntegrationEnvironmentVariableDescriptor.add_member(:key, Shapes::ShapeRef.new(shape: EnvironmentVariableKey, required: true, location_name: "Key"))
    IntegrationEnvironmentVariableDescriptor.struct_class = Types::IntegrationEnvironmentVariableDescriptor

    IntegrationEnvironmentVariableDescriptorList.member = Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableDescriptor)

    IntegrationEnvironmentVariableInput.add_member(:key, Shapes::ShapeRef.new(shape: EnvironmentVariableKey, required: true, location_name: "Key"))
    IntegrationEnvironmentVariableInput.add_member(:key_override, Shapes::ShapeRef.new(shape: EnvironmentVariableKey, location_name: "KeyOverride"))
    IntegrationEnvironmentVariableInput.add_member(:value, Shapes::ShapeRef.new(shape: EnvironmentVariableValue, location_name: "Value"))
    IntegrationEnvironmentVariableInput.add_member(:type, Shapes::ShapeRef.new(shape: EnvironmentVariableType, location_name: "Type"))
    IntegrationEnvironmentVariableInput.struct_class = Types::IntegrationEnvironmentVariableInput

    IntegrationEnvironmentVariableInputList.member = Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableInput)

    IntegrationEnvironmentVariableKeyList.member = Shapes::ShapeRef.new(shape: EnvironmentVariableKey)

    IntegrationEnvironmentVariableList.member = Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariable)

    IntegrationType.add_member(:id, Shapes::ShapeRef.new(shape: IntegrationTypeId, required: true, location_name: "Id"))
    IntegrationType.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Name"))
    IntegrationType.add_member(:environment_variables, Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableDescriptorList, required: true, location_name: "EnvironmentVariables"))
    IntegrationType.struct_class = Types::IntegrationType

    IntegrationTypeList.member = Shapes::ShapeRef.new(shape: IntegrationType)

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    ListAccessControlsRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListAccessControlsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListAccessControlsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListAccessControlsRequest.struct_class = Types::ListAccessControlsRequest

    ListAccessControlsResponse.add_member(:access_controls, Shapes::ShapeRef.new(shape: AccessControlSummaryList, required: true, location_name: "AccessControls"))
    ListAccessControlsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAccessControlsResponse.struct_class = Types::ListAccessControlsResponse

    ListAliasesRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListAliasesRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    ListAliasesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListAliasesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListAliasesRequest.struct_class = Types::ListAliasesRequest

    ListAliasesResponse.add_member(:aliases, Shapes::ShapeRef.new(shape: AliasSummaryList, required: true, location_name: "Aliases"))
    ListAliasesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAliasesResponse.struct_class = Types::ListAliasesResponse

    ListApiKeysRequest.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location: "querystring", location_name: "branchArn"))
    ListApiKeysRequest.add_member(:status, Shapes::ShapeRef.new(shape: ApiKeyStatus, location: "querystring", location_name: "status"))
    ListApiKeysRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListApiKeysRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListApiKeysRequest.struct_class = Types::ListApiKeysRequest

    ListApiKeysResponse.add_member(:api_keys, Shapes::ShapeRef.new(shape: ApiKeySummaryList, required: true, location_name: "ApiKeys"))
    ListApiKeysResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListApiKeysResponse.struct_class = Types::ListApiKeysResponse

    ListAppsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListAppsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListAppsRequest.struct_class = Types::ListAppsRequest

    ListAppsResponse.add_member(:apps, Shapes::ShapeRef.new(shape: AppSummaryList, required: true, location_name: "Apps"))
    ListAppsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAppsResponse.struct_class = Types::ListAppsResponse

    ListBranchesRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListBranchesRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    ListBranchesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListBranchesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListBranchesRequest.struct_class = Types::ListBranchesRequest

    ListBranchesResponse.add_member(:branches, Shapes::ShapeRef.new(shape: BranchList, required: true, location_name: "Branches"))
    ListBranchesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListBranchesResponse.struct_class = Types::ListBranchesResponse

    ListDeploymentsForAppRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListDeploymentsForAppRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListDeploymentsForAppRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListDeploymentsForAppRequest.struct_class = Types::ListDeploymentsForAppRequest

    ListDeploymentsForAppResponse.add_member(:deployments, Shapes::ShapeRef.new(shape: DeploymentSummaryList, required: true, location_name: "Deployments"))
    ListDeploymentsForAppResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListDeploymentsForAppResponse.struct_class = Types::ListDeploymentsForAppResponse

    ListDeploymentsForEnvironmentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListDeploymentsForEnvironmentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    ListDeploymentsForEnvironmentRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListDeploymentsForEnvironmentRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListDeploymentsForEnvironmentRequest.struct_class = Types::ListDeploymentsForEnvironmentRequest

    ListDeploymentsForEnvironmentResponse.add_member(:deployments, Shapes::ShapeRef.new(shape: DeploymentSummaryList, required: true, location_name: "Deployments"))
    ListDeploymentsForEnvironmentResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListDeploymentsForEnvironmentResponse.struct_class = Types::ListDeploymentsForEnvironmentResponse

    ListDomainAssociationsForAccountRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListDomainAssociationsForAccountRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListDomainAssociationsForAccountRequest.struct_class = Types::ListDomainAssociationsForAccountRequest

    ListDomainAssociationsForAccountResponse.add_member(:domain_associations, Shapes::ShapeRef.new(shape: DomainAssociationAccountSummaryList, required: true, location_name: "DomainAssociations"))
    ListDomainAssociationsForAccountResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListDomainAssociationsForAccountResponse.struct_class = Types::ListDomainAssociationsForAccountResponse

    ListDomainAssociationsForAppRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListDomainAssociationsForAppRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListDomainAssociationsForAppRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListDomainAssociationsForAppRequest.struct_class = Types::ListDomainAssociationsForAppRequest

    ListDomainAssociationsForAppResponse.add_member(:domain_associations, Shapes::ShapeRef.new(shape: DomainAssociationSummaryList, required: true, location_name: "DomainAssociations"))
    ListDomainAssociationsForAppResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListDomainAssociationsForAppResponse.struct_class = Types::ListDomainAssociationsForAppResponse

    ListEnvironmentVariablesRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListEnvironmentVariablesRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    ListEnvironmentVariablesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListEnvironmentVariablesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListEnvironmentVariablesRequest.struct_class = Types::ListEnvironmentVariablesRequest

    ListEnvironmentVariablesResponse.add_member(:environment_variables, Shapes::ShapeRef.new(shape: EnvironmentVariableOutputList, required: true, location_name: "EnvironmentVariables"))
    ListEnvironmentVariablesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListEnvironmentVariablesResponse.struct_class = Types::ListEnvironmentVariablesResponse

    ListEnvironmentsRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ListEnvironmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListEnvironmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListEnvironmentsRequest.struct_class = Types::ListEnvironmentsRequest

    ListEnvironmentsResponse.add_member(:environments, Shapes::ShapeRef.new(shape: EnvironmentSummaryList, required: true, location_name: "Environments"))
    ListEnvironmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListEnvironmentsResponse.struct_class = Types::ListEnvironmentsResponse

    ListGitBranchesRequest.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location: "querystring", location_name: "provider"))
    ListGitBranchesRequest.add_member(:owner, Shapes::ShapeRef.new(shape: GitOwnerName, required: true, location: "querystring", location_name: "owner"))
    ListGitBranchesRequest.add_member(:repository_name, Shapes::ShapeRef.new(shape: GitRepositoryName, location: "querystring", location_name: "repositoryName"))
    ListGitBranchesRequest.add_member(:repository_path, Shapes::ShapeRef.new(shape: GitRepositoryPath, required: true, location: "querystring", location_name: "repositoryPath"))
    ListGitBranchesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListGitBranchesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListGitBranchesRequest.struct_class = Types::ListGitBranchesRequest

    ListGitBranchesResponse.add_member(:branches, Shapes::ShapeRef.new(shape: GitBranchList, required: true, location_name: "Branches"))
    ListGitBranchesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListGitBranchesResponse.struct_class = Types::ListGitBranchesResponse

    ListGitConnectionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListGitConnectionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListGitConnectionsRequest.struct_class = Types::ListGitConnectionsRequest

    ListGitConnectionsResponse.add_member(:git_connections, Shapes::ShapeRef.new(shape: GitConnectionList, required: true, location_name: "GitConnections"))
    ListGitConnectionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListGitConnectionsResponse.struct_class = Types::ListGitConnectionsResponse

    ListIntegrationConfigurationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListIntegrationConfigurationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListIntegrationConfigurationsRequest.struct_class = Types::ListIntegrationConfigurationsRequest

    ListIntegrationConfigurationsResponse.add_member(:integration_configurations, Shapes::ShapeRef.new(shape: IntegrationConfigurationSummaryList, required: true, location_name: "IntegrationConfigurations"))
    ListIntegrationConfigurationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListIntegrationConfigurationsResponse.struct_class = Types::ListIntegrationConfigurationsResponse

    ListIntegrationConnectionsRequest.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, location: "querystring", location_name: "integrationArn"))
    ListIntegrationConnectionsRequest.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, location: "querystring", location_name: "environmentArn"))
    ListIntegrationConnectionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListIntegrationConnectionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListIntegrationConnectionsRequest.struct_class = Types::ListIntegrationConnectionsRequest

    ListIntegrationConnectionsResponse.add_member(:integration_connections, Shapes::ShapeRef.new(shape: IntegrationConnectionSummaryList, required: true, location_name: "IntegrationConnections"))
    ListIntegrationConnectionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListIntegrationConnectionsResponse.struct_class = Types::ListIntegrationConnectionsResponse

    ListIntegrationTypesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListIntegrationTypesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListIntegrationTypesRequest.struct_class = Types::ListIntegrationTypesRequest

    ListIntegrationTypesResponse.add_member(:integration_types, Shapes::ShapeRef.new(shape: IntegrationTypeList, required: true, location_name: "IntegrationTypes"))
    ListIntegrationTypesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListIntegrationTypesResponse.struct_class = Types::ListIntegrationTypesResponse

    ListNetworkConnectorsRequest.add_member(:status_filter, Shapes::ShapeRef.new(shape: NetworkConnectorStatus, location: "querystring", location_name: "status"))
    ListNetworkConnectorsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListNetworkConnectorsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListNetworkConnectorsRequest.struct_class = Types::ListNetworkConnectorsRequest

    ListNetworkConnectorsResponse.add_member(:network_connectors, Shapes::ShapeRef.new(shape: NetworkConnectorSummaryList, required: true, location_name: "NetworkConnectors"))
    ListNetworkConnectorsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListNetworkConnectorsResponse.struct_class = Types::ListNetworkConnectorsResponse

    ListPlanViolationsRequest.add_member(:target_plan, Shapes::ShapeRef.new(shape: PlanTier, required: true, location: "querystring", location_name: "targetPlan"))
    ListPlanViolationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListPlanViolationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListPlanViolationsRequest.struct_class = Types::ListPlanViolationsRequest

    ListPlanViolationsResponse.add_member(:violations, Shapes::ShapeRef.new(shape: PlanViolationList, required: true, location_name: "Violations"))
    ListPlanViolationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListPlanViolationsResponse.struct_class = Types::ListPlanViolationsResponse

    ListRepositoriesRequest.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location: "querystring", location_name: "provider"))
    ListRepositoriesRequest.add_member(:owner, Shapes::ShapeRef.new(shape: GitOwnerName, required: true, location: "querystring", location_name: "owner"))
    ListRepositoriesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListRepositoriesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListRepositoriesRequest.struct_class = Types::ListRepositoriesRequest

    ListRepositoriesResponse.add_member(:repositories, Shapes::ShapeRef.new(shape: RepositoryList, required: true, location_name: "Repositories"))
    ListRepositoriesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListRepositoriesResponse.struct_class = Types::ListRepositoriesResponse

    ListSourceUploadsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListSourceUploadsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListSourceUploadsRequest.struct_class = Types::ListSourceUploadsRequest

    ListSourceUploadsResponse.add_member(:source_uploads, Shapes::ShapeRef.new(shape: SourceUploadSummaryList, required: true, location_name: "SourceUploads"))
    ListSourceUploadsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListSourceUploadsResponse.struct_class = Types::ListSourceUploadsResponse

    ListTagsForResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "Tags"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    MigrationNameList.member = Shapes::ShapeRef.new(shape: MigrationName)

    MigrationStep.add_member(:status, Shapes::ShapeRef.new(shape: DeploymentStepStatus, required: true, location_name: "Status"))
    MigrationStep.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "StartedAt"))
    MigrationStep.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EndedAt"))
    MigrationStep.add_member(:applied_migration_names, Shapes::ShapeRef.new(shape: MigrationNameList, location_name: "AppliedMigrationNames"))
    MigrationStep.add_member(:skipped_migration_names, Shapes::ShapeRef.new(shape: MigrationNameList, location_name: "SkippedMigrationNames"))
    MigrationStep.struct_class = Types::MigrationStep

    NetworkConnectorSummary.add_member(:network_connector_name, Shapes::ShapeRef.new(shape: NetworkConnectorName, required: true, location_name: "NetworkConnectorName"))
    NetworkConnectorSummary.add_member(:network_connector_arn, Shapes::ShapeRef.new(shape: NetworkConnectorArn, required: true, location_name: "NetworkConnectorArn"))
    NetworkConnectorSummary.add_member(:status, Shapes::ShapeRef.new(shape: NetworkConnectorStatus, required: true, location_name: "Status"))
    NetworkConnectorSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "StatusReason"))
    NetworkConnectorSummary.struct_class = Types::NetworkConnectorSummary

    NetworkConnectorSummaryList.member = Shapes::ShapeRef.new(shape: NetworkConnectorSummary)

    NoSource.struct_class = Types::NoSource

    OidcConfig.add_member(:issuer_url, Shapes::ShapeRef.new(shape: OidcConfigIssuerUrlString, required: true, location_name: "IssuerUrl"))
    OidcConfig.add_member(:client_id, Shapes::ShapeRef.new(shape: OidcConfigClientIdString, required: true, location_name: "ClientId"))
    OidcConfig.add_member(:client_secret, Shapes::ShapeRef.new(shape: OidcClientSecret, required: true, location_name: "ClientSecret"))
    OidcConfig.add_member(:token_type, Shapes::ShapeRef.new(shape: AccessControlTokenType, location_name: "TokenType"))
    OidcConfig.add_member(:token_validations, Shapes::ShapeRef.new(shape: TokenValidationList, location_name: "TokenValidations"))
    OidcConfig.add_member(:authorization_endpoint, Shapes::ShapeRef.new(shape: OidcConfigAuthorizationEndpointString, location_name: "AuthorizationEndpoint"))
    OidcConfig.add_member(:token_endpoint, Shapes::ShapeRef.new(shape: OidcConfigTokenEndpointString, location_name: "TokenEndpoint"))
    OidcConfig.add_member(:grant_type, Shapes::ShapeRef.new(shape: AccessControlGrantType, location_name: "GrantType"))
    OidcConfig.add_member(:refresh_token_strategy, Shapes::ShapeRef.new(shape: RefreshTokenStrategy, location_name: "RefreshTokenStrategy"))
    OidcConfig.add_member(:authorize_request_params, Shapes::ShapeRef.new(shape: RequestParamsMap, location_name: "AuthorizeRequestParams"))
    OidcConfig.add_member(:token_request_params, Shapes::ShapeRef.new(shape: RequestParamsMap, location_name: "TokenRequestParams"))
    OidcConfig.struct_class = Types::OidcConfig

    OidcConfigOutput.add_member(:issuer_url, Shapes::ShapeRef.new(shape: String, location_name: "IssuerUrl"))
    OidcConfigOutput.add_member(:client_id, Shapes::ShapeRef.new(shape: String, location_name: "ClientId"))
    OidcConfigOutput.add_member(:token_type, Shapes::ShapeRef.new(shape: AccessControlTokenType, location_name: "TokenType"))
    OidcConfigOutput.add_member(:token_validations, Shapes::ShapeRef.new(shape: TokenValidationList, location_name: "TokenValidations"))
    OidcConfigOutput.add_member(:authorization_endpoint, Shapes::ShapeRef.new(shape: String, location_name: "AuthorizationEndpoint"))
    OidcConfigOutput.add_member(:token_endpoint, Shapes::ShapeRef.new(shape: String, location_name: "TokenEndpoint"))
    OidcConfigOutput.add_member(:grant_type, Shapes::ShapeRef.new(shape: AccessControlGrantType, location_name: "GrantType"))
    OidcConfigOutput.add_member(:refresh_token_strategy, Shapes::ShapeRef.new(shape: RefreshTokenStrategy, location_name: "RefreshTokenStrategy"))
    OidcConfigOutput.add_member(:authorize_request_params, Shapes::ShapeRef.new(shape: RequestParamsMap, location_name: "AuthorizeRequestParams"))
    OidcConfigOutput.add_member(:token_request_params, Shapes::ShapeRef.new(shape: RequestParamsMap, location_name: "TokenRequestParams"))
    OidcConfigOutput.struct_class = Types::OidcConfigOutput

    PlanViolation.add_member(:code, Shapes::ShapeRef.new(shape: ViolationCode, required: true, location_name: "Code"))
    PlanViolation.add_member(:message, Shapes::ShapeRef.new(shape: PlanViolationMessageString, location_name: "Message"))
    PlanViolation.add_member(:region_limits, Shapes::ShapeRef.new(shape: RegionLimitList, location_name: "RegionLimits"))
    PlanViolation.add_member(:app_limits, Shapes::ShapeRef.new(shape: AppLimitList, location_name: "AppLimits"))
    PlanViolation.add_member(:resources, Shapes::ShapeRef.new(shape: ViolationResourceList, location_name: "Resources"))
    PlanViolation.struct_class = Types::PlanViolation

    PlanViolationList.member = Shapes::ShapeRef.new(shape: PlanViolation)

    PresetConfig.add_member(:preset, Shapes::ShapeRef.new(shape: RolloutPreset, required: true, location_name: "Preset"))
    PresetConfig.struct_class = Types::PresetConfig

    PutEnvironmentVariablesRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    PutEnvironmentVariablesRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    PutEnvironmentVariablesRequest.add_member(:environment_variables, Shapes::ShapeRef.new(shape: EnvironmentVariableInputList, required: true, location_name: "EnvironmentVariables"))
    PutEnvironmentVariablesRequest.struct_class = Types::PutEnvironmentVariablesRequest

    PutEnvironmentVariablesResponse.struct_class = Types::PutEnvironmentVariablesResponse

    PutIdentityProviderConfigRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    PutIdentityProviderConfigRequest.add_member(:identity_provider_name, Shapes::ShapeRef.new(shape: IdentityProviderName, required: true, location_name: "IdentityProviderName"))
    PutIdentityProviderConfigRequest.add_member(:identity_provider_config, Shapes::ShapeRef.new(shape: IdentityProviderConfigRequest, required: true, location_name: "IdentityProviderConfig"))
    PutIdentityProviderConfigRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken"))
    PutIdentityProviderConfigRequest.struct_class = Types::PutIdentityProviderConfigRequest

    PutIdentityProviderConfigResponse.add_member(:status, Shapes::ShapeRef.new(shape: IdentityProviderStatus, required: true, location_name: "Status"))
    PutIdentityProviderConfigResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "StatusReason"))
    PutIdentityProviderConfigResponse.struct_class = Types::PutIdentityProviderConfigResponse

    RedirectRouting.add_member(:target_url, Shapes::ShapeRef.new(shape: RedirectTargetUrl, required: true, location_name: "TargetUrl"))
    RedirectRouting.add_member(:status_code, Shapes::ShapeRef.new(shape: RedirectStatusCode, required: true, location_name: "StatusCode"))
    RedirectRouting.struct_class = Types::RedirectRouting

    RegionLimit.add_member(:region, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Region"))
    RegionLimit.add_member(:current, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "Current"))
    RegionLimit.add_member(:target_limit, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "TargetLimit"))
    RegionLimit.struct_class = Types::RegionLimit

    RegionLimitList.member = Shapes::ShapeRef.new(shape: RegionLimit)

    RepositoryList.member = Shapes::ShapeRef.new(shape: RepositorySummary)

    RepositorySummary.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location_name: "Provider"))
    RepositorySummary.add_member(:owner, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Owner"))
    RepositorySummary.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "Name"))
    RepositorySummary.add_member(:default_branch, Shapes::ShapeRef.new(shape: String, required: true, location_name: "DefaultBranch"))
    RepositorySummary.add_member(:repository_path, Shapes::ShapeRef.new(shape: String, required: true, location_name: "RepositoryPath"))
    RepositorySummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    RepositorySummary.add_member(:clone_url, Shapes::ShapeRef.new(shape: String, location_name: "CloneUrl"))
    RepositorySummary.struct_class = Types::RepositorySummary

    RequestParamsMap.key = Shapes::ShapeRef.new(shape: String)
    RequestParamsMap.value = Shapes::ShapeRef.new(shape: String)

    ResetCacheInput.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    ResetCacheInput.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    ResetCacheInput.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location_name: "DeploymentId"))
    ResetCacheInput.add_member(:cache_tags, Shapes::ShapeRef.new(shape: CacheTagList, required: true, location_name: "CacheTags"))
    ResetCacheInput.struct_class = Types::ResetCacheInput

    ResetCacheOutput.struct_class = Types::ResetCacheOutput

    ResourceConfiguration.add_member(:s3, Shapes::ShapeRef.new(shape: S3Configuration, location_name: "S3"))
    ResourceConfiguration.add_member(:dsql, Shapes::ShapeRef.new(shape: DsqlConfiguration, location_name: "Dsql"))
    ResourceConfiguration.add_member(:bedrock, Shapes::ShapeRef.new(shape: BedrockConfiguration, location_name: "Bedrock"))
    ResourceConfiguration.add_member(:custom, Shapes::ShapeRef.new(shape: CustomConfiguration, location_name: "Custom"))
    ResourceConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ResourceConfiguration.add_member_subclass(:s3, Types::ResourceConfiguration::S3)
    ResourceConfiguration.add_member_subclass(:dsql, Types::ResourceConfiguration::Dsql)
    ResourceConfiguration.add_member_subclass(:bedrock, Types::ResourceConfiguration::Bedrock)
    ResourceConfiguration.add_member_subclass(:custom, Types::ResourceConfiguration::Custom)
    ResourceConfiguration.add_member_subclass(:unknown, Types::ResourceConfiguration::Unknown)
    ResourceConfiguration.struct_class = Types::ResourceConfiguration

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    RestoreBranchRequest.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location_name: "BranchArn"))
    RestoreBranchRequest.add_member(:restore_to_time, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "RestoreToTime"))
    RestoreBranchRequest.struct_class = Types::RestoreBranchRequest

    RestoreBranchResponse.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location_name: "BranchArn"))
    RestoreBranchResponse.struct_class = Types::RestoreBranchResponse

    RestoreSourceBranch.add_member(:branch_name, Shapes::ShapeRef.new(shape: BranchName, required: true, location_name: "BranchName"))
    RestoreSourceBranch.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location_name: "BranchArn"))
    RestoreSourceBranch.add_member(:restore_to_time, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "RestoreToTime"))
    RestoreSourceBranch.struct_class = Types::RestoreSourceBranch

    ResumeBackendRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    ResumeBackendRequest.struct_class = Types::ResumeBackendRequest

    ResumeBackendResponse.add_member(:status, Shapes::ShapeRef.new(shape: BackendStatus, required: true, location_name: "Status"))
    ResumeBackendResponse.struct_class = Types::ResumeBackendResponse

    RevokeApiKeyRequest.add_member(:branch_arn, Shapes::ShapeRef.new(shape: BranchArn, required: true, location_name: "BranchArn"))
    RevokeApiKeyRequest.add_member(:api_key_id, Shapes::ShapeRef.new(shape: ApiKeyId, required: true, location: "uri", location_name: "ApiKeyId"))
    RevokeApiKeyRequest.struct_class = Types::RevokeApiKeyRequest

    RevokeApiKeyResponse.add_member(:api_key_id, Shapes::ShapeRef.new(shape: ApiKeyId, required: true, location_name: "ApiKeyId"))
    RevokeApiKeyResponse.add_member(:status, Shapes::ShapeRef.new(shape: ApiKeyStatus, required: true, location_name: "Status"))
    RevokeApiKeyResponse.struct_class = Types::RevokeApiKeyResponse

    RoleNotAssumableException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    RoleNotAssumableException.struct_class = Types::RoleNotAssumableException

    RolloutStage.add_member(:weight, Shapes::ShapeRef.new(shape: RolloutStageWeightInteger, required: true, location_name: "Weight"))
    RolloutStage.add_member(:effective_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "EffectiveAt"))
    RolloutStage.struct_class = Types::RolloutStage

    RolloutStageList.member = Shapes::ShapeRef.new(shape: RolloutStage)

    RotateIdentityProviderSecretRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    RotateIdentityProviderSecretRequest.add_member(:client_secret, Shapes::ShapeRef.new(shape: OidcClientSecret, required: true, location_name: "ClientSecret"))
    RotateIdentityProviderSecretRequest.struct_class = Types::RotateIdentityProviderSecretRequest

    RotateIdentityProviderSecretResponse.struct_class = Types::RotateIdentityProviderSecretResponse

    Routing.add_member(:alias, Shapes::ShapeRef.new(shape: AliasRouting, location_name: "alias"))
    Routing.add_member(:redirect, Shapes::ShapeRef.new(shape: RedirectRouting, location_name: "redirect"))
    Routing.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Routing.add_member_subclass(:alias, Types::Routing::Alias)
    Routing.add_member_subclass(:redirect, Types::Routing::Redirect)
    Routing.add_member_subclass(:unknown, Types::Routing::Unknown)
    Routing.struct_class = Types::Routing

    RoutingConfig.member = Shapes::ShapeRef.new(shape: RoutingConfigEntry)

    RoutingConfigEntry.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location_name: "DeploymentId"))
    RoutingConfigEntry.add_member(:weight, Shapes::ShapeRef.new(shape: RoutingConfigEntryWeightInteger, required: true, location_name: "Weight"))
    RoutingConfigEntry.struct_class = Types::RoutingConfigEntry

    S3Configuration.add_member(:bucket_arn, Shapes::ShapeRef.new(shape: S3ConfigurationBucketArnString, required: true, location_name: "BucketArn"))
    S3Configuration.struct_class = Types::S3Configuration

    S3DeliveryConfig.add_member(:status, Shapes::ShapeRef.new(shape: S3DeliveryStatus, required: true, location_name: "Status"))
    S3DeliveryConfig.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    S3DeliveryConfig.add_member(:bucket_arn, Shapes::ShapeRef.new(shape: S3DeliveryConfigBucketArnString, location_name: "BucketArn"))
    S3DeliveryConfig.struct_class = Types::S3DeliveryConfig

    S3DeliveryConfigRequest.add_member(:status, Shapes::ShapeRef.new(shape: S3DeliveryStatus, required: true, location_name: "Status"))
    S3DeliveryConfigRequest.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    S3DeliveryConfigRequest.add_member(:bucket_arn, Shapes::ShapeRef.new(shape: S3DeliveryConfigRequestBucketArnString, location_name: "BucketArn"))
    S3DeliveryConfigRequest.struct_class = Types::S3DeliveryConfigRequest

    SecurityGroupIdList.member = Shapes::ShapeRef.new(shape: SecurityGroupId)

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SkewProtectionConfig.add_member(:status, Shapes::ShapeRef.new(shape: SkewProtectionStatus, location_name: "Status"))
    SkewProtectionConfig.add_member(:cookie_max_age_seconds, Shapes::ShapeRef.new(shape: CookieMaxAgeSeconds, location_name: "CookieMaxAgeSeconds"))
    SkewProtectionConfig.struct_class = Types::SkewProtectionConfig

    SourceUploadSummary.add_member(:source_upload_id, Shapes::ShapeRef.new(shape: SourceUploadId, required: true, location_name: "SourceUploadId"))
    SourceUploadSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    SourceUploadSummary.add_member(:upload_expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UploadExpiresAt"))
    SourceUploadSummary.add_member(:size_in_bytes, Shapes::ShapeRef.new(shape: SizeInBytes, required: true, location_name: "SizeInBytes"))
    SourceUploadSummary.struct_class = Types::SourceUploadSummary

    SourceUploadSummaryList.member = Shapes::ShapeRef.new(shape: SourceUploadSummary)

    StartAuthorizationFlowRequest.add_member(:provider, Shapes::ShapeRef.new(shape: GitProvider, required: true, location_name: "Provider"))
    StartAuthorizationFlowRequest.add_member(:redirect_url, Shapes::ShapeRef.new(shape: String, required: true, location_name: "RedirectUrl"))
    StartAuthorizationFlowRequest.struct_class = Types::StartAuthorizationFlowRequest

    StartAuthorizationFlowResponse.add_member(:git_provider_authorization_url, Shapes::ShapeRef.new(shape: String, required: true, location_name: "GitProviderAuthorizationUrl"))
    StartAuthorizationFlowResponse.struct_class = Types::StartAuthorizationFlowResponse

    StartCacheRevalidationInput.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "AppName"))
    StartCacheRevalidationInput.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "EnvironmentName"))
    StartCacheRevalidationInput.add_member(:deployment_id, Shapes::ShapeRef.new(shape: DeploymentId, required: true, location_name: "DeploymentId"))
    StartCacheRevalidationInput.add_member(:cache_tags, Shapes::ShapeRef.new(shape: CacheTagList, required: true, location_name: "CacheTags"))
    StartCacheRevalidationInput.add_member(:expiration_period_seconds, Shapes::ShapeRef.new(shape: ExpirationPeriodSeconds, location_name: "ExpirationPeriodSeconds"))
    StartCacheRevalidationInput.struct_class = Types::StartCacheRevalidationInput

    StartCacheRevalidationOutput.struct_class = Types::StartCacheRevalidationOutput

    SubnetIdList.member = Shapes::ShapeRef.new(shape: SubnetId)

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagMap.key = Shapes::ShapeRef.new(shape: TagMapKeyString)
    TagMap.value = Shapes::ShapeRef.new(shape: TagMapValueString)

    TagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    TagResourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "Tags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagResourceResponse.struct_class = Types::TagResourceResponse

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ThrottlingException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TokenValidationList.member = Shapes::ShapeRef.new(shape: String)

    Unit.struct_class = Types::Unit

    UntagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    UntagResourceRequest.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location: "querystring", location_name: "tagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UntagResourceResponse.struct_class = Types::UntagResourceResponse

    UpdateAccessControlRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    UpdateAccessControlRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    UpdateAccessControlRequest.add_member(:scope, Shapes::ShapeRef.new(shape: AccessControlScope, location_name: "Scope"))
    UpdateAccessControlRequest.add_member(:rule, Shapes::ShapeRef.new(shape: AccessControlRule, location_name: "Rule"))
    UpdateAccessControlRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken"))
    UpdateAccessControlRequest.struct_class = Types::UpdateAccessControlRequest

    UpdateAccessControlResponse.add_member(:status, Shapes::ShapeRef.new(shape: AccessControlStatus, required: true, location_name: "Status"))
    UpdateAccessControlResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "StatusReason"))
    UpdateAccessControlResponse.struct_class = Types::UpdateAccessControlResponse

    UpdateAliasRoutingRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    UpdateAliasRoutingRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    UpdateAliasRoutingRequest.add_member(:alias_name, Shapes::ShapeRef.new(shape: AliasName, required: true, location: "uri", location_name: "AliasName"))
    UpdateAliasRoutingRequest.add_member(:routing_config, Shapes::ShapeRef.new(shape: RoutingConfig, required: true, location_name: "RoutingConfig"))
    UpdateAliasRoutingRequest.add_member(:gradual_rollout_config, Shapes::ShapeRef.new(shape: GradualRolloutConfig, location_name: "GradualRolloutConfig"))
    UpdateAliasRoutingRequest.struct_class = Types::UpdateAliasRoutingRequest

    UpdateAliasRoutingResponse.add_member(:gradual_rollout_state, Shapes::ShapeRef.new(shape: GradualRolloutState, location_name: "GradualRolloutState"))
    UpdateAliasRoutingResponse.struct_class = Types::UpdateAliasRoutingResponse

    UpdateAppRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    UpdateAppRequest.add_member(:source_config, Shapes::ShapeRef.new(shape: AppUpdateSourceConfigRequest, location_name: "SourceConfig"))
    UpdateAppRequest.add_member(:web, Shapes::ShapeRef.new(shape: AppUpdateWebConfigRequest, location_name: "Web"))
    UpdateAppRequest.add_member(:backend, Shapes::ShapeRef.new(shape: AppBackendRequest, location_name: "Backend"))
    UpdateAppRequest.struct_class = Types::UpdateAppRequest

    UpdateAppResponse.struct_class = Types::UpdateAppResponse

    UpdateDomainAssociationRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    UpdateDomainAssociationRequest.add_member(:domain_name, Shapes::ShapeRef.new(shape: CustomDomainName, required: true, location: "uri", location_name: "DomainName"))
    UpdateDomainAssociationRequest.add_member(:routing, Shapes::ShapeRef.new(shape: Routing, location_name: "Routing"))
    UpdateDomainAssociationRequest.struct_class = Types::UpdateDomainAssociationRequest

    UpdateDomainAssociationResponse.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainAssociationStatus, required: true, location_name: "DomainStatus"))
    UpdateDomainAssociationResponse.struct_class = Types::UpdateDomainAssociationResponse

    UpdateEnvironmentRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: AppName, required: true, location: "uri", location_name: "AppName"))
    UpdateEnvironmentRequest.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location: "uri", location_name: "EnvironmentName"))
    UpdateEnvironmentRequest.add_member(:environment_role_arn, Shapes::ShapeRef.new(shape: EnvironmentRoleArn, location_name: "EnvironmentRoleArn"))
    UpdateEnvironmentRequest.add_member(:environment_role_permission_mode, Shapes::ShapeRef.new(shape: EnvironmentRolePermissionMode, location_name: "EnvironmentRolePermissionMode"))
    UpdateEnvironmentRequest.add_member(:source_config, Shapes::ShapeRef.new(shape: EnvironmentUpdateSourceConfigRequest, location_name: "SourceConfig"))
    UpdateEnvironmentRequest.add_member(:waf_log_configs, Shapes::ShapeRef.new(shape: WafLogConfigRequestList, location_name: "WafLogConfigs"))
    UpdateEnvironmentRequest.add_member(:gradual_rollout_config, Shapes::ShapeRef.new(shape: GradualRolloutConfig, location_name: "GradualRolloutConfig"))
    UpdateEnvironmentRequest.add_member(:web, Shapes::ShapeRef.new(shape: EnvironmentUpdateWebConfigRequest, location_name: "Web"))
    UpdateEnvironmentRequest.add_member(:backend, Shapes::ShapeRef.new(shape: EnvironmentUpdateBackendRequest, location_name: "Backend"))
    UpdateEnvironmentRequest.add_member(:network_config, Shapes::ShapeRef.new(shape: EnvironmentUpdateNetworkConfigRequest, location_name: "NetworkConfig"))
    UpdateEnvironmentRequest.struct_class = Types::UpdateEnvironmentRequest

    UpdateEnvironmentResponse.struct_class = Types::UpdateEnvironmentResponse

    UpdateIntegrationConfigurationRequest.add_member(:integration_name, Shapes::ShapeRef.new(shape: IntegrationName, required: true, location: "uri", location_name: "IntegrationName"))
    UpdateIntegrationConfigurationRequest.add_member(:integration_type_id, Shapes::ShapeRef.new(shape: IntegrationTypeId, location_name: "IntegrationTypeId"))
    UpdateIntegrationConfigurationRequest.add_member(:resource_configuration, Shapes::ShapeRef.new(shape: ResourceConfiguration, location_name: "ResourceConfiguration"))
    UpdateIntegrationConfigurationRequest.add_member(:environment_variables, Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableInputList, location_name: "EnvironmentVariables"))
    UpdateIntegrationConfigurationRequest.add_member(:remove_environment_variable_keys, Shapes::ShapeRef.new(shape: IntegrationEnvironmentVariableKeyList, location_name: "RemoveEnvironmentVariableKeys"))
    UpdateIntegrationConfigurationRequest.struct_class = Types::UpdateIntegrationConfigurationRequest

    UpdateIntegrationConfigurationResponse.struct_class = Types::UpdateIntegrationConfigurationResponse

    UpdateNetworkConnectorRequest.add_member(:network_connector_name, Shapes::ShapeRef.new(shape: NetworkConnectorName, required: true, location: "uri", location_name: "NetworkConnectorName"))
    UpdateNetworkConnectorRequest.add_member(:subnet_ids, Shapes::ShapeRef.new(shape: SubnetIdList, location_name: "SubnetIds"))
    UpdateNetworkConnectorRequest.add_member(:security_group_ids, Shapes::ShapeRef.new(shape: SecurityGroupIdList, location_name: "SecurityGroupIds"))
    UpdateNetworkConnectorRequest.add_member(:network_connector_role_arn, Shapes::ShapeRef.new(shape: NetworkConnectorRoleArn, location_name: "NetworkConnectorRoleArn"))
    UpdateNetworkConnectorRequest.struct_class = Types::UpdateNetworkConnectorRequest

    UpdateNetworkConnectorResponse.add_member(:status, Shapes::ShapeRef.new(shape: NetworkConnectorStatus, required: true, location_name: "Status"))
    UpdateNetworkConnectorResponse.struct_class = Types::UpdateNetworkConnectorResponse

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.struct_class = Types::ValidationException

    ViolationResource.add_member(:arn, Shapes::ShapeRef.new(shape: ViolationResourceArn, required: true, location_name: "Arn"))
    ViolationResource.struct_class = Types::ViolationResource

    ViolationResourceList.member = Shapes::ShapeRef.new(shape: ViolationResource)

    WafCloudWatchLogsDeliveryConfig.add_member(:status, Shapes::ShapeRef.new(shape: WafCloudWatchLogsDeliveryStatus, required: true, location_name: "Status"))
    WafCloudWatchLogsDeliveryConfig.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    WafCloudWatchLogsDeliveryConfig.add_member(:scope, Shapes::ShapeRef.new(shape: WafLogScope, location_name: "Scope"))
    WafCloudWatchLogsDeliveryConfig.add_member(:log_group_arn, Shapes::ShapeRef.new(shape: WafCloudWatchLogsDeliveryConfigLogGroupArnString, location_name: "LogGroupArn"))
    WafCloudWatchLogsDeliveryConfig.struct_class = Types::WafCloudWatchLogsDeliveryConfig

    WafCloudWatchLogsDeliveryConfigRequest.add_member(:status, Shapes::ShapeRef.new(shape: WafCloudWatchLogsDeliveryStatus, required: true, location_name: "Status"))
    WafCloudWatchLogsDeliveryConfigRequest.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    WafCloudWatchLogsDeliveryConfigRequest.add_member(:scope, Shapes::ShapeRef.new(shape: WafLogScope, location_name: "Scope"))
    WafCloudWatchLogsDeliveryConfigRequest.struct_class = Types::WafCloudWatchLogsDeliveryConfigRequest

    WafConfig.add_member(:web_acl_arn, Shapes::ShapeRef.new(shape: WebAclArn, location_name: "WebAclArn"))
    WafConfig.add_member(:waf_status, Shapes::ShapeRef.new(shape: WafStatus, location_name: "WafStatus"))
    WafConfig.add_member(:status_reason, Shapes::ShapeRef.new(shape: WafConfigStatusReasonString, location_name: "StatusReason"))
    WafConfig.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: WafStatusReasonCode, location_name: "StatusReasonCode"))
    WafConfig.struct_class = Types::WafConfig

    WafConfigList.member = Shapes::ShapeRef.new(shape: WafConfig)

    WafLogConfig.add_member(:cloud_watch_logs_config, Shapes::ShapeRef.new(shape: WafCloudWatchLogsDeliveryConfig, location_name: "CloudWatchLogsConfig"))
    WafLogConfig.add_member(:s3_config, Shapes::ShapeRef.new(shape: WafS3DeliveryConfig, location_name: "S3Config"))
    WafLogConfig.struct_class = Types::WafLogConfig

    WafLogConfigList.member = Shapes::ShapeRef.new(shape: WafLogConfig)

    WafLogConfigRequest.add_member(:cloud_watch_logs_config, Shapes::ShapeRef.new(shape: WafCloudWatchLogsDeliveryConfigRequest, location_name: "CloudWatchLogsConfig"))
    WafLogConfigRequest.add_member(:s3_config, Shapes::ShapeRef.new(shape: WafS3DeliveryConfigRequest, location_name: "S3Config"))
    WafLogConfigRequest.struct_class = Types::WafLogConfigRequest

    WafLogConfigRequestList.member = Shapes::ShapeRef.new(shape: WafLogConfigRequest)

    WafS3DeliveryConfig.add_member(:status, Shapes::ShapeRef.new(shape: WafS3DeliveryStatus, required: true, location_name: "Status"))
    WafS3DeliveryConfig.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    WafS3DeliveryConfig.add_member(:scope, Shapes::ShapeRef.new(shape: WafLogScope, location_name: "Scope"))
    WafS3DeliveryConfig.add_member(:bucket_arn, Shapes::ShapeRef.new(shape: WafS3DeliveryConfigBucketArnString, location_name: "BucketArn"))
    WafS3DeliveryConfig.struct_class = Types::WafS3DeliveryConfig

    WafS3DeliveryConfigRequest.add_member(:status, Shapes::ShapeRef.new(shape: WafS3DeliveryStatus, required: true, location_name: "Status"))
    WafS3DeliveryConfigRequest.add_member(:sampling_rate, Shapes::ShapeRef.new(shape: SamplingPercentage, location_name: "SamplingRate"))
    WafS3DeliveryConfigRequest.add_member(:scope, Shapes::ShapeRef.new(shape: WafLogScope, location_name: "Scope"))
    WafS3DeliveryConfigRequest.add_member(:bucket_arn, Shapes::ShapeRef.new(shape: WafS3DeliveryConfigRequestBucketArnString, location_name: "BucketArn"))
    WafS3DeliveryConfigRequest.struct_class = Types::WafS3DeliveryConfigRequest

    ZipUpload.add_member(:digest, Shapes::ShapeRef.new(shape: Digest, required: true, location_name: "Digest"))
    ZipUpload.add_member(:upload_url, Shapes::ShapeRef.new(shape: PresignedUrl, required: true, location_name: "UploadUrl"))
    ZipUpload.add_member(:url_expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UrlExpiresAt"))
    ZipUpload.struct_class = Types::ZipUpload

    ZipUploadRequest.add_member(:digest, Shapes::ShapeRef.new(shape: Digest, required: true, location_name: "Digest"))
    ZipUploadRequest.struct_class = Types::ZipUploadRequest


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2025-09-18"

      api.metadata = {
        "apiVersion" => "2025-09-18",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "amplifygen3",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS Amplify Gen 3",
        "serviceId" => "AmplifyGen3",
        "signatureVersion" => "v4",
        "signingName" => "amplifygen3",
        "uid" => "amplifygen3-2025-09-18",
      }

      api.add_operation(:accept_fork_pull_request_deployment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AcceptForkPullRequestDeployment"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{AppName}/fork-pr-authorizations"
        o.input = Shapes::ShapeRef.new(shape: AcceptForkPullRequestDeploymentRequest)
        o.output = Shapes::ShapeRef.new(shape: AcceptForkPullRequestDeploymentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:cancel_gradual_rollout, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelGradualRollout"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}/rollout/cancel"
        o.input = Shapes::ShapeRef.new(shape: CancelGradualRolloutRequest)
        o.output = Shapes::ShapeRef.new(shape: CancelGradualRolloutResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateApp"
        o.http_method = "POST"
        o.http_request_uri = "/apps"
        o.input = Shapes::ShapeRef.new(shape: CreateAppRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_deployment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDeployment"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/deployments"
        o.input = Shapes::ShapeRef.new(shape: CreateDeploymentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateDeploymentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: RoleNotAssumableException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_domain_association, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDomainAssociation"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{AppName}/domains"
        o.input = Shapes::ShapeRef.new(shape: CreateDomainAssociationRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateDomainAssociationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateEnvironment"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{AppName}/environments"
        o.input = Shapes::ShapeRef.new(shape: CreateEnvironmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateEnvironmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_integration_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateIntegrationConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/integration-configurations"
        o.input = Shapes::ShapeRef.new(shape: CreateIntegrationConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateIntegrationConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_integration_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateIntegrationConnection"
        o.http_method = "POST"
        o.http_request_uri = "/integration-connections"
        o.input = Shapes::ShapeRef.new(shape: CreateIntegrationConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateIntegrationConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_network_connector, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateNetworkConnector"
        o.http_method = "POST"
        o.http_request_uri = "/network-connectors"
        o.input = Shapes::ShapeRef.new(shape: CreateNetworkConnectorRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateNetworkConnectorResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_source_upload, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSourceUpload"
        o.http_method = "POST"
        o.http_request_uri = "/source-uploads"
        o.input = Shapes::ShapeRef.new(shape: CreateSourceUploadRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateSourceUploadResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_alias, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAlias"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}"
        o.input = Shapes::ShapeRef.new(shape: DeleteAliasRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteAliasResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteApp"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}"
        o.input = Shapes::ShapeRef.new(shape: DeleteAppRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_backend_from_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteBackendFromApp"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/backend"
        o.input = Shapes::ShapeRef.new(shape: DeleteBackendFromAppRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteBackendFromAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_branch, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteBranch"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/branches/{BranchName}"
        o.input = Shapes::ShapeRef.new(shape: DeleteBranchRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteBranchResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_deployment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDeployment"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/deployments/{DeploymentId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteDeploymentRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteDeploymentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_domain_association, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDomainAssociation"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/domains/{DomainName}"
        o.input = Shapes::ShapeRef.new(shape: DeleteDomainAssociationRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteDomainAssociationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteEnvironment"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}"
        o.input = Shapes::ShapeRef.new(shape: DeleteEnvironmentRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteEnvironmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_environment_variables, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteEnvironmentVariables"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/environment-variables"
        o.input = Shapes::ShapeRef.new(shape: DeleteEnvironmentVariablesRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteEnvironmentVariablesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_git_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteGitConnection"
        o.http_method = "DELETE"
        o.http_request_uri = "/git-connections/connections"
        o.input = Shapes::ShapeRef.new(shape: DeleteGitConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_identity_provider_config, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteIdentityProviderConfig"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/identity-provider-config"
        o.input = Shapes::ShapeRef.new(shape: DeleteIdentityProviderConfigRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteIdentityProviderConfigResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_integration_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteIntegrationConfiguration"
        o.http_method = "DELETE"
        o.http_request_uri = "/integration-configurations/{IntegrationName}"
        o.input = Shapes::ShapeRef.new(shape: DeleteIntegrationConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteIntegrationConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_integration_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteIntegrationConnection"
        o.http_method = "DELETE"
        o.http_request_uri = "/integration-connections/{ConnectionId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteIntegrationConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteIntegrationConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_network_connector, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteNetworkConnector"
        o.http_method = "DELETE"
        o.http_request_uri = "/network-connectors/{NetworkConnectorName}"
        o.input = Shapes::ShapeRef.new(shape: DeleteNetworkConnectorRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteNetworkConnectorResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_source_upload, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteSourceUpload"
        o.http_method = "DELETE"
        o.http_request_uri = "/source-uploads/{SourceUploadId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteSourceUploadRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disable_access_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisableAccessControl"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/access-control"
        o.input = Shapes::ShapeRef.new(shape: DisableAccessControlRequest)
        o.output = Shapes::ShapeRef.new(shape: DisableAccessControlResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:enable_access_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "EnableAccessControl"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/access-control"
        o.input = Shapes::ShapeRef.new(shape: EnableAccessControlRequest)
        o.output = Shapes::ShapeRef.new(shape: EnableAccessControlResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_access_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAccessControl"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/access-control"
        o.input = Shapes::ShapeRef.new(shape: GetAccessControlRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAccessControlResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_alias, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAlias"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}"
        o.input = Shapes::ShapeRef.new(shape: GetAliasRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAliasResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_api_key, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetApiKey"
        o.http_method = "GET"
        o.http_request_uri = "/branches/api-keys/{ApiKeyId}"
        o.input = Shapes::ShapeRef.new(shape: GetApiKeyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetApiKeyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetApp"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}"
        o.input = Shapes::ShapeRef.new(shape: GetAppRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_branch, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetBranch"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/branches/{BranchName}"
        o.input = Shapes::ShapeRef.new(shape: GetBranchRequest)
        o.output = Shapes::ShapeRef.new(shape: GetBranchResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_deployment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDeployment"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/deployments/{DeploymentId}"
        o.input = Shapes::ShapeRef.new(shape: GetDeploymentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDeploymentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_domain_association, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDomainAssociation"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/domains/{DomainName}"
        o.input = Shapes::ShapeRef.new(shape: GetDomainAssociationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDomainAssociationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_domain_connect_url, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDomainConnectUrl"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/domains/{DomainName}/domain-connect"
        o.input = Shapes::ShapeRef.new(shape: GetDomainConnectUrlRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDomainConnectUrlResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEnvironment"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}"
        o.input = Shapes::ShapeRef.new(shape: GetEnvironmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetEnvironmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_environments_for_network_connector, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEnvironmentsForNetworkConnector"
        o.http_method = "GET"
        o.http_request_uri = "/network-connectors/{NetworkConnectorName}/environments"
        o.input = Shapes::ShapeRef.new(shape: GetEnvironmentsForNetworkConnectorRequest)
        o.output = Shapes::ShapeRef.new(shape: GetEnvironmentsForNetworkConnectorResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_file, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetFile"
        o.http_method = "GET"
        o.http_request_uri = "/git-connections/file"
        o.input = Shapes::ShapeRef.new(shape: GetFileRequest)
        o.output = Shapes::ShapeRef.new(shape: GetFileResponse)
        o.errors << Shapes::ShapeRef.new(shape: GitConnectionDisconnectedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_folder, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetFolder"
        o.http_method = "GET"
        o.http_request_uri = "/git-connections/folder"
        o.input = Shapes::ShapeRef.new(shape: GetFolderRequest)
        o.output = Shapes::ShapeRef.new(shape: GetFolderResponse)
        o.errors << Shapes::ShapeRef.new(shape: GitConnectionDisconnectedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_identity_provider_config, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetIdentityProviderConfig"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/identity-provider-config"
        o.input = Shapes::ShapeRef.new(shape: GetIdentityProviderConfigRequest)
        o.output = Shapes::ShapeRef.new(shape: GetIdentityProviderConfigResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_integration_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetIntegrationConfiguration"
        o.http_method = "GET"
        o.http_request_uri = "/integration-configurations/{IntegrationName}"
        o.input = Shapes::ShapeRef.new(shape: GetIntegrationConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetIntegrationConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_integration_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetIntegrationConnection"
        o.http_method = "GET"
        o.http_request_uri = "/integration-connections/{ConnectionId}"
        o.input = Shapes::ShapeRef.new(shape: GetIntegrationConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: GetIntegrationConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_network_connector, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNetworkConnector"
        o.http_method = "GET"
        o.http_request_uri = "/network-connectors/{NetworkConnectorName}"
        o.input = Shapes::ShapeRef.new(shape: GetNetworkConnectorRequest)
        o.output = Shapes::ShapeRef.new(shape: GetNetworkConnectorResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_restore_window, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetRestoreWindow"
        o.http_method = "GET"
        o.http_request_uri = "/branches/restore-window"
        o.input = Shapes::ShapeRef.new(shape: GetRestoreWindowRequest)
        o.output = Shapes::ShapeRef.new(shape: GetRestoreWindowResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_source_upload, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSourceUpload"
        o.http_method = "GET"
        o.http_request_uri = "/source-uploads/{SourceUploadId}"
        o.input = Shapes::ShapeRef.new(shape: GetSourceUploadRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSourceUploadResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:list_access_controls, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAccessControls"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/access-controls"
        o.input = Shapes::ShapeRef.new(shape: ListAccessControlsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAccessControlsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_aliases, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAliases"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/aliases"
        o.input = Shapes::ShapeRef.new(shape: ListAliasesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAliasesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_api_keys, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListApiKeys"
        o.http_method = "GET"
        o.http_request_uri = "/branches/api-keys"
        o.input = Shapes::ShapeRef.new(shape: ListApiKeysRequest)
        o.output = Shapes::ShapeRef.new(shape: ListApiKeysResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_apps, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListApps"
        o.http_method = "GET"
        o.http_request_uri = "/apps"
        o.input = Shapes::ShapeRef.new(shape: ListAppsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAppsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_branches, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListBranches"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/branches"
        o.input = Shapes::ShapeRef.new(shape: ListBranchesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListBranchesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_deployments_for_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDeploymentsForApp"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/deployments"
        o.input = Shapes::ShapeRef.new(shape: ListDeploymentsForAppRequest)
        o.output = Shapes::ShapeRef.new(shape: ListDeploymentsForAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_deployments_for_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDeploymentsForEnvironment"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/deployments"
        o.input = Shapes::ShapeRef.new(shape: ListDeploymentsForEnvironmentRequest)
        o.output = Shapes::ShapeRef.new(shape: ListDeploymentsForEnvironmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_domain_associations_for_account, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDomainAssociationsForAccount"
        o.http_method = "GET"
        o.http_request_uri = "/domains"
        o.input = Shapes::ShapeRef.new(shape: ListDomainAssociationsForAccountRequest)
        o.output = Shapes::ShapeRef.new(shape: ListDomainAssociationsForAccountResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_domain_associations_for_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDomainAssociationsForApp"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/domains"
        o.input = Shapes::ShapeRef.new(shape: ListDomainAssociationsForAppRequest)
        o.output = Shapes::ShapeRef.new(shape: ListDomainAssociationsForAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_environment_variables, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEnvironmentVariables"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/environment-variables"
        o.input = Shapes::ShapeRef.new(shape: ListEnvironmentVariablesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListEnvironmentVariablesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_environments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEnvironments"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{AppName}/environments"
        o.input = Shapes::ShapeRef.new(shape: ListEnvironmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListEnvironmentsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_git_branches, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListGitBranches"
        o.http_method = "GET"
        o.http_request_uri = "/git-connections/git-branches"
        o.input = Shapes::ShapeRef.new(shape: ListGitBranchesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListGitBranchesResponse)
        o.errors << Shapes::ShapeRef.new(shape: GitConnectionDisconnectedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_git_connections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListGitConnections"
        o.http_method = "GET"
        o.http_request_uri = "/git-connections/connections"
        o.input = Shapes::ShapeRef.new(shape: ListGitConnectionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListGitConnectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_integration_configurations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListIntegrationConfigurations"
        o.http_method = "GET"
        o.http_request_uri = "/integration-configurations"
        o.input = Shapes::ShapeRef.new(shape: ListIntegrationConfigurationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListIntegrationConfigurationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_integration_connections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListIntegrationConnections"
        o.http_method = "GET"
        o.http_request_uri = "/integration-connections"
        o.input = Shapes::ShapeRef.new(shape: ListIntegrationConnectionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListIntegrationConnectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_integration_types, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListIntegrationTypes"
        o.http_method = "GET"
        o.http_request_uri = "/integration-types"
        o.input = Shapes::ShapeRef.new(shape: ListIntegrationTypesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListIntegrationTypesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_network_connectors, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListNetworkConnectors"
        o.http_method = "GET"
        o.http_request_uri = "/network-connectors"
        o.input = Shapes::ShapeRef.new(shape: ListNetworkConnectorsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListNetworkConnectorsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_plan_violations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPlanViolations"
        o.http_method = "GET"
        o.http_request_uri = "/violations"
        o.input = Shapes::ShapeRef.new(shape: ListPlanViolationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListPlanViolationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_repositories, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListRepositories"
        o.http_method = "GET"
        o.http_request_uri = "/git-connections/repositories"
        o.input = Shapes::ShapeRef.new(shape: ListRepositoriesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListRepositoriesResponse)
        o.errors << Shapes::ShapeRef.new(shape: GitConnectionDisconnectedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_source_uploads, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSourceUploads"
        o.http_method = "GET"
        o.http_request_uri = "/source-uploads"
        o.input = Shapes::ShapeRef.new(shape: ListSourceUploadsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListSourceUploadsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_tags_for_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTagsForResource"
        o.http_method = "GET"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_environment_variables, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutEnvironmentVariables"
        o.http_method = "PUT"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/environment-variables"
        o.input = Shapes::ShapeRef.new(shape: PutEnvironmentVariablesRequest)
        o.output = Shapes::ShapeRef.new(shape: PutEnvironmentVariablesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_identity_provider_config, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutIdentityProviderConfig"
        o.http_method = "PUT"
        o.http_request_uri = "/apps/{AppName}/identity-provider-config"
        o.input = Shapes::ShapeRef.new(shape: PutIdentityProviderConfigRequest)
        o.output = Shapes::ShapeRef.new(shape: PutIdentityProviderConfigResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:reset_cache, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ResetCache"
        o.http_method = "POST"
        o.http_request_uri = "/runtime/reset-cache"
        o.input = Shapes::ShapeRef.new(shape: ResetCacheInput)
        o.output = Shapes::ShapeRef.new(shape: ResetCacheOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:restore_branch, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RestoreBranch"
        o.http_method = "POST"
        o.http_request_uri = "/branches/restore"
        o.input = Shapes::ShapeRef.new(shape: RestoreBranchRequest)
        o.output = Shapes::ShapeRef.new(shape: RestoreBranchResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:resume_backend, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ResumeBackend"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{AppName}/backend/resume"
        o.input = Shapes::ShapeRef.new(shape: ResumeBackendRequest)
        o.output = Shapes::ShapeRef.new(shape: ResumeBackendResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:revoke_api_key, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RevokeApiKey"
        o.http_method = "POST"
        o.http_request_uri = "/branches/api-keys/{ApiKeyId}/revoke"
        o.input = Shapes::ShapeRef.new(shape: RevokeApiKeyRequest)
        o.output = Shapes::ShapeRef.new(shape: RevokeApiKeyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:rotate_identity_provider_secret, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RotateIdentityProviderSecret"
        o.http_method = "PATCH"
        o.http_request_uri = "/apps/{AppName}/identity-provider-config/secret"
        o.input = Shapes::ShapeRef.new(shape: RotateIdentityProviderSecretRequest)
        o.output = Shapes::ShapeRef.new(shape: RotateIdentityProviderSecretResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_authorization_flow, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartAuthorizationFlow"
        o.http_method = "POST"
        o.http_request_uri = "/git-connections/authorization/start"
        o.input = Shapes::ShapeRef.new(shape: StartAuthorizationFlowRequest)
        o.output = Shapes::ShapeRef.new(shape: StartAuthorizationFlowResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_cache_revalidation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartCacheRevalidation"
        o.http_method = "POST"
        o.http_request_uri = "/runtime/start-cache-revalidation"
        o.input = Shapes::ShapeRef.new(shape: StartCacheRevalidationInput)
        o.output = Shapes::ShapeRef.new(shape: StartCacheRevalidationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: TagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "DELETE"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_access_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAccessControl"
        o.http_method = "PATCH"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/access-control"
        o.input = Shapes::ShapeRef.new(shape: UpdateAccessControlRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAccessControlResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_alias_routing, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAliasRouting"
        o.http_method = "PATCH"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}"
        o.input = Shapes::ShapeRef.new(shape: UpdateAliasRoutingRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAliasRoutingResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateApp"
        o.http_method = "PATCH"
        o.http_request_uri = "/apps/{AppName}"
        o.input = Shapes::ShapeRef.new(shape: UpdateAppRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_domain_association, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateDomainAssociation"
        o.http_method = "PATCH"
        o.http_request_uri = "/apps/{AppName}/domains/{DomainName}"
        o.input = Shapes::ShapeRef.new(shape: UpdateDomainAssociationRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateDomainAssociationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateEnvironment"
        o.http_method = "PATCH"
        o.http_request_uri = "/apps/{AppName}/environments/{EnvironmentName}"
        o.input = Shapes::ShapeRef.new(shape: UpdateEnvironmentRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateEnvironmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_integration_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateIntegrationConfiguration"
        o.http_method = "PATCH"
        o.http_request_uri = "/integration-configurations/{IntegrationName}"
        o.input = Shapes::ShapeRef.new(shape: UpdateIntegrationConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateIntegrationConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_network_connector, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateNetworkConnector"
        o.http_method = "PATCH"
        o.http_request_uri = "/network-connectors/{NetworkConnectorName}"
        o.input = Shapes::ShapeRef.new(shape: UpdateNetworkConnectorRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateNetworkConnectorResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)
    end

  end
end
