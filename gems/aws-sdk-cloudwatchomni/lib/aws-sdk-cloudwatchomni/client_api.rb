# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::CloudWatchOmni
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessGrant = Shapes::StructureShape.new(name: 'AccessGrant')
    AccessGrantNameString = Shapes::StringShape.new(name: 'AccessGrantNameString')
    AccessGrantPermission = Shapes::StringShape.new(name: 'AccessGrantPermission')
    AccessGrantPrincipal = Shapes::StructureShape.new(name: 'AccessGrantPrincipal')
    AccessGrantPrincipalAttribute = Shapes::StructureShape.new(name: 'AccessGrantPrincipalAttribute')
    AccessGrantPrincipalAttributeKeyString = Shapes::StringShape.new(name: 'AccessGrantPrincipalAttributeKeyString')
    AccessGrantPrincipalAttributeList = Shapes::ListShape.new(name: 'AccessGrantPrincipalAttributeList')
    AccessGrantPrincipalAttributeValueString = Shapes::StringShape.new(name: 'AccessGrantPrincipalAttributeValueString')
    AccessGrantPrincipalType = Shapes::StringShape.new(name: 'AccessGrantPrincipalType')
    AccessGrantSummary = Shapes::StructureShape.new(name: 'AccessGrantSummary')
    AccessGrantSummaryList = Shapes::ListShape.new(name: 'AccessGrantSummaryList')
    AccessGrantSummaryNameString = Shapes::StringShape.new(name: 'AccessGrantSummaryNameString')
    AccessGrantType = Shapes::StringShape.new(name: 'AccessGrantType')
    AccessKeyId = Shapes::StringShape.new(name: 'AccessKeyId')
    AccessProfile = Shapes::StructureShape.new(name: 'AccessProfile')
    AccessProfileName = Shapes::StringShape.new(name: 'AccessProfileName')
    AccessProfileSummary = Shapes::StructureShape.new(name: 'AccessProfileSummary')
    AccessProfileSummaryList = Shapes::ListShape.new(name: 'AccessProfileSummaryList')
    AccessProfileType = Shapes::StringShape.new(name: 'AccessProfileType')
    AccountId = Shapes::StringShape.new(name: 'AccountId')
    AgentCoreEvaluationRole = Shapes::StructureShape.new(name: 'AgentCoreEvaluationRole')
    AgentCoreEvaluationRoleConfiguration = Shapes::StructureShape.new(name: 'AgentCoreEvaluationRoleConfiguration')
    AgentCoreRuntimeDefinition = Shapes::StructureShape.new(name: 'AgentCoreRuntimeDefinition')
    AgentCoreRuntimeDefinitionRuntimeArnString = Shapes::StringShape.new(name: 'AgentCoreRuntimeDefinitionRuntimeArnString')
    AgentCoreRuntimeTarget = Shapes::StructureShape.new(name: 'AgentCoreRuntimeTarget')
    AgentCoreRuntimeTargetEndpointArnString = Shapes::StringShape.new(name: 'AgentCoreRuntimeTargetEndpointArnString')
    AgentCoreRuntimeTargetVersionString = Shapes::StringShape.new(name: 'AgentCoreRuntimeTargetVersionString')
    Alert = Shapes::StructureShape.new(name: 'Alert')
    AlertCondition = Shapes::StructureShape.new(name: 'AlertCondition')
    AlertConditionThresholdFieldString = Shapes::StringShape.new(name: 'AlertConditionThresholdFieldString')
    AlertEvaluation = Shapes::StructureShape.new(name: 'AlertEvaluation')
    AlertFilterCriteria = Shapes::StructureShape.new(name: 'AlertFilterCriteria')
    AlertFilterCriteriaNamePrefixString = Shapes::StringShape.new(name: 'AlertFilterCriteriaNamePrefixString')
    AlertId = Shapes::StringShape.new(name: 'AlertId')
    AlertIdFilterList = Shapes::ListShape.new(name: 'AlertIdFilterList')
    AlertNameFilterList = Shapes::ListShape.new(name: 'AlertNameFilterList')
    AlertNameFilterListMemberString = Shapes::StringShape.new(name: 'AlertNameFilterListMemberString')
    AlertRuleQuery = Shapes::StructureShape.new(name: 'AlertRuleQuery')
    AlertRuleQueryExpressionString = Shapes::StringShape.new(name: 'AlertRuleQueryExpressionString')
    AlertSortField = Shapes::StringShape.new(name: 'AlertSortField')
    AlertSortOrder = Shapes::StringShape.new(name: 'AlertSortOrder')
    AlertState = Shapes::StringShape.new(name: 'AlertState')
    AlertStateData = Shapes::StructureShape.new(name: 'AlertStateData')
    AlertStateInfo = Shapes::StructureShape.new(name: 'AlertStateInfo')
    AlertStateList = Shapes::ListShape.new(name: 'AlertStateList')
    AlertSummary = Shapes::StructureShape.new(name: 'AlertSummary')
    AlertSummaryList = Shapes::ListShape.new(name: 'AlertSummaryList')
    Anomaly = Shapes::StructureShape.new(name: 'Anomaly')
    AnomalyDescription = Shapes::StringShape.new(name: 'AnomalyDescription')
    AnomalyDetails = Shapes::MapShape.new(name: 'AnomalyDetails')
    AnomalyId = Shapes::StringShape.new(name: 'AnomalyId')
    AnomalyIdList = Shapes::ListShape.new(name: 'AnomalyIdList')
    AnomalyList = Shapes::ListShape.new(name: 'AnomalyList')
    AnomalySignalType = Shapes::StringShape.new(name: 'AnomalySignalType')
    AnomalySignalTypeList = Shapes::ListShape.new(name: 'AnomalySignalTypeList')
    ApiKeyCredential = Shapes::StructureShape.new(name: 'ApiKeyCredential')
    ApiKeyCredentialApiKeyValueString = Shapes::StringShape.new(name: 'ApiKeyCredentialApiKeyValueString')
    Arn = Shapes::StringShape.new(name: 'Arn')
    AssumeStatus = Shapes::StringShape.new(name: 'AssumeStatus')
    AuthType = Shapes::StringShape.new(name: 'AuthType')
    AutoInvestigationEntry = Shapes::StructureShape.new(name: 'AutoInvestigationEntry')
    AutoInvestigationEntryIntegrationArnString = Shapes::StringShape.new(name: 'AutoInvestigationEntryIntegrationArnString')
    AutoInvestigationEntryList = Shapes::ListShape.new(name: 'AutoInvestigationEntryList')
    AwsCredentials = Shapes::StructureShape.new(name: 'AwsCredentials')
    BatchEvaluationProgress = Shapes::StructureShape.new(name: 'BatchEvaluationProgress')
    BatchEvaluationProgressBatchEvaluationArnString = Shapes::StringShape.new(name: 'BatchEvaluationProgressBatchEvaluationArnString')
    BatchGetOmniSloReportInput = Shapes::StructureShape.new(name: 'BatchGetOmniSloReportInput')
    BatchGetOmniSloReportOutput = Shapes::StructureShape.new(name: 'BatchGetOmniSloReportOutput')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    CaseCriterion = Shapes::UnionShape.new(name: 'CaseCriterion')
    CaseCriterionList = Shapes::ListShape.new(name: 'CaseCriterionList')
    CaseEvaluatorResult = Shapes::StructureShape.new(name: 'CaseEvaluatorResult')
    CaseEvaluatorResultList = Shapes::ListShape.new(name: 'CaseEvaluatorResultList')
    CaseExecutionStatus = Shapes::StringShape.new(name: 'CaseExecutionStatus')
    CaseId = Shapes::StringShape.new(name: 'CaseId')
    CaseStatus = Shapes::StringShape.new(name: 'CaseStatus')
    CaseStatusReason = Shapes::StringShape.new(name: 'CaseStatusReason')
    CaseText = Shapes::StringShape.new(name: 'CaseText')
    CaseTurn = Shapes::StructureShape.new(name: 'CaseTurn')
    CaseTurnList = Shapes::ListShape.new(name: 'CaseTurnList')
    CaseWriteResult = Shapes::StructureShape.new(name: 'CaseWriteResult')
    CaseWriteResultList = Shapes::ListShape.new(name: 'CaseWriteResultList')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    Comparator = Shapes::StringShape.new(name: 'Comparator')
    CompleteExperimentRunInput = Shapes::StructureShape.new(name: 'CompleteExperimentRunInput')
    CompleteExperimentRunOutput = Shapes::StructureShape.new(name: 'CompleteExperimentRunOutput')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ContextConditionsMap = Shapes::MapShape.new(name: 'ContextConditionsMap')
    ContextGraphAttributeMap = Shapes::MapShape.new(name: 'ContextGraphAttributeMap')
    ContextGraphId = Shapes::StringShape.new(name: 'ContextGraphId')
    ContextGraphName = Shapes::StringShape.new(name: 'ContextGraphName')
    ContributorDimension = Shapes::StringShape.new(name: 'ContributorDimension')
    ContributorName = Shapes::StringShape.new(name: 'ContributorName')
    ContributorSummary = Shapes::StructureShape.new(name: 'ContributorSummary')
    ControlBound = Shapes::StructureShape.new(name: 'ControlBound')
    ControlSource = Shapes::UnionShape.new(name: 'ControlSource')
    CreateAccessGrantInput = Shapes::StructureShape.new(name: 'CreateAccessGrantInput')
    CreateAccessGrantInputNameString = Shapes::StringShape.new(name: 'CreateAccessGrantInputNameString')
    CreateAccessGrantOutput = Shapes::StructureShape.new(name: 'CreateAccessGrantOutput')
    CreateAccessProfileInput = Shapes::StructureShape.new(name: 'CreateAccessProfileInput')
    CreateAccessProfileInputDescriptionString = Shapes::StringShape.new(name: 'CreateAccessProfileInputDescriptionString')
    CreateAccessProfileOutput = Shapes::StructureShape.new(name: 'CreateAccessProfileOutput')
    CreateAlertInput = Shapes::StructureShape.new(name: 'CreateAlertInput')
    CreateAlertInputClientTokenString = Shapes::StringShape.new(name: 'CreateAlertInputClientTokenString')
    CreateAlertInputDescriptionString = Shapes::StringShape.new(name: 'CreateAlertInputDescriptionString')
    CreateAlertInputNameString = Shapes::StringShape.new(name: 'CreateAlertInputNameString')
    CreateAlertOutput = Shapes::StructureShape.new(name: 'CreateAlertOutput')
    CreateDomainAccessGrantForOrganizationInput = Shapes::StructureShape.new(name: 'CreateDomainAccessGrantForOrganizationInput')
    CreateDomainAccessGrantForOrganizationInputNameString = Shapes::StringShape.new(name: 'CreateDomainAccessGrantForOrganizationInputNameString')
    CreateDomainAccessGrantForOrganizationOutput = Shapes::StructureShape.new(name: 'CreateDomainAccessGrantForOrganizationOutput')
    CreateDomainForOrganizationInput = Shapes::StructureShape.new(name: 'CreateDomainForOrganizationInput')
    CreateDomainForOrganizationInputNameString = Shapes::StringShape.new(name: 'CreateDomainForOrganizationInputNameString')
    CreateDomainForOrganizationOutput = Shapes::StructureShape.new(name: 'CreateDomainForOrganizationOutput')
    CreateDomainInput = Shapes::StructureShape.new(name: 'CreateDomainInput')
    CreateDomainInputNameString = Shapes::StringShape.new(name: 'CreateDomainInputNameString')
    CreateDomainOutput = Shapes::StructureShape.new(name: 'CreateDomainOutput')
    CreateExperimentInput = Shapes::StructureShape.new(name: 'CreateExperimentInput')
    CreateExperimentOutput = Shapes::StructureShape.new(name: 'CreateExperimentOutput')
    CreateIntegrationInput = Shapes::StructureShape.new(name: 'CreateIntegrationInput')
    CreateIntegrationInputClientTokenString = Shapes::StringShape.new(name: 'CreateIntegrationInputClientTokenString')
    CreateIntegrationInputIntegrationAttributesMap = Shapes::MapShape.new(name: 'CreateIntegrationInputIntegrationAttributesMap')
    CreateIntegrationInputIntegrationAttributesMapKeyString = Shapes::StringShape.new(name: 'CreateIntegrationInputIntegrationAttributesMapKeyString')
    CreateIntegrationInputIntegrationAttributesMapValueString = Shapes::StringShape.new(name: 'CreateIntegrationInputIntegrationAttributesMapValueString')
    CreateIntegrationInputNameString = Shapes::StringShape.new(name: 'CreateIntegrationInputNameString')
    CreateIntegrationOutput = Shapes::StructureShape.new(name: 'CreateIntegrationOutput')
    CreateLookupRequest = Shapes::StructureShape.new(name: 'CreateLookupRequest')
    CreateLookupResponse = Shapes::StructureShape.new(name: 'CreateLookupResponse')
    CreateOmniDashboardInput = Shapes::StructureShape.new(name: 'CreateOmniDashboardInput')
    CreateOmniDashboardInputBodyString = Shapes::StringShape.new(name: 'CreateOmniDashboardInputBodyString')
    CreateOmniDashboardInputDescriptionString = Shapes::StringShape.new(name: 'CreateOmniDashboardInputDescriptionString')
    CreateOmniDashboardInputNameString = Shapes::StringShape.new(name: 'CreateOmniDashboardInputNameString')
    CreateOmniDashboardOutput = Shapes::StructureShape.new(name: 'CreateOmniDashboardOutput')
    CreateOmniSloInput = Shapes::StructureShape.new(name: 'CreateOmniSloInput')
    CreateOmniSloOutput = Shapes::StructureShape.new(name: 'CreateOmniSloOutput')
    CreateOneTimeDeepLinkCodeInput = Shapes::StructureShape.new(name: 'CreateOneTimeDeepLinkCodeInput')
    CreateOneTimeDeepLinkCodeInputTtlSecondsInteger = Shapes::IntegerShape.new(name: 'CreateOneTimeDeepLinkCodeInputTtlSecondsInteger')
    CreateOneTimeDeepLinkCodeOutput = Shapes::StructureShape.new(name: 'CreateOneTimeDeepLinkCodeOutput')
    CreateProvisioningRolesForOrganizationInput = Shapes::StructureShape.new(name: 'CreateProvisioningRolesForOrganizationInput')
    CreateProvisioningRolesForOrganizationOutput = Shapes::StructureShape.new(name: 'CreateProvisioningRolesForOrganizationOutput')
    CreateSpaceInput = Shapes::StructureShape.new(name: 'CreateSpaceInput')
    CreateSpaceInputNameString = Shapes::StringShape.new(name: 'CreateSpaceInputNameString')
    CreateSpaceOutput = Shapes::StructureShape.new(name: 'CreateSpaceOutput')
    CreateViewRequest = Shapes::StructureShape.new(name: 'CreateViewRequest')
    CreateViewRequestClientTokenString = Shapes::StringShape.new(name: 'CreateViewRequestClientTokenString')
    CreateViewResponse = Shapes::StructureShape.new(name: 'CreateViewResponse')
    CustomTarget = Shapes::StructureShape.new(name: 'CustomTarget')
    CustomTargetEndpointString = Shapes::StringShape.new(name: 'CustomTargetEndpointString')
    CustomTargetVersionString = Shapes::StringShape.new(name: 'CustomTargetVersionString')
    DashboardId = Shapes::StringShape.new(name: 'DashboardId')
    DataAccessActionList = Shapes::ListShape.new(name: 'DataAccessActionList')
    DataAccessActionName = Shapes::StringShape.new(name: 'DataAccessActionName')
    DataAccessAuditContext = Shapes::MapShape.new(name: 'DataAccessAuditContext')
    DataAccessAuditContextKeyString = Shapes::StringShape.new(name: 'DataAccessAuditContextKeyString')
    DataAccessAuditContextValueString = Shapes::StringShape.new(name: 'DataAccessAuditContextValueString')
    DataAccessTarget = Shapes::StructureShape.new(name: 'DataAccessTarget')
    DataAccessTargetList = Shapes::ListShape.new(name: 'DataAccessTargetList')
    DatasetExperimentConfig = Shapes::StructureShape.new(name: 'DatasetExperimentConfig')
    DatasetIntegrationRole = Shapes::StructureShape.new(name: 'DatasetIntegrationRole')
    DatasetSourceType = Shapes::StringShape.new(name: 'DatasetSourceType')
    DeepLinkCode = Shapes::StringShape.new(name: 'DeepLinkCode')
    DeepLinkUrl = Shapes::StringShape.new(name: 'DeepLinkUrl')
    DeleteAccessGrantInput = Shapes::StructureShape.new(name: 'DeleteAccessGrantInput')
    DeleteAccessGrantOutput = Shapes::StructureShape.new(name: 'DeleteAccessGrantOutput')
    DeleteAccessProfileInput = Shapes::StructureShape.new(name: 'DeleteAccessProfileInput')
    DeleteAccessProfileOutput = Shapes::StructureShape.new(name: 'DeleteAccessProfileOutput')
    DeleteAlertInput = Shapes::StructureShape.new(name: 'DeleteAlertInput')
    DeleteAlertOutput = Shapes::StructureShape.new(name: 'DeleteAlertOutput')
    DeleteDomainAccessGrantForOrganizationInput = Shapes::StructureShape.new(name: 'DeleteDomainAccessGrantForOrganizationInput')
    DeleteDomainAccessGrantForOrganizationOutput = Shapes::StructureShape.new(name: 'DeleteDomainAccessGrantForOrganizationOutput')
    DeleteDomainForOrganizationInput = Shapes::StructureShape.new(name: 'DeleteDomainForOrganizationInput')
    DeleteDomainForOrganizationOutput = Shapes::StructureShape.new(name: 'DeleteDomainForOrganizationOutput')
    DeleteDomainInput = Shapes::StructureShape.new(name: 'DeleteDomainInput')
    DeleteDomainOutput = Shapes::StructureShape.new(name: 'DeleteDomainOutput')
    DeleteExperimentInput = Shapes::StructureShape.new(name: 'DeleteExperimentInput')
    DeleteExperimentOutput = Shapes::StructureShape.new(name: 'DeleteExperimentOutput')
    DeleteExperimentRunInput = Shapes::StructureShape.new(name: 'DeleteExperimentRunInput')
    DeleteExperimentRunOutput = Shapes::StructureShape.new(name: 'DeleteExperimentRunOutput')
    DeleteIntegrationInput = Shapes::StructureShape.new(name: 'DeleteIntegrationInput')
    DeleteIntegrationOutput = Shapes::StructureShape.new(name: 'DeleteIntegrationOutput')
    DeleteLookupRequest = Shapes::StructureShape.new(name: 'DeleteLookupRequest')
    DeleteLookupResponse = Shapes::StructureShape.new(name: 'DeleteLookupResponse')
    DeleteOmniDashboardInput = Shapes::StructureShape.new(name: 'DeleteOmniDashboardInput')
    DeleteOmniDashboardOutput = Shapes::StructureShape.new(name: 'DeleteOmniDashboardOutput')
    DeleteOmniSloInput = Shapes::StructureShape.new(name: 'DeleteOmniSloInput')
    DeleteOmniSloOutput = Shapes::StructureShape.new(name: 'DeleteOmniSloOutput')
    DeleteSpaceInput = Shapes::StructureShape.new(name: 'DeleteSpaceInput')
    DeleteSpaceOutput = Shapes::StructureShape.new(name: 'DeleteSpaceOutput')
    DeleteViewRequest = Shapes::StructureShape.new(name: 'DeleteViewRequest')
    DeleteViewResponse = Shapes::StructureShape.new(name: 'DeleteViewResponse')
    DeltaMode = Shapes::StringShape.new(name: 'DeltaMode')
    Description = Shapes::StringShape.new(name: 'Description')
    DetailText = Shapes::StringShape.new(name: 'DetailText')
    Domain = Shapes::StructureShape.new(name: 'Domain')
    DomainId = Shapes::StringShape.new(name: 'DomainId')
    DomainNameString = Shapes::StringShape.new(name: 'DomainNameString')
    DomainStatus = Shapes::StringShape.new(name: 'DomainStatus')
    DomainSummary = Shapes::StructureShape.new(name: 'DomainSummary')
    DomainSummaryList = Shapes::ListShape.new(name: 'DomainSummaryList')
    DomainSummaryNameString = Shapes::StringShape.new(name: 'DomainSummaryNameString')
    Double = Shapes::FloatShape.new(name: 'Double')
    Edge = Shapes::StructureShape.new(name: 'Edge')
    EdgeFilters = Shapes::StructureShape.new(name: 'EdgeFilters')
    EdgeList = Shapes::ListShape.new(name: 'EdgeList')
    EdgeProperties = Shapes::StructureShape.new(name: 'EdgeProperties')
    EdgeTrafficStats = Shapes::StructureShape.new(name: 'EdgeTrafficStats')
    EdgeTrafficStatsBytesLong = Shapes::IntegerShape.new(name: 'EdgeTrafficStatsBytesLong')
    EdgeTrafficStatsFlowsLong = Shapes::IntegerShape.new(name: 'EdgeTrafficStatsFlowsLong')
    EdgeTrafficStatsPacketsLong = Shapes::IntegerShape.new(name: 'EdgeTrafficStatsPacketsLong')
    EdgeTrafficStatsReceivedBytesLong = Shapes::IntegerShape.new(name: 'EdgeTrafficStatsReceivedBytesLong')
    EdgeTrafficStatsSentBytesLong = Shapes::IntegerShape.new(name: 'EdgeTrafficStatsSentBytesLong')
    EdgeType = Shapes::StringShape.new(name: 'EdgeType')
    EncryptionConfiguration = Shapes::StructureShape.new(name: 'EncryptionConfiguration')
    EncryptionStrategy = Shapes::StringShape.new(name: 'EncryptionStrategy')
    EvaluatorCount = Shapes::StructureShape.new(name: 'EvaluatorCount')
    EvaluatorCountList = Shapes::ListShape.new(name: 'EvaluatorCountList')
    EvaluatorCriterion = Shapes::StructureShape.new(name: 'EvaluatorCriterion')
    EvaluatorIdentifier = Shapes::StringShape.new(name: 'EvaluatorIdentifier')
    EvaluatorLabel = Shapes::StringShape.new(name: 'EvaluatorLabel')
    EvaluatorMetric = Shapes::StructureShape.new(name: 'EvaluatorMetric')
    EvaluatorMetricList = Shapes::ListShape.new(name: 'EvaluatorMetricList')
    EvaluatorRef = Shapes::StructureShape.new(name: 'EvaluatorRef')
    Evidence = Shapes::StructureShape.new(name: 'Evidence')
    EvidenceDetails = Shapes::UnionShape.new(name: 'EvidenceDetails')
    EvidenceDetectorString = Shapes::StringShape.new(name: 'EvidenceDetectorString')
    EvidenceList = Shapes::ListShape.new(name: 'EvidenceList')
    EvidenceMeasurement = Shapes::StructureShape.new(name: 'EvidenceMeasurement')
    EvidenceMeasurementPeriodMinutesInteger = Shapes::IntegerShape.new(name: 'EvidenceMeasurementPeriodMinutesInteger')
    EvidenceMeasurementSampleCountInteger = Shapes::IntegerShape.new(name: 'EvidenceMeasurementSampleCountInteger')
    EvidenceOmittedContributorsInteger = Shapes::IntegerShape.new(name: 'EvidenceOmittedContributorsInteger')
    EvidenceSampledFractionDouble = Shapes::FloatShape.new(name: 'EvidenceSampledFractionDouble')
    EvidenceSource = Shapes::StringShape.new(name: 'EvidenceSource')
    ExecutionRoleArn = Shapes::StringShape.new(name: 'ExecutionRoleArn')
    ExperimentArn = Shapes::StringShape.new(name: 'ExperimentArn')
    ExperimentCaseResult = Shapes::StructureShape.new(name: 'ExperimentCaseResult')
    ExperimentCaseResultList = Shapes::ListShape.new(name: 'ExperimentCaseResultList')
    ExperimentCaseResultSessionIdString = Shapes::StringShape.new(name: 'ExperimentCaseResultSessionIdString')
    ExperimentCaseSummary = Shapes::StructureShape.new(name: 'ExperimentCaseSummary')
    ExperimentConfig = Shapes::UnionShape.new(name: 'ExperimentConfig')
    ExperimentDetails = Shapes::StructureShape.new(name: 'ExperimentDetails')
    ExperimentEvaluator = Shapes::StructureShape.new(name: 'ExperimentEvaluator')
    ExperimentEvaluatorList = Shapes::ListShape.new(name: 'ExperimentEvaluatorList')
    ExperimentId = Shapes::StringShape.new(name: 'ExperimentId')
    ExperimentName = Shapes::StringShape.new(name: 'ExperimentName')
    ExperimentProducer = Shapes::StructureShape.new(name: 'ExperimentProducer')
    ExperimentProducerExternalIdString = Shapes::StringShape.new(name: 'ExperimentProducerExternalIdString')
    ExperimentProducerNameString = Shapes::StringShape.new(name: 'ExperimentProducerNameString')
    ExperimentProducerVersionString = Shapes::StringShape.new(name: 'ExperimentProducerVersionString')
    ExperimentRule = Shapes::StructureShape.new(name: 'ExperimentRule')
    ExperimentRuleContentHashString = Shapes::StringShape.new(name: 'ExperimentRuleContentHashString')
    ExperimentRuleNameString = Shapes::StringShape.new(name: 'ExperimentRuleNameString')
    ExperimentRunDataset = Shapes::StructureShape.new(name: 'ExperimentRunDataset')
    ExperimentRunDatasetCaseCountInteger = Shapes::IntegerShape.new(name: 'ExperimentRunDatasetCaseCountInteger')
    ExperimentRunDatasetContentHashString = Shapes::StringShape.new(name: 'ExperimentRunDatasetContentHashString')
    ExperimentRunDatasetIdString = Shapes::StringShape.new(name: 'ExperimentRunDatasetIdString')
    ExperimentRunDatasetNameString = Shapes::StringShape.new(name: 'ExperimentRunDatasetNameString')
    ExperimentRunDatasetVersionString = Shapes::StringShape.new(name: 'ExperimentRunDatasetVersionString')
    ExperimentRunDetails = Shapes::StructureShape.new(name: 'ExperimentRunDetails')
    ExperimentRunDetailsProducerPrincipalString = Shapes::StringShape.new(name: 'ExperimentRunDetailsProducerPrincipalString')
    ExperimentRunDetailsVerdictReasonString = Shapes::StringShape.new(name: 'ExperimentRunDetailsVerdictReasonString')
    ExperimentRunId = Shapes::StringShape.new(name: 'ExperimentRunId')
    ExperimentRunIdOrEmpty = Shapes::StringShape.new(name: 'ExperimentRunIdOrEmpty')
    ExperimentRunSource = Shapes::StringShape.new(name: 'ExperimentRunSource')
    ExperimentRunStatus = Shapes::StringShape.new(name: 'ExperimentRunStatus')
    ExperimentRunStatusReason = Shapes::StringShape.new(name: 'ExperimentRunStatusReason')
    ExperimentRunSummary = Shapes::StructureShape.new(name: 'ExperimentRunSummary')
    ExperimentRunSummaryDatasetIdString = Shapes::StringShape.new(name: 'ExperimentRunSummaryDatasetIdString')
    ExperimentRunSummaryDatasetNameString = Shapes::StringShape.new(name: 'ExperimentRunSummaryDatasetNameString')
    ExperimentRunSummaryDatasetVersionString = Shapes::StringShape.new(name: 'ExperimentRunSummaryDatasetVersionString')
    ExperimentRunSummaryList = Shapes::ListShape.new(name: 'ExperimentRunSummaryList')
    ExperimentRunSummaryRuleContentHashString = Shapes::StringShape.new(name: 'ExperimentRunSummaryRuleContentHashString')
    ExperimentRunSummaryRuleNameString = Shapes::StringShape.new(name: 'ExperimentRunSummaryRuleNameString')
    ExperimentRunSummaryTargetVersionString = Shapes::StringShape.new(name: 'ExperimentRunSummaryTargetVersionString')
    ExperimentRunSummaryVerdictReasonString = Shapes::StringShape.new(name: 'ExperimentRunSummaryVerdictReasonString')
    ExperimentSummary = Shapes::StructureShape.new(name: 'ExperimentSummary')
    ExperimentSummaryList = Shapes::ListShape.new(name: 'ExperimentSummaryList')
    ExperimentTarget = Shapes::StructureShape.new(name: 'ExperimentTarget')
    ExperimentTargetEnvironmentString = Shapes::StringShape.new(name: 'ExperimentTargetEnvironmentString')
    ExperimentTargetNameString = Shapes::StringShape.new(name: 'ExperimentTargetNameString')
    ExperimentTargetServiceNameString = Shapes::StringShape.new(name: 'ExperimentTargetServiceNameString')
    ExperimentTraceId = Shapes::StringShape.new(name: 'ExperimentTraceId')
    ExperimentType = Shapes::StringShape.new(name: 'ExperimentType')
    FeedbackText = Shapes::StringShape.new(name: 'FeedbackText')
    Field = Shapes::StructureShape.new(name: 'Field')
    FieldChildrenList = Shapes::ListShape.new(name: 'FieldChildrenList')
    FieldList = Shapes::ListShape.new(name: 'FieldList')
    GateBound = Shapes::UnionShape.new(name: 'GateBound')
    GetAccessGrantInput = Shapes::StructureShape.new(name: 'GetAccessGrantInput')
    GetAccessGrantOutput = Shapes::StructureShape.new(name: 'GetAccessGrantOutput')
    GetAccessProfileInput = Shapes::StructureShape.new(name: 'GetAccessProfileInput')
    GetAccessProfileOutput = Shapes::StructureShape.new(name: 'GetAccessProfileOutput')
    GetAlertInput = Shapes::StructureShape.new(name: 'GetAlertInput')
    GetAlertOutput = Shapes::StructureShape.new(name: 'GetAlertOutput')
    GetContextGraphInput = Shapes::StructureShape.new(name: 'GetContextGraphInput')
    GetContextGraphInputDepthInteger = Shapes::IntegerShape.new(name: 'GetContextGraphInputDepthInteger')
    GetContextGraphInputMaxEdgesPerNodeInteger = Shapes::IntegerShape.new(name: 'GetContextGraphInputMaxEdgesPerNodeInteger')
    GetContextGraphInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'GetContextGraphInputMaxResultsInteger')
    GetContextGraphOutput = Shapes::StructureShape.new(name: 'GetContextGraphOutput')
    GetDomainAccessGrantForOrganizationInput = Shapes::StructureShape.new(name: 'GetDomainAccessGrantForOrganizationInput')
    GetDomainAccessGrantForOrganizationOutput = Shapes::StructureShape.new(name: 'GetDomainAccessGrantForOrganizationOutput')
    GetDomainForOrganizationInput = Shapes::StructureShape.new(name: 'GetDomainForOrganizationInput')
    GetDomainForOrganizationOutput = Shapes::StructureShape.new(name: 'GetDomainForOrganizationOutput')
    GetDomainInput = Shapes::StructureShape.new(name: 'GetDomainInput')
    GetDomainOutput = Shapes::StructureShape.new(name: 'GetDomainOutput')
    GetExperimentInput = Shapes::StructureShape.new(name: 'GetExperimentInput')
    GetExperimentOutput = Shapes::StructureShape.new(name: 'GetExperimentOutput')
    GetExperimentRunInput = Shapes::StructureShape.new(name: 'GetExperimentRunInput')
    GetExperimentRunOutput = Shapes::StructureShape.new(name: 'GetExperimentRunOutput')
    GetIntegrationInput = Shapes::StructureShape.new(name: 'GetIntegrationInput')
    GetIntegrationOutput = Shapes::StructureShape.new(name: 'GetIntegrationOutput')
    GetIntelligenceConfigurationInput = Shapes::StructureShape.new(name: 'GetIntelligenceConfigurationInput')
    GetIntelligenceConfigurationOutput = Shapes::StructureShape.new(name: 'GetIntelligenceConfigurationOutput')
    GetLookupDataRequest = Shapes::StructureShape.new(name: 'GetLookupDataRequest')
    GetLookupDataResponse = Shapes::StructureShape.new(name: 'GetLookupDataResponse')
    GetLookupRequest = Shapes::StructureShape.new(name: 'GetLookupRequest')
    GetLookupResponse = Shapes::StructureShape.new(name: 'GetLookupResponse')
    GetOmniDashboardInput = Shapes::StructureShape.new(name: 'GetOmniDashboardInput')
    GetOmniDashboardOutput = Shapes::StructureShape.new(name: 'GetOmniDashboardOutput')
    GetOmniSloInput = Shapes::StructureShape.new(name: 'GetOmniSloInput')
    GetOmniSloOutput = Shapes::StructureShape.new(name: 'GetOmniSloOutput')
    GetSpaceCredentialsForOrganizationInput = Shapes::StructureShape.new(name: 'GetSpaceCredentialsForOrganizationInput')
    GetSpaceCredentialsForOrganizationOutput = Shapes::StructureShape.new(name: 'GetSpaceCredentialsForOrganizationOutput')
    GetSpaceDataAccessInput = Shapes::StructureShape.new(name: 'GetSpaceDataAccessInput')
    GetSpaceDataAccessInputDurationSecondsInteger = Shapes::IntegerShape.new(name: 'GetSpaceDataAccessInputDurationSecondsInteger')
    GetSpaceDataAccessOutput = Shapes::StructureShape.new(name: 'GetSpaceDataAccessOutput')
    GetSpaceInput = Shapes::StructureShape.new(name: 'GetSpaceInput')
    GetSpaceOutput = Shapes::StructureShape.new(name: 'GetSpaceOutput')
    GetTelemetryQueryResultsRequest = Shapes::StructureShape.new(name: 'GetTelemetryQueryResultsRequest')
    GetTelemetryQueryResultsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'GetTelemetryQueryResultsRequestMaxResultsInteger')
    GetTelemetryQueryResultsRequestQueryIdString = Shapes::StringShape.new(name: 'GetTelemetryQueryResultsRequestQueryIdString')
    GetTelemetryQueryResultsResponse = Shapes::StructureShape.new(name: 'GetTelemetryQueryResultsResponse')
    GetViewRequest = Shapes::StructureShape.new(name: 'GetViewRequest')
    GetViewResponse = Shapes::StructureShape.new(name: 'GetViewResponse')
    GrantId = Shapes::StringShape.new(name: 'GrantId')
    HttpsEndpointDefinition = Shapes::StructureShape.new(name: 'HttpsEndpointDefinition')
    HttpsEndpointDefinitionBaseUrlString = Shapes::StringShape.new(name: 'HttpsEndpointDefinitionBaseUrlString')
    HttpsEndpointTarget = Shapes::StructureShape.new(name: 'HttpsEndpointTarget')
    HttpsEndpointTargetUrlString = Shapes::StringShape.new(name: 'HttpsEndpointTargetUrlString')
    HttpsEndpointTargetVersionString = Shapes::StringShape.new(name: 'HttpsEndpointTargetVersionString')
    IamRoleArn = Shapes::StringShape.new(name: 'IamRoleArn')
    IdentityCenterConfiguration = Shapes::StructureShape.new(name: 'IdentityCenterConfiguration')
    IdentityCenterCrossRegionConfiguration = Shapes::StructureShape.new(name: 'IdentityCenterCrossRegionConfiguration')
    IdentityCenterInstanceArn = Shapes::StringShape.new(name: 'IdentityCenterInstanceArn')
    IdentityProvider = Shapes::StringShape.new(name: 'IdentityProvider')
    IdentityProviderConfiguration = Shapes::StructureShape.new(name: 'IdentityProviderConfiguration')
    IdentityProviderList = Shapes::ListShape.new(name: 'IdentityProviderList')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    Integration = Shapes::StructureShape.new(name: 'Integration')
    IntegrationArn = Shapes::StringShape.new(name: 'IntegrationArn')
    IntegrationCredential = Shapes::UnionShape.new(name: 'IntegrationCredential')
    IntegrationIdentifier = Shapes::UnionShape.new(name: 'IntegrationIdentifier')
    IntegrationList = Shapes::ListShape.new(name: 'IntegrationList')
    IntegrationStatus = Shapes::StringShape.new(name: 'IntegrationStatus')
    IntegrationType = Shapes::StringShape.new(name: 'IntegrationType')
    IntelligenceKmsKeyArn = Shapes::StringShape.new(name: 'IntelligenceKmsKeyArn')
    IntelligenceNotificationFilter = Shapes::StructureShape.new(name: 'IntelligenceNotificationFilter')
    IntelligenceNotificationServiceName = Shapes::StringShape.new(name: 'IntelligenceNotificationServiceName')
    IntelligenceNotificationServiceNameList = Shapes::ListShape.new(name: 'IntelligenceNotificationServiceNameList')
    IntelligenceNotificationTarget = Shapes::StructureShape.new(name: 'IntelligenceNotificationTarget')
    IntelligenceNotificationTargetArnString = Shapes::StringShape.new(name: 'IntelligenceNotificationTargetArnString')
    IntelligenceNotificationTargetEntry = Shapes::StructureShape.new(name: 'IntelligenceNotificationTargetEntry')
    IntelligenceNotificationTargetEntryTargetIdString = Shapes::StringShape.new(name: 'IntelligenceNotificationTargetEntryTargetIdString')
    IntelligenceNotificationTargetList = Shapes::ListShape.new(name: 'IntelligenceNotificationTargetList')
    IntelligenceNotificationTargetMetadataMap = Shapes::MapShape.new(name: 'IntelligenceNotificationTargetMetadataMap')
    IntelligenceNotificationTargetMetadataMapKeyString = Shapes::StringShape.new(name: 'IntelligenceNotificationTargetMetadataMapKeyString')
    IntelligenceNotificationTargetMetadataMapValueString = Shapes::StringShape.new(name: 'IntelligenceNotificationTargetMetadataMapValueString')
    IntelligenceNotificationTargetType = Shapes::StringShape.new(name: 'IntelligenceNotificationTargetType')
    IntelligenceServiceNameList = Shapes::ListShape.new(name: 'IntelligenceServiceNameList')
    IntelligenceTagMap = Shapes::MapShape.new(name: 'IntelligenceTagMap')
    IntelligenceTimeRange = Shapes::StructureShape.new(name: 'IntelligenceTimeRange')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    KeyFilter = Shapes::StructureShape.new(name: 'KeyFilter')
    KeyFilterKey = Shapes::StringShape.new(name: 'KeyFilterKey')
    KeyFilterList = Shapes::ListShape.new(name: 'KeyFilterList')
    KeyFilterValue = Shapes::StringShape.new(name: 'KeyFilterValue')
    KeyFilterValues = Shapes::ListShape.new(name: 'KeyFilterValues')
    KmsKeyArn = Shapes::StringShape.new(name: 'KmsKeyArn')
    LabelCountMap = Shapes::MapShape.new(name: 'LabelCountMap')
    LabelCountMapKeyString = Shapes::StringShape.new(name: 'LabelCountMapKeyString')
    LatestPassedFilter = Shapes::StructureShape.new(name: 'LatestPassedFilter')
    LatestPassedFilterEndpointArnString = Shapes::StringShape.new(name: 'LatestPassedFilterEndpointArnString')
    ListAccessGrantsInput = Shapes::StructureShape.new(name: 'ListAccessGrantsInput')
    ListAccessGrantsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListAccessGrantsInputMaxResultsInteger')
    ListAccessGrantsOutput = Shapes::StructureShape.new(name: 'ListAccessGrantsOutput')
    ListAccessProfilesInput = Shapes::StructureShape.new(name: 'ListAccessProfilesInput')
    ListAccessProfilesInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListAccessProfilesInputMaxResultsInteger')
    ListAccessProfilesOutput = Shapes::StructureShape.new(name: 'ListAccessProfilesOutput')
    ListAlertsInput = Shapes::StructureShape.new(name: 'ListAlertsInput')
    ListAlertsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListAlertsInputMaxResultsInteger')
    ListAlertsOutput = Shapes::StructureShape.new(name: 'ListAlertsOutput')
    ListAnomaliesInput = Shapes::StructureShape.new(name: 'ListAnomaliesInput')
    ListAnomaliesInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListAnomaliesInputMaxResultsInteger')
    ListAnomaliesOutput = Shapes::StructureShape.new(name: 'ListAnomaliesOutput')
    ListDomainAccessGrantsForOrganizationInput = Shapes::StructureShape.new(name: 'ListDomainAccessGrantsForOrganizationInput')
    ListDomainAccessGrantsForOrganizationInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListDomainAccessGrantsForOrganizationInputMaxResultsInteger')
    ListDomainAccessGrantsForOrganizationOutput = Shapes::StructureShape.new(name: 'ListDomainAccessGrantsForOrganizationOutput')
    ListDomainsInput = Shapes::StructureShape.new(name: 'ListDomainsInput')
    ListDomainsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListDomainsInputMaxResultsInteger')
    ListDomainsOutput = Shapes::StructureShape.new(name: 'ListDomainsOutput')
    ListExperimentRunsInput = Shapes::StructureShape.new(name: 'ListExperimentRunsInput')
    ListExperimentRunsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListExperimentRunsInputMaxResultsInteger')
    ListExperimentRunsOutput = Shapes::StructureShape.new(name: 'ListExperimentRunsOutput')
    ListExperimentsInput = Shapes::StructureShape.new(name: 'ListExperimentsInput')
    ListExperimentsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListExperimentsInputMaxResultsInteger')
    ListExperimentsInputTargetServiceNameString = Shapes::StringShape.new(name: 'ListExperimentsInputTargetServiceNameString')
    ListExperimentsOutput = Shapes::StructureShape.new(name: 'ListExperimentsOutput')
    ListIntegrationsInput = Shapes::StructureShape.new(name: 'ListIntegrationsInput')
    ListIntegrationsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListIntegrationsInputMaxResultsInteger')
    ListIntegrationsOutput = Shapes::StructureShape.new(name: 'ListIntegrationsOutput')
    ListLookupsRequest = Shapes::StructureShape.new(name: 'ListLookupsRequest')
    ListLookupsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListLookupsRequestMaxResultsInteger')
    ListLookupsResponse = Shapes::StructureShape.new(name: 'ListLookupsResponse')
    ListObservationsInput = Shapes::StructureShape.new(name: 'ListObservationsInput')
    ListObservationsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListObservationsInputMaxResultsInteger')
    ListObservationsOutput = Shapes::StructureShape.new(name: 'ListObservationsOutput')
    ListOmniDashboardsInput = Shapes::StructureShape.new(name: 'ListOmniDashboardsInput')
    ListOmniDashboardsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListOmniDashboardsInputMaxResultsInteger')
    ListOmniDashboardsInputNamePrefixString = Shapes::StringShape.new(name: 'ListOmniDashboardsInputNamePrefixString')
    ListOmniDashboardsOutput = Shapes::StructureShape.new(name: 'ListOmniDashboardsOutput')
    ListOmniSlosInput = Shapes::StructureShape.new(name: 'ListOmniSlosInput')
    ListOmniSlosInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListOmniSlosInputMaxResultsInteger')
    ListOmniSlosOutput = Shapes::StructureShape.new(name: 'ListOmniSlosOutput')
    ListSpacesForOrganizationInput = Shapes::StructureShape.new(name: 'ListSpacesForOrganizationInput')
    ListSpacesForOrganizationInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListSpacesForOrganizationInputMaxResultsInteger')
    ListSpacesForOrganizationOutput = Shapes::StructureShape.new(name: 'ListSpacesForOrganizationOutput')
    ListSpacesInput = Shapes::StructureShape.new(name: 'ListSpacesInput')
    ListSpacesInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListSpacesInputMaxResultsInteger')
    ListSpacesOutput = Shapes::StructureShape.new(name: 'ListSpacesOutput')
    ListTelemetryFieldsRequest = Shapes::StructureShape.new(name: 'ListTelemetryFieldsRequest')
    ListTelemetryFieldsRequestDataSetNameString = Shapes::StringShape.new(name: 'ListTelemetryFieldsRequestDataSetNameString')
    ListTelemetryFieldsResponse = Shapes::StructureShape.new(name: 'ListTelemetryFieldsResponse')
    ListTelemetryQuerySessionsRequest = Shapes::StructureShape.new(name: 'ListTelemetryQuerySessionsRequest')
    ListTelemetryQuerySessionsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListTelemetryQuerySessionsRequestMaxResultsInteger')
    ListTelemetryQuerySessionsResponse = Shapes::StructureShape.new(name: 'ListTelemetryQuerySessionsResponse')
    ListViewsRequest = Shapes::StructureShape.new(name: 'ListViewsRequest')
    ListViewsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListViewsRequestMaxResultsInteger')
    ListViewsResponse = Shapes::StructureShape.new(name: 'ListViewsResponse')
    LogEvidenceDetails = Shapes::StructureShape.new(name: 'LogEvidenceDetails')
    LogEvidenceDetailsStatusClassString = Shapes::StringShape.new(name: 'LogEvidenceDetailsStatusClassString')
    LogEvidenceDetailsStatusCodeFieldString = Shapes::StringShape.new(name: 'LogEvidenceDetailsStatusCodeFieldString')
    LogGroupName = Shapes::StringShape.new(name: 'LogGroupName')
    LogMetadata = Shapes::StructureShape.new(name: 'LogMetadata')
    LogMetadataAttributeMap = Shapes::MapShape.new(name: 'LogMetadataAttributeMap')
    LogMetadataList = Shapes::ListShape.new(name: 'LogMetadataList')
    Long = Shapes::IntegerShape.new(name: 'Long')
    LookupBody = Shapes::StringShape.new(name: 'LookupBody')
    LookupColumnList = Shapes::ListShape.new(name: 'LookupColumnList')
    LookupColumnName = Shapes::StringShape.new(name: 'LookupColumnName')
    LookupDescription = Shapes::StringShape.new(name: 'LookupDescription')
    LookupIdentifier = Shapes::StringShape.new(name: 'LookupIdentifier')
    LookupName = Shapes::StringShape.new(name: 'LookupName')
    LookupQueryId = Shapes::StringShape.new(name: 'LookupQueryId')
    LookupSummary = Shapes::StructureShape.new(name: 'LookupSummary')
    LookupSummaryList = Shapes::ListShape.new(name: 'LookupSummaryList')
    MeasurementQuantity = Shapes::StringShape.new(name: 'MeasurementQuantity')
    MeasurementStatistic = Shapes::StringShape.new(name: 'MeasurementStatistic')
    MeasurementTransform = Shapes::StringShape.new(name: 'MeasurementTransform')
    MeasurementUnit = Shapes::StringShape.new(name: 'MeasurementUnit')
    Metadata = Shapes::StructureShape.new(name: 'Metadata')
    MetadataAttributeMap = Shapes::MapShape.new(name: 'MetadataAttributeMap')
    MetricAggregationTemporality = Shapes::StringShape.new(name: 'MetricAggregationTemporality')
    MetricCountDrop = Shapes::StructureShape.new(name: 'MetricCountDrop')
    MetricCountDropTailProbabilityDouble = Shapes::FloatShape.new(name: 'MetricCountDropTailProbabilityDouble')
    MetricCountDropZeroCountInteger = Shapes::IntegerShape.new(name: 'MetricCountDropZeroCountInteger')
    MetricEvidenceDetails = Shapes::StructureShape.new(name: 'MetricEvidenceDetails')
    MetricMetadata = Shapes::StructureShape.new(name: 'MetricMetadata')
    MetricMetadataList = Shapes::ListShape.new(name: 'MetricMetadataList')
    MetricMonotonicity = Shapes::StringShape.new(name: 'MetricMonotonicity')
    MetricOperationList = Shapes::ListShape.new(name: 'MetricOperationList')
    MetricSemantics = Shapes::StructureShape.new(name: 'MetricSemantics')
    MetricSignalLoss = Shapes::StructureShape.new(name: 'MetricSignalLoss')
    MetricSignalLossMissingMinutesInteger = Shapes::IntegerShape.new(name: 'MetricSignalLossMissingMinutesInteger')
    MetricSignalOnset = Shapes::StructureShape.new(name: 'MetricSignalOnset')
    MetricSignalOnsetAbsentMinutesInteger = Shapes::IntegerShape.new(name: 'MetricSignalOnsetAbsentMinutesInteger')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    NoData = Shapes::StructureShape.new(name: 'NoData')
    Node = Shapes::StructureShape.new(name: 'Node')
    NodeCategory = Shapes::StringShape.new(name: 'NodeCategory')
    NodeCategorySet = Shapes::ListShape.new(name: 'NodeCategorySet')
    NodeFilters = Shapes::StructureShape.new(name: 'NodeFilters')
    NodeList = Shapes::ListShape.new(name: 'NodeList')
    NodeProperties = Shapes::StructureShape.new(name: 'NodeProperties')
    NodeSemantics = Shapes::StructureShape.new(name: 'NodeSemantics')
    NodeType = Shapes::StringShape.new(name: 'NodeType')
    NotificationRule = Shapes::StructureShape.new(name: 'NotificationRule')
    NotificationRuleList = Shapes::ListShape.new(name: 'NotificationRuleList')
    NotificationStatus = Shapes::StringShape.new(name: 'NotificationStatus')
    NotificationTarget = Shapes::StructureShape.new(name: 'NotificationTarget')
    NotificationTargetArnString = Shapes::StringShape.new(name: 'NotificationTargetArnString')
    NotificationTargetMetadataMap = Shapes::MapShape.new(name: 'NotificationTargetMetadataMap')
    NotificationTargetMetadataMapKeyString = Shapes::StringShape.new(name: 'NotificationTargetMetadataMapKeyString')
    NotificationTargetMetadataMapValueString = Shapes::StringShape.new(name: 'NotificationTargetMetadataMapValueString')
    NotificationTargetType = Shapes::StringShape.new(name: 'NotificationTargetType')
    NotificationTrigger = Shapes::StructureShape.new(name: 'NotificationTrigger')
    OAuthClientCredential = Shapes::StructureShape.new(name: 'OAuthClientCredential')
    OAuthCodeCredential = Shapes::StructureShape.new(name: 'OAuthCodeCredential')
    OAuthCodeCredentialAuthCodeString = Shapes::StringShape.new(name: 'OAuthCodeCredentialAuthCodeString')
    Observation = Shapes::StructureShape.new(name: 'Observation')
    ObservationAnomalyList = Shapes::ListShape.new(name: 'ObservationAnomalyList')
    ObservationFilters = Shapes::StructureShape.new(name: 'ObservationFilters')
    ObservationId = Shapes::StringShape.new(name: 'ObservationId')
    ObservationIdList = Shapes::ListShape.new(name: 'ObservationIdList')
    ObservationList = Shapes::ListShape.new(name: 'ObservationList')
    ObservationNode = Shapes::StructureShape.new(name: 'ObservationNode')
    ObservationNodeList = Shapes::ListShape.new(name: 'ObservationNodeList')
    ObservationReasoning = Shapes::StringShape.new(name: 'ObservationReasoning')
    ObservationSeverity = Shapes::StringShape.new(name: 'ObservationSeverity')
    ObservationSeverityList = Shapes::ListShape.new(name: 'ObservationSeverityList')
    ObservationStatus = Shapes::StringShape.new(name: 'ObservationStatus')
    ObservationStatusList = Shapes::ListShape.new(name: 'ObservationStatusList')
    ObservationSummaryText = Shapes::StringShape.new(name: 'ObservationSummaryText')
    ObservationTitle = Shapes::StringShape.new(name: 'ObservationTitle')
    OmniDashboard = Shapes::StructureShape.new(name: 'OmniDashboard')
    OmniDashboardSummary = Shapes::StructureShape.new(name: 'OmniDashboardSummary')
    OmniDashboardSummaryList = Shapes::ListShape.new(name: 'OmniDashboardSummaryList')
    OmniSlo = Shapes::StructureShape.new(name: 'OmniSlo')
    OmniSloSummary = Shapes::StructureShape.new(name: 'OmniSloSummary')
    OmniSloSummaryList = Shapes::ListShape.new(name: 'OmniSloSummaryList')
    OperationDetails = Shapes::MapShape.new(name: 'OperationDetails')
    OperationIdentifierKey = Shapes::StringShape.new(name: 'OperationIdentifierKey')
    OperationIdentifierSet = Shapes::MapShape.new(name: 'OperationIdentifierSet')
    OperationIdentifierSets = Shapes::ListShape.new(name: 'OperationIdentifierSets')
    OperationIdentifierValue = Shapes::StringShape.new(name: 'OperationIdentifierValue')
    OperationName = Shapes::StringShape.new(name: 'OperationName')
    OrganizationAccessGrant = Shapes::StructureShape.new(name: 'OrganizationAccessGrant')
    OrganizationAccessGrantNameString = Shapes::StringShape.new(name: 'OrganizationAccessGrantNameString')
    OrganizationAccessGrantPrincipal = Shapes::StructureShape.new(name: 'OrganizationAccessGrantPrincipal')
    OrganizationAccessGrantSummary = Shapes::StructureShape.new(name: 'OrganizationAccessGrantSummary')
    OrganizationAccessGrantSummaryList = Shapes::ListShape.new(name: 'OrganizationAccessGrantSummaryList')
    OrganizationAccessGrantSummaryNameString = Shapes::StringShape.new(name: 'OrganizationAccessGrantSummaryNameString')
    OrganizationCredentialType = Shapes::StringShape.new(name: 'OrganizationCredentialType')
    OrganizationDomain = Shapes::StructureShape.new(name: 'OrganizationDomain')
    OrganizationDomainNameString = Shapes::StringShape.new(name: 'OrganizationDomainNameString')
    OrganizationGrantPermission = Shapes::StringShape.new(name: 'OrganizationGrantPermission')
    OrganizationGrantPrincipalType = Shapes::StringShape.new(name: 'OrganizationGrantPrincipalType')
    OrganizationPrincipalId = Shapes::StringShape.new(name: 'OrganizationPrincipalId')
    PaginationToken = Shapes::StringShape.new(name: 'PaginationToken')
    PartialResults = Shapes::StructureShape.new(name: 'PartialResults')
    PassLabelList = Shapes::ListShape.new(name: 'PassLabelList')
    PolicyTooLargeException = Shapes::StructureShape.new(name: 'PolicyTooLargeException')
    PrincipalId = Shapes::StringShape.new(name: 'PrincipalId')
    PrincipalSearchResult = Shapes::StructureShape.new(name: 'PrincipalSearchResult')
    PrincipalSearchResultList = Shapes::ListShape.new(name: 'PrincipalSearchResultList')
    PrincipalType = Shapes::StringShape.new(name: 'PrincipalType')
    ProducerKind = Shapes::StringShape.new(name: 'ProducerKind')
    ProfileId = Shapes::StringShape.new(name: 'ProfileId')
    ProfileMetadata = Shapes::StructureShape.new(name: 'ProfileMetadata')
    ProfileMetadataAttributeMap = Shapes::MapShape.new(name: 'ProfileMetadataAttributeMap')
    ProfileMetadataAttributeName = Shapes::StringShape.new(name: 'ProfileMetadataAttributeName')
    ProfileMetadataAttributeValue = Shapes::StringShape.new(name: 'ProfileMetadataAttributeValue')
    ProfileMetadataList = Shapes::ListShape.new(name: 'ProfileMetadataList')
    ProvisioningRole = Shapes::StructureShape.new(name: 'ProvisioningRole')
    PutExperimentRunResultsInput = Shapes::StructureShape.new(name: 'PutExperimentRunResultsInput')
    PutExperimentRunResultsOutput = Shapes::StructureShape.new(name: 'PutExperimentRunResultsOutput')
    PutIntelligenceConfigurationInput = Shapes::StructureShape.new(name: 'PutIntelligenceConfigurationInput')
    PutIntelligenceConfigurationOutput = Shapes::StructureShape.new(name: 'PutIntelligenceConfigurationOutput')
    QueryLanguage = Shapes::StringShape.new(name: 'QueryLanguage')
    QueryStatistics = Shapes::StructureShape.new(name: 'QueryStatistics')
    QueryStatus = Shapes::StringShape.new(name: 'QueryStatus')
    RatingScale = Shapes::StringShape.new(name: 'RatingScale')
    RegionName = Shapes::StringShape.new(name: 'RegionName')
    RelatedChange = Shapes::StructureShape.new(name: 'RelatedChange')
    RelatedChangeId = Shapes::StringShape.new(name: 'RelatedChangeId')
    RelatedChangeList = Shapes::ListShape.new(name: 'RelatedChangeList')
    RelatedChangeSource = Shapes::StringShape.new(name: 'RelatedChangeSource')
    RelatedChangeSummary = Shapes::StringShape.new(name: 'RelatedChangeSummary')
    RelatedChangeType = Shapes::StringShape.new(name: 'RelatedChangeType')
    ReportedRunInfo = Shapes::StructureShape.new(name: 'ReportedRunInfo')
    RequestTemplate = Shapes::StringShape.new(name: 'RequestTemplate')
    ResourceArnList = Shapes::ListShape.new(name: 'ResourceArnList')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceScope = Shapes::StructureShape.new(name: 'ResourceScope')
    ResourceScopeList = Shapes::ListShape.new(name: 'ResourceScopeList')
    ResourceScopeTagMap = Shapes::MapShape.new(name: 'ResourceScopeTagMap')
    Row = Shapes::MapShape.new(name: 'Row')
    RowList = Shapes::ListShape.new(name: 'RowList')
    RowScope = Shapes::StructureShape.new(name: 'RowScope')
    RowScopeFieldString = Shapes::StringShape.new(name: 'RowScopeFieldString')
    RowScopeGroup = Shapes::ListShape.new(name: 'RowScopeGroup')
    RowScopeGroupList = Shapes::ListShape.new(name: 'RowScopeGroupList')
    RowScopeOperator = Shapes::StringShape.new(name: 'RowScopeOperator')
    RowScopeValue = Shapes::StringShape.new(name: 'RowScopeValue')
    RowScopeValueList = Shapes::ListShape.new(name: 'RowScopeValueList')
    Rule = Shapes::UnionShape.new(name: 'Rule')
    RuleSource = Shapes::StringShape.new(name: 'RuleSource')
    RuleThreshold = Shapes::UnionShape.new(name: 'RuleThreshold')
    RunGate = Shapes::StructureShape.new(name: 'RunGate')
    RunGateList = Shapes::ListShape.new(name: 'RunGateList')
    RunMetadataMap = Shapes::MapShape.new(name: 'RunMetadataMap')
    RunMetadataMapKeyString = Shapes::StringShape.new(name: 'RunMetadataMapKeyString')
    RunMetadataValue = Shapes::StringShape.new(name: 'RunMetadataValue')
    RunMetric = Shapes::UnionShape.new(name: 'RunMetric')
    RunRole = Shapes::StringShape.new(name: 'RunRole')
    RunTraceStats = Shapes::StructureShape.new(name: 'RunTraceStats')
    RunTraceStatsCasesReadInteger = Shapes::IntegerShape.new(name: 'RunTraceStatsCasesReadInteger')
    RunTraceStatsCasesWithSpansInteger = Shapes::IntegerShape.new(name: 'RunTraceStatsCasesWithSpansInteger')
    Scope = Shapes::StringShape.new(name: 'Scope')
    ScopedActionName = Shapes::StringShape.new(name: 'ScopedActionName')
    ScopedActionNameList = Shapes::ListShape.new(name: 'ScopedActionNameList')
    ScopedActions = Shapes::StructureShape.new(name: 'ScopedActions')
    ScopedActionsList = Shapes::ListShape.new(name: 'ScopedActionsList')
    ScoreDirection = Shapes::StringShape.new(name: 'ScoreDirection')
    ScoringError = Shapes::StructureShape.new(name: 'ScoringError')
    ScoringErrorCode = Shapes::StringShape.new(name: 'ScoringErrorCode')
    SearchPrincipalsInput = Shapes::StructureShape.new(name: 'SearchPrincipalsInput')
    SearchPrincipalsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'SearchPrincipalsInputMaxResultsInteger')
    SearchPrincipalsInputSearchQueryString = Shapes::StringShape.new(name: 'SearchPrincipalsInputSearchQueryString')
    SearchPrincipalsNextToken = Shapes::StringShape.new(name: 'SearchPrincipalsNextToken')
    SearchPrincipalsOutput = Shapes::StructureShape.new(name: 'SearchPrincipalsOutput')
    SecretAccessKey = Shapes::StringShape.new(name: 'SecretAccessKey')
    SensitiveString = Shapes::StringShape.new(name: 'SensitiveString')
    ServiceName = Shapes::StringShape.new(name: 'ServiceName')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SessionSummary = Shapes::StructureShape.new(name: 'SessionSummary')
    SessionSummaryList = Shapes::ListShape.new(name: 'SessionSummaryList')
    SessionSummarySessionNameString = Shapes::StringShape.new(name: 'SessionSummarySessionNameString')
    SessionToken = Shapes::StringShape.new(name: 'SessionToken')
    Severity = Shapes::StringShape.new(name: 'Severity')
    Signal = Shapes::StringShape.new(name: 'Signal')
    SignalSet = Shapes::ListShape.new(name: 'SignalSet')
    SignalType = Shapes::StringShape.new(name: 'SignalType')
    SignalTypeList = Shapes::ListShape.new(name: 'SignalTypeList')
    Sli = Shapes::UnionShape.new(name: 'Sli')
    SliEvents = Shapes::StructureShape.new(name: 'SliEvents')
    SliPeriodCondition = Shapes::StructureShape.new(name: 'SliPeriodCondition')
    SliPeriods = Shapes::StructureShape.new(name: 'SliPeriods')
    SloAlertCondition = Shapes::UnionShape.new(name: 'SloAlertCondition')
    SloBudgetUnit = Shapes::StringShape.new(name: 'SloBudgetUnit')
    SloBurnRateCondition = Shapes::StructureShape.new(name: 'SloBurnRateCondition')
    SloBurnRateConditionShortWindowMinutesInteger = Shapes::IntegerShape.new(name: 'SloBurnRateConditionShortWindowMinutesInteger')
    SloBurnRateConditionWindowMinutesInteger = Shapes::IntegerShape.new(name: 'SloBurnRateConditionWindowMinutesInteger')
    SloCalendarUnit = Shapes::StringShape.new(name: 'SloCalendarUnit')
    SloCalendarWindow = Shapes::StructureShape.new(name: 'SloCalendarWindow')
    SloDescription = Shapes::StringShape.new(name: 'SloDescription')
    SloErrorBudget = Shapes::StructureShape.new(name: 'SloErrorBudget')
    SloErrorBudgetCondition = Shapes::StructureShape.new(name: 'SloErrorBudgetCondition')
    SloFilterCriteria = Shapes::StructureShape.new(name: 'SloFilterCriteria')
    SloId = Shapes::StringShape.new(name: 'SloId')
    SloIdFilterList = Shapes::ListShape.new(name: 'SloIdFilterList')
    SloName = Shapes::StringShape.new(name: 'SloName')
    SloNameFilterList = Shapes::ListShape.new(name: 'SloNameFilterList')
    SloNoDataReason = Shapes::StringShape.new(name: 'SloNoDataReason')
    SloObjective = Shapes::StructureShape.new(name: 'SloObjective')
    SloReport = Shapes::StructureShape.new(name: 'SloReport')
    SloReportAttainmentDouble = Shapes::FloatShape.new(name: 'SloReportAttainmentDouble')
    SloReportBurnRate = Shapes::StructureShape.new(name: 'SloReportBurnRate')
    SloReportBurnRateInput = Shapes::StructureShape.new(name: 'SloReportBurnRateInput')
    SloReportBurnRateInputWindowMinutesInteger = Shapes::IntegerShape.new(name: 'SloReportBurnRateInputWindowMinutesInteger')
    SloReportError = Shapes::StructureShape.new(name: 'SloReportError')
    SloReportErrorCode = Shapes::StringShape.new(name: 'SloReportErrorCode')
    SloReportErrorList = Shapes::ListShape.new(name: 'SloReportErrorList')
    SloReportIdList = Shapes::ListShape.new(name: 'SloReportIdList')
    SloReportList = Shapes::ListShape.new(name: 'SloReportList')
    SloReportState = Shapes::StructureShape.new(name: 'SloReportState')
    SloRollingWindow = Shapes::StructureShape.new(name: 'SloRollingWindow')
    SloRule = Shapes::StructureShape.new(name: 'SloRule')
    SloServiceAttributeValue = Shapes::StringShape.new(name: 'SloServiceAttributeValue')
    SloServiceAttributes = Shapes::StructureShape.new(name: 'SloServiceAttributes')
    SloSortField = Shapes::StringShape.new(name: 'SloSortField')
    SloSortOrder = Shapes::StringShape.new(name: 'SloSortOrder')
    SloState = Shapes::StringShape.new(name: 'SloState')
    SloStateInfo = Shapes::StructureShape.new(name: 'SloStateInfo')
    SloStateList = Shapes::ListShape.new(name: 'SloStateList')
    SloStateTransitionMeasurement = Shapes::StructureShape.new(name: 'SloStateTransitionMeasurement')
    SloTimeWindow = Shapes::UnionShape.new(name: 'SloTimeWindow')
    SloWeekDay = Shapes::StringShape.new(name: 'SloWeekDay')
    Source = Shapes::StringShape.new(name: 'Source')
    SourceAccountIdList = Shapes::ListShape.new(name: 'SourceAccountIdList')
    SourceSet = Shapes::ListShape.new(name: 'SourceSet')
    Space = Shapes::StructureShape.new(name: 'Space')
    SpaceCredentialRequestContext = Shapes::StructureShape.new(name: 'SpaceCredentialRequestContext')
    SpaceDataAccessRole = Shapes::StructureShape.new(name: 'SpaceDataAccessRole')
    SpaceDataAccessRoleConfiguration = Shapes::StructureShape.new(name: 'SpaceDataAccessRoleConfiguration')
    SpaceDataAccessRoleManagedPolicy = Shapes::StringShape.new(name: 'SpaceDataAccessRoleManagedPolicy')
    SpaceDataAccessRoleManagedPolicyList = Shapes::ListShape.new(name: 'SpaceDataAccessRoleManagedPolicyList')
    SpaceId = Shapes::StringShape.new(name: 'SpaceId')
    SpaceIdentityCenterConfiguration = Shapes::StructureShape.new(name: 'SpaceIdentityCenterConfiguration')
    SpaceStatus = Shapes::StringShape.new(name: 'SpaceStatus')
    SpaceSummary = Shapes::StructureShape.new(name: 'SpaceSummary')
    SpaceSummaryList = Shapes::ListShape.new(name: 'SpaceSummaryList')
    StartExperimentRunInput = Shapes::StructureShape.new(name: 'StartExperimentRunInput')
    StartExperimentRunOutput = Shapes::StructureShape.new(name: 'StartExperimentRunOutput')
    StartTelemetryQueryRequest = Shapes::StructureShape.new(name: 'StartTelemetryQueryRequest')
    StartTelemetryQueryRequestQueryStringString = Shapes::StringShape.new(name: 'StartTelemetryQueryRequestQueryStringString')
    StartTelemetryQueryRequestSessionIdString = Shapes::StringShape.new(name: 'StartTelemetryQueryRequestSessionIdString')
    StartTelemetryQueryResponse = Shapes::StructureShape.new(name: 'StartTelemetryQueryResponse')
    StartTelemetryQueryResponseQueryIdString = Shapes::StringShape.new(name: 'StartTelemetryQueryResponseQueryIdString')
    StartTelemetryQueryResponseSessionIdString = Shapes::StringShape.new(name: 'StartTelemetryQueryResponseSessionIdString')
    StartTelemetryQuerySessionRequest = Shapes::StructureShape.new(name: 'StartTelemetryQuerySessionRequest')
    StartTelemetryQuerySessionRequestSessionNameString = Shapes::StringShape.new(name: 'StartTelemetryQuerySessionRequestSessionNameString')
    StartTelemetryQuerySessionResponse = Shapes::StructureShape.new(name: 'StartTelemetryQuerySessionResponse')
    StartTelemetryQuerySessionResponseSessionIdString = Shapes::StringShape.new(name: 'StartTelemetryQuerySessionResponseSessionIdString')
    StopExperimentRunInput = Shapes::StructureShape.new(name: 'StopExperimentRunInput')
    StopExperimentRunOutput = Shapes::StructureShape.new(name: 'StopExperimentRunOutput')
    StopTelemetryQueryRequest = Shapes::StructureShape.new(name: 'StopTelemetryQueryRequest')
    StopTelemetryQueryRequestQueryIdString = Shapes::StringShape.new(name: 'StopTelemetryQueryRequestQueryIdString')
    StopTelemetryQueryResponse = Shapes::StructureShape.new(name: 'StopTelemetryQueryResponse')
    StopTelemetryQuerySessionRequest = Shapes::StructureShape.new(name: 'StopTelemetryQuerySessionRequest')
    StopTelemetryQuerySessionRequestSessionIdString = Shapes::StringShape.new(name: 'StopTelemetryQuerySessionRequestSessionIdString')
    StopTelemetryQuerySessionResponse = Shapes::StructureShape.new(name: 'StopTelemetryQuerySessionResponse')
    String = Shapes::StringShape.new(name: 'String')
    StringList = Shapes::ListShape.new(name: 'StringList')
    StringMap = Shapes::MapShape.new(name: 'StringMap')
    StringMapKeyString = Shapes::StringShape.new(name: 'StringMapKeyString')
    StringMapValueString = Shapes::StringShape.new(name: 'StringMapValueString')
    StringSet = Shapes::ListShape.new(name: 'StringSet')
    SubmitFeedbackInput = Shapes::StructureShape.new(name: 'SubmitFeedbackInput')
    SubmitFeedbackOutput = Shapes::StructureShape.new(name: 'SubmitFeedbackOutput')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TargetConfig = Shapes::UnionShape.new(name: 'TargetConfig')
    TargetDefinition = Shapes::UnionShape.new(name: 'TargetDefinition')
    TelemetryRule = Shapes::StructureShape.new(name: 'TelemetryRule')
    TelemetrySample = Shapes::StructureShape.new(name: 'TelemetrySample')
    TelemetrySampleList = Shapes::ListShape.new(name: 'TelemetrySampleList')
    TelemetrySampleText = Shapes::StringShape.new(name: 'TelemetrySampleText')
    TelemetryType = Shapes::StringShape.new(name: 'TelemetryType')
    ThresholdMode = Shapes::StringShape.new(name: 'ThresholdMode')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    ToolName = Shapes::StringShape.new(name: 'ToolName')
    ToolNameList = Shapes::ListShape.new(name: 'ToolNameList')
    TopContributor = Shapes::StructureShape.new(name: 'TopContributor')
    TopContributorList = Shapes::ListShape.new(name: 'TopContributorList')
    TopContributorShareDouble = Shapes::FloatShape.new(name: 'TopContributorShareDouble')
    TraceAttributeName = Shapes::StringShape.new(name: 'TraceAttributeName')
    TraceAttributeStats = Shapes::StructureShape.new(name: 'TraceAttributeStats')
    TraceAttributeStatsDistinctInteger = Shapes::IntegerShape.new(name: 'TraceAttributeStatsDistinctInteger')
    TraceAttributeStatsList = Shapes::ListShape.new(name: 'TraceAttributeStatsList')
    TraceAttributeStatsValuesHashString = Shapes::StringShape.new(name: 'TraceAttributeStatsValuesHashString')
    TraceAttributeStatsVersionInteger = Shapes::IntegerShape.new(name: 'TraceAttributeStatsVersionInteger')
    TraceAttributeValue = Shapes::StructureShape.new(name: 'TraceAttributeValue')
    TraceAttributeValueCasesInteger = Shapes::IntegerShape.new(name: 'TraceAttributeValueCasesInteger')
    TraceAttributeValueList = Shapes::ListShape.new(name: 'TraceAttributeValueList')
    TraceAttributeValueValueString = Shapes::StringShape.new(name: 'TraceAttributeValueValueString')
    TraceEvidenceDetails = Shapes::StructureShape.new(name: 'TraceEvidenceDetails')
    TraceEvidenceDetailsAlarmedToolsOmittedInteger = Shapes::IntegerShape.new(name: 'TraceEvidenceDetailsAlarmedToolsOmittedInteger')
    TraceEvidenceDetailsErrorCountInteger = Shapes::IntegerShape.new(name: 'TraceEvidenceDetailsErrorCountInteger')
    TraceLogGroupList = Shapes::ListShape.new(name: 'TraceLogGroupList')
    TraceMetadata = Shapes::StructureShape.new(name: 'TraceMetadata')
    TraceMetadataAttributeMap = Shapes::MapShape.new(name: 'TraceMetadataAttributeMap')
    TraceMetadataList = Shapes::ListShape.new(name: 'TraceMetadataList')
    TraceMetricName = Shapes::StringShape.new(name: 'TraceMetricName')
    TraceMetricStats = Shapes::StructureShape.new(name: 'TraceMetricStats')
    TraceMetricStatsCountInteger = Shapes::IntegerShape.new(name: 'TraceMetricStatsCountInteger')
    TraceMetricStatsList = Shapes::ListShape.new(name: 'TraceMetricStatsList')
    TraceMetricStatsVersionInteger = Shapes::IntegerShape.new(name: 'TraceMetricStatsVersionInteger')
    TraceStatsStatus = Shapes::StringShape.new(name: 'TraceStatsStatus')
    TraceStatsStatusReason = Shapes::StringShape.new(name: 'TraceStatsStatusReason')
    TruncatedField = Shapes::StringShape.new(name: 'TruncatedField')
    TruncatedFieldList = Shapes::ListShape.new(name: 'TruncatedFieldList')
    Unit = Shapes::StructureShape.new(name: 'Unit')
    UpdateAccessProfileInput = Shapes::StructureShape.new(name: 'UpdateAccessProfileInput')
    UpdateAccessProfileInputDescriptionString = Shapes::StringShape.new(name: 'UpdateAccessProfileInputDescriptionString')
    UpdateAccessProfileOutput = Shapes::StructureShape.new(name: 'UpdateAccessProfileOutput')
    UpdateAlertInput = Shapes::StructureShape.new(name: 'UpdateAlertInput')
    UpdateAlertInputDescriptionString = Shapes::StringShape.new(name: 'UpdateAlertInputDescriptionString')
    UpdateAlertInputNameString = Shapes::StringShape.new(name: 'UpdateAlertInputNameString')
    UpdateAlertOutput = Shapes::StructureShape.new(name: 'UpdateAlertOutput')
    UpdateDomainForOrganizationInput = Shapes::StructureShape.new(name: 'UpdateDomainForOrganizationInput')
    UpdateDomainForOrganizationInputNameString = Shapes::StringShape.new(name: 'UpdateDomainForOrganizationInputNameString')
    UpdateDomainForOrganizationOutput = Shapes::StructureShape.new(name: 'UpdateDomainForOrganizationOutput')
    UpdateDomainInput = Shapes::StructureShape.new(name: 'UpdateDomainInput')
    UpdateDomainInputNameString = Shapes::StringShape.new(name: 'UpdateDomainInputNameString')
    UpdateDomainOutput = Shapes::StructureShape.new(name: 'UpdateDomainOutput')
    UpdateExperimentInput = Shapes::StructureShape.new(name: 'UpdateExperimentInput')
    UpdateExperimentOutput = Shapes::StructureShape.new(name: 'UpdateExperimentOutput')
    UpdateIntegrationInput = Shapes::StructureShape.new(name: 'UpdateIntegrationInput')
    UpdateIntegrationOutput = Shapes::StructureShape.new(name: 'UpdateIntegrationOutput')
    UpdateLookupRequest = Shapes::StructureShape.new(name: 'UpdateLookupRequest')
    UpdateLookupResponse = Shapes::StructureShape.new(name: 'UpdateLookupResponse')
    UpdateOmniDashboardInput = Shapes::StructureShape.new(name: 'UpdateOmniDashboardInput')
    UpdateOmniDashboardInputBodyString = Shapes::StringShape.new(name: 'UpdateOmniDashboardInputBodyString')
    UpdateOmniDashboardInputDescriptionString = Shapes::StringShape.new(name: 'UpdateOmniDashboardInputDescriptionString')
    UpdateOmniDashboardInputNameString = Shapes::StringShape.new(name: 'UpdateOmniDashboardInputNameString')
    UpdateOmniDashboardOutput = Shapes::StructureShape.new(name: 'UpdateOmniDashboardOutput')
    UpdateOmniSloInput = Shapes::StructureShape.new(name: 'UpdateOmniSloInput')
    UpdateOmniSloOutput = Shapes::StructureShape.new(name: 'UpdateOmniSloOutput')
    UpdateSpaceInput = Shapes::StructureShape.new(name: 'UpdateSpaceInput')
    UpdateSpaceInputNameString = Shapes::StringShape.new(name: 'UpdateSpaceInputNameString')
    UpdateSpaceOutput = Shapes::StructureShape.new(name: 'UpdateSpaceOutput')
    UpdateViewRequest = Shapes::StructureShape.new(name: 'UpdateViewRequest')
    UpdateViewResponse = Shapes::StructureShape.new(name: 'UpdateViewResponse')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    Verdict = Shapes::StringShape.new(name: 'Verdict')
    VerdictCheck = Shapes::StructureShape.new(name: 'VerdictCheck')
    VerdictCheckList = Shapes::ListShape.new(name: 'VerdictCheckList')
    VerdictReasonCode = Shapes::StringShape.new(name: 'VerdictReasonCode')
    ViewDefinition = Shapes::StringShape.new(name: 'ViewDefinition')
    ViewDescription = Shapes::StringShape.new(name: 'ViewDescription')
    ViewName = Shapes::StringShape.new(name: 'ViewName')
    ViewSummary = Shapes::StructureShape.new(name: 'ViewSummary')
    ViewSummaryList = Shapes::ListShape.new(name: 'ViewSummaryList')
    ViewType = Shapes::StringShape.new(name: 'ViewType')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.add_member(:error_code, Shapes::ShapeRef.new(shape: String, location_name: "errorCode"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AccessGrant.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    AccessGrant.add_member(:grant_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "grantArn"))
    AccessGrant.add_member(:name, Shapes::ShapeRef.new(shape: AccessGrantNameString, location_name: "name"))
    AccessGrant.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    AccessGrant.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    AccessGrant.add_member(:principal, Shapes::ShapeRef.new(shape: AccessGrantPrincipal, required: true, location_name: "principal"))
    AccessGrant.add_member(:permission, Shapes::ShapeRef.new(shape: AccessGrantPermission, required: true, location_name: "permission"))
    AccessGrant.add_member(:grant_type, Shapes::ShapeRef.new(shape: AccessGrantType, required: true, location_name: "grantType"))
    AccessGrant.add_member(:created_by, Shapes::ShapeRef.new(shape: String, required: true, location_name: "createdBy"))
    AccessGrant.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    AccessGrant.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    AccessGrant.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    AccessGrant.add_member(:scoped_actions, Shapes::ShapeRef.new(shape: ScopedActionsList, location_name: "scopedActions"))
    AccessGrant.struct_class = Types::AccessGrant

    AccessGrantPrincipal.add_member(:principal_type, Shapes::ShapeRef.new(shape: AccessGrantPrincipalType, required: true, location_name: "principalType"))
    AccessGrantPrincipal.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, location_name: "principalId"))
    AccessGrantPrincipal.add_member(:principal_attributes, Shapes::ShapeRef.new(shape: AccessGrantPrincipalAttributeList, location_name: "principalAttributes"))
    AccessGrantPrincipal.struct_class = Types::AccessGrantPrincipal

    AccessGrantPrincipalAttribute.add_member(:key, Shapes::ShapeRef.new(shape: AccessGrantPrincipalAttributeKeyString, required: true, location_name: "key"))
    AccessGrantPrincipalAttribute.add_member(:value, Shapes::ShapeRef.new(shape: AccessGrantPrincipalAttributeValueString, required: true, location_name: "value"))
    AccessGrantPrincipalAttribute.struct_class = Types::AccessGrantPrincipalAttribute

    AccessGrantPrincipalAttributeList.member = Shapes::ShapeRef.new(shape: AccessGrantPrincipalAttribute)

    AccessGrantSummary.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    AccessGrantSummary.add_member(:grant_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "grantArn"))
    AccessGrantSummary.add_member(:name, Shapes::ShapeRef.new(shape: AccessGrantSummaryNameString, location_name: "name"))
    AccessGrantSummary.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    AccessGrantSummary.add_member(:principal, Shapes::ShapeRef.new(shape: AccessGrantPrincipal, required: true, location_name: "principal"))
    AccessGrantSummary.add_member(:permission, Shapes::ShapeRef.new(shape: AccessGrantPermission, required: true, location_name: "permission"))
    AccessGrantSummary.add_member(:grant_type, Shapes::ShapeRef.new(shape: AccessGrantType, required: true, location_name: "grantType"))
    AccessGrantSummary.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    AccessGrantSummary.struct_class = Types::AccessGrantSummary

    AccessGrantSummaryList.member = Shapes::ShapeRef.new(shape: AccessGrantSummary)

    AccessProfile.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, required: true, location_name: "profileId"))
    AccessProfile.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    AccessProfile.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    AccessProfile.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    AccessProfile.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    AccessProfile.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    AccessProfile.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    AccessProfile.add_member(:assume_status, Shapes::ShapeRef.new(shape: AssumeStatus, location_name: "assumeStatus"))
    AccessProfile.add_member(:profile_type, Shapes::ShapeRef.new(shape: AccessProfileType, location_name: "profileType"))
    AccessProfile.struct_class = Types::AccessProfile

    AccessProfileSummary.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, required: true, location_name: "profileId"))
    AccessProfileSummary.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    AccessProfileSummary.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    AccessProfileSummary.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    AccessProfileSummary.add_member(:profile_type, Shapes::ShapeRef.new(shape: AccessProfileType, location_name: "profileType"))
    AccessProfileSummary.struct_class = Types::AccessProfileSummary

    AccessProfileSummaryList.member = Shapes::ShapeRef.new(shape: AccessProfileSummary)

    AgentCoreEvaluationRole.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    AgentCoreEvaluationRole.struct_class = Types::AgentCoreEvaluationRole

    AgentCoreEvaluationRoleConfiguration.struct_class = Types::AgentCoreEvaluationRoleConfiguration

    AgentCoreRuntimeDefinition.add_member(:runtime_arn, Shapes::ShapeRef.new(shape: AgentCoreRuntimeDefinitionRuntimeArnString, required: true, location_name: "runtimeArn"))
    AgentCoreRuntimeDefinition.struct_class = Types::AgentCoreRuntimeDefinition

    AgentCoreRuntimeTarget.add_member(:endpoint_arn, Shapes::ShapeRef.new(shape: AgentCoreRuntimeTargetEndpointArnString, required: true, location_name: "endpointArn"))
    AgentCoreRuntimeTarget.add_member(:request_template, Shapes::ShapeRef.new(shape: RequestTemplate, location_name: "requestTemplate"))
    AgentCoreRuntimeTarget.add_member(:version, Shapes::ShapeRef.new(shape: AgentCoreRuntimeTargetVersionString, location_name: "version"))
    AgentCoreRuntimeTarget.struct_class = Types::AgentCoreRuntimeTarget

    Alert.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    Alert.add_member(:alert_id, Shapes::ShapeRef.new(shape: AlertId, location_name: "alertId"))
    Alert.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    Alert.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    Alert.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, location_name: "spaceId"))
    Alert.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, location_name: "profileId"))
    Alert.add_member(:rule, Shapes::ShapeRef.new(shape: Rule, required: true, location_name: "rule"))
    Alert.add_member(:notification_status, Shapes::ShapeRef.new(shape: NotificationStatus, location_name: "notificationStatus"))
    Alert.add_member(:state, Shapes::ShapeRef.new(shape: AlertStateInfo, location_name: "state"))
    Alert.add_member(:notification_rules, Shapes::ShapeRef.new(shape: NotificationRuleList, location_name: "notificationRules"))
    Alert.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    Alert.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    Alert.add_member(:alert_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "alertArn"))
    Alert.struct_class = Types::Alert

    AlertCondition.add_member(:threshold_mode, Shapes::ShapeRef.new(shape: ThresholdMode, location_name: "thresholdMode"))
    AlertCondition.add_member(:threshold_field, Shapes::ShapeRef.new(shape: AlertConditionThresholdFieldString, location_name: "thresholdField"))
    AlertCondition.add_member(:comparator, Shapes::ShapeRef.new(shape: Comparator, location_name: "comparator"))
    AlertCondition.add_member(:warning_threshold, Shapes::ShapeRef.new(shape: Double, location_name: "warningThreshold"))
    AlertCondition.add_member(:critical_threshold, Shapes::ShapeRef.new(shape: Double, location_name: "criticalThreshold"))
    AlertCondition.struct_class = Types::AlertCondition

    AlertEvaluation.add_member(:interval_seconds, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "intervalSeconds"))
    AlertEvaluation.add_member(:pending_duration_seconds, Shapes::ShapeRef.new(shape: Integer, location_name: "pendingDurationSeconds"))
    AlertEvaluation.add_member(:recovery_duration_seconds, Shapes::ShapeRef.new(shape: Integer, location_name: "recoveryDurationSeconds"))
    AlertEvaluation.struct_class = Types::AlertEvaluation

    AlertFilterCriteria.add_member(:names, Shapes::ShapeRef.new(shape: AlertNameFilterList, location_name: "names"))
    AlertFilterCriteria.add_member(:name_prefix, Shapes::ShapeRef.new(shape: AlertFilterCriteriaNamePrefixString, location_name: "namePrefix"))
    AlertFilterCriteria.add_member(:ids, Shapes::ShapeRef.new(shape: AlertIdFilterList, location_name: "ids"))
    AlertFilterCriteria.add_member(:state_value, Shapes::ShapeRef.new(shape: AlertStateList, location_name: "stateValue"))
    AlertFilterCriteria.add_member(:notifications_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "notificationsEnabled"))
    AlertFilterCriteria.add_member(:slo_ids, Shapes::ShapeRef.new(shape: SloIdFilterList, location_name: "sloIds"))
    AlertFilterCriteria.struct_class = Types::AlertFilterCriteria

    AlertIdFilterList.member = Shapes::ShapeRef.new(shape: AlertId)

    AlertNameFilterList.member = Shapes::ShapeRef.new(shape: AlertNameFilterListMemberString)

    AlertRuleQuery.add_member(:language, Shapes::ShapeRef.new(shape: QueryLanguage, required: true, location_name: "language"))
    AlertRuleQuery.add_member(:expression, Shapes::ShapeRef.new(shape: AlertRuleQueryExpressionString, required: true, location_name: "expression"))
    AlertRuleQuery.struct_class = Types::AlertRuleQuery

    AlertStateData.add_member(:threshold_breached, Shapes::ShapeRef.new(shape: Double, location_name: "thresholdBreached"))
    AlertStateData.struct_class = Types::AlertStateData

    AlertStateInfo.add_member(:value, Shapes::ShapeRef.new(shape: AlertState, required: true, location_name: "value"))
    AlertStateInfo.add_member(:transitioned_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "transitionedAt"))
    AlertStateInfo.add_member(:contributor_summary, Shapes::ShapeRef.new(shape: ContributorSummary, location_name: "contributorSummary"))
    AlertStateInfo.add_member(:data, Shapes::ShapeRef.new(shape: AlertStateData, location_name: "data"))
    AlertStateInfo.struct_class = Types::AlertStateInfo

    AlertStateList.member = Shapes::ShapeRef.new(shape: AlertState)

    AlertSummary.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    AlertSummary.add_member(:alert_id, Shapes::ShapeRef.new(shape: AlertId, location_name: "alertId"))
    AlertSummary.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, location_name: "spaceId"))
    AlertSummary.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, location_name: "sloId"))
    AlertSummary.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, location_name: "profileId"))
    AlertSummary.add_member(:notification_status, Shapes::ShapeRef.new(shape: NotificationStatus, location_name: "notificationStatus"))
    AlertSummary.add_member(:state, Shapes::ShapeRef.new(shape: AlertStateInfo, required: true, location_name: "state"))
    AlertSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    AlertSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    AlertSummary.add_member(:alert_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "alertArn"))
    AlertSummary.struct_class = Types::AlertSummary

    AlertSummaryList.member = Shapes::ShapeRef.new(shape: AlertSummary)

    Anomaly.add_member(:anomaly_id, Shapes::ShapeRef.new(shape: AnomalyId, required: true, location_name: "anomalyId"))
    Anomaly.add_member(:service, Shapes::ShapeRef.new(shape: ServiceName, required: true, location_name: "service"))
    Anomaly.add_member(:signal_type, Shapes::ShapeRef.new(shape: AnomalySignalType, required: true, location_name: "signalType"))
    Anomaly.add_member(:anomaly_type, Shapes::ShapeRef.new(shape: String, location_name: "anomalyType"))
    Anomaly.add_member(:severity, Shapes::ShapeRef.new(shape: Severity, location_name: "severity"))
    Anomaly.add_member(:description, Shapes::ShapeRef.new(shape: AnomalyDescription, location_name: "description"))
    Anomaly.add_member(:last_seen_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastSeenAt"))
    Anomaly.add_member(:first_seen_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "firstSeenAt"))
    Anomaly.add_member(:details, Shapes::ShapeRef.new(shape: AnomalyDetails, location_name: "details"))
    Anomaly.add_member(:title, Shapes::ShapeRef.new(shape: AnomalyDescription, location_name: "title"))
    Anomaly.add_member(:occurrence_count, Shapes::ShapeRef.new(shape: Integer, location_name: "occurrenceCount"))
    Anomaly.add_member(:source_account_id, Shapes::ShapeRef.new(shape: String, location_name: "sourceAccountId"))
    Anomaly.add_member(:source_region, Shapes::ShapeRef.new(shape: String, location_name: "sourceRegion"))
    Anomaly.add_member(:node_id, Shapes::ShapeRef.new(shape: String, location_name: "nodeId"))
    Anomaly.add_member(:node_type, Shapes::ShapeRef.new(shape: NodeType, location_name: "nodeType"))
    Anomaly.add_member(:cloud_provider, Shapes::ShapeRef.new(shape: String, location_name: "cloudProvider"))
    Anomaly.add_member(:evidence_samples, Shapes::ShapeRef.new(shape: EvidenceList, location_name: "evidenceSamples"))
    Anomaly.struct_class = Types::Anomaly

    AnomalyDetails.key = Shapes::ShapeRef.new(shape: String)
    AnomalyDetails.value = Shapes::ShapeRef.new(shape: String)

    AnomalyIdList.member = Shapes::ShapeRef.new(shape: AnomalyId)

    AnomalyList.member = Shapes::ShapeRef.new(shape: Anomaly)

    AnomalySignalTypeList.member = Shapes::ShapeRef.new(shape: AnomalySignalType)

    ApiKeyCredential.add_member(:api_key_value, Shapes::ShapeRef.new(shape: ApiKeyCredentialApiKeyValueString, required: true, location_name: "apiKeyValue"))
    ApiKeyCredential.struct_class = Types::ApiKeyCredential

    AutoInvestigationEntry.add_member(:integration_arn, Shapes::ShapeRef.new(shape: AutoInvestigationEntryIntegrationArnString, required: true, location_name: "integrationArn"))
    AutoInvestigationEntry.add_member(:minimum_severity, Shapes::ShapeRef.new(shape: ObservationSeverity, location_name: "minimumSeverity"))
    AutoInvestigationEntry.struct_class = Types::AutoInvestigationEntry

    AutoInvestigationEntryList.member = Shapes::ShapeRef.new(shape: AutoInvestigationEntry)

    AwsCredentials.add_member(:access_key_id, Shapes::ShapeRef.new(shape: AccessKeyId, required: true, location_name: "accessKeyId"))
    AwsCredentials.add_member(:secret_access_key, Shapes::ShapeRef.new(shape: SecretAccessKey, required: true, location_name: "secretAccessKey"))
    AwsCredentials.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionToken, required: true, location_name: "sessionToken"))
    AwsCredentials.add_member(:expiration, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "expiration"))
    AwsCredentials.struct_class = Types::AwsCredentials

    BatchEvaluationProgress.add_member(:batch_evaluation_arn, Shapes::ShapeRef.new(shape: BatchEvaluationProgressBatchEvaluationArnString, location_name: "batchEvaluationArn"))
    BatchEvaluationProgress.add_member(:total_sessions, Shapes::ShapeRef.new(shape: Integer, location_name: "totalSessions"))
    BatchEvaluationProgress.add_member(:sessions_completed, Shapes::ShapeRef.new(shape: Integer, location_name: "sessionsCompleted"))
    BatchEvaluationProgress.add_member(:sessions_in_progress, Shapes::ShapeRef.new(shape: Integer, location_name: "sessionsInProgress"))
    BatchEvaluationProgress.add_member(:sessions_failed, Shapes::ShapeRef.new(shape: Integer, location_name: "sessionsFailed"))
    BatchEvaluationProgress.add_member(:sessions_ignored, Shapes::ShapeRef.new(shape: Integer, location_name: "sessionsIgnored"))
    BatchEvaluationProgress.struct_class = Types::BatchEvaluationProgress

    BatchGetOmniSloReportInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    BatchGetOmniSloReportInput.add_member(:slo_ids, Shapes::ShapeRef.new(shape: SloReportIdList, required: true, location_name: "sloIds"))
    BatchGetOmniSloReportInput.add_member(:burn_rate, Shapes::ShapeRef.new(shape: SloReportBurnRateInput, location_name: "burnRate"))
    BatchGetOmniSloReportInput.struct_class = Types::BatchGetOmniSloReportInput

    BatchGetOmniSloReportOutput.add_member(:reports, Shapes::ShapeRef.new(shape: SloReportList, required: true, location_name: "reports"))
    BatchGetOmniSloReportOutput.add_member(:errors, Shapes::ShapeRef.new(shape: SloReportErrorList, required: true, location_name: "errors"))
    BatchGetOmniSloReportOutput.struct_class = Types::BatchGetOmniSloReportOutput

    CaseCriterion.add_member(:evaluator, Shapes::ShapeRef.new(shape: EvaluatorCriterion, location_name: "evaluator"))
    CaseCriterion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CaseCriterion.add_member_subclass(:evaluator, Types::CaseCriterion::Evaluator)
    CaseCriterion.add_member_subclass(:unknown, Types::CaseCriterion::Unknown)
    CaseCriterion.struct_class = Types::CaseCriterion

    CaseCriterionList.member = Shapes::ShapeRef.new(shape: CaseCriterion)

    CaseEvaluatorResult.add_member(:evaluator_id, Shapes::ShapeRef.new(shape: EvaluatorIdentifier, required: true, location_name: "evaluatorId"))
    CaseEvaluatorResult.add_member(:score, Shapes::ShapeRef.new(shape: Double, location_name: "score"))
    CaseEvaluatorResult.add_member(:label, Shapes::ShapeRef.new(shape: EvaluatorLabel, location_name: "label"))
    CaseEvaluatorResult.add_member(:explanation, Shapes::ShapeRef.new(shape: CaseText, location_name: "explanation"))
    CaseEvaluatorResult.add_member(:explanation_truncated, Shapes::ShapeRef.new(shape: Boolean, location_name: "explanationTruncated"))
    CaseEvaluatorResult.add_member(:error, Shapes::ShapeRef.new(shape: ScoringError, location_name: "error"))
    CaseEvaluatorResult.struct_class = Types::CaseEvaluatorResult

    CaseEvaluatorResultList.member = Shapes::ShapeRef.new(shape: CaseEvaluatorResult)

    CaseTurn.add_member(:trace_id, Shapes::ShapeRef.new(shape: ExperimentTraceId, location_name: "traceId"))
    CaseTurn.add_member(:input, Shapes::ShapeRef.new(shape: CaseText, location_name: "input"))
    CaseTurn.add_member(:output, Shapes::ShapeRef.new(shape: CaseText, location_name: "output"))
    CaseTurn.add_member(:truncated, Shapes::ShapeRef.new(shape: TruncatedFieldList, location_name: "truncated"))
    CaseTurn.struct_class = Types::CaseTurn

    CaseTurnList.member = Shapes::ShapeRef.new(shape: CaseTurn)

    CaseWriteResult.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    CaseWriteResult.add_member(:status, Shapes::ShapeRef.new(shape: CaseStatus, required: true, location_name: "status"))
    CaseWriteResult.add_member(:status_reason, Shapes::ShapeRef.new(shape: CaseStatusReason, location_name: "statusReason"))
    CaseWriteResult.struct_class = Types::CaseWriteResult

    CaseWriteResultList.member = Shapes::ShapeRef.new(shape: CaseWriteResult)

    CompleteExperimentRunInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    CompleteExperimentRunInput.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    CompleteExperimentRunInput.struct_class = Types::CompleteExperimentRunInput

    CompleteExperimentRunOutput.add_member(:run, Shapes::ShapeRef.new(shape: ExperimentRunDetails, required: true, location_name: "run"))
    CompleteExperimentRunOutput.struct_class = Types::CompleteExperimentRunOutput

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.add_member(:conflict_type, Shapes::ShapeRef.new(shape: String, location_name: "conflictType"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ConflictException.add_member(:error_code, Shapes::ShapeRef.new(shape: String, location_name: "errorCode"))
    ConflictException.struct_class = Types::ConflictException

    ContextConditionsMap.key = Shapes::ShapeRef.new(shape: String)
    ContextConditionsMap.value = Shapes::ShapeRef.new(shape: StringList)

    ContextGraphAttributeMap.key = Shapes::ShapeRef.new(shape: String)
    ContextGraphAttributeMap.value = Shapes::ShapeRef.new(shape: String)

    ContributorSummary.add_member(:warning_count, Shapes::ShapeRef.new(shape: Integer, location_name: "warningCount"))
    ContributorSummary.add_member(:critical_count, Shapes::ShapeRef.new(shape: Integer, location_name: "criticalCount"))
    ContributorSummary.struct_class = Types::ContributorSummary

    ControlBound.add_member(:min_delta, Shapes::ShapeRef.new(shape: Double, required: true, location_name: "minDelta"))
    ControlBound.add_member(:mode, Shapes::ShapeRef.new(shape: DeltaMode, required: true, location_name: "mode"))
    ControlBound.struct_class = Types::ControlBound

    ControlSource.add_member(:target, Shapes::ShapeRef.new(shape: TargetConfig, location_name: "target"))
    ControlSource.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, location_name: "runId"))
    ControlSource.add_member(:latest_passed, Shapes::ShapeRef.new(shape: LatestPassedFilter, location_name: "latestPassed"))
    ControlSource.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ControlSource.add_member_subclass(:target, Types::ControlSource::Target)
    ControlSource.add_member_subclass(:run_id, Types::ControlSource::RunId)
    ControlSource.add_member_subclass(:latest_passed, Types::ControlSource::LatestPassed)
    ControlSource.add_member_subclass(:unknown, Types::ControlSource::Unknown)
    ControlSource.struct_class = Types::ControlSource

    CreateAccessGrantInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    CreateAccessGrantInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    CreateAccessGrantInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateAccessGrantInputNameString, required: true, location_name: "name"))
    CreateAccessGrantInput.add_member(:principal, Shapes::ShapeRef.new(shape: AccessGrantPrincipal, required: true, location_name: "principal"))
    CreateAccessGrantInput.add_member(:permission, Shapes::ShapeRef.new(shape: AccessGrantPermission, required: true, location_name: "permission"))
    CreateAccessGrantInput.add_member(:scoped_actions, Shapes::ShapeRef.new(shape: ScopedActionsList, location_name: "scopedActions"))
    CreateAccessGrantInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateAccessGrantInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateAccessGrantInput.struct_class = Types::CreateAccessGrantInput

    CreateAccessGrantOutput.add_member(:access_grant, Shapes::ShapeRef.new(shape: AccessGrant, required: true, location_name: "accessGrant"))
    CreateAccessGrantOutput.struct_class = Types::CreateAccessGrantOutput

    CreateAccessProfileInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    CreateAccessProfileInput.add_member(:name, Shapes::ShapeRef.new(shape: AccessProfileName, required: true, location_name: "name"))
    CreateAccessProfileInput.add_member(:description, Shapes::ShapeRef.new(shape: CreateAccessProfileInputDescriptionString, location_name: "description"))
    CreateAccessProfileInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateAccessProfileInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateAccessProfileInput.struct_class = Types::CreateAccessProfileInput

    CreateAccessProfileOutput.add_member(:access_profile, Shapes::ShapeRef.new(shape: AccessProfile, required: true, location_name: "accessProfile"))
    CreateAccessProfileOutput.struct_class = Types::CreateAccessProfileOutput

    CreateAlertInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    CreateAlertInput.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, required: true, location_name: "profileId"))
    CreateAlertInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateAlertInputNameString, required: true, location_name: "name"))
    CreateAlertInput.add_member(:description, Shapes::ShapeRef.new(shape: CreateAlertInputDescriptionString, location_name: "description"))
    CreateAlertInput.add_member(:rule, Shapes::ShapeRef.new(shape: Rule, required: true, location_name: "rule"))
    CreateAlertInput.add_member(:notifications_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "notificationsEnabled"))
    CreateAlertInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateAlertInput.add_member(:notification_rules, Shapes::ShapeRef.new(shape: NotificationRuleList, location_name: "notificationRules"))
    CreateAlertInput.add_member(:client_token, Shapes::ShapeRef.new(shape: CreateAlertInputClientTokenString, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateAlertInput.struct_class = Types::CreateAlertInput

    CreateAlertOutput.add_member(:alert_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "alertArn"))
    CreateAlertOutput.add_member(:alert, Shapes::ShapeRef.new(shape: Alert, required: true, location_name: "alert"))
    CreateAlertOutput.struct_class = Types::CreateAlertOutput

    CreateDomainAccessGrantForOrganizationInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    CreateDomainAccessGrantForOrganizationInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateDomainAccessGrantForOrganizationInputNameString, required: true, location_name: "name"))
    CreateDomainAccessGrantForOrganizationInput.add_member(:principal, Shapes::ShapeRef.new(shape: OrganizationAccessGrantPrincipal, required: true, location_name: "principal"))
    CreateDomainAccessGrantForOrganizationInput.add_member(:permission, Shapes::ShapeRef.new(shape: OrganizationGrantPermission, required: true, location_name: "permission"))
    CreateDomainAccessGrantForOrganizationInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateDomainAccessGrantForOrganizationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateDomainAccessGrantForOrganizationInput.struct_class = Types::CreateDomainAccessGrantForOrganizationInput

    CreateDomainAccessGrantForOrganizationOutput.add_member(:access_grant, Shapes::ShapeRef.new(shape: OrganizationAccessGrant, required: true, location_name: "accessGrant"))
    CreateDomainAccessGrantForOrganizationOutput.struct_class = Types::CreateDomainAccessGrantForOrganizationOutput

    CreateDomainForOrganizationInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateDomainForOrganizationInputNameString, required: true, location_name: "name"))
    CreateDomainForOrganizationInput.add_member(:identity_providers, Shapes::ShapeRef.new(shape: IdentityProviderList, required: true, location_name: "identityProviders"))
    CreateDomainForOrganizationInput.add_member(:identity_provider_configuration, Shapes::ShapeRef.new(shape: IdentityProviderConfiguration, location_name: "identityProviderConfiguration"))
    CreateDomainForOrganizationInput.add_member(:domain_access_role_arn, Shapes::ShapeRef.new(shape: IamRoleArn, required: true, location_name: "domainAccessRoleArn"))
    CreateDomainForOrganizationInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateDomainForOrganizationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateDomainForOrganizationInput.struct_class = Types::CreateDomainForOrganizationInput

    CreateDomainForOrganizationOutput.add_member(:organization_domain, Shapes::ShapeRef.new(shape: OrganizationDomain, required: true, location_name: "organizationDomain"))
    CreateDomainForOrganizationOutput.struct_class = Types::CreateDomainForOrganizationOutput

    CreateDomainInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateDomainInputNameString, required: true, location_name: "name"))
    CreateDomainInput.add_member(:identity_providers, Shapes::ShapeRef.new(shape: IdentityProviderList, required: true, location_name: "identityProviders"))
    CreateDomainInput.add_member(:identity_provider_configuration, Shapes::ShapeRef.new(shape: IdentityProviderConfiguration, location_name: "identityProviderConfiguration"))
    CreateDomainInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateDomainInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateDomainInput.struct_class = Types::CreateDomainInput

    CreateDomainOutput.add_member(:domain, Shapes::ShapeRef.new(shape: Domain, required: true, location_name: "domain"))
    CreateDomainOutput.struct_class = Types::CreateDomainOutput

    CreateExperimentInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateExperimentInput.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentName, location_name: "name"))
    CreateExperimentInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    CreateExperimentInput.add_member(:target, Shapes::ShapeRef.new(shape: ExperimentTarget, required: true, location_name: "target"))
    CreateExperimentInput.add_member(:experiment_type, Shapes::ShapeRef.new(shape: ExperimentType, required: true, location_name: "experimentType"))
    CreateExperimentInput.add_member(:experiment_config, Shapes::ShapeRef.new(shape: ExperimentConfig, required: true, location_name: "experimentConfig"))
    CreateExperimentInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateExperimentInput.struct_class = Types::CreateExperimentInput

    CreateExperimentOutput.add_member(:experiment, Shapes::ShapeRef.new(shape: ExperimentDetails, required: true, location_name: "experiment"))
    CreateExperimentOutput.struct_class = Types::CreateExperimentOutput

    CreateIntegrationInput.add_member(:integration_type, Shapes::ShapeRef.new(shape: IntegrationType, required: true, location_name: "integrationType"))
    CreateIntegrationInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateIntegrationInputNameString, required: true, location_name: "name"))
    CreateIntegrationInput.add_member(:credential, Shapes::ShapeRef.new(shape: IntegrationCredential, location_name: "credential"))
    CreateIntegrationInput.add_member(:integration_attributes, Shapes::ShapeRef.new(shape: CreateIntegrationInputIntegrationAttributesMap, location_name: "integrationAttributes"))
    CreateIntegrationInput.add_member(:role_arn, Shapes::ShapeRef.new(shape: String, location_name: "roleArn"))
    CreateIntegrationInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateIntegrationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: CreateIntegrationInputClientTokenString, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateIntegrationInput.struct_class = Types::CreateIntegrationInput

    CreateIntegrationInputIntegrationAttributesMap.key = Shapes::ShapeRef.new(shape: CreateIntegrationInputIntegrationAttributesMapKeyString)
    CreateIntegrationInputIntegrationAttributesMap.value = Shapes::ShapeRef.new(shape: CreateIntegrationInputIntegrationAttributesMapValueString)

    CreateIntegrationOutput.add_member(:integration, Shapes::ShapeRef.new(shape: Integration, required: true, location_name: "integration"))
    CreateIntegrationOutput.struct_class = Types::CreateIntegrationOutput

    CreateLookupRequest.add_member(:name, Shapes::ShapeRef.new(shape: LookupName, required: true, location_name: "name"))
    CreateLookupRequest.add_member(:description, Shapes::ShapeRef.new(shape: LookupDescription, location_name: "description"))
    CreateLookupRequest.add_member(:body, Shapes::ShapeRef.new(shape: LookupBody, location_name: "body"))
    CreateLookupRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: LookupQueryId, location_name: "queryId"))
    CreateLookupRequest.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, location_name: "kmsKeyArn"))
    CreateLookupRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateLookupRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateLookupRequest.struct_class = Types::CreateLookupRequest

    CreateLookupResponse.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    CreateLookupResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CreateLookupResponse.struct_class = Types::CreateLookupResponse

    CreateOmniDashboardInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    CreateOmniDashboardInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateOmniDashboardInputNameString, required: true, location_name: "name"))
    CreateOmniDashboardInput.add_member(:body, Shapes::ShapeRef.new(shape: CreateOmniDashboardInputBodyString, required: true, location_name: "body"))
    CreateOmniDashboardInput.add_member(:description, Shapes::ShapeRef.new(shape: CreateOmniDashboardInputDescriptionString, location_name: "description"))
    CreateOmniDashboardInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateOmniDashboardInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateOmniDashboardInput.struct_class = Types::CreateOmniDashboardInput

    CreateOmniDashboardOutput.add_member(:omni_dashboard, Shapes::ShapeRef.new(shape: OmniDashboard, required: true, location_name: "omniDashboard"))
    CreateOmniDashboardOutput.struct_class = Types::CreateOmniDashboardOutput

    CreateOmniSloInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    CreateOmniSloInput.add_member(:name, Shapes::ShapeRef.new(shape: SloName, required: true, location_name: "name"))
    CreateOmniSloInput.add_member(:description, Shapes::ShapeRef.new(shape: SloDescription, location_name: "description"))
    CreateOmniSloInput.add_member(:service_attributes, Shapes::ShapeRef.new(shape: SloServiceAttributes, required: true, location_name: "serviceAttributes"))
    CreateOmniSloInput.add_member(:sli, Shapes::ShapeRef.new(shape: Sli, required: true, location_name: "sli"))
    CreateOmniSloInput.add_member(:objective, Shapes::ShapeRef.new(shape: SloObjective, required: true, location_name: "objective"))
    CreateOmniSloInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateOmniSloInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateOmniSloInput.struct_class = Types::CreateOmniSloInput

    CreateOmniSloOutput.add_member(:slo, Shapes::ShapeRef.new(shape: OmniSlo, required: true, location_name: "slo"))
    CreateOmniSloOutput.struct_class = Types::CreateOmniSloOutput

    CreateOneTimeDeepLinkCodeInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    CreateOneTimeDeepLinkCodeInput.add_member(:ttl_seconds, Shapes::ShapeRef.new(shape: CreateOneTimeDeepLinkCodeInputTtlSecondsInteger, location_name: "ttlSeconds"))
    CreateOneTimeDeepLinkCodeInput.add_member(:redirect_url, Shapes::ShapeRef.new(shape: String, location_name: "redirectUrl"))
    CreateOneTimeDeepLinkCodeInput.struct_class = Types::CreateOneTimeDeepLinkCodeInput

    CreateOneTimeDeepLinkCodeOutput.add_member(:code, Shapes::ShapeRef.new(shape: DeepLinkCode, required: true, location_name: "code"))
    CreateOneTimeDeepLinkCodeOutput.add_member(:deep_link_url, Shapes::ShapeRef.new(shape: DeepLinkUrl, required: true, location_name: "deepLinkUrl"))
    CreateOneTimeDeepLinkCodeOutput.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "expiresAt"))
    CreateOneTimeDeepLinkCodeOutput.struct_class = Types::CreateOneTimeDeepLinkCodeOutput

    CreateProvisioningRolesForOrganizationInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    CreateProvisioningRolesForOrganizationInput.add_member(:target_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "targetAccountId"))
    CreateProvisioningRolesForOrganizationInput.add_member(:space_data_access_role_configuration, Shapes::ShapeRef.new(shape: SpaceDataAccessRoleConfiguration, location_name: "spaceDataAccessRoleConfiguration"))
    CreateProvisioningRolesForOrganizationInput.add_member(:agent_core_evaluation_role_configuration, Shapes::ShapeRef.new(shape: AgentCoreEvaluationRoleConfiguration, location_name: "agentCoreEvaluationRoleConfiguration"))
    CreateProvisioningRolesForOrganizationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateProvisioningRolesForOrganizationInput.struct_class = Types::CreateProvisioningRolesForOrganizationInput

    CreateProvisioningRolesForOrganizationOutput.add_member(:provisioning_role, Shapes::ShapeRef.new(shape: ProvisioningRole, required: true, location_name: "provisioningRole"))
    CreateProvisioningRolesForOrganizationOutput.add_member(:space_data_access_role, Shapes::ShapeRef.new(shape: SpaceDataAccessRole, required: true, location_name: "spaceDataAccessRole"))
    CreateProvisioningRolesForOrganizationOutput.add_member(:dataset_integration_role, Shapes::ShapeRef.new(shape: DatasetIntegrationRole, required: true, location_name: "datasetIntegrationRole"))
    CreateProvisioningRolesForOrganizationOutput.add_member(:agent_core_evaluation_role, Shapes::ShapeRef.new(shape: AgentCoreEvaluationRole, location_name: "agentCoreEvaluationRole"))
    CreateProvisioningRolesForOrganizationOutput.struct_class = Types::CreateProvisioningRolesForOrganizationOutput

    CreateSpaceInput.add_member(:name, Shapes::ShapeRef.new(shape: CreateSpaceInputNameString, required: true, location_name: "name"))
    CreateSpaceInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    CreateSpaceInput.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: SpaceIdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    CreateSpaceInput.add_member(:data_access_role_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "dataAccessRoleArn"))
    CreateSpaceInput.add_member(:agent_core_evaluation_role_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "agentCoreEvaluationRoleArn"))
    CreateSpaceInput.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    CreateSpaceInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateSpaceInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateSpaceInput.struct_class = Types::CreateSpaceInput

    CreateSpaceOutput.add_member(:space, Shapes::ShapeRef.new(shape: Space, required: true, location_name: "space"))
    CreateSpaceOutput.struct_class = Types::CreateSpaceOutput

    CreateViewRequest.add_member(:name, Shapes::ShapeRef.new(shape: ViewName, required: true, location_name: "name"))
    CreateViewRequest.add_member(:definition, Shapes::ShapeRef.new(shape: ViewDefinition, required: true, location_name: "definition"))
    CreateViewRequest.add_member(:description, Shapes::ShapeRef.new(shape: ViewDescription, location_name: "description"))
    CreateViewRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateViewRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: CreateViewRequestClientTokenString, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateViewRequest.struct_class = Types::CreateViewRequest

    CreateViewResponse.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    CreateViewResponse.add_member(:type, Shapes::ShapeRef.new(shape: ViewType, required: true, location_name: "type"))
    CreateViewResponse.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    CreateViewResponse.add_member(:definition, Shapes::ShapeRef.new(shape: String, required: true, location_name: "definition"))
    CreateViewResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CreateViewResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CreateViewResponse.add_member(:arn, Shapes::ShapeRef.new(shape: String, required: true, location_name: "arn"))
    CreateViewResponse.struct_class = Types::CreateViewResponse

    CustomTarget.add_member(:version, Shapes::ShapeRef.new(shape: CustomTargetVersionString, location_name: "version"))
    CustomTarget.add_member(:endpoint, Shapes::ShapeRef.new(shape: CustomTargetEndpointString, location_name: "endpoint"))
    CustomTarget.struct_class = Types::CustomTarget

    DataAccessActionList.member = Shapes::ShapeRef.new(shape: DataAccessActionName)

    DataAccessAuditContext.key = Shapes::ShapeRef.new(shape: DataAccessAuditContextKeyString)
    DataAccessAuditContext.value = Shapes::ShapeRef.new(shape: DataAccessAuditContextValueString)

    DataAccessTarget.add_member(:actions, Shapes::ShapeRef.new(shape: DataAccessActionList, required: true, location_name: "actions"))
    DataAccessTarget.struct_class = Types::DataAccessTarget

    DataAccessTargetList.member = Shapes::ShapeRef.new(shape: DataAccessTarget)

    DatasetExperimentConfig.add_member(:execution_role_arn, Shapes::ShapeRef.new(shape: ExecutionRoleArn, required: true, location_name: "executionRoleArn"))
    DatasetExperimentConfig.add_member(:results_log_group, Shapes::ShapeRef.new(shape: LogGroupName, required: true, location_name: "resultsLogGroup"))
    DatasetExperimentConfig.add_member(:trace_log_groups, Shapes::ShapeRef.new(shape: TraceLogGroupList, location_name: "traceLogGroups"))
    DatasetExperimentConfig.add_member(:collect_trace_stats, Shapes::ShapeRef.new(shape: Boolean, location_name: "collectTraceStats"))
    DatasetExperimentConfig.struct_class = Types::DatasetExperimentConfig

    DatasetIntegrationRole.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    DatasetIntegrationRole.struct_class = Types::DatasetIntegrationRole

    DeleteAccessGrantInput.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    DeleteAccessGrantInput.struct_class = Types::DeleteAccessGrantInput

    DeleteAccessGrantOutput.struct_class = Types::DeleteAccessGrantOutput

    DeleteAccessProfileInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    DeleteAccessProfileInput.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, required: true, location_name: "profileId"))
    DeleteAccessProfileInput.struct_class = Types::DeleteAccessProfileInput

    DeleteAccessProfileOutput.struct_class = Types::DeleteAccessProfileOutput

    DeleteAlertInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    DeleteAlertInput.add_member(:alert_id, Shapes::ShapeRef.new(shape: AlertId, required: true, location_name: "alertId"))
    DeleteAlertInput.struct_class = Types::DeleteAlertInput

    DeleteAlertOutput.struct_class = Types::DeleteAlertOutput

    DeleteDomainAccessGrantForOrganizationInput.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    DeleteDomainAccessGrantForOrganizationInput.struct_class = Types::DeleteDomainAccessGrantForOrganizationInput

    DeleteDomainAccessGrantForOrganizationOutput.struct_class = Types::DeleteDomainAccessGrantForOrganizationOutput

    DeleteDomainForOrganizationInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    DeleteDomainForOrganizationInput.struct_class = Types::DeleteDomainForOrganizationInput

    DeleteDomainForOrganizationOutput.struct_class = Types::DeleteDomainForOrganizationOutput

    DeleteDomainInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    DeleteDomainInput.struct_class = Types::DeleteDomainInput

    DeleteDomainOutput.struct_class = Types::DeleteDomainOutput

    DeleteExperimentInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    DeleteExperimentInput.struct_class = Types::DeleteExperimentInput

    DeleteExperimentOutput.struct_class = Types::DeleteExperimentOutput

    DeleteExperimentRunInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    DeleteExperimentRunInput.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    DeleteExperimentRunInput.struct_class = Types::DeleteExperimentRunInput

    DeleteExperimentRunOutput.struct_class = Types::DeleteExperimentRunOutput

    DeleteIntegrationInput.add_member(:identifier, Shapes::ShapeRef.new(shape: IntegrationIdentifier, required: true, location_name: "identifier"))
    DeleteIntegrationInput.struct_class = Types::DeleteIntegrationInput

    DeleteIntegrationOutput.struct_class = Types::DeleteIntegrationOutput

    DeleteLookupRequest.add_member(:identifier, Shapes::ShapeRef.new(shape: LookupIdentifier, required: true, location_name: "identifier"))
    DeleteLookupRequest.struct_class = Types::DeleteLookupRequest

    DeleteLookupResponse.struct_class = Types::DeleteLookupResponse

    DeleteOmniDashboardInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    DeleteOmniDashboardInput.add_member(:dashboard_id, Shapes::ShapeRef.new(shape: DashboardId, required: true, location_name: "dashboardId"))
    DeleteOmniDashboardInput.struct_class = Types::DeleteOmniDashboardInput

    DeleteOmniDashboardOutput.struct_class = Types::DeleteOmniDashboardOutput

    DeleteOmniSloInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    DeleteOmniSloInput.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, required: true, location_name: "sloId"))
    DeleteOmniSloInput.add_member(:force, Shapes::ShapeRef.new(shape: Boolean, location_name: "force"))
    DeleteOmniSloInput.struct_class = Types::DeleteOmniSloInput

    DeleteOmniSloOutput.struct_class = Types::DeleteOmniSloOutput

    DeleteSpaceInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    DeleteSpaceInput.struct_class = Types::DeleteSpaceInput

    DeleteSpaceOutput.struct_class = Types::DeleteSpaceOutput

    DeleteViewRequest.add_member(:name, Shapes::ShapeRef.new(shape: ViewName, required: true, location_name: "name"))
    DeleteViewRequest.struct_class = Types::DeleteViewRequest

    DeleteViewResponse.struct_class = Types::DeleteViewResponse

    Domain.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    Domain.add_member(:domain_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "domainArn"))
    Domain.add_member(:name, Shapes::ShapeRef.new(shape: DomainNameString, location_name: "name"))
    Domain.add_member(:identity_providers, Shapes::ShapeRef.new(shape: IdentityProviderList, required: true, location_name: "identityProviders"))
    Domain.add_member(:identity_provider_configuration, Shapes::ShapeRef.new(shape: IdentityProviderConfiguration, location_name: "identityProviderConfiguration"))
    Domain.add_member(:domain_endpoint_url, Shapes::ShapeRef.new(shape: String, required: true, location_name: "domainEndpointUrl"))
    Domain.add_member(:custom_endpoint_urls, Shapes::ShapeRef.new(shape: StringList, location_name: "customEndpointUrls"))
    Domain.add_member(:identity_center_application_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "identityCenterApplicationArn"))
    Domain.add_member(:region, Shapes::ShapeRef.new(shape: String, required: true, location_name: "region"))
    Domain.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    Domain.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    Domain.add_member(:status, Shapes::ShapeRef.new(shape: DomainStatus, required: true, location_name: "status"))
    Domain.struct_class = Types::Domain

    DomainSummary.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    DomainSummary.add_member(:domain_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "domainArn"))
    DomainSummary.add_member(:name, Shapes::ShapeRef.new(shape: DomainSummaryNameString, location_name: "name"))
    DomainSummary.add_member(:identity_center_instance_arn, Shapes::ShapeRef.new(shape: IdentityCenterInstanceArn, location_name: "identityCenterInstanceArn"))
    DomainSummary.add_member(:region, Shapes::ShapeRef.new(shape: String, location_name: "region"))
    DomainSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    DomainSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    DomainSummary.add_member(:status, Shapes::ShapeRef.new(shape: DomainStatus, required: true, location_name: "status"))
    DomainSummary.struct_class = Types::DomainSummary

    DomainSummaryList.member = Shapes::ShapeRef.new(shape: DomainSummary)

    Edge.add_member(:edge_id, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "edgeId"))
    Edge.add_member(:from, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "from"))
    Edge.add_member(:to, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "to"))
    Edge.add_member(:edge_type, Shapes::ShapeRef.new(shape: EdgeType, location_name: "edgeType"))
    Edge.add_member(:operations, Shapes::ShapeRef.new(shape: StringSet, location_name: "operations"))
    Edge.add_member(:edge_properties, Shapes::ShapeRef.new(shape: EdgeProperties, location_name: "edgeProperties"))
    Edge.add_member(:telemetry_attributes, Shapes::ShapeRef.new(shape: ContextGraphAttributeMap, location_name: "telemetryAttributes"))
    Edge.add_member(:signal_types, Shapes::ShapeRef.new(shape: SignalSet, location_name: "signalTypes"))
    Edge.add_member(:sources, Shapes::ShapeRef.new(shape: SourceSet, location_name: "sources"))
    Edge.add_member(:metadata, Shapes::ShapeRef.new(shape: Metadata, location_name: "metadata"))
    Edge.add_member(:first_observed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "firstObservedAt"))
    Edge.add_member(:last_observed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastObservedAt"))
    Edge.struct_class = Types::Edge

    EdgeFilters.add_member(:edge_id, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "edgeId"))
    EdgeFilters.add_member(:from, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "from"))
    EdgeFilters.add_member(:to, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "to"))
    EdgeFilters.add_member(:edge_type, Shapes::ShapeRef.new(shape: EdgeType, location_name: "edgeType"))
    EdgeFilters.add_member(:operations, Shapes::ShapeRef.new(shape: StringSet, location_name: "operations"))
    EdgeFilters.add_member(:telemetry_attributes, Shapes::ShapeRef.new(shape: KeyFilterList, location_name: "telemetryAttributes"))
    EdgeFilters.add_member(:sources, Shapes::ShapeRef.new(shape: SourceSet, location_name: "sources"))
    EdgeFilters.struct_class = Types::EdgeFilters

    EdgeList.member = Shapes::ShapeRef.new(shape: Edge)

    EdgeProperties.add_member(:protocol, Shapes::ShapeRef.new(shape: String, location_name: "protocol"))
    EdgeProperties.add_member(:source_port, Shapes::ShapeRef.new(shape: String, location_name: "sourcePort"))
    EdgeProperties.add_member(:destination_port, Shapes::ShapeRef.new(shape: String, location_name: "destinationPort"))
    EdgeProperties.add_member(:blocked, Shapes::ShapeRef.new(shape: Boolean, location_name: "blocked"))
    EdgeProperties.add_member(:error_code, Shapes::ShapeRef.new(shape: String, location_name: "errorCode"))
    EdgeProperties.add_member(:http_status_code, Shapes::ShapeRef.new(shape: String, location_name: "httpStatusCode"))
    EdgeProperties.add_member(:http_method, Shapes::ShapeRef.new(shape: String, location_name: "httpMethod"))
    EdgeProperties.add_member(:service_initiated, Shapes::ShapeRef.new(shape: Boolean, location_name: "serviceInitiated"))
    EdgeProperties.add_member(:traffic_stats, Shapes::ShapeRef.new(shape: EdgeTrafficStats, location_name: "trafficStats"))
    EdgeProperties.struct_class = Types::EdgeProperties

    EdgeTrafficStats.add_member(:bytes, Shapes::ShapeRef.new(shape: EdgeTrafficStatsBytesLong, location_name: "bytes"))
    EdgeTrafficStats.add_member(:packets, Shapes::ShapeRef.new(shape: EdgeTrafficStatsPacketsLong, location_name: "packets"))
    EdgeTrafficStats.add_member(:flows, Shapes::ShapeRef.new(shape: EdgeTrafficStatsFlowsLong, location_name: "flows"))
    EdgeTrafficStats.add_member(:sent_bytes, Shapes::ShapeRef.new(shape: EdgeTrafficStatsSentBytesLong, location_name: "sentBytes"))
    EdgeTrafficStats.add_member(:received_bytes, Shapes::ShapeRef.new(shape: EdgeTrafficStatsReceivedBytesLong, location_name: "receivedBytes"))
    EdgeTrafficStats.struct_class = Types::EdgeTrafficStats

    EncryptionConfiguration.add_member(:encryption_strategy, Shapes::ShapeRef.new(shape: EncryptionStrategy, required: true, location_name: "encryptionStrategy"))
    EncryptionConfiguration.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, location_name: "kmsKeyArn"))
    EncryptionConfiguration.struct_class = Types::EncryptionConfiguration

    EvaluatorCount.add_member(:evaluator_id, Shapes::ShapeRef.new(shape: EvaluatorIdentifier, required: true, location_name: "evaluatorId"))
    EvaluatorCount.add_member(:count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "count"))
    EvaluatorCount.struct_class = Types::EvaluatorCount

    EvaluatorCountList.member = Shapes::ShapeRef.new(shape: EvaluatorCount)

    EvaluatorCriterion.add_member(:evaluator_id, Shapes::ShapeRef.new(shape: EvaluatorIdentifier, required: true, location_name: "evaluatorId"))
    EvaluatorCriterion.add_member(:threshold, Shapes::ShapeRef.new(shape: RuleThreshold, required: true, location_name: "threshold"))
    EvaluatorCriterion.struct_class = Types::EvaluatorCriterion

    EvaluatorMetric.add_member(:evaluator_id, Shapes::ShapeRef.new(shape: EvaluatorIdentifier, required: true, location_name: "evaluatorId"))
    EvaluatorMetric.add_member(:average, Shapes::ShapeRef.new(shape: Double, location_name: "average"))
    EvaluatorMetric.add_member(:min, Shapes::ShapeRef.new(shape: Double, location_name: "min"))
    EvaluatorMetric.add_member(:max, Shapes::ShapeRef.new(shape: Double, location_name: "max"))
    EvaluatorMetric.add_member(:label_counts, Shapes::ShapeRef.new(shape: LabelCountMap, location_name: "labelCounts"))
    EvaluatorMetric.add_member(:scored_count, Shapes::ShapeRef.new(shape: Integer, location_name: "scoredCount"))
    EvaluatorMetric.add_member(:passed_count, Shapes::ShapeRef.new(shape: Integer, location_name: "passedCount"))
    EvaluatorMetric.struct_class = Types::EvaluatorMetric

    EvaluatorMetricList.member = Shapes::ShapeRef.new(shape: EvaluatorMetric)

    EvaluatorRef.add_member(:evaluator_id, Shapes::ShapeRef.new(shape: EvaluatorIdentifier, required: true, location_name: "evaluatorId"))
    EvaluatorRef.struct_class = Types::EvaluatorRef

    Evidence.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startedAt"))
    Evidence.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endedAt"))
    Evidence.add_member(:measurement, Shapes::ShapeRef.new(shape: EvidenceMeasurement, location_name: "measurement"))
    Evidence.add_member(:detector, Shapes::ShapeRef.new(shape: EvidenceDetectorString, location_name: "detector"))
    Evidence.add_member(:source, Shapes::ShapeRef.new(shape: EvidenceSource, location_name: "source"))
    Evidence.add_member(:sampled_fraction, Shapes::ShapeRef.new(shape: EvidenceSampledFractionDouble, location_name: "sampledFraction"))
    Evidence.add_member(:top_contributors, Shapes::ShapeRef.new(shape: TopContributorList, location_name: "topContributors"))
    Evidence.add_member(:omitted_contributors, Shapes::ShapeRef.new(shape: EvidenceOmittedContributorsInteger, location_name: "omittedContributors"))
    Evidence.add_member(:telemetry_samples, Shapes::ShapeRef.new(shape: TelemetrySampleList, location_name: "telemetrySamples"))
    Evidence.add_member(:signal_details, Shapes::ShapeRef.new(shape: EvidenceDetails, location_name: "signalDetails"))
    Evidence.struct_class = Types::Evidence

    EvidenceDetails.add_member(:log, Shapes::ShapeRef.new(shape: LogEvidenceDetails, location_name: "log"))
    EvidenceDetails.add_member(:metric, Shapes::ShapeRef.new(shape: MetricEvidenceDetails, location_name: "metric"))
    EvidenceDetails.add_member(:trace, Shapes::ShapeRef.new(shape: TraceEvidenceDetails, location_name: "trace"))
    EvidenceDetails.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EvidenceDetails.add_member_subclass(:log, Types::EvidenceDetails::Log)
    EvidenceDetails.add_member_subclass(:metric, Types::EvidenceDetails::Metric)
    EvidenceDetails.add_member_subclass(:trace, Types::EvidenceDetails::Trace)
    EvidenceDetails.add_member_subclass(:unknown, Types::EvidenceDetails::Unknown)
    EvidenceDetails.struct_class = Types::EvidenceDetails

    EvidenceList.member = Shapes::ShapeRef.new(shape: Evidence)

    EvidenceMeasurement.add_member(:quantity, Shapes::ShapeRef.new(shape: MeasurementQuantity, location_name: "quantity"))
    EvidenceMeasurement.add_member(:statistic, Shapes::ShapeRef.new(shape: MeasurementStatistic, location_name: "statistic"))
    EvidenceMeasurement.add_member(:unit, Shapes::ShapeRef.new(shape: MeasurementUnit, location_name: "unit"))
    EvidenceMeasurement.add_member(:transform, Shapes::ShapeRef.new(shape: MeasurementTransform, location_name: "transform"))
    EvidenceMeasurement.add_member(:current_value, Shapes::ShapeRef.new(shape: Double, location_name: "currentValue"))
    EvidenceMeasurement.add_member(:expected_value, Shapes::ShapeRef.new(shape: Double, location_name: "expectedValue"))
    EvidenceMeasurement.add_member(:expected_lower, Shapes::ShapeRef.new(shape: Double, location_name: "expectedLower"))
    EvidenceMeasurement.add_member(:expected_upper, Shapes::ShapeRef.new(shape: Double, location_name: "expectedUpper"))
    EvidenceMeasurement.add_member(:threshold, Shapes::ShapeRef.new(shape: Double, location_name: "threshold"))
    EvidenceMeasurement.add_member(:sample_count, Shapes::ShapeRef.new(shape: EvidenceMeasurementSampleCountInteger, location_name: "sampleCount"))
    EvidenceMeasurement.add_member(:period_minutes, Shapes::ShapeRef.new(shape: EvidenceMeasurementPeriodMinutesInteger, location_name: "periodMinutes"))
    EvidenceMeasurement.add_member(:baseline_is_new, Shapes::ShapeRef.new(shape: Boolean, location_name: "baselineIsNew"))
    EvidenceMeasurement.struct_class = Types::EvidenceMeasurement

    ExperimentCaseResult.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    ExperimentCaseResult.add_member(:session_id, Shapes::ShapeRef.new(shape: ExperimentCaseResultSessionIdString, location_name: "sessionId"))
    ExperimentCaseResult.add_member(:execution_status, Shapes::ShapeRef.new(shape: CaseExecutionStatus, required: true, location_name: "executionStatus"))
    ExperimentCaseResult.add_member(:status_reason, Shapes::ShapeRef.new(shape: CaseStatusReason, location_name: "statusReason"))
    ExperimentCaseResult.add_member(:turns, Shapes::ShapeRef.new(shape: CaseTurnList, location_name: "turns"))
    ExperimentCaseResult.add_member(:evaluators, Shapes::ShapeRef.new(shape: CaseEvaluatorResultList, location_name: "evaluators"))
    ExperimentCaseResult.struct_class = Types::ExperimentCaseResult

    ExperimentCaseResultList.member = Shapes::ShapeRef.new(shape: ExperimentCaseResult)

    ExperimentCaseSummary.add_member(:cases_total, Shapes::ShapeRef.new(shape: Integer, location_name: "casesTotal"))
    ExperimentCaseSummary.add_member(:cases_reported, Shapes::ShapeRef.new(shape: Integer, location_name: "casesReported"))
    ExperimentCaseSummary.add_member(:cases_done, Shapes::ShapeRef.new(shape: Integer, location_name: "casesDone"))
    ExperimentCaseSummary.add_member(:passed, Shapes::ShapeRef.new(shape: Integer, location_name: "passed"))
    ExperimentCaseSummary.add_member(:failed, Shapes::ShapeRef.new(shape: Integer, location_name: "failed"))
    ExperimentCaseSummary.add_member(:completed, Shapes::ShapeRef.new(shape: Integer, location_name: "completed"))
    ExperimentCaseSummary.add_member(:target_error, Shapes::ShapeRef.new(shape: Integer, location_name: "targetError"))
    ExperimentCaseSummary.add_member(:timed_out, Shapes::ShapeRef.new(shape: Integer, location_name: "timedOut"))
    ExperimentCaseSummary.add_member(:not_scored, Shapes::ShapeRef.new(shape: Integer, location_name: "notScored"))
    ExperimentCaseSummary.add_member(:not_run, Shapes::ShapeRef.new(shape: Integer, location_name: "notRun"))
    ExperimentCaseSummary.add_member(:pass_rate, Shapes::ShapeRef.new(shape: Double, location_name: "passRate"))
    ExperimentCaseSummary.add_member(:not_scored_rate, Shapes::ShapeRef.new(shape: Double, location_name: "notScoredRate"))
    ExperimentCaseSummary.struct_class = Types::ExperimentCaseSummary

    ExperimentConfig.add_member(:dataset, Shapes::ShapeRef.new(shape: DatasetExperimentConfig, location_name: "dataset"))
    ExperimentConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ExperimentConfig.add_member_subclass(:dataset, Types::ExperimentConfig::Dataset)
    ExperimentConfig.add_member_subclass(:unknown, Types::ExperimentConfig::Unknown)
    ExperimentConfig.struct_class = Types::ExperimentConfig

    ExperimentDetails.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    ExperimentDetails.add_member(:experiment_arn, Shapes::ShapeRef.new(shape: ExperimentArn, required: true, location_name: "experimentArn"))
    ExperimentDetails.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentName, location_name: "name"))
    ExperimentDetails.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    ExperimentDetails.add_member(:target, Shapes::ShapeRef.new(shape: ExperimentTarget, required: true, location_name: "target"))
    ExperimentDetails.add_member(:experiment_type, Shapes::ShapeRef.new(shape: ExperimentType, required: true, location_name: "experimentType"))
    ExperimentDetails.add_member(:experiment_config, Shapes::ShapeRef.new(shape: ExperimentConfig, required: true, location_name: "experimentConfig"))
    ExperimentDetails.add_member(:run_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "runCount"))
    ExperimentDetails.add_member(:target_run_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "targetRunCount"))
    ExperimentDetails.add_member(:latest_run, Shapes::ShapeRef.new(shape: ExperimentRunSummary, location_name: "latestRun"))
    ExperimentDetails.add_member(:baseline_run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, location_name: "baselineRunId"))
    ExperimentDetails.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ExperimentDetails.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    ExperimentDetails.struct_class = Types::ExperimentDetails

    ExperimentEvaluator.add_member(:evaluator_id, Shapes::ShapeRef.new(shape: EvaluatorIdentifier, required: true, location_name: "evaluatorId"))
    ExperimentEvaluator.add_member(:rating_scale, Shapes::ShapeRef.new(shape: RatingScale, location_name: "ratingScale"))
    ExperimentEvaluator.add_member(:score_direction, Shapes::ShapeRef.new(shape: ScoreDirection, location_name: "scoreDirection"))
    ExperimentEvaluator.struct_class = Types::ExperimentEvaluator

    ExperimentEvaluatorList.member = Shapes::ShapeRef.new(shape: ExperimentEvaluator)

    ExperimentProducer.add_member(:kind, Shapes::ShapeRef.new(shape: ProducerKind, required: true, location_name: "kind"))
    ExperimentProducer.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentProducerNameString, required: true, location_name: "name"))
    ExperimentProducer.add_member(:version, Shapes::ShapeRef.new(shape: ExperimentProducerVersionString, location_name: "version"))
    ExperimentProducer.add_member(:external_id, Shapes::ShapeRef.new(shape: ExperimentProducerExternalIdString, location_name: "externalId"))
    ExperimentProducer.struct_class = Types::ExperimentProducer

    ExperimentRule.add_member(:source, Shapes::ShapeRef.new(shape: RuleSource, required: true, location_name: "source"))
    ExperimentRule.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentRuleNameString, location_name: "name"))
    ExperimentRule.add_member(:case_criteria, Shapes::ShapeRef.new(shape: CaseCriterionList, location_name: "caseCriteria"))
    ExperimentRule.add_member(:gates, Shapes::ShapeRef.new(shape: RunGateList, required: true, location_name: "gates"))
    ExperimentRule.add_member(:content_hash, Shapes::ShapeRef.new(shape: ExperimentRuleContentHashString, location_name: "contentHash"))
    ExperimentRule.struct_class = Types::ExperimentRule

    ExperimentRunDataset.add_member(:source, Shapes::ShapeRef.new(shape: DatasetSourceType, required: true, location_name: "source"))
    ExperimentRunDataset.add_member(:id, Shapes::ShapeRef.new(shape: ExperimentRunDatasetIdString, location_name: "id"))
    ExperimentRunDataset.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentRunDatasetNameString, location_name: "name"))
    ExperimentRunDataset.add_member(:version, Shapes::ShapeRef.new(shape: ExperimentRunDatasetVersionString, location_name: "version"))
    ExperimentRunDataset.add_member(:case_count, Shapes::ShapeRef.new(shape: ExperimentRunDatasetCaseCountInteger, location_name: "caseCount"))
    ExperimentRunDataset.add_member(:content_hash, Shapes::ShapeRef.new(shape: ExperimentRunDatasetContentHashString, location_name: "contentHash"))
    ExperimentRunDataset.struct_class = Types::ExperimentRunDataset

    ExperimentRunDetails.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    ExperimentRunDetails.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    ExperimentRunDetails.add_member(:source, Shapes::ShapeRef.new(shape: ExperimentRunSource, required: true, location_name: "source"))
    ExperimentRunDetails.add_member(:status, Shapes::ShapeRef.new(shape: ExperimentRunStatus, required: true, location_name: "status"))
    ExperimentRunDetails.add_member(:status_reason, Shapes::ShapeRef.new(shape: ExperimentRunStatusReason, location_name: "statusReason"))
    ExperimentRunDetails.add_member(:status_detail, Shapes::ShapeRef.new(shape: DetailText, location_name: "statusDetail"))
    ExperimentRunDetails.add_member(:producer, Shapes::ShapeRef.new(shape: ExperimentProducer, location_name: "producer"))
    ExperimentRunDetails.add_member(:producer_principal, Shapes::ShapeRef.new(shape: ExperimentRunDetailsProducerPrincipalString, required: true, location_name: "producerPrincipal"))
    ExperimentRunDetails.add_member(:target, Shapes::ShapeRef.new(shape: TargetConfig, required: true, location_name: "target"))
    ExperimentRunDetails.add_member(:control, Shapes::ShapeRef.new(shape: ControlSource, location_name: "control"))
    ExperimentRunDetails.add_member(:control_run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, location_name: "controlRunId"))
    ExperimentRunDetails.add_member(:role, Shapes::ShapeRef.new(shape: RunRole, required: true, location_name: "role"))
    ExperimentRunDetails.add_member(:target_run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, location_name: "targetRunId"))
    ExperimentRunDetails.add_member(:dataset, Shapes::ShapeRef.new(shape: ExperimentRunDataset, location_name: "dataset"))
    ExperimentRunDetails.add_member(:evaluators, Shapes::ShapeRef.new(shape: ExperimentEvaluatorList, location_name: "evaluators"))
    ExperimentRunDetails.add_member(:rule, Shapes::ShapeRef.new(shape: ExperimentRule, location_name: "rule"))
    ExperimentRunDetails.add_member(:metadata, Shapes::ShapeRef.new(shape: RunMetadataMap, location_name: "metadata"))
    ExperimentRunDetails.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    ExperimentRunDetails.add_member(:trace_stats, Shapes::ShapeRef.new(shape: RunTraceStats, location_name: "traceStats"))
    ExperimentRunDetails.add_member(:batch_evaluation, Shapes::ShapeRef.new(shape: BatchEvaluationProgress, location_name: "batchEvaluation"))
    ExperimentRunDetails.add_member(:summary, Shapes::ShapeRef.new(shape: ExperimentCaseSummary, location_name: "summary"))
    ExperimentRunDetails.add_member(:metrics, Shapes::ShapeRef.new(shape: EvaluatorMetricList, location_name: "metrics"))
    ExperimentRunDetails.add_member(:case_records_written, Shapes::ShapeRef.new(shape: Integer, location_name: "caseRecordsWritten"))
    ExperimentRunDetails.add_member(:verdict, Shapes::ShapeRef.new(shape: Verdict, location_name: "verdict"))
    ExperimentRunDetails.add_member(:verdict_reason_code, Shapes::ShapeRef.new(shape: VerdictReasonCode, location_name: "verdictReasonCode"))
    ExperimentRunDetails.add_member(:verdict_reason, Shapes::ShapeRef.new(shape: ExperimentRunDetailsVerdictReasonString, location_name: "verdictReason"))
    ExperimentRunDetails.add_member(:checks, Shapes::ShapeRef.new(shape: VerdictCheckList, location_name: "checks"))
    ExperimentRunDetails.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ExperimentRunDetails.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startedAt"))
    ExperimentRunDetails.add_member(:completed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "completedAt"))
    ExperimentRunDetails.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    ExperimentRunDetails.struct_class = Types::ExperimentRunDetails

    ExperimentRunSummary.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    ExperimentRunSummary.add_member(:source, Shapes::ShapeRef.new(shape: ExperimentRunSource, required: true, location_name: "source"))
    ExperimentRunSummary.add_member(:status, Shapes::ShapeRef.new(shape: ExperimentRunStatus, required: true, location_name: "status"))
    ExperimentRunSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: ExperimentRunStatusReason, location_name: "statusReason"))
    ExperimentRunSummary.add_member(:producer_kind, Shapes::ShapeRef.new(shape: ProducerKind, location_name: "producerKind"))
    ExperimentRunSummary.add_member(:target_version, Shapes::ShapeRef.new(shape: ExperimentRunSummaryTargetVersionString, location_name: "targetVersion"))
    ExperimentRunSummary.add_member(:dataset_source, Shapes::ShapeRef.new(shape: DatasetSourceType, location_name: "datasetSource"))
    ExperimentRunSummary.add_member(:dataset_id, Shapes::ShapeRef.new(shape: ExperimentRunSummaryDatasetIdString, location_name: "datasetId"))
    ExperimentRunSummary.add_member(:dataset_name, Shapes::ShapeRef.new(shape: ExperimentRunSummaryDatasetNameString, location_name: "datasetName"))
    ExperimentRunSummary.add_member(:dataset_version, Shapes::ShapeRef.new(shape: ExperimentRunSummaryDatasetVersionString, location_name: "datasetVersion"))
    ExperimentRunSummary.add_member(:rule_name, Shapes::ShapeRef.new(shape: ExperimentRunSummaryRuleNameString, location_name: "ruleName"))
    ExperimentRunSummary.add_member(:rule_content_hash, Shapes::ShapeRef.new(shape: ExperimentRunSummaryRuleContentHashString, location_name: "ruleContentHash"))
    ExperimentRunSummary.add_member(:metadata, Shapes::ShapeRef.new(shape: RunMetadataMap, location_name: "metadata"))
    ExperimentRunSummary.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    ExperimentRunSummary.add_member(:trace_stats, Shapes::ShapeRef.new(shape: RunTraceStats, location_name: "traceStats"))
    ExperimentRunSummary.add_member(:verdict, Shapes::ShapeRef.new(shape: Verdict, location_name: "verdict"))
    ExperimentRunSummary.add_member(:verdict_reason_code, Shapes::ShapeRef.new(shape: VerdictReasonCode, location_name: "verdictReasonCode"))
    ExperimentRunSummary.add_member(:verdict_reason, Shapes::ShapeRef.new(shape: ExperimentRunSummaryVerdictReasonString, location_name: "verdictReason"))
    ExperimentRunSummary.add_member(:pass_rate, Shapes::ShapeRef.new(shape: Double, location_name: "passRate"))
    ExperimentRunSummary.add_member(:control_pass_rate, Shapes::ShapeRef.new(shape: Double, location_name: "controlPassRate"))
    ExperimentRunSummary.add_member(:role, Shapes::ShapeRef.new(shape: RunRole, required: true, location_name: "role"))
    ExperimentRunSummary.add_member(:control_run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, location_name: "controlRunId"))
    ExperimentRunSummary.add_member(:cases_total, Shapes::ShapeRef.new(shape: Integer, location_name: "casesTotal"))
    ExperimentRunSummary.add_member(:passed, Shapes::ShapeRef.new(shape: Integer, location_name: "passed"))
    ExperimentRunSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ExperimentRunSummary.add_member(:completed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "completedAt"))
    ExperimentRunSummary.struct_class = Types::ExperimentRunSummary

    ExperimentRunSummaryList.member = Shapes::ShapeRef.new(shape: ExperimentRunSummary)

    ExperimentSummary.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    ExperimentSummary.add_member(:experiment_arn, Shapes::ShapeRef.new(shape: ExperimentArn, required: true, location_name: "experimentArn"))
    ExperimentSummary.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentName, location_name: "name"))
    ExperimentSummary.add_member(:target, Shapes::ShapeRef.new(shape: ExperimentTarget, required: true, location_name: "target"))
    ExperimentSummary.add_member(:experiment_type, Shapes::ShapeRef.new(shape: ExperimentType, required: true, location_name: "experimentType"))
    ExperimentSummary.add_member(:experiment_config, Shapes::ShapeRef.new(shape: ExperimentConfig, required: true, location_name: "experimentConfig"))
    ExperimentSummary.add_member(:run_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "runCount"))
    ExperimentSummary.add_member(:target_run_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "targetRunCount"))
    ExperimentSummary.add_member(:latest_run, Shapes::ShapeRef.new(shape: ExperimentRunSummary, location_name: "latestRun"))
    ExperimentSummary.add_member(:baseline_run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, location_name: "baselineRunId"))
    ExperimentSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ExperimentSummary.struct_class = Types::ExperimentSummary

    ExperimentSummaryList.member = Shapes::ShapeRef.new(shape: ExperimentSummary)

    ExperimentTarget.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentTargetNameString, location_name: "name"))
    ExperimentTarget.add_member(:service_name, Shapes::ShapeRef.new(shape: ExperimentTargetServiceNameString, required: true, location_name: "serviceName"))
    ExperimentTarget.add_member(:environment, Shapes::ShapeRef.new(shape: ExperimentTargetEnvironmentString, required: true, location_name: "environment"))
    ExperimentTarget.add_member(:definition, Shapes::ShapeRef.new(shape: TargetDefinition, required: true, location_name: "definition"))
    ExperimentTarget.struct_class = Types::ExperimentTarget

    Field.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    Field.add_member(:children, Shapes::ShapeRef.new(shape: FieldChildrenList, location_name: "children"))
    Field.struct_class = Types::Field

    FieldChildrenList.member = Shapes::ShapeRef.new(shape: Field)

    FieldList.member = Shapes::ShapeRef.new(shape: Field)

    GateBound.add_member(:min, Shapes::ShapeRef.new(shape: Double, location_name: "min"))
    GateBound.add_member(:max, Shapes::ShapeRef.new(shape: Double, location_name: "max"))
    GateBound.add_member(:vs_control, Shapes::ShapeRef.new(shape: ControlBound, location_name: "vsControl"))
    GateBound.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    GateBound.add_member_subclass(:min, Types::GateBound::Min)
    GateBound.add_member_subclass(:max, Types::GateBound::Max)
    GateBound.add_member_subclass(:vs_control, Types::GateBound::VsControl)
    GateBound.add_member_subclass(:unknown, Types::GateBound::Unknown)
    GateBound.struct_class = Types::GateBound

    GetAccessGrantInput.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    GetAccessGrantInput.struct_class = Types::GetAccessGrantInput

    GetAccessGrantOutput.add_member(:access_grant, Shapes::ShapeRef.new(shape: AccessGrant, required: true, location_name: "accessGrant"))
    GetAccessGrantOutput.struct_class = Types::GetAccessGrantOutput

    GetAccessProfileInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    GetAccessProfileInput.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, required: true, location_name: "profileId"))
    GetAccessProfileInput.struct_class = Types::GetAccessProfileInput

    GetAccessProfileOutput.add_member(:access_profile, Shapes::ShapeRef.new(shape: AccessProfile, required: true, location_name: "accessProfile"))
    GetAccessProfileOutput.struct_class = Types::GetAccessProfileOutput

    GetAlertInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    GetAlertInput.add_member(:alert_id, Shapes::ShapeRef.new(shape: AlertId, required: true, location_name: "alertId"))
    GetAlertInput.struct_class = Types::GetAlertInput

    GetAlertOutput.add_member(:alert, Shapes::ShapeRef.new(shape: Alert, required: true, location_name: "alert"))
    GetAlertOutput.struct_class = Types::GetAlertOutput

    GetContextGraphInput.add_member(:node_filters, Shapes::ShapeRef.new(shape: NodeFilters, location_name: "nodeFilters"))
    GetContextGraphInput.add_member(:edge_filters, Shapes::ShapeRef.new(shape: EdgeFilters, location_name: "edgeFilters"))
    GetContextGraphInput.add_member(:start_time, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startTime"))
    GetContextGraphInput.add_member(:end_time, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "endTime"))
    GetContextGraphInput.add_member(:depth, Shapes::ShapeRef.new(shape: GetContextGraphInputDepthInteger, location_name: "depth"))
    GetContextGraphInput.add_member(:max_results, Shapes::ShapeRef.new(shape: GetContextGraphInputMaxResultsInteger, location_name: "maxResults"))
    GetContextGraphInput.add_member(:max_edges_per_node, Shapes::ShapeRef.new(shape: GetContextGraphInputMaxEdgesPerNodeInteger, location_name: "maxEdgesPerNode"))
    GetContextGraphInput.add_member(:include_metadata, Shapes::ShapeRef.new(shape: Boolean, location_name: "includeMetadata"))
    GetContextGraphInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    GetContextGraphInput.struct_class = Types::GetContextGraphInput

    GetContextGraphOutput.add_member(:nodes, Shapes::ShapeRef.new(shape: NodeList, required: true, location_name: "nodes"))
    GetContextGraphOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    GetContextGraphOutput.struct_class = Types::GetContextGraphOutput

    GetDomainAccessGrantForOrganizationInput.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    GetDomainAccessGrantForOrganizationInput.struct_class = Types::GetDomainAccessGrantForOrganizationInput

    GetDomainAccessGrantForOrganizationOutput.add_member(:access_grant, Shapes::ShapeRef.new(shape: OrganizationAccessGrant, required: true, location_name: "accessGrant"))
    GetDomainAccessGrantForOrganizationOutput.struct_class = Types::GetDomainAccessGrantForOrganizationOutput

    GetDomainForOrganizationInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    GetDomainForOrganizationInput.struct_class = Types::GetDomainForOrganizationInput

    GetDomainForOrganizationOutput.add_member(:organization_domain, Shapes::ShapeRef.new(shape: OrganizationDomain, required: true, location_name: "organizationDomain"))
    GetDomainForOrganizationOutput.struct_class = Types::GetDomainForOrganizationOutput

    GetDomainInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    GetDomainInput.struct_class = Types::GetDomainInput

    GetDomainOutput.add_member(:domain, Shapes::ShapeRef.new(shape: Domain, required: true, location_name: "domain"))
    GetDomainOutput.struct_class = Types::GetDomainOutput

    GetExperimentInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    GetExperimentInput.struct_class = Types::GetExperimentInput

    GetExperimentOutput.add_member(:experiment, Shapes::ShapeRef.new(shape: ExperimentDetails, required: true, location_name: "experiment"))
    GetExperimentOutput.struct_class = Types::GetExperimentOutput

    GetExperimentRunInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    GetExperimentRunInput.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    GetExperimentRunInput.struct_class = Types::GetExperimentRunInput

    GetExperimentRunOutput.add_member(:run, Shapes::ShapeRef.new(shape: ExperimentRunDetails, required: true, location_name: "run"))
    GetExperimentRunOutput.struct_class = Types::GetExperimentRunOutput

    GetIntegrationInput.add_member(:identifier, Shapes::ShapeRef.new(shape: IntegrationIdentifier, required: true, location_name: "identifier"))
    GetIntegrationInput.struct_class = Types::GetIntegrationInput

    GetIntegrationOutput.add_member(:integration, Shapes::ShapeRef.new(shape: Integration, required: true, location_name: "integration"))
    GetIntegrationOutput.struct_class = Types::GetIntegrationOutput

    GetIntelligenceConfigurationInput.struct_class = Types::GetIntelligenceConfigurationInput

    GetIntelligenceConfigurationOutput.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    GetIntelligenceConfigurationOutput.add_member(:intelligence_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "intelligenceEnabled"))
    GetIntelligenceConfigurationOutput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: IntelligenceKmsKeyArn, location_name: "kmsKeyArn"))
    GetIntelligenceConfigurationOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetIntelligenceConfigurationOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetIntelligenceConfigurationOutput.add_member(:notification_targets, Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetList, location_name: "notificationTargets"))
    GetIntelligenceConfigurationOutput.add_member(:auto_investigations, Shapes::ShapeRef.new(shape: AutoInvestigationEntryList, location_name: "autoInvestigations"))
    GetIntelligenceConfigurationOutput.struct_class = Types::GetIntelligenceConfigurationOutput

    GetLookupDataRequest.add_member(:identifier, Shapes::ShapeRef.new(shape: LookupIdentifier, required: true, location_name: "identifier"))
    GetLookupDataRequest.struct_class = Types::GetLookupDataRequest

    GetLookupDataResponse.add_member(:rows, Shapes::ShapeRef.new(shape: LookupBody, required: true, location_name: "rows"))
    GetLookupDataResponse.struct_class = Types::GetLookupDataResponse

    GetLookupRequest.add_member(:identifier, Shapes::ShapeRef.new(shape: LookupIdentifier, required: true, location_name: "identifier"))
    GetLookupRequest.struct_class = Types::GetLookupRequest

    GetLookupResponse.add_member(:name, Shapes::ShapeRef.new(shape: LookupName, required: true, location_name: "name"))
    GetLookupResponse.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    GetLookupResponse.add_member(:description, Shapes::ShapeRef.new(shape: LookupDescription, location_name: "description"))
    GetLookupResponse.add_member(:columns, Shapes::ShapeRef.new(shape: LookupColumnList, required: true, location_name: "columns"))
    GetLookupResponse.add_member(:row_count, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "rowCount"))
    GetLookupResponse.add_member(:size_bytes, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "sizeBytes"))
    GetLookupResponse.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, location_name: "kmsKeyArn"))
    GetLookupResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetLookupResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetLookupResponse.struct_class = Types::GetLookupResponse

    GetOmniDashboardInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    GetOmniDashboardInput.add_member(:dashboard_id, Shapes::ShapeRef.new(shape: DashboardId, required: true, location_name: "dashboardId"))
    GetOmniDashboardInput.struct_class = Types::GetOmniDashboardInput

    GetOmniDashboardOutput.add_member(:omni_dashboard, Shapes::ShapeRef.new(shape: OmniDashboard, required: true, location_name: "omniDashboard"))
    GetOmniDashboardOutput.struct_class = Types::GetOmniDashboardOutput

    GetOmniSloInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    GetOmniSloInput.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, required: true, location_name: "sloId"))
    GetOmniSloInput.struct_class = Types::GetOmniSloInput

    GetOmniSloOutput.add_member(:slo, Shapes::ShapeRef.new(shape: OmniSlo, required: true, location_name: "slo"))
    GetOmniSloOutput.struct_class = Types::GetOmniSloOutput

    GetSpaceCredentialsForOrganizationInput.add_member(:context, Shapes::ShapeRef.new(shape: SpaceCredentialRequestContext, required: true, location_name: "context"))
    GetSpaceCredentialsForOrganizationInput.add_member(:credential_type, Shapes::ShapeRef.new(shape: OrganizationCredentialType, required: true, location_name: "credentialType"))
    GetSpaceCredentialsForOrganizationInput.struct_class = Types::GetSpaceCredentialsForOrganizationInput

    GetSpaceCredentialsForOrganizationOutput.add_member(:credentials, Shapes::ShapeRef.new(shape: AwsCredentials, required: true, location_name: "credentials"))
    GetSpaceCredentialsForOrganizationOutput.struct_class = Types::GetSpaceCredentialsForOrganizationOutput

    GetSpaceDataAccessInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    GetSpaceDataAccessInput.add_member(:target_scopes, Shapes::ShapeRef.new(shape: DataAccessTargetList, required: true, location_name: "targetScopes"))
    GetSpaceDataAccessInput.add_member(:duration_seconds, Shapes::ShapeRef.new(shape: GetSpaceDataAccessInputDurationSecondsInteger, location_name: "durationSeconds"))
    GetSpaceDataAccessInput.add_member(:audit_context, Shapes::ShapeRef.new(shape: DataAccessAuditContext, location_name: "auditContext"))
    GetSpaceDataAccessInput.struct_class = Types::GetSpaceDataAccessInput

    GetSpaceDataAccessOutput.add_member(:credentials, Shapes::ShapeRef.new(shape: AwsCredentials, required: true, location_name: "credentials"))
    GetSpaceDataAccessOutput.struct_class = Types::GetSpaceDataAccessOutput

    GetSpaceInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    GetSpaceInput.struct_class = Types::GetSpaceInput

    GetSpaceOutput.add_member(:space, Shapes::ShapeRef.new(shape: Space, required: true, location_name: "space"))
    GetSpaceOutput.struct_class = Types::GetSpaceOutput

    GetTelemetryQueryResultsRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: GetTelemetryQueryResultsRequestQueryIdString, required: true, location_name: "queryId"))
    GetTelemetryQueryResultsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    GetTelemetryQueryResultsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: GetTelemetryQueryResultsRequestMaxResultsInteger, location_name: "maxResults"))
    GetTelemetryQueryResultsRequest.struct_class = Types::GetTelemetryQueryResultsRequest

    GetTelemetryQueryResultsResponse.add_member(:status, Shapes::ShapeRef.new(shape: QueryStatus, required: true, location_name: "status"))
    GetTelemetryQueryResultsResponse.add_member(:rows, Shapes::ShapeRef.new(shape: RowList, location_name: "rows"))
    GetTelemetryQueryResultsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    GetTelemetryQueryResultsResponse.add_member(:statistics, Shapes::ShapeRef.new(shape: QueryStatistics, location_name: "statistics"))
    GetTelemetryQueryResultsResponse.struct_class = Types::GetTelemetryQueryResultsResponse

    GetViewRequest.add_member(:name, Shapes::ShapeRef.new(shape: ViewName, required: true, location_name: "name"))
    GetViewRequest.struct_class = Types::GetViewRequest

    GetViewResponse.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    GetViewResponse.add_member(:type, Shapes::ShapeRef.new(shape: ViewType, required: true, location_name: "type"))
    GetViewResponse.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    GetViewResponse.add_member(:definition, Shapes::ShapeRef.new(shape: String, required: true, location_name: "definition"))
    GetViewResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetViewResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetViewResponse.add_member(:arn, Shapes::ShapeRef.new(shape: String, required: true, location_name: "arn"))
    GetViewResponse.struct_class = Types::GetViewResponse

    HttpsEndpointDefinition.add_member(:base_url, Shapes::ShapeRef.new(shape: HttpsEndpointDefinitionBaseUrlString, required: true, location_name: "baseUrl"))
    HttpsEndpointDefinition.struct_class = Types::HttpsEndpointDefinition

    HttpsEndpointTarget.add_member(:url, Shapes::ShapeRef.new(shape: HttpsEndpointTargetUrlString, location_name: "url"))
    HttpsEndpointTarget.add_member(:version, Shapes::ShapeRef.new(shape: HttpsEndpointTargetVersionString, location_name: "version"))
    HttpsEndpointTarget.struct_class = Types::HttpsEndpointTarget

    IdentityCenterConfiguration.add_member(:identity_center_instance_arn, Shapes::ShapeRef.new(shape: IdentityCenterInstanceArn, location_name: "identityCenterInstanceArn"))
    IdentityCenterConfiguration.add_member(:cross_region_configuration, Shapes::ShapeRef.new(shape: IdentityCenterCrossRegionConfiguration, location_name: "crossRegionConfiguration"))
    IdentityCenterConfiguration.struct_class = Types::IdentityCenterConfiguration

    IdentityCenterCrossRegionConfiguration.add_member(:enabled, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "enabled"))
    IdentityCenterCrossRegionConfiguration.struct_class = Types::IdentityCenterCrossRegionConfiguration

    IdentityProviderConfiguration.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: IdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    IdentityProviderConfiguration.struct_class = Types::IdentityProviderConfiguration

    IdentityProviderList.member = Shapes::ShapeRef.new(shape: IdentityProvider)

    Integration.add_member(:integration_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "integrationId"))
    Integration.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, location_name: "integrationArn"))
    Integration.add_member(:integration_type, Shapes::ShapeRef.new(shape: IntegrationType, required: true, location_name: "integrationType"))
    Integration.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    Integration.add_member(:status, Shapes::ShapeRef.new(shape: IntegrationStatus, required: true, location_name: "status"))
    Integration.add_member(:auth_type, Shapes::ShapeRef.new(shape: AuthType, location_name: "authType"))
    Integration.add_member(:credential_arn, Shapes::ShapeRef.new(shape: String, location_name: "credentialArn"))
    Integration.add_member(:role_arn, Shapes::ShapeRef.new(shape: String, location_name: "roleArn"))
    Integration.add_member(:integration_attributes, Shapes::ShapeRef.new(shape: StringMap, location_name: "integrationAttributes"))
    Integration.add_member(:authorization_url, Shapes::ShapeRef.new(shape: String, location_name: "authorizationUrl"))
    Integration.add_member(:error_message, Shapes::ShapeRef.new(shape: String, location_name: "errorMessage"))
    Integration.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    Integration.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    Integration.add_member(:scope, Shapes::ShapeRef.new(shape: Scope, location_name: "scope"))
    Integration.struct_class = Types::Integration

    IntegrationCredential.add_member(:oauth_code_credential, Shapes::ShapeRef.new(shape: OAuthCodeCredential, location_name: "oauthCodeCredential"))
    IntegrationCredential.add_member(:oauth_client_credential, Shapes::ShapeRef.new(shape: OAuthClientCredential, location_name: "oauthClientCredential"))
    IntegrationCredential.add_member(:api_key_credential, Shapes::ShapeRef.new(shape: ApiKeyCredential, location_name: "apiKeyCredential"))
    IntegrationCredential.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IntegrationCredential.add_member_subclass(:oauth_code_credential, Types::IntegrationCredential::OauthCodeCredential)
    IntegrationCredential.add_member_subclass(:oauth_client_credential, Types::IntegrationCredential::OauthClientCredential)
    IntegrationCredential.add_member_subclass(:api_key_credential, Types::IntegrationCredential::ApiKeyCredential)
    IntegrationCredential.add_member_subclass(:unknown, Types::IntegrationCredential::Unknown)
    IntegrationCredential.struct_class = Types::IntegrationCredential

    IntegrationIdentifier.add_member(:integration_id, Shapes::ShapeRef.new(shape: String, location_name: "integrationId"))
    IntegrationIdentifier.add_member(:integration_arn, Shapes::ShapeRef.new(shape: IntegrationArn, location_name: "integrationArn"))
    IntegrationIdentifier.add_member(:integration_name, Shapes::ShapeRef.new(shape: String, location_name: "integrationName"))
    IntegrationIdentifier.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IntegrationIdentifier.add_member_subclass(:integration_id, Types::IntegrationIdentifier::IntegrationId)
    IntegrationIdentifier.add_member_subclass(:integration_arn, Types::IntegrationIdentifier::IntegrationArn)
    IntegrationIdentifier.add_member_subclass(:integration_name, Types::IntegrationIdentifier::IntegrationName)
    IntegrationIdentifier.add_member_subclass(:unknown, Types::IntegrationIdentifier::Unknown)
    IntegrationIdentifier.struct_class = Types::IntegrationIdentifier

    IntegrationList.member = Shapes::ShapeRef.new(shape: Integration)

    IntelligenceNotificationFilter.add_member(:services, Shapes::ShapeRef.new(shape: IntelligenceNotificationServiceNameList, location_name: "services"))
    IntelligenceNotificationFilter.add_member(:minimum_severity, Shapes::ShapeRef.new(shape: ObservationSeverity, location_name: "minimumSeverity"))
    IntelligenceNotificationFilter.struct_class = Types::IntelligenceNotificationFilter

    IntelligenceNotificationServiceNameList.member = Shapes::ShapeRef.new(shape: IntelligenceNotificationServiceName)

    IntelligenceNotificationTarget.add_member(:type, Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetType, required: true, location_name: "type"))
    IntelligenceNotificationTarget.add_member(:arn, Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetArnString, required: true, location_name: "arn"))
    IntelligenceNotificationTarget.add_member(:metadata, Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetMetadataMap, location_name: "metadata"))
    IntelligenceNotificationTarget.struct_class = Types::IntelligenceNotificationTarget

    IntelligenceNotificationTargetEntry.add_member(:target_id, Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetEntryTargetIdString, location_name: "targetId"))
    IntelligenceNotificationTargetEntry.add_member(:target, Shapes::ShapeRef.new(shape: IntelligenceNotificationTarget, required: true, location_name: "target"))
    IntelligenceNotificationTargetEntry.add_member(:filter, Shapes::ShapeRef.new(shape: IntelligenceNotificationFilter, location_name: "filter"))
    IntelligenceNotificationTargetEntry.struct_class = Types::IntelligenceNotificationTargetEntry

    IntelligenceNotificationTargetList.member = Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetEntry)

    IntelligenceNotificationTargetMetadataMap.key = Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetMetadataMapKeyString)
    IntelligenceNotificationTargetMetadataMap.value = Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetMetadataMapValueString)

    IntelligenceServiceNameList.member = Shapes::ShapeRef.new(shape: ServiceName)

    IntelligenceTagMap.key = Shapes::ShapeRef.new(shape: String)
    IntelligenceTagMap.value = Shapes::ShapeRef.new(shape: String)

    IntelligenceTimeRange.add_member(:start, Shapes::ShapeRef.new(shape: Timestamp, location_name: "start"))
    IntelligenceTimeRange.add_member(:end, Shapes::ShapeRef.new(shape: Timestamp, location_name: "end"))
    IntelligenceTimeRange.struct_class = Types::IntelligenceTimeRange

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:error_code, Shapes::ShapeRef.new(shape: String, location_name: "errorCode"))
    InternalServerException.struct_class = Types::InternalServerException

    KeyFilter.add_member(:key, Shapes::ShapeRef.new(shape: KeyFilterKey, required: true, location_name: "key"))
    KeyFilter.add_member(:values, Shapes::ShapeRef.new(shape: KeyFilterValues, location_name: "values"))
    KeyFilter.struct_class = Types::KeyFilter

    KeyFilterList.member = Shapes::ShapeRef.new(shape: KeyFilter)

    KeyFilterValues.member = Shapes::ShapeRef.new(shape: KeyFilterValue)

    LabelCountMap.key = Shapes::ShapeRef.new(shape: LabelCountMapKeyString)
    LabelCountMap.value = Shapes::ShapeRef.new(shape: Integer)

    LatestPassedFilter.add_member(:endpoint_arn, Shapes::ShapeRef.new(shape: LatestPassedFilterEndpointArnString, location_name: "endpointArn"))
    LatestPassedFilter.struct_class = Types::LatestPassedFilter

    ListAccessGrantsInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, location_name: "domainId"))
    ListAccessGrantsInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, location_name: "spaceId"))
    ListAccessGrantsInput.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, location_name: "principalId"))
    ListAccessGrantsInput.add_member(:principal_type, Shapes::ShapeRef.new(shape: AccessGrantPrincipalType, location_name: "principalType"))
    ListAccessGrantsInput.add_member(:permission, Shapes::ShapeRef.new(shape: AccessGrantPermission, location_name: "permission"))
    ListAccessGrantsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListAccessGrantsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAccessGrantsInputMaxResultsInteger, location_name: "maxResults"))
    ListAccessGrantsInput.struct_class = Types::ListAccessGrantsInput

    ListAccessGrantsOutput.add_member(:items, Shapes::ShapeRef.new(shape: AccessGrantSummaryList, required: true, location_name: "items"))
    ListAccessGrantsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListAccessGrantsOutput.struct_class = Types::ListAccessGrantsOutput

    ListAccessProfilesInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    ListAccessProfilesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListAccessProfilesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAccessProfilesInputMaxResultsInteger, location_name: "maxResults"))
    ListAccessProfilesInput.struct_class = Types::ListAccessProfilesInput

    ListAccessProfilesOutput.add_member(:items, Shapes::ShapeRef.new(shape: AccessProfileSummaryList, required: true, location_name: "items"))
    ListAccessProfilesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListAccessProfilesOutput.struct_class = Types::ListAccessProfilesOutput

    ListAlertsInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    ListAlertsInput.add_member(:filter_criteria, Shapes::ShapeRef.new(shape: AlertFilterCriteria, location_name: "filterCriteria"))
    ListAlertsInput.add_member(:sort_by, Shapes::ShapeRef.new(shape: AlertSortField, location_name: "sortBy"))
    ListAlertsInput.add_member(:sort_order, Shapes::ShapeRef.new(shape: AlertSortOrder, location_name: "sortOrder"))
    ListAlertsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListAlertsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAlertsInputMaxResultsInteger, location_name: "maxResults"))
    ListAlertsInput.struct_class = Types::ListAlertsInput

    ListAlertsOutput.add_member(:items, Shapes::ShapeRef.new(shape: AlertSummaryList, required: true, location_name: "items"))
    ListAlertsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListAlertsOutput.struct_class = Types::ListAlertsOutput

    ListAnomaliesInput.add_member(:time_range, Shapes::ShapeRef.new(shape: IntelligenceTimeRange, location_name: "timeRange"))
    ListAnomaliesInput.add_member(:services, Shapes::ShapeRef.new(shape: IntelligenceServiceNameList, location_name: "services"))
    ListAnomaliesInput.add_member(:signal_types, Shapes::ShapeRef.new(shape: AnomalySignalTypeList, location_name: "signalTypes"))
    ListAnomaliesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAnomaliesInputMaxResultsInteger, location_name: "maxResults"))
    ListAnomaliesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAnomaliesInput.add_member(:severity, Shapes::ShapeRef.new(shape: Severity, location_name: "severity"))
    ListAnomaliesInput.add_member(:source_account_id, Shapes::ShapeRef.new(shape: SourceAccountIdList, location_name: "sourceAccountId"))
    ListAnomaliesInput.add_member(:anomaly_ids, Shapes::ShapeRef.new(shape: AnomalyIdList, location_name: "anomalyIds"))
    ListAnomaliesInput.struct_class = Types::ListAnomaliesInput

    ListAnomaliesOutput.add_member(:items, Shapes::ShapeRef.new(shape: AnomalyList, required: true, location_name: "items"))
    ListAnomaliesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAnomaliesOutput.struct_class = Types::ListAnomaliesOutput

    ListDomainAccessGrantsForOrganizationInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, location_name: "domainId"))
    ListDomainAccessGrantsForOrganizationInput.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, location_name: "principalId"))
    ListDomainAccessGrantsForOrganizationInput.add_member(:principal_type, Shapes::ShapeRef.new(shape: OrganizationGrantPrincipalType, location_name: "principalType"))
    ListDomainAccessGrantsForOrganizationInput.add_member(:permission, Shapes::ShapeRef.new(shape: OrganizationGrantPermission, location_name: "permission"))
    ListDomainAccessGrantsForOrganizationInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDomainAccessGrantsForOrganizationInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListDomainAccessGrantsForOrganizationInputMaxResultsInteger, location_name: "maxResults"))
    ListDomainAccessGrantsForOrganizationInput.struct_class = Types::ListDomainAccessGrantsForOrganizationInput

    ListDomainAccessGrantsForOrganizationOutput.add_member(:items, Shapes::ShapeRef.new(shape: OrganizationAccessGrantSummaryList, required: true, location_name: "items"))
    ListDomainAccessGrantsForOrganizationOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDomainAccessGrantsForOrganizationOutput.struct_class = Types::ListDomainAccessGrantsForOrganizationOutput

    ListDomainsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDomainsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListDomainsInputMaxResultsInteger, location_name: "maxResults"))
    ListDomainsInput.struct_class = Types::ListDomainsInput

    ListDomainsOutput.add_member(:items, Shapes::ShapeRef.new(shape: DomainSummaryList, required: true, location_name: "items"))
    ListDomainsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDomainsOutput.struct_class = Types::ListDomainsOutput

    ListExperimentRunsInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    ListExperimentRunsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListExperimentRunsInputMaxResultsInteger, location_name: "maxResults"))
    ListExperimentRunsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListExperimentRunsInput.struct_class = Types::ListExperimentRunsInput

    ListExperimentRunsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ExperimentRunSummaryList, required: true, location_name: "items"))
    ListExperimentRunsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListExperimentRunsOutput.struct_class = Types::ListExperimentRunsOutput

    ListExperimentsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListExperimentsInputMaxResultsInteger, location_name: "maxResults"))
    ListExperimentsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListExperimentsInput.add_member(:experiment_type, Shapes::ShapeRef.new(shape: ExperimentType, location_name: "experimentType"))
    ListExperimentsInput.add_member(:target_service_name, Shapes::ShapeRef.new(shape: ListExperimentsInputTargetServiceNameString, location_name: "targetServiceName"))
    ListExperimentsInput.add_member(:created_after, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAfter"))
    ListExperimentsInput.add_member(:created_before, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdBefore"))
    ListExperimentsInput.struct_class = Types::ListExperimentsInput

    ListExperimentsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ExperimentSummaryList, required: true, location_name: "items"))
    ListExperimentsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListExperimentsOutput.struct_class = Types::ListExperimentsOutput

    ListIntegrationsInput.add_member(:integration_type, Shapes::ShapeRef.new(shape: IntegrationType, location_name: "integrationType"))
    ListIntegrationsInput.add_member(:status, Shapes::ShapeRef.new(shape: IntegrationStatus, location_name: "status"))
    ListIntegrationsInput.add_member(:name, Shapes::ShapeRef.new(shape: String, location_name: "name"))
    ListIntegrationsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListIntegrationsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListIntegrationsInputMaxResultsInteger, location_name: "maxResults"))
    ListIntegrationsInput.struct_class = Types::ListIntegrationsInput

    ListIntegrationsOutput.add_member(:items, Shapes::ShapeRef.new(shape: IntegrationList, required: true, location_name: "items"))
    ListIntegrationsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListIntegrationsOutput.struct_class = Types::ListIntegrationsOutput

    ListLookupsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListLookupsRequestMaxResultsInteger, location_name: "maxResults"))
    ListLookupsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListLookupsRequest.struct_class = Types::ListLookupsRequest

    ListLookupsResponse.add_member(:items, Shapes::ShapeRef.new(shape: LookupSummaryList, required: true, location_name: "items"))
    ListLookupsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListLookupsResponse.struct_class = Types::ListLookupsResponse

    ListObservationsInput.add_member(:filters, Shapes::ShapeRef.new(shape: ObservationFilters, location_name: "filters"))
    ListObservationsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListObservationsInputMaxResultsInteger, location_name: "maxResults"))
    ListObservationsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListObservationsInput.add_member(:observation_ids, Shapes::ShapeRef.new(shape: ObservationIdList, location_name: "observationIds"))
    ListObservationsInput.struct_class = Types::ListObservationsInput

    ListObservationsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ObservationList, required: true, location_name: "items"))
    ListObservationsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListObservationsOutput.struct_class = Types::ListObservationsOutput

    ListOmniDashboardsInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    ListOmniDashboardsInput.add_member(:name_prefix, Shapes::ShapeRef.new(shape: ListOmniDashboardsInputNamePrefixString, location_name: "namePrefix"))
    ListOmniDashboardsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListOmniDashboardsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListOmniDashboardsInputMaxResultsInteger, location_name: "maxResults"))
    ListOmniDashboardsInput.struct_class = Types::ListOmniDashboardsInput

    ListOmniDashboardsOutput.add_member(:items, Shapes::ShapeRef.new(shape: OmniDashboardSummaryList, required: true, location_name: "items"))
    ListOmniDashboardsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListOmniDashboardsOutput.struct_class = Types::ListOmniDashboardsOutput

    ListOmniSlosInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    ListOmniSlosInput.add_member(:filter_criteria, Shapes::ShapeRef.new(shape: SloFilterCriteria, location_name: "filterCriteria"))
    ListOmniSlosInput.add_member(:sort_by, Shapes::ShapeRef.new(shape: SloSortField, location_name: "sortBy"))
    ListOmniSlosInput.add_member(:sort_order, Shapes::ShapeRef.new(shape: SloSortOrder, location_name: "sortOrder"))
    ListOmniSlosInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListOmniSlosInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListOmniSlosInputMaxResultsInteger, location_name: "maxResults"))
    ListOmniSlosInput.struct_class = Types::ListOmniSlosInput

    ListOmniSlosOutput.add_member(:items, Shapes::ShapeRef.new(shape: OmniSloSummaryList, required: true, location_name: "items"))
    ListOmniSlosOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListOmniSlosOutput.struct_class = Types::ListOmniSlosOutput

    ListSpacesForOrganizationInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListSpacesForOrganizationInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListSpacesForOrganizationInputMaxResultsInteger, location_name: "maxResults"))
    ListSpacesForOrganizationInput.struct_class = Types::ListSpacesForOrganizationInput

    ListSpacesForOrganizationOutput.add_member(:items, Shapes::ShapeRef.new(shape: SpaceSummaryList, required: true, location_name: "items"))
    ListSpacesForOrganizationOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListSpacesForOrganizationOutput.struct_class = Types::ListSpacesForOrganizationOutput

    ListSpacesInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, location_name: "domainId"))
    ListSpacesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListSpacesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListSpacesInputMaxResultsInteger, location_name: "maxResults"))
    ListSpacesInput.struct_class = Types::ListSpacesInput

    ListSpacesOutput.add_member(:items, Shapes::ShapeRef.new(shape: SpaceSummaryList, required: true, location_name: "items"))
    ListSpacesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListSpacesOutput.struct_class = Types::ListSpacesOutput

    ListTelemetryFieldsRequest.add_member(:data_set_name, Shapes::ShapeRef.new(shape: ListTelemetryFieldsRequestDataSetNameString, required: true, location_name: "dataSetName"))
    ListTelemetryFieldsRequest.add_member(:telemetry_type, Shapes::ShapeRef.new(shape: TelemetryType, location_name: "telemetryType"))
    ListTelemetryFieldsRequest.add_member(:start_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startTime"))
    ListTelemetryFieldsRequest.add_member(:end_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endTime"))
    ListTelemetryFieldsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListTelemetryFieldsRequest.struct_class = Types::ListTelemetryFieldsRequest

    ListTelemetryFieldsResponse.add_member(:fields, Shapes::ShapeRef.new(shape: FieldList, required: true, location_name: "fields"))
    ListTelemetryFieldsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListTelemetryFieldsResponse.struct_class = Types::ListTelemetryFieldsResponse

    ListTelemetryQuerySessionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListTelemetryQuerySessionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListTelemetryQuerySessionsRequestMaxResultsInteger, location_name: "maxResults"))
    ListTelemetryQuerySessionsRequest.struct_class = Types::ListTelemetryQuerySessionsRequest

    ListTelemetryQuerySessionsResponse.add_member(:sessions, Shapes::ShapeRef.new(shape: SessionSummaryList, required: true, location_name: "sessions"))
    ListTelemetryQuerySessionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListTelemetryQuerySessionsResponse.struct_class = Types::ListTelemetryQuerySessionsResponse

    ListViewsRequest.add_member(:type, Shapes::ShapeRef.new(shape: ViewType, location_name: "type"))
    ListViewsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListViewsRequestMaxResultsInteger, location_name: "maxResults"))
    ListViewsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListViewsRequest.struct_class = Types::ListViewsRequest

    ListViewsResponse.add_member(:items, Shapes::ShapeRef.new(shape: ViewSummaryList, required: true, location_name: "items"))
    ListViewsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListViewsResponse.struct_class = Types::ListViewsResponse

    LogEvidenceDetails.add_member(:status_class, Shapes::ShapeRef.new(shape: LogEvidenceDetailsStatusClassString, location_name: "statusClass"))
    LogEvidenceDetails.add_member(:status_code_field, Shapes::ShapeRef.new(shape: LogEvidenceDetailsStatusCodeFieldString, location_name: "statusCodeField"))
    LogEvidenceDetails.struct_class = Types::LogEvidenceDetails

    LogMetadata.add_member(:attributes, Shapes::ShapeRef.new(shape: LogMetadataAttributeMap, location_name: "attributes"))
    LogMetadata.struct_class = Types::LogMetadata

    LogMetadataAttributeMap.key = Shapes::ShapeRef.new(shape: String)
    LogMetadataAttributeMap.value = Shapes::ShapeRef.new(shape: String)

    LogMetadataList.member = Shapes::ShapeRef.new(shape: LogMetadata)

    LookupColumnList.member = Shapes::ShapeRef.new(shape: LookupColumnName)

    LookupSummary.add_member(:name, Shapes::ShapeRef.new(shape: LookupName, required: true, location_name: "name"))
    LookupSummary.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    LookupSummary.add_member(:description, Shapes::ShapeRef.new(shape: LookupDescription, location_name: "description"))
    LookupSummary.add_member(:columns, Shapes::ShapeRef.new(shape: LookupColumnList, required: true, location_name: "columns"))
    LookupSummary.add_member(:row_count, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "rowCount"))
    LookupSummary.add_member(:size_bytes, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "sizeBytes"))
    LookupSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    LookupSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    LookupSummary.struct_class = Types::LookupSummary

    LookupSummaryList.member = Shapes::ShapeRef.new(shape: LookupSummary)

    Metadata.add_member(:metrics, Shapes::ShapeRef.new(shape: MetricMetadataList, location_name: "metrics"))
    Metadata.add_member(:semantics, Shapes::ShapeRef.new(shape: NodeSemantics, location_name: "semantics"))
    Metadata.add_member(:logs, Shapes::ShapeRef.new(shape: LogMetadataList, location_name: "logs"))
    Metadata.add_member(:traces, Shapes::ShapeRef.new(shape: TraceMetadataList, location_name: "traces"))
    Metadata.add_member(:profiles, Shapes::ShapeRef.new(shape: ProfileMetadataList, location_name: "profiles"))
    Metadata.struct_class = Types::Metadata

    MetadataAttributeMap.key = Shapes::ShapeRef.new(shape: String)
    MetadataAttributeMap.value = Shapes::ShapeRef.new(shape: String)

    MetricCountDrop.add_member(:zero_count, Shapes::ShapeRef.new(shape: MetricCountDropZeroCountInteger, location_name: "zeroCount"))
    MetricCountDrop.add_member(:tail_probability, Shapes::ShapeRef.new(shape: MetricCountDropTailProbabilityDouble, location_name: "tailProbability"))
    MetricCountDrop.struct_class = Types::MetricCountDrop

    MetricEvidenceDetails.add_member(:signal_loss, Shapes::ShapeRef.new(shape: MetricSignalLoss, location_name: "signalLoss"))
    MetricEvidenceDetails.add_member(:signal_onset, Shapes::ShapeRef.new(shape: MetricSignalOnset, location_name: "signalOnset"))
    MetricEvidenceDetails.add_member(:count_drop, Shapes::ShapeRef.new(shape: MetricCountDrop, location_name: "countDrop"))
    MetricEvidenceDetails.struct_class = Types::MetricEvidenceDetails

    MetricMetadata.add_member(:name, Shapes::ShapeRef.new(shape: String, location_name: "name"))
    MetricMetadata.add_member(:preferred_stat, Shapes::ShapeRef.new(shape: String, location_name: "preferredStat"))
    MetricMetadata.add_member(:metric_type, Shapes::ShapeRef.new(shape: String, location_name: "metricType"))
    MetricMetadata.add_member(:attributes, Shapes::ShapeRef.new(shape: MetadataAttributeMap, location_name: "attributes"))
    MetricMetadata.add_member(:semantics, Shapes::ShapeRef.new(shape: MetricSemantics, location_name: "semantics"))
    MetricMetadata.add_member(:aggregation_temporality, Shapes::ShapeRef.new(shape: MetricAggregationTemporality, location_name: "aggregationTemporality"))
    MetricMetadata.add_member(:monotonicity, Shapes::ShapeRef.new(shape: MetricMonotonicity, location_name: "monotonicity"))
    MetricMetadata.add_member(:operations, Shapes::ShapeRef.new(shape: MetricOperationList, location_name: "operations"))
    MetricMetadata.struct_class = Types::MetricMetadata

    MetricMetadataList.member = Shapes::ShapeRef.new(shape: MetricMetadata)

    MetricOperationList.member = Shapes::ShapeRef.new(shape: OperationName)

    MetricSemantics.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    MetricSemantics.add_member(:unit, Shapes::ShapeRef.new(shape: String, location_name: "unit"))
    MetricSemantics.struct_class = Types::MetricSemantics

    MetricSignalLoss.add_member(:last_reported_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastReportedAt"))
    MetricSignalLoss.add_member(:missing_minutes, Shapes::ShapeRef.new(shape: MetricSignalLossMissingMinutesInteger, location_name: "missingMinutes"))
    MetricSignalLoss.add_member(:last_value, Shapes::ShapeRef.new(shape: Double, location_name: "lastValue"))
    MetricSignalLoss.struct_class = Types::MetricSignalLoss

    MetricSignalOnset.add_member(:first_value, Shapes::ShapeRef.new(shape: Double, location_name: "firstValue"))
    MetricSignalOnset.add_member(:absent_minutes, Shapes::ShapeRef.new(shape: MetricSignalOnsetAbsentMinutesInteger, location_name: "absentMinutes"))
    MetricSignalOnset.struct_class = Types::MetricSignalOnset

    NoData.add_member(:treat_as, Shapes::ShapeRef.new(shape: AlertState, required: true, location_name: "treatAs"))
    NoData.struct_class = Types::NoData

    Node.add_member(:node_id, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "nodeId"))
    Node.add_member(:node_type, Shapes::ShapeRef.new(shape: NodeType, location_name: "nodeType"))
    Node.add_member(:name, Shapes::ShapeRef.new(shape: ContextGraphName, location_name: "name"))
    Node.add_member(:alternate_names, Shapes::ShapeRef.new(shape: StringSet, location_name: "alternateNames"))
    Node.add_member(:tags, Shapes::ShapeRef.new(shape: IntelligenceTagMap, location_name: "tags"))
    Node.add_member(:node_properties, Shapes::ShapeRef.new(shape: NodeProperties, location_name: "nodeProperties"))
    Node.add_member(:telemetry_attributes, Shapes::ShapeRef.new(shape: ContextGraphAttributeMap, location_name: "telemetryAttributes"))
    Node.add_member(:operation_details, Shapes::ShapeRef.new(shape: OperationDetails, location_name: "operationDetails"))
    Node.add_member(:signal_types, Shapes::ShapeRef.new(shape: SignalSet, location_name: "signalTypes"))
    Node.add_member(:sources, Shapes::ShapeRef.new(shape: SourceSet, location_name: "sources"))
    Node.add_member(:metadata, Shapes::ShapeRef.new(shape: Metadata, location_name: "metadata"))
    Node.add_member(:first_observed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "firstObservedAt"))
    Node.add_member(:last_observed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastObservedAt"))
    Node.add_member(:edges, Shapes::ShapeRef.new(shape: EdgeList, location_name: "edges"))
    Node.struct_class = Types::Node

    NodeCategorySet.member = Shapes::ShapeRef.new(shape: NodeCategory)

    NodeFilters.add_member(:node_id, Shapes::ShapeRef.new(shape: ContextGraphId, location_name: "nodeId"))
    NodeFilters.add_member(:node_type, Shapes::ShapeRef.new(shape: NodeType, location_name: "nodeType"))
    NodeFilters.add_member(:name, Shapes::ShapeRef.new(shape: ContextGraphName, location_name: "name"))
    NodeFilters.add_member(:tags, Shapes::ShapeRef.new(shape: KeyFilterList, location_name: "tags"))
    NodeFilters.add_member(:telemetry_attributes, Shapes::ShapeRef.new(shape: KeyFilterList, location_name: "telemetryAttributes"))
    NodeFilters.add_member(:region, Shapes::ShapeRef.new(shape: StringSet, location_name: "region"))
    NodeFilters.add_member(:cloud_provider, Shapes::ShapeRef.new(shape: StringSet, location_name: "cloudProvider"))
    NodeFilters.add_member(:source_account_id, Shapes::ShapeRef.new(shape: StringSet, location_name: "sourceAccountId"))
    NodeFilters.add_member(:namespace, Shapes::ShapeRef.new(shape: StringSet, location_name: "namespace"))
    NodeFilters.add_member(:category, Shapes::ShapeRef.new(shape: NodeCategorySet, location_name: "category"))
    NodeFilters.add_member(:stage, Shapes::ShapeRef.new(shape: StringSet, location_name: "stage"))
    NodeFilters.add_member(:sources, Shapes::ShapeRef.new(shape: SourceSet, location_name: "sources"))
    NodeFilters.struct_class = Types::NodeFilters

    NodeList.member = Shapes::ShapeRef.new(shape: Node)

    NodeProperties.add_member(:region, Shapes::ShapeRef.new(shape: String, location_name: "region"))
    NodeProperties.add_member(:cloud_provider, Shapes::ShapeRef.new(shape: String, location_name: "cloudProvider"))
    NodeProperties.add_member(:source_account_id, Shapes::ShapeRef.new(shape: String, location_name: "sourceAccountId"))
    NodeProperties.add_member(:namespace, Shapes::ShapeRef.new(shape: String, location_name: "namespace"))
    NodeProperties.add_member(:category, Shapes::ShapeRef.new(shape: NodeCategory, location_name: "category"))
    NodeProperties.add_member(:stage, Shapes::ShapeRef.new(shape: String, location_name: "stage"))
    NodeProperties.struct_class = Types::NodeProperties

    NodeSemantics.add_member(:purpose, Shapes::ShapeRef.new(shape: String, location_name: "purpose"))
    NodeSemantics.add_member(:language, Shapes::ShapeRef.new(shape: String, location_name: "language"))
    NodeSemantics.add_member(:framework, Shapes::ShapeRef.new(shape: String, location_name: "framework"))
    NodeSemantics.add_member(:kind, Shapes::ShapeRef.new(shape: String, location_name: "kind"))
    NodeSemantics.add_member(:repository, Shapes::ShapeRef.new(shape: String, location_name: "repository"))
    NodeSemantics.struct_class = Types::NodeSemantics

    NotificationRule.add_member(:trigger, Shapes::ShapeRef.new(shape: NotificationTrigger, required: true, location_name: "trigger"))
    NotificationRule.add_member(:target, Shapes::ShapeRef.new(shape: NotificationTarget, required: true, location_name: "target"))
    NotificationRule.struct_class = Types::NotificationRule

    NotificationRuleList.member = Shapes::ShapeRef.new(shape: NotificationRule)

    NotificationTarget.add_member(:type, Shapes::ShapeRef.new(shape: NotificationTargetType, required: true, location_name: "type"))
    NotificationTarget.add_member(:arn, Shapes::ShapeRef.new(shape: NotificationTargetArnString, required: true, location_name: "arn"))
    NotificationTarget.add_member(:metadata, Shapes::ShapeRef.new(shape: NotificationTargetMetadataMap, location_name: "metadata"))
    NotificationTarget.struct_class = Types::NotificationTarget

    NotificationTargetMetadataMap.key = Shapes::ShapeRef.new(shape: NotificationTargetMetadataMapKeyString)
    NotificationTargetMetadataMap.value = Shapes::ShapeRef.new(shape: NotificationTargetMetadataMapValueString)

    NotificationTrigger.add_member(:state_values, Shapes::ShapeRef.new(shape: AlertStateList, location_name: "stateValues"))
    NotificationTrigger.struct_class = Types::NotificationTrigger

    OAuthClientCredential.add_member(:client_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "clientId"))
    OAuthClientCredential.add_member(:client_secret, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "clientSecret"))
    OAuthClientCredential.add_member(:provider_id, Shapes::ShapeRef.new(shape: String, location_name: "providerId"))
    OAuthClientCredential.struct_class = Types::OAuthClientCredential

    OAuthCodeCredential.add_member(:auth_code, Shapes::ShapeRef.new(shape: OAuthCodeCredentialAuthCodeString, required: true, location_name: "authCode"))
    OAuthCodeCredential.struct_class = Types::OAuthCodeCredential

    Observation.add_member(:observation_id, Shapes::ShapeRef.new(shape: ObservationId, required: true, location_name: "observationId"))
    Observation.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    Observation.add_member(:title, Shapes::ShapeRef.new(shape: ObservationTitle, required: true, location_name: "title"))
    Observation.add_member(:summary, Shapes::ShapeRef.new(shape: ObservationSummaryText, required: true, location_name: "summary"))
    Observation.add_member(:severity, Shapes::ShapeRef.new(shape: ObservationSeverity, required: true, location_name: "severity"))
    Observation.add_member(:status, Shapes::ShapeRef.new(shape: ObservationStatus, required: true, location_name: "status"))
    Observation.add_member(:reasoning, Shapes::ShapeRef.new(shape: ObservationReasoning, required: true, location_name: "reasoning"))
    Observation.add_member(:anomalies, Shapes::ShapeRef.new(shape: ObservationAnomalyList, required: true, location_name: "anomalies"))
    Observation.add_member(:affected_nodes, Shapes::ShapeRef.new(shape: ObservationNodeList, location_name: "affectedNodes"))
    Observation.add_member(:related_changes, Shapes::ShapeRef.new(shape: RelatedChangeList, location_name: "relatedChanges"))
    Observation.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    Observation.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    Observation.struct_class = Types::Observation

    ObservationAnomalyList.member = Shapes::ShapeRef.new(shape: String)

    ObservationFilters.add_member(:status, Shapes::ShapeRef.new(shape: ObservationStatusList, location_name: "status"))
    ObservationFilters.add_member(:severity, Shapes::ShapeRef.new(shape: ObservationSeverityList, location_name: "severity"))
    ObservationFilters.add_member(:services, Shapes::ShapeRef.new(shape: IntelligenceServiceNameList, location_name: "services"))
    ObservationFilters.add_member(:time_range, Shapes::ShapeRef.new(shape: IntelligenceTimeRange, location_name: "timeRange"))
    ObservationFilters.struct_class = Types::ObservationFilters

    ObservationIdList.member = Shapes::ShapeRef.new(shape: ObservationId)

    ObservationList.member = Shapes::ShapeRef.new(shape: Observation)

    ObservationNode.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    ObservationNode.add_member(:node_type, Shapes::ShapeRef.new(shape: NodeType, required: true, location_name: "nodeType"))
    ObservationNode.add_member(:account_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "accountId"))
    ObservationNode.add_member(:source_account_id, Shapes::ShapeRef.new(shape: String, location_name: "sourceAccountId"))
    ObservationNode.add_member(:region, Shapes::ShapeRef.new(shape: String, required: true, location_name: "region"))
    ObservationNode.add_member(:cloud_provider, Shapes::ShapeRef.new(shape: String, required: true, location_name: "cloudProvider"))
    ObservationNode.add_member(:node_id, Shapes::ShapeRef.new(shape: String, location_name: "nodeId"))
    ObservationNode.struct_class = Types::ObservationNode

    ObservationNodeList.member = Shapes::ShapeRef.new(shape: ObservationNode)

    ObservationSeverityList.member = Shapes::ShapeRef.new(shape: ObservationSeverity)

    ObservationStatusList.member = Shapes::ShapeRef.new(shape: ObservationStatus)

    OmniDashboard.add_member(:dashboard_id, Shapes::ShapeRef.new(shape: DashboardId, required: true, location_name: "dashboardId"))
    OmniDashboard.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    OmniDashboard.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    OmniDashboard.add_member(:body, Shapes::ShapeRef.new(shape: String, required: true, location_name: "body"))
    OmniDashboard.add_member(:created_by, Shapes::ShapeRef.new(shape: String, required: true, location_name: "createdBy"))
    OmniDashboard.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    OmniDashboard.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    OmniDashboard.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    OmniDashboard.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OmniDashboard.struct_class = Types::OmniDashboard

    OmniDashboardSummary.add_member(:dashboard_id, Shapes::ShapeRef.new(shape: DashboardId, required: true, location_name: "dashboardId"))
    OmniDashboardSummary.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    OmniDashboardSummary.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    OmniDashboardSummary.add_member(:created_by, Shapes::ShapeRef.new(shape: String, required: true, location_name: "createdBy"))
    OmniDashboardSummary.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    OmniDashboardSummary.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    OmniDashboardSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    OmniDashboardSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OmniDashboardSummary.struct_class = Types::OmniDashboardSummary

    OmniDashboardSummaryList.member = Shapes::ShapeRef.new(shape: OmniDashboardSummary)

    OmniSlo.add_member(:name, Shapes::ShapeRef.new(shape: SloName, required: true, location_name: "name"))
    OmniSlo.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, required: true, location_name: "sloId"))
    OmniSlo.add_member(:description, Shapes::ShapeRef.new(shape: SloDescription, location_name: "description"))
    OmniSlo.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    OmniSlo.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    OmniSlo.add_member(:service_attributes, Shapes::ShapeRef.new(shape: SloServiceAttributes, location_name: "serviceAttributes"))
    OmniSlo.add_member(:sli, Shapes::ShapeRef.new(shape: Sli, required: true, location_name: "sli"))
    OmniSlo.add_member(:objective, Shapes::ShapeRef.new(shape: SloObjective, required: true, location_name: "objective"))
    OmniSlo.add_member(:revision, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "revision"))
    OmniSlo.add_member(:state, Shapes::ShapeRef.new(shape: SloStateInfo, location_name: "state"))
    OmniSlo.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OmniSlo.add_member(:slo_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "sloArn"))
    OmniSlo.struct_class = Types::OmniSlo

    OmniSloSummary.add_member(:name, Shapes::ShapeRef.new(shape: SloName, required: true, location_name: "name"))
    OmniSloSummary.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, required: true, location_name: "sloId"))
    OmniSloSummary.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    OmniSloSummary.add_member(:service_attributes, Shapes::ShapeRef.new(shape: SloServiceAttributes, location_name: "serviceAttributes"))
    OmniSloSummary.add_member(:objective, Shapes::ShapeRef.new(shape: SloObjective, location_name: "objective"))
    OmniSloSummary.add_member(:state, Shapes::ShapeRef.new(shape: SloStateInfo, location_name: "state"))
    OmniSloSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OmniSloSummary.add_member(:slo_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "sloArn"))
    OmniSloSummary.struct_class = Types::OmniSloSummary

    OmniSloSummaryList.member = Shapes::ShapeRef.new(shape: OmniSloSummary)

    OperationDetails.key = Shapes::ShapeRef.new(shape: OperationName)
    OperationDetails.value = Shapes::ShapeRef.new(shape: OperationIdentifierSets)

    OperationIdentifierSet.key = Shapes::ShapeRef.new(shape: OperationIdentifierKey)
    OperationIdentifierSet.value = Shapes::ShapeRef.new(shape: OperationIdentifierValue)

    OperationIdentifierSets.member = Shapes::ShapeRef.new(shape: OperationIdentifierSet)

    OrganizationAccessGrant.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    OrganizationAccessGrant.add_member(:grant_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "grantArn"))
    OrganizationAccessGrant.add_member(:name, Shapes::ShapeRef.new(shape: OrganizationAccessGrantNameString, location_name: "name"))
    OrganizationAccessGrant.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    OrganizationAccessGrant.add_member(:principal, Shapes::ShapeRef.new(shape: OrganizationAccessGrantPrincipal, required: true, location_name: "principal"))
    OrganizationAccessGrant.add_member(:permission, Shapes::ShapeRef.new(shape: OrganizationGrantPermission, required: true, location_name: "permission"))
    OrganizationAccessGrant.add_member(:grant_type, Shapes::ShapeRef.new(shape: AccessGrantType, required: true, location_name: "grantType"))
    OrganizationAccessGrant.add_member(:created_by, Shapes::ShapeRef.new(shape: String, required: true, location_name: "createdBy"))
    OrganizationAccessGrant.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    OrganizationAccessGrant.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OrganizationAccessGrant.struct_class = Types::OrganizationAccessGrant

    OrganizationAccessGrantPrincipal.add_member(:principal_type, Shapes::ShapeRef.new(shape: OrganizationGrantPrincipalType, required: true, location_name: "principalType"))
    OrganizationAccessGrantPrincipal.add_member(:principal_id, Shapes::ShapeRef.new(shape: OrganizationPrincipalId, location_name: "principalId"))
    OrganizationAccessGrantPrincipal.add_member(:principal_attributes, Shapes::ShapeRef.new(shape: AccessGrantPrincipalAttributeList, location_name: "principalAttributes"))
    OrganizationAccessGrantPrincipal.struct_class = Types::OrganizationAccessGrantPrincipal

    OrganizationAccessGrantSummary.add_member(:grant_id, Shapes::ShapeRef.new(shape: GrantId, required: true, location_name: "grantId"))
    OrganizationAccessGrantSummary.add_member(:grant_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "grantArn"))
    OrganizationAccessGrantSummary.add_member(:name, Shapes::ShapeRef.new(shape: OrganizationAccessGrantSummaryNameString, location_name: "name"))
    OrganizationAccessGrantSummary.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    OrganizationAccessGrantSummary.add_member(:principal, Shapes::ShapeRef.new(shape: OrganizationAccessGrantPrincipal, required: true, location_name: "principal"))
    OrganizationAccessGrantSummary.add_member(:permission, Shapes::ShapeRef.new(shape: OrganizationGrantPermission, required: true, location_name: "permission"))
    OrganizationAccessGrantSummary.add_member(:grant_type, Shapes::ShapeRef.new(shape: AccessGrantType, required: true, location_name: "grantType"))
    OrganizationAccessGrantSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    OrganizationAccessGrantSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OrganizationAccessGrantSummary.struct_class = Types::OrganizationAccessGrantSummary

    OrganizationAccessGrantSummaryList.member = Shapes::ShapeRef.new(shape: OrganizationAccessGrantSummary)

    OrganizationDomain.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    OrganizationDomain.add_member(:domain_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "domainArn"))
    OrganizationDomain.add_member(:name, Shapes::ShapeRef.new(shape: OrganizationDomainNameString, location_name: "name"))
    OrganizationDomain.add_member(:domain_endpoint_url, Shapes::ShapeRef.new(shape: String, required: true, location_name: "domainEndpointUrl"))
    OrganizationDomain.add_member(:custom_endpoint_urls, Shapes::ShapeRef.new(shape: StringList, location_name: "customEndpointUrls"))
    OrganizationDomain.add_member(:organization_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "organizationId"))
    OrganizationDomain.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "ownerAccountId"))
    OrganizationDomain.add_member(:identity_providers, Shapes::ShapeRef.new(shape: IdentityProviderList, required: true, location_name: "identityProviders"))
    OrganizationDomain.add_member(:identity_provider_configuration, Shapes::ShapeRef.new(shape: IdentityProviderConfiguration, location_name: "identityProviderConfiguration"))
    OrganizationDomain.add_member(:identity_center_application_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "identityCenterApplicationArn"))
    OrganizationDomain.add_member(:region, Shapes::ShapeRef.new(shape: String, required: true, location_name: "region"))
    OrganizationDomain.add_member(:status, Shapes::ShapeRef.new(shape: DomainStatus, required: true, location_name: "status"))
    OrganizationDomain.add_member(:domain_access_role_arn, Shapes::ShapeRef.new(shape: IamRoleArn, location_name: "domainAccessRoleArn"))
    OrganizationDomain.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    OrganizationDomain.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OrganizationDomain.struct_class = Types::OrganizationDomain

    PartialResults.add_member(:partial_results_detected, Shapes::ShapeRef.new(shape: Boolean, location_name: "partialResultsDetected"))
    PartialResults.struct_class = Types::PartialResults

    PassLabelList.member = Shapes::ShapeRef.new(shape: EvaluatorLabel)

    PolicyTooLargeException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    PolicyTooLargeException.struct_class = Types::PolicyTooLargeException

    PrincipalSearchResult.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, required: true, location_name: "principalId"))
    PrincipalSearchResult.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, required: true, location_name: "principalType"))
    PrincipalSearchResult.add_member(:display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "displayName"))
    PrincipalSearchResult.add_member(:user_name, Shapes::ShapeRef.new(shape: String, location_name: "userName"))
    PrincipalSearchResult.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    PrincipalSearchResult.struct_class = Types::PrincipalSearchResult

    PrincipalSearchResultList.member = Shapes::ShapeRef.new(shape: PrincipalSearchResult)

    ProfileMetadata.add_member(:attributes, Shapes::ShapeRef.new(shape: ProfileMetadataAttributeMap, location_name: "attributes"))
    ProfileMetadata.struct_class = Types::ProfileMetadata

    ProfileMetadataAttributeMap.key = Shapes::ShapeRef.new(shape: ProfileMetadataAttributeName)
    ProfileMetadataAttributeMap.value = Shapes::ShapeRef.new(shape: ProfileMetadataAttributeValue)

    ProfileMetadataList.member = Shapes::ShapeRef.new(shape: ProfileMetadata)

    ProvisioningRole.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    ProvisioningRole.struct_class = Types::ProvisioningRole

    PutExperimentRunResultsInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    PutExperimentRunResultsInput.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    PutExperimentRunResultsInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    PutExperimentRunResultsInput.add_member(:run, Shapes::ShapeRef.new(shape: ReportedRunInfo, location_name: "run"))
    PutExperimentRunResultsInput.add_member(:results, Shapes::ShapeRef.new(shape: ExperimentCaseResultList, required: true, location_name: "results"))
    PutExperimentRunResultsInput.struct_class = Types::PutExperimentRunResultsInput

    PutExperimentRunResultsOutput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    PutExperimentRunResultsOutput.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    PutExperimentRunResultsOutput.add_member(:case_writes, Shapes::ShapeRef.new(shape: CaseWriteResultList, required: true, location_name: "caseWrites"))
    PutExperimentRunResultsOutput.add_member(:run_created, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "runCreated"))
    PutExperimentRunResultsOutput.struct_class = Types::PutExperimentRunResultsOutput

    PutIntelligenceConfigurationInput.add_member(:intelligence_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "intelligenceEnabled"))
    PutIntelligenceConfigurationInput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: IntelligenceKmsKeyArn, location_name: "kmsKeyArn"))
    PutIntelligenceConfigurationInput.add_member(:remove_kms_key, Shapes::ShapeRef.new(shape: Boolean, location_name: "removeKmsKey"))
    PutIntelligenceConfigurationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    PutIntelligenceConfigurationInput.add_member(:notification_targets, Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetList, location_name: "notificationTargets"))
    PutIntelligenceConfigurationInput.add_member(:auto_investigations, Shapes::ShapeRef.new(shape: AutoInvestigationEntryList, location_name: "autoInvestigations"))
    PutIntelligenceConfigurationInput.struct_class = Types::PutIntelligenceConfigurationInput

    PutIntelligenceConfigurationOutput.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    PutIntelligenceConfigurationOutput.add_member(:intelligence_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "intelligenceEnabled"))
    PutIntelligenceConfigurationOutput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: IntelligenceKmsKeyArn, location_name: "kmsKeyArn"))
    PutIntelligenceConfigurationOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    PutIntelligenceConfigurationOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    PutIntelligenceConfigurationOutput.add_member(:notification_targets, Shapes::ShapeRef.new(shape: IntelligenceNotificationTargetList, location_name: "notificationTargets"))
    PutIntelligenceConfigurationOutput.add_member(:auto_investigations, Shapes::ShapeRef.new(shape: AutoInvestigationEntryList, location_name: "autoInvestigations"))
    PutIntelligenceConfigurationOutput.struct_class = Types::PutIntelligenceConfigurationOutput

    QueryStatistics.add_member(:bytes_scanned, Shapes::ShapeRef.new(shape: Double, location_name: "bytesScanned"))
    QueryStatistics.add_member(:percent_complete, Shapes::ShapeRef.new(shape: Integer, location_name: "percentComplete"))
    QueryStatistics.add_member(:records_scanned, Shapes::ShapeRef.new(shape: Long, location_name: "recordsScanned"))
    QueryStatistics.add_member(:records_matched, Shapes::ShapeRef.new(shape: Long, location_name: "recordsMatched"))
    QueryStatistics.add_member(:partial_results, Shapes::ShapeRef.new(shape: PartialResults, location_name: "partialResults"))
    QueryStatistics.struct_class = Types::QueryStatistics

    RelatedChange.add_member(:change_id, Shapes::ShapeRef.new(shape: RelatedChangeId, required: true, location_name: "changeId"))
    RelatedChange.add_member(:changed_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "changedAt"))
    RelatedChange.add_member(:type, Shapes::ShapeRef.new(shape: RelatedChangeType, required: true, location_name: "type"))
    RelatedChange.add_member(:source, Shapes::ShapeRef.new(shape: RelatedChangeSource, required: true, location_name: "source"))
    RelatedChange.add_member(:summary, Shapes::ShapeRef.new(shape: RelatedChangeSummary, required: true, location_name: "summary"))
    RelatedChange.add_member(:node, Shapes::ShapeRef.new(shape: ObservationNode, required: true, location_name: "node"))
    RelatedChange.struct_class = Types::RelatedChange

    RelatedChangeList.member = Shapes::ShapeRef.new(shape: RelatedChange)

    ReportedRunInfo.add_member(:producer, Shapes::ShapeRef.new(shape: ExperimentProducer, required: true, location_name: "producer"))
    ReportedRunInfo.add_member(:rule, Shapes::ShapeRef.new(shape: ExperimentRule, location_name: "rule"))
    ReportedRunInfo.add_member(:control, Shapes::ShapeRef.new(shape: ControlSource, location_name: "control"))
    ReportedRunInfo.add_member(:evaluators, Shapes::ShapeRef.new(shape: ExperimentEvaluatorList, location_name: "evaluators"))
    ReportedRunInfo.add_member(:target, Shapes::ShapeRef.new(shape: TargetConfig, location_name: "target"))
    ReportedRunInfo.add_member(:dataset, Shapes::ShapeRef.new(shape: ExperimentRunDataset, required: true, location_name: "dataset"))
    ReportedRunInfo.add_member(:metadata, Shapes::ShapeRef.new(shape: RunMetadataMap, location_name: "metadata"))
    ReportedRunInfo.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    ReportedRunInfo.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startedAt"))
    ReportedRunInfo.struct_class = Types::ReportedRunInfo

    ResourceArnList.member = Shapes::ShapeRef.new(shape: String)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:error_code, Shapes::ShapeRef.new(shape: String, location_name: "errorCode"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ResourceScope.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceType"))
    ResourceScope.add_member(:resource_arns, Shapes::ShapeRef.new(shape: ResourceArnList, location_name: "resourceArns"))
    ResourceScope.add_member(:tags, Shapes::ShapeRef.new(shape: ResourceScopeTagMap, location_name: "tags"))
    ResourceScope.add_member(:signal_types, Shapes::ShapeRef.new(shape: SignalTypeList, location_name: "signalTypes"))
    ResourceScope.add_member(:row_scope_groups, Shapes::ShapeRef.new(shape: RowScopeGroupList, location_name: "rowScopeGroups"))
    ResourceScope.struct_class = Types::ResourceScope

    ResourceScopeList.member = Shapes::ShapeRef.new(shape: ResourceScope)

    ResourceScopeTagMap.key = Shapes::ShapeRef.new(shape: String)
    ResourceScopeTagMap.value = Shapes::ShapeRef.new(shape: String)

    Row.key = Shapes::ShapeRef.new(shape: String)
    Row.value = Shapes::ShapeRef.new(shape: String)

    RowList.member = Shapes::ShapeRef.new(shape: Row)

    RowScope.add_member(:field, Shapes::ShapeRef.new(shape: RowScopeFieldString, required: true, location_name: "field"))
    RowScope.add_member(:operator, Shapes::ShapeRef.new(shape: RowScopeOperator, required: true, location_name: "operator"))
    RowScope.add_member(:values, Shapes::ShapeRef.new(shape: RowScopeValueList, required: true, location_name: "values"))
    RowScope.struct_class = Types::RowScope

    RowScopeGroup.member = Shapes::ShapeRef.new(shape: RowScope)

    RowScopeGroupList.member = Shapes::ShapeRef.new(shape: RowScopeGroup)

    RowScopeValueList.member = Shapes::ShapeRef.new(shape: RowScopeValue)

    Rule.add_member(:telemetry_rule, Shapes::ShapeRef.new(shape: TelemetryRule, location_name: "telemetryRule"))
    Rule.add_member(:slo_rule, Shapes::ShapeRef.new(shape: SloRule, location_name: "sloRule"))
    Rule.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Rule.add_member_subclass(:telemetry_rule, Types::Rule::TelemetryRule)
    Rule.add_member_subclass(:slo_rule, Types::Rule::SloRule)
    Rule.add_member_subclass(:unknown, Types::Rule::Unknown)
    Rule.struct_class = Types::Rule

    RuleThreshold.add_member(:min_score, Shapes::ShapeRef.new(shape: Double, location_name: "minScore"))
    RuleThreshold.add_member(:max_score, Shapes::ShapeRef.new(shape: Double, location_name: "maxScore"))
    RuleThreshold.add_member(:pass_labels, Shapes::ShapeRef.new(shape: PassLabelList, location_name: "passLabels"))
    RuleThreshold.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    RuleThreshold.add_member_subclass(:min_score, Types::RuleThreshold::MinScore)
    RuleThreshold.add_member_subclass(:max_score, Types::RuleThreshold::MaxScore)
    RuleThreshold.add_member_subclass(:pass_labels, Types::RuleThreshold::PassLabels)
    RuleThreshold.add_member_subclass(:unknown, Types::RuleThreshold::Unknown)
    RuleThreshold.struct_class = Types::RuleThreshold

    RunGate.add_member(:metric, Shapes::ShapeRef.new(shape: RunMetric, required: true, location_name: "metric"))
    RunGate.add_member(:bound, Shapes::ShapeRef.new(shape: GateBound, location_name: "bound"))
    RunGate.struct_class = Types::RunGate

    RunGateList.member = Shapes::ShapeRef.new(shape: RunGate)

    RunMetadataMap.key = Shapes::ShapeRef.new(shape: RunMetadataMapKeyString)
    RunMetadataMap.value = Shapes::ShapeRef.new(shape: RunMetadataValue)

    RunMetric.add_member(:pass_rate, Shapes::ShapeRef.new(shape: Unit, location_name: "passRate"))
    RunMetric.add_member(:not_scored_rate, Shapes::ShapeRef.new(shape: Unit, location_name: "notScoredRate"))
    RunMetric.add_member(:evaluator_average, Shapes::ShapeRef.new(shape: EvaluatorRef, location_name: "evaluatorAverage"))
    RunMetric.add_member(:regressed_cases, Shapes::ShapeRef.new(shape: Unit, location_name: "regressedCases"))
    RunMetric.add_member(:fixed_cases, Shapes::ShapeRef.new(shape: Unit, location_name: "fixedCases"))
    RunMetric.add_member(:regressed_scores, Shapes::ShapeRef.new(shape: Unit, location_name: "regressedScores"))
    RunMetric.add_member(:unpaired_case_rate, Shapes::ShapeRef.new(shape: Unit, location_name: "unpairedCaseRate"))
    RunMetric.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    RunMetric.add_member_subclass(:pass_rate, Types::RunMetric::PassRate)
    RunMetric.add_member_subclass(:not_scored_rate, Types::RunMetric::NotScoredRate)
    RunMetric.add_member_subclass(:evaluator_average, Types::RunMetric::EvaluatorAverage)
    RunMetric.add_member_subclass(:regressed_cases, Types::RunMetric::RegressedCases)
    RunMetric.add_member_subclass(:fixed_cases, Types::RunMetric::FixedCases)
    RunMetric.add_member_subclass(:regressed_scores, Types::RunMetric::RegressedScores)
    RunMetric.add_member_subclass(:unpaired_case_rate, Types::RunMetric::UnpairedCaseRate)
    RunMetric.add_member_subclass(:unknown, Types::RunMetric::Unknown)
    RunMetric.struct_class = Types::RunMetric

    RunTraceStats.add_member(:status, Shapes::ShapeRef.new(shape: TraceStatsStatus, required: true, location_name: "status"))
    RunTraceStats.add_member(:status_reason, Shapes::ShapeRef.new(shape: TraceStatsStatusReason, location_name: "statusReason"))
    RunTraceStats.add_member(:cases_read, Shapes::ShapeRef.new(shape: RunTraceStatsCasesReadInteger, location_name: "casesRead"))
    RunTraceStats.add_member(:sampled, Shapes::ShapeRef.new(shape: Boolean, location_name: "sampled"))
    RunTraceStats.add_member(:cases_with_spans, Shapes::ShapeRef.new(shape: RunTraceStatsCasesWithSpansInteger, location_name: "casesWithSpans"))
    RunTraceStats.add_member(:attributes, Shapes::ShapeRef.new(shape: TraceAttributeStatsList, location_name: "attributes"))
    RunTraceStats.add_member(:metrics, Shapes::ShapeRef.new(shape: TraceMetricStatsList, location_name: "metrics"))
    RunTraceStats.add_member(:computed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "computedAt"))
    RunTraceStats.struct_class = Types::RunTraceStats

    ScopedActionNameList.member = Shapes::ShapeRef.new(shape: ScopedActionName)

    ScopedActions.add_member(:actions, Shapes::ShapeRef.new(shape: ScopedActionNameList, required: true, location_name: "actions"))
    ScopedActions.add_member(:resources, Shapes::ShapeRef.new(shape: ResourceScopeList, location_name: "resources"))
    ScopedActions.add_member(:context_conditions, Shapes::ShapeRef.new(shape: ContextConditionsMap, location_name: "contextConditions"))
    ScopedActions.struct_class = Types::ScopedActions

    ScopedActionsList.member = Shapes::ShapeRef.new(shape: ScopedActions)

    ScoringError.add_member(:code, Shapes::ShapeRef.new(shape: ScoringErrorCode, required: true, location_name: "code"))
    ScoringError.struct_class = Types::ScoringError

    SearchPrincipalsInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    SearchPrincipalsInput.add_member(:search_query, Shapes::ShapeRef.new(shape: SearchPrincipalsInputSearchQueryString, required: true, location_name: "searchQuery"))
    SearchPrincipalsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: SearchPrincipalsInputMaxResultsInteger, location_name: "maxResults"))
    SearchPrincipalsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: SearchPrincipalsNextToken, location_name: "nextToken"))
    SearchPrincipalsInput.struct_class = Types::SearchPrincipalsInput

    SearchPrincipalsOutput.add_member(:results, Shapes::ShapeRef.new(shape: PrincipalSearchResultList, required: true, location_name: "results"))
    SearchPrincipalsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: SearchPrincipalsNextToken, location_name: "nextToken"))
    SearchPrincipalsOutput.struct_class = Types::SearchPrincipalsOutput

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SessionSummary.add_member(:session_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "sessionId"))
    SessionSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    SessionSummary.add_member(:last_activity_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastActivityAt"))
    SessionSummary.add_member(:session_name, Shapes::ShapeRef.new(shape: SessionSummarySessionNameString, location_name: "sessionName"))
    SessionSummary.struct_class = Types::SessionSummary

    SessionSummaryList.member = Shapes::ShapeRef.new(shape: SessionSummary)

    SignalSet.member = Shapes::ShapeRef.new(shape: Signal)

    SignalTypeList.member = Shapes::ShapeRef.new(shape: SignalType)

    Sli.add_member(:events, Shapes::ShapeRef.new(shape: SliEvents, location_name: "events"))
    Sli.add_member(:periods, Shapes::ShapeRef.new(shape: SliPeriods, location_name: "periods"))
    Sli.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Sli.add_member_subclass(:events, Types::Sli::Events)
    Sli.add_member_subclass(:periods, Types::Sli::Periods)
    Sli.add_member_subclass(:unknown, Types::Sli::Unknown)
    Sli.struct_class = Types::Sli

    SliEvents.add_member(:bad, Shapes::ShapeRef.new(shape: AlertRuleQuery, location_name: "bad"))
    SliEvents.add_member(:good, Shapes::ShapeRef.new(shape: AlertRuleQuery, location_name: "good"))
    SliEvents.add_member(:total, Shapes::ShapeRef.new(shape: AlertRuleQuery, required: true, location_name: "total"))
    SliEvents.struct_class = Types::SliEvents

    SliPeriodCondition.add_member(:comparator, Shapes::ShapeRef.new(shape: Comparator, required: true, location_name: "comparator"))
    SliPeriodCondition.add_member(:threshold, Shapes::ShapeRef.new(shape: Double, required: true, location_name: "threshold"))
    SliPeriodCondition.struct_class = Types::SliPeriodCondition

    SliPeriods.add_member(:period_minutes, Shapes::ShapeRef.new(shape: Integer, location_name: "periodMinutes"))
    SliPeriods.add_member(:query, Shapes::ShapeRef.new(shape: AlertRuleQuery, required: true, location_name: "query"))
    SliPeriods.add_member(:good, Shapes::ShapeRef.new(shape: SliPeriodCondition, location_name: "good"))
    SliPeriods.add_member(:bad, Shapes::ShapeRef.new(shape: SliPeriodCondition, location_name: "bad"))
    SliPeriods.struct_class = Types::SliPeriods

    SloAlertCondition.add_member(:burn_rate, Shapes::ShapeRef.new(shape: SloBurnRateCondition, location_name: "burnRate"))
    SloAlertCondition.add_member(:error_budget, Shapes::ShapeRef.new(shape: SloErrorBudgetCondition, location_name: "errorBudget"))
    SloAlertCondition.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SloAlertCondition.add_member_subclass(:burn_rate, Types::SloAlertCondition::BurnRate)
    SloAlertCondition.add_member_subclass(:error_budget, Types::SloAlertCondition::ErrorBudget)
    SloAlertCondition.add_member_subclass(:unknown, Types::SloAlertCondition::Unknown)
    SloAlertCondition.struct_class = Types::SloAlertCondition

    SloBurnRateCondition.add_member(:window_minutes, Shapes::ShapeRef.new(shape: SloBurnRateConditionWindowMinutesInteger, required: true, location_name: "windowMinutes"))
    SloBurnRateCondition.add_member(:short_window_minutes, Shapes::ShapeRef.new(shape: SloBurnRateConditionShortWindowMinutesInteger, location_name: "shortWindowMinutes"))
    SloBurnRateCondition.add_member(:warning_threshold, Shapes::ShapeRef.new(shape: Double, location_name: "warningThreshold"))
    SloBurnRateCondition.add_member(:critical_threshold, Shapes::ShapeRef.new(shape: Double, location_name: "criticalThreshold"))
    SloBurnRateCondition.struct_class = Types::SloBurnRateCondition

    SloCalendarWindow.add_member(:unit, Shapes::ShapeRef.new(shape: SloCalendarUnit, required: true, location_name: "unit"))
    SloCalendarWindow.add_member(:week_start_day, Shapes::ShapeRef.new(shape: SloWeekDay, location_name: "weekStartDay"))
    SloCalendarWindow.add_member(:time_zone, Shapes::ShapeRef.new(shape: String, location_name: "timeZone"))
    SloCalendarWindow.struct_class = Types::SloCalendarWindow

    SloErrorBudget.add_member(:unit, Shapes::ShapeRef.new(shape: SloBudgetUnit, required: true, location_name: "unit"))
    SloErrorBudget.add_member(:total, Shapes::ShapeRef.new(shape: Double, location_name: "total"))
    SloErrorBudget.add_member(:consumed, Shapes::ShapeRef.new(shape: Double, location_name: "consumed"))
    SloErrorBudget.struct_class = Types::SloErrorBudget

    SloErrorBudgetCondition.add_member(:warning_threshold, Shapes::ShapeRef.new(shape: Double, location_name: "warningThreshold"))
    SloErrorBudgetCondition.add_member(:critical_threshold, Shapes::ShapeRef.new(shape: Double, location_name: "criticalThreshold"))
    SloErrorBudgetCondition.struct_class = Types::SloErrorBudgetCondition

    SloFilterCriteria.add_member(:name_prefix, Shapes::ShapeRef.new(shape: SloName, location_name: "namePrefix"))
    SloFilterCriteria.add_member(:names, Shapes::ShapeRef.new(shape: SloNameFilterList, location_name: "names"))
    SloFilterCriteria.add_member(:ids, Shapes::ShapeRef.new(shape: SloIdFilterList, location_name: "ids"))
    SloFilterCriteria.add_member(:state_value, Shapes::ShapeRef.new(shape: SloStateList, location_name: "stateValue"))
    SloFilterCriteria.struct_class = Types::SloFilterCriteria

    SloIdFilterList.member = Shapes::ShapeRef.new(shape: SloId)

    SloNameFilterList.member = Shapes::ShapeRef.new(shape: SloName)

    SloObjective.add_member(:target, Shapes::ShapeRef.new(shape: Double, required: true, location_name: "target"))
    SloObjective.add_member(:warning_budget_consumed_ratio, Shapes::ShapeRef.new(shape: Double, location_name: "warningBudgetConsumedRatio"))
    SloObjective.add_member(:time_window, Shapes::ShapeRef.new(shape: SloTimeWindow, required: true, location_name: "timeWindow"))
    SloObjective.struct_class = Types::SloObjective

    SloReport.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, required: true, location_name: "sloId"))
    SloReport.add_member(:state, Shapes::ShapeRef.new(shape: SloReportState, required: true, location_name: "state"))
    SloReport.add_member(:measured_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "measuredAt"))
    SloReport.add_member(:attainment, Shapes::ShapeRef.new(shape: SloReportAttainmentDouble, location_name: "attainment"))
    SloReport.add_member(:error_budget_consumed_ratio, Shapes::ShapeRef.new(shape: Double, location_name: "errorBudgetConsumedRatio"))
    SloReport.add_member(:burn_rate, Shapes::ShapeRef.new(shape: SloReportBurnRate, location_name: "burnRate"))
    SloReport.struct_class = Types::SloReport

    SloReportBurnRate.add_member(:window_minutes, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "windowMinutes"))
    SloReportBurnRate.add_member(:value, Shapes::ShapeRef.new(shape: Double, location_name: "value"))
    SloReportBurnRate.add_member(:estimated_exhaustion_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "estimatedExhaustionTime"))
    SloReportBurnRate.struct_class = Types::SloReportBurnRate

    SloReportBurnRateInput.add_member(:window_minutes, Shapes::ShapeRef.new(shape: SloReportBurnRateInputWindowMinutesInteger, location_name: "windowMinutes"))
    SloReportBurnRateInput.struct_class = Types::SloReportBurnRateInput

    SloReportError.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, required: true, location_name: "sloId"))
    SloReportError.add_member(:error_code, Shapes::ShapeRef.new(shape: SloReportErrorCode, required: true, location_name: "errorCode"))
    SloReportError.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    SloReportError.struct_class = Types::SloReportError

    SloReportErrorList.member = Shapes::ShapeRef.new(shape: SloReportError)

    SloReportIdList.member = Shapes::ShapeRef.new(shape: SloId)

    SloReportList.member = Shapes::ShapeRef.new(shape: SloReport)

    SloReportState.add_member(:value, Shapes::ShapeRef.new(shape: SloState, required: true, location_name: "value"))
    SloReportState.add_member(:no_data_reason, Shapes::ShapeRef.new(shape: SloNoDataReason, location_name: "noDataReason"))
    SloReportState.add_member(:transitioned_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "transitionedAt"))
    SloReportState.struct_class = Types::SloReportState

    SloRollingWindow.add_member(:days, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "days"))
    SloRollingWindow.struct_class = Types::SloRollingWindow

    SloRule.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, location_name: "sloId"))
    SloRule.add_member(:condition, Shapes::ShapeRef.new(shape: SloAlertCondition, location_name: "condition"))
    SloRule.add_member(:evaluation, Shapes::ShapeRef.new(shape: AlertEvaluation, location_name: "evaluation"))
    SloRule.add_member(:no_data, Shapes::ShapeRef.new(shape: NoData, location_name: "noData"))
    SloRule.struct_class = Types::SloRule

    SloServiceAttributes.add_member(:service_name, Shapes::ShapeRef.new(shape: SloServiceAttributeValue, required: true, location_name: "serviceName"))
    SloServiceAttributes.add_member(:service_namespace, Shapes::ShapeRef.new(shape: SloServiceAttributeValue, location_name: "serviceNamespace"))
    SloServiceAttributes.add_member(:cloud_provider, Shapes::ShapeRef.new(shape: SloServiceAttributeValue, location_name: "cloudProvider"))
    SloServiceAttributes.add_member(:cloud_account_id, Shapes::ShapeRef.new(shape: SloServiceAttributeValue, location_name: "cloudAccountId"))
    SloServiceAttributes.add_member(:cloud_region, Shapes::ShapeRef.new(shape: SloServiceAttributeValue, location_name: "cloudRegion"))
    SloServiceAttributes.add_member(:deployment_environment_name, Shapes::ShapeRef.new(shape: SloServiceAttributeValue, location_name: "deploymentEnvironmentName"))
    SloServiceAttributes.struct_class = Types::SloServiceAttributes

    SloStateInfo.add_member(:value, Shapes::ShapeRef.new(shape: SloState, required: true, location_name: "value"))
    SloStateInfo.add_member(:no_data_reason, Shapes::ShapeRef.new(shape: SloNoDataReason, location_name: "noDataReason"))
    SloStateInfo.add_member(:transitioned_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "transitionedAt"))
    SloStateInfo.add_member(:state_transition_measurement, Shapes::ShapeRef.new(shape: SloStateTransitionMeasurement, location_name: "stateTransitionMeasurement"))
    SloStateInfo.struct_class = Types::SloStateInfo

    SloStateList.member = Shapes::ShapeRef.new(shape: SloState)

    SloStateTransitionMeasurement.add_member(:attainment, Shapes::ShapeRef.new(shape: Double, location_name: "attainment"))
    SloStateTransitionMeasurement.add_member(:error_budget_consumed_ratio, Shapes::ShapeRef.new(shape: Double, location_name: "errorBudgetConsumedRatio"))
    SloStateTransitionMeasurement.add_member(:error_budget, Shapes::ShapeRef.new(shape: SloErrorBudget, location_name: "errorBudget"))
    SloStateTransitionMeasurement.struct_class = Types::SloStateTransitionMeasurement

    SloTimeWindow.add_member(:rolling, Shapes::ShapeRef.new(shape: SloRollingWindow, location_name: "rolling"))
    SloTimeWindow.add_member(:calendar, Shapes::ShapeRef.new(shape: SloCalendarWindow, location_name: "calendar"))
    SloTimeWindow.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SloTimeWindow.add_member_subclass(:rolling, Types::SloTimeWindow::Rolling)
    SloTimeWindow.add_member_subclass(:calendar, Types::SloTimeWindow::Calendar)
    SloTimeWindow.add_member_subclass(:unknown, Types::SloTimeWindow::Unknown)
    SloTimeWindow.struct_class = Types::SloTimeWindow

    SourceAccountIdList.member = Shapes::ShapeRef.new(shape: String)

    SourceSet.member = Shapes::ShapeRef.new(shape: Source)

    Space.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    Space.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    Space.add_member(:space_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "spaceArn"))
    Space.add_member(:domain_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "domainArn"))
    Space.add_member(:region, Shapes::ShapeRef.new(shape: String, required: true, location_name: "region"))
    Space.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: SpaceIdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    Space.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "ownerAccountId"))
    Space.add_member(:data_access_role_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "dataAccessRoleArn"))
    Space.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    Space.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    Space.add_member(:agent_core_evaluation_role_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "agentCoreEvaluationRoleArn"))
    Space.add_member(:status, Shapes::ShapeRef.new(shape: SpaceStatus, required: true, location_name: "status"))
    Space.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "statusReason"))
    Space.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    Space.struct_class = Types::Space

    SpaceCredentialRequestContext.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, location_name: "spaceId"))
    SpaceCredentialRequestContext.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, location_name: "domainId"))
    SpaceCredentialRequestContext.add_member(:target_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "targetAccountId"))
    SpaceCredentialRequestContext.struct_class = Types::SpaceCredentialRequestContext

    SpaceDataAccessRole.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    SpaceDataAccessRole.struct_class = Types::SpaceDataAccessRole

    SpaceDataAccessRoleConfiguration.add_member(:include_policies, Shapes::ShapeRef.new(shape: SpaceDataAccessRoleManagedPolicyList, location_name: "includePolicies"))
    SpaceDataAccessRoleConfiguration.struct_class = Types::SpaceDataAccessRoleConfiguration

    SpaceDataAccessRoleManagedPolicyList.member = Shapes::ShapeRef.new(shape: SpaceDataAccessRoleManagedPolicy)

    SpaceIdentityCenterConfiguration.add_member(:region, Shapes::ShapeRef.new(shape: RegionName, required: true, location_name: "region"))
    SpaceIdentityCenterConfiguration.struct_class = Types::SpaceIdentityCenterConfiguration

    SpaceSummary.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    SpaceSummary.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    SpaceSummary.add_member(:space_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "spaceArn"))
    SpaceSummary.add_member(:domain_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "domainArn"))
    SpaceSummary.add_member(:region, Shapes::ShapeRef.new(shape: String, required: true, location_name: "region"))
    SpaceSummary.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "ownerAccountId"))
    SpaceSummary.add_member(:status, Shapes::ShapeRef.new(shape: SpaceStatus, required: true, location_name: "status"))
    SpaceSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: String, location_name: "statusReason"))
    SpaceSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    SpaceSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    SpaceSummary.struct_class = Types::SpaceSummary

    SpaceSummaryList.member = Shapes::ShapeRef.new(shape: SpaceSummary)

    StartExperimentRunInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    StartExperimentRunInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    StartExperimentRunInput.add_member(:rule, Shapes::ShapeRef.new(shape: ExperimentRule, location_name: "rule"))
    StartExperimentRunInput.add_member(:evaluators, Shapes::ShapeRef.new(shape: ExperimentEvaluatorList, required: true, location_name: "evaluators"))
    StartExperimentRunInput.add_member(:target, Shapes::ShapeRef.new(shape: TargetConfig, required: true, location_name: "target"))
    StartExperimentRunInput.add_member(:dataset, Shapes::ShapeRef.new(shape: ExperimentRunDataset, required: true, location_name: "dataset"))
    StartExperimentRunInput.add_member(:control, Shapes::ShapeRef.new(shape: ControlSource, location_name: "control"))
    StartExperimentRunInput.add_member(:metadata, Shapes::ShapeRef.new(shape: RunMetadataMap, location_name: "metadata"))
    StartExperimentRunInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    StartExperimentRunInput.struct_class = Types::StartExperimentRunInput

    StartExperimentRunOutput.add_member(:run, Shapes::ShapeRef.new(shape: ExperimentRunDetails, required: true, location_name: "run"))
    StartExperimentRunOutput.struct_class = Types::StartExperimentRunOutput

    StartTelemetryQueryRequest.add_member(:query_string, Shapes::ShapeRef.new(shape: StartTelemetryQueryRequestQueryStringString, required: true, location_name: "queryString"))
    StartTelemetryQueryRequest.add_member(:session_id, Shapes::ShapeRef.new(shape: StartTelemetryQueryRequestSessionIdString, required: true, location_name: "sessionId"))
    StartTelemetryQueryRequest.struct_class = Types::StartTelemetryQueryRequest

    StartTelemetryQueryResponse.add_member(:query_id, Shapes::ShapeRef.new(shape: StartTelemetryQueryResponseQueryIdString, required: true, location_name: "queryId"))
    StartTelemetryQueryResponse.add_member(:session_id, Shapes::ShapeRef.new(shape: StartTelemetryQueryResponseSessionIdString, required: true, location_name: "sessionId"))
    StartTelemetryQueryResponse.struct_class = Types::StartTelemetryQueryResponse

    StartTelemetryQuerySessionRequest.add_member(:session_name, Shapes::ShapeRef.new(shape: StartTelemetryQuerySessionRequestSessionNameString, location_name: "sessionName"))
    StartTelemetryQuerySessionRequest.struct_class = Types::StartTelemetryQuerySessionRequest

    StartTelemetryQuerySessionResponse.add_member(:session_id, Shapes::ShapeRef.new(shape: StartTelemetryQuerySessionResponseSessionIdString, required: true, location_name: "sessionId"))
    StartTelemetryQuerySessionResponse.struct_class = Types::StartTelemetryQuerySessionResponse

    StopExperimentRunInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    StopExperimentRunInput.add_member(:run_id, Shapes::ShapeRef.new(shape: ExperimentRunId, required: true, location_name: "runId"))
    StopExperimentRunInput.add_member(:detail, Shapes::ShapeRef.new(shape: DetailText, location_name: "detail"))
    StopExperimentRunInput.struct_class = Types::StopExperimentRunInput

    StopExperimentRunOutput.add_member(:run, Shapes::ShapeRef.new(shape: ExperimentRunDetails, required: true, location_name: "run"))
    StopExperimentRunOutput.struct_class = Types::StopExperimentRunOutput

    StopTelemetryQueryRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: StopTelemetryQueryRequestQueryIdString, required: true, location_name: "queryId"))
    StopTelemetryQueryRequest.struct_class = Types::StopTelemetryQueryRequest

    StopTelemetryQueryResponse.struct_class = Types::StopTelemetryQueryResponse

    StopTelemetryQuerySessionRequest.add_member(:session_id, Shapes::ShapeRef.new(shape: StopTelemetryQuerySessionRequestSessionIdString, required: true, location_name: "sessionId"))
    StopTelemetryQuerySessionRequest.struct_class = Types::StopTelemetryQuerySessionRequest

    StopTelemetryQuerySessionResponse.struct_class = Types::StopTelemetryQuerySessionResponse

    StringList.member = Shapes::ShapeRef.new(shape: String)

    StringMap.key = Shapes::ShapeRef.new(shape: StringMapKeyString)
    StringMap.value = Shapes::ShapeRef.new(shape: StringMapValueString)

    StringSet.member = Shapes::ShapeRef.new(shape: String)

    SubmitFeedbackInput.add_member(:text, Shapes::ShapeRef.new(shape: FeedbackText, required: true, location_name: "text"))
    SubmitFeedbackInput.struct_class = Types::SubmitFeedbackInput

    SubmitFeedbackOutput.struct_class = Types::SubmitFeedbackOutput

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TargetConfig.add_member(:agent_core_runtime, Shapes::ShapeRef.new(shape: AgentCoreRuntimeTarget, location_name: "agentCoreRuntime"))
    TargetConfig.add_member(:https_endpoint, Shapes::ShapeRef.new(shape: HttpsEndpointTarget, location_name: "httpsEndpoint"))
    TargetConfig.add_member(:custom, Shapes::ShapeRef.new(shape: CustomTarget, location_name: "custom"))
    TargetConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TargetConfig.add_member_subclass(:agent_core_runtime, Types::TargetConfig::AgentCoreRuntime)
    TargetConfig.add_member_subclass(:https_endpoint, Types::TargetConfig::HttpsEndpoint)
    TargetConfig.add_member_subclass(:custom, Types::TargetConfig::Custom)
    TargetConfig.add_member_subclass(:unknown, Types::TargetConfig::Unknown)
    TargetConfig.struct_class = Types::TargetConfig

    TargetDefinition.add_member(:agent_core_runtime, Shapes::ShapeRef.new(shape: AgentCoreRuntimeDefinition, location_name: "agentCoreRuntime"))
    TargetDefinition.add_member(:https_endpoint, Shapes::ShapeRef.new(shape: HttpsEndpointDefinition, location_name: "httpsEndpoint"))
    TargetDefinition.add_member(:custom, Shapes::ShapeRef.new(shape: Unit, location_name: "custom"))
    TargetDefinition.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TargetDefinition.add_member_subclass(:agent_core_runtime, Types::TargetDefinition::AgentCoreRuntime)
    TargetDefinition.add_member_subclass(:https_endpoint, Types::TargetDefinition::HttpsEndpoint)
    TargetDefinition.add_member_subclass(:custom, Types::TargetDefinition::Custom)
    TargetDefinition.add_member_subclass(:unknown, Types::TargetDefinition::Unknown)
    TargetDefinition.struct_class = Types::TargetDefinition

    TelemetryRule.add_member(:query, Shapes::ShapeRef.new(shape: AlertRuleQuery, location_name: "query"))
    TelemetryRule.add_member(:condition, Shapes::ShapeRef.new(shape: AlertCondition, location_name: "condition"))
    TelemetryRule.add_member(:evaluation, Shapes::ShapeRef.new(shape: AlertEvaluation, location_name: "evaluation"))
    TelemetryRule.add_member(:no_data, Shapes::ShapeRef.new(shape: NoData, location_name: "noData"))
    TelemetryRule.struct_class = Types::TelemetryRule

    TelemetrySample.add_member(:recorded_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "recordedAt"))
    TelemetrySample.add_member(:message, Shapes::ShapeRef.new(shape: TelemetrySampleText, required: true, location_name: "message"))
    TelemetrySample.struct_class = Types::TelemetrySample

    TelemetrySampleList.member = Shapes::ShapeRef.new(shape: TelemetrySample)

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location_name: "retryAfterSeconds"))
    ThrottlingException.struct_class = Types::ThrottlingException

    ToolNameList.member = Shapes::ShapeRef.new(shape: ToolName)

    TopContributor.add_member(:dimension, Shapes::ShapeRef.new(shape: ContributorDimension, location_name: "dimension"))
    TopContributor.add_member(:name, Shapes::ShapeRef.new(shape: ContributorName, location_name: "name"))
    TopContributor.add_member(:share, Shapes::ShapeRef.new(shape: TopContributorShareDouble, location_name: "share"))
    TopContributor.struct_class = Types::TopContributor

    TopContributorList.member = Shapes::ShapeRef.new(shape: TopContributor)

    TraceAttributeStats.add_member(:name, Shapes::ShapeRef.new(shape: TraceAttributeName, required: true, location_name: "name"))
    TraceAttributeStats.add_member(:version, Shapes::ShapeRef.new(shape: TraceAttributeStatsVersionInteger, required: true, location_name: "version"))
    TraceAttributeStats.add_member(:distinct, Shapes::ShapeRef.new(shape: TraceAttributeStatsDistinctInteger, required: true, location_name: "distinct"))
    TraceAttributeStats.add_member(:values_hash, Shapes::ShapeRef.new(shape: TraceAttributeStatsValuesHashString, required: true, location_name: "valuesHash"))
    TraceAttributeStats.add_member(:values, Shapes::ShapeRef.new(shape: TraceAttributeValueList, required: true, location_name: "values"))
    TraceAttributeStats.struct_class = Types::TraceAttributeStats

    TraceAttributeStatsList.member = Shapes::ShapeRef.new(shape: TraceAttributeStats)

    TraceAttributeValue.add_member(:value, Shapes::ShapeRef.new(shape: TraceAttributeValueValueString, required: true, location_name: "value"))
    TraceAttributeValue.add_member(:cases, Shapes::ShapeRef.new(shape: TraceAttributeValueCasesInteger, required: true, location_name: "cases"))
    TraceAttributeValue.struct_class = Types::TraceAttributeValue

    TraceAttributeValueList.member = Shapes::ShapeRef.new(shape: TraceAttributeValue)

    TraceEvidenceDetails.add_member(:error_count, Shapes::ShapeRef.new(shape: TraceEvidenceDetailsErrorCountInteger, location_name: "errorCount"))
    TraceEvidenceDetails.add_member(:alarmed_tools, Shapes::ShapeRef.new(shape: ToolNameList, location_name: "alarmedTools"))
    TraceEvidenceDetails.add_member(:alarmed_tools_omitted, Shapes::ShapeRef.new(shape: TraceEvidenceDetailsAlarmedToolsOmittedInteger, location_name: "alarmedToolsOmitted"))
    TraceEvidenceDetails.struct_class = Types::TraceEvidenceDetails

    TraceLogGroupList.member = Shapes::ShapeRef.new(shape: LogGroupName)

    TraceMetadata.add_member(:attributes, Shapes::ShapeRef.new(shape: TraceMetadataAttributeMap, location_name: "attributes"))
    TraceMetadata.struct_class = Types::TraceMetadata

    TraceMetadataAttributeMap.key = Shapes::ShapeRef.new(shape: String)
    TraceMetadataAttributeMap.value = Shapes::ShapeRef.new(shape: String)

    TraceMetadataList.member = Shapes::ShapeRef.new(shape: TraceMetadata)

    TraceMetricStats.add_member(:name, Shapes::ShapeRef.new(shape: TraceMetricName, required: true, location_name: "name"))
    TraceMetricStats.add_member(:version, Shapes::ShapeRef.new(shape: TraceMetricStatsVersionInteger, required: true, location_name: "version"))
    TraceMetricStats.add_member(:count, Shapes::ShapeRef.new(shape: TraceMetricStatsCountInteger, required: true, location_name: "count"))
    TraceMetricStats.add_member(:mean, Shapes::ShapeRef.new(shape: Double, location_name: "mean"))
    TraceMetricStats.add_member(:p50, Shapes::ShapeRef.new(shape: Double, location_name: "p50"))
    TraceMetricStats.add_member(:p90, Shapes::ShapeRef.new(shape: Double, location_name: "p90"))
    TraceMetricStats.struct_class = Types::TraceMetricStats

    TraceMetricStatsList.member = Shapes::ShapeRef.new(shape: TraceMetricStats)

    TruncatedFieldList.member = Shapes::ShapeRef.new(shape: TruncatedField)

    Unit.struct_class = Types::Unit

    UpdateAccessProfileInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    UpdateAccessProfileInput.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, required: true, location_name: "profileId"))
    UpdateAccessProfileInput.add_member(:name, Shapes::ShapeRef.new(shape: AccessProfileName, location_name: "name"))
    UpdateAccessProfileInput.add_member(:description, Shapes::ShapeRef.new(shape: UpdateAccessProfileInputDescriptionString, location_name: "description"))
    UpdateAccessProfileInput.struct_class = Types::UpdateAccessProfileInput

    UpdateAccessProfileOutput.add_member(:access_profile, Shapes::ShapeRef.new(shape: AccessProfile, required: true, location_name: "accessProfile"))
    UpdateAccessProfileOutput.struct_class = Types::UpdateAccessProfileOutput

    UpdateAlertInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    UpdateAlertInput.add_member(:alert_id, Shapes::ShapeRef.new(shape: AlertId, required: true, location_name: "alertId"))
    UpdateAlertInput.add_member(:profile_id, Shapes::ShapeRef.new(shape: ProfileId, location_name: "profileId"))
    UpdateAlertInput.add_member(:name, Shapes::ShapeRef.new(shape: UpdateAlertInputNameString, location_name: "name"))
    UpdateAlertInput.add_member(:description, Shapes::ShapeRef.new(shape: UpdateAlertInputDescriptionString, location_name: "description"))
    UpdateAlertInput.add_member(:rule, Shapes::ShapeRef.new(shape: Rule, location_name: "rule"))
    UpdateAlertInput.add_member(:notifications_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "notificationsEnabled"))
    UpdateAlertInput.add_member(:notification_rules, Shapes::ShapeRef.new(shape: NotificationRuleList, location_name: "notificationRules"))
    UpdateAlertInput.struct_class = Types::UpdateAlertInput

    UpdateAlertOutput.struct_class = Types::UpdateAlertOutput

    UpdateDomainForOrganizationInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    UpdateDomainForOrganizationInput.add_member(:name, Shapes::ShapeRef.new(shape: UpdateDomainForOrganizationInputNameString, location_name: "name"))
    UpdateDomainForOrganizationInput.add_member(:identity_providers, Shapes::ShapeRef.new(shape: IdentityProviderList, location_name: "identityProviders"))
    UpdateDomainForOrganizationInput.add_member(:identity_provider_configuration, Shapes::ShapeRef.new(shape: IdentityProviderConfiguration, location_name: "identityProviderConfiguration"))
    UpdateDomainForOrganizationInput.struct_class = Types::UpdateDomainForOrganizationInput

    UpdateDomainForOrganizationOutput.add_member(:organization_domain, Shapes::ShapeRef.new(shape: OrganizationDomain, required: true, location_name: "organizationDomain"))
    UpdateDomainForOrganizationOutput.struct_class = Types::UpdateDomainForOrganizationOutput

    UpdateDomainInput.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    UpdateDomainInput.add_member(:name, Shapes::ShapeRef.new(shape: UpdateDomainInputNameString, location_name: "name"))
    UpdateDomainInput.add_member(:identity_providers, Shapes::ShapeRef.new(shape: IdentityProviderList, location_name: "identityProviders"))
    UpdateDomainInput.add_member(:identity_provider_configuration, Shapes::ShapeRef.new(shape: IdentityProviderConfiguration, location_name: "identityProviderConfiguration"))
    UpdateDomainInput.struct_class = Types::UpdateDomainInput

    UpdateDomainOutput.add_member(:domain, Shapes::ShapeRef.new(shape: Domain, required: true, location_name: "domain"))
    UpdateDomainOutput.struct_class = Types::UpdateDomainOutput

    UpdateExperimentInput.add_member(:experiment_id, Shapes::ShapeRef.new(shape: ExperimentId, required: true, location_name: "experimentId"))
    UpdateExperimentInput.add_member(:name, Shapes::ShapeRef.new(shape: ExperimentName, location_name: "name"))
    UpdateExperimentInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    UpdateExperimentInput.add_member(:experiment_config, Shapes::ShapeRef.new(shape: ExperimentConfig, location_name: "experimentConfig"))
    UpdateExperimentInput.add_member(:baseline_run_id, Shapes::ShapeRef.new(shape: ExperimentRunIdOrEmpty, location_name: "baselineRunId"))
    UpdateExperimentInput.struct_class = Types::UpdateExperimentInput

    UpdateExperimentOutput.add_member(:experiment, Shapes::ShapeRef.new(shape: ExperimentDetails, required: true, location_name: "experiment"))
    UpdateExperimentOutput.struct_class = Types::UpdateExperimentOutput

    UpdateIntegrationInput.add_member(:identifier, Shapes::ShapeRef.new(shape: IntegrationIdentifier, required: true, location_name: "identifier"))
    UpdateIntegrationInput.add_member(:credential, Shapes::ShapeRef.new(shape: IntegrationCredential, location_name: "credential"))
    UpdateIntegrationInput.add_member(:integration_attributes, Shapes::ShapeRef.new(shape: StringMap, location_name: "integrationAttributes"))
    UpdateIntegrationInput.add_member(:role_arn, Shapes::ShapeRef.new(shape: String, location_name: "roleArn"))
    UpdateIntegrationInput.struct_class = Types::UpdateIntegrationInput

    UpdateIntegrationOutput.add_member(:integration, Shapes::ShapeRef.new(shape: Integration, location_name: "integration"))
    UpdateIntegrationOutput.struct_class = Types::UpdateIntegrationOutput

    UpdateLookupRequest.add_member(:identifier, Shapes::ShapeRef.new(shape: LookupIdentifier, required: true, location_name: "identifier"))
    UpdateLookupRequest.add_member(:description, Shapes::ShapeRef.new(shape: LookupDescription, location_name: "description"))
    UpdateLookupRequest.add_member(:body, Shapes::ShapeRef.new(shape: LookupBody, location_name: "body"))
    UpdateLookupRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: LookupQueryId, location_name: "queryId"))
    UpdateLookupRequest.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, location_name: "kmsKeyArn"))
    UpdateLookupRequest.struct_class = Types::UpdateLookupRequest

    UpdateLookupResponse.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    UpdateLookupResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    UpdateLookupResponse.struct_class = Types::UpdateLookupResponse

    UpdateOmniDashboardInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    UpdateOmniDashboardInput.add_member(:dashboard_id, Shapes::ShapeRef.new(shape: DashboardId, required: true, location_name: "dashboardId"))
    UpdateOmniDashboardInput.add_member(:body, Shapes::ShapeRef.new(shape: UpdateOmniDashboardInputBodyString, location_name: "body"))
    UpdateOmniDashboardInput.add_member(:name, Shapes::ShapeRef.new(shape: UpdateOmniDashboardInputNameString, location_name: "name"))
    UpdateOmniDashboardInput.add_member(:description, Shapes::ShapeRef.new(shape: UpdateOmniDashboardInputDescriptionString, location_name: "description"))
    UpdateOmniDashboardInput.struct_class = Types::UpdateOmniDashboardInput

    UpdateOmniDashboardOutput.add_member(:omni_dashboard, Shapes::ShapeRef.new(shape: OmniDashboard, required: true, location_name: "omniDashboard"))
    UpdateOmniDashboardOutput.struct_class = Types::UpdateOmniDashboardOutput

    UpdateOmniSloInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    UpdateOmniSloInput.add_member(:slo_id, Shapes::ShapeRef.new(shape: SloId, required: true, location_name: "sloId"))
    UpdateOmniSloInput.add_member(:name, Shapes::ShapeRef.new(shape: SloName, location_name: "name"))
    UpdateOmniSloInput.add_member(:description, Shapes::ShapeRef.new(shape: SloDescription, location_name: "description"))
    UpdateOmniSloInput.add_member(:service_attributes, Shapes::ShapeRef.new(shape: SloServiceAttributes, location_name: "serviceAttributes"))
    UpdateOmniSloInput.add_member(:sli, Shapes::ShapeRef.new(shape: Sli, location_name: "sli"))
    UpdateOmniSloInput.add_member(:objective, Shapes::ShapeRef.new(shape: SloObjective, location_name: "objective"))
    UpdateOmniSloInput.struct_class = Types::UpdateOmniSloInput

    UpdateOmniSloOutput.struct_class = Types::UpdateOmniSloOutput

    UpdateSpaceInput.add_member(:space_id, Shapes::ShapeRef.new(shape: SpaceId, required: true, location_name: "spaceId"))
    UpdateSpaceInput.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: SpaceIdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    UpdateSpaceInput.add_member(:name, Shapes::ShapeRef.new(shape: UpdateSpaceInputNameString, location_name: "name"))
    UpdateSpaceInput.add_member(:agent_core_evaluation_role_arn, Shapes::ShapeRef.new(shape: Arn, location_name: "agentCoreEvaluationRoleArn"))
    UpdateSpaceInput.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    UpdateSpaceInput.struct_class = Types::UpdateSpaceInput

    UpdateSpaceOutput.add_member(:space, Shapes::ShapeRef.new(shape: Space, required: true, location_name: "space"))
    UpdateSpaceOutput.struct_class = Types::UpdateSpaceOutput

    UpdateViewRequest.add_member(:name, Shapes::ShapeRef.new(shape: ViewName, required: true, location_name: "name"))
    UpdateViewRequest.add_member(:definition, Shapes::ShapeRef.new(shape: ViewDefinition, location_name: "definition"))
    UpdateViewRequest.add_member(:description, Shapes::ShapeRef.new(shape: ViewDescription, location_name: "description"))
    UpdateViewRequest.struct_class = Types::UpdateViewRequest

    UpdateViewResponse.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    UpdateViewResponse.add_member(:type, Shapes::ShapeRef.new(shape: ViewType, required: true, location_name: "type"))
    UpdateViewResponse.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    UpdateViewResponse.add_member(:definition, Shapes::ShapeRef.new(shape: String, required: true, location_name: "definition"))
    UpdateViewResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    UpdateViewResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    UpdateViewResponse.add_member(:arn, Shapes::ShapeRef.new(shape: String, required: true, location_name: "arn"))
    UpdateViewResponse.struct_class = Types::UpdateViewResponse

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.add_member(:error_code, Shapes::ShapeRef.new(shape: String, location_name: "errorCode"))
    ValidationException.struct_class = Types::ValidationException

    VerdictCheck.add_member(:metric, Shapes::ShapeRef.new(shape: RunMetric, required: true, location_name: "metric"))
    VerdictCheck.add_member(:bound, Shapes::ShapeRef.new(shape: GateBound, location_name: "bound"))
    VerdictCheck.add_member(:observed, Shapes::ShapeRef.new(shape: Double, location_name: "observed"))
    VerdictCheck.add_member(:control_observed, Shapes::ShapeRef.new(shape: Double, location_name: "controlObserved"))
    VerdictCheck.add_member(:delta, Shapes::ShapeRef.new(shape: Double, location_name: "delta"))
    VerdictCheck.add_member(:passed, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "passed"))
    VerdictCheck.add_member(:decisive, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "decisive"))
    VerdictCheck.add_member(:observed_by_evaluator, Shapes::ShapeRef.new(shape: EvaluatorCountList, location_name: "observedByEvaluator"))
    VerdictCheck.struct_class = Types::VerdictCheck

    VerdictCheckList.member = Shapes::ShapeRef.new(shape: VerdictCheck)

    ViewSummary.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    ViewSummary.add_member(:type, Shapes::ShapeRef.new(shape: ViewType, required: true, location_name: "type"))
    ViewSummary.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    ViewSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ViewSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    ViewSummary.struct_class = Types::ViewSummary

    ViewSummaryList.member = Shapes::ShapeRef.new(shape: ViewSummary)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2025-01-01"

      api.metadata = {
        "apiVersion" => "2025-01-01",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "cloudwatch-omni",
        "protocol" => "smithy-rpc-v2-cbor",
        "protocols" => ["smithy-rpc-v2-cbor"],
        "serviceFullName" => "CloudWatch Omni",
        "serviceId" => "CloudWatchOmni",
        "signatureVersion" => "v4",
        "signingName" => "cloudwatch",
        "targetPrefix" => "CloudWatchOmniFrontend",
        "uid" => "cloudwatchomni-2025-01-01",
      }

      api.add_operation(:batch_get_omni_slo_report, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetOmniSloReport"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: BatchGetOmniSloReportInput)
        o.output = Shapes::ShapeRef.new(shape: BatchGetOmniSloReportOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:complete_experiment_run, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CompleteExperimentRun"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CompleteExperimentRunInput)
        o.output = Shapes::ShapeRef.new(shape: CompleteExperimentRunOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_access_grant, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAccessGrant"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateAccessGrantInput)
        o.output = Shapes::ShapeRef.new(shape: CreateAccessGrantOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_access_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAccessProfile"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateAccessProfileInput)
        o.output = Shapes::ShapeRef.new(shape: CreateAccessProfileOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_alert, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAlert"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateAlertInput)
        o.output = Shapes::ShapeRef.new(shape: CreateAlertOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_domain, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDomain"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateDomainInput)
        o.output = Shapes::ShapeRef.new(shape: CreateDomainOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_domain_access_grant_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDomainAccessGrantForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateDomainAccessGrantForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: CreateDomainAccessGrantForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_domain_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDomainForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateDomainForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: CreateDomainForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_experiment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateExperiment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateExperimentInput)
        o.output = Shapes::ShapeRef.new(shape: CreateExperimentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_integration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateIntegration"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateIntegrationInput)
        o.output = Shapes::ShapeRef.new(shape: CreateIntegrationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_lookup, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateLookup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateLookupRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateLookupResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_omni_dashboard, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateOmniDashboard"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateOmniDashboardInput)
        o.output = Shapes::ShapeRef.new(shape: CreateOmniDashboardOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_omni_slo, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateOmniSlo"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateOmniSloInput)
        o.output = Shapes::ShapeRef.new(shape: CreateOmniSloOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_one_time_deep_link_code, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateOneTimeDeepLinkCode"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateOneTimeDeepLinkCodeInput)
        o.output = Shapes::ShapeRef.new(shape: CreateOneTimeDeepLinkCodeOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_provisioning_roles_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateProvisioningRolesForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateProvisioningRolesForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: CreateProvisioningRolesForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_space, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSpace"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateSpaceInput)
        o.output = Shapes::ShapeRef.new(shape: CreateSpaceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateViewRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_access_grant, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAccessGrant"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteAccessGrantInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteAccessGrantOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_access_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAccessProfile"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteAccessProfileInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteAccessProfileOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_alert, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAlert"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteAlertInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteAlertOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_domain, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDomain"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteDomainInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteDomainOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_domain_access_grant_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDomainAccessGrantForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteDomainAccessGrantForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteDomainAccessGrantForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_domain_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDomainForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteDomainForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteDomainForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_experiment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteExperiment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteExperimentInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteExperimentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_experiment_run, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteExperimentRun"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteExperimentRunInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteExperimentRunOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_integration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteIntegration"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteIntegrationInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteIntegrationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_lookup, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteLookup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteLookupRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteLookupResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_omni_dashboard, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteOmniDashboard"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteOmniDashboardInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteOmniDashboardOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_omni_slo, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteOmniSlo"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteOmniSloInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteOmniSloOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_space, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteSpace"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteSpaceInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteSpaceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteViewRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_access_grant, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAccessGrant"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAccessGrantInput)
        o.output = Shapes::ShapeRef.new(shape: GetAccessGrantOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_access_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAccessProfile"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAccessProfileInput)
        o.output = Shapes::ShapeRef.new(shape: GetAccessProfileOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_alert, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAlert"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAlertInput)
        o.output = Shapes::ShapeRef.new(shape: GetAlertOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_context_graph, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetContextGraph"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetContextGraphInput)
        o.output = Shapes::ShapeRef.new(shape: GetContextGraphOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_domain, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDomain"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetDomainInput)
        o.output = Shapes::ShapeRef.new(shape: GetDomainOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_domain_access_grant_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDomainAccessGrantForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetDomainAccessGrantForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: GetDomainAccessGrantForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_domain_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDomainForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetDomainForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: GetDomainForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_experiment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetExperiment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetExperimentInput)
        o.output = Shapes::ShapeRef.new(shape: GetExperimentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_experiment_run, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetExperimentRun"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetExperimentRunInput)
        o.output = Shapes::ShapeRef.new(shape: GetExperimentRunOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_integration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetIntegration"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetIntegrationInput)
        o.output = Shapes::ShapeRef.new(shape: GetIntegrationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_intelligence_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetIntelligenceConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetIntelligenceConfigurationInput)
        o.output = Shapes::ShapeRef.new(shape: GetIntelligenceConfigurationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_lookup, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLookup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetLookupRequest)
        o.output = Shapes::ShapeRef.new(shape: GetLookupResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_lookup_data, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLookupData"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetLookupDataRequest)
        o.output = Shapes::ShapeRef.new(shape: GetLookupDataResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_omni_dashboard, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOmniDashboard"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetOmniDashboardInput)
        o.output = Shapes::ShapeRef.new(shape: GetOmniDashboardOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_omni_slo, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOmniSlo"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetOmniSloInput)
        o.output = Shapes::ShapeRef.new(shape: GetOmniSloOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_space, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSpace"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetSpaceInput)
        o.output = Shapes::ShapeRef.new(shape: GetSpaceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_space_credentials_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSpaceCredentialsForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetSpaceCredentialsForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: GetSpaceCredentialsForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_space_data_access, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSpaceDataAccess"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetSpaceDataAccessInput)
        o.output = Shapes::ShapeRef.new(shape: GetSpaceDataAccessOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: PolicyTooLargeException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_telemetry_query_results, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTelemetryQueryResults"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetTelemetryQueryResultsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTelemetryQueryResultsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetViewRequest)
        o.output = Shapes::ShapeRef.new(shape: GetViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:list_access_grants, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAccessGrants"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAccessGrantsInput)
        o.output = Shapes::ShapeRef.new(shape: ListAccessGrantsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_access_profiles, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAccessProfiles"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAccessProfilesInput)
        o.output = Shapes::ShapeRef.new(shape: ListAccessProfilesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_alerts, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAlerts"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAlertsInput)
        o.output = Shapes::ShapeRef.new(shape: ListAlertsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_anomalies, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAnomalies"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAnomaliesInput)
        o.output = Shapes::ShapeRef.new(shape: ListAnomaliesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_domain_access_grants_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDomainAccessGrantsForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListDomainAccessGrantsForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: ListDomainAccessGrantsForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_domains, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDomains"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListDomainsInput)
        o.output = Shapes::ShapeRef.new(shape: ListDomainsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_experiment_runs, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListExperimentRuns"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListExperimentRunsInput)
        o.output = Shapes::ShapeRef.new(shape: ListExperimentRunsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_experiments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListExperiments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListExperimentsInput)
        o.output = Shapes::ShapeRef.new(shape: ListExperimentsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_integrations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListIntegrations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListIntegrationsInput)
        o.output = Shapes::ShapeRef.new(shape: ListIntegrationsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_lookups, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListLookups"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListLookupsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListLookupsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_observations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListObservations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListObservationsInput)
        o.output = Shapes::ShapeRef.new(shape: ListObservationsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_omni_dashboards, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListOmniDashboards"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListOmniDashboardsInput)
        o.output = Shapes::ShapeRef.new(shape: ListOmniDashboardsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_omni_slos, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListOmniSlos"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListOmniSlosInput)
        o.output = Shapes::ShapeRef.new(shape: ListOmniSlosOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_spaces, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSpaces"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListSpacesInput)
        o.output = Shapes::ShapeRef.new(shape: ListSpacesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_spaces_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSpacesForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListSpacesForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: ListSpacesForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_telemetry_fields, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTelemetryFields"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListTelemetryFieldsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTelemetryFieldsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_telemetry_query_sessions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTelemetryQuerySessions"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListTelemetryQuerySessionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTelemetryQuerySessionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_views, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListViews"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListViewsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListViewsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:put_experiment_run_results, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutExperimentRunResults"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PutExperimentRunResultsInput)
        o.output = Shapes::ShapeRef.new(shape: PutExperimentRunResultsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:put_intelligence_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutIntelligenceConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PutIntelligenceConfigurationInput)
        o.output = Shapes::ShapeRef.new(shape: PutIntelligenceConfigurationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:search_principals, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchPrincipals"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: SearchPrincipalsInput)
        o.output = Shapes::ShapeRef.new(shape: SearchPrincipalsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:start_experiment_run, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartExperimentRun"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartExperimentRunInput)
        o.output = Shapes::ShapeRef.new(shape: StartExperimentRunOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:start_telemetry_query, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartTelemetryQuery"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartTelemetryQueryRequest)
        o.output = Shapes::ShapeRef.new(shape: StartTelemetryQueryResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_telemetry_query_session, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartTelemetryQuerySession"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartTelemetryQuerySessionRequest)
        o.output = Shapes::ShapeRef.new(shape: StartTelemetryQuerySessionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:stop_experiment_run, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StopExperimentRun"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StopExperimentRunInput)
        o.output = Shapes::ShapeRef.new(shape: StopExperimentRunOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:stop_telemetry_query, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StopTelemetryQuery"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StopTelemetryQueryRequest)
        o.output = Shapes::ShapeRef.new(shape: StopTelemetryQueryResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:stop_telemetry_query_session, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StopTelemetryQuerySession"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StopTelemetryQuerySessionRequest)
        o.output = Shapes::ShapeRef.new(shape: StopTelemetryQuerySessionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:submit_feedback, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SubmitFeedback"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: SubmitFeedbackInput)
        o.output = Shapes::ShapeRef.new(shape: SubmitFeedbackOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_access_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAccessProfile"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateAccessProfileInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateAccessProfileOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:update_alert, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAlert"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateAlertInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateAlertOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_domain, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateDomain"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateDomainInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateDomainOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:update_domain_for_organization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateDomainForOrganization"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateDomainForOrganizationInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateDomainForOrganizationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_experiment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateExperiment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateExperimentInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateExperimentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_integration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateIntegration"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateIntegrationInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateIntegrationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_lookup, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateLookup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateLookupRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateLookupResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_omni_dashboard, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateOmniDashboard"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateOmniDashboardInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateOmniDashboardOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:update_omni_slo, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateOmniSlo"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateOmniSloInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateOmniSloOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_space, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateSpace"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateSpaceInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateSpaceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:update_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateViewRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)
    end

  end
end
