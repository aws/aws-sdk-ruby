# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::Assurance
  # @api private
  module ClientApi

    include Seahorse::Model

    AcceptInvitationInput = Shapes::StructureShape.new(name: 'AcceptInvitationInput')
    AcceptInvitationOutput = Shapes::StructureShape.new(name: 'AcceptInvitationOutput')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccountFindingsSummary = Shapes::StringShape.new(name: 'AccountFindingsSummary')
    AccountOutcome = Shapes::StructureShape.new(name: 'AccountOutcome')
    AccountOutcomeList = Shapes::ListShape.new(name: 'AccountOutcomeList')
    AccountOutcomeOutcomePercentageFloat = Shapes::FloatShape.new(name: 'AccountOutcomeOutcomePercentageFloat')
    ActionCallDetail = Shapes::StructureShape.new(name: 'ActionCallDetail')
    ActivityAggregationLevel = Shapes::StringShape.new(name: 'ActivityAggregationLevel')
    ActivityAggregationLevelList = Shapes::ListShape.new(name: 'ActivityAggregationLevelList')
    AgentSessionId = Shapes::StringShape.new(name: 'AgentSessionId')
    AgentSessionIdValueList = Shapes::ListShape.new(name: 'AgentSessionIdValueList')
    AggregationLevel = Shapes::StringShape.new(name: 'AggregationLevel')
    AnnotationList = Shapes::ListShape.new(name: 'AnnotationList')
    AnnotationNotes = Shapes::StringShape.new(name: 'AnnotationNotes')
    AnnotationSummary = Shapes::StructureShape.new(name: 'AnnotationSummary')
    ApiActionName = Shapes::StringShape.new(name: 'ApiActionName')
    AssessmentFilter = Shapes::StructureShape.new(name: 'AssessmentFilter')
    AssessmentFilterList = Shapes::ListShape.new(name: 'AssessmentFilterList')
    AssessmentFilterName = Shapes::StringShape.new(name: 'AssessmentFilterName')
    AssessmentId = Shapes::StringShape.new(name: 'AssessmentId')
    AssessmentJournalRecord = Shapes::StructureShape.new(name: 'AssessmentJournalRecord')
    AssessmentJournalRecordList = Shapes::ListShape.new(name: 'AssessmentJournalRecordList')
    AssessmentMode = Shapes::StringShape.new(name: 'AssessmentMode')
    AssessmentOutcomeDataPoint = Shapes::StructureShape.new(name: 'AssessmentOutcomeDataPoint')
    AssessmentOutcomeDataPointList = Shapes::ListShape.new(name: 'AssessmentOutcomeDataPointList')
    AssessmentOutcomeEntry = Shapes::StructureShape.new(name: 'AssessmentOutcomeEntry')
    AssessmentOutcomeEntryList = Shapes::ListShape.new(name: 'AssessmentOutcomeEntryList')
    AssessmentOutcomePeriod = Shapes::StringShape.new(name: 'AssessmentOutcomePeriod')
    AssessmentOutcomeStat = Shapes::StringShape.new(name: 'AssessmentOutcomeStat')
    AssessmentPhase = Shapes::StringShape.new(name: 'AssessmentPhase')
    AssessmentReportContent = Shapes::BlobShape.new(name: 'AssessmentReportContent')
    AssessmentReportContentType = Shapes::StringShape.new(name: 'AssessmentReportContentType')
    AssessmentReportControlIdList = Shapes::ListShape.new(name: 'AssessmentReportControlIdList')
    AssessmentResult = Shapes::StringShape.new(name: 'AssessmentResult')
    AssessmentStatus = Shapes::StringShape.new(name: 'AssessmentStatus')
    AssessmentSummary = Shapes::StructureShape.new(name: 'AssessmentSummary')
    AssessmentSummaryList = Shapes::ListShape.new(name: 'AssessmentSummaryList')
    AssessmentTrigger = Shapes::StringShape.new(name: 'AssessmentTrigger')
    AssignPermissionSetInput = Shapes::StructureShape.new(name: 'AssignPermissionSetInput')
    AssignPermissionSetOutput = Shapes::StructureShape.new(name: 'AssignPermissionSetOutput')
    AssignmentId = Shapes::StringShape.new(name: 'AssignmentId')
    AssignmentIdList = Shapes::ListShape.new(name: 'AssignmentIdList')
    AssignmentScope = Shapes::StructureShape.new(name: 'AssignmentScope')
    AssignmentScopeList = Shapes::ListShape.new(name: 'AssignmentScopeList')
    AuthorizationUrl = Shapes::StringShape.new(name: 'AuthorizationUrl')
    AwsAccountId = Shapes::StringShape.new(name: 'AwsAccountId')
    AwsRegion = Shapes::StringShape.new(name: 'AwsRegion')
    BatchGetCommentError = Shapes::StructureShape.new(name: 'BatchGetCommentError')
    BatchGetCommentErrorList = Shapes::ListShape.new(name: 'BatchGetCommentErrorList')
    BatchGetCommentInput = Shapes::StructureShape.new(name: 'BatchGetCommentInput')
    BatchGetCommentOutput = Shapes::StructureShape.new(name: 'BatchGetCommentOutput')
    BatchGetControlError = Shapes::StructureShape.new(name: 'BatchGetControlError')
    BatchGetControlErrorList = Shapes::ListShape.new(name: 'BatchGetControlErrorList')
    BatchGetControlInput = Shapes::StructureShape.new(name: 'BatchGetControlInput')
    BatchGetControlOutput = Shapes::StructureShape.new(name: 'BatchGetControlOutput')
    BatchGetTaskError = Shapes::StructureShape.new(name: 'BatchGetTaskError')
    BatchGetTaskErrorList = Shapes::ListShape.new(name: 'BatchGetTaskErrorList')
    BatchGetTaskInput = Shapes::StructureShape.new(name: 'BatchGetTaskInput')
    BatchGetTaskOutput = Shapes::StructureShape.new(name: 'BatchGetTaskOutput')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    ChatAuthor = Shapes::StringShape.new(name: 'ChatAuthor')
    ChatChunkEvent = Shapes::StructureShape.new(name: 'ChatChunkEvent')
    ChatContent = Shapes::StringShape.new(name: 'ChatContent')
    ChatErrorEvent = Shapes::StructureShape.new(name: 'ChatErrorEvent')
    ChatEventStream = Shapes::StructureShape.new(name: 'ChatEventStream')
    ChatInput = Shapes::StructureShape.new(name: 'ChatInput')
    ChatInputContent = Shapes::StringShape.new(name: 'ChatInputContent')
    ChatMessage = Shapes::StructureShape.new(name: 'ChatMessage')
    ChatMessageContent = Shapes::StringShape.new(name: 'ChatMessageContent')
    ChatMessageList = Shapes::ListShape.new(name: 'ChatMessageList')
    ChatOutput = Shapes::StructureShape.new(name: 'ChatOutput')
    ChatResponseEvent = Shapes::StructureShape.new(name: 'ChatResponseEvent')
    ChatSequenceNumber = Shapes::IntegerShape.new(name: 'ChatSequenceNumber')
    ChatSessionId = Shapes::StringShape.new(name: 'ChatSessionId')
    ChatSessionSummary = Shapes::StructureShape.new(name: 'ChatSessionSummary')
    ChatSessionSummaryList = Shapes::ListShape.new(name: 'ChatSessionSummaryList')
    ChatToolCallEvent = Shapes::StructureShape.new(name: 'ChatToolCallEvent')
    ChatToolCallEventEventDescriptionString = Shapes::StringShape.new(name: 'ChatToolCallEventEventDescriptionString')
    CloudFormationResourceType = Shapes::StringShape.new(name: 'CloudFormationResourceType')
    Comment = Shapes::StructureShape.new(name: 'Comment')
    CommentContent = Shapes::StringShape.new(name: 'CommentContent')
    CommentFilter = Shapes::StructureShape.new(name: 'CommentFilter')
    CommentFilterList = Shapes::ListShape.new(name: 'CommentFilterList')
    CommentFilterName = Shapes::StringShape.new(name: 'CommentFilterName')
    CommentId = Shapes::StringShape.new(name: 'CommentId')
    CommentKey = Shapes::StructureShape.new(name: 'CommentKey')
    CommentKeyList = Shapes::ListShape.new(name: 'CommentKeyList')
    CommentList = Shapes::ListShape.new(name: 'CommentList')
    CommentSummary = Shapes::StructureShape.new(name: 'CommentSummary')
    CommentSummaryList = Shapes::ListShape.new(name: 'CommentSummaryList')
    ComplianceStatus = Shapes::StringShape.new(name: 'ComplianceStatus')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConnectionFilter = Shapes::StructureShape.new(name: 'ConnectionFilter')
    ConnectionFilterList = Shapes::ListShape.new(name: 'ConnectionFilterList')
    ConnectionFilterName = Shapes::StringShape.new(name: 'ConnectionFilterName')
    ConnectionId = Shapes::StringShape.new(name: 'ConnectionId')
    ConnectionItem = Shapes::StructureShape.new(name: 'ConnectionItem')
    ConnectionItemId = Shapes::StringShape.new(name: 'ConnectionItemId')
    ConnectionItemKind = Shapes::StringShape.new(name: 'ConnectionItemKind')
    ConnectionItemList = Shapes::ListShape.new(name: 'ConnectionItemList')
    ConnectionItemName = Shapes::StringShape.new(name: 'ConnectionItemName')
    ConnectionItemUrl = Shapes::StringShape.new(name: 'ConnectionItemUrl')
    ConnectionList = Shapes::ListShape.new(name: 'ConnectionList')
    ConnectionProviderConfig = Shapes::UnionShape.new(name: 'ConnectionProviderConfig')
    ConnectionProviderKey = Shapes::UnionShape.new(name: 'ConnectionProviderKey')
    ConnectionStatus = Shapes::StringShape.new(name: 'ConnectionStatus')
    ConnectionType = Shapes::StringShape.new(name: 'ConnectionType')
    Control = Shapes::StructureShape.new(name: 'Control')
    ControlDescription = Shapes::StringShape.new(name: 'ControlDescription')
    ControlGroup = Shapes::StructureShape.new(name: 'ControlGroup')
    ControlGroupSummary = Shapes::StructureShape.new(name: 'ControlGroupSummary')
    ControlGroupSummaryList = Shapes::ListShape.new(name: 'ControlGroupSummaryList')
    ControlID = Shapes::StringShape.new(name: 'ControlID')
    ControlIntent = Shapes::StringShape.new(name: 'ControlIntent')
    ControlIntentList = Shapes::ListShape.new(name: 'ControlIntentList')
    ControlKey = Shapes::StructureShape.new(name: 'ControlKey')
    ControlKeyList = Shapes::ListShape.new(name: 'ControlKeyList')
    ControlList = Shapes::ListShape.new(name: 'ControlList')
    ControlReference = Shapes::StructureShape.new(name: 'ControlReference')
    ControlReferenceDetail = Shapes::StructureShape.new(name: 'ControlReferenceDetail')
    ControlReferenceDetailControlIdString = Shapes::StringShape.new(name: 'ControlReferenceDetailControlIdString')
    ControlReferenceDetailFrameworkString = Shapes::StringShape.new(name: 'ControlReferenceDetailFrameworkString')
    ControlReferenceDetailFrameworkVersionString = Shapes::StringShape.new(name: 'ControlReferenceDetailFrameworkVersionString')
    ControlReferenceDetailList = Shapes::ListShape.new(name: 'ControlReferenceDetailList')
    ControlReferenceList = Shapes::ListShape.new(name: 'ControlReferenceList')
    ControlSummary = Shapes::StructureShape.new(name: 'ControlSummary')
    ControlSummaryList = Shapes::ListShape.new(name: 'ControlSummaryList')
    ControlTitle = Shapes::StringShape.new(name: 'ControlTitle')
    ControlType = Shapes::StringShape.new(name: 'ControlType')
    CoverageStatus = Shapes::StringShape.new(name: 'CoverageStatus')
    CreateCommentInput = Shapes::StructureShape.new(name: 'CreateCommentInput')
    CreateCommentOutput = Shapes::StructureShape.new(name: 'CreateCommentOutput')
    CreateControlGroupInput = Shapes::StructureShape.new(name: 'CreateControlGroupInput')
    CreateControlGroupOutput = Shapes::StructureShape.new(name: 'CreateControlGroupOutput')
    CreateControlInput = Shapes::StructureShape.new(name: 'CreateControlInput')
    CreateControlOutput = Shapes::StructureShape.new(name: 'CreateControlOutput')
    CreateEnvironmentConnectionInput = Shapes::StructureShape.new(name: 'CreateEnvironmentConnectionInput')
    CreateEnvironmentConnectionOutput = Shapes::StructureShape.new(name: 'CreateEnvironmentConnectionOutput')
    CreateEnvironmentInput = Shapes::StructureShape.new(name: 'CreateEnvironmentInput')
    CreateEnvironmentOutput = Shapes::StructureShape.new(name: 'CreateEnvironmentOutput')
    CreateFrameworkInput = Shapes::StructureShape.new(name: 'CreateFrameworkInput')
    CreateFrameworkOutput = Shapes::StructureShape.new(name: 'CreateFrameworkOutput')
    CreateInvitationInput = Shapes::StructureShape.new(name: 'CreateInvitationInput')
    CreateInvitationOutput = Shapes::StructureShape.new(name: 'CreateInvitationOutput')
    CreatePermissionSetInput = Shapes::StructureShape.new(name: 'CreatePermissionSetInput')
    CreatePermissionSetOutput = Shapes::StructureShape.new(name: 'CreatePermissionSetOutput')
    CreateProjectInput = Shapes::StructureShape.new(name: 'CreateProjectInput')
    CreateProjectOutput = Shapes::StructureShape.new(name: 'CreateProjectOutput')
    DeleteCommentInput = Shapes::StructureShape.new(name: 'DeleteCommentInput')
    DeleteCommentOutput = Shapes::StructureShape.new(name: 'DeleteCommentOutput')
    DeleteControlGroupInput = Shapes::StructureShape.new(name: 'DeleteControlGroupInput')
    DeleteControlGroupOutput = Shapes::StructureShape.new(name: 'DeleteControlGroupOutput')
    DeleteControlInput = Shapes::StructureShape.new(name: 'DeleteControlInput')
    DeleteControlOutput = Shapes::StructureShape.new(name: 'DeleteControlOutput')
    DeleteEnvironmentConnectionInput = Shapes::StructureShape.new(name: 'DeleteEnvironmentConnectionInput')
    DeleteEnvironmentConnectionOutput = Shapes::StructureShape.new(name: 'DeleteEnvironmentConnectionOutput')
    DeleteEnvironmentInput = Shapes::StructureShape.new(name: 'DeleteEnvironmentInput')
    DeleteEnvironmentOutput = Shapes::StructureShape.new(name: 'DeleteEnvironmentOutput')
    DeleteEvidenceInput = Shapes::StructureShape.new(name: 'DeleteEvidenceInput')
    DeleteEvidenceOutput = Shapes::StructureShape.new(name: 'DeleteEvidenceOutput')
    DeleteFrameworkInput = Shapes::StructureShape.new(name: 'DeleteFrameworkInput')
    DeleteFrameworkOutput = Shapes::StructureShape.new(name: 'DeleteFrameworkOutput')
    DeleteInvitationInput = Shapes::StructureShape.new(name: 'DeleteInvitationInput')
    DeleteInvitationOutput = Shapes::StructureShape.new(name: 'DeleteInvitationOutput')
    DeletePermissionSetInput = Shapes::StructureShape.new(name: 'DeletePermissionSetInput')
    DeletePermissionSetOutput = Shapes::StructureShape.new(name: 'DeletePermissionSetOutput')
    DeleteProjectInput = Shapes::StructureShape.new(name: 'DeleteProjectInput')
    DeleteProjectOutput = Shapes::StructureShape.new(name: 'DeleteProjectOutput')
    DeregisterOrganizationDelegatedAdminInput = Shapes::StructureShape.new(name: 'DeregisterOrganizationDelegatedAdminInput')
    DeregisterOrganizationDelegatedAdminOutput = Shapes::StructureShape.new(name: 'DeregisterOrganizationDelegatedAdminOutput')
    DisableFrameworkInput = Shapes::StructureShape.new(name: 'DisableFrameworkInput')
    DisableFrameworkOutput = Shapes::StructureShape.new(name: 'DisableFrameworkOutput')
    DiscoveredResource = Shapes::StructureShape.new(name: 'DiscoveredResource')
    DiscoveredResourceList = Shapes::ListShape.new(name: 'DiscoveredResourceList')
    DisplayOrder = Shapes::IntegerShape.new(name: 'DisplayOrder')
    DomainIdentifier = Shapes::StringShape.new(name: 'DomainIdentifier')
    DomainPrefix = Shapes::StringShape.new(name: 'DomainPrefix')
    Double = Shapes::FloatShape.new(name: 'Double')
    EnableFrameworkInput = Shapes::StructureShape.new(name: 'EnableFrameworkInput')
    EnableFrameworkOutput = Shapes::StructureShape.new(name: 'EnableFrameworkOutput')
    EnabledFrameworkFilter = Shapes::StructureShape.new(name: 'EnabledFrameworkFilter')
    EnabledFrameworkFilterList = Shapes::ListShape.new(name: 'EnabledFrameworkFilterList')
    EnabledFrameworkFilterName = Shapes::StringShape.new(name: 'EnabledFrameworkFilterName')
    EnabledFrameworkSummary = Shapes::StructureShape.new(name: 'EnabledFrameworkSummary')
    EnabledFrameworkSummaryList = Shapes::ListShape.new(name: 'EnabledFrameworkSummaryList')
    EntraTenantId = Shapes::StringShape.new(name: 'EntraTenantId')
    Environment = Shapes::StructureShape.new(name: 'Environment')
    EnvironmentArn = Shapes::StringShape.new(name: 'EnvironmentArn')
    EnvironmentConnectionSummary = Shapes::StructureShape.new(name: 'EnvironmentConnectionSummary')
    EnvironmentDescription = Shapes::StringShape.new(name: 'EnvironmentDescription')
    EnvironmentId = Shapes::StringShape.new(name: 'EnvironmentId')
    EnvironmentLookup = Shapes::UnionShape.new(name: 'EnvironmentLookup')
    EnvironmentName = Shapes::StringShape.new(name: 'EnvironmentName')
    EnvironmentScope = Shapes::StringShape.new(name: 'EnvironmentScope')
    EnvironmentStatus = Shapes::StringShape.new(name: 'EnvironmentStatus')
    EnvironmentSummary = Shapes::StructureShape.new(name: 'EnvironmentSummary')
    EnvironmentSummaryList = Shapes::ListShape.new(name: 'EnvironmentSummaryList')
    EvidenceContent = Shapes::BlobShape.new(name: 'EvidenceContent')
    EvidenceDescription = Shapes::StringShape.new(name: 'EvidenceDescription')
    EvidenceFilter = Shapes::StructureShape.new(name: 'EvidenceFilter')
    EvidenceFilterList = Shapes::ListShape.new(name: 'EvidenceFilterList')
    EvidenceFilterName = Shapes::StringShape.new(name: 'EvidenceFilterName')
    EvidencePurpose = Shapes::StringShape.new(name: 'EvidencePurpose')
    EvidenceReference = Shapes::StringShape.new(name: 'EvidenceReference')
    EvidenceStatus = Shapes::StringShape.new(name: 'EvidenceStatus')
    EvidenceSummary = Shapes::StructureShape.new(name: 'EvidenceSummary')
    EvidenceSummaryList = Shapes::ListShape.new(name: 'EvidenceSummaryList')
    EvidenceTitle = Shapes::StringShape.new(name: 'EvidenceTitle')
    ExpectedBucketOwner = Shapes::StringShape.new(name: 'ExpectedBucketOwner')
    ExportFailureMessage = Shapes::StringShape.new(name: 'ExportFailureMessage')
    ExportFailureReason = Shapes::StringShape.new(name: 'ExportFailureReason')
    ExportId = Shapes::StringShape.new(name: 'ExportId')
    ExportStatus = Shapes::StringShape.new(name: 'ExportStatus')
    FilterValue = Shapes::StringShape.new(name: 'FilterValue')
    FilterValueList = Shapes::ListShape.new(name: 'FilterValueList')
    Float = Shapes::FloatShape.new(name: 'Float')
    Framework = Shapes::StructureShape.new(name: 'Framework')
    FrameworkDescription = Shapes::StringShape.new(name: 'FrameworkDescription')
    FrameworkName = Shapes::StringShape.new(name: 'FrameworkName')
    FrameworkSummary = Shapes::StructureShape.new(name: 'FrameworkSummary')
    FrameworkSummaryList = Shapes::ListShape.new(name: 'FrameworkSummaryList')
    FrameworkTitle = Shapes::StringShape.new(name: 'FrameworkTitle')
    FrameworkType = Shapes::StringShape.new(name: 'FrameworkType')
    FrameworkVersion = Shapes::StringShape.new(name: 'FrameworkVersion')
    GetAnnotationInput = Shapes::StructureShape.new(name: 'GetAnnotationInput')
    GetAnnotationOutput = Shapes::StructureShape.new(name: 'GetAnnotationOutput')
    GetAssessmentInput = Shapes::StructureShape.new(name: 'GetAssessmentInput')
    GetAssessmentOutput = Shapes::StructureShape.new(name: 'GetAssessmentOutput')
    GetAssessmentReportContentInput = Shapes::StructureShape.new(name: 'GetAssessmentReportContentInput')
    GetAssessmentReportContentOutput = Shapes::StructureShape.new(name: 'GetAssessmentReportContentOutput')
    GetAssessmentReportExportInput = Shapes::StructureShape.new(name: 'GetAssessmentReportExportInput')
    GetAssessmentReportExportOutput = Shapes::StructureShape.new(name: 'GetAssessmentReportExportOutput')
    GetChatMessagesInput = Shapes::StructureShape.new(name: 'GetChatMessagesInput')
    GetChatMessagesOutput = Shapes::StructureShape.new(name: 'GetChatMessagesOutput')
    GetCommentInput = Shapes::StructureShape.new(name: 'GetCommentInput')
    GetCommentOutput = Shapes::StructureShape.new(name: 'GetCommentOutput')
    GetControlGroupInput = Shapes::StructureShape.new(name: 'GetControlGroupInput')
    GetControlGroupOutput = Shapes::StructureShape.new(name: 'GetControlGroupOutput')
    GetControlInput = Shapes::StructureShape.new(name: 'GetControlInput')
    GetControlOutput = Shapes::StructureShape.new(name: 'GetControlOutput')
    GetControlStatusInput = Shapes::StructureShape.new(name: 'GetControlStatusInput')
    GetControlStatusOutput = Shapes::StructureShape.new(name: 'GetControlStatusOutput')
    GetEnvironmentInput = Shapes::StructureShape.new(name: 'GetEnvironmentInput')
    GetEnvironmentOutput = Shapes::StructureShape.new(name: 'GetEnvironmentOutput')
    GetEvidenceContentInput = Shapes::StructureShape.new(name: 'GetEvidenceContentInput')
    GetEvidenceContentOutput = Shapes::StructureShape.new(name: 'GetEvidenceContentOutput')
    GetEvidenceInput = Shapes::StructureShape.new(name: 'GetEvidenceInput')
    GetEvidenceOutput = Shapes::StructureShape.new(name: 'GetEvidenceOutput')
    GetFrameworkInput = Shapes::StructureShape.new(name: 'GetFrameworkInput')
    GetFrameworkOutput = Shapes::StructureShape.new(name: 'GetFrameworkOutput')
    GetInvitationInput = Shapes::StructureShape.new(name: 'GetInvitationInput')
    GetInvitationOutput = Shapes::StructureShape.new(name: 'GetInvitationOutput')
    GetPermissionSetInput = Shapes::StructureShape.new(name: 'GetPermissionSetInput')
    GetPermissionSetOutput = Shapes::StructureShape.new(name: 'GetPermissionSetOutput')
    GetProjectInput = Shapes::StructureShape.new(name: 'GetProjectInput')
    GetProjectOutput = Shapes::StructureShape.new(name: 'GetProjectOutput')
    GetResourceActivitiesQueryResultsInput = Shapes::StructureShape.new(name: 'GetResourceActivitiesQueryResultsInput')
    GetResourceActivitiesQueryResultsOutput = Shapes::StructureShape.new(name: 'GetResourceActivitiesQueryResultsOutput')
    GetTaskInput = Shapes::StructureShape.new(name: 'GetTaskInput')
    GetTaskOutput = Shapes::StructureShape.new(name: 'GetTaskOutput')
    GitHubAccount = Shapes::StringShape.new(name: 'GitHubAccount')
    GitHubConnectionConfig = Shapes::StructureShape.new(name: 'GitHubConnectionConfig')
    GitHubConnectionDetails = Shapes::StructureShape.new(name: 'GitHubConnectionDetails')
    GitHubConnectionKey = Shapes::StructureShape.new(name: 'GitHubConnectionKey')
    IamRoleArn = Shapes::StringShape.new(name: 'IamRoleArn')
    IdentityCenterInstanceArn = Shapes::StringShape.new(name: 'IdentityCenterInstanceArn')
    IdentityStoreApplicationArn = Shapes::StringShape.new(name: 'IdentityStoreApplicationArn')
    IdentityStoreConfig = Shapes::StructureShape.new(name: 'IdentityStoreConfig')
    IdentityStoreInfo = Shapes::StructureShape.new(name: 'IdentityStoreInfo')
    IdentityStoreUpdate = Shapes::UnionShape.new(name: 'IdentityStoreUpdate')
    InboundInvitationSummary = Shapes::StructureShape.new(name: 'InboundInvitationSummary')
    InboundInvitationSummaryList = Shapes::ListShape.new(name: 'InboundInvitationSummaryList')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    IntegrityException = Shapes::StructureShape.new(name: 'IntegrityException')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    InvitationStatus = Shapes::StringShape.new(name: 'InvitationStatus')
    InvitationSummary = Shapes::StructureShape.new(name: 'InvitationSummary')
    InvitationSummaryList = Shapes::ListShape.new(name: 'InvitationSummaryList')
    InviteeAccountId = Shapes::StringShape.new(name: 'InviteeAccountId')
    JournalRecordType = Shapes::StringShape.new(name: 'JournalRecordType')
    Justification = Shapes::StringShape.new(name: 'Justification')
    KmsKeyArn = Shapes::StringShape.new(name: 'KmsKeyArn')
    LinkMode = Shapes::StringShape.new(name: 'LinkMode')
    LinkSource = Shapes::StringShape.new(name: 'LinkSource')
    ListAssessmentAnnotationsInput = Shapes::StructureShape.new(name: 'ListAssessmentAnnotationsInput')
    ListAssessmentAnnotationsOutput = Shapes::StructureShape.new(name: 'ListAssessmentAnnotationsOutput')
    ListAssessmentJournalRecordsInput = Shapes::StructureShape.new(name: 'ListAssessmentJournalRecordsInput')
    ListAssessmentJournalRecordsOutput = Shapes::StructureShape.new(name: 'ListAssessmentJournalRecordsOutput')
    ListAssessmentOutcomesInput = Shapes::StructureShape.new(name: 'ListAssessmentOutcomesInput')
    ListAssessmentOutcomesOutput = Shapes::StructureShape.new(name: 'ListAssessmentOutcomesOutput')
    ListAssessmentsInput = Shapes::StructureShape.new(name: 'ListAssessmentsInput')
    ListAssessmentsOutput = Shapes::StructureShape.new(name: 'ListAssessmentsOutput')
    ListChatSessionsInput = Shapes::StructureShape.new(name: 'ListChatSessionsInput')
    ListChatSessionsOutput = Shapes::StructureShape.new(name: 'ListChatSessionsOutput')
    ListCommentsInput = Shapes::StructureShape.new(name: 'ListCommentsInput')
    ListCommentsOutput = Shapes::StructureShape.new(name: 'ListCommentsOutput')
    ListConnectionItemsInput = Shapes::StructureShape.new(name: 'ListConnectionItemsInput')
    ListConnectionItemsOutput = Shapes::StructureShape.new(name: 'ListConnectionItemsOutput')
    ListControlGroupsInput = Shapes::StructureShape.new(name: 'ListControlGroupsInput')
    ListControlGroupsOutput = Shapes::StructureShape.new(name: 'ListControlGroupsOutput')
    ListControlResourcesInput = Shapes::StructureShape.new(name: 'ListControlResourcesInput')
    ListControlResourcesOutput = Shapes::StructureShape.new(name: 'ListControlResourcesOutput')
    ListControlsInput = Shapes::StructureShape.new(name: 'ListControlsInput')
    ListControlsOutput = Shapes::StructureShape.new(name: 'ListControlsOutput')
    ListDiscoveredResourcesInput = Shapes::StructureShape.new(name: 'ListDiscoveredResourcesInput')
    ListDiscoveredResourcesOutput = Shapes::StructureShape.new(name: 'ListDiscoveredResourcesOutput')
    ListEnabledFrameworksInput = Shapes::StructureShape.new(name: 'ListEnabledFrameworksInput')
    ListEnabledFrameworksOutput = Shapes::StructureShape.new(name: 'ListEnabledFrameworksOutput')
    ListEnvironmentConnectionsInput = Shapes::StructureShape.new(name: 'ListEnvironmentConnectionsInput')
    ListEnvironmentConnectionsOutput = Shapes::StructureShape.new(name: 'ListEnvironmentConnectionsOutput')
    ListEnvironmentsInput = Shapes::StructureShape.new(name: 'ListEnvironmentsInput')
    ListEnvironmentsOutput = Shapes::StructureShape.new(name: 'ListEnvironmentsOutput')
    ListEvidenceAnnotationsInput = Shapes::StructureShape.new(name: 'ListEvidenceAnnotationsInput')
    ListEvidenceAnnotationsOutput = Shapes::StructureShape.new(name: 'ListEvidenceAnnotationsOutput')
    ListEvidenceInput = Shapes::StructureShape.new(name: 'ListEvidenceInput')
    ListEvidenceOutput = Shapes::StructureShape.new(name: 'ListEvidenceOutput')
    ListFrameworksInput = Shapes::StructureShape.new(name: 'ListFrameworksInput')
    ListFrameworksOutput = Shapes::StructureShape.new(name: 'ListFrameworksOutput')
    ListInboundInvitationsInput = Shapes::StructureShape.new(name: 'ListInboundInvitationsInput')
    ListInboundInvitationsOutput = Shapes::StructureShape.new(name: 'ListInboundInvitationsOutput')
    ListOutboundInvitationsInput = Shapes::StructureShape.new(name: 'ListOutboundInvitationsInput')
    ListOutboundInvitationsOutput = Shapes::StructureShape.new(name: 'ListOutboundInvitationsOutput')
    ListPermissionSetAssignmentsInput = Shapes::StructureShape.new(name: 'ListPermissionSetAssignmentsInput')
    ListPermissionSetAssignmentsOutput = Shapes::StructureShape.new(name: 'ListPermissionSetAssignmentsOutput')
    ListPermissionSetsInput = Shapes::StructureShape.new(name: 'ListPermissionSetsInput')
    ListPermissionSetsOutput = Shapes::StructureShape.new(name: 'ListPermissionSetsOutput')
    ListProjectsInput = Shapes::StructureShape.new(name: 'ListProjectsInput')
    ListProjectsOutput = Shapes::StructureShape.new(name: 'ListProjectsOutput')
    ListTagsForResourceInput = Shapes::StructureShape.new(name: 'ListTagsForResourceInput')
    ListTagsForResourceOutput = Shapes::StructureShape.new(name: 'ListTagsForResourceOutput')
    ListTaskHistoryInput = Shapes::StructureShape.new(name: 'ListTaskHistoryInput')
    ListTaskHistoryOutput = Shapes::StructureShape.new(name: 'ListTaskHistoryOutput')
    ListTasksInput = Shapes::StructureShape.new(name: 'ListTasksInput')
    ListTasksOutput = Shapes::StructureShape.new(name: 'ListTasksOutput')
    Long = Shapes::IntegerShape.new(name: 'Long')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    OptionalKmsKeyArn = Shapes::StringShape.new(name: 'OptionalKmsKeyArn')
    OrganizationId = Shapes::StringShape.new(name: 'OrganizationId')
    OrganizationSummary = Shapes::StructureShape.new(name: 'OrganizationSummary')
    OrganizationSummaryEvaluatedAccountsInteger = Shapes::IntegerShape.new(name: 'OrganizationSummaryEvaluatedAccountsInteger')
    OrganizationSummaryFailedCountInteger = Shapes::IntegerShape.new(name: 'OrganizationSummaryFailedCountInteger')
    OrganizationSummaryFailedRunCountInteger = Shapes::IntegerShape.new(name: 'OrganizationSummaryFailedRunCountInteger')
    OrganizationSummaryNotApplicableCountInteger = Shapes::IntegerShape.new(name: 'OrganizationSummaryNotApplicableCountInteger')
    OrganizationSummaryPartiallyPassedCountInteger = Shapes::IntegerShape.new(name: 'OrganizationSummaryPartiallyPassedCountInteger')
    OrganizationSummaryPassedCountInteger = Shapes::IntegerShape.new(name: 'OrganizationSummaryPassedCountInteger')
    OrganizationSummaryTotalAccountsInteger = Shapes::IntegerShape.new(name: 'OrganizationSummaryTotalAccountsInteger')
    OrganizationalUnitId = Shapes::StringShape.new(name: 'OrganizationalUnitId')
    OrganizationalUnitIdList = Shapes::ListShape.new(name: 'OrganizationalUnitIdList')
    OrganizationalUnitIdsUpdate = Shapes::UnionShape.new(name: 'OrganizationalUnitIdsUpdate')
    PaginationToken = Shapes::StringShape.new(name: 'PaginationToken')
    Permission = Shapes::StringShape.new(name: 'Permission')
    PermissionSetAssignment = Shapes::StructureShape.new(name: 'PermissionSetAssignment')
    PermissionSetAssignmentList = Shapes::ListShape.new(name: 'PermissionSetAssignmentList')
    PermissionSetDescription = Shapes::StringShape.new(name: 'PermissionSetDescription')
    PermissionSetDetail = Shapes::StructureShape.new(name: 'PermissionSetDetail')
    PermissionSetId = Shapes::StringShape.new(name: 'PermissionSetId')
    PermissionSetName = Shapes::StringShape.new(name: 'PermissionSetName')
    PermissionSetSummary = Shapes::StructureShape.new(name: 'PermissionSetSummary')
    PermissionSetSummaryList = Shapes::ListShape.new(name: 'PermissionSetSummaryList')
    PermissionSetSummaryPermissionCountInteger = Shapes::IntegerShape.new(name: 'PermissionSetSummaryPermissionCountInteger')
    PermissionsList = Shapes::ListShape.new(name: 'PermissionsList')
    PrincipalId = Shapes::StringShape.new(name: 'PrincipalId')
    PrincipalType = Shapes::StringShape.new(name: 'PrincipalType')
    ProjectName = Shapes::StringShape.new(name: 'ProjectName')
    ProjectSummary = Shapes::StructureShape.new(name: 'ProjectSummary')
    ProjectSummaryList = Shapes::ListShape.new(name: 'ProjectSummaryList')
    PublishFrameworkInput = Shapes::StructureShape.new(name: 'PublishFrameworkInput')
    PublishFrameworkOutput = Shapes::StructureShape.new(name: 'PublishFrameworkOutput')
    PutControlStatusOverrideInput = Shapes::StructureShape.new(name: 'PutControlStatusOverrideInput')
    PutControlStatusOverrideOutput = Shapes::StructureShape.new(name: 'PutControlStatusOverrideOutput')
    PutEvidenceInput = Shapes::StructureShape.new(name: 'PutEvidenceInput')
    PutEvidenceOutput = Shapes::StructureShape.new(name: 'PutEvidenceOutput')
    RegionList = Shapes::ListShape.new(name: 'RegionList')
    RegisterOrganizationDelegatedAdminInput = Shapes::StructureShape.new(name: 'RegisterOrganizationDelegatedAdminInput')
    RegisterOrganizationDelegatedAdminOutput = Shapes::StructureShape.new(name: 'RegisterOrganizationDelegatedAdminOutput')
    RejectInvitationInput = Shapes::StructureShape.new(name: 'RejectInvitationInput')
    RejectInvitationOutput = Shapes::StructureShape.new(name: 'RejectInvitationOutput')
    ReleaseStatus = Shapes::StringShape.new(name: 'ReleaseStatus')
    Requirement = Shapes::StructureShape.new(name: 'Requirement')
    RequirementComplianceStatus = Shapes::StringShape.new(name: 'RequirementComplianceStatus')
    RequirementDescription = Shapes::StringShape.new(name: 'RequirementDescription')
    RequirementId = Shapes::StringShape.new(name: 'RequirementId')
    RequirementList = Shapes::ListShape.new(name: 'RequirementList')
    RequirementRationale = Shapes::StringShape.new(name: 'RequirementRationale')
    RequirementStatus = Shapes::StructureShape.new(name: 'RequirementStatus')
    RequirementStatusList = Shapes::ListShape.new(name: 'RequirementStatusList')
    ResourceAccessType = Shapes::StringShape.new(name: 'ResourceAccessType')
    ResourceActivitiesEntry = Shapes::UnionShape.new(name: 'ResourceActivitiesEntry')
    ResourceActivitiesEntryList = Shapes::ListShape.new(name: 'ResourceActivitiesEntryList')
    ResourceActivitiesFilter = Shapes::StructureShape.new(name: 'ResourceActivitiesFilter')
    ResourceActivitiesFilterList = Shapes::ListShape.new(name: 'ResourceActivitiesFilterList')
    ResourceActivitiesFilterName = Shapes::StringShape.new(name: 'ResourceActivitiesFilterName')
    ResourceActivitiesQueryId = Shapes::StringShape.new(name: 'ResourceActivitiesQueryId')
    ResourceActivitiesQueryStatus = Shapes::StringShape.new(name: 'ResourceActivitiesQueryStatus')
    ResourceArn = Shapes::StringShape.new(name: 'ResourceArn')
    ResourceCallDetail = Shapes::StructureShape.new(name: 'ResourceCallDetail')
    ResourceFilter = Shapes::StringShape.new(name: 'ResourceFilter')
    ResourceFiltersList = Shapes::ListShape.new(name: 'ResourceFiltersList')
    ResourceIdentifier = Shapes::StringShape.new(name: 'ResourceIdentifier')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    RevokePermissionSetInput = Shapes::StructureShape.new(name: 'RevokePermissionSetInput')
    RevokePermissionSetOutput = Shapes::StructureShape.new(name: 'RevokePermissionSetOutput')
    S3ConnectionConfig = Shapes::StructureShape.new(name: 'S3ConnectionConfig')
    S3ConnectionDetails = Shapes::StructureShape.new(name: 'S3ConnectionDetails')
    S3ConnectionKey = Shapes::StructureShape.new(name: 'S3ConnectionKey')
    S3Uri = Shapes::StringShape.new(name: 'S3Uri')
    ScopeId = Shapes::StringShape.new(name: 'ScopeId')
    ScopeType = Shapes::StringShape.new(name: 'ScopeType')
    ServiceEndpointName = Shapes::StringShape.new(name: 'ServiceEndpointName')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SessionDetail = Shapes::StructureShape.new(name: 'SessionDetail')
    SharePointConnectionConfig = Shapes::StructureShape.new(name: 'SharePointConnectionConfig')
    SharePointConnectionDetails = Shapes::StructureShape.new(name: 'SharePointConnectionDetails')
    SharePointConnectionKey = Shapes::StructureShape.new(name: 'SharePointConnectionKey')
    SiteUrl = Shapes::StringShape.new(name: 'SiteUrl')
    SiteUrlList = Shapes::ListShape.new(name: 'SiteUrlList')
    SourceUri = Shapes::StringShape.new(name: 'SourceUri')
    StartAssessmentInput = Shapes::StructureShape.new(name: 'StartAssessmentInput')
    StartAssessmentInputContextString = Shapes::StringShape.new(name: 'StartAssessmentInputContextString')
    StartAssessmentOutput = Shapes::StructureShape.new(name: 'StartAssessmentOutput')
    StartAssessmentReportExportInput = Shapes::StructureShape.new(name: 'StartAssessmentReportExportInput')
    StartAssessmentReportExportOutput = Shapes::StructureShape.new(name: 'StartAssessmentReportExportOutput')
    StartResourceActivitiesQueryInput = Shapes::StructureShape.new(name: 'StartResourceActivitiesQueryInput')
    StartResourceActivitiesQueryOutput = Shapes::StructureShape.new(name: 'StartResourceActivitiesQueryOutput')
    StatusOverride = Shapes::StructureShape.new(name: 'StatusOverride')
    StatusOverrideActor = Shapes::StringShape.new(name: 'StatusOverrideActor')
    StatusOverrideType = Shapes::StringShape.new(name: 'StatusOverrideType')
    String = Shapes::StringShape.new(name: 'String')
    Tag = Shapes::StructureShape.new(name: 'Tag')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagList = Shapes::ListShape.new(name: 'TagList')
    TagResourceInput = Shapes::StructureShape.new(name: 'TagResourceInput')
    TagResourceOutput = Shapes::StructureShape.new(name: 'TagResourceOutput')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    Task = Shapes::StructureShape.new(name: 'Task')
    TaskDescription = Shapes::StringShape.new(name: 'TaskDescription')
    TaskFilter = Shapes::StructureShape.new(name: 'TaskFilter')
    TaskFilterList = Shapes::ListShape.new(name: 'TaskFilterList')
    TaskFilterName = Shapes::StringShape.new(name: 'TaskFilterName')
    TaskHistoryComment = Shapes::StringShape.new(name: 'TaskHistoryComment')
    TaskHistoryEntry = Shapes::StructureShape.new(name: 'TaskHistoryEntry')
    TaskHistoryEntryList = Shapes::ListShape.new(name: 'TaskHistoryEntryList')
    TaskId = Shapes::StringShape.new(name: 'TaskId')
    TaskKey = Shapes::StructureShape.new(name: 'TaskKey')
    TaskKeyList = Shapes::ListShape.new(name: 'TaskKeyList')
    TaskList = Shapes::ListShape.new(name: 'TaskList')
    TaskPriority = Shapes::StringShape.new(name: 'TaskPriority')
    TaskStatus = Shapes::StringShape.new(name: 'TaskStatus')
    TaskSummary = Shapes::StructureShape.new(name: 'TaskSummary')
    TaskSummaryList = Shapes::ListShape.new(name: 'TaskSummaryList')
    TaskTitle = Shapes::StringShape.new(name: 'TaskTitle')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    UntagResourceInput = Shapes::StructureShape.new(name: 'UntagResourceInput')
    UntagResourceOutput = Shapes::StructureShape.new(name: 'UntagResourceOutput')
    UpdateCommentInput = Shapes::StructureShape.new(name: 'UpdateCommentInput')
    UpdateCommentOutput = Shapes::StructureShape.new(name: 'UpdateCommentOutput')
    UpdateControlGroupInput = Shapes::StructureShape.new(name: 'UpdateControlGroupInput')
    UpdateControlGroupOutput = Shapes::StructureShape.new(name: 'UpdateControlGroupOutput')
    UpdateControlInput = Shapes::StructureShape.new(name: 'UpdateControlInput')
    UpdateControlOutput = Shapes::StructureShape.new(name: 'UpdateControlOutput')
    UpdateEnvironmentInput = Shapes::StructureShape.new(name: 'UpdateEnvironmentInput')
    UpdateEnvironmentOutput = Shapes::StructureShape.new(name: 'UpdateEnvironmentOutput')
    UpdateEvidenceInput = Shapes::StructureShape.new(name: 'UpdateEvidenceInput')
    UpdateEvidenceInputEvidenceIdString = Shapes::StringShape.new(name: 'UpdateEvidenceInputEvidenceIdString')
    UpdateEvidenceOutput = Shapes::StructureShape.new(name: 'UpdateEvidenceOutput')
    UpdateFrameworkInput = Shapes::StructureShape.new(name: 'UpdateFrameworkInput')
    UpdateFrameworkOutput = Shapes::StructureShape.new(name: 'UpdateFrameworkOutput')
    UpdatePermissionSetInput = Shapes::StructureShape.new(name: 'UpdatePermissionSetInput')
    UpdatePermissionSetOutput = Shapes::StructureShape.new(name: 'UpdatePermissionSetOutput')
    UpdateProjectInput = Shapes::StructureShape.new(name: 'UpdateProjectInput')
    UpdateProjectOutput = Shapes::StructureShape.new(name: 'UpdateProjectOutput')
    UpdateTaskInput = Shapes::StructureShape.new(name: 'UpdateTaskInput')
    UpdateTaskOutput = Shapes::StructureShape.new(name: 'UpdateTaskOutput')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    WorkflowType = Shapes::StringShape.new(name: 'WorkflowType')

    AcceptInvitationInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    AcceptInvitationInput.struct_class = Types::AcceptInvitationInput

    AcceptInvitationOutput.add_member(:status, Shapes::ShapeRef.new(shape: InvitationStatus, required: true, location_name: "status"))
    AcceptInvitationOutput.struct_class = Types::AcceptInvitationOutput

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AccountOutcome.add_member(:account_id, Shapes::ShapeRef.new(shape: AwsAccountId, location_name: "accountId"))
    AccountOutcome.add_member(:outcome_percentage, Shapes::ShapeRef.new(shape: AccountOutcomeOutcomePercentageFloat, location_name: "outcomePercentage"))
    AccountOutcome.add_member(:findings_summary, Shapes::ShapeRef.new(shape: AccountFindingsSummary, location_name: "findingsSummary"))
    AccountOutcome.struct_class = Types::AccountOutcome

    AccountOutcomeList.member = Shapes::ShapeRef.new(shape: AccountOutcome)

    ActionCallDetail.add_member(:service, Shapes::ShapeRef.new(shape: ServiceEndpointName, required: true, location_name: "service"))
    ActionCallDetail.add_member(:api, Shapes::ShapeRef.new(shape: ApiActionName, required: true, location_name: "api"))
    ActionCallDetail.add_member(:success_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "successCount"))
    ActionCallDetail.add_member(:failure_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "failureCount"))
    ActionCallDetail.struct_class = Types::ActionCallDetail

    ActivityAggregationLevelList.member = Shapes::ShapeRef.new(shape: ActivityAggregationLevel)

    AgentSessionIdValueList.member = Shapes::ShapeRef.new(shape: AgentSessionId)

    AnnotationList.member = Shapes::ShapeRef.new(shape: AnnotationSummary)

    AnnotationSummary.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    AnnotationSummary.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    AnnotationSummary.add_member(:evidence_version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "evidenceVersion"))
    AnnotationSummary.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    AnnotationSummary.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    AnnotationSummary.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    AnnotationSummary.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    AnnotationSummary.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    AnnotationSummary.struct_class = Types::AnnotationSummary

    AssessmentFilter.add_member(:name, Shapes::ShapeRef.new(shape: AssessmentFilterName, required: true, location_name: "name"))
    AssessmentFilter.add_member(:values, Shapes::ShapeRef.new(shape: FilterValueList, required: true, location_name: "values"))
    AssessmentFilter.struct_class = Types::AssessmentFilter

    AssessmentFilterList.member = Shapes::ShapeRef.new(shape: AssessmentFilter)

    AssessmentJournalRecord.add_member(:record_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "recordId"))
    AssessmentJournalRecord.add_member(:record_type, Shapes::ShapeRef.new(shape: JournalRecordType, location_name: "recordType"))
    AssessmentJournalRecord.add_member(:phase, Shapes::ShapeRef.new(shape: AssessmentPhase, location_name: "phase"))
    AssessmentJournalRecord.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    AssessmentJournalRecord.add_member(:content, Shapes::ShapeRef.new(shape: String, location_name: "content"))
    AssessmentJournalRecord.add_member(:invocation_id, Shapes::ShapeRef.new(shape: String, location_name: "invocationId"))
    AssessmentJournalRecord.struct_class = Types::AssessmentJournalRecord

    AssessmentJournalRecordList.member = Shapes::ShapeRef.new(shape: AssessmentJournalRecord)

    AssessmentOutcomeDataPoint.add_member(:timestamp, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "timestamp"))
    AssessmentOutcomeDataPoint.add_member(:outcomes, Shapes::ShapeRef.new(shape: AssessmentOutcomeEntryList, required: true, location_name: "outcomes"))
    AssessmentOutcomeDataPoint.struct_class = Types::AssessmentOutcomeDataPoint

    AssessmentOutcomeDataPointList.member = Shapes::ShapeRef.new(shape: AssessmentOutcomeDataPoint)

    AssessmentOutcomeEntry.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "controlId"))
    AssessmentOutcomeEntry.add_member(:outcome_percentage, Shapes::ShapeRef.new(shape: Float, location_name: "outcomePercentage"))
    AssessmentOutcomeEntry.struct_class = Types::AssessmentOutcomeEntry

    AssessmentOutcomeEntryList.member = Shapes::ShapeRef.new(shape: AssessmentOutcomeEntry)

    AssessmentReportControlIdList.member = Shapes::ShapeRef.new(shape: ControlID)

    AssessmentSummary.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    AssessmentSummary.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    AssessmentSummary.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    AssessmentSummary.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    AssessmentSummary.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    AssessmentSummary.add_member(:status, Shapes::ShapeRef.new(shape: AssessmentStatus, location_name: "status"))
    AssessmentSummary.add_member(:outcome_percentage, Shapes::ShapeRef.new(shape: Float, location_name: "outcomePercentage"))
    AssessmentSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    AssessmentSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    AssessmentSummary.add_member(:trigger, Shapes::ShapeRef.new(shape: AssessmentTrigger, location_name: "trigger"))
    AssessmentSummary.struct_class = Types::AssessmentSummary

    AssessmentSummaryList.member = Shapes::ShapeRef.new(shape: AssessmentSummary)

    AssignPermissionSetInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    AssignPermissionSetInput.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, required: true, location_name: "principalType"))
    AssignPermissionSetInput.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, required: true, location_name: "principalId"))
    AssignPermissionSetInput.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    AssignPermissionSetInput.add_member(:scopes, Shapes::ShapeRef.new(shape: AssignmentScopeList, location_name: "scopes"))
    AssignPermissionSetInput.struct_class = Types::AssignPermissionSetInput

    AssignPermissionSetOutput.add_member(:assignment_ids, Shapes::ShapeRef.new(shape: AssignmentIdList, required: true, location_name: "assignmentIds"))
    AssignPermissionSetOutput.struct_class = Types::AssignPermissionSetOutput

    AssignmentIdList.member = Shapes::ShapeRef.new(shape: AssignmentId)

    AssignmentScope.add_member(:type, Shapes::ShapeRef.new(shape: ScopeType, required: true, location_name: "type"))
    AssignmentScope.add_member(:id, Shapes::ShapeRef.new(shape: ScopeId, required: true, location_name: "id"))
    AssignmentScope.struct_class = Types::AssignmentScope

    AssignmentScopeList.member = Shapes::ShapeRef.new(shape: AssignmentScope)

    BatchGetCommentError.add_member(:key, Shapes::ShapeRef.new(shape: CommentKey, required: true, location_name: "key"))
    BatchGetCommentError.add_member(:code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "code"))
    BatchGetCommentError.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    BatchGetCommentError.struct_class = Types::BatchGetCommentError

    BatchGetCommentErrorList.member = Shapes::ShapeRef.new(shape: BatchGetCommentError)

    BatchGetCommentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    BatchGetCommentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    BatchGetCommentInput.add_member(:keys, Shapes::ShapeRef.new(shape: CommentKeyList, required: true, location_name: "keys"))
    BatchGetCommentInput.struct_class = Types::BatchGetCommentInput

    BatchGetCommentOutput.add_member(:comments, Shapes::ShapeRef.new(shape: CommentList, required: true, location_name: "comments"))
    BatchGetCommentOutput.add_member(:errors, Shapes::ShapeRef.new(shape: BatchGetCommentErrorList, required: true, location_name: "errors"))
    BatchGetCommentOutput.struct_class = Types::BatchGetCommentOutput

    BatchGetControlError.add_member(:key, Shapes::ShapeRef.new(shape: ControlKey, required: true, location_name: "key"))
    BatchGetControlError.add_member(:code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "code"))
    BatchGetControlError.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    BatchGetControlError.struct_class = Types::BatchGetControlError

    BatchGetControlErrorList.member = Shapes::ShapeRef.new(shape: BatchGetControlError)

    BatchGetControlInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    BatchGetControlInput.add_member(:keys, Shapes::ShapeRef.new(shape: ControlKeyList, required: true, location_name: "keys"))
    BatchGetControlInput.struct_class = Types::BatchGetControlInput

    BatchGetControlOutput.add_member(:controls, Shapes::ShapeRef.new(shape: ControlList, required: true, location_name: "controls"))
    BatchGetControlOutput.add_member(:errors, Shapes::ShapeRef.new(shape: BatchGetControlErrorList, required: true, location_name: "errors"))
    BatchGetControlOutput.struct_class = Types::BatchGetControlOutput

    BatchGetTaskError.add_member(:key, Shapes::ShapeRef.new(shape: TaskKey, required: true, location_name: "key"))
    BatchGetTaskError.add_member(:code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "code"))
    BatchGetTaskError.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    BatchGetTaskError.struct_class = Types::BatchGetTaskError

    BatchGetTaskErrorList.member = Shapes::ShapeRef.new(shape: BatchGetTaskError)

    BatchGetTaskInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    BatchGetTaskInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    BatchGetTaskInput.add_member(:keys, Shapes::ShapeRef.new(shape: TaskKeyList, required: true, location_name: "keys"))
    BatchGetTaskInput.struct_class = Types::BatchGetTaskInput

    BatchGetTaskOutput.add_member(:tasks, Shapes::ShapeRef.new(shape: TaskList, required: true, location_name: "tasks"))
    BatchGetTaskOutput.add_member(:errors, Shapes::ShapeRef.new(shape: BatchGetTaskErrorList, required: true, location_name: "errors"))
    BatchGetTaskOutput.struct_class = Types::BatchGetTaskOutput

    ChatChunkEvent.add_member(:message, Shapes::ShapeRef.new(shape: ChatContent, location_name: "message"))
    ChatChunkEvent.struct_class = Types::ChatChunkEvent

    ChatErrorEvent.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    ChatErrorEvent.struct_class = Types::ChatErrorEvent

    ChatEventStream.add_member(:chunk, Shapes::ShapeRef.new(shape: ChatChunkEvent, event: true, location_name: "chunk"))
    ChatEventStream.add_member(:tool_call, Shapes::ShapeRef.new(shape: ChatToolCallEvent, event: true, location_name: "toolCall"))
    ChatEventStream.add_member(:response, Shapes::ShapeRef.new(shape: ChatResponseEvent, event: true, location_name: "response"))
    ChatEventStream.add_member(:chat_error, Shapes::ShapeRef.new(shape: ChatErrorEvent, event: true, location_name: "error"))
    ChatEventStream.struct_class = Types::ChatEventStream

    ChatInput.add_member(:message, Shapes::ShapeRef.new(shape: ChatInputContent, required: true, location_name: "message"))
    ChatInput.add_member(:session_id, Shapes::ShapeRef.new(shape: ChatSessionId, location_name: "sessionId"))
    ChatInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ChatInput.add_member(:expected_sequence_number, Shapes::ShapeRef.new(shape: ChatSequenceNumber, location_name: "expectedSequenceNumber"))
    ChatInput.struct_class = Types::ChatInput

    ChatMessage.add_member(:author, Shapes::ShapeRef.new(shape: ChatAuthor, required: true, location_name: "author"))
    ChatMessage.add_member(:content, Shapes::ShapeRef.new(shape: ChatMessageContent, required: true, location_name: "content"))
    ChatMessage.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ChatMessage.add_member(:sequence_number, Shapes::ShapeRef.new(shape: ChatSequenceNumber, required: true, location_name: "sequenceNumber"))
    ChatMessage.struct_class = Types::ChatMessage

    ChatMessageList.member = Shapes::ShapeRef.new(shape: ChatMessage)

    ChatOutput.add_member(:event_stream, Shapes::ShapeRef.new(shape: ChatEventStream, required: true, eventstream: true, location_name: "eventStream"))
    ChatOutput.add_member(:session_id, Shapes::ShapeRef.new(shape: ChatSessionId, required: true, location_name: "sessionId"))
    ChatOutput.add_member(:sequence_number, Shapes::ShapeRef.new(shape: ChatSequenceNumber, required: true, location_name: "sequenceNumber"))
    ChatOutput.struct_class = Types::ChatOutput

    ChatResponseEvent.struct_class = Types::ChatResponseEvent

    ChatSessionSummary.add_member(:session_id, Shapes::ShapeRef.new(shape: ChatSessionId, required: true, location_name: "sessionId"))
    ChatSessionSummary.add_member(:last_message_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "lastMessageAt"))
    ChatSessionSummary.add_member(:sequence_number, Shapes::ShapeRef.new(shape: ChatSequenceNumber, required: true, location_name: "sequenceNumber"))
    ChatSessionSummary.struct_class = Types::ChatSessionSummary

    ChatSessionSummaryList.member = Shapes::ShapeRef.new(shape: ChatSessionSummary)

    ChatToolCallEvent.add_member(:message, Shapes::ShapeRef.new(shape: ChatContent, location_name: "message"))
    ChatToolCallEvent.add_member(:event_description, Shapes::ShapeRef.new(shape: ChatToolCallEventEventDescriptionString, location_name: "eventDescription"))
    ChatToolCallEvent.struct_class = Types::ChatToolCallEvent

    Comment.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    Comment.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    Comment.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    Comment.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    Comment.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    Comment.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, location_name: "taskId"))
    Comment.add_member(:comment_id, Shapes::ShapeRef.new(shape: CommentId, required: true, location_name: "commentId"))
    Comment.add_member(:content, Shapes::ShapeRef.new(shape: CommentContent, required: true, location_name: "content"))
    Comment.add_member(:added_by, Shapes::ShapeRef.new(shape: String, location_name: "addedBy"))
    Comment.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    Comment.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    Comment.struct_class = Types::Comment

    CommentFilter.add_member(:name, Shapes::ShapeRef.new(shape: CommentFilterName, required: true, location_name: "name"))
    CommentFilter.add_member(:values, Shapes::ShapeRef.new(shape: FilterValueList, required: true, location_name: "values"))
    CommentFilter.struct_class = Types::CommentFilter

    CommentFilterList.member = Shapes::ShapeRef.new(shape: CommentFilter)

    CommentKey.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    CommentKey.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    CommentKey.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    CommentKey.add_member(:comment_id, Shapes::ShapeRef.new(shape: CommentId, required: true, location_name: "commentId"))
    CommentKey.struct_class = Types::CommentKey

    CommentKeyList.member = Shapes::ShapeRef.new(shape: CommentKey)

    CommentList.member = Shapes::ShapeRef.new(shape: Comment)

    CommentSummary.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    CommentSummary.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    CommentSummary.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    CommentSummary.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    CommentSummary.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    CommentSummary.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, location_name: "taskId"))
    CommentSummary.add_member(:comment_id, Shapes::ShapeRef.new(shape: CommentId, required: true, location_name: "commentId"))
    CommentSummary.struct_class = Types::CommentSummary

    CommentSummaryList.member = Shapes::ShapeRef.new(shape: CommentSummary)

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.struct_class = Types::ConflictException

    ConnectionFilter.add_member(:name, Shapes::ShapeRef.new(shape: ConnectionFilterName, required: true, location_name: "name"))
    ConnectionFilter.add_member(:values, Shapes::ShapeRef.new(shape: FilterValueList, required: true, location_name: "values"))
    ConnectionFilter.struct_class = Types::ConnectionFilter

    ConnectionFilterList.member = Shapes::ShapeRef.new(shape: ConnectionFilter)

    ConnectionItem.add_member(:id, Shapes::ShapeRef.new(shape: ConnectionItemId, required: true, location_name: "id"))
    ConnectionItem.add_member(:kind, Shapes::ShapeRef.new(shape: ConnectionItemKind, required: true, location_name: "kind"))
    ConnectionItem.add_member(:name, Shapes::ShapeRef.new(shape: ConnectionItemName, required: true, location_name: "name"))
    ConnectionItem.add_member(:url, Shapes::ShapeRef.new(shape: ConnectionItemUrl, location_name: "url"))
    ConnectionItem.add_member(:size_bytes, Shapes::ShapeRef.new(shape: Long, location_name: "sizeBytes"))
    ConnectionItem.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    ConnectionItem.struct_class = Types::ConnectionItem

    ConnectionItemList.member = Shapes::ShapeRef.new(shape: ConnectionItem)

    ConnectionList.member = Shapes::ShapeRef.new(shape: EnvironmentConnectionSummary)

    ConnectionProviderConfig.add_member(:s3, Shapes::ShapeRef.new(shape: S3ConnectionConfig, location_name: "s3"))
    ConnectionProviderConfig.add_member(:github, Shapes::ShapeRef.new(shape: GitHubConnectionConfig, location_name: "github"))
    ConnectionProviderConfig.add_member(:sharepoint, Shapes::ShapeRef.new(shape: SharePointConnectionConfig, location_name: "sharepoint"))
    ConnectionProviderConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ConnectionProviderConfig.add_member_subclass(:s3, Types::ConnectionProviderConfig::S3)
    ConnectionProviderConfig.add_member_subclass(:github, Types::ConnectionProviderConfig::Github)
    ConnectionProviderConfig.add_member_subclass(:sharepoint, Types::ConnectionProviderConfig::Sharepoint)
    ConnectionProviderConfig.add_member_subclass(:unknown, Types::ConnectionProviderConfig::Unknown)
    ConnectionProviderConfig.struct_class = Types::ConnectionProviderConfig

    ConnectionProviderKey.add_member(:s3, Shapes::ShapeRef.new(shape: S3ConnectionKey, location_name: "s3"))
    ConnectionProviderKey.add_member(:github, Shapes::ShapeRef.new(shape: GitHubConnectionKey, location_name: "github"))
    ConnectionProviderKey.add_member(:sharepoint, Shapes::ShapeRef.new(shape: SharePointConnectionKey, location_name: "sharepoint"))
    ConnectionProviderKey.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ConnectionProviderKey.add_member_subclass(:s3, Types::ConnectionProviderKey::S3)
    ConnectionProviderKey.add_member_subclass(:github, Types::ConnectionProviderKey::Github)
    ConnectionProviderKey.add_member_subclass(:sharepoint, Types::ConnectionProviderKey::Sharepoint)
    ConnectionProviderKey.add_member_subclass(:unknown, Types::ConnectionProviderKey::Unknown)
    ConnectionProviderKey.struct_class = Types::ConnectionProviderKey

    Control.add_member(:type, Shapes::ShapeRef.new(shape: ControlType, required: true, location_name: "type"))
    Control.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, location_name: "framework"))
    Control.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "controlId"))
    Control.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    Control.add_member(:group_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "groupId"))
    Control.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, location_name: "title"))
    Control.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    Control.add_member(:requirements, Shapes::ShapeRef.new(shape: RequirementList, location_name: "requirements"))
    Control.add_member(:control_intents, Shapes::ShapeRef.new(shape: ControlIntentList, location_name: "controlIntents"))
    Control.add_member(:workflow_type, Shapes::ShapeRef.new(shape: WorkflowType, location_name: "workflowType"))
    Control.add_member(:status, Shapes::ShapeRef.new(shape: ReleaseStatus, location_name: "status"))
    Control.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    Control.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    Control.struct_class = Types::Control

    ControlGroup.add_member(:type, Shapes::ShapeRef.new(shape: ControlType, required: true, location_name: "type"))
    ControlGroup.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, location_name: "framework"))
    ControlGroup.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "controlId"))
    ControlGroup.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    ControlGroup.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, location_name: "title"))
    ControlGroup.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    ControlGroup.add_member(:status, Shapes::ShapeRef.new(shape: ReleaseStatus, location_name: "status"))
    ControlGroup.struct_class = Types::ControlGroup

    ControlGroupSummary.add_member(:type, Shapes::ShapeRef.new(shape: ControlType, required: true, location_name: "type"))
    ControlGroupSummary.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ControlGroupSummary.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, location_name: "framework"))
    ControlGroupSummary.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    ControlGroupSummary.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, required: true, location_name: "title"))
    ControlGroupSummary.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    ControlGroupSummary.add_member(:status, Shapes::ShapeRef.new(shape: ReleaseStatus, location_name: "status"))
    ControlGroupSummary.struct_class = Types::ControlGroupSummary

    ControlGroupSummaryList.member = Shapes::ShapeRef.new(shape: ControlGroupSummary)

    ControlIntentList.member = Shapes::ShapeRef.new(shape: ControlIntent)

    ControlKey.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ControlKey.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ControlKey.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ControlKey.struct_class = Types::ControlKey

    ControlKeyList.member = Shapes::ShapeRef.new(shape: ControlKey)

    ControlList.member = Shapes::ShapeRef.new(shape: Control)

    ControlReference.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ControlReference.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ControlReference.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ControlReference.struct_class = Types::ControlReference

    ControlReferenceDetail.add_member(:framework, Shapes::ShapeRef.new(shape: ControlReferenceDetailFrameworkString, required: true, location_name: "framework"))
    ControlReferenceDetail.add_member(:framework_version, Shapes::ShapeRef.new(shape: ControlReferenceDetailFrameworkVersionString, required: true, location_name: "frameworkVersion"))
    ControlReferenceDetail.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlReferenceDetailControlIdString, required: true, location_name: "controlId"))
    ControlReferenceDetail.add_member(:link_source, Shapes::ShapeRef.new(shape: LinkSource, location_name: "linkSource"))
    ControlReferenceDetail.struct_class = Types::ControlReferenceDetail

    ControlReferenceDetailList.member = Shapes::ShapeRef.new(shape: ControlReferenceDetail)

    ControlReferenceList.member = Shapes::ShapeRef.new(shape: ControlReference)

    ControlSummary.add_member(:type, Shapes::ShapeRef.new(shape: ControlType, required: true, location_name: "type"))
    ControlSummary.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "controlId"))
    ControlSummary.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, location_name: "title"))
    ControlSummary.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    ControlSummary.add_member(:workflow_type, Shapes::ShapeRef.new(shape: WorkflowType, location_name: "workflowType"))
    ControlSummary.add_member(:status, Shapes::ShapeRef.new(shape: ReleaseStatus, location_name: "status"))
    ControlSummary.struct_class = Types::ControlSummary

    ControlSummaryList.member = Shapes::ShapeRef.new(shape: ControlSummary)

    CreateCommentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreateCommentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    CreateCommentInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    CreateCommentInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    CreateCommentInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    CreateCommentInput.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, location_name: "taskId"))
    CreateCommentInput.add_member(:content, Shapes::ShapeRef.new(shape: CommentContent, location_name: "content"))
    CreateCommentInput.struct_class = Types::CreateCommentInput

    CreateCommentOutput.add_member(:comment_id, Shapes::ShapeRef.new(shape: CommentId, required: true, location_name: "commentId"))
    CreateCommentOutput.struct_class = Types::CreateCommentOutput

    CreateControlGroupInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreateControlGroupInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    CreateControlGroupInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    CreateControlGroupInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    CreateControlGroupInput.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, required: true, location_name: "title"))
    CreateControlGroupInput.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    CreateControlGroupInput.add_member(:display_order, Shapes::ShapeRef.new(shape: DisplayOrder, location_name: "displayOrder"))
    CreateControlGroupInput.struct_class = Types::CreateControlGroupInput

    CreateControlGroupOutput.struct_class = Types::CreateControlGroupOutput

    CreateControlInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreateControlInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    CreateControlInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    CreateControlInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    CreateControlInput.add_member(:parent_control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "parentControlId"))
    CreateControlInput.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, required: true, location_name: "title"))
    CreateControlInput.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    CreateControlInput.add_member(:requirements, Shapes::ShapeRef.new(shape: RequirementList, location_name: "requirements"))
    CreateControlInput.add_member(:display_order, Shapes::ShapeRef.new(shape: DisplayOrder, location_name: "displayOrder"))
    CreateControlInput.add_member(:control_intents, Shapes::ShapeRef.new(shape: ControlIntentList, location_name: "controlIntents"))
    CreateControlInput.add_member(:workflow_type, Shapes::ShapeRef.new(shape: WorkflowType, location_name: "workflowType"))
    CreateControlInput.struct_class = Types::CreateControlInput

    CreateControlOutput.struct_class = Types::CreateControlOutput

    CreateEnvironmentConnectionInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreateEnvironmentConnectionInput.add_member(:provider_config, Shapes::ShapeRef.new(shape: ConnectionProviderConfig, required: true, location_name: "providerConfig"))
    CreateEnvironmentConnectionInput.struct_class = Types::CreateEnvironmentConnectionInput

    CreateEnvironmentConnectionOutput.add_member(:status, Shapes::ShapeRef.new(shape: ConnectionStatus, required: true, location_name: "status"))
    CreateEnvironmentConnectionOutput.add_member(:authorization_url, Shapes::ShapeRef.new(shape: AuthorizationUrl, location_name: "authorizationUrl"))
    CreateEnvironmentConnectionOutput.struct_class = Types::CreateEnvironmentConnectionOutput

    CreateEnvironmentInput.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "environmentName"))
    CreateEnvironmentInput.add_member(:description, Shapes::ShapeRef.new(shape: EnvironmentDescription, location_name: "description"))
    CreateEnvironmentInput.add_member(:domain_prefix, Shapes::ShapeRef.new(shape: DomainPrefix, location_name: "domainPrefix"))
    CreateEnvironmentInput.add_member(:operator_role, Shapes::ShapeRef.new(shape: IamRoleArn, location_name: "operatorRole"))
    CreateEnvironmentInput.add_member(:identity_store, Shapes::ShapeRef.new(shape: IdentityStoreConfig, location_name: "identityStore"))
    CreateEnvironmentInput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, location_name: "kmsKeyArn"))
    CreateEnvironmentInput.add_member(:regions, Shapes::ShapeRef.new(shape: RegionList, location_name: "regions"))
    CreateEnvironmentInput.add_member(:environment_scope, Shapes::ShapeRef.new(shape: EnvironmentScope, location_name: "environmentScope"))
    CreateEnvironmentInput.add_member(:organizational_unit_ids, Shapes::ShapeRef.new(shape: OrganizationalUnitIdList, location_name: "organizationalUnitIds"))
    CreateEnvironmentInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "tags"))
    CreateEnvironmentInput.struct_class = Types::CreateEnvironmentInput

    CreateEnvironmentOutput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "environmentArn"))
    CreateEnvironmentOutput.struct_class = Types::CreateEnvironmentOutput

    CreateFrameworkInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreateFrameworkInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    CreateFrameworkInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    CreateFrameworkInput.add_member(:title, Shapes::ShapeRef.new(shape: FrameworkTitle, location_name: "title"))
    CreateFrameworkInput.add_member(:description, Shapes::ShapeRef.new(shape: FrameworkDescription, location_name: "description"))
    CreateFrameworkInput.struct_class = Types::CreateFrameworkInput

    CreateFrameworkOutput.add_member(:framework, Shapes::ShapeRef.new(shape: Framework, required: true, location_name: "framework"))
    CreateFrameworkOutput.struct_class = Types::CreateFrameworkOutput

    CreateInvitationInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreateInvitationInput.add_member(:invitee_account_id, Shapes::ShapeRef.new(shape: InviteeAccountId, required: true, location_name: "inviteeAccountId"))
    CreateInvitationInput.struct_class = Types::CreateInvitationInput

    CreateInvitationOutput.add_member(:status, Shapes::ShapeRef.new(shape: InvitationStatus, required: true, location_name: "status"))
    CreateInvitationOutput.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    CreateInvitationOutput.struct_class = Types::CreateInvitationOutput

    CreatePermissionSetInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreatePermissionSetInput.add_member(:name, Shapes::ShapeRef.new(shape: PermissionSetName, required: true, location_name: "name"))
    CreatePermissionSetInput.add_member(:description, Shapes::ShapeRef.new(shape: PermissionSetDescription, location_name: "description"))
    CreatePermissionSetInput.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionsList, required: true, location_name: "permissions"))
    CreatePermissionSetInput.struct_class = Types::CreatePermissionSetInput

    CreatePermissionSetOutput.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    CreatePermissionSetOutput.struct_class = Types::CreatePermissionSetOutput

    CreateProjectInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    CreateProjectInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    CreateProjectInput.add_member(:resource_filters, Shapes::ShapeRef.new(shape: ResourceFiltersList, location_name: "resourceFilters"))
    CreateProjectInput.struct_class = Types::CreateProjectInput

    CreateProjectOutput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    CreateProjectOutput.add_member(:resource_filters, Shapes::ShapeRef.new(shape: ResourceFiltersList, location_name: "resourceFilters"))
    CreateProjectOutput.struct_class = Types::CreateProjectOutput

    DeleteCommentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteCommentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    DeleteCommentInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    DeleteCommentInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    DeleteCommentInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    DeleteCommentInput.add_member(:comment_id, Shapes::ShapeRef.new(shape: CommentId, required: true, location_name: "commentId"))
    DeleteCommentInput.struct_class = Types::DeleteCommentInput

    DeleteCommentOutput.struct_class = Types::DeleteCommentOutput

    DeleteControlGroupInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteControlGroupInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    DeleteControlGroupInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    DeleteControlGroupInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    DeleteControlGroupInput.struct_class = Types::DeleteControlGroupInput

    DeleteControlGroupOutput.struct_class = Types::DeleteControlGroupOutput

    DeleteControlInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteControlInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    DeleteControlInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    DeleteControlInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    DeleteControlInput.struct_class = Types::DeleteControlInput

    DeleteControlOutput.struct_class = Types::DeleteControlOutput

    DeleteEnvironmentConnectionInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteEnvironmentConnectionInput.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, location_name: "connectionId"))
    DeleteEnvironmentConnectionInput.add_member(:provider_config, Shapes::ShapeRef.new(shape: ConnectionProviderKey, location_name: "providerConfig"))
    DeleteEnvironmentConnectionInput.struct_class = Types::DeleteEnvironmentConnectionInput

    DeleteEnvironmentConnectionOutput.struct_class = Types::DeleteEnvironmentConnectionOutput

    DeleteEnvironmentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteEnvironmentInput.struct_class = Types::DeleteEnvironmentInput

    DeleteEnvironmentOutput.struct_class = Types::DeleteEnvironmentOutput

    DeleteEvidenceInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteEvidenceInput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    DeleteEvidenceInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    DeleteEvidenceInput.struct_class = Types::DeleteEvidenceInput

    DeleteEvidenceOutput.struct_class = Types::DeleteEvidenceOutput

    DeleteFrameworkInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteFrameworkInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    DeleteFrameworkInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    DeleteFrameworkInput.struct_class = Types::DeleteFrameworkInput

    DeleteFrameworkOutput.struct_class = Types::DeleteFrameworkOutput

    DeleteInvitationInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteInvitationInput.add_member(:invitee_account_id, Shapes::ShapeRef.new(shape: InviteeAccountId, required: true, location_name: "inviteeAccountId"))
    DeleteInvitationInput.struct_class = Types::DeleteInvitationInput

    DeleteInvitationOutput.struct_class = Types::DeleteInvitationOutput

    DeletePermissionSetInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeletePermissionSetInput.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    DeletePermissionSetInput.struct_class = Types::DeletePermissionSetInput

    DeletePermissionSetOutput.struct_class = Types::DeletePermissionSetOutput

    DeleteProjectInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DeleteProjectInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    DeleteProjectInput.struct_class = Types::DeleteProjectInput

    DeleteProjectOutput.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    DeleteProjectOutput.struct_class = Types::DeleteProjectOutput

    DeregisterOrganizationDelegatedAdminInput.add_member(:account_id, Shapes::ShapeRef.new(shape: AwsAccountId, required: true, location_name: "accountId"))
    DeregisterOrganizationDelegatedAdminInput.struct_class = Types::DeregisterOrganizationDelegatedAdminInput

    DeregisterOrganizationDelegatedAdminOutput.add_member(:account_id, Shapes::ShapeRef.new(shape: AwsAccountId, required: true, location_name: "accountId"))
    DeregisterOrganizationDelegatedAdminOutput.add_member(:organization_id, Shapes::ShapeRef.new(shape: OrganizationId, required: true, location_name: "organizationId"))
    DeregisterOrganizationDelegatedAdminOutput.struct_class = Types::DeregisterOrganizationDelegatedAdminOutput

    DisableFrameworkInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    DisableFrameworkInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    DisableFrameworkInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    DisableFrameworkInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    DisableFrameworkInput.struct_class = Types::DisableFrameworkInput

    DisableFrameworkOutput.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    DisableFrameworkOutput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    DisableFrameworkOutput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    DisableFrameworkOutput.struct_class = Types::DisableFrameworkOutput

    DiscoveredResource.add_member(:resource_identifier, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceIdentifier"))
    DiscoveredResource.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceType"))
    DiscoveredResource.add_member(:account_id, Shapes::ShapeRef.new(shape: AwsAccountId, location_name: "accountId"))
    DiscoveredResource.add_member(:region, Shapes::ShapeRef.new(shape: String, location_name: "region"))
    DiscoveredResource.struct_class = Types::DiscoveredResource

    DiscoveredResourceList.member = Shapes::ShapeRef.new(shape: DiscoveredResource)

    EnableFrameworkInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    EnableFrameworkInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    EnableFrameworkInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    EnableFrameworkInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    EnableFrameworkInput.add_member(:assessment_mode, Shapes::ShapeRef.new(shape: AssessmentMode, location_name: "assessmentMode"))
    EnableFrameworkInput.struct_class = Types::EnableFrameworkInput

    EnableFrameworkOutput.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    EnableFrameworkOutput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    EnableFrameworkOutput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    EnableFrameworkOutput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    EnableFrameworkOutput.add_member(:type, Shapes::ShapeRef.new(shape: FrameworkType, required: true, location_name: "type"))
    EnableFrameworkOutput.add_member(:assessment_mode, Shapes::ShapeRef.new(shape: AssessmentMode, location_name: "assessmentMode"))
    EnableFrameworkOutput.struct_class = Types::EnableFrameworkOutput

    EnabledFrameworkFilter.add_member(:name, Shapes::ShapeRef.new(shape: EnabledFrameworkFilterName, required: true, location_name: "name"))
    EnabledFrameworkFilter.add_member(:values, Shapes::ShapeRef.new(shape: FilterValueList, required: true, location_name: "values"))
    EnabledFrameworkFilter.struct_class = Types::EnabledFrameworkFilter

    EnabledFrameworkFilterList.member = Shapes::ShapeRef.new(shape: EnabledFrameworkFilter)

    EnabledFrameworkSummary.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, location_name: "framework"))
    EnabledFrameworkSummary.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    EnabledFrameworkSummary.add_member(:assessment_mode, Shapes::ShapeRef.new(shape: AssessmentMode, location_name: "assessmentMode"))
    EnabledFrameworkSummary.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    EnabledFrameworkSummary.add_member(:type, Shapes::ShapeRef.new(shape: FrameworkType, location_name: "type"))
    EnabledFrameworkSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    EnabledFrameworkSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    EnabledFrameworkSummary.struct_class = Types::EnabledFrameworkSummary

    EnabledFrameworkSummaryList.member = Shapes::ShapeRef.new(shape: EnabledFrameworkSummary)

    Environment.add_member(:environment_id, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environmentId"))
    Environment.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, location_name: "environmentName"))
    Environment.add_member(:environment_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "environmentArn"))
    Environment.add_member(:description, Shapes::ShapeRef.new(shape: EnvironmentDescription, location_name: "description"))
    Environment.add_member(:identity_store, Shapes::ShapeRef.new(shape: IdentityStoreInfo, location_name: "identityStore"))
    Environment.add_member(:domain_prefix, Shapes::ShapeRef.new(shape: DomainPrefix, location_name: "domainPrefix"))
    Environment.add_member(:service_role, Shapes::ShapeRef.new(shape: IamRoleArn, location_name: "serviceRole"))
    Environment.add_member(:operator_role, Shapes::ShapeRef.new(shape: IamRoleArn, location_name: "operatorRole"))
    Environment.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, location_name: "kmsKeyArn"))
    Environment.add_member(:status, Shapes::ShapeRef.new(shape: EnvironmentStatus, required: true, location_name: "status"))
    Environment.add_member(:regions, Shapes::ShapeRef.new(shape: RegionList, location_name: "regions"))
    Environment.add_member(:environment_scope, Shapes::ShapeRef.new(shape: EnvironmentScope, location_name: "environmentScope"))
    Environment.add_member(:organizational_unit_ids, Shapes::ShapeRef.new(shape: OrganizationalUnitIdList, location_name: "organizationalUnitIds"))
    Environment.add_member(:evidence_location, Shapes::ShapeRef.new(shape: S3Uri, location_name: "evidenceLocation"))
    Environment.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "tags"))
    Environment.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    Environment.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    Environment.struct_class = Types::Environment

    EnvironmentConnectionSummary.add_member(:connection_type, Shapes::ShapeRef.new(shape: ConnectionType, required: true, location_name: "connectionType"))
    EnvironmentConnectionSummary.add_member(:status, Shapes::ShapeRef.new(shape: ConnectionStatus, required: true, location_name: "status"))
    EnvironmentConnectionSummary.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, location_name: "connectionId"))
    EnvironmentConnectionSummary.add_member(:s3, Shapes::ShapeRef.new(shape: S3ConnectionDetails, location_name: "s3"))
    EnvironmentConnectionSummary.add_member(:github, Shapes::ShapeRef.new(shape: GitHubConnectionDetails, location_name: "github"))
    EnvironmentConnectionSummary.add_member(:sharepoint, Shapes::ShapeRef.new(shape: SharePointConnectionDetails, location_name: "sharepoint"))
    EnvironmentConnectionSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    EnvironmentConnectionSummary.struct_class = Types::EnvironmentConnectionSummary

    EnvironmentLookup.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, location_name: "environmentArn"))
    EnvironmentLookup.add_member(:domain, Shapes::ShapeRef.new(shape: DomainIdentifier, location_name: "domain"))
    EnvironmentLookup.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EnvironmentLookup.add_member_subclass(:environment_arn, Types::EnvironmentLookup::EnvironmentArn)
    EnvironmentLookup.add_member_subclass(:domain, Types::EnvironmentLookup::Domain)
    EnvironmentLookup.add_member_subclass(:unknown, Types::EnvironmentLookup::Unknown)
    EnvironmentLookup.struct_class = Types::EnvironmentLookup

    EnvironmentSummary.add_member(:environment_id, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environmentId"))
    EnvironmentSummary.add_member(:environment_name, Shapes::ShapeRef.new(shape: EnvironmentName, required: true, location_name: "environmentName"))
    EnvironmentSummary.add_member(:environment_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "environmentArn"))
    EnvironmentSummary.add_member(:status, Shapes::ShapeRef.new(shape: EnvironmentStatus, required: true, location_name: "status"))
    EnvironmentSummary.struct_class = Types::EnvironmentSummary

    EnvironmentSummaryList.member = Shapes::ShapeRef.new(shape: EnvironmentSummary)

    EvidenceFilter.add_member(:name, Shapes::ShapeRef.new(shape: EvidenceFilterName, required: true, location_name: "name"))
    EvidenceFilter.add_member(:values, Shapes::ShapeRef.new(shape: FilterValueList, required: true, location_name: "values"))
    EvidenceFilter.struct_class = Types::EvidenceFilter

    EvidenceFilterList.member = Shapes::ShapeRef.new(shape: EvidenceFilter)

    EvidenceSummary.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    EvidenceSummary.add_member(:version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "version"))
    EvidenceSummary.add_member(:title, Shapes::ShapeRef.new(shape: EvidenceTitle, required: true, location_name: "title"))
    EvidenceSummary.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    EvidenceSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    EvidenceSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    EvidenceSummary.add_member(:status, Shapes::ShapeRef.new(shape: EvidenceStatus, location_name: "status"))
    EvidenceSummary.add_member(:linked_controls, Shapes::ShapeRef.new(shape: ControlReferenceDetailList, location_name: "linkedControls"))
    EvidenceSummary.add_member(:uploaded_by, Shapes::ShapeRef.new(shape: String, location_name: "uploadedBy"))
    EvidenceSummary.add_member(:connection_type, Shapes::ShapeRef.new(shape: ConnectionType, location_name: "connectionType"))
    EvidenceSummary.add_member(:link_mode, Shapes::ShapeRef.new(shape: LinkMode, location_name: "linkMode"))
    EvidenceSummary.add_member(:purpose, Shapes::ShapeRef.new(shape: EvidencePurpose, location_name: "purpose"))
    EvidenceSummary.add_member(:last_auto_analysis_started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastAutoAnalysisStartedAt"))
    EvidenceSummary.struct_class = Types::EvidenceSummary

    EvidenceSummaryList.member = Shapes::ShapeRef.new(shape: EvidenceSummary)

    FilterValueList.member = Shapes::ShapeRef.new(shape: FilterValue)

    Framework.add_member(:type, Shapes::ShapeRef.new(shape: FrameworkType, required: true, location_name: "type"))
    Framework.add_member(:framework_name, Shapes::ShapeRef.new(shape: FrameworkName, location_name: "frameworkName"))
    Framework.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, location_name: "environment"))
    Framework.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    Framework.add_member(:title, Shapes::ShapeRef.new(shape: FrameworkTitle, location_name: "title"))
    Framework.add_member(:description, Shapes::ShapeRef.new(shape: FrameworkDescription, location_name: "description"))
    Framework.add_member(:status, Shapes::ShapeRef.new(shape: ReleaseStatus, location_name: "status"))
    Framework.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    Framework.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    Framework.struct_class = Types::Framework

    FrameworkSummary.add_member(:type, Shapes::ShapeRef.new(shape: FrameworkType, required: true, location_name: "type"))
    FrameworkSummary.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, location_name: "framework"))
    FrameworkSummary.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, location_name: "environment"))
    FrameworkSummary.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, location_name: "frameworkVersion"))
    FrameworkSummary.add_member(:title, Shapes::ShapeRef.new(shape: FrameworkTitle, location_name: "title"))
    FrameworkSummary.add_member(:status, Shapes::ShapeRef.new(shape: ReleaseStatus, location_name: "status"))
    FrameworkSummary.struct_class = Types::FrameworkSummary

    FrameworkSummaryList.member = Shapes::ShapeRef.new(shape: FrameworkSummary)

    GetAnnotationInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetAnnotationInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetAnnotationInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetAnnotationInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetAnnotationInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetAnnotationInput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    GetAnnotationInput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    GetAnnotationInput.add_member(:evidence_version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "evidenceVersion"))
    GetAnnotationInput.struct_class = Types::GetAnnotationInput

    GetAnnotationOutput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetAnnotationOutput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetAnnotationOutput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetAnnotationOutput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetAnnotationOutput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetAnnotationOutput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    GetAnnotationOutput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    GetAnnotationOutput.add_member(:evidence_version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "evidenceVersion"))
    GetAnnotationOutput.add_member(:notes, Shapes::ShapeRef.new(shape: AnnotationNotes, location_name: "notes"))
    GetAnnotationOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    GetAnnotationOutput.struct_class = Types::GetAnnotationOutput

    GetAssessmentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetAssessmentInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetAssessmentInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetAssessmentInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetAssessmentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetAssessmentInput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    GetAssessmentInput.struct_class = Types::GetAssessmentInput

    GetAssessmentOutput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    GetAssessmentOutput.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    GetAssessmentOutput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetAssessmentOutput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetAssessmentOutput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetAssessmentOutput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetAssessmentOutput.add_member(:status, Shapes::ShapeRef.new(shape: AssessmentStatus, required: true, location_name: "status"))
    GetAssessmentOutput.add_member(:result, Shapes::ShapeRef.new(shape: AssessmentResult, location_name: "result"))
    GetAssessmentOutput.add_member(:outcome_percentage, Shapes::ShapeRef.new(shape: Float, location_name: "outcomePercentage"))
    GetAssessmentOutput.add_member(:context, Shapes::ShapeRef.new(shape: String, location_name: "context"))
    GetAssessmentOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetAssessmentOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetAssessmentOutput.add_member(:organization_summary, Shapes::ShapeRef.new(shape: OrganizationSummary, location_name: "organizationSummary"))
    GetAssessmentOutput.add_member(:trigger, Shapes::ShapeRef.new(shape: AssessmentTrigger, location_name: "trigger"))
    GetAssessmentOutput.struct_class = Types::GetAssessmentOutput

    GetAssessmentReportContentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetAssessmentReportContentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetAssessmentReportContentInput.add_member(:export_id, Shapes::ShapeRef.new(shape: ExportId, required: true, location_name: "exportId"))
    GetAssessmentReportContentInput.struct_class = Types::GetAssessmentReportContentInput

    GetAssessmentReportContentOutput.add_member(:content, Shapes::ShapeRef.new(shape: AssessmentReportContent, required: true, location_name: "content"))
    GetAssessmentReportContentOutput.add_member(:content_type, Shapes::ShapeRef.new(shape: AssessmentReportContentType, required: true, location_name: "contentType"))
    GetAssessmentReportContentOutput.struct_class = Types::GetAssessmentReportContentOutput

    GetAssessmentReportExportInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetAssessmentReportExportInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetAssessmentReportExportInput.add_member(:export_id, Shapes::ShapeRef.new(shape: ExportId, required: true, location_name: "exportId"))
    GetAssessmentReportExportInput.struct_class = Types::GetAssessmentReportExportInput

    GetAssessmentReportExportOutput.add_member(:export_id, Shapes::ShapeRef.new(shape: ExportId, required: true, location_name: "exportId"))
    GetAssessmentReportExportOutput.add_member(:status, Shapes::ShapeRef.new(shape: ExportStatus, required: true, location_name: "status"))
    GetAssessmentReportExportOutput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetAssessmentReportExportOutput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetAssessmentReportExportOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetAssessmentReportExportOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetAssessmentReportExportOutput.add_member(:control_ids, Shapes::ShapeRef.new(shape: AssessmentReportControlIdList, location_name: "controlIds"))
    GetAssessmentReportExportOutput.add_member(:failure_reason, Shapes::ShapeRef.new(shape: ExportFailureReason, location_name: "failureReason"))
    GetAssessmentReportExportOutput.add_member(:failure_message, Shapes::ShapeRef.new(shape: ExportFailureMessage, location_name: "failureMessage"))
    GetAssessmentReportExportOutput.struct_class = Types::GetAssessmentReportExportOutput

    GetChatMessagesInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetChatMessagesInput.add_member(:session_id, Shapes::ShapeRef.new(shape: ChatSessionId, required: true, location_name: "sessionId"))
    GetChatMessagesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    GetChatMessagesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    GetChatMessagesInput.struct_class = Types::GetChatMessagesInput

    GetChatMessagesOutput.add_member(:messages, Shapes::ShapeRef.new(shape: ChatMessageList, required: true, location_name: "messages"))
    GetChatMessagesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    GetChatMessagesOutput.struct_class = Types::GetChatMessagesOutput

    GetCommentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetCommentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetCommentInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetCommentInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetCommentInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetCommentInput.add_member(:comment_id, Shapes::ShapeRef.new(shape: CommentId, required: true, location_name: "commentId"))
    GetCommentInput.struct_class = Types::GetCommentInput

    GetCommentOutput.add_member(:comment, Shapes::ShapeRef.new(shape: Comment, required: true, location_name: "comment"))
    GetCommentOutput.struct_class = Types::GetCommentOutput

    GetControlGroupInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetControlGroupInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetControlGroupInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetControlGroupInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetControlGroupInput.struct_class = Types::GetControlGroupInput

    GetControlGroupOutput.add_member(:control_group, Shapes::ShapeRef.new(shape: ControlGroup, required: true, location_name: "controlGroup"))
    GetControlGroupOutput.struct_class = Types::GetControlGroupOutput

    GetControlInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetControlInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetControlInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetControlInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetControlInput.struct_class = Types::GetControlInput

    GetControlOutput.add_member(:control, Shapes::ShapeRef.new(shape: Control, required: true, location_name: "control"))
    GetControlOutput.struct_class = Types::GetControlOutput

    GetControlStatusInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetControlStatusInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetControlStatusInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetControlStatusInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetControlStatusInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetControlStatusInput.struct_class = Types::GetControlStatusInput

    GetControlStatusOutput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetControlStatusOutput.add_member(:control_group_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "controlGroupId"))
    GetControlStatusOutput.add_member(:status, Shapes::ShapeRef.new(shape: ComplianceStatus, required: true, location_name: "status"))
    GetControlStatusOutput.add_member(:outcome_percentage, Shapes::ShapeRef.new(shape: Double, location_name: "outcomePercentage"))
    GetControlStatusOutput.add_member(:applicable_requirement_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "applicableRequirementCount"))
    GetControlStatusOutput.add_member(:excluded_requirement_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "excludedRequirementCount"))
    GetControlStatusOutput.add_member(:status_override, Shapes::ShapeRef.new(shape: StatusOverride, location_name: "statusOverride"))
    GetControlStatusOutput.add_member(:last_assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, location_name: "lastAssessmentId"))
    GetControlStatusOutput.add_member(:last_assessed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastAssessedAt"))
    GetControlStatusOutput.add_member(:last_assessment_status, Shapes::ShapeRef.new(shape: AssessmentStatus, location_name: "lastAssessmentStatus"))
    GetControlStatusOutput.add_member(:requirement_statuses, Shapes::ShapeRef.new(shape: RequirementStatusList, required: true, location_name: "requirementStatuses"))
    GetControlStatusOutput.struct_class = Types::GetControlStatusOutput

    GetEnvironmentInput.add_member(:lookup, Shapes::ShapeRef.new(shape: EnvironmentLookup, required: true, location_name: "lookup"))
    GetEnvironmentInput.struct_class = Types::GetEnvironmentInput

    GetEnvironmentOutput.add_member(:environment, Shapes::ShapeRef.new(shape: Environment, required: true, location_name: "environment"))
    GetEnvironmentOutput.struct_class = Types::GetEnvironmentOutput

    GetEvidenceContentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetEvidenceContentInput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    GetEvidenceContentInput.add_member(:evidence_version, Shapes::ShapeRef.new(shape: Integer, location_name: "evidenceVersion"))
    GetEvidenceContentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetEvidenceContentInput.struct_class = Types::GetEvidenceContentInput

    GetEvidenceContentOutput.add_member(:content, Shapes::ShapeRef.new(shape: EvidenceContent, required: true, location_name: "content"))
    GetEvidenceContentOutput.add_member(:content_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "contentType"))
    GetEvidenceContentOutput.add_member(:title, Shapes::ShapeRef.new(shape: EvidenceTitle, required: true, location_name: "title"))
    GetEvidenceContentOutput.add_member(:checksum, Shapes::ShapeRef.new(shape: String, location_name: "checksum"))
    GetEvidenceContentOutput.add_member(:version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "version"))
    GetEvidenceContentOutput.struct_class = Types::GetEvidenceContentOutput

    GetEvidenceInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetEvidenceInput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    GetEvidenceInput.add_member(:evidence_version, Shapes::ShapeRef.new(shape: Integer, location_name: "evidenceVersion"))
    GetEvidenceInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetEvidenceInput.struct_class = Types::GetEvidenceInput

    GetEvidenceOutput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    GetEvidenceOutput.add_member(:version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "version"))
    GetEvidenceOutput.add_member(:title, Shapes::ShapeRef.new(shape: EvidenceTitle, required: true, location_name: "title"))
    GetEvidenceOutput.add_member(:description, Shapes::ShapeRef.new(shape: EvidenceDescription, location_name: "description"))
    GetEvidenceOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    GetEvidenceOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    GetEvidenceOutput.add_member(:status, Shapes::ShapeRef.new(shape: EvidenceStatus, location_name: "status"))
    GetEvidenceOutput.add_member(:checksum, Shapes::ShapeRef.new(shape: String, location_name: "checksum"))
    GetEvidenceOutput.add_member(:reference, Shapes::ShapeRef.new(shape: EvidenceReference, location_name: "reference"))
    GetEvidenceOutput.add_member(:linked_controls, Shapes::ShapeRef.new(shape: ControlReferenceDetailList, location_name: "linkedControls"))
    GetEvidenceOutput.add_member(:uploaded_by, Shapes::ShapeRef.new(shape: String, location_name: "uploadedBy"))
    GetEvidenceOutput.add_member(:link_mode, Shapes::ShapeRef.new(shape: LinkMode, location_name: "linkMode"))
    GetEvidenceOutput.add_member(:purpose, Shapes::ShapeRef.new(shape: EvidencePurpose, location_name: "purpose"))
    GetEvidenceOutput.add_member(:last_auto_analysis_started_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastAutoAnalysisStartedAt"))
    GetEvidenceOutput.struct_class = Types::GetEvidenceOutput

    GetFrameworkInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetFrameworkInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetFrameworkInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetFrameworkInput.struct_class = Types::GetFrameworkInput

    GetFrameworkOutput.add_member(:framework, Shapes::ShapeRef.new(shape: Framework, required: true, location_name: "framework"))
    GetFrameworkOutput.struct_class = Types::GetFrameworkOutput

    GetInvitationInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetInvitationInput.add_member(:invitee_account_id, Shapes::ShapeRef.new(shape: InviteeAccountId, location_name: "inviteeAccountId"))
    GetInvitationInput.struct_class = Types::GetInvitationInput

    GetInvitationOutput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, location_name: "environmentArn"))
    GetInvitationOutput.add_member(:invitee_account_id, Shapes::ShapeRef.new(shape: InviteeAccountId, required: true, location_name: "inviteeAccountId"))
    GetInvitationOutput.add_member(:status, Shapes::ShapeRef.new(shape: InvitationStatus, required: true, location_name: "status"))
    GetInvitationOutput.add_member(:role_arn, Shapes::ShapeRef.new(shape: IamRoleArn, location_name: "roleArn"))
    GetInvitationOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    GetInvitationOutput.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    GetInvitationOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    GetInvitationOutput.struct_class = Types::GetInvitationOutput

    GetPermissionSetInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetPermissionSetInput.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    GetPermissionSetInput.struct_class = Types::GetPermissionSetInput

    GetPermissionSetOutput.add_member(:permission_set, Shapes::ShapeRef.new(shape: PermissionSetDetail, required: true, location_name: "permissionSet"))
    GetPermissionSetOutput.struct_class = Types::GetPermissionSetOutput

    GetProjectInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetProjectInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetProjectInput.struct_class = Types::GetProjectInput

    GetProjectOutput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    GetProjectOutput.add_member(:resource_filters, Shapes::ShapeRef.new(shape: ResourceFiltersList, location_name: "resourceFilters"))
    GetProjectOutput.struct_class = Types::GetProjectOutput

    GetResourceActivitiesQueryResultsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetResourceActivitiesQueryResultsInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetResourceActivitiesQueryResultsInput.add_member(:query_id, Shapes::ShapeRef.new(shape: ResourceActivitiesQueryId, required: true, location_name: "queryId"))
    GetResourceActivitiesQueryResultsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    GetResourceActivitiesQueryResultsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    GetResourceActivitiesQueryResultsInput.struct_class = Types::GetResourceActivitiesQueryResultsInput

    GetResourceActivitiesQueryResultsOutput.add_member(:status, Shapes::ShapeRef.new(shape: ResourceActivitiesQueryStatus, required: true, location_name: "status"))
    GetResourceActivitiesQueryResultsOutput.add_member(:entries, Shapes::ShapeRef.new(shape: ResourceActivitiesEntryList, location_name: "entries"))
    GetResourceActivitiesQueryResultsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    GetResourceActivitiesQueryResultsOutput.struct_class = Types::GetResourceActivitiesQueryResultsOutput

    GetTaskInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    GetTaskInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    GetTaskInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    GetTaskInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    GetTaskInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    GetTaskInput.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    GetTaskInput.struct_class = Types::GetTaskInput

    GetTaskOutput.add_member(:task, Shapes::ShapeRef.new(shape: Task, required: true, location_name: "task"))
    GetTaskOutput.struct_class = Types::GetTaskOutput

    GitHubConnectionConfig.add_member(:account, Shapes::ShapeRef.new(shape: GitHubAccount, location_name: "account"))
    GitHubConnectionConfig.struct_class = Types::GitHubConnectionConfig

    GitHubConnectionDetails.add_member(:account, Shapes::ShapeRef.new(shape: GitHubAccount, required: true, location_name: "account"))
    GitHubConnectionDetails.struct_class = Types::GitHubConnectionDetails

    GitHubConnectionKey.add_member(:account, Shapes::ShapeRef.new(shape: GitHubAccount, required: true, location_name: "account"))
    GitHubConnectionKey.struct_class = Types::GitHubConnectionKey

    IdentityStoreConfig.add_member(:instance_arn, Shapes::ShapeRef.new(shape: IdentityCenterInstanceArn, required: true, location_name: "instanceArn"))
    IdentityStoreConfig.add_member(:identity_center_role, Shapes::ShapeRef.new(shape: IamRoleArn, required: true, location_name: "identityCenterRole"))
    IdentityStoreConfig.struct_class = Types::IdentityStoreConfig

    IdentityStoreInfo.add_member(:application_arn, Shapes::ShapeRef.new(shape: IdentityStoreApplicationArn, location_name: "applicationArn"))
    IdentityStoreInfo.add_member(:instance_arn, Shapes::ShapeRef.new(shape: IdentityCenterInstanceArn, location_name: "instanceArn"))
    IdentityStoreInfo.add_member(:region, Shapes::ShapeRef.new(shape: AwsRegion, location_name: "region"))
    IdentityStoreInfo.add_member(:identity_center_role, Shapes::ShapeRef.new(shape: IamRoleArn, location_name: "identityCenterRole"))
    IdentityStoreInfo.struct_class = Types::IdentityStoreInfo

    IdentityStoreUpdate.add_member(:config, Shapes::ShapeRef.new(shape: IdentityStoreConfig, location_name: "config"))
    IdentityStoreUpdate.add_member(:disabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "disabled"))
    IdentityStoreUpdate.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IdentityStoreUpdate.add_member_subclass(:config, Types::IdentityStoreUpdate::Config)
    IdentityStoreUpdate.add_member_subclass(:disabled, Types::IdentityStoreUpdate::Disabled)
    IdentityStoreUpdate.add_member_subclass(:unknown, Types::IdentityStoreUpdate::Unknown)
    IdentityStoreUpdate.struct_class = Types::IdentityStoreUpdate

    InboundInvitationSummary.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    InboundInvitationSummary.add_member(:status, Shapes::ShapeRef.new(shape: InvitationStatus, required: true, location_name: "status"))
    InboundInvitationSummary.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    InboundInvitationSummary.struct_class = Types::InboundInvitationSummary

    InboundInvitationSummaryList.member = Shapes::ShapeRef.new(shape: InboundInvitationSummary)

    IntegrityException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    IntegrityException.struct_class = Types::IntegrityException

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    InvitationSummary.add_member(:invitee_account_id, Shapes::ShapeRef.new(shape: InviteeAccountId, required: true, location_name: "inviteeAccountId"))
    InvitationSummary.add_member(:status, Shapes::ShapeRef.new(shape: InvitationStatus, required: true, location_name: "status"))
    InvitationSummary.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    InvitationSummary.struct_class = Types::InvitationSummary

    InvitationSummaryList.member = Shapes::ShapeRef.new(shape: InvitationSummary)

    ListAssessmentAnnotationsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListAssessmentAnnotationsInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListAssessmentAnnotationsInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListAssessmentAnnotationsInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListAssessmentAnnotationsInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ListAssessmentAnnotationsInput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    ListAssessmentAnnotationsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListAssessmentAnnotationsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentAnnotationsInput.struct_class = Types::ListAssessmentAnnotationsInput

    ListAssessmentAnnotationsOutput.add_member(:annotations, Shapes::ShapeRef.new(shape: AnnotationList, required: true, location_name: "annotations"))
    ListAssessmentAnnotationsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentAnnotationsOutput.struct_class = Types::ListAssessmentAnnotationsOutput

    ListAssessmentJournalRecordsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListAssessmentJournalRecordsInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListAssessmentJournalRecordsInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListAssessmentJournalRecordsInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListAssessmentJournalRecordsInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ListAssessmentJournalRecordsInput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, required: true, location_name: "assessmentId"))
    ListAssessmentJournalRecordsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentJournalRecordsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListAssessmentJournalRecordsInput.struct_class = Types::ListAssessmentJournalRecordsInput

    ListAssessmentJournalRecordsOutput.add_member(:records, Shapes::ShapeRef.new(shape: AssessmentJournalRecordList, required: true, location_name: "records"))
    ListAssessmentJournalRecordsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentJournalRecordsOutput.struct_class = Types::ListAssessmentJournalRecordsOutput

    ListAssessmentOutcomesInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListAssessmentOutcomesInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListAssessmentOutcomesInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListAssessmentOutcomesInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListAssessmentOutcomesInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "controlId"))
    ListAssessmentOutcomesInput.add_member(:resource_identifier, Shapes::ShapeRef.new(shape: ResourceIdentifier, location_name: "resourceIdentifier"))
    ListAssessmentOutcomesInput.add_member(:aggregation_level, Shapes::ShapeRef.new(shape: AggregationLevel, location_name: "aggregationLevel"))
    ListAssessmentOutcomesInput.add_member(:start_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startTime"))
    ListAssessmentOutcomesInput.add_member(:end_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endTime"))
    ListAssessmentOutcomesInput.add_member(:period, Shapes::ShapeRef.new(shape: AssessmentOutcomePeriod, location_name: "period"))
    ListAssessmentOutcomesInput.add_member(:statistic, Shapes::ShapeRef.new(shape: AssessmentOutcomeStat, location_name: "statistic"))
    ListAssessmentOutcomesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListAssessmentOutcomesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentOutcomesInput.struct_class = Types::ListAssessmentOutcomesInput

    ListAssessmentOutcomesOutput.add_member(:assessment_outcomes, Shapes::ShapeRef.new(shape: AssessmentOutcomeDataPointList, required: true, location_name: "assessmentOutcomes"))
    ListAssessmentOutcomesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentOutcomesOutput.struct_class = Types::ListAssessmentOutcomesOutput

    ListAssessmentsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListAssessmentsInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListAssessmentsInput.add_member(:filters, Shapes::ShapeRef.new(shape: AssessmentFilterList, location_name: "filters"))
    ListAssessmentsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListAssessmentsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentsInput.struct_class = Types::ListAssessmentsInput

    ListAssessmentsOutput.add_member(:assessments, Shapes::ShapeRef.new(shape: AssessmentSummaryList, required: true, location_name: "assessments"))
    ListAssessmentsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListAssessmentsOutput.struct_class = Types::ListAssessmentsOutput

    ListChatSessionsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListChatSessionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListChatSessionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListChatSessionsInput.struct_class = Types::ListChatSessionsInput

    ListChatSessionsOutput.add_member(:sessions, Shapes::ShapeRef.new(shape: ChatSessionSummaryList, required: true, location_name: "sessions"))
    ListChatSessionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListChatSessionsOutput.struct_class = Types::ListChatSessionsOutput

    ListCommentsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListCommentsInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListCommentsInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListCommentsInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListCommentsInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ListCommentsInput.add_member(:filters, Shapes::ShapeRef.new(shape: CommentFilterList, location_name: "filters"))
    ListCommentsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListCommentsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCommentsInput.struct_class = Types::ListCommentsInput

    ListCommentsOutput.add_member(:comments, Shapes::ShapeRef.new(shape: CommentSummaryList, required: true, location_name: "comments"))
    ListCommentsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCommentsOutput.struct_class = Types::ListCommentsOutput

    ListConnectionItemsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListConnectionItemsInput.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, location_name: "connectionId"))
    ListConnectionItemsInput.add_member(:provider_config, Shapes::ShapeRef.new(shape: ConnectionProviderKey, location_name: "providerConfig"))
    ListConnectionItemsInput.add_member(:parent_id, Shapes::ShapeRef.new(shape: ConnectionItemId, location_name: "parentId"))
    ListConnectionItemsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListConnectionItemsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListConnectionItemsInput.struct_class = Types::ListConnectionItemsInput

    ListConnectionItemsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ConnectionItemList, required: true, location_name: "items"))
    ListConnectionItemsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListConnectionItemsOutput.struct_class = Types::ListConnectionItemsOutput

    ListControlGroupsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListControlGroupsInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListControlGroupsInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListControlGroupsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListControlGroupsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListControlGroupsInput.struct_class = Types::ListControlGroupsInput

    ListControlGroupsOutput.add_member(:control_groups, Shapes::ShapeRef.new(shape: ControlGroupSummaryList, required: true, location_name: "controlGroups"))
    ListControlGroupsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListControlGroupsOutput.struct_class = Types::ListControlGroupsOutput

    ListControlResourcesInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListControlResourcesInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListControlResourcesInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListControlResourcesInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ListControlResourcesInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    ListControlResourcesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListControlResourcesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListControlResourcesInput.struct_class = Types::ListControlResourcesInput

    ListControlResourcesOutput.add_member(:resources, Shapes::ShapeRef.new(shape: DiscoveredResourceList, required: true, location_name: "resources"))
    ListControlResourcesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListControlResourcesOutput.struct_class = Types::ListControlResourcesOutput

    ListControlsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListControlsInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListControlsInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListControlsInput.add_member(:control_group_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlGroupId"))
    ListControlsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListControlsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListControlsInput.struct_class = Types::ListControlsInput

    ListControlsOutput.add_member(:controls, Shapes::ShapeRef.new(shape: ControlSummaryList, required: true, location_name: "controls"))
    ListControlsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListControlsOutput.struct_class = Types::ListControlsOutput

    ListDiscoveredResourcesInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListDiscoveredResourcesInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    ListDiscoveredResourcesInput.add_member(:account_id, Shapes::ShapeRef.new(shape: AwsAccountId, location_name: "accountId"))
    ListDiscoveredResourcesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListDiscoveredResourcesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListDiscoveredResourcesInput.struct_class = Types::ListDiscoveredResourcesInput

    ListDiscoveredResourcesOutput.add_member(:resource_identifiers, Shapes::ShapeRef.new(shape: DiscoveredResourceList, required: true, location_name: "resourceIdentifiers"))
    ListDiscoveredResourcesOutput.add_member(:coverage, Shapes::ShapeRef.new(shape: CoverageStatus, location_name: "coverage"))
    ListDiscoveredResourcesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListDiscoveredResourcesOutput.struct_class = Types::ListDiscoveredResourcesOutput

    ListEnabledFrameworksInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListEnabledFrameworksInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    ListEnabledFrameworksInput.add_member(:filters, Shapes::ShapeRef.new(shape: EnabledFrameworkFilterList, location_name: "filters"))
    ListEnabledFrameworksInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListEnabledFrameworksInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEnabledFrameworksInput.struct_class = Types::ListEnabledFrameworksInput

    ListEnabledFrameworksOutput.add_member(:enabled_frameworks, Shapes::ShapeRef.new(shape: EnabledFrameworkSummaryList, required: true, location_name: "enabledFrameworks"))
    ListEnabledFrameworksOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEnabledFrameworksOutput.struct_class = Types::ListEnabledFrameworksOutput

    ListEnvironmentConnectionsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListEnvironmentConnectionsInput.add_member(:filters, Shapes::ShapeRef.new(shape: ConnectionFilterList, location_name: "filters"))
    ListEnvironmentConnectionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListEnvironmentConnectionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEnvironmentConnectionsInput.struct_class = Types::ListEnvironmentConnectionsInput

    ListEnvironmentConnectionsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ConnectionList, required: true, location_name: "items"))
    ListEnvironmentConnectionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEnvironmentConnectionsOutput.struct_class = Types::ListEnvironmentConnectionsOutput

    ListEnvironmentsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListEnvironmentsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEnvironmentsInput.struct_class = Types::ListEnvironmentsInput

    ListEnvironmentsOutput.add_member(:environments, Shapes::ShapeRef.new(shape: EnvironmentSummaryList, required: true, location_name: "environments"))
    ListEnvironmentsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEnvironmentsOutput.struct_class = Types::ListEnvironmentsOutput

    ListEvidenceAnnotationsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListEvidenceAnnotationsInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListEvidenceAnnotationsInput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    ListEvidenceAnnotationsInput.add_member(:evidence_version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "evidenceVersion"))
    ListEvidenceAnnotationsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListEvidenceAnnotationsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEvidenceAnnotationsInput.struct_class = Types::ListEvidenceAnnotationsInput

    ListEvidenceAnnotationsOutput.add_member(:annotations, Shapes::ShapeRef.new(shape: AnnotationList, required: true, location_name: "annotations"))
    ListEvidenceAnnotationsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEvidenceAnnotationsOutput.struct_class = Types::ListEvidenceAnnotationsOutput

    ListEvidenceInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListEvidenceInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListEvidenceInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEvidenceInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListEvidenceInput.add_member(:filters, Shapes::ShapeRef.new(shape: EvidenceFilterList, location_name: "filters"))
    ListEvidenceInput.struct_class = Types::ListEvidenceInput

    ListEvidenceOutput.add_member(:evidence, Shapes::ShapeRef.new(shape: EvidenceSummaryList, required: true, location_name: "evidence"))
    ListEvidenceOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListEvidenceOutput.struct_class = Types::ListEvidenceOutput

    ListFrameworksInput.add_member(:type, Shapes::ShapeRef.new(shape: FrameworkType, location_name: "type"))
    ListFrameworksInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListFrameworksInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListFrameworksInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListFrameworksInput.struct_class = Types::ListFrameworksInput

    ListFrameworksOutput.add_member(:frameworks, Shapes::ShapeRef.new(shape: FrameworkSummaryList, required: true, location_name: "frameworks"))
    ListFrameworksOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListFrameworksOutput.struct_class = Types::ListFrameworksOutput

    ListInboundInvitationsInput.add_member(:status, Shapes::ShapeRef.new(shape: InvitationStatus, location_name: "status"))
    ListInboundInvitationsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListInboundInvitationsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListInboundInvitationsInput.struct_class = Types::ListInboundInvitationsInput

    ListInboundInvitationsOutput.add_member(:invitation_summaries, Shapes::ShapeRef.new(shape: InboundInvitationSummaryList, required: true, location_name: "invitationSummaries"))
    ListInboundInvitationsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListInboundInvitationsOutput.struct_class = Types::ListInboundInvitationsOutput

    ListOutboundInvitationsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListOutboundInvitationsInput.add_member(:status, Shapes::ShapeRef.new(shape: InvitationStatus, location_name: "status"))
    ListOutboundInvitationsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListOutboundInvitationsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListOutboundInvitationsInput.struct_class = Types::ListOutboundInvitationsInput

    ListOutboundInvitationsOutput.add_member(:invitation_summaries, Shapes::ShapeRef.new(shape: InvitationSummaryList, required: true, location_name: "invitationSummaries"))
    ListOutboundInvitationsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListOutboundInvitationsOutput.struct_class = Types::ListOutboundInvitationsOutput

    ListPermissionSetAssignmentsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListPermissionSetAssignmentsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListPermissionSetAssignmentsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListPermissionSetAssignmentsInput.struct_class = Types::ListPermissionSetAssignmentsInput

    ListPermissionSetAssignmentsOutput.add_member(:assignments, Shapes::ShapeRef.new(shape: PermissionSetAssignmentList, required: true, location_name: "assignments"))
    ListPermissionSetAssignmentsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListPermissionSetAssignmentsOutput.struct_class = Types::ListPermissionSetAssignmentsOutput

    ListPermissionSetsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListPermissionSetsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListPermissionSetsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListPermissionSetsInput.struct_class = Types::ListPermissionSetsInput

    ListPermissionSetsOutput.add_member(:permission_sets, Shapes::ShapeRef.new(shape: PermissionSetSummaryList, required: true, location_name: "permissionSets"))
    ListPermissionSetsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListPermissionSetsOutput.struct_class = Types::ListPermissionSetsOutput

    ListProjectsInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListProjectsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListProjectsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListProjectsInput.struct_class = Types::ListProjectsInput

    ListProjectsOutput.add_member(:projects, Shapes::ShapeRef.new(shape: ProjectSummaryList, location_name: "projects"))
    ListProjectsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListProjectsOutput.struct_class = Types::ListProjectsOutput

    ListTagsForResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    ListTagsForResourceInput.struct_class = Types::ListTagsForResourceInput

    ListTagsForResourceOutput.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "tags"))
    ListTagsForResourceOutput.struct_class = Types::ListTagsForResourceOutput

    ListTaskHistoryInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListTaskHistoryInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListTaskHistoryInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    ListTaskHistoryInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    ListTaskHistoryInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    ListTaskHistoryInput.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    ListTaskHistoryInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListTaskHistoryInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListTaskHistoryInput.struct_class = Types::ListTaskHistoryInput

    ListTaskHistoryOutput.add_member(:history, Shapes::ShapeRef.new(shape: TaskHistoryEntryList, required: true, location_name: "history"))
    ListTaskHistoryOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListTaskHistoryOutput.struct_class = Types::ListTaskHistoryOutput

    ListTasksInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    ListTasksInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ListTasksInput.add_member(:filters, Shapes::ShapeRef.new(shape: TaskFilterList, location_name: "filters"))
    ListTasksInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListTasksInput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListTasksInput.struct_class = Types::ListTasksInput

    ListTasksOutput.add_member(:tasks, Shapes::ShapeRef.new(shape: TaskSummaryList, required: true, location_name: "tasks"))
    ListTasksOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListTasksOutput.struct_class = Types::ListTasksOutput

    OrganizationSummary.add_member(:total_accounts, Shapes::ShapeRef.new(shape: OrganizationSummaryTotalAccountsInteger, location_name: "totalAccounts"))
    OrganizationSummary.add_member(:evaluated_accounts, Shapes::ShapeRef.new(shape: OrganizationSummaryEvaluatedAccountsInteger, location_name: "evaluatedAccounts"))
    OrganizationSummary.add_member(:passed_count, Shapes::ShapeRef.new(shape: OrganizationSummaryPassedCountInteger, location_name: "passedCount"))
    OrganizationSummary.add_member(:failed_count, Shapes::ShapeRef.new(shape: OrganizationSummaryFailedCountInteger, location_name: "failedCount"))
    OrganizationSummary.add_member(:partially_passed_count, Shapes::ShapeRef.new(shape: OrganizationSummaryPartiallyPassedCountInteger, location_name: "partiallyPassedCount"))
    OrganizationSummary.add_member(:not_applicable_count, Shapes::ShapeRef.new(shape: OrganizationSummaryNotApplicableCountInteger, location_name: "notApplicableCount"))
    OrganizationSummary.add_member(:failed_run_count, Shapes::ShapeRef.new(shape: OrganizationSummaryFailedRunCountInteger, location_name: "failedRunCount"))
    OrganizationSummary.add_member(:lowest_scoring_accounts, Shapes::ShapeRef.new(shape: AccountOutcomeList, location_name: "lowestScoringAccounts"))
    OrganizationSummary.struct_class = Types::OrganizationSummary

    OrganizationalUnitIdList.member = Shapes::ShapeRef.new(shape: OrganizationalUnitId)

    OrganizationalUnitIdsUpdate.add_member(:organizational_unit_ids, Shapes::ShapeRef.new(shape: OrganizationalUnitIdList, location_name: "organizationalUnitIds"))
    OrganizationalUnitIdsUpdate.add_member(:cleared, Shapes::ShapeRef.new(shape: Boolean, location_name: "cleared"))
    OrganizationalUnitIdsUpdate.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OrganizationalUnitIdsUpdate.add_member_subclass(:organizational_unit_ids, Types::OrganizationalUnitIdsUpdate::OrganizationalUnitIds)
    OrganizationalUnitIdsUpdate.add_member_subclass(:cleared, Types::OrganizationalUnitIdsUpdate::Cleared)
    OrganizationalUnitIdsUpdate.add_member_subclass(:unknown, Types::OrganizationalUnitIdsUpdate::Unknown)
    OrganizationalUnitIdsUpdate.struct_class = Types::OrganizationalUnitIdsUpdate

    PermissionSetAssignment.add_member(:assignment_id, Shapes::ShapeRef.new(shape: AssignmentId, required: true, location_name: "assignmentId"))
    PermissionSetAssignment.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, required: true, location_name: "principalType"))
    PermissionSetAssignment.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, required: true, location_name: "principalId"))
    PermissionSetAssignment.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    PermissionSetAssignment.add_member(:scope_type, Shapes::ShapeRef.new(shape: ScopeType, location_name: "scopeType"))
    PermissionSetAssignment.add_member(:scope_id, Shapes::ShapeRef.new(shape: ScopeId, location_name: "scopeId"))
    PermissionSetAssignment.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    PermissionSetAssignment.struct_class = Types::PermissionSetAssignment

    PermissionSetAssignmentList.member = Shapes::ShapeRef.new(shape: PermissionSetAssignment)

    PermissionSetDetail.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    PermissionSetDetail.add_member(:name, Shapes::ShapeRef.new(shape: PermissionSetName, required: true, location_name: "name"))
    PermissionSetDetail.add_member(:description, Shapes::ShapeRef.new(shape: PermissionSetDescription, location_name: "description"))
    PermissionSetDetail.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionsList, required: true, location_name: "permissions"))
    PermissionSetDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    PermissionSetDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    PermissionSetDetail.struct_class = Types::PermissionSetDetail

    PermissionSetSummary.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    PermissionSetSummary.add_member(:name, Shapes::ShapeRef.new(shape: PermissionSetName, required: true, location_name: "name"))
    PermissionSetSummary.add_member(:permission_count, Shapes::ShapeRef.new(shape: PermissionSetSummaryPermissionCountInteger, required: true, location_name: "permissionCount"))
    PermissionSetSummary.struct_class = Types::PermissionSetSummary

    PermissionSetSummaryList.member = Shapes::ShapeRef.new(shape: PermissionSetSummary)

    PermissionsList.member = Shapes::ShapeRef.new(shape: Permission)

    ProjectSummary.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    ProjectSummary.struct_class = Types::ProjectSummary

    ProjectSummaryList.member = Shapes::ShapeRef.new(shape: ProjectSummary)

    PublishFrameworkInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    PublishFrameworkInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    PublishFrameworkInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    PublishFrameworkInput.struct_class = Types::PublishFrameworkInput

    PublishFrameworkOutput.add_member(:framework, Shapes::ShapeRef.new(shape: Framework, required: true, location_name: "framework"))
    PublishFrameworkOutput.struct_class = Types::PublishFrameworkOutput

    PutControlStatusOverrideInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    PutControlStatusOverrideInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    PutControlStatusOverrideInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    PutControlStatusOverrideInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    PutControlStatusOverrideInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    PutControlStatusOverrideInput.add_member(:requirement_id, Shapes::ShapeRef.new(shape: RequirementId, location_name: "requirementId"))
    PutControlStatusOverrideInput.add_member(:type, Shapes::ShapeRef.new(shape: StatusOverrideType, required: true, location_name: "type"))
    PutControlStatusOverrideInput.add_member(:justification, Shapes::ShapeRef.new(shape: Justification, location_name: "justification"))
    PutControlStatusOverrideInput.struct_class = Types::PutControlStatusOverrideInput

    PutControlStatusOverrideOutput.add_member(:status_override, Shapes::ShapeRef.new(shape: StatusOverride, location_name: "statusOverride"))
    PutControlStatusOverrideOutput.struct_class = Types::PutControlStatusOverrideOutput

    PutEvidenceInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    PutEvidenceInput.add_member(:content, Shapes::ShapeRef.new(shape: EvidenceContent, location_name: "content"))
    PutEvidenceInput.add_member(:title, Shapes::ShapeRef.new(shape: EvidenceTitle, location_name: "title"))
    PutEvidenceInput.add_member(:description, Shapes::ShapeRef.new(shape: EvidenceDescription, location_name: "description"))
    PutEvidenceInput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, location_name: "evidenceId"))
    PutEvidenceInput.add_member(:content_mime_type, Shapes::ShapeRef.new(shape: String, location_name: "contentMIMEType"))
    PutEvidenceInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    PutEvidenceInput.add_member(:reference, Shapes::ShapeRef.new(shape: EvidenceReference, location_name: "reference"))
    PutEvidenceInput.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, location_name: "connectionId"))
    PutEvidenceInput.add_member(:control_references, Shapes::ShapeRef.new(shape: ControlReferenceList, location_name: "controlReferences"))
    PutEvidenceInput.add_member(:link_mode, Shapes::ShapeRef.new(shape: LinkMode, location_name: "linkMode"))
    PutEvidenceInput.add_member(:purpose, Shapes::ShapeRef.new(shape: EvidencePurpose, location_name: "purpose"))
    PutEvidenceInput.struct_class = Types::PutEvidenceInput

    PutEvidenceOutput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "evidenceId"))
    PutEvidenceOutput.add_member(:version, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "version"))
    PutEvidenceOutput.struct_class = Types::PutEvidenceOutput

    RegionList.member = Shapes::ShapeRef.new(shape: AwsRegion)

    RegisterOrganizationDelegatedAdminInput.add_member(:account_id, Shapes::ShapeRef.new(shape: AwsAccountId, required: true, location_name: "accountId"))
    RegisterOrganizationDelegatedAdminInput.struct_class = Types::RegisterOrganizationDelegatedAdminInput

    RegisterOrganizationDelegatedAdminOutput.add_member(:account_id, Shapes::ShapeRef.new(shape: AwsAccountId, required: true, location_name: "accountId"))
    RegisterOrganizationDelegatedAdminOutput.add_member(:organization_id, Shapes::ShapeRef.new(shape: OrganizationId, required: true, location_name: "organizationId"))
    RegisterOrganizationDelegatedAdminOutput.struct_class = Types::RegisterOrganizationDelegatedAdminOutput

    RejectInvitationInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    RejectInvitationInput.struct_class = Types::RejectInvitationInput

    RejectInvitationOutput.struct_class = Types::RejectInvitationOutput

    Requirement.add_member(:id, Shapes::ShapeRef.new(shape: RequirementId, required: true, location_name: "id"))
    Requirement.add_member(:description, Shapes::ShapeRef.new(shape: RequirementDescription, required: true, location_name: "description"))
    Requirement.struct_class = Types::Requirement

    RequirementList.member = Shapes::ShapeRef.new(shape: Requirement)

    RequirementStatus.add_member(:requirement_id, Shapes::ShapeRef.new(shape: RequirementId, required: true, location_name: "requirementId"))
    RequirementStatus.add_member(:description, Shapes::ShapeRef.new(shape: RequirementDescription, required: true, location_name: "description"))
    RequirementStatus.add_member(:status, Shapes::ShapeRef.new(shape: RequirementComplianceStatus, required: true, location_name: "status"))
    RequirementStatus.add_member(:status_override, Shapes::ShapeRef.new(shape: StatusOverride, location_name: "statusOverride"))
    RequirementStatus.add_member(:rationale, Shapes::ShapeRef.new(shape: RequirementRationale, location_name: "rationale"))
    RequirementStatus.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, location_name: "taskId"))
    RequirementStatus.struct_class = Types::RequirementStatus

    RequirementStatusList.member = Shapes::ShapeRef.new(shape: RequirementStatus)

    ResourceActivitiesEntry.add_member(:action_detail, Shapes::ShapeRef.new(shape: ActionCallDetail, location_name: "actionDetail"))
    ResourceActivitiesEntry.add_member(:resource_detail, Shapes::ShapeRef.new(shape: ResourceCallDetail, location_name: "resourceDetail"))
    ResourceActivitiesEntry.add_member(:session_detail, Shapes::ShapeRef.new(shape: SessionDetail, location_name: "sessionDetail"))
    ResourceActivitiesEntry.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ResourceActivitiesEntry.add_member_subclass(:action_detail, Types::ResourceActivitiesEntry::ActionDetail)
    ResourceActivitiesEntry.add_member_subclass(:resource_detail, Types::ResourceActivitiesEntry::ResourceDetail)
    ResourceActivitiesEntry.add_member_subclass(:session_detail, Types::ResourceActivitiesEntry::SessionDetail)
    ResourceActivitiesEntry.add_member_subclass(:unknown, Types::ResourceActivitiesEntry::Unknown)
    ResourceActivitiesEntry.struct_class = Types::ResourceActivitiesEntry

    ResourceActivitiesEntryList.member = Shapes::ShapeRef.new(shape: ResourceActivitiesEntry)

    ResourceActivitiesFilter.add_member(:name, Shapes::ShapeRef.new(shape: ResourceActivitiesFilterName, required: true, location_name: "name"))
    ResourceActivitiesFilter.add_member(:values, Shapes::ShapeRef.new(shape: AgentSessionIdValueList, required: true, location_name: "values"))
    ResourceActivitiesFilter.struct_class = Types::ResourceActivitiesFilter

    ResourceActivitiesFilterList.member = Shapes::ShapeRef.new(shape: ResourceActivitiesFilter)

    ResourceCallDetail.add_member(:resource_type, Shapes::ShapeRef.new(shape: CloudFormationResourceType, location_name: "resourceType"))
    ResourceCallDetail.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "arn"))
    ResourceCallDetail.add_member(:access_type, Shapes::ShapeRef.new(shape: ResourceAccessType, required: true, location_name: "accessType"))
    ResourceCallDetail.add_member(:success_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "successCount"))
    ResourceCallDetail.add_member(:failure_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "failureCount"))
    ResourceCallDetail.struct_class = Types::ResourceCallDetail

    ResourceFiltersList.member = Shapes::ShapeRef.new(shape: ResourceFilter)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    RevokePermissionSetInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    RevokePermissionSetInput.add_member(:assignment_id, Shapes::ShapeRef.new(shape: AssignmentId, required: true, location_name: "assignmentId"))
    RevokePermissionSetInput.struct_class = Types::RevokePermissionSetInput

    RevokePermissionSetOutput.struct_class = Types::RevokePermissionSetOutput

    S3ConnectionConfig.add_member(:source_uri, Shapes::ShapeRef.new(shape: SourceUri, required: true, location_name: "sourceUri"))
    S3ConnectionConfig.add_member(:expected_bucket_owner, Shapes::ShapeRef.new(shape: ExpectedBucketOwner, location_name: "expectedBucketOwner"))
    S3ConnectionConfig.struct_class = Types::S3ConnectionConfig

    S3ConnectionDetails.add_member(:source_uri, Shapes::ShapeRef.new(shape: SourceUri, required: true, location_name: "sourceUri"))
    S3ConnectionDetails.add_member(:expected_bucket_owner, Shapes::ShapeRef.new(shape: ExpectedBucketOwner, location_name: "expectedBucketOwner"))
    S3ConnectionDetails.struct_class = Types::S3ConnectionDetails

    S3ConnectionKey.add_member(:source_uri, Shapes::ShapeRef.new(shape: SourceUri, required: true, location_name: "sourceUri"))
    S3ConnectionKey.struct_class = Types::S3ConnectionKey

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SessionDetail.add_member(:session_id, Shapes::ShapeRef.new(shape: AgentSessionId, required: true, location_name: "sessionId"))
    SessionDetail.struct_class = Types::SessionDetail

    SharePointConnectionConfig.add_member(:tenant_id, Shapes::ShapeRef.new(shape: EntraTenantId, location_name: "tenantId"))
    SharePointConnectionConfig.add_member(:sites, Shapes::ShapeRef.new(shape: SiteUrlList, required: true, location_name: "sites"))
    SharePointConnectionConfig.struct_class = Types::SharePointConnectionConfig

    SharePointConnectionDetails.add_member(:tenant_id, Shapes::ShapeRef.new(shape: EntraTenantId, required: true, location_name: "tenantId"))
    SharePointConnectionDetails.add_member(:site_url, Shapes::ShapeRef.new(shape: SiteUrl, location_name: "siteUrl"))
    SharePointConnectionDetails.add_member(:sites, Shapes::ShapeRef.new(shape: SiteUrlList, location_name: "sites"))
    SharePointConnectionDetails.struct_class = Types::SharePointConnectionDetails

    SharePointConnectionKey.add_member(:tenant_id, Shapes::ShapeRef.new(shape: EntraTenantId, required: true, location_name: "tenantId"))
    SharePointConnectionKey.struct_class = Types::SharePointConnectionKey

    SiteUrlList.member = Shapes::ShapeRef.new(shape: SiteUrl)

    StartAssessmentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    StartAssessmentInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    StartAssessmentInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    StartAssessmentInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "controlId"))
    StartAssessmentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    StartAssessmentInput.add_member(:context, Shapes::ShapeRef.new(shape: StartAssessmentInputContextString, location_name: "context"))
    StartAssessmentInput.struct_class = Types::StartAssessmentInput

    StartAssessmentOutput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, location_name: "assessmentId"))
    StartAssessmentOutput.struct_class = Types::StartAssessmentOutput

    StartAssessmentReportExportInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    StartAssessmentReportExportInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    StartAssessmentReportExportInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    StartAssessmentReportExportInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    StartAssessmentReportExportInput.add_member(:control_ids, Shapes::ShapeRef.new(shape: AssessmentReportControlIdList, location_name: "controlIds"))
    StartAssessmentReportExportInput.struct_class = Types::StartAssessmentReportExportInput

    StartAssessmentReportExportOutput.add_member(:export_id, Shapes::ShapeRef.new(shape: ExportId, required: true, location_name: "exportId"))
    StartAssessmentReportExportOutput.struct_class = Types::StartAssessmentReportExportOutput

    StartResourceActivitiesQueryInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    StartResourceActivitiesQueryInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    StartResourceActivitiesQueryInput.add_member(:actor_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "actorArn"))
    StartResourceActivitiesQueryInput.add_member(:start_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startTime"))
    StartResourceActivitiesQueryInput.add_member(:end_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endTime"))
    StartResourceActivitiesQueryInput.add_member(:aggregation_levels, Shapes::ShapeRef.new(shape: ActivityAggregationLevelList, location_name: "aggregationLevels"))
    StartResourceActivitiesQueryInput.add_member(:filters, Shapes::ShapeRef.new(shape: ResourceActivitiesFilterList, location_name: "filters"))
    StartResourceActivitiesQueryInput.struct_class = Types::StartResourceActivitiesQueryInput

    StartResourceActivitiesQueryOutput.add_member(:query_id, Shapes::ShapeRef.new(shape: ResourceActivitiesQueryId, required: true, location_name: "queryId"))
    StartResourceActivitiesQueryOutput.struct_class = Types::StartResourceActivitiesQueryOutput

    StatusOverride.add_member(:type, Shapes::ShapeRef.new(shape: StatusOverrideType, required: true, location_name: "type"))
    StatusOverride.add_member(:justification, Shapes::ShapeRef.new(shape: Justification, required: true, location_name: "justification"))
    StatusOverride.add_member(:declared_by, Shapes::ShapeRef.new(shape: StatusOverrideActor, required: true, location_name: "declaredBy"))
    StatusOverride.add_member(:declared_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "declaredAt"))
    StatusOverride.struct_class = Types::StatusOverride

    Tag.add_member(:key, Shapes::ShapeRef.new(shape: TagKey, required: true, location_name: "key"))
    Tag.add_member(:value, Shapes::ShapeRef.new(shape: TagValue, required: true, location_name: "value"))
    Tag.struct_class = Types::Tag

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagList.member = Shapes::ShapeRef.new(shape: Tag)

    TagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    TagResourceInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, required: true, location_name: "tags"))
    TagResourceInput.struct_class = Types::TagResourceInput

    TagResourceOutput.struct_class = Types::TagResourceOutput

    Task.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    Task.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    Task.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    Task.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    Task.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    Task.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    Task.add_member(:title, Shapes::ShapeRef.new(shape: TaskTitle, required: true, location_name: "title"))
    Task.add_member(:description, Shapes::ShapeRef.new(shape: TaskDescription, location_name: "description"))
    Task.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, required: true, location_name: "status"))
    Task.add_member(:created_by, Shapes::ShapeRef.new(shape: String, location_name: "createdBy"))
    Task.add_member(:due_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "dueAt"))
    Task.add_member(:priority, Shapes::ShapeRef.new(shape: TaskPriority, location_name: "priority"))
    Task.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    Task.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    Task.struct_class = Types::Task

    TaskFilter.add_member(:name, Shapes::ShapeRef.new(shape: TaskFilterName, required: true, location_name: "name"))
    TaskFilter.add_member(:values, Shapes::ShapeRef.new(shape: FilterValueList, required: true, location_name: "values"))
    TaskFilter.struct_class = Types::TaskFilter

    TaskFilterList.member = Shapes::ShapeRef.new(shape: TaskFilter)

    TaskHistoryEntry.add_member(:comment, Shapes::ShapeRef.new(shape: TaskHistoryComment, required: true, location_name: "comment"))
    TaskHistoryEntry.add_member(:modified_by, Shapes::ShapeRef.new(shape: String, required: true, location_name: "modifiedBy"))
    TaskHistoryEntry.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    TaskHistoryEntry.struct_class = Types::TaskHistoryEntry

    TaskHistoryEntryList.member = Shapes::ShapeRef.new(shape: TaskHistoryEntry)

    TaskKey.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    TaskKey.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    TaskKey.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    TaskKey.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    TaskKey.struct_class = Types::TaskKey

    TaskKeyList.member = Shapes::ShapeRef.new(shape: TaskKey)

    TaskList.member = Shapes::ShapeRef.new(shape: Task)

    TaskSummary.add_member(:environment, Shapes::ShapeRef.new(shape: EnvironmentId, required: true, location_name: "environment"))
    TaskSummary.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    TaskSummary.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    TaskSummary.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    TaskSummary.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    TaskSummary.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    TaskSummary.add_member(:title, Shapes::ShapeRef.new(shape: TaskTitle, required: true, location_name: "title"))
    TaskSummary.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, required: true, location_name: "status"))
    TaskSummary.add_member(:created_by, Shapes::ShapeRef.new(shape: String, location_name: "createdBy"))
    TaskSummary.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, location_name: "assessmentId"))
    TaskSummary.add_member(:due_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "dueAt"))
    TaskSummary.add_member(:priority, Shapes::ShapeRef.new(shape: TaskPriority, location_name: "priority"))
    TaskSummary.struct_class = Types::TaskSummary

    TaskSummaryList.member = Shapes::ShapeRef.new(shape: TaskSummary)

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UntagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    UntagResourceInput.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location_name: "tagKeys"))
    UntagResourceInput.struct_class = Types::UntagResourceInput

    UntagResourceOutput.struct_class = Types::UntagResourceOutput

    UpdateCommentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateCommentInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    UpdateCommentInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    UpdateCommentInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    UpdateCommentInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    UpdateCommentInput.add_member(:comment_id, Shapes::ShapeRef.new(shape: CommentId, required: true, location_name: "commentId"))
    UpdateCommentInput.add_member(:content, Shapes::ShapeRef.new(shape: CommentContent, location_name: "content"))
    UpdateCommentInput.struct_class = Types::UpdateCommentInput

    UpdateCommentOutput.struct_class = Types::UpdateCommentOutput

    UpdateControlGroupInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateControlGroupInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    UpdateControlGroupInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    UpdateControlGroupInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    UpdateControlGroupInput.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, location_name: "title"))
    UpdateControlGroupInput.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    UpdateControlGroupInput.add_member(:display_order, Shapes::ShapeRef.new(shape: DisplayOrder, location_name: "displayOrder"))
    UpdateControlGroupInput.struct_class = Types::UpdateControlGroupInput

    UpdateControlGroupOutput.struct_class = Types::UpdateControlGroupOutput

    UpdateControlInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateControlInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    UpdateControlInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    UpdateControlInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    UpdateControlInput.add_member(:parent_control_id, Shapes::ShapeRef.new(shape: ControlID, location_name: "parentControlId"))
    UpdateControlInput.add_member(:title, Shapes::ShapeRef.new(shape: ControlTitle, location_name: "title"))
    UpdateControlInput.add_member(:description, Shapes::ShapeRef.new(shape: ControlDescription, location_name: "description"))
    UpdateControlInput.add_member(:requirements, Shapes::ShapeRef.new(shape: RequirementList, location_name: "requirements"))
    UpdateControlInput.add_member(:display_order, Shapes::ShapeRef.new(shape: DisplayOrder, location_name: "displayOrder"))
    UpdateControlInput.add_member(:control_intents, Shapes::ShapeRef.new(shape: ControlIntentList, location_name: "controlIntents"))
    UpdateControlInput.add_member(:workflow_type, Shapes::ShapeRef.new(shape: WorkflowType, location_name: "workflowType"))
    UpdateControlInput.struct_class = Types::UpdateControlInput

    UpdateControlOutput.struct_class = Types::UpdateControlOutput

    UpdateEnvironmentInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateEnvironmentInput.add_member(:description, Shapes::ShapeRef.new(shape: EnvironmentDescription, location_name: "description"))
    UpdateEnvironmentInput.add_member(:identity_store, Shapes::ShapeRef.new(shape: IdentityStoreUpdate, location_name: "identityStore"))
    UpdateEnvironmentInput.add_member(:operator_role, Shapes::ShapeRef.new(shape: IamRoleArn, location_name: "operatorRole"))
    UpdateEnvironmentInput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: OptionalKmsKeyArn, location_name: "kmsKeyArn"))
    UpdateEnvironmentInput.add_member(:regions, Shapes::ShapeRef.new(shape: RegionList, location_name: "regions"))
    UpdateEnvironmentInput.add_member(:environment_scope, Shapes::ShapeRef.new(shape: EnvironmentScope, location_name: "environmentScope"))
    UpdateEnvironmentInput.add_member(:organizational_unit_ids, Shapes::ShapeRef.new(shape: OrganizationalUnitIdsUpdate, location_name: "organizationalUnitIds"))
    UpdateEnvironmentInput.struct_class = Types::UpdateEnvironmentInput

    UpdateEnvironmentOutput.struct_class = Types::UpdateEnvironmentOutput

    UpdateEvidenceInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateEvidenceInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    UpdateEvidenceInput.add_member(:evidence_id, Shapes::ShapeRef.new(shape: UpdateEvidenceInputEvidenceIdString, required: true, location_name: "evidenceId"))
    UpdateEvidenceInput.add_member(:title, Shapes::ShapeRef.new(shape: EvidenceTitle, location_name: "title"))
    UpdateEvidenceInput.add_member(:description, Shapes::ShapeRef.new(shape: EvidenceDescription, location_name: "description"))
    UpdateEvidenceInput.add_member(:add_control_reference_links, Shapes::ShapeRef.new(shape: ControlReferenceList, location_name: "addControlReferenceLinks"))
    UpdateEvidenceInput.add_member(:remove_control_reference_links, Shapes::ShapeRef.new(shape: ControlReferenceList, location_name: "removeControlReferenceLinks"))
    UpdateEvidenceInput.add_member(:link_mode, Shapes::ShapeRef.new(shape: LinkMode, location_name: "linkMode"))
    UpdateEvidenceInput.struct_class = Types::UpdateEvidenceInput

    UpdateEvidenceOutput.struct_class = Types::UpdateEvidenceOutput

    UpdateFrameworkInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateFrameworkInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    UpdateFrameworkInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    UpdateFrameworkInput.add_member(:title, Shapes::ShapeRef.new(shape: FrameworkTitle, location_name: "title"))
    UpdateFrameworkInput.add_member(:description, Shapes::ShapeRef.new(shape: FrameworkDescription, location_name: "description"))
    UpdateFrameworkInput.struct_class = Types::UpdateFrameworkInput

    UpdateFrameworkOutput.add_member(:framework, Shapes::ShapeRef.new(shape: Framework, required: true, location_name: "framework"))
    UpdateFrameworkOutput.struct_class = Types::UpdateFrameworkOutput

    UpdatePermissionSetInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdatePermissionSetInput.add_member(:permission_set_id, Shapes::ShapeRef.new(shape: PermissionSetId, required: true, location_name: "permissionSetId"))
    UpdatePermissionSetInput.add_member(:name, Shapes::ShapeRef.new(shape: PermissionSetName, location_name: "name"))
    UpdatePermissionSetInput.add_member(:description, Shapes::ShapeRef.new(shape: PermissionSetDescription, location_name: "description"))
    UpdatePermissionSetInput.add_member(:permissions, Shapes::ShapeRef.new(shape: PermissionsList, location_name: "permissions"))
    UpdatePermissionSetInput.struct_class = Types::UpdatePermissionSetInput

    UpdatePermissionSetOutput.struct_class = Types::UpdatePermissionSetOutput

    UpdateProjectInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateProjectInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    UpdateProjectInput.add_member(:resource_filters, Shapes::ShapeRef.new(shape: ResourceFiltersList, location_name: "resourceFilters"))
    UpdateProjectInput.struct_class = Types::UpdateProjectInput

    UpdateProjectOutput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, location_name: "project"))
    UpdateProjectOutput.add_member(:resource_filters, Shapes::ShapeRef.new(shape: ResourceFiltersList, location_name: "resourceFilters"))
    UpdateProjectOutput.struct_class = Types::UpdateProjectOutput

    UpdateTaskInput.add_member(:environment_arn, Shapes::ShapeRef.new(shape: EnvironmentArn, required: true, location_name: "environmentArn"))
    UpdateTaskInput.add_member(:project, Shapes::ShapeRef.new(shape: ProjectName, required: true, location_name: "project"))
    UpdateTaskInput.add_member(:framework, Shapes::ShapeRef.new(shape: FrameworkName, required: true, location_name: "framework"))
    UpdateTaskInput.add_member(:framework_version, Shapes::ShapeRef.new(shape: FrameworkVersion, required: true, location_name: "frameworkVersion"))
    UpdateTaskInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ControlID, required: true, location_name: "controlId"))
    UpdateTaskInput.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentId, location_name: "assessmentId"))
    UpdateTaskInput.add_member(:task_id, Shapes::ShapeRef.new(shape: TaskId, required: true, location_name: "taskId"))
    UpdateTaskInput.add_member(:status, Shapes::ShapeRef.new(shape: TaskStatus, location_name: "status"))
    UpdateTaskInput.add_member(:due_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "dueAt"))
    UpdateTaskInput.add_member(:priority, Shapes::ShapeRef.new(shape: TaskPriority, location_name: "priority"))
    UpdateTaskInput.struct_class = Types::UpdateTaskInput

    UpdateTaskOutput.add_member(:task, Shapes::ShapeRef.new(shape: Task, required: true, location_name: "task"))
    UpdateTaskOutput.struct_class = Types::UpdateTaskOutput

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.struct_class = Types::ValidationException


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2022-07-26"

      api.metadata = {
        "apiVersion" => "2022-07-26",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "assurance",
        "protocol" => "smithy-rpc-v2-cbor",
        "protocols" => ["smithy-rpc-v2-cbor"],
        "serviceFullName" => "AWS Assurance",
        "serviceId" => "Assurance",
        "signatureVersion" => "v4",
        "signingName" => "assurance",
        "targetPrefix" => "Assurance",
        "uid" => "assurance-2022-07-26",
      }

      api.add_operation(:accept_invitation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AcceptInvitation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AcceptInvitationInput)
        o.output = Shapes::ShapeRef.new(shape: AcceptInvitationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:assign_permission_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssignPermissionSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AssignPermissionSetInput)
        o.output = Shapes::ShapeRef.new(shape: AssignPermissionSetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:batch_get_comment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetComment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: BatchGetCommentInput)
        o.output = Shapes::ShapeRef.new(shape: BatchGetCommentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:batch_get_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetControl"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: BatchGetControlInput)
        o.output = Shapes::ShapeRef.new(shape: BatchGetControlOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:batch_get_task, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetTask"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: BatchGetTaskInput)
        o.output = Shapes::ShapeRef.new(shape: BatchGetTaskOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:chat, Seahorse::Model::Operation.new.tap do |o|
        o.name = "Chat"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ChatInput)
        o.output = Shapes::ShapeRef.new(shape: ChatOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_comment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateComment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateCommentInput)
        o.output = Shapes::ShapeRef.new(shape: CreateCommentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateControl"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateControlInput)
        o.output = Shapes::ShapeRef.new(shape: CreateControlOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_control_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateControlGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateControlGroupInput)
        o.output = Shapes::ShapeRef.new(shape: CreateControlGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateEnvironment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateEnvironmentInput)
        o.output = Shapes::ShapeRef.new(shape: CreateEnvironmentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_environment_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateEnvironmentConnection"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateEnvironmentConnectionInput)
        o.output = Shapes::ShapeRef.new(shape: CreateEnvironmentConnectionOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_framework, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateFramework"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateFrameworkInput)
        o.output = Shapes::ShapeRef.new(shape: CreateFrameworkOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_invitation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateInvitation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateInvitationInput)
        o.output = Shapes::ShapeRef.new(shape: CreateInvitationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_permission_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreatePermissionSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreatePermissionSetInput)
        o.output = Shapes::ShapeRef.new(shape: CreatePermissionSetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:create_project, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateProject"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateProjectInput)
        o.output = Shapes::ShapeRef.new(shape: CreateProjectOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_comment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteComment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteCommentInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteCommentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteControl"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteControlInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteControlOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_control_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteControlGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteControlGroupInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteControlGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteEnvironment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteEnvironmentInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteEnvironmentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_environment_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteEnvironmentConnection"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteEnvironmentConnectionInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteEnvironmentConnectionOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_evidence, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteEvidence"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteEvidenceInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteEvidenceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_framework, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteFramework"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteFrameworkInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteFrameworkOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_invitation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteInvitation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteInvitationInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteInvitationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_permission_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeletePermissionSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeletePermissionSetInput)
        o.output = Shapes::ShapeRef.new(shape: DeletePermissionSetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:delete_project, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteProject"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteProjectInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteProjectOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:deregister_organization_delegated_admin, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeregisterOrganizationDelegatedAdmin"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeregisterOrganizationDelegatedAdminInput)
        o.output = Shapes::ShapeRef.new(shape: DeregisterOrganizationDelegatedAdminOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:disable_framework, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisableFramework"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DisableFrameworkInput)
        o.output = Shapes::ShapeRef.new(shape: DisableFrameworkOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:enable_framework, Seahorse::Model::Operation.new.tap do |o|
        o.name = "EnableFramework"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: EnableFrameworkInput)
        o.output = Shapes::ShapeRef.new(shape: EnableFrameworkOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_annotation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAnnotation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAnnotationInput)
        o.output = Shapes::ShapeRef.new(shape: GetAnnotationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_assessment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAssessment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAssessmentInput)
        o.output = Shapes::ShapeRef.new(shape: GetAssessmentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_assessment_report_content, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAssessmentReportContent"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAssessmentReportContentInput)
        o.output = Shapes::ShapeRef.new(shape: GetAssessmentReportContentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_assessment_report_export, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAssessmentReportExport"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAssessmentReportExportInput)
        o.output = Shapes::ShapeRef.new(shape: GetAssessmentReportExportOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_chat_messages, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetChatMessages"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetChatMessagesInput)
        o.output = Shapes::ShapeRef.new(shape: GetChatMessagesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_comment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetComment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetCommentInput)
        o.output = Shapes::ShapeRef.new(shape: GetCommentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetControl"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetControlInput)
        o.output = Shapes::ShapeRef.new(shape: GetControlOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_control_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetControlGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetControlGroupInput)
        o.output = Shapes::ShapeRef.new(shape: GetControlGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_control_status, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetControlStatus"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetControlStatusInput)
        o.output = Shapes::ShapeRef.new(shape: GetControlStatusOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEnvironment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetEnvironmentInput)
        o.output = Shapes::ShapeRef.new(shape: GetEnvironmentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_evidence, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEvidence"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetEvidenceInput)
        o.output = Shapes::ShapeRef.new(shape: GetEvidenceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_evidence_content, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEvidenceContent"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetEvidenceContentInput)
        o.output = Shapes::ShapeRef.new(shape: GetEvidenceContentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: IntegrityException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_framework, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetFramework"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetFrameworkInput)
        o.output = Shapes::ShapeRef.new(shape: GetFrameworkOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_invitation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetInvitation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetInvitationInput)
        o.output = Shapes::ShapeRef.new(shape: GetInvitationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_permission_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPermissionSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetPermissionSetInput)
        o.output = Shapes::ShapeRef.new(shape: GetPermissionSetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_project, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetProject"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetProjectInput)
        o.output = Shapes::ShapeRef.new(shape: GetProjectOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_resource_activities_query_results, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourceActivitiesQueryResults"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetResourceActivitiesQueryResultsInput)
        o.output = Shapes::ShapeRef.new(shape: GetResourceActivitiesQueryResultsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_task, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTask"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetTaskInput)
        o.output = Shapes::ShapeRef.new(shape: GetTaskOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:list_assessment_annotations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAssessmentAnnotations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAssessmentAnnotationsInput)
        o.output = Shapes::ShapeRef.new(shape: ListAssessmentAnnotationsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_assessment_journal_records, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAssessmentJournalRecords"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAssessmentJournalRecordsInput)
        o.output = Shapes::ShapeRef.new(shape: ListAssessmentJournalRecordsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_assessment_outcomes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAssessmentOutcomes"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAssessmentOutcomesInput)
        o.output = Shapes::ShapeRef.new(shape: ListAssessmentOutcomesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_assessments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAssessments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAssessmentsInput)
        o.output = Shapes::ShapeRef.new(shape: ListAssessmentsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_chat_sessions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListChatSessions"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListChatSessionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListChatSessionsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_comments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListComments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListCommentsInput)
        o.output = Shapes::ShapeRef.new(shape: ListCommentsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_connection_items, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListConnectionItems"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListConnectionItemsInput)
        o.output = Shapes::ShapeRef.new(shape: ListConnectionItemsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_control_groups, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListControlGroups"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListControlGroupsInput)
        o.output = Shapes::ShapeRef.new(shape: ListControlGroupsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_control_resources, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListControlResources"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListControlResourcesInput)
        o.output = Shapes::ShapeRef.new(shape: ListControlResourcesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_controls, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListControls"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListControlsInput)
        o.output = Shapes::ShapeRef.new(shape: ListControlsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_discovered_resources, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDiscoveredResources"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListDiscoveredResourcesInput)
        o.output = Shapes::ShapeRef.new(shape: ListDiscoveredResourcesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_enabled_frameworks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEnabledFrameworks"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListEnabledFrameworksInput)
        o.output = Shapes::ShapeRef.new(shape: ListEnabledFrameworksOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_environment_connections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEnvironmentConnections"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListEnvironmentConnectionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListEnvironmentConnectionsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_environments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEnvironments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListEnvironmentsInput)
        o.output = Shapes::ShapeRef.new(shape: ListEnvironmentsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_evidence, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEvidence"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListEvidenceInput)
        o.output = Shapes::ShapeRef.new(shape: ListEvidenceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_evidence_annotations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEvidenceAnnotations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListEvidenceAnnotationsInput)
        o.output = Shapes::ShapeRef.new(shape: ListEvidenceAnnotationsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_frameworks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListFrameworks"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListFrameworksInput)
        o.output = Shapes::ShapeRef.new(shape: ListFrameworksOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_inbound_invitations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListInboundInvitations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListInboundInvitationsInput)
        o.output = Shapes::ShapeRef.new(shape: ListInboundInvitationsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_outbound_invitations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListOutboundInvitations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListOutboundInvitationsInput)
        o.output = Shapes::ShapeRef.new(shape: ListOutboundInvitationsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_permission_set_assignments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPermissionSetAssignments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListPermissionSetAssignmentsInput)
        o.output = Shapes::ShapeRef.new(shape: ListPermissionSetAssignmentsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_permission_sets, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPermissionSets"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListPermissionSetsInput)
        o.output = Shapes::ShapeRef.new(shape: ListPermissionSetsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_projects, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListProjects"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListProjectsInput)
        o.output = Shapes::ShapeRef.new(shape: ListProjectsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceInput)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:list_task_history, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTaskHistory"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListTaskHistoryInput)
        o.output = Shapes::ShapeRef.new(shape: ListTaskHistoryOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_tasks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTasks"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListTasksInput)
        o.output = Shapes::ShapeRef.new(shape: ListTasksOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:publish_framework, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PublishFramework"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PublishFrameworkInput)
        o.output = Shapes::ShapeRef.new(shape: PublishFrameworkOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:put_control_status_override, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutControlStatusOverride"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PutControlStatusOverrideInput)
        o.output = Shapes::ShapeRef.new(shape: PutControlStatusOverrideOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:put_evidence, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutEvidence"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PutEvidenceInput)
        o.output = Shapes::ShapeRef.new(shape: PutEvidenceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:register_organization_delegated_admin, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RegisterOrganizationDelegatedAdmin"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RegisterOrganizationDelegatedAdminInput)
        o.output = Shapes::ShapeRef.new(shape: RegisterOrganizationDelegatedAdminOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:reject_invitation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RejectInvitation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RejectInvitationInput)
        o.output = Shapes::ShapeRef.new(shape: RejectInvitationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:revoke_permission_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RevokePermissionSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RevokePermissionSetInput)
        o.output = Shapes::ShapeRef.new(shape: RevokePermissionSetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:start_assessment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartAssessment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartAssessmentInput)
        o.output = Shapes::ShapeRef.new(shape: StartAssessmentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:start_assessment_report_export, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartAssessmentReportExport"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartAssessmentReportExportInput)
        o.output = Shapes::ShapeRef.new(shape: StartAssessmentReportExportOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:start_resource_activities_query, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartResourceActivitiesQuery"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: StartResourceActivitiesQueryInput)
        o.output = Shapes::ShapeRef.new(shape: StartResourceActivitiesQueryOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: TagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: TagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_comment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateComment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateCommentInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateCommentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_control, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateControl"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateControlInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateControlOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_control_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateControlGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateControlGroupInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateControlGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_environment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateEnvironment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateEnvironmentInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateEnvironmentOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_evidence, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateEvidence"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateEvidenceInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateEvidenceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_framework, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateFramework"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateFrameworkInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateFrameworkOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_permission_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdatePermissionSet"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdatePermissionSetInput)
        o.output = Shapes::ShapeRef.new(shape: UpdatePermissionSetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_project, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateProject"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateProjectInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateProjectOutput)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_task, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateTask"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateTaskInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateTaskOutput)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)
    end

  end
end
