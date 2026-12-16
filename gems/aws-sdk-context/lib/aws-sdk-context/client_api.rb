# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::Context
  # @api private
  module ClientApi

    include Seahorse::Model

    AcceptCurationProposalRequest = Shapes::StructureShape.new(name: 'AcceptCurationProposalRequest')
    AcceptCurationProposalResponse = Shapes::StructureShape.new(name: 'AcceptCurationProposalResponse')
    AcceptCurationProposalResponseTitleString = Shapes::StringShape.new(name: 'AcceptCurationProposalResponseTitleString')
    AccessConfig = Shapes::UnionShape.new(name: 'AccessConfig')
    AccessControl = Shapes::StringShape.new(name: 'AccessControl')
    AccessControlConfig = Shapes::StructureShape.new(name: 'AccessControlConfig')
    AccessControlConfigAccessControlListList = Shapes::ListShape.new(name: 'AccessControlConfigAccessControlListList')
    AccessControlEntry = Shapes::StructureShape.new(name: 'AccessControlEntry')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessEffect = Shapes::StringShape.new(name: 'AccessEffect')
    AcknowledgementList = Shapes::ListShape.new(name: 'AcknowledgementList')
    AcknowledgementType = Shapes::StringShape.new(name: 'AcknowledgementType')
    Activity = Shapes::StringShape.new(name: 'Activity')
    AgentContextArnString = Shapes::StringShape.new(name: 'AgentContextArnString')
    AgentContextId = Shapes::StringShape.new(name: 'AgentContextId')
    AgentContextIdentifier = Shapes::StringShape.new(name: 'AgentContextIdentifier')
    AgentContextOnlyArnList = Shapes::ListShape.new(name: 'AgentContextOnlyArnList')
    AgentContextStatus = Shapes::StringShape.new(name: 'AgentContextStatus')
    AgentContextSummary = Shapes::StructureShape.new(name: 'AgentContextSummary')
    AgentContextSummaryList = Shapes::ListShape.new(name: 'AgentContextSummaryList')
    AgenticRetrieveAction = Shapes::StructureShape.new(name: 'AgenticRetrieveAction')
    AgenticRetrieveActionList = Shapes::ListShape.new(name: 'AgenticRetrieveActionList')
    AgenticRetrieveFailure = Shapes::StructureShape.new(name: 'AgenticRetrieveFailure')
    AgenticRetrieveFailureList = Shapes::ListShape.new(name: 'AgenticRetrieveFailureList')
    AgenticRetrieveRequest = Shapes::StructureShape.new(name: 'AgenticRetrieveRequest')
    AgenticRetrieveRequestMessagesList = Shapes::ListShape.new(name: 'AgenticRetrieveRequestMessagesList')
    AgenticRetrieveResponse = Shapes::StructureShape.new(name: 'AgenticRetrieveResponse')
    AgenticRetrieveResponseEvent = Shapes::StructureShape.new(name: 'AgenticRetrieveResponseEvent')
    AgenticRetrieveResultEvent = Shapes::StructureShape.new(name: 'AgenticRetrieveResultEvent')
    AgenticRetrieveSourceRetriever = Shapes::StructureShape.new(name: 'AgenticRetrieveSourceRetriever')
    AgenticRetrieveSourceRetrieverList = Shapes::ListShape.new(name: 'AgenticRetrieveSourceRetrieverList')
    AgenticRetrieveStep = Shapes::StringShape.new(name: 'AgenticRetrieveStep')
    AgenticRetrieveStepStatus = Shapes::StringShape.new(name: 'AgenticRetrieveStepStatus')
    AgenticRetrieveStreamOutput = Shapes::StructureShape.new(name: 'AgenticRetrieveStreamOutput')
    AgenticRetrieveStreamRequest = Shapes::StructureShape.new(name: 'AgenticRetrieveStreamRequest')
    AgenticRetrieveStreamRequestMessagesList = Shapes::ListShape.new(name: 'AgenticRetrieveStreamRequestMessagesList')
    AgenticRetrieveStreamResponse = Shapes::StructureShape.new(name: 'AgenticRetrieveStreamResponse')
    AgenticRetrieveTraceEvent = Shapes::StructureShape.new(name: 'AgenticRetrieveTraceEvent')
    AgenticRetrieveTraceEventAttributes = Shapes::StructureShape.new(name: 'AgenticRetrieveTraceEventAttributes')
    AgenticRetrieveWarning = Shapes::StructureShape.new(name: 'AgenticRetrieveWarning')
    AgenticRetrieveWarningList = Shapes::ListShape.new(name: 'AgenticRetrieveWarningList')
    AnalysisConfiguration = Shapes::StructureShape.new(name: 'AnalysisConfiguration')
    Answer = Shapes::StringShape.new(name: 'Answer')
    AnyValue = Shapes::UnionShape.new(name: 'AnyValue')
    ArnString = Shapes::StringShape.new(name: 'ArnString')
    AssociateCurationPolicyRequest = Shapes::StructureShape.new(name: 'AssociateCurationPolicyRequest')
    AssociateCurationPolicyResponse = Shapes::StructureShape.new(name: 'AssociateCurationPolicyResponse')
    AuthorizationMessage = Shapes::StringShape.new(name: 'AuthorizationMessage')
    AuthorizationRequired = Shapes::StructureShape.new(name: 'AuthorizationRequired')
    AuthorizationUrl = Shapes::StringShape.new(name: 'AuthorizationUrl')
    AutoRejectAfterSeconds = Shapes::IntegerShape.new(name: 'AutoRejectAfterSeconds')
    Blob = Shapes::BlobShape.new(name: 'Blob')
    BoolListPropertyValue = Shapes::ListShape.new(name: 'BoolListPropertyValue')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    CancelOntologyInductionRequest = Shapes::StructureShape.new(name: 'CancelOntologyInductionRequest')
    CancelOntologyInductionResponse = Shapes::StructureShape.new(name: 'CancelOntologyInductionResponse')
    CancelTaskRequest = Shapes::StructureShape.new(name: 'CancelTaskRequest')
    CancelTaskResponse = Shapes::StructureShape.new(name: 'CancelTaskResponse')
    ChangeSetId = Shapes::StringShape.new(name: 'ChangeSetId')
    ChangeSetOperation = Shapes::UnionShape.new(name: 'ChangeSetOperation')
    ChangeSetOperationList = Shapes::ListShape.new(name: 'ChangeSetOperationList')
    ChangeSetReference = Shapes::StructureShape.new(name: 'ChangeSetReference')
    ChangeSetStatus = Shapes::StringShape.new(name: 'ChangeSetStatus')
    ChangeSetSummary = Shapes::StructureShape.new(name: 'ChangeSetSummary')
    ChangeSetSummaryList = Shapes::ListShape.new(name: 'ChangeSetSummaryList')
    ChangeSetVersionInteger = Shapes::IntegerShape.new(name: 'ChangeSetVersionInteger')
    Citation = Shapes::StructureShape.new(name: 'Citation')
    CitationList = Shapes::ListShape.new(name: 'CitationList')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConnectionArn = Shapes::StringShape.new(name: 'ConnectionArn')
    ConnectionArnString = Shapes::StringShape.new(name: 'ConnectionArnString')
    ConnectionFailure = Shapes::StructureShape.new(name: 'ConnectionFailure')
    ConnectionFailureCode = Shapes::StringShape.new(name: 'ConnectionFailureCode')
    ConnectionId = Shapes::StringShape.new(name: 'ConnectionId')
    ConnectionIdentifier = Shapes::StringShape.new(name: 'ConnectionIdentifier')
    ConnectionMapping = Shapes::StructureShape.new(name: 'ConnectionMapping')
    ConnectionMappingList = Shapes::ListShape.new(name: 'ConnectionMappingList')
    ConnectionStatus = Shapes::StringShape.new(name: 'ConnectionStatus')
    ConnectionSummary = Shapes::StructureShape.new(name: 'ConnectionSummary')
    ConnectionSummaryList = Shapes::ListShape.new(name: 'ConnectionSummaryList')
    ConnectionType = Shapes::StringShape.new(name: 'ConnectionType')
    ContextAgentTracesStatus = Shapes::StringShape.new(name: 'ContextAgentTracesStatus')
    CreateAgentContextRequest = Shapes::StructureShape.new(name: 'CreateAgentContextRequest')
    CreateAgentContextRequestTagsMap = Shapes::MapShape.new(name: 'CreateAgentContextRequestTagsMap')
    CreateAgentContextResponse = Shapes::StructureShape.new(name: 'CreateAgentContextResponse')
    CreateChangeSetRequest = Shapes::StructureShape.new(name: 'CreateChangeSetRequest')
    CreateChangeSetResponse = Shapes::StructureShape.new(name: 'CreateChangeSetResponse')
    CreateConnectionRequest = Shapes::StructureShape.new(name: 'CreateConnectionRequest')
    CreateConnectionRequestTagsMap = Shapes::MapShape.new(name: 'CreateConnectionRequestTagsMap')
    CreateConnectionResponse = Shapes::StructureShape.new(name: 'CreateConnectionResponse')
    CreateCurationPolicyRequest = Shapes::StructureShape.new(name: 'CreateCurationPolicyRequest')
    CreateCurationPolicyRequestTagsMap = Shapes::MapShape.new(name: 'CreateCurationPolicyRequestTagsMap')
    CreateCurationPolicyResponse = Shapes::StructureShape.new(name: 'CreateCurationPolicyResponse')
    CreateCurationPolicyVersionRequest = Shapes::StructureShape.new(name: 'CreateCurationPolicyVersionRequest')
    CreateCurationPolicyVersionResponse = Shapes::StructureShape.new(name: 'CreateCurationPolicyVersionResponse')
    CreateOntologyRequest = Shapes::StructureShape.new(name: 'CreateOntologyRequest')
    CreateOntologyRequestTagsMap = Shapes::MapShape.new(name: 'CreateOntologyRequestTagsMap')
    CreateOntologyResponse = Shapes::StructureShape.new(name: 'CreateOntologyResponse')
    CronExpression = Shapes::StringShape.new(name: 'CronExpression')
    CurationPolicyArnString = Shapes::StringShape.new(name: 'CurationPolicyArnString')
    CurationPolicyId = Shapes::StringShape.new(name: 'CurationPolicyId')
    CurationPolicyIdentifier = Shapes::StringShape.new(name: 'CurationPolicyIdentifier')
    CurationPolicyIdentifierList = Shapes::ListShape.new(name: 'CurationPolicyIdentifierList')
    CurationPolicyRevision = Shapes::StringShape.new(name: 'CurationPolicyRevision')
    CurationPolicyStatus = Shapes::StringShape.new(name: 'CurationPolicyStatus')
    CurationPolicyStatusFilter = Shapes::StringShape.new(name: 'CurationPolicyStatusFilter')
    CurationPolicySummary = Shapes::StructureShape.new(name: 'CurationPolicySummary')
    CurationPolicySummaryList = Shapes::ListShape.new(name: 'CurationPolicySummaryList')
    CurationPolicyVersion = Shapes::StringShape.new(name: 'CurationPolicyVersion')
    CurationPolicyVersionString = Shapes::StringShape.new(name: 'CurationPolicyVersionString')
    CurationProposalId = Shapes::StringShape.new(name: 'CurationProposalId')
    CurationProposalRevision = Shapes::StringShape.new(name: 'CurationProposalRevision')
    CurationProposalStatus = Shapes::StringShape.new(name: 'CurationProposalStatus')
    CurationProposalSummary = Shapes::StructureShape.new(name: 'CurationProposalSummary')
    CurationProposalSummaryList = Shapes::ListShape.new(name: 'CurationProposalSummaryList')
    CurationProposalSummaryTitleString = Shapes::StringShape.new(name: 'CurationProposalSummaryTitleString')
    DataFilter = Shapes::StructureShape.new(name: 'DataFilter')
    DataSourceLocation = Shapes::StructureShape.new(name: 'DataSourceLocation')
    DataSourceReference = Shapes::StructureShape.new(name: 'DataSourceReference')
    DataSourceScope = Shapes::StructureShape.new(name: 'DataSourceScope')
    DeleteAgentContextRequest = Shapes::StructureShape.new(name: 'DeleteAgentContextRequest')
    DeleteAgentContextResponse = Shapes::StructureShape.new(name: 'DeleteAgentContextResponse')
    DeleteConnectionRequest = Shapes::StructureShape.new(name: 'DeleteConnectionRequest')
    DeleteConnectionResponse = Shapes::StructureShape.new(name: 'DeleteConnectionResponse')
    DeleteCurationPolicyRequest = Shapes::StructureShape.new(name: 'DeleteCurationPolicyRequest')
    DeleteCurationPolicyResponse = Shapes::StructureShape.new(name: 'DeleteCurationPolicyResponse')
    DeleteOntologyInductionRequest = Shapes::StructureShape.new(name: 'DeleteOntologyInductionRequest')
    DeleteOntologyInductionResponse = Shapes::StructureShape.new(name: 'DeleteOntologyInductionResponse')
    DeleteOntologyRequest = Shapes::StructureShape.new(name: 'DeleteOntologyRequest')
    DeleteOntologyResponse = Shapes::StructureShape.new(name: 'DeleteOntologyResponse')
    DeleteOperation = Shapes::StructureShape.new(name: 'DeleteOperation')
    DeleteResourcePolicyRequest = Shapes::StructureShape.new(name: 'DeleteResourcePolicyRequest')
    DeleteResourcePolicyResponse = Shapes::StructureShape.new(name: 'DeleteResourcePolicyResponse')
    DeletionMode = Shapes::StringShape.new(name: 'DeletionMode')
    DisassociateCurationPolicyRequest = Shapes::StructureShape.new(name: 'DisassociateCurationPolicyRequest')
    DisassociateCurationPolicyResponse = Shapes::StructureShape.new(name: 'DisassociateCurationPolicyResponse')
    DocumentBytes = Shapes::BlobShape.new(name: 'DocumentBytes')
    DocumentContentType = Shapes::StringShape.new(name: 'DocumentContentType')
    DocumentName = Shapes::StringShape.new(name: 'DocumentName')
    Double = Shapes::FloatShape.new(name: 'Double')
    DoubleListPropertyValue = Shapes::ListShape.new(name: 'DoubleListPropertyValue')
    EdgeIdentifier = Shapes::StructureShape.new(name: 'EdgeIdentifier')
    EdgeTypeList = Shapes::ListShape.new(name: 'EdgeTypeList')
    EdgeTypeName = Shapes::StringShape.new(name: 'EdgeTypeName')
    EmitTrace = Shapes::StringShape.new(name: 'EmitTrace')
    EncryptionConfig = Shapes::StructureShape.new(name: 'EncryptionConfig')
    EncryptionMode = Shapes::StringShape.new(name: 'EncryptionMode')
    Entity = Shapes::UnionShape.new(name: 'Entity')
    EntityFilterValue = Shapes::StringShape.new(name: 'EntityFilterValue')
    EntityResolutionConfig = Shapes::StructureShape.new(name: 'EntityResolutionConfig')
    EntityResolutionStatus = Shapes::StringShape.new(name: 'EntityResolutionStatus')
    EntitySummary = Shapes::StringShape.new(name: 'EntitySummary')
    EntityType = Shapes::StringShape.new(name: 'EntityType')
    ExecuteSqlRequest = Shapes::StructureShape.new(name: 'ExecuteSqlRequest')
    ExecuteSqlResponse = Shapes::StructureShape.new(name: 'ExecuteSqlResponse')
    ExtractionDepth = Shapes::StringShape.new(name: 'ExtractionDepth')
    FailureMessage = Shapes::StringShape.new(name: 'FailureMessage')
    FileType = Shapes::StringShape.new(name: 'FileType')
    Filter = Shapes::StructureShape.new(name: 'Filter')
    FilterAttribute = Shapes::StructureShape.new(name: 'FilterAttribute')
    FilterAttributeKeyString = Shapes::StringShape.new(name: 'FilterAttributeKeyString')
    FilterList = Shapes::ListShape.new(name: 'FilterList')
    FilterMaxDocumentSizeBytesLong = Shapes::IntegerShape.new(name: 'FilterMaxDocumentSizeBytesLong')
    FilterStringListValue = Shapes::ListShape.new(name: 'FilterStringListValue')
    FilterValue = Shapes::UnionShape.new(name: 'FilterValue')
    Float = Shapes::FloatShape.new(name: 'Float')
    FloatListPropertyValue = Shapes::ListShape.new(name: 'FloatListPropertyValue')
    GenericNodeId = Shapes::StringShape.new(name: 'GenericNodeId')
    GetAgentContextRequest = Shapes::StructureShape.new(name: 'GetAgentContextRequest')
    GetAgentContextResponse = Shapes::StructureShape.new(name: 'GetAgentContextResponse')
    GetChangeSetRequest = Shapes::StructureShape.new(name: 'GetChangeSetRequest')
    GetChangeSetResponse = Shapes::StructureShape.new(name: 'GetChangeSetResponse')
    GetConnectionRequest = Shapes::StructureShape.new(name: 'GetConnectionRequest')
    GetConnectionResponse = Shapes::StructureShape.new(name: 'GetConnectionResponse')
    GetCurationPolicyRequest = Shapes::StructureShape.new(name: 'GetCurationPolicyRequest')
    GetCurationPolicyResponse = Shapes::StructureShape.new(name: 'GetCurationPolicyResponse')
    GetCurationProposalRequest = Shapes::StructureShape.new(name: 'GetCurationProposalRequest')
    GetCurationProposalResponse = Shapes::StructureShape.new(name: 'GetCurationProposalResponse')
    GetCurationProposalResponseTitleString = Shapes::StringShape.new(name: 'GetCurationProposalResponseTitleString')
    GetOntologyInductionRequest = Shapes::StructureShape.new(name: 'GetOntologyInductionRequest')
    GetOntologyInductionResponse = Shapes::StructureShape.new(name: 'GetOntologyInductionResponse')
    GetOntologyRequest = Shapes::StructureShape.new(name: 'GetOntologyRequest')
    GetOntologyResponse = Shapes::StructureShape.new(name: 'GetOntologyResponse')
    GetResourcePolicyRequest = Shapes::StructureShape.new(name: 'GetResourcePolicyRequest')
    GetResourcePolicyResponse = Shapes::StructureShape.new(name: 'GetResourcePolicyResponse')
    GetTaskRequest = Shapes::StructureShape.new(name: 'GetTaskRequest')
    GetTaskResponse = Shapes::StructureShape.new(name: 'GetTaskResponse')
    GlueConnectionMapping = Shapes::StructureShape.new(name: 'GlueConnectionMapping')
    GlueConnectionMappingList = Shapes::ListShape.new(name: 'GlueConnectionMappingList')
    GlueConnectionMappingPathList = Shapes::ListShape.new(name: 'GlueConnectionMappingPathList')
    GlueTableArn = Shapes::StringShape.new(name: 'GlueTableArn')
    IamIdentityProviderArn = Shapes::StringShape.new(name: 'IamIdentityProviderArn')
    IamRoleAccess = Shapes::StructureShape.new(name: 'IamRoleAccess')
    IdentityStoreArn = Shapes::StringShape.new(name: 'IdentityStoreArn')
    ImportDataDictionaryTaskConfiguration = Shapes::StructureShape.new(name: 'ImportDataDictionaryTaskConfiguration')
    ImportDataDictionaryTaskSummary = Shapes::StructureShape.new(name: 'ImportDataDictionaryTaskSummary')
    ImportOntologyTaskConfiguration = Shapes::StructureShape.new(name: 'ImportOntologyTaskConfiguration')
    ImportOntologyTaskSummary = Shapes::StructureShape.new(name: 'ImportOntologyTaskSummary')
    ImportVerifiedQueriesTaskConfiguration = Shapes::StructureShape.new(name: 'ImportVerifiedQueriesTaskConfiguration')
    ImportVerifiedQueriesTaskSummary = Shapes::StructureShape.new(name: 'ImportVerifiedQueriesTaskSummary')
    IngestionConfig = Shapes::StructureShape.new(name: 'IngestionConfig')
    InputDocument = Shapes::StructureShape.new(name: 'InputDocument')
    InputDocumentList = Shapes::ListShape.new(name: 'InputDocumentList')
    IntListPropertyValue = Shapes::ListShape.new(name: 'IntListPropertyValue')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    ListAgentContextsRequest = Shapes::StructureShape.new(name: 'ListAgentContextsRequest')
    ListAgentContextsResponse = Shapes::StructureShape.new(name: 'ListAgentContextsResponse')
    ListChangeSetOperationsRequest = Shapes::StructureShape.new(name: 'ListChangeSetOperationsRequest')
    ListChangeSetOperationsResponse = Shapes::StructureShape.new(name: 'ListChangeSetOperationsResponse')
    ListChangeSetsRequest = Shapes::StructureShape.new(name: 'ListChangeSetsRequest')
    ListChangeSetsResponse = Shapes::StructureShape.new(name: 'ListChangeSetsResponse')
    ListConnectionsRequest = Shapes::StructureShape.new(name: 'ListConnectionsRequest')
    ListConnectionsResponse = Shapes::StructureShape.new(name: 'ListConnectionsResponse')
    ListCurationPoliciesRequest = Shapes::StructureShape.new(name: 'ListCurationPoliciesRequest')
    ListCurationPoliciesResponse = Shapes::StructureShape.new(name: 'ListCurationPoliciesResponse')
    ListCurationProposalsRequest = Shapes::StructureShape.new(name: 'ListCurationProposalsRequest')
    ListCurationProposalsResponse = Shapes::StructureShape.new(name: 'ListCurationProposalsResponse')
    ListOntologiesRequest = Shapes::StructureShape.new(name: 'ListOntologiesRequest')
    ListOntologiesResponse = Shapes::StructureShape.new(name: 'ListOntologiesResponse')
    ListOntologyInductionsRequest = Shapes::StructureShape.new(name: 'ListOntologyInductionsRequest')
    ListOntologyInductionsResponse = Shapes::StructureShape.new(name: 'ListOntologyInductionsResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    ListTasksRequest = Shapes::StructureShape.new(name: 'ListTasksRequest')
    ListTasksResponse = Shapes::StructureShape.new(name: 'ListTasksResponse')
    Long = Shapes::IntegerShape.new(name: 'Long')
    LongListPropertyValue = Shapes::ListShape.new(name: 'LongListPropertyValue')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    McpServerUrl = Shapes::StringShape.new(name: 'McpServerUrl')
    Message = Shapes::StructureShape.new(name: 'Message')
    MessageContent = Shapes::StringShape.new(name: 'MessageContent')
    MessageRole = Shapes::StringShape.new(name: 'MessageRole')
    Metadata = Shapes::MapShape.new(name: 'Metadata')
    MetadataKey = Shapes::StringShape.new(name: 'MetadataKey')
    MetadataStringValue = Shapes::StringShape.new(name: 'MetadataStringValue')
    MimeType = Shapes::StringShape.new(name: 'MimeType')
    NeighborNode = Shapes::StructureShape.new(name: 'NeighborNode')
    NeighborNodeList = Shapes::ListShape.new(name: 'NeighborNodeList')
    OntologyArn = Shapes::StringShape.new(name: 'OntologyArn')
    OntologyDraftRevision = Shapes::StringShape.new(name: 'OntologyDraftRevision')
    OntologyIdentifier = Shapes::StringShape.new(name: 'OntologyIdentifier')
    OntologyInductionArn = Shapes::StringShape.new(name: 'OntologyInductionArn')
    OntologyInductionDocument = Shapes::StructureShape.new(name: 'OntologyInductionDocument')
    OntologyInductionDocumentContent = Shapes::BlobShape.new(name: 'OntologyInductionDocumentContent')
    OntologyInductionDocumentContentType = Shapes::StringShape.new(name: 'OntologyInductionDocumentContentType')
    OntologyInductionDocumentName = Shapes::StringShape.new(name: 'OntologyInductionDocumentName')
    OntologyInductionDocumentSummaries = Shapes::ListShape.new(name: 'OntologyInductionDocumentSummaries')
    OntologyInductionDocumentSummary = Shapes::StructureShape.new(name: 'OntologyInductionDocumentSummary')
    OntologyInductionDocuments = Shapes::ListShape.new(name: 'OntologyInductionDocuments')
    OntologyInductionFailure = Shapes::StructureShape.new(name: 'OntologyInductionFailure')
    OntologyInductionFailureCodeString = Shapes::StringShape.new(name: 'OntologyInductionFailureCodeString')
    OntologyInductionFailureMessage = Shapes::StringShape.new(name: 'OntologyInductionFailureMessage')
    OntologyInductionIdentifier = Shapes::StringShape.new(name: 'OntologyInductionIdentifier')
    OntologyInductionInputConfig = Shapes::UnionShape.new(name: 'OntologyInductionInputConfig')
    OntologyInductionInputConfigSummary = Shapes::UnionShape.new(name: 'OntologyInductionInputConfigSummary')
    OntologyInductionPrompt = Shapes::StringShape.new(name: 'OntologyInductionPrompt')
    OntologyInductionStatus = Shapes::StringShape.new(name: 'OntologyInductionStatus')
    OntologyInductionSummaries = Shapes::ListShape.new(name: 'OntologyInductionSummaries')
    OntologyInductionSummary = Shapes::StructureShape.new(name: 'OntologyInductionSummary')
    OntologyIssueCode = Shapes::StringShape.new(name: 'OntologyIssueCode')
    OntologyMapping = Shapes::StructureShape.new(name: 'OntologyMapping')
    OntologyMappingList = Shapes::ListShape.new(name: 'OntologyMappingList')
    OntologyName = Shapes::StringShape.new(name: 'OntologyName')
    OntologyReference = Shapes::StructureShape.new(name: 'OntologyReference')
    OntologyReferenceList = Shapes::ListShape.new(name: 'OntologyReferenceList')
    OntologyReferenceSummary = Shapes::StructureShape.new(name: 'OntologyReferenceSummary')
    OntologyReferenceSummaryList = Shapes::ListShape.new(name: 'OntologyReferenceSummaryList')
    OntologySource = Shapes::StringShape.new(name: 'OntologySource')
    OntologySourceFormat = Shapes::StringShape.new(name: 'OntologySourceFormat')
    OntologyStatus = Shapes::StringShape.new(name: 'OntologyStatus')
    OntologySummaries = Shapes::ListShape.new(name: 'OntologySummaries')
    OntologySummary = Shapes::StructureShape.new(name: 'OntologySummary')
    OntologyTemplate = Shapes::StringShape.new(name: 'OntologyTemplate')
    OntologyValidationIssue = Shapes::StructureShape.new(name: 'OntologyValidationIssue')
    OntologyValidationIssueMessage = Shapes::StringShape.new(name: 'OntologyValidationIssueMessage')
    OntologyValidationIssueSubject = Shapes::StringShape.new(name: 'OntologyValidationIssueSubject')
    OntologyValidationIssues = Shapes::ListShape.new(name: 'OntologyValidationIssues')
    OntologyVersionString = Shapes::StringShape.new(name: 'OntologyVersionString')
    PaginationToken = Shapes::StringShape.new(name: 'PaginationToken')
    PathEdge = Shapes::StructureShape.new(name: 'PathEdge')
    PathEdgesList = Shapes::ListShape.new(name: 'PathEdgesList')
    PathSegment = Shapes::StructureShape.new(name: 'PathSegment')
    PathSegmentIdValue = Shapes::StringShape.new(name: 'PathSegmentIdValue')
    PathSegmentList = Shapes::ListShape.new(name: 'PathSegmentList')
    PathSegmentValue = Shapes::StringShape.new(name: 'PathSegmentValue')
    PolicyText = Shapes::StringShape.new(name: 'PolicyText')
    PrincipalId = Shapes::StringShape.new(name: 'PrincipalId')
    PrincipalType = Shapes::StringShape.new(name: 'PrincipalType')
    PutOperation = Shapes::StructureShape.new(name: 'PutOperation')
    PutResourcePolicyRequest = Shapes::StructureShape.new(name: 'PutResourcePolicyRequest')
    PutResourcePolicyResponse = Shapes::StructureShape.new(name: 'PutResourcePolicyResponse')
    PutTraceRequest = Shapes::StructureShape.new(name: 'PutTraceRequest')
    PutTraceResponse = Shapes::StructureShape.new(name: 'PutTraceResponse')
    Reference = Shapes::StructureShape.new(name: 'Reference')
    ReferenceList = Shapes::ListShape.new(name: 'ReferenceList')
    RejectCurationProposalRequest = Shapes::StructureShape.new(name: 'RejectCurationProposalRequest')
    RejectCurationProposalResponse = Shapes::StructureShape.new(name: 'RejectCurationProposalResponse')
    RejectCurationProposalResponseTitleString = Shapes::StringShape.new(name: 'RejectCurationProposalResponseTitleString')
    ResourceName = Shapes::StringShape.new(name: 'ResourceName')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourcePolicy = Shapes::StringShape.new(name: 'ResourcePolicy')
    ResourcePolicyResourceArn = Shapes::StringShape.new(name: 'ResourcePolicyResourceArn')
    ResourceSelector = Shapes::StructureShape.new(name: 'ResourceSelector')
    ResourceSelectorList = Shapes::ListShape.new(name: 'ResourceSelectorList')
    ResourceSubStatus = Shapes::StringShape.new(name: 'ResourceSubStatus')
    ResourceType = Shapes::StringShape.new(name: 'ResourceType')
    RetrievalConfiguration = Shapes::StructureShape.new(name: 'RetrievalConfiguration')
    RetrievalConfigurationMaxIterationsInteger = Shapes::IntegerShape.new(name: 'RetrievalConfigurationMaxIterationsInteger')
    RetrievedByteContent = Shapes::BlobShape.new(name: 'RetrievedByteContent')
    RetrievedContext = Shapes::StructureShape.new(name: 'RetrievedContext')
    RetrievedContextContent = Shapes::StructureShape.new(name: 'RetrievedContextContent')
    RetrievedContextEntityType = Shapes::StringShape.new(name: 'RetrievedContextEntityType')
    RetrievedContextList = Shapes::ListShape.new(name: 'RetrievedContextList')
    RetrievedDocumentId = Shapes::StringShape.new(name: 'RetrievedDocumentId')
    RetrievedTextContent = Shapes::StringShape.new(name: 'RetrievedTextContent')
    RevisionId = Shapes::StringShape.new(name: 'RevisionId')
    RoleArn = Shapes::StringShape.new(name: 'RoleArn')
    Score = Shapes::FloatShape.new(name: 'Score')
    SearchAgentContextRequest = Shapes::StructureShape.new(name: 'SearchAgentContextRequest')
    SearchAgentContextRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'SearchAgentContextRequestMaxResultsInteger')
    SearchAgentContextRequestQueryString = Shapes::StringShape.new(name: 'SearchAgentContextRequestQueryString')
    SearchAgentContextResponse = Shapes::StructureShape.new(name: 'SearchAgentContextResponse')
    SearchAgentContextResultEntity = Shapes::StructureShape.new(name: 'SearchAgentContextResultEntity')
    SearchAgentContextResultList = Shapes::ListShape.new(name: 'SearchAgentContextResultList')
    SearchAgentContextType = Shapes::StringShape.new(name: 'SearchAgentContextType')
    SearchFilter = Shapes::UnionShape.new(name: 'SearchFilter')
    SearchFilterList = Shapes::ListShape.new(name: 'SearchFilterList')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SessionId = Shapes::StringShape.new(name: 'SessionId')
    SignInUrl = Shapes::StringShape.new(name: 'SignInUrl')
    SourceRetrieverId = Shapes::StringShape.new(name: 'SourceRetrieverId')
    SqlColumnMetadata = Shapes::StructureShape.new(name: 'SqlColumnMetadata')
    SqlColumnMetadataList = Shapes::ListShape.new(name: 'SqlColumnMetadataList')
    SqlColumnName = Shapes::StringShape.new(name: 'SqlColumnName')
    SqlDataQuery = Shapes::UnionShape.new(name: 'SqlDataQuery')
    SqlQuery = Shapes::StructureShape.new(name: 'SqlQuery')
    SqlRow = Shapes::StructureShape.new(name: 'SqlRow')
    SqlRowList = Shapes::ListShape.new(name: 'SqlRowList')
    SqlStatement = Shapes::StringShape.new(name: 'SqlStatement')
    SqlStringValue = Shapes::StringShape.new(name: 'SqlStringValue')
    SqlTableReference = Shapes::UnionShape.new(name: 'SqlTableReference')
    SqlTableReferenceList = Shapes::ListShape.new(name: 'SqlTableReferenceList')
    SqlTimeZone = Shapes::StringShape.new(name: 'SqlTimeZone')
    SqlType = Shapes::StringShape.new(name: 'SqlType')
    SqlTypeName = Shapes::StringShape.new(name: 'SqlTypeName')
    SqlValue = Shapes::UnionShape.new(name: 'SqlValue')
    SqlValueList = Shapes::ListShape.new(name: 'SqlValueList')
    StartOntologyInductionRequest = Shapes::StructureShape.new(name: 'StartOntologyInductionRequest')
    StartOntologyInductionRequestOntologyTagsMap = Shapes::MapShape.new(name: 'StartOntologyInductionRequestOntologyTagsMap')
    StartOntologyInductionRequestTagsMap = Shapes::MapShape.new(name: 'StartOntologyInductionRequestTagsMap')
    StartOntologyInductionResponse = Shapes::StructureShape.new(name: 'StartOntologyInductionResponse')
    StartTaskRequest = Shapes::StructureShape.new(name: 'StartTaskRequest')
    StartTaskResponse = Shapes::StructureShape.new(name: 'StartTaskResponse')
    StatusReason = Shapes::StructureShape.new(name: 'StatusReason')
    StatusReasonCode = Shapes::StringShape.new(name: 'StatusReasonCode')
    StatusReasonMessage = Shapes::StringShape.new(name: 'StatusReasonMessage')
    StreamRetrievalConfiguration = Shapes::StructureShape.new(name: 'StreamRetrievalConfiguration')
    StreamRetrievalConfigurationMaxIterationsInteger = Shapes::IntegerShape.new(name: 'StreamRetrievalConfigurationMaxIterationsInteger')
    String = Shapes::StringShape.new(name: 'String')
    StringListPropertyValue = Shapes::ListShape.new(name: 'StringListPropertyValue')
    SyncFrequency = Shapes::StringShape.new(name: 'SyncFrequency')
    SyncSchedule = Shapes::UnionShape.new(name: 'SyncSchedule')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagResourceRequestTagsMap = Shapes::MapShape.new(name: 'TagResourceRequestTagsMap')
    TagResourceResponse = Shapes::StructureShape.new(name: 'TagResourceResponse')
    TagSet = Shapes::ListShape.new(name: 'TagSet')
    TagString = Shapes::StringShape.new(name: 'TagString')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TaggableResourceArn = Shapes::StringShape.new(name: 'TaggableResourceArn')
    TaskArn = Shapes::StringShape.new(name: 'TaskArn')
    TaskDescription = Shapes::StringShape.new(name: 'TaskDescription')
    TaskDocument = Shapes::StructureShape.new(name: 'TaskDocument')
    TaskDocumentList = Shapes::ListShape.new(name: 'TaskDocumentList')
    TaskDocumentSizeBytesLong = Shapes::IntegerShape.new(name: 'TaskDocumentSizeBytesLong')
    TaskId = Shapes::StringShape.new(name: 'TaskId')
    TaskInputConfiguration = Shapes::UnionShape.new(name: 'TaskInputConfiguration')
    TaskInputConfigurationSummary = Shapes::UnionShape.new(name: 'TaskInputConfigurationSummary')
    TaskOutput = Shapes::UnionShape.new(name: 'TaskOutput')
    TaskOutputList = Shapes::ListShape.new(name: 'TaskOutputList')
    TaskStatistics = Shapes::StructureShape.new(name: 'TaskStatistics')
    TaskStatisticsNumberOfChangeSetsAutoApprovedLong = Shapes::IntegerShape.new(name: 'TaskStatisticsNumberOfChangeSetsAutoApprovedLong')
    TaskStatisticsNumberOfChangeSetsCreatedLong = Shapes::IntegerShape.new(name: 'TaskStatisticsNumberOfChangeSetsCreatedLong')
    TaskStatisticsNumberOfDocumentsAnalyzedLong = Shapes::IntegerShape.new(name: 'TaskStatisticsNumberOfDocumentsAnalyzedLong')
    TaskStatus = Shapes::StringShape.new(name: 'TaskStatus')
    TaskStatusMessage = Shapes::StringShape.new(name: 'TaskStatusMessage')
    TaskStatusReasonCode = Shapes::StringShape.new(name: 'TaskStatusReasonCode')
    TaskSummary = Shapes::StructureShape.new(name: 'TaskSummary')
    TaskSummaryList = Shapes::ListShape.new(name: 'TaskSummaryList')
    TaskType = Shapes::StringShape.new(name: 'TaskType')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    TraceAnalysisConfig = Shapes::StructureShape.new(name: 'TraceAnalysisConfig')
    TraceAnalysisStatus = Shapes::StringShape.new(name: 'TraceAnalysisStatus')
    TraceDocument = Shapes::BlobShape.new(name: 'TraceDocument')
    TraceDocumentList = Shapes::ListShape.new(name: 'TraceDocumentList')
    TraceEventId = Shapes::StringShape.new(name: 'TraceEventId')
    TraceFormat = Shapes::StringShape.new(name: 'TraceFormat')
    TraceMessage = Shapes::StringShape.new(name: 'TraceMessage')
    TraceMetadata = Shapes::MapShape.new(name: 'TraceMetadata')
    TraceMetadataKey = Shapes::StringShape.new(name: 'TraceMetadataKey')
    TraceMetadataValue = Shapes::StringShape.new(name: 'TraceMetadataValue')
    TraversalDirection = Shapes::StringShape.new(name: 'TraversalDirection')
    TraversalStrategy = Shapes::StructureShape.new(name: 'TraversalStrategy')
    TraversalStrategyMaxDepthInteger = Shapes::IntegerShape.new(name: 'TraversalStrategyMaxDepthInteger')
    TraverseAgentContextRequest = Shapes::StructureShape.new(name: 'TraverseAgentContextRequest')
    TraverseAgentContextRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'TraverseAgentContextRequestMaxResultsInteger')
    TraverseAgentContextResponse = Shapes::StructureShape.new(name: 'TraverseAgentContextResponse')
    TriggeringPolicy = Shapes::StructureShape.new(name: 'TriggeringPolicy')
    TriggeringPolicyIdString = Shapes::StringShape.new(name: 'TriggeringPolicyIdString')
    TriggeringPolicyList = Shapes::ListShape.new(name: 'TriggeringPolicyList')
    TrustedIdentitySource = Shapes::UnionShape.new(name: 'TrustedIdentitySource')
    TrustedIdentitySourceList = Shapes::ListShape.new(name: 'TrustedIdentitySourceList')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UntagResourceRequestTagKeysList = Shapes::ListShape.new(name: 'UntagResourceRequestTagKeysList')
    UntagResourceResponse = Shapes::StructureShape.new(name: 'UntagResourceResponse')
    UpdateAgentContextRequest = Shapes::StructureShape.new(name: 'UpdateAgentContextRequest')
    UpdateAgentContextResponse = Shapes::StructureShape.new(name: 'UpdateAgentContextResponse')
    UpdateChangeSetRequest = Shapes::StructureShape.new(name: 'UpdateChangeSetRequest')
    UpdateChangeSetResponse = Shapes::StructureShape.new(name: 'UpdateChangeSetResponse')
    UpdateConnectionRequest = Shapes::StructureShape.new(name: 'UpdateConnectionRequest')
    UpdateConnectionResponse = Shapes::StructureShape.new(name: 'UpdateConnectionResponse')
    UpdateCurationPolicyRequest = Shapes::StructureShape.new(name: 'UpdateCurationPolicyRequest')
    UpdateCurationPolicyResponse = Shapes::StructureShape.new(name: 'UpdateCurationPolicyResponse')
    UpdateOperation = Shapes::StructureShape.new(name: 'UpdateOperation')
    UserDefinedString = Shapes::StringShape.new(name: 'UserDefinedString')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionField = Shapes::StructureShape.new(name: 'ValidationExceptionField')
    ValidationExceptionFieldList = Shapes::ListShape.new(name: 'ValidationExceptionFieldList')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    WorkforceSignInConfig = Shapes::StructureShape.new(name: 'WorkforceSignInConfig')
    WorkforceSignInStatus = Shapes::StringShape.new(name: 'WorkforceSignInStatus')

    AcceptCurationProposalRequest.add_member(:curation_proposal_id, Shapes::ShapeRef.new(shape: CurationProposalId, required: true, location_name: "curationProposalId"))
    AcceptCurationProposalRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    AcceptCurationProposalRequest.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationProposalRevision, required: true, location_name: "revisionId"))
    AcceptCurationProposalRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    AcceptCurationProposalRequest.struct_class = Types::AcceptCurationProposalRequest

    AcceptCurationProposalResponse.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    AcceptCurationProposalResponse.add_member(:title, Shapes::ShapeRef.new(shape: AcceptCurationProposalResponseTitleString, location_name: "title"))
    AcceptCurationProposalResponse.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    AcceptCurationProposalResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationProposalRevision, required: true, location_name: "revisionId"))
    AcceptCurationProposalResponse.add_member(:status, Shapes::ShapeRef.new(shape: CurationProposalStatus, required: true, location_name: "status"))
    AcceptCurationProposalResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: StatusReasonCode, location_name: "statusReasonCode"))
    AcceptCurationProposalResponse.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    AcceptCurationProposalResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    AcceptCurationProposalResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    AcceptCurationProposalResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    AcceptCurationProposalResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    AcceptCurationProposalResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    AcceptCurationProposalResponse.add_member(:id, Shapes::ShapeRef.new(shape: CurationProposalId, required: true, location_name: "id"))
    AcceptCurationProposalResponse.add_member(:triggering_policies, Shapes::ShapeRef.new(shape: TriggeringPolicyList, location_name: "triggeringPolicies"))
    AcceptCurationProposalResponse.struct_class = Types::AcceptCurationProposalResponse

    AccessConfig.add_member(:iam_role, Shapes::ShapeRef.new(shape: IamRoleAccess, location_name: "iamRole"))
    AccessConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AccessConfig.add_member_subclass(:iam_role, Types::AccessConfig::IamRole)
    AccessConfig.add_member_subclass(:unknown, Types::AccessConfig::Unknown)
    AccessConfig.struct_class = Types::AccessConfig

    AccessControlConfig.add_member(:access_control_list, Shapes::ShapeRef.new(shape: AccessControlConfigAccessControlListList, location_name: "accessControlList"))
    AccessControlConfig.struct_class = Types::AccessControlConfig

    AccessControlConfigAccessControlListList.member = Shapes::ShapeRef.new(shape: AccessControlEntry)

    AccessControlEntry.add_member(:access, Shapes::ShapeRef.new(shape: AccessEffect, required: true, location_name: "access"))
    AccessControlEntry.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, required: true, location_name: "principalId"))
    AccessControlEntry.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, location_name: "principalType"))
    AccessControlEntry.struct_class = Types::AccessControlEntry

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AcknowledgementList.member = Shapes::ShapeRef.new(shape: AcknowledgementType)

    AgentContextOnlyArnList.member = Shapes::ShapeRef.new(shape: AgentContextArnString)

    AgentContextSummary.add_member(:id, Shapes::ShapeRef.new(shape: AgentContextId, required: true, location_name: "id"))
    AgentContextSummary.add_member(:arn, Shapes::ShapeRef.new(shape: AgentContextArnString, location_name: "arn"))
    AgentContextSummary.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "name"))
    AgentContextSummary.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    AgentContextSummary.add_member(:status, Shapes::ShapeRef.new(shape: AgentContextStatus, location_name: "status"))
    AgentContextSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    AgentContextSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    AgentContextSummary.add_member(:workforce_sign_in_config, Shapes::ShapeRef.new(shape: WorkforceSignInConfig, location_name: "workforceSignInConfig"))
    AgentContextSummary.struct_class = Types::AgentContextSummary

    AgentContextSummaryList.member = Shapes::ShapeRef.new(shape: AgentContextSummary)

    AgenticRetrieveAction.add_member(:input_query, Shapes::ShapeRef.new(shape: TraceMessage, location_name: "inputQuery"))
    AgenticRetrieveAction.add_member(:source_retrievers, Shapes::ShapeRef.new(shape: AgenticRetrieveSourceRetrieverList, location_name: "sourceRetrievers"))
    AgenticRetrieveAction.struct_class = Types::AgenticRetrieveAction

    AgenticRetrieveActionList.member = Shapes::ShapeRef.new(shape: AgenticRetrieveAction)

    AgenticRetrieveFailure.add_member(:message, Shapes::ShapeRef.new(shape: TraceMessage, required: true, location_name: "message"))
    AgenticRetrieveFailure.struct_class = Types::AgenticRetrieveFailure

    AgenticRetrieveFailureList.member = Shapes::ShapeRef.new(shape: AgenticRetrieveFailure)

    AgenticRetrieveRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    AgenticRetrieveRequest.add_member(:messages, Shapes::ShapeRef.new(shape: AgenticRetrieveRequestMessagesList, required: true, location_name: "messages"))
    AgenticRetrieveRequest.add_member(:session_id, Shapes::ShapeRef.new(shape: SessionId, location_name: "sessionId"))
    AgenticRetrieveRequest.add_member(:analysis_configuration, Shapes::ShapeRef.new(shape: AnalysisConfiguration, location_name: "analysisConfiguration"))
    AgenticRetrieveRequest.add_member(:retrieval_configuration, Shapes::ShapeRef.new(shape: RetrievalConfiguration, location_name: "retrievalConfiguration"))
    AgenticRetrieveRequest.struct_class = Types::AgenticRetrieveRequest

    AgenticRetrieveRequestMessagesList.member = Shapes::ShapeRef.new(shape: Message)

    AgenticRetrieveResponse.add_member(:retrieved_context, Shapes::ShapeRef.new(shape: RetrievedContextList, required: true, location_name: "retrievedContext"))
    AgenticRetrieveResponse.add_member(:answer, Shapes::ShapeRef.new(shape: Answer, location_name: "answer"))
    AgenticRetrieveResponse.add_member(:citations, Shapes::ShapeRef.new(shape: CitationList, location_name: "citations"))
    AgenticRetrieveResponse.add_member(:authorization_required, Shapes::ShapeRef.new(shape: AuthorizationRequired, location_name: "authorizationRequired"))
    AgenticRetrieveResponse.struct_class = Types::AgenticRetrieveResponse

    AgenticRetrieveResponseEvent.add_member(:text, Shapes::ShapeRef.new(shape: Answer, required: true, location_name: "text"))
    AgenticRetrieveResponseEvent.struct_class = Types::AgenticRetrieveResponseEvent

    AgenticRetrieveResultEvent.add_member(:retrieved_context, Shapes::ShapeRef.new(shape: RetrievedContextList, required: true, location_name: "retrievedContext"))
    AgenticRetrieveResultEvent.add_member(:answer, Shapes::ShapeRef.new(shape: Answer, location_name: "answer"))
    AgenticRetrieveResultEvent.add_member(:citations, Shapes::ShapeRef.new(shape: CitationList, location_name: "citations"))
    AgenticRetrieveResultEvent.struct_class = Types::AgenticRetrieveResultEvent

    AgenticRetrieveSourceRetriever.add_member(:identifier, Shapes::ShapeRef.new(shape: SourceRetrieverId, required: true, location_name: "identifier"))
    AgenticRetrieveSourceRetriever.struct_class = Types::AgenticRetrieveSourceRetriever

    AgenticRetrieveSourceRetrieverList.member = Shapes::ShapeRef.new(shape: AgenticRetrieveSourceRetriever)

    AgenticRetrieveStreamOutput.add_member(:trace_event, Shapes::ShapeRef.new(shape: AgenticRetrieveTraceEvent, event: true, location_name: "traceEvent"))
    AgenticRetrieveStreamOutput.add_member(:response_event, Shapes::ShapeRef.new(shape: AgenticRetrieveResponseEvent, event: true, location_name: "responseEvent"))
    AgenticRetrieveStreamOutput.add_member(:result, Shapes::ShapeRef.new(shape: AgenticRetrieveResultEvent, event: true, location_name: "result"))
    AgenticRetrieveStreamOutput.add_member(:access_denied_exception, Shapes::ShapeRef.new(shape: AccessDeniedException, location_name: "accessDeniedException"))
    AgenticRetrieveStreamOutput.add_member(:resource_not_found_exception, Shapes::ShapeRef.new(shape: ResourceNotFoundException, location_name: "resourceNotFoundException"))
    AgenticRetrieveStreamOutput.add_member(:internal_server_exception, Shapes::ShapeRef.new(shape: InternalServerException, location_name: "internalServerException"))
    AgenticRetrieveStreamOutput.struct_class = Types::AgenticRetrieveStreamOutput

    AgenticRetrieveStreamRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    AgenticRetrieveStreamRequest.add_member(:messages, Shapes::ShapeRef.new(shape: AgenticRetrieveStreamRequestMessagesList, required: true, location_name: "messages"))
    AgenticRetrieveStreamRequest.add_member(:session_id, Shapes::ShapeRef.new(shape: SessionId, location_name: "sessionId"))
    AgenticRetrieveStreamRequest.add_member(:analysis_configuration, Shapes::ShapeRef.new(shape: AnalysisConfiguration, location_name: "analysisConfiguration"))
    AgenticRetrieveStreamRequest.add_member(:retrieval_configuration, Shapes::ShapeRef.new(shape: StreamRetrievalConfiguration, location_name: "retrievalConfiguration"))
    AgenticRetrieveStreamRequest.struct_class = Types::AgenticRetrieveStreamRequest

    AgenticRetrieveStreamRequestMessagesList.member = Shapes::ShapeRef.new(shape: Message)

    AgenticRetrieveStreamResponse.add_member(:stream, Shapes::ShapeRef.new(shape: AgenticRetrieveStreamOutput, required: true, eventstream: true, location_name: "stream"))
    AgenticRetrieveStreamResponse.struct_class = Types::AgenticRetrieveStreamResponse

    AgenticRetrieveTraceEvent.add_member(:id, Shapes::ShapeRef.new(shape: TraceEventId, required: true, location_name: "id"))
    AgenticRetrieveTraceEvent.add_member(:occurred_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "occurredAt"))
    AgenticRetrieveTraceEvent.add_member(:attributes, Shapes::ShapeRef.new(shape: AgenticRetrieveTraceEventAttributes, required: true, location_name: "attributes"))
    AgenticRetrieveTraceEvent.struct_class = Types::AgenticRetrieveTraceEvent

    AgenticRetrieveTraceEventAttributes.add_member(:step, Shapes::ShapeRef.new(shape: AgenticRetrieveStep, required: true, location_name: "step"))
    AgenticRetrieveTraceEventAttributes.add_member(:status, Shapes::ShapeRef.new(shape: AgenticRetrieveStepStatus, required: true, location_name: "status"))
    AgenticRetrieveTraceEventAttributes.add_member(:message, Shapes::ShapeRef.new(shape: TraceMessage, required: true, location_name: "message"))
    AgenticRetrieveTraceEventAttributes.add_member(:actions, Shapes::ShapeRef.new(shape: AgenticRetrieveActionList, location_name: "actions"))
    AgenticRetrieveTraceEventAttributes.add_member(:warnings, Shapes::ShapeRef.new(shape: AgenticRetrieveWarningList, location_name: "warnings"))
    AgenticRetrieveTraceEventAttributes.add_member(:failures, Shapes::ShapeRef.new(shape: AgenticRetrieveFailureList, location_name: "failures"))
    AgenticRetrieveTraceEventAttributes.struct_class = Types::AgenticRetrieveTraceEventAttributes

    AgenticRetrieveWarning.add_member(:message, Shapes::ShapeRef.new(shape: TraceMessage, required: true, location_name: "message"))
    AgenticRetrieveWarning.struct_class = Types::AgenticRetrieveWarning

    AgenticRetrieveWarningList.member = Shapes::ShapeRef.new(shape: AgenticRetrieveWarning)

    AnalysisConfiguration.add_member(:emit_trace, Shapes::ShapeRef.new(shape: EmitTrace, location_name: "emitTrace"))
    AnalysisConfiguration.struct_class = Types::AnalysisConfiguration

    AnyValue.add_member(:string_value, Shapes::ShapeRef.new(shape: MetadataStringValue, location_name: "stringValue"))
    AnyValue.add_member(:int_value, Shapes::ShapeRef.new(shape: Integer, location_name: "intValue"))
    AnyValue.add_member(:long_value, Shapes::ShapeRef.new(shape: Long, location_name: "longValue"))
    AnyValue.add_member(:bool_value, Shapes::ShapeRef.new(shape: Boolean, location_name: "boolValue"))
    AnyValue.add_member(:float_value, Shapes::ShapeRef.new(shape: Float, location_name: "floatValue"))
    AnyValue.add_member(:double_value, Shapes::ShapeRef.new(shape: Double, location_name: "doubleValue"))
    AnyValue.add_member(:string_list_value, Shapes::ShapeRef.new(shape: StringListPropertyValue, location_name: "stringListValue"))
    AnyValue.add_member(:int_list_value, Shapes::ShapeRef.new(shape: IntListPropertyValue, location_name: "intListValue"))
    AnyValue.add_member(:long_list_value, Shapes::ShapeRef.new(shape: LongListPropertyValue, location_name: "longListValue"))
    AnyValue.add_member(:float_list_value, Shapes::ShapeRef.new(shape: FloatListPropertyValue, location_name: "floatListValue"))
    AnyValue.add_member(:double_list_value, Shapes::ShapeRef.new(shape: DoubleListPropertyValue, location_name: "doubleListValue"))
    AnyValue.add_member(:bool_list_value, Shapes::ShapeRef.new(shape: BoolListPropertyValue, location_name: "boolListValue"))
    AnyValue.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AnyValue.add_member_subclass(:string_value, Types::AnyValue::StringValue)
    AnyValue.add_member_subclass(:int_value, Types::AnyValue::IntValue)
    AnyValue.add_member_subclass(:long_value, Types::AnyValue::LongValue)
    AnyValue.add_member_subclass(:bool_value, Types::AnyValue::BoolValue)
    AnyValue.add_member_subclass(:float_value, Types::AnyValue::FloatValue)
    AnyValue.add_member_subclass(:double_value, Types::AnyValue::DoubleValue)
    AnyValue.add_member_subclass(:string_list_value, Types::AnyValue::StringListValue)
    AnyValue.add_member_subclass(:int_list_value, Types::AnyValue::IntListValue)
    AnyValue.add_member_subclass(:long_list_value, Types::AnyValue::LongListValue)
    AnyValue.add_member_subclass(:float_list_value, Types::AnyValue::FloatListValue)
    AnyValue.add_member_subclass(:double_list_value, Types::AnyValue::DoubleListValue)
    AnyValue.add_member_subclass(:bool_list_value, Types::AnyValue::BoolListValue)
    AnyValue.add_member_subclass(:unknown, Types::AnyValue::Unknown)
    AnyValue.struct_class = Types::AnyValue

    AssociateCurationPolicyRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    AssociateCurationPolicyRequest.add_member(:curation_policy_id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "curationPolicyId"))
    AssociateCurationPolicyRequest.struct_class = Types::AssociateCurationPolicyRequest

    AssociateCurationPolicyResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    AssociateCurationPolicyResponse.add_member(:curation_policy_id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "curationPolicyId"))
    AssociateCurationPolicyResponse.struct_class = Types::AssociateCurationPolicyResponse

    AuthorizationRequired.add_member(:authorization_url, Shapes::ShapeRef.new(shape: AuthorizationUrl, required: true, location_name: "authorizationUrl"))
    AuthorizationRequired.add_member(:message, Shapes::ShapeRef.new(shape: AuthorizationMessage, location_name: "message"))
    AuthorizationRequired.struct_class = Types::AuthorizationRequired

    BoolListPropertyValue.member = Shapes::ShapeRef.new(shape: Boolean)

    CancelOntologyInductionRequest.add_member(:ontology_induction_id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, required: true, location_name: "ontologyInductionId"))
    CancelOntologyInductionRequest.struct_class = Types::CancelOntologyInductionRequest

    CancelOntologyInductionResponse.add_member(:id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, required: true, location_name: "id"))
    CancelOntologyInductionResponse.add_member(:arn, Shapes::ShapeRef.new(shape: OntologyInductionArn, required: true, location_name: "arn"))
    CancelOntologyInductionResponse.add_member(:status, Shapes::ShapeRef.new(shape: OntologyInductionStatus, required: true, location_name: "status"))
    CancelOntologyInductionResponse.struct_class = Types::CancelOntologyInductionResponse

    CancelTaskRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    CancelTaskRequest.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    CancelTaskRequest.struct_class = Types::CancelTaskRequest

    CancelTaskResponse.add_member(:id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "id"))
    CancelTaskResponse.add_member(:arn, Shapes::ShapeRef.new(shape: TaskArn, required: true, location_name: "arn"))
    CancelTaskResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    CancelTaskResponse.add_member(:type, Shapes::ShapeRef.new(shape: TaskType, required: true, location_name: "type"))
    CancelTaskResponse.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, required: true, location_name: "status"))
    CancelTaskResponse.add_member(:description, Shapes::ShapeRef.new(shape: TaskDescription, location_name: "description"))
    CancelTaskResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CancelTaskResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CancelTaskResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: TaskStatusReasonCode, location_name: "statusReasonCode"))
    CancelTaskResponse.add_member(:status_message, Shapes::ShapeRef.new(shape: TaskStatusMessage, location_name: "statusMessage"))
    CancelTaskResponse.add_member(:statistics, Shapes::ShapeRef.new(shape: TaskStatistics, location_name: "statistics"))
    CancelTaskResponse.add_member(:input_configuration, Shapes::ShapeRef.new(shape: TaskInputConfigurationSummary, required: true, location_name: "inputConfiguration"))
    CancelTaskResponse.add_member(:outputs, Shapes::ShapeRef.new(shape: TaskOutputList, location_name: "outputs"))
    CancelTaskResponse.struct_class = Types::CancelTaskResponse

    ChangeSetOperation.add_member(:put, Shapes::ShapeRef.new(shape: PutOperation, location_name: "put"))
    ChangeSetOperation.add_member(:update, Shapes::ShapeRef.new(shape: UpdateOperation, location_name: "update"))
    ChangeSetOperation.add_member(:delete, Shapes::ShapeRef.new(shape: DeleteOperation, location_name: "delete"))
    ChangeSetOperation.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ChangeSetOperation.add_member_subclass(:put, Types::ChangeSetOperation::Put)
    ChangeSetOperation.add_member_subclass(:update, Types::ChangeSetOperation::Update)
    ChangeSetOperation.add_member_subclass(:delete, Types::ChangeSetOperation::Delete)
    ChangeSetOperation.add_member_subclass(:unknown, Types::ChangeSetOperation::Unknown)
    ChangeSetOperation.struct_class = Types::ChangeSetOperation

    ChangeSetOperationList.member = Shapes::ShapeRef.new(shape: ChangeSetOperation)

    ChangeSetReference.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    ChangeSetReference.struct_class = Types::ChangeSetReference

    ChangeSetSummary.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    ChangeSetSummary.add_member(:status, Shapes::ShapeRef.new(shape: ChangeSetStatus, required: true, location_name: "status"))
    ChangeSetSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ChangeSetSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    ChangeSetSummary.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    ChangeSetSummary.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    ChangeSetSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    ChangeSetSummary.add_member(:id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "id"))
    ChangeSetSummary.struct_class = Types::ChangeSetSummary

    ChangeSetSummaryList.member = Shapes::ShapeRef.new(shape: ChangeSetSummary)

    Citation.add_member(:start_index, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "startIndex"))
    Citation.add_member(:end_index, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "endIndex"))
    Citation.add_member(:references, Shapes::ShapeRef.new(shape: ReferenceList, required: true, location_name: "references"))
    Citation.struct_class = Types::Citation

    CitationList.member = Shapes::ShapeRef.new(shape: Citation)

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, location_name: "resourceType"))
    ConflictException.struct_class = Types::ConflictException

    ConnectionFailure.add_member(:code, Shapes::ShapeRef.new(shape: ConnectionFailureCode, required: true, location_name: "code"))
    ConnectionFailure.add_member(:message, Shapes::ShapeRef.new(shape: FailureMessage, required: true, location_name: "message"))
    ConnectionFailure.struct_class = Types::ConnectionFailure

    ConnectionMapping.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionIdentifier, required: true, location_name: "connectionId"))
    ConnectionMapping.add_member(:ontology_mappings, Shapes::ShapeRef.new(shape: OntologyMappingList, required: true, location_name: "ontologyMappings"))
    ConnectionMapping.add_member(:data_filter, Shapes::ShapeRef.new(shape: DataFilter, location_name: "dataFilter"))
    ConnectionMapping.add_member(:extraction_depth, Shapes::ShapeRef.new(shape: ExtractionDepth, location_name: "extractionDepth"))
    ConnectionMapping.add_member(:path_segments, Shapes::ShapeRef.new(shape: PathSegmentList, location_name: "pathSegments"))
    ConnectionMapping.add_member(:type, Shapes::ShapeRef.new(shape: ConnectionType, location_name: "type"))
    ConnectionMapping.struct_class = Types::ConnectionMapping

    ConnectionMappingList.member = Shapes::ShapeRef.new(shape: ConnectionMapping)

    ConnectionSummary.add_member(:id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location_name: "id"))
    ConnectionSummary.add_member(:arn, Shapes::ShapeRef.new(shape: ConnectionArnString, location_name: "arn"))
    ConnectionSummary.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "name"))
    ConnectionSummary.add_member(:type, Shapes::ShapeRef.new(shape: ConnectionType, location_name: "type"))
    ConnectionSummary.add_member(:status, Shapes::ShapeRef.new(shape: ConnectionStatus, location_name: "status"))
    ConnectionSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    ConnectionSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    ConnectionSummary.add_member(:data_source, Shapes::ShapeRef.new(shape: DataSourceReference, location_name: "dataSource"))
    ConnectionSummary.add_member(:scope, Shapes::ShapeRef.new(shape: DataSourceScope, location_name: "scope"))
    ConnectionSummary.struct_class = Types::ConnectionSummary

    ConnectionSummaryList.member = Shapes::ShapeRef.new(shape: ConnectionSummary)

    CreateAgentContextRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateAgentContextRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "name"))
    CreateAgentContextRequest.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    CreateAgentContextRequest.add_member(:connection_mappings, Shapes::ShapeRef.new(shape: ConnectionMappingList, required: true, location_name: "connectionMappings"))
    CreateAgentContextRequest.add_member(:trace_analysis_config, Shapes::ShapeRef.new(shape: TraceAnalysisConfig, location_name: "traceAnalysisConfig"))
    CreateAgentContextRequest.add_member(:workforce_sign_in_config, Shapes::ShapeRef.new(shape: WorkforceSignInConfig, location_name: "workforceSignInConfig"))
    CreateAgentContextRequest.add_member(:entity_resolution_config, Shapes::ShapeRef.new(shape: EntityResolutionConfig, location_name: "entityResolutionConfig"))
    CreateAgentContextRequest.add_member(:trusted_identity_sources, Shapes::ShapeRef.new(shape: TrustedIdentitySourceList, location_name: "trustedIdentitySources"))
    CreateAgentContextRequest.add_member(:tags, Shapes::ShapeRef.new(shape: CreateAgentContextRequestTagsMap, location_name: "tags"))
    CreateAgentContextRequest.add_member(:curation_policy_ids, Shapes::ShapeRef.new(shape: CurationPolicyIdentifierList, location_name: "curationPolicyIds"))
    CreateAgentContextRequest.struct_class = Types::CreateAgentContextRequest

    CreateAgentContextRequestTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    CreateAgentContextRequestTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    CreateAgentContextResponse.add_member(:id, Shapes::ShapeRef.new(shape: AgentContextId, required: true, location_name: "id"))
    CreateAgentContextResponse.add_member(:arn, Shapes::ShapeRef.new(shape: AgentContextArnString, required: true, location_name: "arn"))
    CreateAgentContextResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    CreateAgentContextResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    CreateAgentContextResponse.add_member(:status, Shapes::ShapeRef.new(shape: AgentContextStatus, required: true, location_name: "status"))
    CreateAgentContextResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CreateAgentContextResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CreateAgentContextResponse.add_member(:connection_mappings, Shapes::ShapeRef.new(shape: ConnectionMappingList, location_name: "connectionMappings"))
    CreateAgentContextResponse.add_member(:encryption_config, Shapes::ShapeRef.new(shape: EncryptionConfig, required: true, location_name: "encryptionConfig"))
    CreateAgentContextResponse.add_member(:trace_analysis_config, Shapes::ShapeRef.new(shape: TraceAnalysisConfig, location_name: "traceAnalysisConfig"))
    CreateAgentContextResponse.add_member(:workforce_sign_in_config, Shapes::ShapeRef.new(shape: WorkforceSignInConfig, location_name: "workforceSignInConfig"))
    CreateAgentContextResponse.add_member(:entity_resolution_config, Shapes::ShapeRef.new(shape: EntityResolutionConfig, location_name: "entityResolutionConfig"))
    CreateAgentContextResponse.add_member(:mcp_server_url, Shapes::ShapeRef.new(shape: McpServerUrl, location_name: "mcpServerUrl"))
    CreateAgentContextResponse.add_member(:trusted_identity_sources, Shapes::ShapeRef.new(shape: TrustedIdentitySourceList, location_name: "trustedIdentitySources"))
    CreateAgentContextResponse.struct_class = Types::CreateAgentContextResponse

    CreateChangeSetRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateChangeSetRequest.add_member(:access_control_config, Shapes::ShapeRef.new(shape: AccessControlConfig, location_name: "accessControlConfig"))
    CreateChangeSetRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    CreateChangeSetRequest.add_member(:operations, Shapes::ShapeRef.new(shape: ChangeSetOperationList, required: true, location_name: "operations"))
    CreateChangeSetRequest.struct_class = Types::CreateChangeSetRequest

    CreateChangeSetResponse.add_member(:status, Shapes::ShapeRef.new(shape: ChangeSetStatus, required: true, location_name: "status"))
    CreateChangeSetResponse.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    CreateChangeSetResponse.add_member(:id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "id"))
    CreateChangeSetResponse.struct_class = Types::CreateChangeSetResponse

    CreateConnectionRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateConnectionRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    CreateConnectionRequest.add_member(:data_source, Shapes::ShapeRef.new(shape: DataSourceReference, required: true, location_name: "dataSource"))
    CreateConnectionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: DataSourceScope, location_name: "scope"))
    CreateConnectionRequest.add_member(:access_config, Shapes::ShapeRef.new(shape: AccessConfig, location_name: "accessConfig"))
    CreateConnectionRequest.add_member(:sync_schedule, Shapes::ShapeRef.new(shape: SyncSchedule, location_name: "syncSchedule"))
    CreateConnectionRequest.add_member(:ingestion_config, Shapes::ShapeRef.new(shape: IngestionConfig, required: true, location_name: "ingestionConfig"))
    CreateConnectionRequest.add_member(:glue_connection_mappings, Shapes::ShapeRef.new(shape: GlueConnectionMappingList, location_name: "glueConnectionMappings"))
    CreateConnectionRequest.add_member(:publish, Shapes::ShapeRef.new(shape: Boolean, location_name: "publish"))
    CreateConnectionRequest.add_member(:acknowledgements, Shapes::ShapeRef.new(shape: AcknowledgementList, location_name: "acknowledgements"))
    CreateConnectionRequest.add_member(:tags, Shapes::ShapeRef.new(shape: CreateConnectionRequestTagsMap, location_name: "tags"))
    CreateConnectionRequest.struct_class = Types::CreateConnectionRequest

    CreateConnectionRequestTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    CreateConnectionRequestTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    CreateConnectionResponse.add_member(:id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location_name: "id"))
    CreateConnectionResponse.add_member(:arn, Shapes::ShapeRef.new(shape: ConnectionArnString, required: true, location_name: "arn"))
    CreateConnectionResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    CreateConnectionResponse.add_member(:data_source, Shapes::ShapeRef.new(shape: DataSourceReference, required: true, location_name: "dataSource"))
    CreateConnectionResponse.add_member(:scope, Shapes::ShapeRef.new(shape: DataSourceScope, location_name: "scope"))
    CreateConnectionResponse.add_member(:access_config, Shapes::ShapeRef.new(shape: AccessConfig, location_name: "accessConfig"))
    CreateConnectionResponse.add_member(:sync_schedule, Shapes::ShapeRef.new(shape: SyncSchedule, location_name: "syncSchedule"))
    CreateConnectionResponse.add_member(:ingestion_config, Shapes::ShapeRef.new(shape: IngestionConfig, location_name: "ingestionConfig"))
    CreateConnectionResponse.add_member(:glue_connection_mappings, Shapes::ShapeRef.new(shape: GlueConnectionMappingList, location_name: "glueConnectionMappings"))
    CreateConnectionResponse.add_member(:status, Shapes::ShapeRef.new(shape: ConnectionStatus, required: true, location_name: "status"))
    CreateConnectionResponse.add_member(:failure, Shapes::ShapeRef.new(shape: ConnectionFailure, location_name: "failure"))
    CreateConnectionResponse.add_member(:sub_status, Shapes::ShapeRef.new(shape: ResourceSubStatus, location_name: "subStatus"))
    CreateConnectionResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CreateConnectionResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CreateConnectionResponse.struct_class = Types::CreateConnectionResponse

    CreateCurationPolicyRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateCurationPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    CreateCurationPolicyRequest.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    CreateCurationPolicyRequest.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyText, required: true, location_name: "policyDocument"))
    CreateCurationPolicyRequest.add_member(:auto_reject_after_seconds, Shapes::ShapeRef.new(shape: AutoRejectAfterSeconds, location_name: "autoRejectAfterSeconds"))
    CreateCurationPolicyRequest.add_member(:tags, Shapes::ShapeRef.new(shape: CreateCurationPolicyRequestTagsMap, location_name: "tags"))
    CreateCurationPolicyRequest.struct_class = Types::CreateCurationPolicyRequest

    CreateCurationPolicyRequestTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    CreateCurationPolicyRequestTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    CreateCurationPolicyResponse.add_member(:id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "id"))
    CreateCurationPolicyResponse.add_member(:arn, Shapes::ShapeRef.new(shape: CurationPolicyArnString, required: true, location_name: "arn"))
    CreateCurationPolicyResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    CreateCurationPolicyResponse.add_member(:last_published_version, Shapes::ShapeRef.new(shape: CurationPolicyVersionString, location_name: "lastPublishedVersion"))
    CreateCurationPolicyResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationPolicyRevision, required: true, location_name: "revisionId"))
    CreateCurationPolicyResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CreateCurationPolicyResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CreateCurationPolicyResponse.add_member(:auto_reject_after_seconds, Shapes::ShapeRef.new(shape: AutoRejectAfterSeconds, location_name: "autoRejectAfterSeconds"))
    CreateCurationPolicyResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    CreateCurationPolicyResponse.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyText, required: true, location_name: "policyDocument"))
    CreateCurationPolicyResponse.add_member(:status, Shapes::ShapeRef.new(shape: CurationPolicyStatus, required: true, location_name: "status"))
    CreateCurationPolicyResponse.struct_class = Types::CreateCurationPolicyResponse

    CreateCurationPolicyVersionRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateCurationPolicyVersionRequest.add_member(:curation_policy_id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "curationPolicyId"))
    CreateCurationPolicyVersionRequest.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationPolicyRevision, required: true, location_name: "revisionId"))
    CreateCurationPolicyVersionRequest.struct_class = Types::CreateCurationPolicyVersionRequest

    CreateCurationPolicyVersionResponse.add_member(:id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "id"))
    CreateCurationPolicyVersionResponse.add_member(:arn, Shapes::ShapeRef.new(shape: CurationPolicyArnString, required: true, location_name: "arn"))
    CreateCurationPolicyVersionResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    CreateCurationPolicyVersionResponse.add_member(:last_published_version, Shapes::ShapeRef.new(shape: CurationPolicyVersionString, location_name: "lastPublishedVersion"))
    CreateCurationPolicyVersionResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationPolicyRevision, required: true, location_name: "revisionId"))
    CreateCurationPolicyVersionResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CreateCurationPolicyVersionResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CreateCurationPolicyVersionResponse.add_member(:auto_reject_after_seconds, Shapes::ShapeRef.new(shape: AutoRejectAfterSeconds, location_name: "autoRejectAfterSeconds"))
    CreateCurationPolicyVersionResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    CreateCurationPolicyVersionResponse.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyText, required: true, location_name: "policyDocument"))
    CreateCurationPolicyVersionResponse.add_member(:status, Shapes::ShapeRef.new(shape: CurationPolicyStatus, required: true, location_name: "status"))
    CreateCurationPolicyVersionResponse.struct_class = Types::CreateCurationPolicyVersionResponse

    CreateOntologyRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateOntologyRequest.add_member(:name, Shapes::ShapeRef.new(shape: OntologyName, required: true, location_name: "name"))
    CreateOntologyRequest.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    CreateOntologyRequest.add_member(:source_format, Shapes::ShapeRef.new(shape: OntologySourceFormat, required: true, location_name: "sourceFormat"))
    CreateOntologyRequest.add_member(:source, Shapes::ShapeRef.new(shape: OntologySource, required: true, location_name: "source"))
    CreateOntologyRequest.add_member(:tags, Shapes::ShapeRef.new(shape: CreateOntologyRequestTagsMap, location_name: "tags"))
    CreateOntologyRequest.struct_class = Types::CreateOntologyRequest

    CreateOntologyRequestTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    CreateOntologyRequestTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    CreateOntologyResponse.add_member(:id, Shapes::ShapeRef.new(shape: OntologyIdentifier, required: true, location_name: "id"))
    CreateOntologyResponse.add_member(:arn, Shapes::ShapeRef.new(shape: OntologyArn, required: true, location_name: "arn"))
    CreateOntologyResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CreateOntologyResponse.add_member(:name, Shapes::ShapeRef.new(shape: OntologyName, location_name: "name"))
    CreateOntologyResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    CreateOntologyResponse.add_member(:version, Shapes::ShapeRef.new(shape: OntologyVersionString, location_name: "version"))
    CreateOntologyResponse.add_member(:validation_issues, Shapes::ShapeRef.new(shape: OntologyValidationIssues, location_name: "validationIssues"))
    CreateOntologyResponse.struct_class = Types::CreateOntologyResponse

    CurationPolicyIdentifierList.member = Shapes::ShapeRef.new(shape: CurationPolicyIdentifier)

    CurationPolicySummary.add_member(:id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "id"))
    CurationPolicySummary.add_member(:arn, Shapes::ShapeRef.new(shape: CurationPolicyArnString, required: true, location_name: "arn"))
    CurationPolicySummary.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    CurationPolicySummary.add_member(:last_published_version, Shapes::ShapeRef.new(shape: CurationPolicyVersionString, location_name: "lastPublishedVersion"))
    CurationPolicySummary.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationPolicyRevision, required: true, location_name: "revisionId"))
    CurationPolicySummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CurationPolicySummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CurationPolicySummary.add_member(:auto_reject_after_seconds, Shapes::ShapeRef.new(shape: AutoRejectAfterSeconds, location_name: "autoRejectAfterSeconds"))
    CurationPolicySummary.add_member(:status, Shapes::ShapeRef.new(shape: CurationPolicyStatus, required: true, location_name: "status"))
    CurationPolicySummary.struct_class = Types::CurationPolicySummary

    CurationPolicySummaryList.member = Shapes::ShapeRef.new(shape: CurationPolicySummary)

    CurationProposalSummary.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    CurationProposalSummary.add_member(:title, Shapes::ShapeRef.new(shape: CurationProposalSummaryTitleString, location_name: "title"))
    CurationProposalSummary.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    CurationProposalSummary.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationProposalRevision, required: true, location_name: "revisionId"))
    CurationProposalSummary.add_member(:status, Shapes::ShapeRef.new(shape: CurationProposalStatus, required: true, location_name: "status"))
    CurationProposalSummary.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: StatusReasonCode, location_name: "statusReasonCode"))
    CurationProposalSummary.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    CurationProposalSummary.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    CurationProposalSummary.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    CurationProposalSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    CurationProposalSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    CurationProposalSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    CurationProposalSummary.add_member(:id, Shapes::ShapeRef.new(shape: CurationProposalId, required: true, location_name: "id"))
    CurationProposalSummary.struct_class = Types::CurationProposalSummary

    CurationProposalSummaryList.member = Shapes::ShapeRef.new(shape: CurationProposalSummary)

    DataFilter.add_member(:filters, Shapes::ShapeRef.new(shape: FilterList, location_name: "filters"))
    DataFilter.struct_class = Types::DataFilter

    DataSourceLocation.add_member(:arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "arn"))
    DataSourceLocation.struct_class = Types::DataSourceLocation

    DataSourceReference.add_member(:type, Shapes::ShapeRef.new(shape: ConnectionType, required: true, location_name: "type"))
    DataSourceReference.add_member(:location, Shapes::ShapeRef.new(shape: DataSourceLocation, required: true, location_name: "location"))
    DataSourceReference.struct_class = Types::DataSourceReference

    DataSourceScope.add_member(:selectors, Shapes::ShapeRef.new(shape: ResourceSelectorList, location_name: "selectors"))
    DataSourceScope.struct_class = Types::DataSourceScope

    DeleteAgentContextRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    DeleteAgentContextRequest.struct_class = Types::DeleteAgentContextRequest

    DeleteAgentContextResponse.struct_class = Types::DeleteAgentContextResponse

    DeleteConnectionRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionIdentifier, required: true, location_name: "connectionId"))
    DeleteConnectionRequest.add_member(:deletion_mode, Shapes::ShapeRef.new(shape: DeletionMode, location_name: "deletionMode"))
    DeleteConnectionRequest.struct_class = Types::DeleteConnectionRequest

    DeleteConnectionResponse.struct_class = Types::DeleteConnectionResponse

    DeleteCurationPolicyRequest.add_member(:curation_policy_id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "curationPolicyId"))
    DeleteCurationPolicyRequest.struct_class = Types::DeleteCurationPolicyRequest

    DeleteCurationPolicyResponse.struct_class = Types::DeleteCurationPolicyResponse

    DeleteOntologyInductionRequest.add_member(:ontology_induction_id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, required: true, location_name: "ontologyInductionId"))
    DeleteOntologyInductionRequest.struct_class = Types::DeleteOntologyInductionRequest

    DeleteOntologyInductionResponse.struct_class = Types::DeleteOntologyInductionResponse

    DeleteOntologyRequest.add_member(:ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, required: true, location_name: "ontologyId"))
    DeleteOntologyRequest.struct_class = Types::DeleteOntologyRequest

    DeleteOntologyResponse.struct_class = Types::DeleteOntologyResponse

    DeleteOperation.add_member(:entity, Shapes::ShapeRef.new(shape: Entity, required: true, location_name: "entity"))
    DeleteOperation.add_member(:properties, Shapes::ShapeRef.new(shape: Metadata, location_name: "properties"))
    DeleteOperation.struct_class = Types::DeleteOperation

    DeleteResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourcePolicyResourceArn, required: true, location_name: "resourceArn"))
    DeleteResourcePolicyRequest.add_member(:expected_revision_id, Shapes::ShapeRef.new(shape: RevisionId, location_name: "expectedRevisionId"))
    DeleteResourcePolicyRequest.struct_class = Types::DeleteResourcePolicyRequest

    DeleteResourcePolicyResponse.struct_class = Types::DeleteResourcePolicyResponse

    DisassociateCurationPolicyRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    DisassociateCurationPolicyRequest.add_member(:curation_policy_id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "curationPolicyId"))
    DisassociateCurationPolicyRequest.struct_class = Types::DisassociateCurationPolicyRequest

    DisassociateCurationPolicyResponse.struct_class = Types::DisassociateCurationPolicyResponse

    DoubleListPropertyValue.member = Shapes::ShapeRef.new(shape: Double)

    EdgeIdentifier.add_member(:from, Shapes::ShapeRef.new(shape: GenericNodeId, required: true, location_name: "from"))
    EdgeIdentifier.add_member(:to, Shapes::ShapeRef.new(shape: GenericNodeId, required: true, location_name: "to"))
    EdgeIdentifier.struct_class = Types::EdgeIdentifier

    EdgeTypeList.member = Shapes::ShapeRef.new(shape: EdgeTypeName)

    EncryptionConfig.add_member(:encryption_mode, Shapes::ShapeRef.new(shape: EncryptionMode, required: true, location_name: "encryptionMode"))
    EncryptionConfig.add_member(:key_arn, Shapes::ShapeRef.new(shape: ArnString, location_name: "keyArn"))
    EncryptionConfig.struct_class = Types::EncryptionConfig

    Entity.add_member(:node_id, Shapes::ShapeRef.new(shape: GenericNodeId, location_name: "nodeId"))
    Entity.add_member(:edge_id, Shapes::ShapeRef.new(shape: EdgeIdentifier, location_name: "edgeId"))
    Entity.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Entity.add_member_subclass(:node_id, Types::Entity::NodeId)
    Entity.add_member_subclass(:edge_id, Types::Entity::EdgeId)
    Entity.add_member_subclass(:unknown, Types::Entity::Unknown)
    Entity.struct_class = Types::Entity

    EntityResolutionConfig.add_member(:status, Shapes::ShapeRef.new(shape: EntityResolutionStatus, location_name: "status"))
    EntityResolutionConfig.struct_class = Types::EntityResolutionConfig

    ExecuteSqlRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    ExecuteSqlRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionIdentifier, required: true, location_name: "connectionId"))
    ExecuteSqlRequest.add_member(:query, Shapes::ShapeRef.new(shape: SqlDataQuery, required: true, location_name: "query"))
    ExecuteSqlRequest.struct_class = Types::ExecuteSqlRequest

    ExecuteSqlResponse.add_member(:column_metadata, Shapes::ShapeRef.new(shape: SqlColumnMetadataList, required: true, location_name: "columnMetadata"))
    ExecuteSqlResponse.add_member(:rows, Shapes::ShapeRef.new(shape: SqlRowList, required: true, location_name: "rows"))
    ExecuteSqlResponse.struct_class = Types::ExecuteSqlResponse

    Filter.add_member(:file_type, Shapes::ShapeRef.new(shape: FileType, location_name: "fileType"))
    Filter.add_member(:exclude_tags, Shapes::ShapeRef.new(shape: TagSet, location_name: "excludeTags"))
    Filter.add_member(:include_tags, Shapes::ShapeRef.new(shape: TagSet, location_name: "includeTags"))
    Filter.add_member(:updated_after, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAfter"))
    Filter.add_member(:created_after, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAfter"))
    Filter.add_member(:max_document_size_bytes, Shapes::ShapeRef.new(shape: FilterMaxDocumentSizeBytesLong, location_name: "maxDocumentSizeBytes"))
    Filter.struct_class = Types::Filter

    FilterAttribute.add_member(:key, Shapes::ShapeRef.new(shape: FilterAttributeKeyString, required: true, location_name: "key"))
    FilterAttribute.add_member(:value, Shapes::ShapeRef.new(shape: FilterValue, required: true, location_name: "value"))
    FilterAttribute.struct_class = Types::FilterAttribute

    FilterList.member = Shapes::ShapeRef.new(shape: Filter)

    FilterStringListValue.member = Shapes::ShapeRef.new(shape: EntityFilterValue)

    FilterValue.add_member(:string_value, Shapes::ShapeRef.new(shape: EntityFilterValue, location_name: "stringValue"))
    FilterValue.add_member(:number_value, Shapes::ShapeRef.new(shape: Double, location_name: "numberValue"))
    FilterValue.add_member(:boolean_value, Shapes::ShapeRef.new(shape: Boolean, location_name: "booleanValue"))
    FilterValue.add_member(:string_list_value, Shapes::ShapeRef.new(shape: FilterStringListValue, location_name: "stringListValue"))
    FilterValue.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FilterValue.add_member_subclass(:string_value, Types::FilterValue::StringValue)
    FilterValue.add_member_subclass(:number_value, Types::FilterValue::NumberValue)
    FilterValue.add_member_subclass(:boolean_value, Types::FilterValue::BooleanValue)
    FilterValue.add_member_subclass(:string_list_value, Types::FilterValue::StringListValue)
    FilterValue.add_member_subclass(:unknown, Types::FilterValue::Unknown)
    FilterValue.struct_class = Types::FilterValue

    FloatListPropertyValue.member = Shapes::ShapeRef.new(shape: Float)

    GetAgentContextRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    GetAgentContextRequest.struct_class = Types::GetAgentContextRequest

    GetAgentContextResponse.add_member(:id, Shapes::ShapeRef.new(shape: AgentContextId, required: true, location_name: "id"))
    GetAgentContextResponse.add_member(:arn, Shapes::ShapeRef.new(shape: AgentContextArnString, required: true, location_name: "arn"))
    GetAgentContextResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    GetAgentContextResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    GetAgentContextResponse.add_member(:status, Shapes::ShapeRef.new(shape: AgentContextStatus, required: true, location_name: "status"))
    GetAgentContextResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetAgentContextResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetAgentContextResponse.add_member(:connection_mappings, Shapes::ShapeRef.new(shape: ConnectionMappingList, location_name: "connectionMappings"))
    GetAgentContextResponse.add_member(:encryption_config, Shapes::ShapeRef.new(shape: EncryptionConfig, required: true, location_name: "encryptionConfig"))
    GetAgentContextResponse.add_member(:trace_analysis_config, Shapes::ShapeRef.new(shape: TraceAnalysisConfig, location_name: "traceAnalysisConfig"))
    GetAgentContextResponse.add_member(:workforce_sign_in_config, Shapes::ShapeRef.new(shape: WorkforceSignInConfig, location_name: "workforceSignInConfig"))
    GetAgentContextResponse.add_member(:entity_resolution_config, Shapes::ShapeRef.new(shape: EntityResolutionConfig, location_name: "entityResolutionConfig"))
    GetAgentContextResponse.add_member(:mcp_server_url, Shapes::ShapeRef.new(shape: McpServerUrl, location_name: "mcpServerUrl"))
    GetAgentContextResponse.add_member(:trusted_identity_sources, Shapes::ShapeRef.new(shape: TrustedIdentitySourceList, location_name: "trustedIdentitySources"))
    GetAgentContextResponse.struct_class = Types::GetAgentContextResponse

    GetChangeSetRequest.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    GetChangeSetRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    GetChangeSetRequest.struct_class = Types::GetChangeSetRequest

    GetChangeSetResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    GetChangeSetResponse.add_member(:status, Shapes::ShapeRef.new(shape: ChangeSetStatus, required: true, location_name: "status"))
    GetChangeSetResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetChangeSetResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetChangeSetResponse.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    GetChangeSetResponse.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    GetChangeSetResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    GetChangeSetResponse.add_member(:id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "id"))
    GetChangeSetResponse.add_member(:change_set_version, Shapes::ShapeRef.new(shape: ChangeSetVersionInteger, required: true, location_name: "changeSetVersion"))
    GetChangeSetResponse.add_member(:connection_arn, Shapes::ShapeRef.new(shape: ConnectionArn, location_name: "connectionArn"))
    GetChangeSetResponse.struct_class = Types::GetChangeSetResponse

    GetConnectionRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionIdentifier, required: true, location_name: "connectionId"))
    GetConnectionRequest.struct_class = Types::GetConnectionRequest

    GetConnectionResponse.add_member(:id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location_name: "id"))
    GetConnectionResponse.add_member(:arn, Shapes::ShapeRef.new(shape: ConnectionArnString, required: true, location_name: "arn"))
    GetConnectionResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    GetConnectionResponse.add_member(:data_source, Shapes::ShapeRef.new(shape: DataSourceReference, required: true, location_name: "dataSource"))
    GetConnectionResponse.add_member(:scope, Shapes::ShapeRef.new(shape: DataSourceScope, location_name: "scope"))
    GetConnectionResponse.add_member(:access_config, Shapes::ShapeRef.new(shape: AccessConfig, location_name: "accessConfig"))
    GetConnectionResponse.add_member(:sync_schedule, Shapes::ShapeRef.new(shape: SyncSchedule, location_name: "syncSchedule"))
    GetConnectionResponse.add_member(:ingestion_config, Shapes::ShapeRef.new(shape: IngestionConfig, location_name: "ingestionConfig"))
    GetConnectionResponse.add_member(:glue_connection_mappings, Shapes::ShapeRef.new(shape: GlueConnectionMappingList, location_name: "glueConnectionMappings"))
    GetConnectionResponse.add_member(:status, Shapes::ShapeRef.new(shape: ConnectionStatus, required: true, location_name: "status"))
    GetConnectionResponse.add_member(:failure, Shapes::ShapeRef.new(shape: ConnectionFailure, location_name: "failure"))
    GetConnectionResponse.add_member(:sub_status, Shapes::ShapeRef.new(shape: ResourceSubStatus, location_name: "subStatus"))
    GetConnectionResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetConnectionResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetConnectionResponse.struct_class = Types::GetConnectionResponse

    GetCurationPolicyRequest.add_member(:curation_policy_id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "curationPolicyId"))
    GetCurationPolicyRequest.add_member(:version, Shapes::ShapeRef.new(shape: CurationPolicyVersion, location_name: "version"))
    GetCurationPolicyRequest.struct_class = Types::GetCurationPolicyRequest

    GetCurationPolicyResponse.add_member(:id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "id"))
    GetCurationPolicyResponse.add_member(:arn, Shapes::ShapeRef.new(shape: CurationPolicyArnString, required: true, location_name: "arn"))
    GetCurationPolicyResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    GetCurationPolicyResponse.add_member(:last_published_version, Shapes::ShapeRef.new(shape: CurationPolicyVersionString, location_name: "lastPublishedVersion"))
    GetCurationPolicyResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationPolicyRevision, required: true, location_name: "revisionId"))
    GetCurationPolicyResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetCurationPolicyResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetCurationPolicyResponse.add_member(:auto_reject_after_seconds, Shapes::ShapeRef.new(shape: AutoRejectAfterSeconds, location_name: "autoRejectAfterSeconds"))
    GetCurationPolicyResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    GetCurationPolicyResponse.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyText, required: true, location_name: "policyDocument"))
    GetCurationPolicyResponse.add_member(:status, Shapes::ShapeRef.new(shape: CurationPolicyStatus, required: true, location_name: "status"))
    GetCurationPolicyResponse.struct_class = Types::GetCurationPolicyResponse

    GetCurationProposalRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    GetCurationProposalRequest.add_member(:curation_proposal_id, Shapes::ShapeRef.new(shape: CurationProposalId, required: true, location_name: "curationProposalId"))
    GetCurationProposalRequest.struct_class = Types::GetCurationProposalRequest

    GetCurationProposalResponse.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    GetCurationProposalResponse.add_member(:title, Shapes::ShapeRef.new(shape: GetCurationProposalResponseTitleString, location_name: "title"))
    GetCurationProposalResponse.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    GetCurationProposalResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationProposalRevision, required: true, location_name: "revisionId"))
    GetCurationProposalResponse.add_member(:status, Shapes::ShapeRef.new(shape: CurationProposalStatus, required: true, location_name: "status"))
    GetCurationProposalResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: StatusReasonCode, location_name: "statusReasonCode"))
    GetCurationProposalResponse.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    GetCurationProposalResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    GetCurationProposalResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    GetCurationProposalResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetCurationProposalResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetCurationProposalResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    GetCurationProposalResponse.add_member(:id, Shapes::ShapeRef.new(shape: CurationProposalId, required: true, location_name: "id"))
    GetCurationProposalResponse.add_member(:triggering_policies, Shapes::ShapeRef.new(shape: TriggeringPolicyList, location_name: "triggeringPolicies"))
    GetCurationProposalResponse.struct_class = Types::GetCurationProposalResponse

    GetOntologyInductionRequest.add_member(:ontology_induction_id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, required: true, location_name: "ontologyInductionId"))
    GetOntologyInductionRequest.struct_class = Types::GetOntologyInductionRequest

    GetOntologyInductionResponse.add_member(:id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, required: true, location_name: "id"))
    GetOntologyInductionResponse.add_member(:arn, Shapes::ShapeRef.new(shape: OntologyInductionArn, required: true, location_name: "arn"))
    GetOntologyInductionResponse.add_member(:status, Shapes::ShapeRef.new(shape: OntologyInductionStatus, required: true, location_name: "status"))
    GetOntologyInductionResponse.add_member(:failure, Shapes::ShapeRef.new(shape: OntologyInductionFailure, location_name: "failure"))
    GetOntologyInductionResponse.add_member(:ontology_name, Shapes::ShapeRef.new(shape: OntologyName, location_name: "ontologyName"))
    GetOntologyInductionResponse.add_member(:ontology_description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "ontologyDescription"))
    GetOntologyInductionResponse.add_member(:ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, location_name: "ontologyId"))
    GetOntologyInductionResponse.add_member(:ontology_arn, Shapes::ShapeRef.new(shape: OntologyArn, location_name: "ontologyArn"))
    GetOntologyInductionResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetOntologyInductionResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetOntologyInductionResponse.add_member(:seed_ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, location_name: "seedOntologyId"))
    GetOntologyInductionResponse.add_member(:prompt, Shapes::ShapeRef.new(shape: OntologyInductionPrompt, location_name: "prompt"))
    GetOntologyInductionResponse.add_member(:input_config, Shapes::ShapeRef.new(shape: OntologyInductionInputConfigSummary, location_name: "inputConfig"))
    GetOntologyInductionResponse.struct_class = Types::GetOntologyInductionResponse

    GetOntologyRequest.add_member(:ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, required: true, location_name: "ontologyId"))
    GetOntologyRequest.add_member(:version, Shapes::ShapeRef.new(shape: OntologyVersionString, location_name: "version"))
    GetOntologyRequest.add_member(:source_format, Shapes::ShapeRef.new(shape: OntologySourceFormat, location_name: "sourceFormat"))
    GetOntologyRequest.struct_class = Types::GetOntologyRequest

    GetOntologyResponse.add_member(:arn, Shapes::ShapeRef.new(shape: OntologyArn, required: true, location_name: "arn"))
    GetOntologyResponse.add_member(:version, Shapes::ShapeRef.new(shape: OntologyVersionString, required: true, location_name: "version"))
    GetOntologyResponse.add_member(:template, Shapes::ShapeRef.new(shape: OntologyTemplate, location_name: "template"))
    GetOntologyResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    GetOntologyResponse.add_member(:published_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "publishedAt"))
    GetOntologyResponse.add_member(:name, Shapes::ShapeRef.new(shape: OntologyName, location_name: "name"))
    GetOntologyResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    GetOntologyResponse.add_member(:derivation_version, Shapes::ShapeRef.new(shape: String, location_name: "derivationVersion"))
    GetOntologyResponse.add_member(:id, Shapes::ShapeRef.new(shape: OntologyIdentifier, required: true, location_name: "id"))
    GetOntologyResponse.add_member(:status, Shapes::ShapeRef.new(shape: OntologyStatus, required: true, location_name: "status"))
    GetOntologyResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetOntologyResponse.add_member(:ontology_induction_id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, location_name: "ontologyInductionId"))
    GetOntologyResponse.add_member(:source, Shapes::ShapeRef.new(shape: OntologySource, location_name: "source"))
    GetOntologyResponse.add_member(:source_format, Shapes::ShapeRef.new(shape: OntologySourceFormat, location_name: "sourceFormat"))
    GetOntologyResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: OntologyDraftRevision, location_name: "revisionId"))
    GetOntologyResponse.add_member(:validation_issues, Shapes::ShapeRef.new(shape: OntologyValidationIssues, location_name: "validationIssues"))
    GetOntologyResponse.struct_class = Types::GetOntologyResponse

    GetResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourcePolicyResourceArn, required: true, location_name: "resourceArn"))
    GetResourcePolicyRequest.struct_class = Types::GetResourcePolicyRequest

    GetResourcePolicyResponse.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourcePolicyResourceArn, required: true, location_name: "resourceArn"))
    GetResourcePolicyResponse.add_member(:policy, Shapes::ShapeRef.new(shape: ResourcePolicy, required: true, location_name: "policy", metadata: {"jsonvalue" => true}))
    GetResourcePolicyResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: RevisionId, required: true, location_name: "revisionId"))
    GetResourcePolicyResponse.struct_class = Types::GetResourcePolicyResponse

    GetTaskRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    GetTaskRequest.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    GetTaskRequest.struct_class = Types::GetTaskRequest

    GetTaskResponse.add_member(:id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "id"))
    GetTaskResponse.add_member(:arn, Shapes::ShapeRef.new(shape: TaskArn, required: true, location_name: "arn"))
    GetTaskResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    GetTaskResponse.add_member(:type, Shapes::ShapeRef.new(shape: TaskType, required: true, location_name: "type"))
    GetTaskResponse.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, required: true, location_name: "status"))
    GetTaskResponse.add_member(:description, Shapes::ShapeRef.new(shape: TaskDescription, location_name: "description"))
    GetTaskResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetTaskResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetTaskResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: TaskStatusReasonCode, location_name: "statusReasonCode"))
    GetTaskResponse.add_member(:status_message, Shapes::ShapeRef.new(shape: TaskStatusMessage, location_name: "statusMessage"))
    GetTaskResponse.add_member(:statistics, Shapes::ShapeRef.new(shape: TaskStatistics, location_name: "statistics"))
    GetTaskResponse.add_member(:input_configuration, Shapes::ShapeRef.new(shape: TaskInputConfigurationSummary, required: true, location_name: "inputConfiguration"))
    GetTaskResponse.add_member(:outputs, Shapes::ShapeRef.new(shape: TaskOutputList, location_name: "outputs"))
    GetTaskResponse.struct_class = Types::GetTaskResponse

    GlueConnectionMapping.add_member(:path, Shapes::ShapeRef.new(shape: GlueConnectionMappingPathList, required: true, location_name: "path"))
    GlueConnectionMapping.add_member(:glue_connection_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "glueConnectionArn"))
    GlueConnectionMapping.struct_class = Types::GlueConnectionMapping

    GlueConnectionMappingList.member = Shapes::ShapeRef.new(shape: GlueConnectionMapping)

    GlueConnectionMappingPathList.member = Shapes::ShapeRef.new(shape: PathSegment)

    IamRoleAccess.add_member(:role_arn, Shapes::ShapeRef.new(shape: RoleArn, required: true, location_name: "roleArn"))
    IamRoleAccess.struct_class = Types::IamRoleAccess

    ImportDataDictionaryTaskConfiguration.add_member(:documents, Shapes::ShapeRef.new(shape: InputDocumentList, required: true, location_name: "documents"))
    ImportDataDictionaryTaskConfiguration.struct_class = Types::ImportDataDictionaryTaskConfiguration

    ImportDataDictionaryTaskSummary.add_member(:documents, Shapes::ShapeRef.new(shape: TaskDocumentList, required: true, location_name: "documents"))
    ImportDataDictionaryTaskSummary.struct_class = Types::ImportDataDictionaryTaskSummary

    ImportOntologyTaskConfiguration.add_member(:ontologies, Shapes::ShapeRef.new(shape: OntologyReferenceList, required: true, location_name: "ontologies"))
    ImportOntologyTaskConfiguration.struct_class = Types::ImportOntologyTaskConfiguration

    ImportOntologyTaskSummary.add_member(:ontologies, Shapes::ShapeRef.new(shape: OntologyReferenceSummaryList, required: true, location_name: "ontologies"))
    ImportOntologyTaskSummary.struct_class = Types::ImportOntologyTaskSummary

    ImportVerifiedQueriesTaskConfiguration.add_member(:documents, Shapes::ShapeRef.new(shape: InputDocumentList, required: true, location_name: "documents"))
    ImportVerifiedQueriesTaskConfiguration.struct_class = Types::ImportVerifiedQueriesTaskConfiguration

    ImportVerifiedQueriesTaskSummary.add_member(:documents, Shapes::ShapeRef.new(shape: TaskDocumentList, required: true, location_name: "documents"))
    ImportVerifiedQueriesTaskSummary.struct_class = Types::ImportVerifiedQueriesTaskSummary

    IngestionConfig.add_member(:role_arn, Shapes::ShapeRef.new(shape: RoleArn, required: true, location_name: "roleArn"))
    IngestionConfig.struct_class = Types::IngestionConfig

    InputDocument.add_member(:name, Shapes::ShapeRef.new(shape: DocumentName, required: true, location_name: "name"))
    InputDocument.add_member(:content_type, Shapes::ShapeRef.new(shape: DocumentContentType, required: true, location_name: "contentType"))
    InputDocument.add_member(:content, Shapes::ShapeRef.new(shape: DocumentBytes, required: true, location_name: "content"))
    InputDocument.struct_class = Types::InputDocument

    InputDocumentList.member = Shapes::ShapeRef.new(shape: InputDocument)

    IntListPropertyValue.member = Shapes::ShapeRef.new(shape: Integer)

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    ListAgentContextsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListAgentContextsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAgentContextsRequest.struct_class = Types::ListAgentContextsRequest

    ListAgentContextsResponse.add_member(:items, Shapes::ShapeRef.new(shape: AgentContextSummaryList, required: true, location_name: "items"))
    ListAgentContextsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAgentContextsResponse.struct_class = Types::ListAgentContextsResponse

    ListChangeSetOperationsRequest.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    ListChangeSetOperationsRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    ListChangeSetOperationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListChangeSetOperationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListChangeSetOperationsRequest.struct_class = Types::ListChangeSetOperationsRequest

    ListChangeSetOperationsResponse.add_member(:items, Shapes::ShapeRef.new(shape: ChangeSetOperationList, required: true, location_name: "items"))
    ListChangeSetOperationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListChangeSetOperationsResponse.struct_class = Types::ListChangeSetOperationsResponse

    ListChangeSetsRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    ListChangeSetsRequest.add_member(:status, Shapes::ShapeRef.new(shape: ChangeSetStatus, required: true, location_name: "status"))
    ListChangeSetsRequest.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    ListChangeSetsRequest.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    ListChangeSetsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListChangeSetsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListChangeSetsRequest.struct_class = Types::ListChangeSetsRequest

    ListChangeSetsResponse.add_member(:items, Shapes::ShapeRef.new(shape: ChangeSetSummaryList, required: true, location_name: "items"))
    ListChangeSetsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListChangeSetsResponse.struct_class = Types::ListChangeSetsResponse

    ListConnectionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListConnectionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListConnectionsRequest.struct_class = Types::ListConnectionsRequest

    ListConnectionsResponse.add_member(:items, Shapes::ShapeRef.new(shape: ConnectionSummaryList, required: true, location_name: "items"))
    ListConnectionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListConnectionsResponse.struct_class = Types::ListConnectionsResponse

    ListCurationPoliciesRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, location_name: "agentContextId"))
    ListCurationPoliciesRequest.add_member(:status, Shapes::ShapeRef.new(shape: CurationPolicyStatusFilter, location_name: "status"))
    ListCurationPoliciesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListCurationPoliciesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCurationPoliciesRequest.struct_class = Types::ListCurationPoliciesRequest

    ListCurationPoliciesResponse.add_member(:items, Shapes::ShapeRef.new(shape: CurationPolicySummaryList, required: true, location_name: "items"))
    ListCurationPoliciesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCurationPoliciesResponse.struct_class = Types::ListCurationPoliciesResponse

    ListCurationProposalsRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    ListCurationProposalsRequest.add_member(:status, Shapes::ShapeRef.new(shape: CurationProposalStatus, required: true, location_name: "status"))
    ListCurationProposalsRequest.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    ListCurationProposalsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListCurationProposalsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCurationProposalsRequest.struct_class = Types::ListCurationProposalsRequest

    ListCurationProposalsResponse.add_member(:items, Shapes::ShapeRef.new(shape: CurationProposalSummaryList, required: true, location_name: "items"))
    ListCurationProposalsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCurationProposalsResponse.struct_class = Types::ListCurationProposalsResponse

    ListOntologiesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListOntologiesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListOntologiesRequest.struct_class = Types::ListOntologiesRequest

    ListOntologiesResponse.add_member(:items, Shapes::ShapeRef.new(shape: OntologySummaries, required: true, location_name: "items"))
    ListOntologiesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListOntologiesResponse.struct_class = Types::ListOntologiesResponse

    ListOntologyInductionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListOntologyInductionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListOntologyInductionsRequest.struct_class = Types::ListOntologyInductionsRequest

    ListOntologyInductionsResponse.add_member(:items, Shapes::ShapeRef.new(shape: OntologyInductionSummaries, required: true, location_name: "items"))
    ListOntologyInductionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListOntologyInductionsResponse.struct_class = Types::ListOntologyInductionsResponse

    ListTagsForResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location_name: "resourceArn"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    ListTasksRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    ListTasksRequest.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, location_name: "status"))
    ListTasksRequest.add_member(:type, Shapes::ShapeRef.new(shape: TaskType, location_name: "type"))
    ListTasksRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListTasksRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListTasksRequest.struct_class = Types::ListTasksRequest

    ListTasksResponse.add_member(:items, Shapes::ShapeRef.new(shape: TaskSummaryList, required: true, location_name: "items"))
    ListTasksResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListTasksResponse.struct_class = Types::ListTasksResponse

    LongListPropertyValue.member = Shapes::ShapeRef.new(shape: Long)

    Message.add_member(:role, Shapes::ShapeRef.new(shape: MessageRole, required: true, location_name: "role"))
    Message.add_member(:content, Shapes::ShapeRef.new(shape: MessageContent, required: true, location_name: "content"))
    Message.struct_class = Types::Message

    Metadata.key = Shapes::ShapeRef.new(shape: MetadataKey)
    Metadata.value = Shapes::ShapeRef.new(shape: AnyValue)

    NeighborNode.add_member(:node_id, Shapes::ShapeRef.new(shape: GenericNodeId, required: true, location_name: "nodeId"))
    NeighborNode.add_member(:properties, Shapes::ShapeRef.new(shape: Metadata, location_name: "properties"))
    NeighborNode.add_member(:depth, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "depth"))
    NeighborNode.add_member(:path_edges, Shapes::ShapeRef.new(shape: PathEdgesList, location_name: "pathEdges"))
    NeighborNode.struct_class = Types::NeighborNode

    NeighborNodeList.member = Shapes::ShapeRef.new(shape: NeighborNode)

    OntologyInductionDocument.add_member(:name, Shapes::ShapeRef.new(shape: OntologyInductionDocumentName, required: true, location_name: "name"))
    OntologyInductionDocument.add_member(:content_type, Shapes::ShapeRef.new(shape: OntologyInductionDocumentContentType, required: true, location_name: "contentType"))
    OntologyInductionDocument.add_member(:content, Shapes::ShapeRef.new(shape: OntologyInductionDocumentContent, required: true, location_name: "content"))
    OntologyInductionDocument.struct_class = Types::OntologyInductionDocument

    OntologyInductionDocumentSummaries.member = Shapes::ShapeRef.new(shape: OntologyInductionDocumentSummary)

    OntologyInductionDocumentSummary.add_member(:name, Shapes::ShapeRef.new(shape: OntologyInductionDocumentName, required: true, location_name: "name"))
    OntologyInductionDocumentSummary.add_member(:size_bytes, Shapes::ShapeRef.new(shape: Long, location_name: "sizeBytes"))
    OntologyInductionDocumentSummary.add_member(:content_type, Shapes::ShapeRef.new(shape: OntologyInductionDocumentContentType, location_name: "contentType"))
    OntologyInductionDocumentSummary.struct_class = Types::OntologyInductionDocumentSummary

    OntologyInductionDocuments.member = Shapes::ShapeRef.new(shape: OntologyInductionDocument)

    OntologyInductionFailure.add_member(:code, Shapes::ShapeRef.new(shape: OntologyInductionFailureCodeString, required: true, location_name: "code"))
    OntologyInductionFailure.add_member(:message, Shapes::ShapeRef.new(shape: OntologyInductionFailureMessage, required: true, location_name: "message"))
    OntologyInductionFailure.struct_class = Types::OntologyInductionFailure

    OntologyInductionInputConfig.add_member(:documents, Shapes::ShapeRef.new(shape: OntologyInductionDocuments, location_name: "documents"))
    OntologyInductionInputConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OntologyInductionInputConfig.add_member_subclass(:documents, Types::OntologyInductionInputConfig::Documents)
    OntologyInductionInputConfig.add_member_subclass(:unknown, Types::OntologyInductionInputConfig::Unknown)
    OntologyInductionInputConfig.struct_class = Types::OntologyInductionInputConfig

    OntologyInductionInputConfigSummary.add_member(:documents, Shapes::ShapeRef.new(shape: OntologyInductionDocumentSummaries, location_name: "documents"))
    OntologyInductionInputConfigSummary.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OntologyInductionInputConfigSummary.add_member_subclass(:documents, Types::OntologyInductionInputConfigSummary::Documents)
    OntologyInductionInputConfigSummary.add_member_subclass(:unknown, Types::OntologyInductionInputConfigSummary::Unknown)
    OntologyInductionInputConfigSummary.struct_class = Types::OntologyInductionInputConfigSummary

    OntologyInductionSummaries.member = Shapes::ShapeRef.new(shape: OntologyInductionSummary)

    OntologyInductionSummary.add_member(:id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, required: true, location_name: "id"))
    OntologyInductionSummary.add_member(:arn, Shapes::ShapeRef.new(shape: OntologyInductionArn, required: true, location_name: "arn"))
    OntologyInductionSummary.add_member(:ontology_name, Shapes::ShapeRef.new(shape: OntologyName, location_name: "ontologyName"))
    OntologyInductionSummary.add_member(:ontology_description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "ontologyDescription"))
    OntologyInductionSummary.add_member(:ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, location_name: "ontologyId"))
    OntologyInductionSummary.add_member(:ontology_arn, Shapes::ShapeRef.new(shape: OntologyArn, location_name: "ontologyArn"))
    OntologyInductionSummary.add_member(:status, Shapes::ShapeRef.new(shape: OntologyInductionStatus, required: true, location_name: "status"))
    OntologyInductionSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    OntologyInductionSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OntologyInductionSummary.struct_class = Types::OntologyInductionSummary

    OntologyMapping.add_member(:ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, required: true, location_name: "ontologyId"))
    OntologyMapping.struct_class = Types::OntologyMapping

    OntologyMappingList.member = Shapes::ShapeRef.new(shape: OntologyMapping)

    OntologyReference.add_member(:ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, required: true, location_name: "ontologyId"))
    OntologyReference.add_member(:ontology_version, Shapes::ShapeRef.new(shape: OntologyVersionString, location_name: "ontologyVersion"))
    OntologyReference.struct_class = Types::OntologyReference

    OntologyReferenceList.member = Shapes::ShapeRef.new(shape: OntologyReference)

    OntologyReferenceSummary.add_member(:ontology_arn, Shapes::ShapeRef.new(shape: OntologyArn, required: true, location_name: "ontologyArn"))
    OntologyReferenceSummary.add_member(:ontology_version, Shapes::ShapeRef.new(shape: OntologyVersionString, location_name: "ontologyVersion"))
    OntologyReferenceSummary.struct_class = Types::OntologyReferenceSummary

    OntologyReferenceSummaryList.member = Shapes::ShapeRef.new(shape: OntologyReferenceSummary)

    OntologySummaries.member = Shapes::ShapeRef.new(shape: OntologySummary)

    OntologySummary.add_member(:id, Shapes::ShapeRef.new(shape: OntologyIdentifier, required: true, location_name: "id"))
    OntologySummary.add_member(:arn, Shapes::ShapeRef.new(shape: OntologyArn, required: true, location_name: "arn"))
    OntologySummary.add_member(:name, Shapes::ShapeRef.new(shape: OntologyName, location_name: "name"))
    OntologySummary.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    OntologySummary.add_member(:status, Shapes::ShapeRef.new(shape: OntologyStatus, required: true, location_name: "status"))
    OntologySummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    OntologySummary.add_member(:ontology_induction_id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, location_name: "ontologyInductionId"))
    OntologySummary.add_member(:default_version, Shapes::ShapeRef.new(shape: OntologyVersionString, location_name: "defaultVersion"))
    OntologySummary.add_member(:published_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "publishedAt"))
    OntologySummary.add_member(:node_type_count, Shapes::ShapeRef.new(shape: Long, location_name: "nodeTypeCount"))
    OntologySummary.add_member(:edge_type_count, Shapes::ShapeRef.new(shape: Long, location_name: "edgeTypeCount"))
    OntologySummary.struct_class = Types::OntologySummary

    OntologyValidationIssue.add_member(:code, Shapes::ShapeRef.new(shape: OntologyIssueCode, required: true, location_name: "code"))
    OntologyValidationIssue.add_member(:message, Shapes::ShapeRef.new(shape: OntologyValidationIssueMessage, required: true, location_name: "message"))
    OntologyValidationIssue.add_member(:line, Shapes::ShapeRef.new(shape: Integer, location_name: "line"))
    OntologyValidationIssue.add_member(:subject, Shapes::ShapeRef.new(shape: OntologyValidationIssueSubject, location_name: "subject"))
    OntologyValidationIssue.struct_class = Types::OntologyValidationIssue

    OntologyValidationIssues.member = Shapes::ShapeRef.new(shape: OntologyValidationIssue)

    PathEdge.add_member(:edge_id, Shapes::ShapeRef.new(shape: EdgeIdentifier, required: true, location_name: "edgeId"))
    PathEdge.add_member(:properties, Shapes::ShapeRef.new(shape: Metadata, location_name: "properties"))
    PathEdge.struct_class = Types::PathEdge

    PathEdgesList.member = Shapes::ShapeRef.new(shape: PathEdge)

    PathSegment.add_member(:level, Shapes::ShapeRef.new(shape: PathSegmentValue, required: true, location_name: "level"))
    PathSegment.add_member(:id, Shapes::ShapeRef.new(shape: PathSegmentIdValue, required: true, location_name: "id"))
    PathSegment.struct_class = Types::PathSegment

    PathSegmentList.member = Shapes::ShapeRef.new(shape: PathSegment)

    PutOperation.add_member(:entity, Shapes::ShapeRef.new(shape: Entity, location_name: "entity"))
    PutOperation.add_member(:properties, Shapes::ShapeRef.new(shape: Metadata, required: true, location_name: "properties"))
    PutOperation.struct_class = Types::PutOperation

    PutResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourcePolicyResourceArn, required: true, location_name: "resourceArn"))
    PutResourcePolicyRequest.add_member(:policy, Shapes::ShapeRef.new(shape: ResourcePolicy, required: true, location_name: "policy", metadata: {"jsonvalue" => true}))
    PutResourcePolicyRequest.add_member(:expected_revision_id, Shapes::ShapeRef.new(shape: RevisionId, location_name: "expectedRevisionId"))
    PutResourcePolicyRequest.struct_class = Types::PutResourcePolicyRequest

    PutResourcePolicyResponse.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourcePolicyResourceArn, required: true, location_name: "resourceArn"))
    PutResourcePolicyResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: RevisionId, required: true, location_name: "revisionId"))
    PutResourcePolicyResponse.struct_class = Types::PutResourcePolicyResponse

    PutTraceRequest.add_member(:session_id, Shapes::ShapeRef.new(shape: SessionId, location_name: "sessionId"))
    PutTraceRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    PutTraceRequest.add_member(:format, Shapes::ShapeRef.new(shape: TraceFormat, required: true, location_name: "format"))
    PutTraceRequest.add_member(:trace_documents, Shapes::ShapeRef.new(shape: TraceDocumentList, required: true, location_name: "traceDocuments"))
    PutTraceRequest.add_member(:agent_context_arns, Shapes::ShapeRef.new(shape: AgentContextOnlyArnList, required: true, location_name: "agentContextArns"))
    PutTraceRequest.add_member(:trace_metadata, Shapes::ShapeRef.new(shape: TraceMetadata, location_name: "traceMetadata"))
    PutTraceRequest.add_member(:access_control_config, Shapes::ShapeRef.new(shape: AccessControlConfig, location_name: "accessControlConfig"))
    PutTraceRequest.struct_class = Types::PutTraceRequest

    PutTraceResponse.add_member(:session_id, Shapes::ShapeRef.new(shape: SessionId, required: true, location_name: "sessionId"))
    PutTraceResponse.struct_class = Types::PutTraceResponse

    Reference.add_member(:node_id, Shapes::ShapeRef.new(shape: GenericNodeId, location_name: "nodeId"))
    Reference.add_member(:edge_id, Shapes::ShapeRef.new(shape: EdgeIdentifier, location_name: "edgeId"))
    Reference.add_member(:document_id, Shapes::ShapeRef.new(shape: RetrievedDocumentId, location_name: "documentId"))
    Reference.struct_class = Types::Reference

    ReferenceList.member = Shapes::ShapeRef.new(shape: Reference)

    RejectCurationProposalRequest.add_member(:curation_proposal_id, Shapes::ShapeRef.new(shape: CurationProposalId, required: true, location_name: "curationProposalId"))
    RejectCurationProposalRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    RejectCurationProposalRequest.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationProposalRevision, required: true, location_name: "revisionId"))
    RejectCurationProposalRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    RejectCurationProposalRequest.struct_class = Types::RejectCurationProposalRequest

    RejectCurationProposalResponse.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    RejectCurationProposalResponse.add_member(:title, Shapes::ShapeRef.new(shape: RejectCurationProposalResponseTitleString, location_name: "title"))
    RejectCurationProposalResponse.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    RejectCurationProposalResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationProposalRevision, required: true, location_name: "revisionId"))
    RejectCurationProposalResponse.add_member(:status, Shapes::ShapeRef.new(shape: CurationProposalStatus, required: true, location_name: "status"))
    RejectCurationProposalResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: StatusReasonCode, location_name: "statusReasonCode"))
    RejectCurationProposalResponse.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    RejectCurationProposalResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    RejectCurationProposalResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    RejectCurationProposalResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    RejectCurationProposalResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    RejectCurationProposalResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    RejectCurationProposalResponse.add_member(:id, Shapes::ShapeRef.new(shape: CurationProposalId, required: true, location_name: "id"))
    RejectCurationProposalResponse.add_member(:triggering_policies, Shapes::ShapeRef.new(shape: TriggeringPolicyList, location_name: "triggeringPolicies"))
    RejectCurationProposalResponse.struct_class = Types::RejectCurationProposalResponse

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, location_name: "resourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ResourceSelector.add_member(:path, Shapes::ShapeRef.new(shape: PathSegmentList, required: true, location_name: "path"))
    ResourceSelector.struct_class = Types::ResourceSelector

    ResourceSelectorList.member = Shapes::ShapeRef.new(shape: ResourceSelector)

    RetrievalConfiguration.add_member(:max_iterations, Shapes::ShapeRef.new(shape: RetrievalConfigurationMaxIterationsInteger, location_name: "maxIterations"))
    RetrievalConfiguration.struct_class = Types::RetrievalConfiguration

    RetrievedContext.add_member(:node_id, Shapes::ShapeRef.new(shape: GenericNodeId, location_name: "nodeId"))
    RetrievedContext.add_member(:edge_id, Shapes::ShapeRef.new(shape: EdgeIdentifier, location_name: "edgeId"))
    RetrievedContext.add_member(:document_id, Shapes::ShapeRef.new(shape: RetrievedDocumentId, location_name: "documentId"))
    RetrievedContext.add_member(:entity_type, Shapes::ShapeRef.new(shape: RetrievedContextEntityType, required: true, location_name: "entityType"))
    RetrievedContext.add_member(:summary, Shapes::ShapeRef.new(shape: EntitySummary, location_name: "summary"))
    RetrievedContext.add_member(:content, Shapes::ShapeRef.new(shape: RetrievedContextContent, location_name: "content"))
    RetrievedContext.add_member(:properties, Shapes::ShapeRef.new(shape: Metadata, location_name: "properties"))
    RetrievedContext.struct_class = Types::RetrievedContext

    RetrievedContextContent.add_member(:byte_content, Shapes::ShapeRef.new(shape: RetrievedByteContent, location_name: "byteContent"))
    RetrievedContextContent.add_member(:text, Shapes::ShapeRef.new(shape: RetrievedTextContent, location_name: "text"))
    RetrievedContextContent.add_member(:mime_type, Shapes::ShapeRef.new(shape: MimeType, location_name: "mimeType"))
    RetrievedContextContent.struct_class = Types::RetrievedContextContent

    RetrievedContextList.member = Shapes::ShapeRef.new(shape: RetrievedContext)

    SearchAgentContextRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: SearchAgentContextRequestMaxResultsInteger, location_name: "maxResults"))
    SearchAgentContextRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    SearchAgentContextRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    SearchAgentContextRequest.add_member(:query, Shapes::ShapeRef.new(shape: SearchAgentContextRequestQueryString, required: true, location_name: "query"))
    SearchAgentContextRequest.add_member(:filter, Shapes::ShapeRef.new(shape: SearchFilter, location_name: "filter"))
    SearchAgentContextRequest.add_member(:search_type, Shapes::ShapeRef.new(shape: SearchAgentContextType, required: true, location_name: "searchType"))
    SearchAgentContextRequest.struct_class = Types::SearchAgentContextRequest

    SearchAgentContextResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    SearchAgentContextResponse.add_member(:items, Shapes::ShapeRef.new(shape: SearchAgentContextResultList, required: true, location_name: "items"))
    SearchAgentContextResponse.add_member(:authorization_required, Shapes::ShapeRef.new(shape: AuthorizationRequired, location_name: "authorizationRequired"))
    SearchAgentContextResponse.struct_class = Types::SearchAgentContextResponse

    SearchAgentContextResultEntity.add_member(:node_id, Shapes::ShapeRef.new(shape: GenericNodeId, location_name: "nodeId"))
    SearchAgentContextResultEntity.add_member(:edge_id, Shapes::ShapeRef.new(shape: EdgeIdentifier, location_name: "edgeId"))
    SearchAgentContextResultEntity.add_member(:entity_type, Shapes::ShapeRef.new(shape: EntityType, required: true, location_name: "entityType"))
    SearchAgentContextResultEntity.add_member(:summary, Shapes::ShapeRef.new(shape: EntitySummary, location_name: "summary"))
    SearchAgentContextResultEntity.add_member(:score, Shapes::ShapeRef.new(shape: Score, required: true, location_name: "score"))
    SearchAgentContextResultEntity.add_member(:properties, Shapes::ShapeRef.new(shape: Metadata, location_name: "properties"))
    SearchAgentContextResultEntity.struct_class = Types::SearchAgentContextResultEntity

    SearchAgentContextResultList.member = Shapes::ShapeRef.new(shape: SearchAgentContextResultEntity)

    SearchFilter.add_member(:equal_to, Shapes::ShapeRef.new(shape: FilterAttribute, location_name: "equalTo"))
    SearchFilter.add_member(:not_equal_to, Shapes::ShapeRef.new(shape: FilterAttribute, location_name: "notEqualTo"))
    SearchFilter.add_member(:greater_than, Shapes::ShapeRef.new(shape: FilterAttribute, location_name: "greaterThan"))
    SearchFilter.add_member(:greater_than_or_equal_to, Shapes::ShapeRef.new(shape: FilterAttribute, location_name: "greaterThanOrEqualTo"))
    SearchFilter.add_member(:less_than, Shapes::ShapeRef.new(shape: FilterAttribute, location_name: "lessThan"))
    SearchFilter.add_member(:less_than_or_equal_to, Shapes::ShapeRef.new(shape: FilterAttribute, location_name: "lessThanOrEqualTo"))
    SearchFilter.add_member(:in, Shapes::ShapeRef.new(shape: FilterAttribute, location_name: "in"))
    SearchFilter.add_member(:and_all, Shapes::ShapeRef.new(shape: SearchFilterList, location_name: "andAll"))
    SearchFilter.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SearchFilter.add_member_subclass(:equal_to, Types::SearchFilter::EqualTo)
    SearchFilter.add_member_subclass(:not_equal_to, Types::SearchFilter::NotEqualTo)
    SearchFilter.add_member_subclass(:greater_than, Types::SearchFilter::GreaterThan)
    SearchFilter.add_member_subclass(:greater_than_or_equal_to, Types::SearchFilter::GreaterThanOrEqualTo)
    SearchFilter.add_member_subclass(:less_than, Types::SearchFilter::LessThan)
    SearchFilter.add_member_subclass(:less_than_or_equal_to, Types::SearchFilter::LessThanOrEqualTo)
    SearchFilter.add_member_subclass(:in, Types::SearchFilter::In)
    SearchFilter.add_member_subclass(:and_all, Types::SearchFilter::AndAll)
    SearchFilter.add_member_subclass(:unknown, Types::SearchFilter::Unknown)
    SearchFilter.struct_class = Types::SearchFilter

    SearchFilterList.member = Shapes::ShapeRef.new(shape: SearchFilter)

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, location_name: "resourceType"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SqlColumnMetadata.add_member(:name, Shapes::ShapeRef.new(shape: SqlColumnName, required: true, location_name: "name"))
    SqlColumnMetadata.add_member(:type, Shapes::ShapeRef.new(shape: SqlType, required: true, location_name: "type"))
    SqlColumnMetadata.add_member(:type_name, Shapes::ShapeRef.new(shape: SqlTypeName, required: true, location_name: "typeName"))
    SqlColumnMetadata.add_member(:nullable, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "nullable"))
    SqlColumnMetadata.add_member(:precision, Shapes::ShapeRef.new(shape: Integer, location_name: "precision"))
    SqlColumnMetadata.add_member(:scale, Shapes::ShapeRef.new(shape: Integer, location_name: "scale"))
    SqlColumnMetadata.add_member(:time_zone, Shapes::ShapeRef.new(shape: SqlTimeZone, location_name: "timeZone"))
    SqlColumnMetadata.struct_class = Types::SqlColumnMetadata

    SqlColumnMetadataList.member = Shapes::ShapeRef.new(shape: SqlColumnMetadata)

    SqlDataQuery.add_member(:sql, Shapes::ShapeRef.new(shape: SqlQuery, location_name: "sql"))
    SqlDataQuery.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SqlDataQuery.add_member_subclass(:sql, Types::SqlDataQuery::Sql)
    SqlDataQuery.add_member_subclass(:unknown, Types::SqlDataQuery::Unknown)
    SqlDataQuery.struct_class = Types::SqlDataQuery

    SqlQuery.add_member(:statement, Shapes::ShapeRef.new(shape: SqlStatement, required: true, location_name: "statement"))
    SqlQuery.add_member(:tables, Shapes::ShapeRef.new(shape: SqlTableReferenceList, required: true, location_name: "tables"))
    SqlQuery.struct_class = Types::SqlQuery

    SqlRow.add_member(:values, Shapes::ShapeRef.new(shape: SqlValueList, required: true, location_name: "values"))
    SqlRow.struct_class = Types::SqlRow

    SqlRowList.member = Shapes::ShapeRef.new(shape: SqlRow)

    SqlTableReference.add_member(:glue_table_arn, Shapes::ShapeRef.new(shape: GlueTableArn, location_name: "glueTableArn"))
    SqlTableReference.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SqlTableReference.add_member_subclass(:glue_table_arn, Types::SqlTableReference::GlueTableArn)
    SqlTableReference.add_member_subclass(:unknown, Types::SqlTableReference::Unknown)
    SqlTableReference.struct_class = Types::SqlTableReference

    SqlTableReferenceList.member = Shapes::ShapeRef.new(shape: SqlTableReference)

    SqlValue.add_member(:null_value, Shapes::ShapeRef.new(shape: Boolean, location_name: "nullValue"))
    SqlValue.add_member(:boolean_value, Shapes::ShapeRef.new(shape: Boolean, location_name: "booleanValue"))
    SqlValue.add_member(:long_value, Shapes::ShapeRef.new(shape: Long, location_name: "longValue"))
    SqlValue.add_member(:double_value, Shapes::ShapeRef.new(shape: Double, location_name: "doubleValue"))
    SqlValue.add_member(:string_value, Shapes::ShapeRef.new(shape: SqlStringValue, location_name: "stringValue"))
    SqlValue.add_member(:blob_value, Shapes::ShapeRef.new(shape: Blob, location_name: "blobValue"))
    SqlValue.add_member(:json_value, Shapes::ShapeRef.new(shape: SqlStringValue, location_name: "jsonValue"))
    SqlValue.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SqlValue.add_member_subclass(:null_value, Types::SqlValue::NullValue)
    SqlValue.add_member_subclass(:boolean_value, Types::SqlValue::BooleanValue)
    SqlValue.add_member_subclass(:long_value, Types::SqlValue::LongValue)
    SqlValue.add_member_subclass(:double_value, Types::SqlValue::DoubleValue)
    SqlValue.add_member_subclass(:string_value, Types::SqlValue::StringValue)
    SqlValue.add_member_subclass(:blob_value, Types::SqlValue::BlobValue)
    SqlValue.add_member_subclass(:json_value, Types::SqlValue::JsonValue)
    SqlValue.add_member_subclass(:unknown, Types::SqlValue::Unknown)
    SqlValue.struct_class = Types::SqlValue

    SqlValueList.member = Shapes::ShapeRef.new(shape: SqlValue)

    StartOntologyInductionRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    StartOntologyInductionRequest.add_member(:ontology_name, Shapes::ShapeRef.new(shape: OntologyName, required: true, location_name: "ontologyName"))
    StartOntologyInductionRequest.add_member(:ontology_description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "ontologyDescription"))
    StartOntologyInductionRequest.add_member(:input_config, Shapes::ShapeRef.new(shape: OntologyInductionInputConfig, required: true, location_name: "inputConfig"))
    StartOntologyInductionRequest.add_member(:seed_ontology_id, Shapes::ShapeRef.new(shape: OntologyIdentifier, location_name: "seedOntologyId"))
    StartOntologyInductionRequest.add_member(:prompt, Shapes::ShapeRef.new(shape: OntologyInductionPrompt, location_name: "prompt"))
    StartOntologyInductionRequest.add_member(:tags, Shapes::ShapeRef.new(shape: StartOntologyInductionRequestTagsMap, location_name: "tags"))
    StartOntologyInductionRequest.add_member(:ontology_tags, Shapes::ShapeRef.new(shape: StartOntologyInductionRequestOntologyTagsMap, location_name: "ontologyTags"))
    StartOntologyInductionRequest.struct_class = Types::StartOntologyInductionRequest

    StartOntologyInductionRequestOntologyTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    StartOntologyInductionRequestOntologyTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    StartOntologyInductionRequestTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    StartOntologyInductionRequestTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    StartOntologyInductionResponse.add_member(:id, Shapes::ShapeRef.new(shape: OntologyInductionIdentifier, required: true, location_name: "id"))
    StartOntologyInductionResponse.add_member(:arn, Shapes::ShapeRef.new(shape: OntologyInductionArn, required: true, location_name: "arn"))
    StartOntologyInductionResponse.add_member(:status, Shapes::ShapeRef.new(shape: OntologyInductionStatus, required: true, location_name: "status"))
    StartOntologyInductionResponse.struct_class = Types::StartOntologyInductionResponse

    StartTaskRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    StartTaskRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    StartTaskRequest.add_member(:description, Shapes::ShapeRef.new(shape: TaskDescription, location_name: "description"))
    StartTaskRequest.add_member(:input_configuration, Shapes::ShapeRef.new(shape: TaskInputConfiguration, required: true, location_name: "inputConfiguration"))
    StartTaskRequest.add_member(:access_control_config, Shapes::ShapeRef.new(shape: AccessControlConfig, location_name: "accessControlConfig"))
    StartTaskRequest.struct_class = Types::StartTaskRequest

    StartTaskResponse.add_member(:id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "id"))
    StartTaskResponse.add_member(:arn, Shapes::ShapeRef.new(shape: TaskArn, required: true, location_name: "arn"))
    StartTaskResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    StartTaskResponse.add_member(:type, Shapes::ShapeRef.new(shape: TaskType, required: true, location_name: "type"))
    StartTaskResponse.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, required: true, location_name: "status"))
    StartTaskResponse.add_member(:description, Shapes::ShapeRef.new(shape: TaskDescription, location_name: "description"))
    StartTaskResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    StartTaskResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    StartTaskResponse.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: TaskStatusReasonCode, location_name: "statusReasonCode"))
    StartTaskResponse.add_member(:status_message, Shapes::ShapeRef.new(shape: TaskStatusMessage, location_name: "statusMessage"))
    StartTaskResponse.add_member(:statistics, Shapes::ShapeRef.new(shape: TaskStatistics, location_name: "statistics"))
    StartTaskResponse.add_member(:input_configuration, Shapes::ShapeRef.new(shape: TaskInputConfigurationSummary, required: true, location_name: "inputConfiguration"))
    StartTaskResponse.add_member(:outputs, Shapes::ShapeRef.new(shape: TaskOutputList, location_name: "outputs"))
    StartTaskResponse.struct_class = Types::StartTaskResponse

    StatusReason.add_member(:code, Shapes::ShapeRef.new(shape: StatusReasonCode, required: true, location_name: "code"))
    StatusReason.add_member(:message, Shapes::ShapeRef.new(shape: StatusReasonMessage, required: true, location_name: "message"))
    StatusReason.struct_class = Types::StatusReason

    StreamRetrievalConfiguration.add_member(:max_iterations, Shapes::ShapeRef.new(shape: StreamRetrievalConfigurationMaxIterationsInteger, location_name: "maxIterations"))
    StreamRetrievalConfiguration.struct_class = Types::StreamRetrievalConfiguration

    StringListPropertyValue.member = Shapes::ShapeRef.new(shape: MetadataStringValue)

    SyncSchedule.add_member(:frequency, Shapes::ShapeRef.new(shape: SyncFrequency, location_name: "frequency"))
    SyncSchedule.add_member(:cron_expression, Shapes::ShapeRef.new(shape: CronExpression, location_name: "cronExpression"))
    SyncSchedule.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SyncSchedule.add_member_subclass(:frequency, Types::SyncSchedule::Frequency)
    SyncSchedule.add_member_subclass(:cron_expression, Types::SyncSchedule::CronExpression)
    SyncSchedule.add_member_subclass(:unknown, Types::SyncSchedule::Unknown)
    SyncSchedule.struct_class = Types::SyncSchedule

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location_name: "resourceArn"))
    TagResourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagResourceRequestTagsMap, required: true, location_name: "tags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagResourceRequestTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagResourceRequestTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceResponse.struct_class = Types::TagResourceResponse

    TagSet.member = Shapes::ShapeRef.new(shape: TagString)

    TaskDocument.add_member(:name, Shapes::ShapeRef.new(shape: DocumentName, required: true, location_name: "name"))
    TaskDocument.add_member(:size_bytes, Shapes::ShapeRef.new(shape: TaskDocumentSizeBytesLong, required: true, location_name: "sizeBytes"))
    TaskDocument.add_member(:content_type, Shapes::ShapeRef.new(shape: DocumentContentType, required: true, location_name: "contentType"))
    TaskDocument.struct_class = Types::TaskDocument

    TaskDocumentList.member = Shapes::ShapeRef.new(shape: TaskDocument)

    TaskInputConfiguration.add_member(:import_data_dictionary, Shapes::ShapeRef.new(shape: ImportDataDictionaryTaskConfiguration, location_name: "importDataDictionary"))
    TaskInputConfiguration.add_member(:import_verified_queries, Shapes::ShapeRef.new(shape: ImportVerifiedQueriesTaskConfiguration, location_name: "importVerifiedQueries"))
    TaskInputConfiguration.add_member(:import_ontology, Shapes::ShapeRef.new(shape: ImportOntologyTaskConfiguration, location_name: "importOntology"))
    TaskInputConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TaskInputConfiguration.add_member_subclass(:import_data_dictionary, Types::TaskInputConfiguration::ImportDataDictionary)
    TaskInputConfiguration.add_member_subclass(:import_verified_queries, Types::TaskInputConfiguration::ImportVerifiedQueries)
    TaskInputConfiguration.add_member_subclass(:import_ontology, Types::TaskInputConfiguration::ImportOntology)
    TaskInputConfiguration.add_member_subclass(:unknown, Types::TaskInputConfiguration::Unknown)
    TaskInputConfiguration.struct_class = Types::TaskInputConfiguration

    TaskInputConfigurationSummary.add_member(:import_data_dictionary, Shapes::ShapeRef.new(shape: ImportDataDictionaryTaskSummary, location_name: "importDataDictionary"))
    TaskInputConfigurationSummary.add_member(:import_verified_queries, Shapes::ShapeRef.new(shape: ImportVerifiedQueriesTaskSummary, location_name: "importVerifiedQueries"))
    TaskInputConfigurationSummary.add_member(:import_ontology, Shapes::ShapeRef.new(shape: ImportOntologyTaskSummary, location_name: "importOntology"))
    TaskInputConfigurationSummary.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TaskInputConfigurationSummary.add_member_subclass(:import_data_dictionary, Types::TaskInputConfigurationSummary::ImportDataDictionary)
    TaskInputConfigurationSummary.add_member_subclass(:import_verified_queries, Types::TaskInputConfigurationSummary::ImportVerifiedQueries)
    TaskInputConfigurationSummary.add_member_subclass(:import_ontology, Types::TaskInputConfigurationSummary::ImportOntology)
    TaskInputConfigurationSummary.add_member_subclass(:unknown, Types::TaskInputConfigurationSummary::Unknown)
    TaskInputConfigurationSummary.struct_class = Types::TaskInputConfigurationSummary

    TaskOutput.add_member(:change_set, Shapes::ShapeRef.new(shape: ChangeSetReference, location_name: "changeSet"))
    TaskOutput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TaskOutput.add_member_subclass(:change_set, Types::TaskOutput::ChangeSet)
    TaskOutput.add_member_subclass(:unknown, Types::TaskOutput::Unknown)
    TaskOutput.struct_class = Types::TaskOutput

    TaskOutputList.member = Shapes::ShapeRef.new(shape: TaskOutput)

    TaskStatistics.add_member(:number_of_documents_analyzed, Shapes::ShapeRef.new(shape: TaskStatisticsNumberOfDocumentsAnalyzedLong, location_name: "numberOfDocumentsAnalyzed"))
    TaskStatistics.add_member(:number_of_change_sets_created, Shapes::ShapeRef.new(shape: TaskStatisticsNumberOfChangeSetsCreatedLong, location_name: "numberOfChangeSetsCreated"))
    TaskStatistics.add_member(:number_of_change_sets_auto_approved, Shapes::ShapeRef.new(shape: TaskStatisticsNumberOfChangeSetsAutoApprovedLong, location_name: "numberOfChangeSetsAutoApproved"))
    TaskStatistics.struct_class = Types::TaskStatistics

    TaskSummary.add_member(:id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "id"))
    TaskSummary.add_member(:arn, Shapes::ShapeRef.new(shape: TaskArn, required: true, location_name: "arn"))
    TaskSummary.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    TaskSummary.add_member(:type, Shapes::ShapeRef.new(shape: TaskType, required: true, location_name: "type"))
    TaskSummary.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, required: true, location_name: "status"))
    TaskSummary.add_member(:description, Shapes::ShapeRef.new(shape: TaskDescription, location_name: "description"))
    TaskSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    TaskSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    TaskSummary.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: TaskStatusReasonCode, location_name: "statusReasonCode"))
    TaskSummary.add_member(:status_message, Shapes::ShapeRef.new(shape: TaskStatusMessage, location_name: "statusMessage"))
    TaskSummary.add_member(:statistics, Shapes::ShapeRef.new(shape: TaskStatistics, location_name: "statistics"))
    TaskSummary.struct_class = Types::TaskSummary

    TaskSummaryList.member = Shapes::ShapeRef.new(shape: TaskSummary)

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ThrottlingException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location_name: "retryAfterSeconds"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TraceAnalysisConfig.add_member(:status, Shapes::ShapeRef.new(shape: TraceAnalysisStatus, location_name: "status"))
    TraceAnalysisConfig.add_member(:trace_analysis_role, Shapes::ShapeRef.new(shape: RoleArn, location_name: "traceAnalysisRole"))
    TraceAnalysisConfig.add_member(:include_context_agent_traces, Shapes::ShapeRef.new(shape: ContextAgentTracesStatus, location_name: "includeContextAgentTraces"))
    TraceAnalysisConfig.struct_class = Types::TraceAnalysisConfig

    TraceDocumentList.member = Shapes::ShapeRef.new(shape: TraceDocument)

    TraceMetadata.key = Shapes::ShapeRef.new(shape: TraceMetadataKey)
    TraceMetadata.value = Shapes::ShapeRef.new(shape: TraceMetadataValue)

    TraversalStrategy.add_member(:edge_types, Shapes::ShapeRef.new(shape: EdgeTypeList, location_name: "edgeTypes"))
    TraversalStrategy.add_member(:direction, Shapes::ShapeRef.new(shape: TraversalDirection, required: true, location_name: "direction"))
    TraversalStrategy.add_member(:max_depth, Shapes::ShapeRef.new(shape: TraversalStrategyMaxDepthInteger, required: true, location_name: "maxDepth"))
    TraversalStrategy.struct_class = Types::TraversalStrategy

    TraverseAgentContextRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: TraverseAgentContextRequestMaxResultsInteger, location_name: "maxResults"))
    TraverseAgentContextRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    TraverseAgentContextRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    TraverseAgentContextRequest.add_member(:node_id, Shapes::ShapeRef.new(shape: GenericNodeId, required: true, location_name: "nodeId"))
    TraverseAgentContextRequest.add_member(:traversal_strategy, Shapes::ShapeRef.new(shape: TraversalStrategy, required: true, location_name: "traversalStrategy"))
    TraverseAgentContextRequest.struct_class = Types::TraverseAgentContextRequest

    TraverseAgentContextResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    TraverseAgentContextResponse.add_member(:items, Shapes::ShapeRef.new(shape: NeighborNodeList, required: true, location_name: "items"))
    TraverseAgentContextResponse.add_member(:authorization_required, Shapes::ShapeRef.new(shape: AuthorizationRequired, location_name: "authorizationRequired"))
    TraverseAgentContextResponse.struct_class = Types::TraverseAgentContextResponse

    TriggeringPolicy.add_member(:policy_id, Shapes::ShapeRef.new(shape: TriggeringPolicyIdString, required: true, location_name: "policyId"))
    TriggeringPolicy.struct_class = Types::TriggeringPolicy

    TriggeringPolicyList.member = Shapes::ShapeRef.new(shape: TriggeringPolicy)

    TrustedIdentitySource.add_member(:identity_store_arn, Shapes::ShapeRef.new(shape: IdentityStoreArn, location_name: "identityStoreArn"))
    TrustedIdentitySource.add_member(:identity_provider_arn, Shapes::ShapeRef.new(shape: IamIdentityProviderArn, location_name: "identityProviderArn"))
    TrustedIdentitySource.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TrustedIdentitySource.add_member_subclass(:identity_store_arn, Types::TrustedIdentitySource::IdentityStoreArn)
    TrustedIdentitySource.add_member_subclass(:identity_provider_arn, Types::TrustedIdentitySource::IdentityProviderArn)
    TrustedIdentitySource.add_member_subclass(:unknown, Types::TrustedIdentitySource::Unknown)
    TrustedIdentitySource.struct_class = Types::TrustedIdentitySource

    TrustedIdentitySourceList.member = Shapes::ShapeRef.new(shape: TrustedIdentitySource)

    UntagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location_name: "resourceArn"))
    UntagResourceRequest.add_member(:tag_keys, Shapes::ShapeRef.new(shape: UntagResourceRequestTagKeysList, required: true, location_name: "tagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UntagResourceRequestTagKeysList.member = Shapes::ShapeRef.new(shape: TagKey)

    UntagResourceResponse.struct_class = Types::UntagResourceResponse

    UpdateAgentContextRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    UpdateAgentContextRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "name"))
    UpdateAgentContextRequest.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    UpdateAgentContextRequest.add_member(:connection_mappings, Shapes::ShapeRef.new(shape: ConnectionMappingList, location_name: "connectionMappings"))
    UpdateAgentContextRequest.add_member(:trace_analysis_config, Shapes::ShapeRef.new(shape: TraceAnalysisConfig, location_name: "traceAnalysisConfig"))
    UpdateAgentContextRequest.add_member(:workforce_sign_in_config, Shapes::ShapeRef.new(shape: WorkforceSignInConfig, location_name: "workforceSignInConfig"))
    UpdateAgentContextRequest.add_member(:entity_resolution_config, Shapes::ShapeRef.new(shape: EntityResolutionConfig, location_name: "entityResolutionConfig"))
    UpdateAgentContextRequest.add_member(:trusted_identity_sources, Shapes::ShapeRef.new(shape: TrustedIdentitySourceList, location_name: "trustedIdentitySources"))
    UpdateAgentContextRequest.struct_class = Types::UpdateAgentContextRequest

    UpdateAgentContextResponse.add_member(:id, Shapes::ShapeRef.new(shape: AgentContextId, required: true, location_name: "id"))
    UpdateAgentContextResponse.add_member(:arn, Shapes::ShapeRef.new(shape: AgentContextArnString, required: true, location_name: "arn"))
    UpdateAgentContextResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    UpdateAgentContextResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    UpdateAgentContextResponse.add_member(:status, Shapes::ShapeRef.new(shape: AgentContextStatus, required: true, location_name: "status"))
    UpdateAgentContextResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    UpdateAgentContextResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    UpdateAgentContextResponse.add_member(:connection_mappings, Shapes::ShapeRef.new(shape: ConnectionMappingList, location_name: "connectionMappings"))
    UpdateAgentContextResponse.add_member(:encryption_config, Shapes::ShapeRef.new(shape: EncryptionConfig, required: true, location_name: "encryptionConfig"))
    UpdateAgentContextResponse.add_member(:trace_analysis_config, Shapes::ShapeRef.new(shape: TraceAnalysisConfig, location_name: "traceAnalysisConfig"))
    UpdateAgentContextResponse.add_member(:workforce_sign_in_config, Shapes::ShapeRef.new(shape: WorkforceSignInConfig, location_name: "workforceSignInConfig"))
    UpdateAgentContextResponse.add_member(:entity_resolution_config, Shapes::ShapeRef.new(shape: EntityResolutionConfig, location_name: "entityResolutionConfig"))
    UpdateAgentContextResponse.add_member(:mcp_server_url, Shapes::ShapeRef.new(shape: McpServerUrl, location_name: "mcpServerUrl"))
    UpdateAgentContextResponse.add_member(:trusted_identity_sources, Shapes::ShapeRef.new(shape: TrustedIdentitySourceList, location_name: "trustedIdentitySources"))
    UpdateAgentContextResponse.struct_class = Types::UpdateAgentContextResponse

    UpdateChangeSetRequest.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "changeSetId"))
    UpdateChangeSetRequest.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    UpdateChangeSetRequest.add_member(:change_set_version, Shapes::ShapeRef.new(shape: ChangeSetVersionInteger, required: true, location_name: "changeSetVersion"))
    UpdateChangeSetRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    UpdateChangeSetRequest.add_member(:operations_to_remove, Shapes::ShapeRef.new(shape: ChangeSetOperationList, required: true, location_name: "operationsToRemove"))
    UpdateChangeSetRequest.struct_class = Types::UpdateChangeSetRequest

    UpdateChangeSetResponse.add_member(:agent_context_id, Shapes::ShapeRef.new(shape: AgentContextIdentifier, required: true, location_name: "agentContextId"))
    UpdateChangeSetResponse.add_member(:status, Shapes::ShapeRef.new(shape: ChangeSetStatus, required: true, location_name: "status"))
    UpdateChangeSetResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    UpdateChangeSetResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    UpdateChangeSetResponse.add_member(:access_control, Shapes::ShapeRef.new(shape: AccessControl, location_name: "accessControl"))
    UpdateChangeSetResponse.add_member(:generated_by, Shapes::ShapeRef.new(shape: Activity, location_name: "generatedBy"))
    UpdateChangeSetResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    UpdateChangeSetResponse.add_member(:id, Shapes::ShapeRef.new(shape: ChangeSetId, required: true, location_name: "id"))
    UpdateChangeSetResponse.add_member(:change_set_version, Shapes::ShapeRef.new(shape: ChangeSetVersionInteger, required: true, location_name: "changeSetVersion"))
    UpdateChangeSetResponse.struct_class = Types::UpdateChangeSetResponse

    UpdateConnectionRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionIdentifier, required: true, location_name: "connectionId"))
    UpdateConnectionRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "name"))
    UpdateConnectionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: DataSourceScope, location_name: "scope"))
    UpdateConnectionRequest.add_member(:access_config, Shapes::ShapeRef.new(shape: AccessConfig, location_name: "accessConfig"))
    UpdateConnectionRequest.add_member(:sync_schedule, Shapes::ShapeRef.new(shape: SyncSchedule, location_name: "syncSchedule"))
    UpdateConnectionRequest.add_member(:ingestion_config, Shapes::ShapeRef.new(shape: IngestionConfig, required: true, location_name: "ingestionConfig"))
    UpdateConnectionRequest.add_member(:glue_connection_mappings, Shapes::ShapeRef.new(shape: GlueConnectionMappingList, location_name: "glueConnectionMappings"))
    UpdateConnectionRequest.add_member(:publish, Shapes::ShapeRef.new(shape: Boolean, location_name: "publish"))
    UpdateConnectionRequest.struct_class = Types::UpdateConnectionRequest

    UpdateConnectionResponse.add_member(:id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location_name: "id"))
    UpdateConnectionResponse.add_member(:arn, Shapes::ShapeRef.new(shape: ConnectionArnString, required: true, location_name: "arn"))
    UpdateConnectionResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    UpdateConnectionResponse.add_member(:data_source, Shapes::ShapeRef.new(shape: DataSourceReference, required: true, location_name: "dataSource"))
    UpdateConnectionResponse.add_member(:scope, Shapes::ShapeRef.new(shape: DataSourceScope, location_name: "scope"))
    UpdateConnectionResponse.add_member(:access_config, Shapes::ShapeRef.new(shape: AccessConfig, location_name: "accessConfig"))
    UpdateConnectionResponse.add_member(:sync_schedule, Shapes::ShapeRef.new(shape: SyncSchedule, location_name: "syncSchedule"))
    UpdateConnectionResponse.add_member(:ingestion_config, Shapes::ShapeRef.new(shape: IngestionConfig, location_name: "ingestionConfig"))
    UpdateConnectionResponse.add_member(:glue_connection_mappings, Shapes::ShapeRef.new(shape: GlueConnectionMappingList, location_name: "glueConnectionMappings"))
    UpdateConnectionResponse.add_member(:status, Shapes::ShapeRef.new(shape: ConnectionStatus, required: true, location_name: "status"))
    UpdateConnectionResponse.add_member(:failure, Shapes::ShapeRef.new(shape: ConnectionFailure, location_name: "failure"))
    UpdateConnectionResponse.add_member(:sub_status, Shapes::ShapeRef.new(shape: ResourceSubStatus, location_name: "subStatus"))
    UpdateConnectionResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    UpdateConnectionResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    UpdateConnectionResponse.struct_class = Types::UpdateConnectionResponse

    UpdateCurationPolicyRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    UpdateCurationPolicyRequest.add_member(:curation_policy_id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "curationPolicyId"))
    UpdateCurationPolicyRequest.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationPolicyRevision, required: true, location_name: "revisionId"))
    UpdateCurationPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "name"))
    UpdateCurationPolicyRequest.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    UpdateCurationPolicyRequest.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyText, location_name: "policyDocument"))
    UpdateCurationPolicyRequest.add_member(:auto_reject_after_seconds, Shapes::ShapeRef.new(shape: AutoRejectAfterSeconds, location_name: "autoRejectAfterSeconds"))
    UpdateCurationPolicyRequest.struct_class = Types::UpdateCurationPolicyRequest

    UpdateCurationPolicyResponse.add_member(:id, Shapes::ShapeRef.new(shape: CurationPolicyId, required: true, location_name: "id"))
    UpdateCurationPolicyResponse.add_member(:arn, Shapes::ShapeRef.new(shape: CurationPolicyArnString, required: true, location_name: "arn"))
    UpdateCurationPolicyResponse.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "name"))
    UpdateCurationPolicyResponse.add_member(:last_published_version, Shapes::ShapeRef.new(shape: CurationPolicyVersionString, location_name: "lastPublishedVersion"))
    UpdateCurationPolicyResponse.add_member(:revision_id, Shapes::ShapeRef.new(shape: CurationPolicyRevision, required: true, location_name: "revisionId"))
    UpdateCurationPolicyResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    UpdateCurationPolicyResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    UpdateCurationPolicyResponse.add_member(:auto_reject_after_seconds, Shapes::ShapeRef.new(shape: AutoRejectAfterSeconds, location_name: "autoRejectAfterSeconds"))
    UpdateCurationPolicyResponse.add_member(:description, Shapes::ShapeRef.new(shape: UserDefinedString, location_name: "description"))
    UpdateCurationPolicyResponse.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyText, required: true, location_name: "policyDocument"))
    UpdateCurationPolicyResponse.add_member(:status, Shapes::ShapeRef.new(shape: CurationPolicyStatus, required: true, location_name: "status"))
    UpdateCurationPolicyResponse.struct_class = Types::UpdateCurationPolicyResponse

    UpdateOperation.add_member(:entity, Shapes::ShapeRef.new(shape: Entity, required: true, location_name: "entity"))
    UpdateOperation.add_member(:properties, Shapes::ShapeRef.new(shape: Metadata, required: true, location_name: "properties"))
    UpdateOperation.struct_class = Types::UpdateOperation

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, required: true, location_name: "reason"))
    ValidationException.add_member(:field_list, Shapes::ShapeRef.new(shape: ValidationExceptionFieldList, location_name: "fieldList"))
    ValidationException.struct_class = Types::ValidationException

    ValidationExceptionField.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    ValidationExceptionField.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationExceptionField.struct_class = Types::ValidationExceptionField

    ValidationExceptionFieldList.member = Shapes::ShapeRef.new(shape: ValidationExceptionField)

    WorkforceSignInConfig.add_member(:status, Shapes::ShapeRef.new(shape: WorkforceSignInStatus, location_name: "status"))
    WorkforceSignInConfig.add_member(:sign_in_url, Shapes::ShapeRef.new(shape: SignInUrl, location_name: "signInUrl"))
    WorkforceSignInConfig.struct_class = Types::WorkforceSignInConfig


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2022-07-26"

      api.metadata = {
        "apiVersion" => "2022-07-26",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "context",
        "protocol" => "smithy-rpc-v2-cbor",
        "protocols" => ["smithy-rpc-v2-cbor"],
        "serviceFullName" => "AWS Context",
        "serviceId" => "Context",
        "signatureVersion" => "v4",
        "signingName" => "context",
        "targetPrefix" => "Context",
        "uid" => "context-2022-07-26",
      }

      api.add_operation(:accept_curation_proposal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AcceptCurationProposal"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AcceptCurationProposalRequest)
        o.output = Shapes::ShapeRef.new(shape: AcceptCurationProposalResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:agentic_retrieve, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AgenticRetrieve"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AgenticRetrieveRequest)
        o.output = Shapes::ShapeRef.new(shape: AgenticRetrieveResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:agentic_retrieve_stream, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AgenticRetrieveStream"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AgenticRetrieveStreamRequest)
        o.output = Shapes::ShapeRef.new(shape: AgenticRetrieveStreamResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:associate_curation_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateCurationPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AssociateCurationPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateCurationPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:cancel_ontology_induction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelOntologyInduction"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CancelOntologyInductionRequest)
        o.output = Shapes::ShapeRef.new(shape: CancelOntologyInductionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:cancel_task, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelTask"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CancelTaskRequest)
        o.output = Shapes::ShapeRef.new(shape: CancelTaskResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_agent_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAgentContext"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateAgentContextRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateAgentContextResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateChangeSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateConnection"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_curation_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCurationPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateCurationPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCurationPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_curation_policy_version, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCurationPolicyVersion"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateCurationPolicyVersionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCurationPolicyVersionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_ontology, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateOntology"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateOntologyRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateOntologyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_agent_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAgentContext"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteAgentContextRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteAgentContextResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteConnection"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_curation_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCurationPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteCurationPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCurationPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_ontology, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteOntology"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteOntologyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteOntologyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_ontology_induction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteOntologyInduction"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteOntologyInductionRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteOntologyInductionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteResourcePolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:disassociate_curation_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateCurationPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DisassociateCurationPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateCurationPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:execute_sql, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ExecuteSql"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ExecuteSqlRequest)
        o.output = Shapes::ShapeRef.new(shape: ExecuteSqlResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_agent_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAgentContext"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAgentContextRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAgentContextResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetChangeSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: GetChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetConnection"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: GetConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_curation_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCurationPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetCurationPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCurationPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_curation_proposal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCurationProposal"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetCurationProposalRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCurationProposalResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_ontology, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOntology"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetOntologyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetOntologyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_ontology_induction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOntologyInduction"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetOntologyInductionRequest)
        o.output = Shapes::ShapeRef.new(shape: GetOntologyInductionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourcePolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_task, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTask"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetTaskRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTaskResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:list_agent_contexts, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAgentContexts"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAgentContextsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAgentContextsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_change_set_operations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListChangeSetOperations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListChangeSetOperationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListChangeSetOperationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_change_sets, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListChangeSets"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListChangeSetsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListChangeSetsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_connections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListConnections"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListConnectionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListConnectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_curation_policies, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCurationPolicies"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListCurationPoliciesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCurationPoliciesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_curation_proposals, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCurationProposals"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListCurationProposalsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCurationProposalsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_ontologies, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListOntologies"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListOntologiesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListOntologiesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_ontology_inductions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListOntologyInductions"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListOntologyInductionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListOntologyInductionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_tags_for_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTagsForResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:list_tasks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTasks"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListTasksRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTasksResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:put_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutResourcePolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PutResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: PutResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:put_trace, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutTrace"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PutTraceRequest)
        o.output = Shapes::ShapeRef.new(shape: PutTraceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:reject_curation_proposal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RejectCurationProposal"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RejectCurationProposalRequest)
        o.output = Shapes::ShapeRef.new(shape: RejectCurationProposalResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:search_agent_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchAgentContext"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: SearchAgentContextRequest)
        o.output = Shapes::ShapeRef.new(shape: SearchAgentContextResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:start_ontology_induction, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartOntologyInduction"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartOntologyInductionRequest)
        o.output = Shapes::ShapeRef.new(shape: StartOntologyInductionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:start_task, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartTask"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartTaskRequest)
        o.output = Shapes::ShapeRef.new(shape: StartTaskResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: TagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:traverse_agent_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TraverseAgentContext"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: TraverseAgentContextRequest)
        o.output = Shapes::ShapeRef.new(shape: TraverseAgentContextResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_agent_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAgentContext"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateAgentContextRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAgentContextResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateChangeSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateConnection"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_curation_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateCurationPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateCurationPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateCurationPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)
    end

  end
end
