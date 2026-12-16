# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::LakeFormation
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessContribution = Shapes::StructureShape.new(name: 'AccessContribution')
    AccessContributionList = Shapes::ListShape.new(name: 'AccessContributionList')
    AccessDecision = Shapes::StructureShape.new(name: 'AccessDecision')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessKeyIdString = Shapes::StringShape.new(name: 'AccessKeyIdString')
    AccountIdString = Shapes::StringShape.new(name: 'AccountIdString')
    AddLFTagsToResourceRequest = Shapes::StructureShape.new(name: 'AddLFTagsToResourceRequest')
    AddLFTagsToResourceResponse = Shapes::StructureShape.new(name: 'AddLFTagsToResourceResponse')
    AddObjectInput = Shapes::StructureShape.new(name: 'AddObjectInput')
    AdditionalContextMap = Shapes::MapShape.new(name: 'AdditionalContextMap')
    AllRowsWildcard = Shapes::StructureShape.new(name: 'AllRowsWildcard')
    AlreadyExistsException = Shapes::StructureShape.new(name: 'AlreadyExistsException')
    AnalyzeAccessGroupList = Shapes::ListShape.new(name: 'AnalyzeAccessGroupList')
    AnalyzeAccessRequest = Shapes::StructureShape.new(name: 'AnalyzeAccessRequest')
    AnalyzeAccessResponse = Shapes::StructureShape.new(name: 'AnalyzeAccessResponse')
    AnyResource = Shapes::StructureShape.new(name: 'AnyResource')
    AnyResourceSupportedTypes = Shapes::StringShape.new(name: 'AnyResourceSupportedTypes')
    ApplicationArn = Shapes::StringShape.new(name: 'ApplicationArn')
    ApplicationStatus = Shapes::StringShape.new(name: 'ApplicationStatus')
    AssumeDecoratedRoleWithSAMLRequest = Shapes::StructureShape.new(name: 'AssumeDecoratedRoleWithSAMLRequest')
    AssumeDecoratedRoleWithSAMLResponse = Shapes::StructureShape.new(name: 'AssumeDecoratedRoleWithSAMLResponse')
    AttachRLSPolicyRequest = Shapes::StructureShape.new(name: 'AttachRLSPolicyRequest')
    AttachRLSPolicyResponse = Shapes::StructureShape.new(name: 'AttachRLSPolicyResponse')
    AuditContext = Shapes::StructureShape.new(name: 'AuditContext')
    AuditContextString = Shapes::StringShape.new(name: 'AuditContextString')
    AuthorizedSessionTagValueList = Shapes::ListShape.new(name: 'AuthorizedSessionTagValueList')
    BatchGrantPermissionsRequest = Shapes::StructureShape.new(name: 'BatchGrantPermissionsRequest')
    BatchGrantPermissionsResponse = Shapes::StructureShape.new(name: 'BatchGrantPermissionsResponse')
    BatchPermissionsFailureEntry = Shapes::StructureShape.new(name: 'BatchPermissionsFailureEntry')
    BatchPermissionsFailureList = Shapes::ListShape.new(name: 'BatchPermissionsFailureList')
    BatchPermissionsRequestEntry = Shapes::StructureShape.new(name: 'BatchPermissionsRequestEntry')
    BatchPermissionsRequestEntryList = Shapes::ListShape.new(name: 'BatchPermissionsRequestEntryList')
    BatchRevokePermissionsRequest = Shapes::StructureShape.new(name: 'BatchRevokePermissionsRequest')
    BatchRevokePermissionsResponse = Shapes::StructureShape.new(name: 'BatchRevokePermissionsResponse')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    BooleanNullable = Shapes::BooleanShape.new(name: 'BooleanNullable')
    CancelTransactionRequest = Shapes::StructureShape.new(name: 'CancelTransactionRequest')
    CancelTransactionResponse = Shapes::StructureShape.new(name: 'CancelTransactionResponse')
    CatalogIdString = Shapes::StringShape.new(name: 'CatalogIdString')
    CatalogResource = Shapes::StructureShape.new(name: 'CatalogResource')
    CellFilter = Shapes::StructureShape.new(name: 'CellFilter')
    CellFilters = Shapes::ListShape.new(name: 'CellFilters')
    Column = Shapes::StructureShape.new(name: 'Column')
    ColumnLFTag = Shapes::StructureShape.new(name: 'ColumnLFTag')
    ColumnLFTagsList = Shapes::ListShape.new(name: 'ColumnLFTagsList')
    ColumnList = Shapes::ListShape.new(name: 'ColumnList')
    ColumnNames = Shapes::ListShape.new(name: 'ColumnNames')
    ColumnTypeString = Shapes::StringShape.new(name: 'ColumnTypeString')
    ColumnWildcard = Shapes::StructureShape.new(name: 'ColumnWildcard')
    CommitTransactionRequest = Shapes::StructureShape.new(name: 'CommitTransactionRequest')
    CommitTransactionResponse = Shapes::StructureShape.new(name: 'CommitTransactionResponse')
    ComparisonOperator = Shapes::StringShape.new(name: 'ComparisonOperator')
    ConcurrentModificationException = Shapes::StructureShape.new(name: 'ConcurrentModificationException')
    Condition = Shapes::StructureShape.new(name: 'Condition')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ContextAttribute = Shapes::StructureShape.new(name: 'ContextAttribute')
    ContextAttributeKey = Shapes::StringShape.new(name: 'ContextAttributeKey')
    ContextAttributeProviderType = Shapes::StringShape.new(name: 'ContextAttributeProviderType')
    ContextAttributeValue = Shapes::StringShape.new(name: 'ContextAttributeValue')
    ContextAttributesList = Shapes::ListShape.new(name: 'ContextAttributesList')
    ContextKey = Shapes::StringShape.new(name: 'ContextKey')
    ContextValue = Shapes::StringShape.new(name: 'ContextValue')
    CreateDataCellsFilterRequest = Shapes::StructureShape.new(name: 'CreateDataCellsFilterRequest')
    CreateDataCellsFilterResponse = Shapes::StructureShape.new(name: 'CreateDataCellsFilterResponse')
    CreateLFTagExpressionRequest = Shapes::StructureShape.new(name: 'CreateLFTagExpressionRequest')
    CreateLFTagExpressionResponse = Shapes::StructureShape.new(name: 'CreateLFTagExpressionResponse')
    CreateLFTagRequest = Shapes::StructureShape.new(name: 'CreateLFTagRequest')
    CreateLFTagResponse = Shapes::StructureShape.new(name: 'CreateLFTagResponse')
    CreateLakeFormationIdentityCenterConfigurationRequest = Shapes::StructureShape.new(name: 'CreateLakeFormationIdentityCenterConfigurationRequest')
    CreateLakeFormationIdentityCenterConfigurationResponse = Shapes::StructureShape.new(name: 'CreateLakeFormationIdentityCenterConfigurationResponse')
    CreateLakeFormationOptInRequest = Shapes::StructureShape.new(name: 'CreateLakeFormationOptInRequest')
    CreateLakeFormationOptInResponse = Shapes::StructureShape.new(name: 'CreateLakeFormationOptInResponse')
    CreateRLSPolicyRequest = Shapes::StructureShape.new(name: 'CreateRLSPolicyRequest')
    CreateRLSPolicyResponse = Shapes::StructureShape.new(name: 'CreateRLSPolicyResponse')
    CredentialTimeoutDurationSecondInteger = Shapes::IntegerShape.new(name: 'CredentialTimeoutDurationSecondInteger')
    CredentialsScope = Shapes::StringShape.new(name: 'CredentialsScope')
    DataCellsFilter = Shapes::StructureShape.new(name: 'DataCellsFilter')
    DataCellsFilterList = Shapes::ListShape.new(name: 'DataCellsFilterList')
    DataCellsFilterResource = Shapes::StructureShape.new(name: 'DataCellsFilterResource')
    DataLakePrincipal = Shapes::StructureShape.new(name: 'DataLakePrincipal')
    DataLakePrincipalList = Shapes::ListShape.new(name: 'DataLakePrincipalList')
    DataLakePrincipalString = Shapes::StringShape.new(name: 'DataLakePrincipalString')
    DataLakeResourceType = Shapes::StringShape.new(name: 'DataLakeResourceType')
    DataLakeSettings = Shapes::StructureShape.new(name: 'DataLakeSettings')
    DataLocationResource = Shapes::StructureShape.new(name: 'DataLocationResource')
    DatabaseLFTagsList = Shapes::ListShape.new(name: 'DatabaseLFTagsList')
    DatabaseResource = Shapes::StructureShape.new(name: 'DatabaseResource')
    DateTime = Shapes::TimestampShape.new(name: 'DateTime', timestampFormat: "iso8601")
    DeleteDataCellsFilterRequest = Shapes::StructureShape.new(name: 'DeleteDataCellsFilterRequest')
    DeleteDataCellsFilterResponse = Shapes::StructureShape.new(name: 'DeleteDataCellsFilterResponse')
    DeleteLFTagExpressionRequest = Shapes::StructureShape.new(name: 'DeleteLFTagExpressionRequest')
    DeleteLFTagExpressionResponse = Shapes::StructureShape.new(name: 'DeleteLFTagExpressionResponse')
    DeleteLFTagRequest = Shapes::StructureShape.new(name: 'DeleteLFTagRequest')
    DeleteLFTagResponse = Shapes::StructureShape.new(name: 'DeleteLFTagResponse')
    DeleteLakeFormationIdentityCenterConfigurationRequest = Shapes::StructureShape.new(name: 'DeleteLakeFormationIdentityCenterConfigurationRequest')
    DeleteLakeFormationIdentityCenterConfigurationResponse = Shapes::StructureShape.new(name: 'DeleteLakeFormationIdentityCenterConfigurationResponse')
    DeleteLakeFormationOptInRequest = Shapes::StructureShape.new(name: 'DeleteLakeFormationOptInRequest')
    DeleteLakeFormationOptInResponse = Shapes::StructureShape.new(name: 'DeleteLakeFormationOptInResponse')
    DeleteObjectInput = Shapes::StructureShape.new(name: 'DeleteObjectInput')
    DeleteObjectsOnCancelRequest = Shapes::StructureShape.new(name: 'DeleteObjectsOnCancelRequest')
    DeleteObjectsOnCancelResponse = Shapes::StructureShape.new(name: 'DeleteObjectsOnCancelResponse')
    DeleteRLSPolicyRequest = Shapes::StructureShape.new(name: 'DeleteRLSPolicyRequest')
    DeleteRLSPolicyResponse = Shapes::StructureShape.new(name: 'DeleteRLSPolicyResponse')
    DeregisterResourceRequest = Shapes::StructureShape.new(name: 'DeregisterResourceRequest')
    DeregisterResourceResponse = Shapes::StructureShape.new(name: 'DeregisterResourceResponse')
    DescribeLakeFormationIdentityCenterConfigurationRequest = Shapes::StructureShape.new(name: 'DescribeLakeFormationIdentityCenterConfigurationRequest')
    DescribeLakeFormationIdentityCenterConfigurationResponse = Shapes::StructureShape.new(name: 'DescribeLakeFormationIdentityCenterConfigurationResponse')
    DescribeResourceRequest = Shapes::StructureShape.new(name: 'DescribeResourceRequest')
    DescribeResourceResponse = Shapes::StructureShape.new(name: 'DescribeResourceResponse')
    DescribeTransactionRequest = Shapes::StructureShape.new(name: 'DescribeTransactionRequest')
    DescribeTransactionResponse = Shapes::StructureShape.new(name: 'DescribeTransactionResponse')
    DescriptionString = Shapes::StringShape.new(name: 'DescriptionString')
    DetachRLSPolicyRequest = Shapes::StructureShape.new(name: 'DetachRLSPolicyRequest')
    DetachRLSPolicyResponse = Shapes::StructureShape.new(name: 'DetachRLSPolicyResponse')
    DetailsMap = Shapes::StructureShape.new(name: 'DetailsMap')
    ETagString = Shapes::StringShape.new(name: 'ETagString')
    EnableStatus = Shapes::StringShape.new(name: 'EnableStatus')
    EntityNotFoundException = Shapes::StructureShape.new(name: 'EntityNotFoundException')
    ErrorDetail = Shapes::StructureShape.new(name: 'ErrorDetail')
    ErrorMessageString = Shapes::StringShape.new(name: 'ErrorMessageString')
    ExecutionStatistics = Shapes::StructureShape.new(name: 'ExecutionStatistics')
    ExpirationTimestamp = Shapes::TimestampShape.new(name: 'ExpirationTimestamp')
    ExpiredException = Shapes::StructureShape.new(name: 'ExpiredException')
    Expression = Shapes::ListShape.new(name: 'Expression')
    ExpressionString = Shapes::StringShape.new(name: 'ExpressionString')
    ExtendTransactionRequest = Shapes::StructureShape.new(name: 'ExtendTransactionRequest')
    ExtendTransactionResponse = Shapes::StructureShape.new(name: 'ExtendTransactionResponse')
    ExternalFilteringConfiguration = Shapes::StructureShape.new(name: 'ExternalFilteringConfiguration')
    FederationSourceErrorCode = Shapes::StringShape.new(name: 'FederationSourceErrorCode')
    FederationSourceException = Shapes::StructureShape.new(name: 'FederationSourceException')
    FederationSourceRetryableException = Shapes::StructureShape.new(name: 'FederationSourceRetryableException')
    FieldNameString = Shapes::StringShape.new(name: 'FieldNameString')
    FilterCondition = Shapes::StructureShape.new(name: 'FilterCondition')
    FilterConditionList = Shapes::ListShape.new(name: 'FilterConditionList')
    GetDataCellsFilterRequest = Shapes::StructureShape.new(name: 'GetDataCellsFilterRequest')
    GetDataCellsFilterResponse = Shapes::StructureShape.new(name: 'GetDataCellsFilterResponse')
    GetDataLakePrincipalRequest = Shapes::StructureShape.new(name: 'GetDataLakePrincipalRequest')
    GetDataLakePrincipalResponse = Shapes::StructureShape.new(name: 'GetDataLakePrincipalResponse')
    GetDataLakeSettingsRequest = Shapes::StructureShape.new(name: 'GetDataLakeSettingsRequest')
    GetDataLakeSettingsResponse = Shapes::StructureShape.new(name: 'GetDataLakeSettingsResponse')
    GetEffectivePermissionsForPathRequest = Shapes::StructureShape.new(name: 'GetEffectivePermissionsForPathRequest')
    GetEffectivePermissionsForPathResponse = Shapes::StructureShape.new(name: 'GetEffectivePermissionsForPathResponse')
    GetGlueFunctionSessionContextRequest = Shapes::StructureShape.new(name: 'GetGlueFunctionSessionContextRequest')
    GetGlueFunctionSessionContextResponse = Shapes::StructureShape.new(name: 'GetGlueFunctionSessionContextResponse')
    GetLFTagExpressionRequest = Shapes::StructureShape.new(name: 'GetLFTagExpressionRequest')
    GetLFTagExpressionResponse = Shapes::StructureShape.new(name: 'GetLFTagExpressionResponse')
    GetLFTagRequest = Shapes::StructureShape.new(name: 'GetLFTagRequest')
    GetLFTagResponse = Shapes::StructureShape.new(name: 'GetLFTagResponse')
    GetQueryStateRequest = Shapes::StructureShape.new(name: 'GetQueryStateRequest')
    GetQueryStateRequestQueryIdString = Shapes::StringShape.new(name: 'GetQueryStateRequestQueryIdString')
    GetQueryStateResponse = Shapes::StructureShape.new(name: 'GetQueryStateResponse')
    GetQueryStatisticsRequest = Shapes::StructureShape.new(name: 'GetQueryStatisticsRequest')
    GetQueryStatisticsRequestQueryIdString = Shapes::StringShape.new(name: 'GetQueryStatisticsRequestQueryIdString')
    GetQueryStatisticsResponse = Shapes::StructureShape.new(name: 'GetQueryStatisticsResponse')
    GetRLSPolicyRequest = Shapes::StructureShape.new(name: 'GetRLSPolicyRequest')
    GetRLSPolicyResponse = Shapes::StructureShape.new(name: 'GetRLSPolicyResponse')
    GetResourceLFTagsRequest = Shapes::StructureShape.new(name: 'GetResourceLFTagsRequest')
    GetResourceLFTagsResponse = Shapes::StructureShape.new(name: 'GetResourceLFTagsResponse')
    GetTableObjectsRequest = Shapes::StructureShape.new(name: 'GetTableObjectsRequest')
    GetTableObjectsResponse = Shapes::StructureShape.new(name: 'GetTableObjectsResponse')
    GetTemporaryDataLocationCredentialsRequest = Shapes::StructureShape.new(name: 'GetTemporaryDataLocationCredentialsRequest')
    GetTemporaryDataLocationCredentialsResponse = Shapes::StructureShape.new(name: 'GetTemporaryDataLocationCredentialsResponse')
    GetTemporaryGlueFunctionCredentialsRequest = Shapes::StructureShape.new(name: 'GetTemporaryGlueFunctionCredentialsRequest')
    GetTemporaryGlueFunctionCredentialsResponse = Shapes::StructureShape.new(name: 'GetTemporaryGlueFunctionCredentialsResponse')
    GetTemporaryGluePartitionCredentialsRequest = Shapes::StructureShape.new(name: 'GetTemporaryGluePartitionCredentialsRequest')
    GetTemporaryGluePartitionCredentialsResponse = Shapes::StructureShape.new(name: 'GetTemporaryGluePartitionCredentialsResponse')
    GetTemporaryGlueTableCredentialsRequest = Shapes::StructureShape.new(name: 'GetTemporaryGlueTableCredentialsRequest')
    GetTemporaryGlueTableCredentialsResponse = Shapes::StructureShape.new(name: 'GetTemporaryGlueTableCredentialsResponse')
    GetWorkUnitResultsRequest = Shapes::StructureShape.new(name: 'GetWorkUnitResultsRequest')
    GetWorkUnitResultsRequestQueryIdString = Shapes::StringShape.new(name: 'GetWorkUnitResultsRequestQueryIdString')
    GetWorkUnitResultsRequestWorkUnitIdLong = Shapes::IntegerShape.new(name: 'GetWorkUnitResultsRequestWorkUnitIdLong')
    GetWorkUnitResultsResponse = Shapes::StructureShape.new(name: 'GetWorkUnitResultsResponse')
    GetWorkUnitsRequest = Shapes::StructureShape.new(name: 'GetWorkUnitsRequest')
    GetWorkUnitsRequestQueryIdString = Shapes::StringShape.new(name: 'GetWorkUnitsRequestQueryIdString')
    GetWorkUnitsResponse = Shapes::StructureShape.new(name: 'GetWorkUnitsResponse')
    GlueEncryptionException = Shapes::StructureShape.new(name: 'GlueEncryptionException')
    GrantPermissionsRequest = Shapes::StructureShape.new(name: 'GrantPermissionsRequest')
    GrantPermissionsResponse = Shapes::StructureShape.new(name: 'GrantPermissionsResponse')
    HashString = Shapes::StringShape.new(name: 'HashString')
    IAMRoleArn = Shapes::StringShape.new(name: 'IAMRoleArn')
    IAMSAMLProviderArn = Shapes::StringShape.new(name: 'IAMSAMLProviderArn')
    Identifier = Shapes::StringShape.new(name: 'Identifier')
    IdentityCenterInstanceArn = Shapes::StringShape.new(name: 'IdentityCenterInstanceArn')
    IdentityString = Shapes::StringShape.new(name: 'IdentityString')
    IdpScopeList = Shapes::ListShape.new(name: 'IdpScopeList')
    IdpSettings = Shapes::StructureShape.new(name: 'IdpSettings')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServiceException = Shapes::StructureShape.new(name: 'InternalServiceException')
    InvalidInputException = Shapes::StructureShape.new(name: 'InvalidInputException')
    KeyString = Shapes::StringShape.new(name: 'KeyString')
    LFTag = Shapes::StructureShape.new(name: 'LFTag')
    LFTagError = Shapes::StructureShape.new(name: 'LFTagError')
    LFTagErrors = Shapes::ListShape.new(name: 'LFTagErrors')
    LFTagExpression = Shapes::StructureShape.new(name: 'LFTagExpression')
    LFTagExpressionResource = Shapes::StructureShape.new(name: 'LFTagExpressionResource')
    LFTagExpressionsList = Shapes::ListShape.new(name: 'LFTagExpressionsList')
    LFTagKey = Shapes::StringShape.new(name: 'LFTagKey')
    LFTagKeyResource = Shapes::StructureShape.new(name: 'LFTagKeyResource')
    LFTagPair = Shapes::StructureShape.new(name: 'LFTagPair')
    LFTagPolicyResource = Shapes::StructureShape.new(name: 'LFTagPolicyResource')
    LFTagValue = Shapes::StringShape.new(name: 'LFTagValue')
    LFTagsList = Shapes::ListShape.new(name: 'LFTagsList')
    LakeFormationOptInsInfo = Shapes::StructureShape.new(name: 'LakeFormationOptInsInfo')
    LakeFormationOptInsInfoList = Shapes::ListShape.new(name: 'LakeFormationOptInsInfoList')
    LastModifiedTimestamp = Shapes::TimestampShape.new(name: 'LastModifiedTimestamp')
    ListDataCellsFilterRequest = Shapes::StructureShape.new(name: 'ListDataCellsFilterRequest')
    ListDataCellsFilterResponse = Shapes::StructureShape.new(name: 'ListDataCellsFilterResponse')
    ListLFTagExpressionsRequest = Shapes::StructureShape.new(name: 'ListLFTagExpressionsRequest')
    ListLFTagExpressionsResponse = Shapes::StructureShape.new(name: 'ListLFTagExpressionsResponse')
    ListLFTagsRequest = Shapes::StructureShape.new(name: 'ListLFTagsRequest')
    ListLFTagsResponse = Shapes::StructureShape.new(name: 'ListLFTagsResponse')
    ListLakeFormationOptInsRequest = Shapes::StructureShape.new(name: 'ListLakeFormationOptInsRequest')
    ListLakeFormationOptInsResponse = Shapes::StructureShape.new(name: 'ListLakeFormationOptInsResponse')
    ListPermissionsRequest = Shapes::StructureShape.new(name: 'ListPermissionsRequest')
    ListPermissionsResponse = Shapes::StructureShape.new(name: 'ListPermissionsResponse')
    ListRLSPoliciesRequest = Shapes::StructureShape.new(name: 'ListRLSPoliciesRequest')
    ListRLSPoliciesResponse = Shapes::StructureShape.new(name: 'ListRLSPoliciesResponse')
    ListRLSPolicyAttachmentsRequest = Shapes::StructureShape.new(name: 'ListRLSPolicyAttachmentsRequest')
    ListRLSPolicyAttachmentsResponse = Shapes::StructureShape.new(name: 'ListRLSPolicyAttachmentsResponse')
    ListResourcesRequest = Shapes::StructureShape.new(name: 'ListResourcesRequest')
    ListResourcesResponse = Shapes::StructureShape.new(name: 'ListResourcesResponse')
    ListTableStorageOptimizersRequest = Shapes::StructureShape.new(name: 'ListTableStorageOptimizersRequest')
    ListTableStorageOptimizersResponse = Shapes::StructureShape.new(name: 'ListTableStorageOptimizersResponse')
    ListTransactionsRequest = Shapes::StructureShape.new(name: 'ListTransactionsRequest')
    ListTransactionsResponse = Shapes::StructureShape.new(name: 'ListTransactionsResponse')
    MessageString = Shapes::StringShape.new(name: 'MessageString')
    NameString = Shapes::StringShape.new(name: 'NameString')
    NullableBoolean = Shapes::BooleanShape.new(name: 'NullableBoolean')
    NullableString = Shapes::StringShape.new(name: 'NullableString')
    NumberOfBytes = Shapes::IntegerShape.new(name: 'NumberOfBytes')
    NumberOfItems = Shapes::IntegerShape.new(name: 'NumberOfItems')
    NumberOfMilliseconds = Shapes::IntegerShape.new(name: 'NumberOfMilliseconds')
    ObjectSize = Shapes::IntegerShape.new(name: 'ObjectSize')
    OperationTimeoutException = Shapes::StructureShape.new(name: 'OperationTimeoutException')
    OptimizerType = Shapes::StringShape.new(name: 'OptimizerType')
    PageSize = Shapes::IntegerShape.new(name: 'PageSize')
    ParametersMap = Shapes::MapShape.new(name: 'ParametersMap')
    ParametersMapValue = Shapes::StringShape.new(name: 'ParametersMapValue')
    PartitionObjects = Shapes::StructureShape.new(name: 'PartitionObjects')
    PartitionValueList = Shapes::StructureShape.new(name: 'PartitionValueList')
    PartitionValueString = Shapes::StringShape.new(name: 'PartitionValueString')
    PartitionValuesList = Shapes::ListShape.new(name: 'PartitionValuesList')
    PartitionedTableObjectsList = Shapes::ListShape.new(name: 'PartitionedTableObjectsList')
    PathString = Shapes::StringShape.new(name: 'PathString')
    PathStringList = Shapes::ListShape.new(name: 'PathStringList')
    Permission = Shapes::StringShape.new(name: 'Permission')
    PermissionList = Shapes::ListShape.new(name: 'PermissionList')
    PermissionType = Shapes::StringShape.new(name: 'PermissionType')
    PermissionTypeList = Shapes::ListShape.new(name: 'PermissionTypeList')
    PermissionTypeMismatchException = Shapes::StructureShape.new(name: 'PermissionTypeMismatchException')
    PlanningStatistics = Shapes::StructureShape.new(name: 'PlanningStatistics')
    PredicateString = Shapes::StringShape.new(name: 'PredicateString')
    PrincipalPermissions = Shapes::StructureShape.new(name: 'PrincipalPermissions')
    PrincipalPermissionsList = Shapes::ListShape.new(name: 'PrincipalPermissionsList')
    PrincipalResourcePermissions = Shapes::StructureShape.new(name: 'PrincipalResourcePermissions')
    PrincipalResourcePermissionsList = Shapes::ListShape.new(name: 'PrincipalResourcePermissionsList')
    PutDataLakeSettingsRequest = Shapes::StructureShape.new(name: 'PutDataLakeSettingsRequest')
    PutDataLakeSettingsResponse = Shapes::StructureShape.new(name: 'PutDataLakeSettingsResponse')
    QueryIdString = Shapes::StringShape.new(name: 'QueryIdString')
    QueryParameterMap = Shapes::MapShape.new(name: 'QueryParameterMap')
    QueryPlanningContext = Shapes::StructureShape.new(name: 'QueryPlanningContext')
    QueryPlanningContextDatabaseNameString = Shapes::StringShape.new(name: 'QueryPlanningContextDatabaseNameString')
    QuerySessionContext = Shapes::StructureShape.new(name: 'QuerySessionContext')
    QueryStateString = Shapes::StringShape.new(name: 'QueryStateString')
    RAMResourceShareArn = Shapes::StringShape.new(name: 'RAMResourceShareArn')
    RLSContribution = Shapes::StructureShape.new(name: 'RLSContribution')
    RLSContributionList = Shapes::ListShape.new(name: 'RLSContributionList')
    RLSPolicy = Shapes::StructureShape.new(name: 'RLSPolicy')
    RLSPolicyAttachment = Shapes::StructureShape.new(name: 'RLSPolicyAttachment')
    RLSPolicyAttachmentList = Shapes::ListShape.new(name: 'RLSPolicyAttachmentList')
    RLSPolicyList = Shapes::ListShape.new(name: 'RLSPolicyList')
    RLSPolicyResource = Shapes::StructureShape.new(name: 'RLSPolicyResource')
    RLSPolicyStatus = Shapes::StringShape.new(name: 'RLSPolicyStatus')
    RLSPolicyStatusReason = Shapes::StringShape.new(name: 'RLSPolicyStatusReason')
    RedshiftConnect = Shapes::StructureShape.new(name: 'RedshiftConnect')
    RedshiftScopeUnion = Shapes::UnionShape.new(name: 'RedshiftScopeUnion')
    RedshiftServiceIntegrations = Shapes::ListShape.new(name: 'RedshiftServiceIntegrations')
    RegisterResourceRequest = Shapes::StructureShape.new(name: 'RegisterResourceRequest')
    RegisterResourceResponse = Shapes::StructureShape.new(name: 'RegisterResourceResponse')
    RemoveLFTagsFromResourceRequest = Shapes::StructureShape.new(name: 'RemoveLFTagsFromResourceRequest')
    RemoveLFTagsFromResourceResponse = Shapes::StructureShape.new(name: 'RemoveLFTagsFromResourceResponse')
    Resource = Shapes::StructureShape.new(name: 'Resource')
    ResourceArnList = Shapes::ListShape.new(name: 'ResourceArnList')
    ResourceArnString = Shapes::StringShape.new(name: 'ResourceArnString')
    ResourceInfo = Shapes::StructureShape.new(name: 'ResourceInfo')
    ResourceInfoList = Shapes::ListShape.new(name: 'ResourceInfoList')
    ResourceNotReadyException = Shapes::StructureShape.new(name: 'ResourceNotReadyException')
    ResourceNumberLimitExceededException = Shapes::StructureShape.new(name: 'ResourceNumberLimitExceededException')
    ResourceShareList = Shapes::ListShape.new(name: 'ResourceShareList')
    ResourceShareType = Shapes::StringShape.new(name: 'ResourceShareType')
    ResourceType = Shapes::StringShape.new(name: 'ResourceType')
    Result = Shapes::StringShape.new(name: 'Result')
    ResultStream = Shapes::BlobShape.new(name: 'ResultStream', streaming: true)
    RevokePermissionsRequest = Shapes::StructureShape.new(name: 'RevokePermissionsRequest')
    RevokePermissionsResponse = Shapes::StructureShape.new(name: 'RevokePermissionsResponse')
    RowFilter = Shapes::StructureShape.new(name: 'RowFilter')
    SAMLAssertionString = Shapes::StringShape.new(name: 'SAMLAssertionString')
    ScopeTarget = Shapes::StringShape.new(name: 'ScopeTarget')
    ScopeTargets = Shapes::ListShape.new(name: 'ScopeTargets')
    SearchDatabasesByLFTagsRequest = Shapes::StructureShape.new(name: 'SearchDatabasesByLFTagsRequest')
    SearchDatabasesByLFTagsResponse = Shapes::StructureShape.new(name: 'SearchDatabasesByLFTagsResponse')
    SearchPageSize = Shapes::IntegerShape.new(name: 'SearchPageSize')
    SearchTablesByLFTagsRequest = Shapes::StructureShape.new(name: 'SearchTablesByLFTagsRequest')
    SearchTablesByLFTagsResponse = Shapes::StructureShape.new(name: 'SearchTablesByLFTagsResponse')
    SecretAccessKeyString = Shapes::StringShape.new(name: 'SecretAccessKeyString')
    SelectActionDetails = Shapes::StructureShape.new(name: 'SelectActionDetails')
    ServiceAuthorization = Shapes::StringShape.new(name: 'ServiceAuthorization')
    ServiceIntegrationList = Shapes::ListShape.new(name: 'ServiceIntegrationList')
    ServiceIntegrationUnion = Shapes::UnionShape.new(name: 'ServiceIntegrationUnion')
    SessionContextIdString = Shapes::StringShape.new(name: 'SessionContextIdString')
    SessionDurationSecondInteger = Shapes::IntegerShape.new(name: 'SessionDurationSecondInteger')
    SessionTokenString = Shapes::StringShape.new(name: 'SessionTokenString')
    StartQueryPlanningRequest = Shapes::StructureShape.new(name: 'StartQueryPlanningRequest')
    StartQueryPlanningResponse = Shapes::StructureShape.new(name: 'StartQueryPlanningResponse')
    StartTransactionRequest = Shapes::StructureShape.new(name: 'StartTransactionRequest')
    StartTransactionResponse = Shapes::StructureShape.new(name: 'StartTransactionResponse')
    StatisticsNotReadyYetException = Shapes::StructureShape.new(name: 'StatisticsNotReadyYetException')
    StorageOptimizer = Shapes::StructureShape.new(name: 'StorageOptimizer')
    StorageOptimizerConfig = Shapes::MapShape.new(name: 'StorageOptimizerConfig')
    StorageOptimizerConfigKey = Shapes::StringShape.new(name: 'StorageOptimizerConfigKey')
    StorageOptimizerConfigMap = Shapes::MapShape.new(name: 'StorageOptimizerConfigMap')
    StorageOptimizerConfigValue = Shapes::StringShape.new(name: 'StorageOptimizerConfigValue')
    StorageOptimizerList = Shapes::ListShape.new(name: 'StorageOptimizerList')
    String = Shapes::StringShape.new(name: 'String')
    StringValue = Shapes::StringShape.new(name: 'StringValue')
    StringValueList = Shapes::ListShape.new(name: 'StringValueList')
    SyntheticGetWorkUnitResultsRequestWorkUnitTokenString = Shapes::StringShape.new(name: 'SyntheticGetWorkUnitResultsRequestWorkUnitTokenString')
    SyntheticStartQueryPlanningRequestQueryString = Shapes::StringShape.new(name: 'SyntheticStartQueryPlanningRequestQueryString')
    TableLFTagsList = Shapes::ListShape.new(name: 'TableLFTagsList')
    TableObject = Shapes::StructureShape.new(name: 'TableObject')
    TableObjectList = Shapes::ListShape.new(name: 'TableObjectList')
    TableResource = Shapes::StructureShape.new(name: 'TableResource')
    TableWildcard = Shapes::StructureShape.new(name: 'TableWildcard')
    TableWithColumnsResource = Shapes::StructureShape.new(name: 'TableWithColumnsResource')
    TagValueList = Shapes::ListShape.new(name: 'TagValueList')
    TaggedDatabase = Shapes::StructureShape.new(name: 'TaggedDatabase')
    TaggedTable = Shapes::StructureShape.new(name: 'TaggedTable')
    TemporaryCredentials = Shapes::StructureShape.new(name: 'TemporaryCredentials')
    ThrottledException = Shapes::StructureShape.new(name: 'ThrottledException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    Token = Shapes::StringShape.new(name: 'Token')
    TokenString = Shapes::StringShape.new(name: 'TokenString')
    TransactionCanceledException = Shapes::StructureShape.new(name: 'TransactionCanceledException')
    TransactionCommitInProgressException = Shapes::StructureShape.new(name: 'TransactionCommitInProgressException')
    TransactionCommittedException = Shapes::StructureShape.new(name: 'TransactionCommittedException')
    TransactionDescription = Shapes::StructureShape.new(name: 'TransactionDescription')
    TransactionDescriptionList = Shapes::ListShape.new(name: 'TransactionDescriptionList')
    TransactionIdString = Shapes::StringShape.new(name: 'TransactionIdString')
    TransactionStatus = Shapes::StringShape.new(name: 'TransactionStatus')
    TransactionStatusFilter = Shapes::StringShape.new(name: 'TransactionStatusFilter')
    TransactionType = Shapes::StringShape.new(name: 'TransactionType')
    TrueFalseString = Shapes::StringShape.new(name: 'TrueFalseString')
    TrustedResourceOwners = Shapes::ListShape.new(name: 'TrustedResourceOwners')
    URI = Shapes::StringShape.new(name: 'URI')
    UpdateDataCellsFilterRequest = Shapes::StructureShape.new(name: 'UpdateDataCellsFilterRequest')
    UpdateDataCellsFilterResponse = Shapes::StructureShape.new(name: 'UpdateDataCellsFilterResponse')
    UpdateLFTagExpressionRequest = Shapes::StructureShape.new(name: 'UpdateLFTagExpressionRequest')
    UpdateLFTagExpressionResponse = Shapes::StructureShape.new(name: 'UpdateLFTagExpressionResponse')
    UpdateLFTagRequest = Shapes::StructureShape.new(name: 'UpdateLFTagRequest')
    UpdateLFTagResponse = Shapes::StructureShape.new(name: 'UpdateLFTagResponse')
    UpdateLakeFormationIdentityCenterConfigurationRequest = Shapes::StructureShape.new(name: 'UpdateLakeFormationIdentityCenterConfigurationRequest')
    UpdateLakeFormationIdentityCenterConfigurationResponse = Shapes::StructureShape.new(name: 'UpdateLakeFormationIdentityCenterConfigurationResponse')
    UpdateRLSPolicyRequest = Shapes::StructureShape.new(name: 'UpdateRLSPolicyRequest')
    UpdateRLSPolicyResponse = Shapes::StructureShape.new(name: 'UpdateRLSPolicyResponse')
    UpdateResourceRequest = Shapes::StructureShape.new(name: 'UpdateResourceRequest')
    UpdateResourceResponse = Shapes::StructureShape.new(name: 'UpdateResourceResponse')
    UpdateTableObjectsRequest = Shapes::StructureShape.new(name: 'UpdateTableObjectsRequest')
    UpdateTableObjectsResponse = Shapes::StructureShape.new(name: 'UpdateTableObjectsResponse')
    UpdateTableStorageOptimizerRequest = Shapes::StructureShape.new(name: 'UpdateTableStorageOptimizerRequest')
    UpdateTableStorageOptimizerResponse = Shapes::StructureShape.new(name: 'UpdateTableStorageOptimizerResponse')
    UserDefinedFunctionResource = Shapes::StructureShape.new(name: 'UserDefinedFunctionResource')
    UserDefinedFunctionWildcard = Shapes::StructureShape.new(name: 'UserDefinedFunctionWildcard')
    ValueString = Shapes::StringShape.new(name: 'ValueString')
    ValueStringList = Shapes::ListShape.new(name: 'ValueStringList')
    VerificationStatus = Shapes::StringShape.new(name: 'VerificationStatus')
    VersionString = Shapes::StringShape.new(name: 'VersionString')
    VirtualObject = Shapes::StructureShape.new(name: 'VirtualObject')
    VirtualObjectList = Shapes::ListShape.new(name: 'VirtualObjectList')
    WorkUnitIdLong = Shapes::IntegerShape.new(name: 'WorkUnitIdLong')
    WorkUnitRange = Shapes::StructureShape.new(name: 'WorkUnitRange')
    WorkUnitRangeList = Shapes::ListShape.new(name: 'WorkUnitRangeList')
    WorkUnitTokenString = Shapes::StringShape.new(name: 'WorkUnitTokenString')
    WorkUnitsNotReadyYetException = Shapes::StructureShape.new(name: 'WorkUnitsNotReadyYetException')
    WriteOperation = Shapes::StructureShape.new(name: 'WriteOperation')
    WriteOperationList = Shapes::ListShape.new(name: 'WriteOperationList')

    AccessContribution.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    AccessContribution.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    AccessContribution.add_member(:actions, Shapes::ShapeRef.new(shape: PermissionList, location_name: "Actions"))
    AccessContribution.add_member(:issuing_source, Shapes::ShapeRef.new(shape: ValueString, location_name: "IssuingSource"))
    AccessContribution.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    AccessContribution.struct_class = Types::AccessContribution

    AccessContributionList.member = Shapes::ShapeRef.new(shape: AccessContribution)

    AccessDecision.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    AccessDecision.add_member(:authorized_actions, Shapes::ShapeRef.new(shape: PermissionList, location_name: "AuthorizedActions"))
    AccessDecision.add_member(:select_action_details, Shapes::ShapeRef.new(shape: SelectActionDetails, location_name: "SelectActionDetails"))
    AccessDecision.add_member(:contributing_grants, Shapes::ShapeRef.new(shape: AccessContributionList, location_name: "ContributingGrants"))
    AccessDecision.add_member(:contributing_rls_policies, Shapes::ShapeRef.new(shape: RLSContributionList, location_name: "ContributingRLSPolicies"))
    AccessDecision.struct_class = Types::AccessDecision

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AddLFTagsToResourceRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    AddLFTagsToResourceRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    AddLFTagsToResourceRequest.add_member(:lf_tags, Shapes::ShapeRef.new(shape: LFTagsList, required: true, location_name: "LFTags"))
    AddLFTagsToResourceRequest.struct_class = Types::AddLFTagsToResourceRequest

    AddLFTagsToResourceResponse.add_member(:failures, Shapes::ShapeRef.new(shape: LFTagErrors, location_name: "Failures"))
    AddLFTagsToResourceResponse.struct_class = Types::AddLFTagsToResourceResponse

    AddObjectInput.add_member(:uri, Shapes::ShapeRef.new(shape: URI, required: true, location_name: "Uri"))
    AddObjectInput.add_member(:etag, Shapes::ShapeRef.new(shape: ETagString, required: true, location_name: "ETag"))
    AddObjectInput.add_member(:size, Shapes::ShapeRef.new(shape: ObjectSize, required: true, location_name: "Size"))
    AddObjectInput.add_member(:partition_values, Shapes::ShapeRef.new(shape: PartitionValuesList, location_name: "PartitionValues"))
    AddObjectInput.struct_class = Types::AddObjectInput

    AdditionalContextMap.key = Shapes::ShapeRef.new(shape: ContextKey)
    AdditionalContextMap.value = Shapes::ShapeRef.new(shape: ContextValue)

    AllRowsWildcard.struct_class = Types::AllRowsWildcard

    AlreadyExistsException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    AlreadyExistsException.struct_class = Types::AlreadyExistsException

    AnalyzeAccessGroupList.member = Shapes::ShapeRef.new(shape: ValueString)

    AnalyzeAccessRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, required: true, location_name: "Principal"))
    AnalyzeAccessRequest.add_member(:groups, Shapes::ShapeRef.new(shape: AnalyzeAccessGroupList, location_name: "Groups"))
    AnalyzeAccessRequest.add_member(:context_attributes, Shapes::ShapeRef.new(shape: ContextAttributesList, location_name: "ContextAttributes"))
    AnalyzeAccessRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    AnalyzeAccessRequest.struct_class = Types::AnalyzeAccessRequest

    AnalyzeAccessResponse.add_member(:access_decision, Shapes::ShapeRef.new(shape: AccessDecision, location_name: "AccessDecision"))
    AnalyzeAccessResponse.struct_class = Types::AnalyzeAccessResponse

    AnyResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    AnyResource.add_member(:resource_type, Shapes::ShapeRef.new(shape: AnyResourceSupportedTypes, required: true, location_name: "ResourceType"))
    AnyResource.struct_class = Types::AnyResource

    AssumeDecoratedRoleWithSAMLRequest.add_member(:saml_assertion, Shapes::ShapeRef.new(shape: SAMLAssertionString, required: true, location_name: "SAMLAssertion"))
    AssumeDecoratedRoleWithSAMLRequest.add_member(:role_arn, Shapes::ShapeRef.new(shape: IAMRoleArn, required: true, location_name: "RoleArn"))
    AssumeDecoratedRoleWithSAMLRequest.add_member(:principal_arn, Shapes::ShapeRef.new(shape: IAMSAMLProviderArn, required: true, location_name: "PrincipalArn"))
    AssumeDecoratedRoleWithSAMLRequest.add_member(:duration_seconds, Shapes::ShapeRef.new(shape: CredentialTimeoutDurationSecondInteger, location_name: "DurationSeconds"))
    AssumeDecoratedRoleWithSAMLRequest.struct_class = Types::AssumeDecoratedRoleWithSAMLRequest

    AssumeDecoratedRoleWithSAMLResponse.add_member(:access_key_id, Shapes::ShapeRef.new(shape: AccessKeyIdString, location_name: "AccessKeyId"))
    AssumeDecoratedRoleWithSAMLResponse.add_member(:secret_access_key, Shapes::ShapeRef.new(shape: SecretAccessKeyString, location_name: "SecretAccessKey"))
    AssumeDecoratedRoleWithSAMLResponse.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionTokenString, location_name: "SessionToken"))
    AssumeDecoratedRoleWithSAMLResponse.add_member(:expiration, Shapes::ShapeRef.new(shape: ExpirationTimestamp, location_name: "Expiration"))
    AssumeDecoratedRoleWithSAMLResponse.struct_class = Types::AssumeDecoratedRoleWithSAMLResponse

    AttachRLSPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    AttachRLSPolicyRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    AttachRLSPolicyRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    AttachRLSPolicyRequest.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    AttachRLSPolicyRequest.add_member(:set_default, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "SetDefault"))
    AttachRLSPolicyRequest.struct_class = Types::AttachRLSPolicyRequest

    AttachRLSPolicyResponse.struct_class = Types::AttachRLSPolicyResponse

    AuditContext.add_member(:additional_audit_context, Shapes::ShapeRef.new(shape: AuditContextString, location_name: "AdditionalAuditContext"))
    AuditContext.struct_class = Types::AuditContext

    AuthorizedSessionTagValueList.member = Shapes::ShapeRef.new(shape: NameString)

    BatchGrantPermissionsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    BatchGrantPermissionsRequest.add_member(:entries, Shapes::ShapeRef.new(shape: BatchPermissionsRequestEntryList, required: true, location_name: "Entries"))
    BatchGrantPermissionsRequest.struct_class = Types::BatchGrantPermissionsRequest

    BatchGrantPermissionsResponse.add_member(:failures, Shapes::ShapeRef.new(shape: BatchPermissionsFailureList, location_name: "Failures"))
    BatchGrantPermissionsResponse.struct_class = Types::BatchGrantPermissionsResponse

    BatchPermissionsFailureEntry.add_member(:request_entry, Shapes::ShapeRef.new(shape: BatchPermissionsRequestEntry, location_name: "RequestEntry"))
    BatchPermissionsFailureEntry.add_member(:error, Shapes::ShapeRef.new(shape: ErrorDetail, location_name: "Error"))
    BatchPermissionsFailureEntry.struct_class = Types::BatchPermissionsFailureEntry

    BatchPermissionsFailureList.member = Shapes::ShapeRef.new(shape: BatchPermissionsFailureEntry)

    BatchPermissionsRequestEntry.add_member(:id, Shapes::ShapeRef.new(shape: Identifier, required: true, location_name: "Id"))
    BatchPermissionsRequestEntry.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    BatchPermissionsRequestEntry.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    BatchPermissionsRequestEntry.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionList, location_name: "Permissions"))
    BatchPermissionsRequestEntry.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    BatchPermissionsRequestEntry.add_member(:permissions_with_grant_option, Shapes::ShapeRef.new(shape: PermissionList, location_name: "PermissionsWithGrantOption"))
    BatchPermissionsRequestEntry.struct_class = Types::BatchPermissionsRequestEntry

    BatchPermissionsRequestEntryList.member = Shapes::ShapeRef.new(shape: BatchPermissionsRequestEntry)

    BatchRevokePermissionsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    BatchRevokePermissionsRequest.add_member(:entries, Shapes::ShapeRef.new(shape: BatchPermissionsRequestEntryList, required: true, location_name: "Entries"))
    BatchRevokePermissionsRequest.struct_class = Types::BatchRevokePermissionsRequest

    BatchRevokePermissionsResponse.add_member(:failures, Shapes::ShapeRef.new(shape: BatchPermissionsFailureList, location_name: "Failures"))
    BatchRevokePermissionsResponse.struct_class = Types::BatchRevokePermissionsResponse

    CancelTransactionRequest.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, required: true, location_name: "TransactionId"))
    CancelTransactionRequest.struct_class = Types::CancelTransactionRequest

    CancelTransactionResponse.struct_class = Types::CancelTransactionResponse

    CatalogResource.add_member(:id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "Id"))
    CatalogResource.struct_class = Types::CatalogResource

    CellFilter.add_member(:column_name, Shapes::ShapeRef.new(shape: NameString, location_name: "ColumnName"))
    CellFilter.add_member(:row_filter_expression, Shapes::ShapeRef.new(shape: PredicateString, location_name: "RowFilterExpression"))
    CellFilter.struct_class = Types::CellFilter

    CellFilters.member = Shapes::ShapeRef.new(shape: CellFilter)

    Column.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    Column.add_member(:type, Shapes::ShapeRef.new(shape: ColumnTypeString, location_name: "Type"))
    Column.struct_class = Types::Column

    ColumnLFTag.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    ColumnLFTag.add_member(:lf_tags, Shapes::ShapeRef.new(shape: LFTagsList, location_name: "LFTags"))
    ColumnLFTag.struct_class = Types::ColumnLFTag

    ColumnLFTagsList.member = Shapes::ShapeRef.new(shape: ColumnLFTag)

    ColumnList.member = Shapes::ShapeRef.new(shape: Column)

    ColumnNames.member = Shapes::ShapeRef.new(shape: NameString)

    ColumnWildcard.add_member(:excluded_column_names, Shapes::ShapeRef.new(shape: ColumnNames, location_name: "ExcludedColumnNames"))
    ColumnWildcard.struct_class = Types::ColumnWildcard

    CommitTransactionRequest.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, required: true, location_name: "TransactionId"))
    CommitTransactionRequest.struct_class = Types::CommitTransactionRequest

    CommitTransactionResponse.add_member(:transaction_status, Shapes::ShapeRef.new(shape: TransactionStatus, location_name: "TransactionStatus"))
    CommitTransactionResponse.struct_class = Types::CommitTransactionResponse

    ConcurrentModificationException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    ConcurrentModificationException.struct_class = Types::ConcurrentModificationException

    Condition.add_member(:expression, Shapes::ShapeRef.new(shape: ExpressionString, location_name: "Expression"))
    Condition.struct_class = Types::Condition

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    ConflictException.struct_class = Types::ConflictException

    ContextAttribute.add_member(:key, Shapes::ShapeRef.new(shape: ContextAttributeKey, location_name: "Key"))
    ContextAttribute.add_member(:value, Shapes::ShapeRef.new(shape: ContextAttributeValue, location_name: "Value"))
    ContextAttribute.add_member(:provider_type, Shapes::ShapeRef.new(shape: ContextAttributeProviderType, location_name: "ProviderType"))
    ContextAttribute.struct_class = Types::ContextAttribute

    ContextAttributesList.member = Shapes::ShapeRef.new(shape: ContextAttribute)

    CreateDataCellsFilterRequest.add_member(:table_data, Shapes::ShapeRef.new(shape: DataCellsFilter, required: true, location_name: "TableData"))
    CreateDataCellsFilterRequest.struct_class = Types::CreateDataCellsFilterRequest

    CreateDataCellsFilterResponse.struct_class = Types::CreateDataCellsFilterResponse

    CreateLFTagExpressionRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    CreateLFTagExpressionRequest.add_member(:description, Shapes::ShapeRef.new(shape: DescriptionString, location_name: "Description"))
    CreateLFTagExpressionRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    CreateLFTagExpressionRequest.add_member(:expression, Shapes::ShapeRef.new(shape: Expression, required: true, location_name: "Expression"))
    CreateLFTagExpressionRequest.struct_class = Types::CreateLFTagExpressionRequest

    CreateLFTagExpressionResponse.struct_class = Types::CreateLFTagExpressionResponse

    CreateLFTagRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    CreateLFTagRequest.add_member(:tag_key, Shapes::ShapeRef.new(shape: LFTagKey, required: true, location_name: "TagKey"))
    CreateLFTagRequest.add_member(:tag_values, Shapes::ShapeRef.new(shape: TagValueList, required: true, location_name: "TagValues"))
    CreateLFTagRequest.struct_class = Types::CreateLFTagRequest

    CreateLFTagResponse.struct_class = Types::CreateLFTagResponse

    CreateLakeFormationIdentityCenterConfigurationRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    CreateLakeFormationIdentityCenterConfigurationRequest.add_member(:instance_arn, Shapes::ShapeRef.new(shape: IdentityCenterInstanceArn, location_name: "InstanceArn"))
    CreateLakeFormationIdentityCenterConfigurationRequest.add_member(:external_filtering, Shapes::ShapeRef.new(shape: ExternalFilteringConfiguration, location_name: "ExternalFiltering"))
    CreateLakeFormationIdentityCenterConfigurationRequest.add_member(:share_recipients, Shapes::ShapeRef.new(shape: DataLakePrincipalList, location_name: "ShareRecipients"))
    CreateLakeFormationIdentityCenterConfigurationRequest.add_member(:service_integrations, Shapes::ShapeRef.new(shape: ServiceIntegrationList, location_name: "ServiceIntegrations"))
    CreateLakeFormationIdentityCenterConfigurationRequest.struct_class = Types::CreateLakeFormationIdentityCenterConfigurationRequest

    CreateLakeFormationIdentityCenterConfigurationResponse.add_member(:application_arn, Shapes::ShapeRef.new(shape: ApplicationArn, location_name: "ApplicationArn"))
    CreateLakeFormationIdentityCenterConfigurationResponse.struct_class = Types::CreateLakeFormationIdentityCenterConfigurationResponse

    CreateLakeFormationOptInRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, required: true, location_name: "Principal"))
    CreateLakeFormationOptInRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    CreateLakeFormationOptInRequest.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    CreateLakeFormationOptInRequest.struct_class = Types::CreateLakeFormationOptInRequest

    CreateLakeFormationOptInResponse.struct_class = Types::CreateLakeFormationOptInResponse

    CreateRLSPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    CreateRLSPolicyRequest.add_member(:attachment_columns, Shapes::ShapeRef.new(shape: ColumnList, required: true, location_name: "AttachmentColumns"))
    CreateRLSPolicyRequest.add_member(:filter_expression, Shapes::ShapeRef.new(shape: PredicateString, required: true, location_name: "FilterExpression"))
    CreateRLSPolicyRequest.struct_class = Types::CreateRLSPolicyRequest

    CreateRLSPolicyResponse.struct_class = Types::CreateRLSPolicyResponse

    DataCellsFilter.add_member(:table_catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, required: true, location_name: "TableCatalogId"))
    DataCellsFilter.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    DataCellsFilter.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TableName"))
    DataCellsFilter.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    DataCellsFilter.add_member(:row_filter, Shapes::ShapeRef.new(shape: RowFilter, location_name: "RowFilter"))
    DataCellsFilter.add_member(:column_names, Shapes::ShapeRef.new(shape: ColumnNames, location_name: "ColumnNames"))
    DataCellsFilter.add_member(:column_wildcard, Shapes::ShapeRef.new(shape: ColumnWildcard, location_name: "ColumnWildcard"))
    DataCellsFilter.add_member(:version_id, Shapes::ShapeRef.new(shape: VersionString, location_name: "VersionId"))
    DataCellsFilter.struct_class = Types::DataCellsFilter

    DataCellsFilterList.member = Shapes::ShapeRef.new(shape: DataCellsFilter)

    DataCellsFilterResource.add_member(:table_catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "TableCatalogId"))
    DataCellsFilterResource.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, location_name: "DatabaseName"))
    DataCellsFilterResource.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, location_name: "TableName"))
    DataCellsFilterResource.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    DataCellsFilterResource.struct_class = Types::DataCellsFilterResource

    DataLakePrincipal.add_member(:data_lake_principal_identifier, Shapes::ShapeRef.new(shape: DataLakePrincipalString, location_name: "DataLakePrincipalIdentifier"))
    DataLakePrincipal.struct_class = Types::DataLakePrincipal

    DataLakePrincipalList.member = Shapes::ShapeRef.new(shape: DataLakePrincipal)

    DataLakeSettings.add_member(:data_lake_admins, Shapes::ShapeRef.new(shape: DataLakePrincipalList, location_name: "DataLakeAdmins"))
    DataLakeSettings.add_member(:read_only_admins, Shapes::ShapeRef.new(shape: DataLakePrincipalList, location_name: "ReadOnlyAdmins"))
    DataLakeSettings.add_member(:create_database_default_permissions, Shapes::ShapeRef.new(shape: PrincipalPermissionsList, location_name: "CreateDatabaseDefaultPermissions"))
    DataLakeSettings.add_member(:create_table_default_permissions, Shapes::ShapeRef.new(shape: PrincipalPermissionsList, location_name: "CreateTableDefaultPermissions"))
    DataLakeSettings.add_member(:parameters, Shapes::ShapeRef.new(shape: ParametersMap, location_name: "Parameters"))
    DataLakeSettings.add_member(:trusted_resource_owners, Shapes::ShapeRef.new(shape: TrustedResourceOwners, location_name: "TrustedResourceOwners"))
    DataLakeSettings.add_member(:allow_external_data_filtering, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "AllowExternalDataFiltering"))
    DataLakeSettings.add_member(:allow_full_table_external_data_access, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "AllowFullTableExternalDataAccess"))
    DataLakeSettings.add_member(:external_data_filtering_allow_list, Shapes::ShapeRef.new(shape: DataLakePrincipalList, location_name: "ExternalDataFilteringAllowList"))
    DataLakeSettings.add_member(:authorized_session_tag_value_list, Shapes::ShapeRef.new(shape: AuthorizedSessionTagValueList, location_name: "AuthorizedSessionTagValueList"))
    DataLakeSettings.add_member(:idp_settings, Shapes::ShapeRef.new(shape: IdpSettings, location_name: "IdpSettings"))
    DataLakeSettings.struct_class = Types::DataLakeSettings

    DataLocationResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DataLocationResource.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "ResourceArn"))
    DataLocationResource.struct_class = Types::DataLocationResource

    DatabaseLFTagsList.member = Shapes::ShapeRef.new(shape: TaggedDatabase)

    DatabaseResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DatabaseResource.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    DatabaseResource.struct_class = Types::DatabaseResource

    DeleteDataCellsFilterRequest.add_member(:table_catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "TableCatalogId"))
    DeleteDataCellsFilterRequest.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, location_name: "DatabaseName"))
    DeleteDataCellsFilterRequest.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, location_name: "TableName"))
    DeleteDataCellsFilterRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    DeleteDataCellsFilterRequest.struct_class = Types::DeleteDataCellsFilterRequest

    DeleteDataCellsFilterResponse.struct_class = Types::DeleteDataCellsFilterResponse

    DeleteLFTagExpressionRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    DeleteLFTagExpressionRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DeleteLFTagExpressionRequest.struct_class = Types::DeleteLFTagExpressionRequest

    DeleteLFTagExpressionResponse.struct_class = Types::DeleteLFTagExpressionResponse

    DeleteLFTagRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DeleteLFTagRequest.add_member(:tag_key, Shapes::ShapeRef.new(shape: LFTagKey, required: true, location_name: "TagKey"))
    DeleteLFTagRequest.struct_class = Types::DeleteLFTagRequest

    DeleteLFTagResponse.struct_class = Types::DeleteLFTagResponse

    DeleteLakeFormationIdentityCenterConfigurationRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DeleteLakeFormationIdentityCenterConfigurationRequest.struct_class = Types::DeleteLakeFormationIdentityCenterConfigurationRequest

    DeleteLakeFormationIdentityCenterConfigurationResponse.struct_class = Types::DeleteLakeFormationIdentityCenterConfigurationResponse

    DeleteLakeFormationOptInRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, required: true, location_name: "Principal"))
    DeleteLakeFormationOptInRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    DeleteLakeFormationOptInRequest.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    DeleteLakeFormationOptInRequest.struct_class = Types::DeleteLakeFormationOptInRequest

    DeleteLakeFormationOptInResponse.struct_class = Types::DeleteLakeFormationOptInResponse

    DeleteObjectInput.add_member(:uri, Shapes::ShapeRef.new(shape: URI, required: true, location_name: "Uri"))
    DeleteObjectInput.add_member(:etag, Shapes::ShapeRef.new(shape: ETagString, location_name: "ETag"))
    DeleteObjectInput.add_member(:partition_values, Shapes::ShapeRef.new(shape: PartitionValuesList, location_name: "PartitionValues"))
    DeleteObjectInput.struct_class = Types::DeleteObjectInput

    DeleteObjectsOnCancelRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DeleteObjectsOnCancelRequest.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    DeleteObjectsOnCancelRequest.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TableName"))
    DeleteObjectsOnCancelRequest.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, required: true, location_name: "TransactionId"))
    DeleteObjectsOnCancelRequest.add_member(:objects, Shapes::ShapeRef.new(shape: VirtualObjectList, required: true, location_name: "Objects"))
    DeleteObjectsOnCancelRequest.struct_class = Types::DeleteObjectsOnCancelRequest

    DeleteObjectsOnCancelResponse.struct_class = Types::DeleteObjectsOnCancelResponse

    DeleteRLSPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    DeleteRLSPolicyRequest.struct_class = Types::DeleteRLSPolicyRequest

    DeleteRLSPolicyResponse.struct_class = Types::DeleteRLSPolicyResponse

    DeregisterResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "ResourceArn"))
    DeregisterResourceRequest.struct_class = Types::DeregisterResourceRequest

    DeregisterResourceResponse.struct_class = Types::DeregisterResourceResponse

    DescribeLakeFormationIdentityCenterConfigurationRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DescribeLakeFormationIdentityCenterConfigurationRequest.struct_class = Types::DescribeLakeFormationIdentityCenterConfigurationRequest

    DescribeLakeFormationIdentityCenterConfigurationResponse.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    DescribeLakeFormationIdentityCenterConfigurationResponse.add_member(:instance_arn, Shapes::ShapeRef.new(shape: IdentityCenterInstanceArn, location_name: "InstanceArn"))
    DescribeLakeFormationIdentityCenterConfigurationResponse.add_member(:application_arn, Shapes::ShapeRef.new(shape: ApplicationArn, location_name: "ApplicationArn"))
    DescribeLakeFormationIdentityCenterConfigurationResponse.add_member(:external_filtering, Shapes::ShapeRef.new(shape: ExternalFilteringConfiguration, location_name: "ExternalFiltering"))
    DescribeLakeFormationIdentityCenterConfigurationResponse.add_member(:share_recipients, Shapes::ShapeRef.new(shape: DataLakePrincipalList, location_name: "ShareRecipients"))
    DescribeLakeFormationIdentityCenterConfigurationResponse.add_member(:service_integrations, Shapes::ShapeRef.new(shape: ServiceIntegrationList, location_name: "ServiceIntegrations"))
    DescribeLakeFormationIdentityCenterConfigurationResponse.add_member(:resource_share, Shapes::ShapeRef.new(shape: RAMResourceShareArn, location_name: "ResourceShare"))
    DescribeLakeFormationIdentityCenterConfigurationResponse.struct_class = Types::DescribeLakeFormationIdentityCenterConfigurationResponse

    DescribeResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "ResourceArn"))
    DescribeResourceRequest.struct_class = Types::DescribeResourceRequest

    DescribeResourceResponse.add_member(:resource_info, Shapes::ShapeRef.new(shape: ResourceInfo, location_name: "ResourceInfo"))
    DescribeResourceResponse.struct_class = Types::DescribeResourceResponse

    DescribeTransactionRequest.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, required: true, location_name: "TransactionId"))
    DescribeTransactionRequest.struct_class = Types::DescribeTransactionRequest

    DescribeTransactionResponse.add_member(:transaction_description, Shapes::ShapeRef.new(shape: TransactionDescription, location_name: "TransactionDescription"))
    DescribeTransactionResponse.struct_class = Types::DescribeTransactionResponse

    DetachRLSPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    DetachRLSPolicyRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    DetachRLSPolicyRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    DetachRLSPolicyRequest.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    DetachRLSPolicyRequest.add_member(:remove_default, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "RemoveDefault"))
    DetachRLSPolicyRequest.struct_class = Types::DetachRLSPolicyRequest

    DetachRLSPolicyResponse.struct_class = Types::DetachRLSPolicyResponse

    DetailsMap.add_member(:resource_share, Shapes::ShapeRef.new(shape: ResourceShareList, location_name: "ResourceShare"))
    DetailsMap.struct_class = Types::DetailsMap

    EntityNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    EntityNotFoundException.struct_class = Types::EntityNotFoundException

    ErrorDetail.add_member(:error_code, Shapes::ShapeRef.new(shape: NameString, location_name: "ErrorCode"))
    ErrorDetail.add_member(:error_message, Shapes::ShapeRef.new(shape: DescriptionString, location_name: "ErrorMessage"))
    ErrorDetail.struct_class = Types::ErrorDetail

    ExecutionStatistics.add_member(:average_execution_time_millis, Shapes::ShapeRef.new(shape: NumberOfMilliseconds, location_name: "AverageExecutionTimeMillis"))
    ExecutionStatistics.add_member(:data_scanned_bytes, Shapes::ShapeRef.new(shape: NumberOfBytes, location_name: "DataScannedBytes"))
    ExecutionStatistics.add_member(:work_units_executed_count, Shapes::ShapeRef.new(shape: NumberOfItems, location_name: "WorkUnitsExecutedCount"))
    ExecutionStatistics.struct_class = Types::ExecutionStatistics

    ExpiredException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    ExpiredException.struct_class = Types::ExpiredException

    Expression.member = Shapes::ShapeRef.new(shape: LFTag)

    ExtendTransactionRequest.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, location_name: "TransactionId"))
    ExtendTransactionRequest.struct_class = Types::ExtendTransactionRequest

    ExtendTransactionResponse.struct_class = Types::ExtendTransactionResponse

    ExternalFilteringConfiguration.add_member(:status, Shapes::ShapeRef.new(shape: EnableStatus, required: true, location_name: "Status"))
    ExternalFilteringConfiguration.add_member(:authorized_targets, Shapes::ShapeRef.new(shape: ScopeTargets, required: true, location_name: "AuthorizedTargets"))
    ExternalFilteringConfiguration.struct_class = Types::ExternalFilteringConfiguration

    FederationSourceException.add_member(:federation_source_error_code, Shapes::ShapeRef.new(shape: FederationSourceErrorCode, location_name: "FederationSourceErrorCode"))
    FederationSourceException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    FederationSourceException.struct_class = Types::FederationSourceException

    FederationSourceRetryableException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    FederationSourceRetryableException.struct_class = Types::FederationSourceRetryableException

    FilterCondition.add_member(:field, Shapes::ShapeRef.new(shape: FieldNameString, location_name: "Field"))
    FilterCondition.add_member(:comparison_operator, Shapes::ShapeRef.new(shape: ComparisonOperator, location_name: "ComparisonOperator"))
    FilterCondition.add_member(:string_value_list, Shapes::ShapeRef.new(shape: StringValueList, location_name: "StringValueList"))
    FilterCondition.struct_class = Types::FilterCondition

    FilterConditionList.member = Shapes::ShapeRef.new(shape: FilterCondition)

    GetDataCellsFilterRequest.add_member(:table_catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, required: true, location_name: "TableCatalogId"))
    GetDataCellsFilterRequest.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    GetDataCellsFilterRequest.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TableName"))
    GetDataCellsFilterRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    GetDataCellsFilterRequest.struct_class = Types::GetDataCellsFilterRequest

    GetDataCellsFilterResponse.add_member(:data_cells_filter, Shapes::ShapeRef.new(shape: DataCellsFilter, location_name: "DataCellsFilter"))
    GetDataCellsFilterResponse.struct_class = Types::GetDataCellsFilterResponse

    GetDataLakePrincipalRequest.struct_class = Types::GetDataLakePrincipalRequest

    GetDataLakePrincipalResponse.add_member(:identity, Shapes::ShapeRef.new(shape: IdentityString, location_name: "Identity"))
    GetDataLakePrincipalResponse.struct_class = Types::GetDataLakePrincipalResponse

    GetDataLakeSettingsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetDataLakeSettingsRequest.struct_class = Types::GetDataLakeSettingsRequest

    GetDataLakeSettingsResponse.add_member(:data_lake_settings, Shapes::ShapeRef.new(shape: DataLakeSettings, location_name: "DataLakeSettings"))
    GetDataLakeSettingsResponse.struct_class = Types::GetDataLakeSettingsResponse

    GetEffectivePermissionsForPathRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetEffectivePermissionsForPathRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "ResourceArn"))
    GetEffectivePermissionsForPathRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    GetEffectivePermissionsForPathRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    GetEffectivePermissionsForPathRequest.struct_class = Types::GetEffectivePermissionsForPathRequest

    GetEffectivePermissionsForPathResponse.add_member(:permissions, Shapes::ShapeRef.new(shape: PrincipalResourcePermissionsList, location_name: "Permissions"))
    GetEffectivePermissionsForPathResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    GetEffectivePermissionsForPathResponse.struct_class = Types::GetEffectivePermissionsForPathResponse

    GetGlueFunctionSessionContextRequest.add_member(:user_defined_function_arns, Shapes::ShapeRef.new(shape: ResourceArnList, required: true, location_name: "UserDefinedFunctionArns"))
    GetGlueFunctionSessionContextRequest.add_member(:duration_seconds, Shapes::ShapeRef.new(shape: SessionDurationSecondInteger, location_name: "DurationSeconds"))
    GetGlueFunctionSessionContextRequest.struct_class = Types::GetGlueFunctionSessionContextRequest

    GetGlueFunctionSessionContextResponse.add_member(:session_context_id, Shapes::ShapeRef.new(shape: SessionContextIdString, location_name: "SessionContextId"))
    GetGlueFunctionSessionContextResponse.add_member(:expiration, Shapes::ShapeRef.new(shape: ExpirationTimestamp, location_name: "Expiration"))
    GetGlueFunctionSessionContextResponse.struct_class = Types::GetGlueFunctionSessionContextResponse

    GetLFTagExpressionRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    GetLFTagExpressionRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetLFTagExpressionRequest.struct_class = Types::GetLFTagExpressionRequest

    GetLFTagExpressionResponse.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    GetLFTagExpressionResponse.add_member(:description, Shapes::ShapeRef.new(shape: DescriptionString, location_name: "Description"))
    GetLFTagExpressionResponse.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetLFTagExpressionResponse.add_member(:expression, Shapes::ShapeRef.new(shape: Expression, location_name: "Expression"))
    GetLFTagExpressionResponse.struct_class = Types::GetLFTagExpressionResponse

    GetLFTagRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetLFTagRequest.add_member(:tag_key, Shapes::ShapeRef.new(shape: LFTagKey, required: true, location_name: "TagKey"))
    GetLFTagRequest.struct_class = Types::GetLFTagRequest

    GetLFTagResponse.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetLFTagResponse.add_member(:tag_key, Shapes::ShapeRef.new(shape: LFTagKey, location_name: "TagKey"))
    GetLFTagResponse.add_member(:tag_values, Shapes::ShapeRef.new(shape: TagValueList, location_name: "TagValues"))
    GetLFTagResponse.struct_class = Types::GetLFTagResponse

    GetQueryStateRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: GetQueryStateRequestQueryIdString, required: true, location_name: "QueryId"))
    GetQueryStateRequest.struct_class = Types::GetQueryStateRequest

    GetQueryStateResponse.add_member(:error, Shapes::ShapeRef.new(shape: ErrorMessageString, location_name: "Error"))
    GetQueryStateResponse.add_member(:state, Shapes::ShapeRef.new(shape: QueryStateString, required: true, location_name: "State"))
    GetQueryStateResponse.struct_class = Types::GetQueryStateResponse

    GetQueryStatisticsRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: GetQueryStatisticsRequestQueryIdString, required: true, location_name: "QueryId"))
    GetQueryStatisticsRequest.struct_class = Types::GetQueryStatisticsRequest

    GetQueryStatisticsResponse.add_member(:execution_statistics, Shapes::ShapeRef.new(shape: ExecutionStatistics, location_name: "ExecutionStatistics"))
    GetQueryStatisticsResponse.add_member(:planning_statistics, Shapes::ShapeRef.new(shape: PlanningStatistics, location_name: "PlanningStatistics"))
    GetQueryStatisticsResponse.add_member(:query_submission_time, Shapes::ShapeRef.new(shape: DateTime, location_name: "QuerySubmissionTime"))
    GetQueryStatisticsResponse.struct_class = Types::GetQueryStatisticsResponse

    GetRLSPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    GetRLSPolicyRequest.struct_class = Types::GetRLSPolicyRequest

    GetRLSPolicyResponse.add_member(:rls_policy, Shapes::ShapeRef.new(shape: RLSPolicy, location_name: "RLSPolicy"))
    GetRLSPolicyResponse.struct_class = Types::GetRLSPolicyResponse

    GetResourceLFTagsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetResourceLFTagsRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    GetResourceLFTagsRequest.add_member(:show_assigned_lf_tags, Shapes::ShapeRef.new(shape: BooleanNullable, location_name: "ShowAssignedLFTags"))
    GetResourceLFTagsRequest.struct_class = Types::GetResourceLFTagsRequest

    GetResourceLFTagsResponse.add_member(:lf_tag_on_database, Shapes::ShapeRef.new(shape: LFTagsList, location_name: "LFTagOnDatabase"))
    GetResourceLFTagsResponse.add_member(:lf_tags_on_table, Shapes::ShapeRef.new(shape: LFTagsList, location_name: "LFTagsOnTable"))
    GetResourceLFTagsResponse.add_member(:lf_tags_on_columns, Shapes::ShapeRef.new(shape: ColumnLFTagsList, location_name: "LFTagsOnColumns"))
    GetResourceLFTagsResponse.struct_class = Types::GetResourceLFTagsResponse

    GetTableObjectsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GetTableObjectsRequest.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    GetTableObjectsRequest.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TableName"))
    GetTableObjectsRequest.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, location_name: "TransactionId"))
    GetTableObjectsRequest.add_member(:query_as_of_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "QueryAsOfTime"))
    GetTableObjectsRequest.add_member(:partition_predicate, Shapes::ShapeRef.new(shape: PredicateString, location_name: "PartitionPredicate"))
    GetTableObjectsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    GetTableObjectsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: TokenString, location_name: "NextToken"))
    GetTableObjectsRequest.struct_class = Types::GetTableObjectsRequest

    GetTableObjectsResponse.add_member(:objects, Shapes::ShapeRef.new(shape: PartitionedTableObjectsList, location_name: "Objects"))
    GetTableObjectsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: TokenString, location_name: "NextToken"))
    GetTableObjectsResponse.struct_class = Types::GetTableObjectsResponse

    GetTemporaryDataLocationCredentialsRequest.add_member(:duration_seconds, Shapes::ShapeRef.new(shape: CredentialTimeoutDurationSecondInteger, location_name: "DurationSeconds"))
    GetTemporaryDataLocationCredentialsRequest.add_member(:audit_context, Shapes::ShapeRef.new(shape: AuditContext, location_name: "AuditContext"))
    GetTemporaryDataLocationCredentialsRequest.add_member(:data_locations, Shapes::ShapeRef.new(shape: PathStringList, location_name: "DataLocations"))
    GetTemporaryDataLocationCredentialsRequest.add_member(:credentials_scope, Shapes::ShapeRef.new(shape: CredentialsScope, location_name: "CredentialsScope"))
    GetTemporaryDataLocationCredentialsRequest.struct_class = Types::GetTemporaryDataLocationCredentialsRequest

    GetTemporaryDataLocationCredentialsResponse.add_member(:credentials, Shapes::ShapeRef.new(shape: TemporaryCredentials, location_name: "Credentials"))
    GetTemporaryDataLocationCredentialsResponse.add_member(:accessible_data_locations, Shapes::ShapeRef.new(shape: PathStringList, location_name: "AccessibleDataLocations"))
    GetTemporaryDataLocationCredentialsResponse.add_member(:credentials_scope, Shapes::ShapeRef.new(shape: CredentialsScope, location_name: "CredentialsScope"))
    GetTemporaryDataLocationCredentialsResponse.struct_class = Types::GetTemporaryDataLocationCredentialsResponse

    GetTemporaryGlueFunctionCredentialsRequest.add_member(:user_defined_function_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "UserDefinedFunctionArn"))
    GetTemporaryGlueFunctionCredentialsRequest.add_member(:audit_context, Shapes::ShapeRef.new(shape: AuditContext, location_name: "AuditContext"))
    GetTemporaryGlueFunctionCredentialsRequest.struct_class = Types::GetTemporaryGlueFunctionCredentialsRequest

    GetTemporaryGlueFunctionCredentialsResponse.add_member(:access_key_id, Shapes::ShapeRef.new(shape: AccessKeyIdString, location_name: "AccessKeyId"))
    GetTemporaryGlueFunctionCredentialsResponse.add_member(:secret_access_key, Shapes::ShapeRef.new(shape: SecretAccessKeyString, location_name: "SecretAccessKey"))
    GetTemporaryGlueFunctionCredentialsResponse.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionTokenString, location_name: "SessionToken"))
    GetTemporaryGlueFunctionCredentialsResponse.add_member(:expiration, Shapes::ShapeRef.new(shape: ExpirationTimestamp, location_name: "Expiration"))
    GetTemporaryGlueFunctionCredentialsResponse.struct_class = Types::GetTemporaryGlueFunctionCredentialsResponse

    GetTemporaryGluePartitionCredentialsRequest.add_member(:table_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "TableArn"))
    GetTemporaryGluePartitionCredentialsRequest.add_member(:partition, Shapes::ShapeRef.new(shape: PartitionValueList, required: true, location_name: "Partition"))
    GetTemporaryGluePartitionCredentialsRequest.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionList, location_name: "Permissions"))
    GetTemporaryGluePartitionCredentialsRequest.add_member(:duration_seconds, Shapes::ShapeRef.new(shape: CredentialTimeoutDurationSecondInteger, location_name: "DurationSeconds"))
    GetTemporaryGluePartitionCredentialsRequest.add_member(:audit_context, Shapes::ShapeRef.new(shape: AuditContext, location_name: "AuditContext"))
    GetTemporaryGluePartitionCredentialsRequest.add_member(:supported_permission_types, Shapes::ShapeRef.new(shape: PermissionTypeList, location_name: "SupportedPermissionTypes"))
    GetTemporaryGluePartitionCredentialsRequest.struct_class = Types::GetTemporaryGluePartitionCredentialsRequest

    GetTemporaryGluePartitionCredentialsResponse.add_member(:access_key_id, Shapes::ShapeRef.new(shape: AccessKeyIdString, location_name: "AccessKeyId"))
    GetTemporaryGluePartitionCredentialsResponse.add_member(:secret_access_key, Shapes::ShapeRef.new(shape: SecretAccessKeyString, location_name: "SecretAccessKey"))
    GetTemporaryGluePartitionCredentialsResponse.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionTokenString, location_name: "SessionToken"))
    GetTemporaryGluePartitionCredentialsResponse.add_member(:expiration, Shapes::ShapeRef.new(shape: ExpirationTimestamp, location_name: "Expiration"))
    GetTemporaryGluePartitionCredentialsResponse.struct_class = Types::GetTemporaryGluePartitionCredentialsResponse

    GetTemporaryGlueTableCredentialsRequest.add_member(:table_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "TableArn"))
    GetTemporaryGlueTableCredentialsRequest.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionList, location_name: "Permissions"))
    GetTemporaryGlueTableCredentialsRequest.add_member(:duration_seconds, Shapes::ShapeRef.new(shape: CredentialTimeoutDurationSecondInteger, location_name: "DurationSeconds"))
    GetTemporaryGlueTableCredentialsRequest.add_member(:audit_context, Shapes::ShapeRef.new(shape: AuditContext, location_name: "AuditContext"))
    GetTemporaryGlueTableCredentialsRequest.add_member(:supported_permission_types, Shapes::ShapeRef.new(shape: PermissionTypeList, location_name: "SupportedPermissionTypes"))
    GetTemporaryGlueTableCredentialsRequest.add_member(:s3_path, Shapes::ShapeRef.new(shape: PathString, location_name: "S3Path"))
    GetTemporaryGlueTableCredentialsRequest.add_member(:query_session_context, Shapes::ShapeRef.new(shape: QuerySessionContext, location_name: "QuerySessionContext"))
    GetTemporaryGlueTableCredentialsRequest.struct_class = Types::GetTemporaryGlueTableCredentialsRequest

    GetTemporaryGlueTableCredentialsResponse.add_member(:access_key_id, Shapes::ShapeRef.new(shape: AccessKeyIdString, location_name: "AccessKeyId"))
    GetTemporaryGlueTableCredentialsResponse.add_member(:secret_access_key, Shapes::ShapeRef.new(shape: SecretAccessKeyString, location_name: "SecretAccessKey"))
    GetTemporaryGlueTableCredentialsResponse.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionTokenString, location_name: "SessionToken"))
    GetTemporaryGlueTableCredentialsResponse.add_member(:expiration, Shapes::ShapeRef.new(shape: ExpirationTimestamp, location_name: "Expiration"))
    GetTemporaryGlueTableCredentialsResponse.add_member(:vended_s3_path, Shapes::ShapeRef.new(shape: PathStringList, location_name: "VendedS3Path"))
    GetTemporaryGlueTableCredentialsResponse.struct_class = Types::GetTemporaryGlueTableCredentialsResponse

    GetWorkUnitResultsRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: GetWorkUnitResultsRequestQueryIdString, required: true, location_name: "QueryId"))
    GetWorkUnitResultsRequest.add_member(:work_unit_id, Shapes::ShapeRef.new(shape: GetWorkUnitResultsRequestWorkUnitIdLong, required: true, location_name: "WorkUnitId"))
    GetWorkUnitResultsRequest.add_member(:work_unit_token, Shapes::ShapeRef.new(shape: SyntheticGetWorkUnitResultsRequestWorkUnitTokenString, required: true, location_name: "WorkUnitToken"))
    GetWorkUnitResultsRequest.struct_class = Types::GetWorkUnitResultsRequest

    GetWorkUnitResultsResponse.add_member(:result_stream, Shapes::ShapeRef.new(shape: ResultStream, location_name: "ResultStream"))
    GetWorkUnitResultsResponse.struct_class = Types::GetWorkUnitResultsResponse
    GetWorkUnitResultsResponse[:payload] = :result_stream
    GetWorkUnitResultsResponse[:payload_member] = GetWorkUnitResultsResponse.member(:result_stream)

    GetWorkUnitsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    GetWorkUnitsRequest.add_member(:page_size, Shapes::ShapeRef.new(shape: Integer, location_name: "PageSize"))
    GetWorkUnitsRequest.add_member(:query_id, Shapes::ShapeRef.new(shape: GetWorkUnitsRequestQueryIdString, required: true, location_name: "QueryId"))
    GetWorkUnitsRequest.struct_class = Types::GetWorkUnitsRequest

    GetWorkUnitsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    GetWorkUnitsResponse.add_member(:query_id, Shapes::ShapeRef.new(shape: QueryIdString, required: true, location_name: "QueryId"))
    GetWorkUnitsResponse.add_member(:work_unit_ranges, Shapes::ShapeRef.new(shape: WorkUnitRangeList, required: true, location_name: "WorkUnitRanges"))
    GetWorkUnitsResponse.struct_class = Types::GetWorkUnitsResponse

    GlueEncryptionException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    GlueEncryptionException.struct_class = Types::GlueEncryptionException

    GrantPermissionsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    GrantPermissionsRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, required: true, location_name: "Principal"))
    GrantPermissionsRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    GrantPermissionsRequest.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionList, required: true, location_name: "Permissions"))
    GrantPermissionsRequest.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    GrantPermissionsRequest.add_member(:permissions_with_grant_option, Shapes::ShapeRef.new(shape: PermissionList, location_name: "PermissionsWithGrantOption"))
    GrantPermissionsRequest.struct_class = Types::GrantPermissionsRequest

    GrantPermissionsResponse.struct_class = Types::GrantPermissionsResponse

    IdpScopeList.member = Shapes::ShapeRef.new(shape: DataLakePrincipal)

    IdpSettings.add_member(:scope, Shapes::ShapeRef.new(shape: IdpScopeList, location_name: "Scope"))
    IdpSettings.add_member(:use_iam_role_grants, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "UseIAMRoleGrants"))
    IdpSettings.struct_class = Types::IdpSettings

    InternalServiceException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    InternalServiceException.struct_class = Types::InternalServiceException

    InvalidInputException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    InvalidInputException.struct_class = Types::InvalidInputException

    LFTag.add_member(:tag_key, Shapes::ShapeRef.new(shape: LFTagKey, required: true, location_name: "TagKey"))
    LFTag.add_member(:tag_values, Shapes::ShapeRef.new(shape: TagValueList, required: true, location_name: "TagValues"))
    LFTag.struct_class = Types::LFTag

    LFTagError.add_member(:lf_tag, Shapes::ShapeRef.new(shape: LFTagPair, location_name: "LFTag"))
    LFTagError.add_member(:error, Shapes::ShapeRef.new(shape: ErrorDetail, location_name: "Error"))
    LFTagError.struct_class = Types::LFTagError

    LFTagErrors.member = Shapes::ShapeRef.new(shape: LFTagError)

    LFTagExpression.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    LFTagExpression.add_member(:description, Shapes::ShapeRef.new(shape: DescriptionString, location_name: "Description"))
    LFTagExpression.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    LFTagExpression.add_member(:expression, Shapes::ShapeRef.new(shape: Expression, location_name: "Expression"))
    LFTagExpression.struct_class = Types::LFTagExpression

    LFTagExpressionResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    LFTagExpressionResource.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    LFTagExpressionResource.struct_class = Types::LFTagExpressionResource

    LFTagExpressionsList.member = Shapes::ShapeRef.new(shape: LFTagExpression)

    LFTagKeyResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    LFTagKeyResource.add_member(:tag_key, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TagKey"))
    LFTagKeyResource.add_member(:tag_values, Shapes::ShapeRef.new(shape: TagValueList, required: true, location_name: "TagValues"))
    LFTagKeyResource.struct_class = Types::LFTagKeyResource

    LFTagPair.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    LFTagPair.add_member(:tag_key, Shapes::ShapeRef.new(shape: LFTagKey, required: true, location_name: "TagKey"))
    LFTagPair.add_member(:tag_values, Shapes::ShapeRef.new(shape: TagValueList, required: true, location_name: "TagValues"))
    LFTagPair.struct_class = Types::LFTagPair

    LFTagPolicyResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    LFTagPolicyResource.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "ResourceType"))
    LFTagPolicyResource.add_member(:expression, Shapes::ShapeRef.new(shape: Expression, location_name: "Expression"))
    LFTagPolicyResource.add_member(:expression_name, Shapes::ShapeRef.new(shape: NameString, location_name: "ExpressionName"))
    LFTagPolicyResource.struct_class = Types::LFTagPolicyResource

    LFTagsList.member = Shapes::ShapeRef.new(shape: LFTagPair)

    LakeFormationOptInsInfo.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    LakeFormationOptInsInfo.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    LakeFormationOptInsInfo.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    LakeFormationOptInsInfo.add_member(:last_modified, Shapes::ShapeRef.new(shape: LastModifiedTimestamp, location_name: "LastModified"))
    LakeFormationOptInsInfo.add_member(:last_updated_by, Shapes::ShapeRef.new(shape: NameString, location_name: "LastUpdatedBy"))
    LakeFormationOptInsInfo.struct_class = Types::LakeFormationOptInsInfo

    LakeFormationOptInsInfoList.member = Shapes::ShapeRef.new(shape: LakeFormationOptInsInfo)

    ListDataCellsFilterRequest.add_member(:table, Shapes::ShapeRef.new(shape: TableResource, location_name: "Table"))
    ListDataCellsFilterRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListDataCellsFilterRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListDataCellsFilterRequest.struct_class = Types::ListDataCellsFilterRequest

    ListDataCellsFilterResponse.add_member(:data_cells_filters, Shapes::ShapeRef.new(shape: DataCellsFilterList, location_name: "DataCellsFilters"))
    ListDataCellsFilterResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListDataCellsFilterResponse.struct_class = Types::ListDataCellsFilterResponse

    ListLFTagExpressionsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    ListLFTagExpressionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListLFTagExpressionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListLFTagExpressionsRequest.struct_class = Types::ListLFTagExpressionsRequest

    ListLFTagExpressionsResponse.add_member(:lf_tag_expressions, Shapes::ShapeRef.new(shape: LFTagExpressionsList, location_name: "LFTagExpressions"))
    ListLFTagExpressionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListLFTagExpressionsResponse.struct_class = Types::ListLFTagExpressionsResponse

    ListLFTagsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    ListLFTagsRequest.add_member(:resource_share_type, Shapes::ShapeRef.new(shape: ResourceShareType, location_name: "ResourceShareType"))
    ListLFTagsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListLFTagsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListLFTagsRequest.struct_class = Types::ListLFTagsRequest

    ListLFTagsResponse.add_member(:lf_tags, Shapes::ShapeRef.new(shape: LFTagsList, location_name: "LFTags"))
    ListLFTagsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListLFTagsResponse.struct_class = Types::ListLFTagsResponse

    ListLakeFormationOptInsRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    ListLakeFormationOptInsRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    ListLakeFormationOptInsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListLakeFormationOptInsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListLakeFormationOptInsRequest.struct_class = Types::ListLakeFormationOptInsRequest

    ListLakeFormationOptInsResponse.add_member(:lake_formation_opt_ins_info_list, Shapes::ShapeRef.new(shape: LakeFormationOptInsInfoList, location_name: "LakeFormationOptInsInfoList"))
    ListLakeFormationOptInsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListLakeFormationOptInsResponse.struct_class = Types::ListLakeFormationOptInsResponse

    ListPermissionsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    ListPermissionsRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    ListPermissionsRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: DataLakeResourceType, location_name: "ResourceType"))
    ListPermissionsRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    ListPermissionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListPermissionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListPermissionsRequest.add_member(:include_related, Shapes::ShapeRef.new(shape: TrueFalseString, location_name: "IncludeRelated"))
    ListPermissionsRequest.struct_class = Types::ListPermissionsRequest

    ListPermissionsResponse.add_member(:principal_resource_permissions, Shapes::ShapeRef.new(shape: PrincipalResourcePermissionsList, location_name: "PrincipalResourcePermissions"))
    ListPermissionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListPermissionsResponse.struct_class = Types::ListPermissionsResponse

    ListRLSPoliciesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListRLSPoliciesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListRLSPoliciesRequest.struct_class = Types::ListRLSPoliciesRequest

    ListRLSPoliciesResponse.add_member(:rls_policies, Shapes::ShapeRef.new(shape: RLSPolicyList, location_name: "RLSPolicies"))
    ListRLSPoliciesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListRLSPoliciesResponse.struct_class = Types::ListRLSPoliciesResponse

    ListRLSPolicyAttachmentsRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    ListRLSPolicyAttachmentsRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    ListRLSPolicyAttachmentsRequest.add_member(:policy_name, Shapes::ShapeRef.new(shape: NameString, location_name: "PolicyName"))
    ListRLSPolicyAttachmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListRLSPolicyAttachmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListRLSPolicyAttachmentsRequest.struct_class = Types::ListRLSPolicyAttachmentsRequest

    ListRLSPolicyAttachmentsResponse.add_member(:rls_policy_attachments, Shapes::ShapeRef.new(shape: RLSPolicyAttachmentList, location_name: "RLSPolicyAttachments"))
    ListRLSPolicyAttachmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListRLSPolicyAttachmentsResponse.struct_class = Types::ListRLSPolicyAttachmentsResponse

    ListResourcesRequest.add_member(:filter_condition_list, Shapes::ShapeRef.new(shape: FilterConditionList, location_name: "FilterConditionList"))
    ListResourcesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListResourcesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListResourcesRequest.struct_class = Types::ListResourcesRequest

    ListResourcesResponse.add_member(:resource_info_list, Shapes::ShapeRef.new(shape: ResourceInfoList, location_name: "ResourceInfoList"))
    ListResourcesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListResourcesResponse.struct_class = Types::ListResourcesResponse

    ListTableStorageOptimizersRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    ListTableStorageOptimizersRequest.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    ListTableStorageOptimizersRequest.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TableName"))
    ListTableStorageOptimizersRequest.add_member(:storage_optimizer_type, Shapes::ShapeRef.new(shape: OptimizerType, location_name: "StorageOptimizerType"))
    ListTableStorageOptimizersRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListTableStorageOptimizersRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListTableStorageOptimizersRequest.struct_class = Types::ListTableStorageOptimizersRequest

    ListTableStorageOptimizersResponse.add_member(:storage_optimizer_list, Shapes::ShapeRef.new(shape: StorageOptimizerList, location_name: "StorageOptimizerList"))
    ListTableStorageOptimizersResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    ListTableStorageOptimizersResponse.struct_class = Types::ListTableStorageOptimizersResponse

    ListTransactionsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    ListTransactionsRequest.add_member(:status_filter, Shapes::ShapeRef.new(shape: TransactionStatusFilter, location_name: "StatusFilter"))
    ListTransactionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: PageSize, location_name: "MaxResults"))
    ListTransactionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: TokenString, location_name: "NextToken"))
    ListTransactionsRequest.struct_class = Types::ListTransactionsRequest

    ListTransactionsResponse.add_member(:transactions, Shapes::ShapeRef.new(shape: TransactionDescriptionList, location_name: "Transactions"))
    ListTransactionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: TokenString, location_name: "NextToken"))
    ListTransactionsResponse.struct_class = Types::ListTransactionsResponse

    OperationTimeoutException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    OperationTimeoutException.struct_class = Types::OperationTimeoutException

    ParametersMap.key = Shapes::ShapeRef.new(shape: KeyString)
    ParametersMap.value = Shapes::ShapeRef.new(shape: ParametersMapValue)

    PartitionObjects.add_member(:partition_values, Shapes::ShapeRef.new(shape: PartitionValuesList, location_name: "PartitionValues"))
    PartitionObjects.add_member(:objects, Shapes::ShapeRef.new(shape: TableObjectList, location_name: "Objects"))
    PartitionObjects.struct_class = Types::PartitionObjects

    PartitionValueList.add_member(:values, Shapes::ShapeRef.new(shape: ValueStringList, required: true, location_name: "Values"))
    PartitionValueList.struct_class = Types::PartitionValueList

    PartitionValuesList.member = Shapes::ShapeRef.new(shape: PartitionValueString)

    PartitionedTableObjectsList.member = Shapes::ShapeRef.new(shape: PartitionObjects)

    PathStringList.member = Shapes::ShapeRef.new(shape: PathString)

    PermissionList.member = Shapes::ShapeRef.new(shape: Permission)

    PermissionTypeList.member = Shapes::ShapeRef.new(shape: PermissionType)

    PermissionTypeMismatchException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    PermissionTypeMismatchException.struct_class = Types::PermissionTypeMismatchException

    PlanningStatistics.add_member(:estimated_data_to_scan_bytes, Shapes::ShapeRef.new(shape: NumberOfBytes, location_name: "EstimatedDataToScanBytes"))
    PlanningStatistics.add_member(:planning_time_millis, Shapes::ShapeRef.new(shape: NumberOfMilliseconds, location_name: "PlanningTimeMillis"))
    PlanningStatistics.add_member(:queue_time_millis, Shapes::ShapeRef.new(shape: NumberOfMilliseconds, location_name: "QueueTimeMillis"))
    PlanningStatistics.add_member(:work_units_generated_count, Shapes::ShapeRef.new(shape: NumberOfItems, location_name: "WorkUnitsGeneratedCount"))
    PlanningStatistics.struct_class = Types::PlanningStatistics

    PrincipalPermissions.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    PrincipalPermissions.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionList, location_name: "Permissions"))
    PrincipalPermissions.struct_class = Types::PrincipalPermissions

    PrincipalPermissionsList.member = Shapes::ShapeRef.new(shape: PrincipalPermissions)

    PrincipalResourcePermissions.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    PrincipalResourcePermissions.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    PrincipalResourcePermissions.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    PrincipalResourcePermissions.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionList, location_name: "Permissions"))
    PrincipalResourcePermissions.add_member(:permissions_with_grant_option, Shapes::ShapeRef.new(shape: PermissionList, location_name: "PermissionsWithGrantOption"))
    PrincipalResourcePermissions.add_member(:additional_details, Shapes::ShapeRef.new(shape: DetailsMap, location_name: "AdditionalDetails"))
    PrincipalResourcePermissions.add_member(:last_updated, Shapes::ShapeRef.new(shape: LastModifiedTimestamp, location_name: "LastUpdated"))
    PrincipalResourcePermissions.add_member(:last_updated_by, Shapes::ShapeRef.new(shape: NameString, location_name: "LastUpdatedBy"))
    PrincipalResourcePermissions.struct_class = Types::PrincipalResourcePermissions

    PrincipalResourcePermissionsList.member = Shapes::ShapeRef.new(shape: PrincipalResourcePermissions)

    PutDataLakeSettingsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    PutDataLakeSettingsRequest.add_member(:data_lake_settings, Shapes::ShapeRef.new(shape: DataLakeSettings, required: true, location_name: "DataLakeSettings"))
    PutDataLakeSettingsRequest.struct_class = Types::PutDataLakeSettingsRequest

    PutDataLakeSettingsResponse.struct_class = Types::PutDataLakeSettingsResponse

    QueryParameterMap.key = Shapes::ShapeRef.new(shape: String)
    QueryParameterMap.value = Shapes::ShapeRef.new(shape: String)

    QueryPlanningContext.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    QueryPlanningContext.add_member(:database_name, Shapes::ShapeRef.new(shape: QueryPlanningContextDatabaseNameString, required: true, location_name: "DatabaseName"))
    QueryPlanningContext.add_member(:query_as_of_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "QueryAsOfTime"))
    QueryPlanningContext.add_member(:query_parameters, Shapes::ShapeRef.new(shape: QueryParameterMap, location_name: "QueryParameters"))
    QueryPlanningContext.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, location_name: "TransactionId"))
    QueryPlanningContext.struct_class = Types::QueryPlanningContext

    QuerySessionContext.add_member(:query_id, Shapes::ShapeRef.new(shape: HashString, location_name: "QueryId"))
    QuerySessionContext.add_member(:query_start_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "QueryStartTime"))
    QuerySessionContext.add_member(:cluster_id, Shapes::ShapeRef.new(shape: NullableString, location_name: "ClusterId"))
    QuerySessionContext.add_member(:query_authorization_id, Shapes::ShapeRef.new(shape: HashString, location_name: "QueryAuthorizationId"))
    QuerySessionContext.add_member(:additional_context, Shapes::ShapeRef.new(shape: AdditionalContextMap, location_name: "AdditionalContext"))
    QuerySessionContext.struct_class = Types::QuerySessionContext

    RLSContribution.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    RLSContribution.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    RLSContribution.add_member(:policy_name, Shapes::ShapeRef.new(shape: ValueString, location_name: "PolicyName"))
    RLSContribution.add_member(:issuing_source, Shapes::ShapeRef.new(shape: ValueString, location_name: "IssuingSource"))
    RLSContribution.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    RLSContribution.struct_class = Types::RLSContribution

    RLSContributionList.member = Shapes::ShapeRef.new(shape: RLSContribution)

    RLSPolicy.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    RLSPolicy.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    RLSPolicy.add_member(:attachment_columns, Shapes::ShapeRef.new(shape: ColumnList, location_name: "AttachmentColumns"))
    RLSPolicy.add_member(:filter_expression, Shapes::ShapeRef.new(shape: PredicateString, location_name: "FilterExpression"))
    RLSPolicy.add_member(:status, Shapes::ShapeRef.new(shape: RLSPolicyStatus, location_name: "Status"))
    RLSPolicy.add_member(:status_reason, Shapes::ShapeRef.new(shape: RLSPolicyStatusReason, location_name: "StatusReason"))
    RLSPolicy.struct_class = Types::RLSPolicy

    RLSPolicyAttachment.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    RLSPolicyAttachment.add_member(:policy_name, Shapes::ShapeRef.new(shape: NameString, location_name: "PolicyName"))
    RLSPolicyAttachment.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, location_name: "Principal"))
    RLSPolicyAttachment.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, location_name: "Resource"))
    RLSPolicyAttachment.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    RLSPolicyAttachment.add_member(:default_rls_policy, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "DefaultRLSPolicy"))
    RLSPolicyAttachment.struct_class = Types::RLSPolicyAttachment

    RLSPolicyAttachmentList.member = Shapes::ShapeRef.new(shape: RLSPolicyAttachment)

    RLSPolicyList.member = Shapes::ShapeRef.new(shape: RLSPolicy)

    RLSPolicyResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    RLSPolicyResource.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    RLSPolicyResource.struct_class = Types::RLSPolicyResource

    RedshiftConnect.add_member(:authorization, Shapes::ShapeRef.new(shape: ServiceAuthorization, required: true, location_name: "Authorization"))
    RedshiftConnect.struct_class = Types::RedshiftConnect

    RedshiftScopeUnion.add_member(:redshift_connect, Shapes::ShapeRef.new(shape: RedshiftConnect, location_name: "RedshiftConnect"))
    RedshiftScopeUnion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    RedshiftScopeUnion.add_member_subclass(:redshift_connect, Types::RedshiftScopeUnion::RedshiftConnect)
    RedshiftScopeUnion.add_member_subclass(:unknown, Types::RedshiftScopeUnion::Unknown)
    RedshiftScopeUnion.struct_class = Types::RedshiftScopeUnion

    RedshiftServiceIntegrations.member = Shapes::ShapeRef.new(shape: RedshiftScopeUnion)

    RegisterResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "ResourceArn"))
    RegisterResourceRequest.add_member(:use_service_linked_role, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "UseServiceLinkedRole"))
    RegisterResourceRequest.add_member(:role_arn, Shapes::ShapeRef.new(shape: IAMRoleArn, location_name: "RoleArn"))
    RegisterResourceRequest.add_member(:with_federation, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "WithFederation"))
    RegisterResourceRequest.add_member(:hybrid_access_enabled, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "HybridAccessEnabled"))
    RegisterResourceRequest.add_member(:with_privileged_access, Shapes::ShapeRef.new(shape: Boolean, location_name: "WithPrivilegedAccess"))
    RegisterResourceRequest.add_member(:expected_resource_owner_account, Shapes::ShapeRef.new(shape: AccountIdString, location_name: "ExpectedResourceOwnerAccount"))
    RegisterResourceRequest.struct_class = Types::RegisterResourceRequest

    RegisterResourceResponse.struct_class = Types::RegisterResourceResponse

    RemoveLFTagsFromResourceRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    RemoveLFTagsFromResourceRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    RemoveLFTagsFromResourceRequest.add_member(:lf_tags, Shapes::ShapeRef.new(shape: LFTagsList, required: true, location_name: "LFTags"))
    RemoveLFTagsFromResourceRequest.struct_class = Types::RemoveLFTagsFromResourceRequest

    RemoveLFTagsFromResourceResponse.add_member(:failures, Shapes::ShapeRef.new(shape: LFTagErrors, location_name: "Failures"))
    RemoveLFTagsFromResourceResponse.struct_class = Types::RemoveLFTagsFromResourceResponse

    Resource.add_member(:any_resource, Shapes::ShapeRef.new(shape: AnyResource, location_name: "AnyResource"))
    Resource.add_member(:catalog, Shapes::ShapeRef.new(shape: CatalogResource, location_name: "Catalog"))
    Resource.add_member(:database, Shapes::ShapeRef.new(shape: DatabaseResource, location_name: "Database"))
    Resource.add_member(:table, Shapes::ShapeRef.new(shape: TableResource, location_name: "Table"))
    Resource.add_member(:table_with_columns, Shapes::ShapeRef.new(shape: TableWithColumnsResource, location_name: "TableWithColumns"))
    Resource.add_member(:data_location, Shapes::ShapeRef.new(shape: DataLocationResource, location_name: "DataLocation"))
    Resource.add_member(:data_cells_filter, Shapes::ShapeRef.new(shape: DataCellsFilterResource, location_name: "DataCellsFilter"))
    Resource.add_member(:lf_tag, Shapes::ShapeRef.new(shape: LFTagKeyResource, location_name: "LFTag"))
    Resource.add_member(:lf_tag_policy, Shapes::ShapeRef.new(shape: LFTagPolicyResource, location_name: "LFTagPolicy"))
    Resource.add_member(:lf_tag_expression, Shapes::ShapeRef.new(shape: LFTagExpressionResource, location_name: "LFTagExpression"))
    Resource.add_member(:rls_policy, Shapes::ShapeRef.new(shape: RLSPolicyResource, location_name: "RLSPolicy"))
    Resource.add_member(:user_defined_function, Shapes::ShapeRef.new(shape: UserDefinedFunctionResource, location_name: "UserDefinedFunction"))
    Resource.struct_class = Types::Resource

    ResourceArnList.member = Shapes::ShapeRef.new(shape: ResourceArnString)

    ResourceInfo.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArnString, location_name: "ResourceArn"))
    ResourceInfo.add_member(:role_arn, Shapes::ShapeRef.new(shape: IAMRoleArn, location_name: "RoleArn"))
    ResourceInfo.add_member(:last_modified, Shapes::ShapeRef.new(shape: LastModifiedTimestamp, location_name: "LastModified"))
    ResourceInfo.add_member(:with_federation, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "WithFederation"))
    ResourceInfo.add_member(:hybrid_access_enabled, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "HybridAccessEnabled"))
    ResourceInfo.add_member(:with_privileged_access, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "WithPrivilegedAccess"))
    ResourceInfo.add_member(:verification_status, Shapes::ShapeRef.new(shape: VerificationStatus, location_name: "VerificationStatus"))
    ResourceInfo.add_member(:expected_resource_owner_account, Shapes::ShapeRef.new(shape: AccountIdString, location_name: "ExpectedResourceOwnerAccount"))
    ResourceInfo.struct_class = Types::ResourceInfo

    ResourceInfoList.member = Shapes::ShapeRef.new(shape: ResourceInfo)

    ResourceNotReadyException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    ResourceNotReadyException.struct_class = Types::ResourceNotReadyException

    ResourceNumberLimitExceededException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    ResourceNumberLimitExceededException.struct_class = Types::ResourceNumberLimitExceededException

    ResourceShareList.member = Shapes::ShapeRef.new(shape: RAMResourceShareArn)

    RevokePermissionsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    RevokePermissionsRequest.add_member(:principal, Shapes::ShapeRef.new(shape: DataLakePrincipal, required: true, location_name: "Principal"))
    RevokePermissionsRequest.add_member(:resource, Shapes::ShapeRef.new(shape: Resource, required: true, location_name: "Resource"))
    RevokePermissionsRequest.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionList, required: true, location_name: "Permissions"))
    RevokePermissionsRequest.add_member(:condition, Shapes::ShapeRef.new(shape: Condition, location_name: "Condition"))
    RevokePermissionsRequest.add_member(:permissions_with_grant_option, Shapes::ShapeRef.new(shape: PermissionList, location_name: "PermissionsWithGrantOption"))
    RevokePermissionsRequest.struct_class = Types::RevokePermissionsRequest

    RevokePermissionsResponse.struct_class = Types::RevokePermissionsResponse

    RowFilter.add_member(:filter_expression, Shapes::ShapeRef.new(shape: PredicateString, location_name: "FilterExpression"))
    RowFilter.add_member(:all_rows_wildcard, Shapes::ShapeRef.new(shape: AllRowsWildcard, location_name: "AllRowsWildcard"))
    RowFilter.struct_class = Types::RowFilter

    ScopeTargets.member = Shapes::ShapeRef.new(shape: ScopeTarget)

    SearchDatabasesByLFTagsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    SearchDatabasesByLFTagsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: SearchPageSize, location_name: "MaxResults"))
    SearchDatabasesByLFTagsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    SearchDatabasesByLFTagsRequest.add_member(:expression, Shapes::ShapeRef.new(shape: Expression, required: true, location_name: "Expression"))
    SearchDatabasesByLFTagsRequest.struct_class = Types::SearchDatabasesByLFTagsRequest

    SearchDatabasesByLFTagsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    SearchDatabasesByLFTagsResponse.add_member(:database_list, Shapes::ShapeRef.new(shape: DatabaseLFTagsList, location_name: "DatabaseList"))
    SearchDatabasesByLFTagsResponse.struct_class = Types::SearchDatabasesByLFTagsResponse

    SearchTablesByLFTagsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    SearchTablesByLFTagsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: SearchPageSize, location_name: "MaxResults"))
    SearchTablesByLFTagsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    SearchTablesByLFTagsRequest.add_member(:expression, Shapes::ShapeRef.new(shape: Expression, required: true, location_name: "Expression"))
    SearchTablesByLFTagsRequest.struct_class = Types::SearchTablesByLFTagsRequest

    SearchTablesByLFTagsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Token, location_name: "NextToken"))
    SearchTablesByLFTagsResponse.add_member(:table_list, Shapes::ShapeRef.new(shape: TableLFTagsList, location_name: "TableList"))
    SearchTablesByLFTagsResponse.struct_class = Types::SearchTablesByLFTagsResponse

    SelectActionDetails.add_member(:authorized_columns, Shapes::ShapeRef.new(shape: ColumnNames, location_name: "AuthorizedColumns"))
    SelectActionDetails.add_member(:row_filter, Shapes::ShapeRef.new(shape: RowFilter, location_name: "RowFilter"))
    SelectActionDetails.add_member(:cell_filters, Shapes::ShapeRef.new(shape: CellFilters, location_name: "CellFilters"))
    SelectActionDetails.struct_class = Types::SelectActionDetails

    ServiceIntegrationList.member = Shapes::ShapeRef.new(shape: ServiceIntegrationUnion)

    ServiceIntegrationUnion.add_member(:redshift, Shapes::ShapeRef.new(shape: RedshiftServiceIntegrations, location_name: "Redshift"))
    ServiceIntegrationUnion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ServiceIntegrationUnion.add_member_subclass(:redshift, Types::ServiceIntegrationUnion::Redshift)
    ServiceIntegrationUnion.add_member_subclass(:unknown, Types::ServiceIntegrationUnion::Unknown)
    ServiceIntegrationUnion.struct_class = Types::ServiceIntegrationUnion

    StartQueryPlanningRequest.add_member(:query_planning_context, Shapes::ShapeRef.new(shape: QueryPlanningContext, required: true, location_name: "QueryPlanningContext"))
    StartQueryPlanningRequest.add_member(:query_string, Shapes::ShapeRef.new(shape: SyntheticStartQueryPlanningRequestQueryString, required: true, location_name: "QueryString"))
    StartQueryPlanningRequest.struct_class = Types::StartQueryPlanningRequest

    StartQueryPlanningResponse.add_member(:query_id, Shapes::ShapeRef.new(shape: QueryIdString, required: true, location_name: "QueryId"))
    StartQueryPlanningResponse.struct_class = Types::StartQueryPlanningResponse

    StartTransactionRequest.add_member(:transaction_type, Shapes::ShapeRef.new(shape: TransactionType, location_name: "TransactionType"))
    StartTransactionRequest.struct_class = Types::StartTransactionRequest

    StartTransactionResponse.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, location_name: "TransactionId"))
    StartTransactionResponse.struct_class = Types::StartTransactionResponse

    StatisticsNotReadyYetException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    StatisticsNotReadyYetException.struct_class = Types::StatisticsNotReadyYetException

    StorageOptimizer.add_member(:storage_optimizer_type, Shapes::ShapeRef.new(shape: OptimizerType, location_name: "StorageOptimizerType"))
    StorageOptimizer.add_member(:config, Shapes::ShapeRef.new(shape: StorageOptimizerConfig, location_name: "Config"))
    StorageOptimizer.add_member(:error_message, Shapes::ShapeRef.new(shape: MessageString, location_name: "ErrorMessage"))
    StorageOptimizer.add_member(:warnings, Shapes::ShapeRef.new(shape: MessageString, location_name: "Warnings"))
    StorageOptimizer.add_member(:last_run_details, Shapes::ShapeRef.new(shape: MessageString, location_name: "LastRunDetails"))
    StorageOptimizer.struct_class = Types::StorageOptimizer

    StorageOptimizerConfig.key = Shapes::ShapeRef.new(shape: StorageOptimizerConfigKey)
    StorageOptimizerConfig.value = Shapes::ShapeRef.new(shape: StorageOptimizerConfigValue)

    StorageOptimizerConfigMap.key = Shapes::ShapeRef.new(shape: OptimizerType)
    StorageOptimizerConfigMap.value = Shapes::ShapeRef.new(shape: StorageOptimizerConfig)

    StorageOptimizerList.member = Shapes::ShapeRef.new(shape: StorageOptimizer)

    StringValueList.member = Shapes::ShapeRef.new(shape: StringValue)

    TableLFTagsList.member = Shapes::ShapeRef.new(shape: TaggedTable)

    TableObject.add_member(:uri, Shapes::ShapeRef.new(shape: URI, location_name: "Uri"))
    TableObject.add_member(:etag, Shapes::ShapeRef.new(shape: ETagString, location_name: "ETag"))
    TableObject.add_member(:size, Shapes::ShapeRef.new(shape: ObjectSize, location_name: "Size"))
    TableObject.struct_class = Types::TableObject

    TableObjectList.member = Shapes::ShapeRef.new(shape: TableObject)

    TableResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    TableResource.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    TableResource.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    TableResource.add_member(:table_wildcard, Shapes::ShapeRef.new(shape: TableWildcard, location_name: "TableWildcard"))
    TableResource.struct_class = Types::TableResource

    TableWildcard.struct_class = Types::TableWildcard

    TableWithColumnsResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    TableWithColumnsResource.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    TableWithColumnsResource.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    TableWithColumnsResource.add_member(:column_names, Shapes::ShapeRef.new(shape: ColumnNames, location_name: "ColumnNames"))
    TableWithColumnsResource.add_member(:column_wildcard, Shapes::ShapeRef.new(shape: ColumnWildcard, location_name: "ColumnWildcard"))
    TableWithColumnsResource.struct_class = Types::TableWithColumnsResource

    TagValueList.member = Shapes::ShapeRef.new(shape: LFTagValue)

    TaggedDatabase.add_member(:database, Shapes::ShapeRef.new(shape: DatabaseResource, location_name: "Database"))
    TaggedDatabase.add_member(:lf_tags, Shapes::ShapeRef.new(shape: LFTagsList, location_name: "LFTags"))
    TaggedDatabase.struct_class = Types::TaggedDatabase

    TaggedTable.add_member(:table, Shapes::ShapeRef.new(shape: TableResource, location_name: "Table"))
    TaggedTable.add_member(:lf_tag_on_database, Shapes::ShapeRef.new(shape: LFTagsList, location_name: "LFTagOnDatabase"))
    TaggedTable.add_member(:lf_tags_on_table, Shapes::ShapeRef.new(shape: LFTagsList, location_name: "LFTagsOnTable"))
    TaggedTable.add_member(:lf_tags_on_columns, Shapes::ShapeRef.new(shape: ColumnLFTagsList, location_name: "LFTagsOnColumns"))
    TaggedTable.struct_class = Types::TaggedTable

    TemporaryCredentials.add_member(:access_key_id, Shapes::ShapeRef.new(shape: AccessKeyIdString, location_name: "AccessKeyId"))
    TemporaryCredentials.add_member(:secret_access_key, Shapes::ShapeRef.new(shape: SecretAccessKeyString, location_name: "SecretAccessKey"))
    TemporaryCredentials.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionTokenString, location_name: "SessionToken"))
    TemporaryCredentials.add_member(:expiration, Shapes::ShapeRef.new(shape: ExpirationTimestamp, location_name: "Expiration"))
    TemporaryCredentials.struct_class = Types::TemporaryCredentials

    ThrottledException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    ThrottledException.struct_class = Types::ThrottledException

    TransactionCanceledException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    TransactionCanceledException.struct_class = Types::TransactionCanceledException

    TransactionCommitInProgressException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    TransactionCommitInProgressException.struct_class = Types::TransactionCommitInProgressException

    TransactionCommittedException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    TransactionCommittedException.struct_class = Types::TransactionCommittedException

    TransactionDescription.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, location_name: "TransactionId"))
    TransactionDescription.add_member(:transaction_status, Shapes::ShapeRef.new(shape: TransactionStatus, location_name: "TransactionStatus"))
    TransactionDescription.add_member(:transaction_start_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "TransactionStartTime"))
    TransactionDescription.add_member(:transaction_end_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "TransactionEndTime"))
    TransactionDescription.struct_class = Types::TransactionDescription

    TransactionDescriptionList.member = Shapes::ShapeRef.new(shape: TransactionDescription)

    TrustedResourceOwners.member = Shapes::ShapeRef.new(shape: CatalogIdString)

    UpdateDataCellsFilterRequest.add_member(:table_data, Shapes::ShapeRef.new(shape: DataCellsFilter, required: true, location_name: "TableData"))
    UpdateDataCellsFilterRequest.struct_class = Types::UpdateDataCellsFilterRequest

    UpdateDataCellsFilterResponse.struct_class = Types::UpdateDataCellsFilterResponse

    UpdateLFTagExpressionRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    UpdateLFTagExpressionRequest.add_member(:description, Shapes::ShapeRef.new(shape: DescriptionString, location_name: "Description"))
    UpdateLFTagExpressionRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    UpdateLFTagExpressionRequest.add_member(:expression, Shapes::ShapeRef.new(shape: Expression, required: true, location_name: "Expression"))
    UpdateLFTagExpressionRequest.struct_class = Types::UpdateLFTagExpressionRequest

    UpdateLFTagExpressionResponse.struct_class = Types::UpdateLFTagExpressionResponse

    UpdateLFTagRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    UpdateLFTagRequest.add_member(:tag_key, Shapes::ShapeRef.new(shape: LFTagKey, required: true, location_name: "TagKey"))
    UpdateLFTagRequest.add_member(:tag_values_to_delete, Shapes::ShapeRef.new(shape: TagValueList, location_name: "TagValuesToDelete"))
    UpdateLFTagRequest.add_member(:tag_values_to_add, Shapes::ShapeRef.new(shape: TagValueList, location_name: "TagValuesToAdd"))
    UpdateLFTagRequest.struct_class = Types::UpdateLFTagRequest

    UpdateLFTagResponse.struct_class = Types::UpdateLFTagResponse

    UpdateLakeFormationIdentityCenterConfigurationRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    UpdateLakeFormationIdentityCenterConfigurationRequest.add_member(:share_recipients, Shapes::ShapeRef.new(shape: DataLakePrincipalList, location_name: "ShareRecipients"))
    UpdateLakeFormationIdentityCenterConfigurationRequest.add_member(:service_integrations, Shapes::ShapeRef.new(shape: ServiceIntegrationList, location_name: "ServiceIntegrations"))
    UpdateLakeFormationIdentityCenterConfigurationRequest.add_member(:application_status, Shapes::ShapeRef.new(shape: ApplicationStatus, location_name: "ApplicationStatus"))
    UpdateLakeFormationIdentityCenterConfigurationRequest.add_member(:external_filtering, Shapes::ShapeRef.new(shape: ExternalFilteringConfiguration, location_name: "ExternalFiltering"))
    UpdateLakeFormationIdentityCenterConfigurationRequest.struct_class = Types::UpdateLakeFormationIdentityCenterConfigurationRequest

    UpdateLakeFormationIdentityCenterConfigurationResponse.struct_class = Types::UpdateLakeFormationIdentityCenterConfigurationResponse

    UpdateRLSPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "Name"))
    UpdateRLSPolicyRequest.add_member(:filter_expression, Shapes::ShapeRef.new(shape: PredicateString, location_name: "FilterExpression"))
    UpdateRLSPolicyRequest.struct_class = Types::UpdateRLSPolicyRequest

    UpdateRLSPolicyResponse.struct_class = Types::UpdateRLSPolicyResponse

    UpdateResourceRequest.add_member(:role_arn, Shapes::ShapeRef.new(shape: IAMRoleArn, required: true, location_name: "RoleArn"))
    UpdateResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArnString, required: true, location_name: "ResourceArn"))
    UpdateResourceRequest.add_member(:with_federation, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "WithFederation"))
    UpdateResourceRequest.add_member(:hybrid_access_enabled, Shapes::ShapeRef.new(shape: NullableBoolean, location_name: "HybridAccessEnabled"))
    UpdateResourceRequest.add_member(:expected_resource_owner_account, Shapes::ShapeRef.new(shape: AccountIdString, location_name: "ExpectedResourceOwnerAccount"))
    UpdateResourceRequest.struct_class = Types::UpdateResourceRequest

    UpdateResourceResponse.struct_class = Types::UpdateResourceResponse

    UpdateTableObjectsRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    UpdateTableObjectsRequest.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    UpdateTableObjectsRequest.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TableName"))
    UpdateTableObjectsRequest.add_member(:transaction_id, Shapes::ShapeRef.new(shape: TransactionIdString, location_name: "TransactionId"))
    UpdateTableObjectsRequest.add_member(:write_operations, Shapes::ShapeRef.new(shape: WriteOperationList, required: true, location_name: "WriteOperations"))
    UpdateTableObjectsRequest.struct_class = Types::UpdateTableObjectsRequest

    UpdateTableObjectsResponse.struct_class = Types::UpdateTableObjectsResponse

    UpdateTableStorageOptimizerRequest.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    UpdateTableStorageOptimizerRequest.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    UpdateTableStorageOptimizerRequest.add_member(:table_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "TableName"))
    UpdateTableStorageOptimizerRequest.add_member(:storage_optimizer_config, Shapes::ShapeRef.new(shape: StorageOptimizerConfigMap, required: true, location_name: "StorageOptimizerConfig"))
    UpdateTableStorageOptimizerRequest.struct_class = Types::UpdateTableStorageOptimizerRequest

    UpdateTableStorageOptimizerResponse.add_member(:result, Shapes::ShapeRef.new(shape: Result, location_name: "Result"))
    UpdateTableStorageOptimizerResponse.struct_class = Types::UpdateTableStorageOptimizerResponse

    UserDefinedFunctionResource.add_member(:catalog_id, Shapes::ShapeRef.new(shape: CatalogIdString, location_name: "CatalogId"))
    UserDefinedFunctionResource.add_member(:database_name, Shapes::ShapeRef.new(shape: NameString, required: true, location_name: "DatabaseName"))
    UserDefinedFunctionResource.add_member(:name, Shapes::ShapeRef.new(shape: NameString, location_name: "Name"))
    UserDefinedFunctionResource.add_member(:user_defined_function_wildcard, Shapes::ShapeRef.new(shape: UserDefinedFunctionWildcard, location_name: "UserDefinedFunctionWildcard"))
    UserDefinedFunctionResource.struct_class = Types::UserDefinedFunctionResource

    UserDefinedFunctionWildcard.struct_class = Types::UserDefinedFunctionWildcard

    ValueStringList.member = Shapes::ShapeRef.new(shape: ValueString)

    VirtualObject.add_member(:uri, Shapes::ShapeRef.new(shape: URI, required: true, location_name: "Uri"))
    VirtualObject.add_member(:etag, Shapes::ShapeRef.new(shape: ETagString, location_name: "ETag"))
    VirtualObject.struct_class = Types::VirtualObject

    VirtualObjectList.member = Shapes::ShapeRef.new(shape: VirtualObject)

    WorkUnitRange.add_member(:work_unit_id_max, Shapes::ShapeRef.new(shape: WorkUnitIdLong, required: true, location_name: "WorkUnitIdMax"))
    WorkUnitRange.add_member(:work_unit_id_min, Shapes::ShapeRef.new(shape: WorkUnitIdLong, required: true, location_name: "WorkUnitIdMin"))
    WorkUnitRange.add_member(:work_unit_token, Shapes::ShapeRef.new(shape: WorkUnitTokenString, required: true, location_name: "WorkUnitToken"))
    WorkUnitRange.struct_class = Types::WorkUnitRange

    WorkUnitRangeList.member = Shapes::ShapeRef.new(shape: WorkUnitRange)

    WorkUnitsNotReadyYetException.add_member(:message, Shapes::ShapeRef.new(shape: MessageString, location_name: "Message"))
    WorkUnitsNotReadyYetException.struct_class = Types::WorkUnitsNotReadyYetException

    WriteOperation.add_member(:add_object, Shapes::ShapeRef.new(shape: AddObjectInput, location_name: "AddObject"))
    WriteOperation.add_member(:delete_object, Shapes::ShapeRef.new(shape: DeleteObjectInput, location_name: "DeleteObject"))
    WriteOperation.struct_class = Types::WriteOperation

    WriteOperationList.member = Shapes::ShapeRef.new(shape: WriteOperation)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2017-03-31"

      api.metadata = {
        "apiVersion" => "2017-03-31",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "lakeformation",
        "jsonVersion" => "1.1",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS Lake Formation",
        "serviceId" => "LakeFormation",
        "signatureVersion" => "v4",
        "signingName" => "lakeformation",
        "uid" => "lakeformation-2017-03-31",
      }

      api.add_operation(:add_lf_tags_to_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AddLFTagsToResource"
        o.http_method = "POST"
        o.http_request_uri = "/AddLFTagsToResource"
        o.input = Shapes::ShapeRef.new(shape: AddLFTagsToResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: AddLFTagsToResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:analyze_access, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AnalyzeAccess"
        o.http_method = "POST"
        o.http_request_uri = "/AnalyzeAccess"
        o.input = Shapes::ShapeRef.new(shape: AnalyzeAccessRequest)
        o.output = Shapes::ShapeRef.new(shape: AnalyzeAccessResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: GlueEncryptionException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: FederationSourceException)
        o.errors << Shapes::ShapeRef.new(shape: FederationSourceRetryableException)
      end)

      api.add_operation(:assume_decorated_role_with_saml, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssumeDecoratedRoleWithSAML"
        o.http_method = "POST"
        o.http_request_uri = "/AssumeDecoratedRoleWithSAML"
        o.input = Shapes::ShapeRef.new(shape: AssumeDecoratedRoleWithSAMLRequest)
        o.output = Shapes::ShapeRef.new(shape: AssumeDecoratedRoleWithSAMLResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:attach_rls_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AttachRLSPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/AttachRLSPolicy"
        o.input = Shapes::ShapeRef.new(shape: AttachRLSPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: AttachRLSPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AlreadyExistsException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:batch_grant_permissions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGrantPermissions"
        o.http_method = "POST"
        o.http_request_uri = "/BatchGrantPermissions"
        o.input = Shapes::ShapeRef.new(shape: BatchGrantPermissionsRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchGrantPermissionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
      end)

      api.add_operation(:batch_revoke_permissions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchRevokePermissions"
        o.http_method = "POST"
        o.http_request_uri = "/BatchRevokePermissions"
        o.input = Shapes::ShapeRef.new(shape: BatchRevokePermissionsRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchRevokePermissionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
      end)

      api.add_operation(:cancel_transaction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelTransaction"
        o.http_method = "POST"
        o.http_request_uri = "/CancelTransaction"
        o.input = Shapes::ShapeRef.new(shape: CancelTransactionRequest)
        o.output = Shapes::ShapeRef.new(shape: CancelTransactionResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommittedException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommitInProgressException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:commit_transaction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CommitTransaction"
        o.http_method = "POST"
        o.http_request_uri = "/CommitTransaction"
        o.input = Shapes::ShapeRef.new(shape: CommitTransactionRequest)
        o.output = Shapes::ShapeRef.new(shape: CommitTransactionResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCanceledException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:create_data_cells_filter, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDataCellsFilter"
        o.http_method = "POST"
        o.http_request_uri = "/CreateDataCellsFilter"
        o.input = Shapes::ShapeRef.new(shape: CreateDataCellsFilterRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateDataCellsFilterResponse)
        o.errors << Shapes::ShapeRef.new(shape: AlreadyExistsException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_lf_tag, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateLFTag"
        o.http_method = "POST"
        o.http_request_uri = "/CreateLFTag"
        o.input = Shapes::ShapeRef.new(shape: CreateLFTagRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateLFTagResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_lf_tag_expression, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateLFTagExpression"
        o.http_method = "POST"
        o.http_request_uri = "/CreateLFTagExpression"
        o.input = Shapes::ShapeRef.new(shape: CreateLFTagExpressionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateLFTagExpressionResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
      end)

      api.add_operation(:create_lake_formation_identity_center_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateLakeFormationIdentityCenterConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/CreateLakeFormationIdentityCenterConfiguration"
        o.input = Shapes::ShapeRef.new(shape: CreateLakeFormationIdentityCenterConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateLakeFormationIdentityCenterConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AlreadyExistsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:create_lake_formation_opt_in, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateLakeFormationOptIn"
        o.http_method = "POST"
        o.http_request_uri = "/CreateLakeFormationOptIn"
        o.input = Shapes::ShapeRef.new(shape: CreateLakeFormationOptInRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateLakeFormationOptInResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
      end)

      api.add_operation(:create_rls_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateRLSPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/CreateRLSPolicy"
        o.input = Shapes::ShapeRef.new(shape: CreateRLSPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateRLSPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: AlreadyExistsException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:delete_data_cells_filter, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDataCellsFilter"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteDataCellsFilter"
        o.input = Shapes::ShapeRef.new(shape: DeleteDataCellsFilterRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteDataCellsFilterResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_lf_tag, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteLFTag"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteLFTag"
        o.input = Shapes::ShapeRef.new(shape: DeleteLFTagRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteLFTagResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_lf_tag_expression, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteLFTagExpression"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteLFTagExpression"
        o.input = Shapes::ShapeRef.new(shape: DeleteLFTagExpressionRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteLFTagExpressionResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_lake_formation_identity_center_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteLakeFormationIdentityCenterConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteLakeFormationIdentityCenterConfiguration"
        o.input = Shapes::ShapeRef.new(shape: DeleteLakeFormationIdentityCenterConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteLakeFormationIdentityCenterConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:delete_lake_formation_opt_in, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteLakeFormationOptIn"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteLakeFormationOptIn"
        o.input = Shapes::ShapeRef.new(shape: DeleteLakeFormationOptInRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteLakeFormationOptInResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:delete_objects_on_cancel, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteObjectsOnCancel"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteObjectsOnCancel"
        o.input = Shapes::ShapeRef.new(shape: DeleteObjectsOnCancelRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteObjectsOnCancelResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommittedException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCanceledException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotReadyException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:delete_rls_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteRLSPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteRLSPolicy"
        o.input = Shapes::ShapeRef.new(shape: DeleteRLSPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteRLSPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:deregister_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeregisterResource"
        o.http_method = "POST"
        o.http_request_uri = "/DeregisterResource"
        o.input = Shapes::ShapeRef.new(shape: DeregisterResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: DeregisterResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
      end)

      api.add_operation(:describe_lake_formation_identity_center_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DescribeLakeFormationIdentityCenterConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/DescribeLakeFormationIdentityCenterConfiguration"
        o.input = Shapes::ShapeRef.new(shape: DescribeLakeFormationIdentityCenterConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: DescribeLakeFormationIdentityCenterConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:describe_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DescribeResource"
        o.http_method = "POST"
        o.http_request_uri = "/DescribeResource"
        o.input = Shapes::ShapeRef.new(shape: DescribeResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: DescribeResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
      end)

      api.add_operation(:describe_transaction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DescribeTransaction"
        o.http_method = "POST"
        o.http_request_uri = "/DescribeTransaction"
        o.input = Shapes::ShapeRef.new(shape: DescribeTransactionRequest)
        o.output = Shapes::ShapeRef.new(shape: DescribeTransactionResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
      end)

      api.add_operation(:detach_rls_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DetachRLSPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/DetachRLSPolicy"
        o.input = Shapes::ShapeRef.new(shape: DetachRLSPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DetachRLSPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:extend_transaction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ExtendTransaction"
        o.http_method = "POST"
        o.http_request_uri = "/ExtendTransaction"
        o.input = Shapes::ShapeRef.new(shape: ExtendTransactionRequest)
        o.output = Shapes::ShapeRef.new(shape: ExtendTransactionResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommittedException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCanceledException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommitInProgressException)
      end)

      api.add_operation(:get_data_cells_filter, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDataCellsFilter"
        o.http_method = "POST"
        o.http_request_uri = "/GetDataCellsFilter"
        o.input = Shapes::ShapeRef.new(shape: GetDataCellsFilterRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDataCellsFilterResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_data_lake_principal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDataLakePrincipal"
        o.http_method = "POST"
        o.http_request_uri = "/GetDataLakePrincipal"
        o.input = Shapes::ShapeRef.new(shape: GetDataLakePrincipalRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDataLakePrincipalResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_data_lake_settings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDataLakeSettings"
        o.http_method = "POST"
        o.http_request_uri = "/GetDataLakeSettings"
        o.input = Shapes::ShapeRef.new(shape: GetDataLakeSettingsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDataLakeSettingsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
      end)

      api.add_operation(:get_effective_permissions_for_path, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEffectivePermissionsForPath"
        o.http_method = "POST"
        o.http_request_uri = "/GetEffectivePermissionsForPath"
        o.input = Shapes::ShapeRef.new(shape: GetEffectivePermissionsForPathRequest)
        o.output = Shapes::ShapeRef.new(shape: GetEffectivePermissionsForPathResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_glue_function_session_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetGlueFunctionSessionContext"
        o.http_method = "POST"
        o.http_request_uri = "/GetGlueFunctionSessionContext"
        o.input = Shapes::ShapeRef.new(shape: GetGlueFunctionSessionContextRequest)
        o.output = Shapes::ShapeRef.new(shape: GetGlueFunctionSessionContextResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_lf_tag, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLFTag"
        o.http_method = "POST"
        o.http_request_uri = "/GetLFTag"
        o.input = Shapes::ShapeRef.new(shape: GetLFTagRequest)
        o.output = Shapes::ShapeRef.new(shape: GetLFTagResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_lf_tag_expression, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLFTagExpression"
        o.http_method = "POST"
        o.http_request_uri = "/GetLFTagExpression"
        o.input = Shapes::ShapeRef.new(shape: GetLFTagExpressionRequest)
        o.output = Shapes::ShapeRef.new(shape: GetLFTagExpressionResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_query_state, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetQueryState"
        o.http_method = "POST"
        o.http_request_uri = "/GetQueryState"
        o.endpoint_pattern = {
          "hostPrefix" => "query-",
        }
        o.input = Shapes::ShapeRef.new(shape: GetQueryStateRequest)
        o.output = Shapes::ShapeRef.new(shape: GetQueryStateResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_query_statistics, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetQueryStatistics"
        o.http_method = "POST"
        o.http_request_uri = "/GetQueryStatistics"
        o.endpoint_pattern = {
          "hostPrefix" => "query-",
        }
        o.input = Shapes::ShapeRef.new(shape: GetQueryStatisticsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetQueryStatisticsResponse)
        o.errors << Shapes::ShapeRef.new(shape: StatisticsNotReadyYetException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ExpiredException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottledException)
      end)

      api.add_operation(:get_rls_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetRLSPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/GetRLSPolicy"
        o.input = Shapes::ShapeRef.new(shape: GetRLSPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetRLSPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_resource_lf_tags, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourceLFTags"
        o.http_method = "POST"
        o.http_request_uri = "/GetResourceLFTags"
        o.input = Shapes::ShapeRef.new(shape: GetResourceLFTagsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetResourceLFTagsResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: GlueEncryptionException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_table_objects, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTableObjects"
        o.http_method = "POST"
        o.http_request_uri = "/GetTableObjects"
        o.input = Shapes::ShapeRef.new(shape: GetTableObjectsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTableObjectsResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommittedException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCanceledException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotReadyException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_temporary_data_location_credentials, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTemporaryDataLocationCredentials"
        o.http_method = "POST"
        o.http_request_uri = "/GetTemporaryDataLocationCredentials"
        o.input = Shapes::ShapeRef.new(shape: GetTemporaryDataLocationCredentialsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTemporaryDataLocationCredentialsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: GlueEncryptionException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:get_temporary_glue_function_credentials, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTemporaryGlueFunctionCredentials"
        o.http_method = "POST"
        o.http_request_uri = "/GetTemporaryGlueFunctionCredentials"
        o.input = Shapes::ShapeRef.new(shape: GetTemporaryGlueFunctionCredentialsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTemporaryGlueFunctionCredentialsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: GlueEncryptionException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_temporary_glue_partition_credentials, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTemporaryGluePartitionCredentials"
        o.http_method = "POST"
        o.http_request_uri = "/GetTemporaryGluePartitionCredentials"
        o.input = Shapes::ShapeRef.new(shape: GetTemporaryGluePartitionCredentialsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTemporaryGluePartitionCredentialsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: PermissionTypeMismatchException)
      end)

      api.add_operation(:get_temporary_glue_table_credentials, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTemporaryGlueTableCredentials"
        o.http_method = "POST"
        o.http_request_uri = "/GetTemporaryGlueTableCredentials"
        o.input = Shapes::ShapeRef.new(shape: GetTemporaryGlueTableCredentialsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTemporaryGlueTableCredentialsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: PermissionTypeMismatchException)
      end)

      api.add_operation(:get_work_unit_results, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetWorkUnitResults"
        o.http_method = "POST"
        o.http_request_uri = "/GetWorkUnitResults"
        o.endpoint_pattern = {
          "hostPrefix" => "data-",
        }
        o.input = Shapes::ShapeRef.new(shape: GetWorkUnitResultsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetWorkUnitResultsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ExpiredException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottledException)
      end)

      api.add_operation(:get_work_units, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetWorkUnits"
        o.http_method = "POST"
        o.http_request_uri = "/GetWorkUnits"
        o.endpoint_pattern = {
          "hostPrefix" => "query-",
        }
        o.input = Shapes::ShapeRef.new(shape: GetWorkUnitsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetWorkUnitsResponse)
        o.errors << Shapes::ShapeRef.new(shape: WorkUnitsNotReadyYetException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ExpiredException)
        o[:pager] = Aws::Pager.new(
          limit_key: "page_size",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:grant_permissions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GrantPermissions"
        o.http_method = "POST"
        o.http_request_uri = "/GrantPermissions"
        o.input = Shapes::ShapeRef.new(shape: GrantPermissionsRequest)
        o.output = Shapes::ShapeRef.new(shape: GrantPermissionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
      end)

      api.add_operation(:list_data_cells_filter, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDataCellsFilter"
        o.http_method = "POST"
        o.http_request_uri = "/ListDataCellsFilter"
        o.input = Shapes::ShapeRef.new(shape: ListDataCellsFilterRequest)
        o.output = Shapes::ShapeRef.new(shape: ListDataCellsFilterResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_lf_tag_expressions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListLFTagExpressions"
        o.http_method = "POST"
        o.http_request_uri = "/ListLFTagExpressions"
        o.input = Shapes::ShapeRef.new(shape: ListLFTagExpressionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListLFTagExpressionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_lf_tags, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListLFTags"
        o.http_method = "POST"
        o.http_request_uri = "/ListLFTags"
        o.input = Shapes::ShapeRef.new(shape: ListLFTagsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListLFTagsResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_lake_formation_opt_ins, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListLakeFormationOptIns"
        o.http_method = "POST"
        o.http_request_uri = "/ListLakeFormationOptIns"
        o.input = Shapes::ShapeRef.new(shape: ListLakeFormationOptInsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListLakeFormationOptInsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_permissions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPermissions"
        o.http_method = "POST"
        o.http_request_uri = "/ListPermissions"
        o.input = Shapes::ShapeRef.new(shape: ListPermissionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListPermissionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_rls_policies, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListRLSPolicies"
        o.http_method = "POST"
        o.http_request_uri = "/ListRLSPolicies"
        o.input = Shapes::ShapeRef.new(shape: ListRLSPoliciesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListRLSPoliciesResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_rls_policy_attachments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListRLSPolicyAttachments"
        o.http_method = "POST"
        o.http_request_uri = "/ListRLSPolicyAttachments"
        o.input = Shapes::ShapeRef.new(shape: ListRLSPolicyAttachmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListRLSPolicyAttachmentsResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_resources, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListResources"
        o.http_method = "POST"
        o.http_request_uri = "/ListResources"
        o.input = Shapes::ShapeRef.new(shape: ListResourcesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListResourcesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_table_storage_optimizers, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTableStorageOptimizers"
        o.http_method = "POST"
        o.http_request_uri = "/ListTableStorageOptimizers"
        o.input = Shapes::ShapeRef.new(shape: ListTableStorageOptimizersRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTableStorageOptimizersResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_transactions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTransactions"
        o.http_method = "POST"
        o.http_request_uri = "/ListTransactions"
        o.input = Shapes::ShapeRef.new(shape: ListTransactionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTransactionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:put_data_lake_settings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutDataLakeSettings"
        o.http_method = "POST"
        o.http_request_uri = "/PutDataLakeSettings"
        o.input = Shapes::ShapeRef.new(shape: PutDataLakeSettingsRequest)
        o.output = Shapes::ShapeRef.new(shape: PutDataLakeSettingsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
      end)

      api.add_operation(:register_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RegisterResource"
        o.http_method = "POST"
        o.http_request_uri = "/RegisterResource"
        o.input = Shapes::ShapeRef.new(shape: RegisterResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: RegisterResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AlreadyExistsException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:remove_lf_tags_from_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RemoveLFTagsFromResource"
        o.http_method = "POST"
        o.http_request_uri = "/RemoveLFTagsFromResource"
        o.input = Shapes::ShapeRef.new(shape: RemoveLFTagsFromResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: RemoveLFTagsFromResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: GlueEncryptionException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:revoke_permissions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RevokePermissions"
        o.http_method = "POST"
        o.http_request_uri = "/RevokePermissions"
        o.input = Shapes::ShapeRef.new(shape: RevokePermissionsRequest)
        o.output = Shapes::ShapeRef.new(shape: RevokePermissionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
      end)

      api.add_operation(:search_databases_by_lf_tags, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchDatabasesByLFTags"
        o.http_method = "POST"
        o.http_request_uri = "/SearchDatabasesByLFTags"
        o.input = Shapes::ShapeRef.new(shape: SearchDatabasesByLFTagsRequest)
        o.output = Shapes::ShapeRef.new(shape: SearchDatabasesByLFTagsResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: GlueEncryptionException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:search_tables_by_lf_tags, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchTablesByLFTags"
        o.http_method = "POST"
        o.http_request_uri = "/SearchTablesByLFTags"
        o.input = Shapes::ShapeRef.new(shape: SearchTablesByLFTagsRequest)
        o.output = Shapes::ShapeRef.new(shape: SearchTablesByLFTagsResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: GlueEncryptionException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:start_query_planning, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartQueryPlanning"
        o.http_method = "POST"
        o.http_request_uri = "/StartQueryPlanning"
        o.endpoint_pattern = {
          "hostPrefix" => "query-",
        }
        o.input = Shapes::ShapeRef.new(shape: StartQueryPlanningRequest)
        o.output = Shapes::ShapeRef.new(shape: StartQueryPlanningResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottledException)
      end)

      api.add_operation(:start_transaction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartTransaction"
        o.http_method = "POST"
        o.http_request_uri = "/StartTransaction"
        o.input = Shapes::ShapeRef.new(shape: StartTransactionRequest)
        o.output = Shapes::ShapeRef.new(shape: StartTransactionResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
      end)

      api.add_operation(:update_data_cells_filter, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateDataCellsFilter"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateDataCellsFilter"
        o.input = Shapes::ShapeRef.new(shape: UpdateDataCellsFilterRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateDataCellsFilterResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_lf_tag, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateLFTag"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateLFTag"
        o.input = Shapes::ShapeRef.new(shape: UpdateLFTagRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateLFTagResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_lf_tag_expression, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateLFTagExpression"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateLFTagExpression"
        o.input = Shapes::ShapeRef.new(shape: UpdateLFTagExpressionRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateLFTagExpressionResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_lake_formation_identity_center_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateLakeFormationIdentityCenterConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateLakeFormationIdentityCenterConfiguration"
        o.input = Shapes::ShapeRef.new(shape: UpdateLakeFormationIdentityCenterConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateLakeFormationIdentityCenterConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:update_rls_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateRLSPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateRLSPolicy"
        o.input = Shapes::ShapeRef.new(shape: UpdateRLSPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateRLSPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNumberLimitExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:update_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateResource"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateResource"
        o.input = Shapes::ShapeRef.new(shape: UpdateResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
      end)

      api.add_operation(:update_table_objects, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateTableObjects"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateTableObjects"
        o.input = Shapes::ShapeRef.new(shape: UpdateTableObjectsRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateTableObjectsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: OperationTimeoutException)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommittedException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCanceledException)
        o.errors << Shapes::ShapeRef.new(shape: TransactionCommitInProgressException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotReadyException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModificationException)
      end)

      api.add_operation(:update_table_storage_optimizer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateTableStorageOptimizer"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateTableStorageOptimizer"
        o.input = Shapes::ShapeRef.new(shape: UpdateTableStorageOptimizerRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateTableStorageOptimizerResponse)
        o.errors << Shapes::ShapeRef.new(shape: EntityNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInputException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
      end)
    end

  end
end
