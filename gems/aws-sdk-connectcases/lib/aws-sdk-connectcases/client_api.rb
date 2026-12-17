# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::ConnectCases
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    Arn = Shapes::StringShape.new(name: 'Arn')
    AssociationTime = Shapes::TimestampShape.new(name: 'AssociationTime', timestampFormat: "iso8601")
    AuditEvent = Shapes::StructureShape.new(name: 'AuditEvent')
    AuditEventDateTime = Shapes::TimestampShape.new(name: 'AuditEventDateTime', timestampFormat: "iso8601")
    AuditEventField = Shapes::StructureShape.new(name: 'AuditEventField')
    AuditEventFieldId = Shapes::StringShape.new(name: 'AuditEventFieldId')
    AuditEventFieldList = Shapes::ListShape.new(name: 'AuditEventFieldList')
    AuditEventFieldValueUnion = Shapes::UnionShape.new(name: 'AuditEventFieldValueUnion')
    AuditEventFieldValueUnionStringValueString = Shapes::StringShape.new(name: 'AuditEventFieldValueUnionStringValueString')
    AuditEventId = Shapes::StringShape.new(name: 'AuditEventId')
    AuditEventPerformedBy = Shapes::StructureShape.new(name: 'AuditEventPerformedBy')
    AuditEventType = Shapes::StringShape.new(name: 'AuditEventType')
    AuditMergeMetadata = Shapes::StructureShape.new(name: 'AuditMergeMetadata')
    AuditMergeMetadataMergeEventIdString = Shapes::StringShape.new(name: 'AuditMergeMetadataMergeEventIdString')
    AutoIncludeFields = Shapes::StringShape.new(name: 'AutoIncludeFields')
    BasicLayout = Shapes::StructureShape.new(name: 'BasicLayout')
    BatchCreateRelatedItemErrorEntry = Shapes::StructureShape.new(name: 'BatchCreateRelatedItemErrorEntry')
    BatchCreateRelatedItemErrorEntryList = Shapes::ListShape.new(name: 'BatchCreateRelatedItemErrorEntryList')
    BatchCreateRelatedItemIdentifier = Shapes::StructureShape.new(name: 'BatchCreateRelatedItemIdentifier')
    BatchCreateRelatedItemRequest = Shapes::StructureShape.new(name: 'BatchCreateRelatedItemRequest')
    BatchCreateRelatedItemRequestCasesList = Shapes::ListShape.new(name: 'BatchCreateRelatedItemRequestCasesList')
    BatchCreateRelatedItemRequestClientTokenString = Shapes::StringShape.new(name: 'BatchCreateRelatedItemRequestClientTokenString')
    BatchCreateRelatedItemResponse = Shapes::StructureShape.new(name: 'BatchCreateRelatedItemResponse')
    BatchCreateRelatedItemSuccessEntry = Shapes::StructureShape.new(name: 'BatchCreateRelatedItemSuccessEntry')
    BatchCreateRelatedItemSuccessEntryList = Shapes::ListShape.new(name: 'BatchCreateRelatedItemSuccessEntryList')
    BatchGetCaseRuleRequest = Shapes::StructureShape.new(name: 'BatchGetCaseRuleRequest')
    BatchGetCaseRuleResponse = Shapes::StructureShape.new(name: 'BatchGetCaseRuleResponse')
    BatchGetCaseRuleResponseCaseRulesList = Shapes::ListShape.new(name: 'BatchGetCaseRuleResponseCaseRulesList')
    BatchGetCaseRuleResponseErrorsList = Shapes::ListShape.new(name: 'BatchGetCaseRuleResponseErrorsList')
    BatchGetCaseRuleResponseUnprocessedCaseRulesList = Shapes::ListShape.new(name: 'BatchGetCaseRuleResponseUnprocessedCaseRulesList')
    BatchGetFieldIdentifierList = Shapes::ListShape.new(name: 'BatchGetFieldIdentifierList')
    BatchGetFieldRequest = Shapes::StructureShape.new(name: 'BatchGetFieldRequest')
    BatchGetFieldResponse = Shapes::StructureShape.new(name: 'BatchGetFieldResponse')
    BatchGetFieldResponseErrorsList = Shapes::ListShape.new(name: 'BatchGetFieldResponseErrorsList')
    BatchGetFieldResponseFieldsList = Shapes::ListShape.new(name: 'BatchGetFieldResponseFieldsList')
    BatchPutFieldOptionsRequest = Shapes::StructureShape.new(name: 'BatchPutFieldOptionsRequest')
    BatchPutFieldOptionsRequestOptionsList = Shapes::ListShape.new(name: 'BatchPutFieldOptionsRequestOptionsList')
    BatchPutFieldOptionsResponse = Shapes::StructureShape.new(name: 'BatchPutFieldOptionsResponse')
    BatchPutFieldOptionsResponseErrorsList = Shapes::ListShape.new(name: 'BatchPutFieldOptionsResponseErrorsList')
    BatchUpdateCaseErrorEntry = Shapes::StructureShape.new(name: 'BatchUpdateCaseErrorEntry')
    BatchUpdateCaseErrorEntryList = Shapes::ListShape.new(name: 'BatchUpdateCaseErrorEntryList')
    BatchUpdateCaseIdentifier = Shapes::StructureShape.new(name: 'BatchUpdateCaseIdentifier')
    BatchUpdateCaseRequest = Shapes::StructureShape.new(name: 'BatchUpdateCaseRequest')
    BatchUpdateCaseRequestCasesList = Shapes::ListShape.new(name: 'BatchUpdateCaseRequestCasesList')
    BatchUpdateCaseRequestClientTokenString = Shapes::StringShape.new(name: 'BatchUpdateCaseRequestClientTokenString')
    BatchUpdateCaseRequestFieldsList = Shapes::ListShape.new(name: 'BatchUpdateCaseRequestFieldsList')
    BatchUpdateCaseResponse = Shapes::StructureShape.new(name: 'BatchUpdateCaseResponse')
    BatchUpdateCaseSuccessEntry = Shapes::StructureShape.new(name: 'BatchUpdateCaseSuccessEntry')
    BatchUpdateCaseSuccessEntryList = Shapes::ListShape.new(name: 'BatchUpdateCaseSuccessEntryList')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    BooleanCondition = Shapes::UnionShape.new(name: 'BooleanCondition')
    BooleanConditionList = Shapes::ListShape.new(name: 'BooleanConditionList')
    BooleanOperands = Shapes::StructureShape.new(name: 'BooleanOperands')
    CaseArn = Shapes::StringShape.new(name: 'CaseArn')
    CaseEventIncludedData = Shapes::StructureShape.new(name: 'CaseEventIncludedData')
    CaseEventIncludedDataFieldsList = Shapes::ListShape.new(name: 'CaseEventIncludedDataFieldsList')
    CaseFilter = Shapes::UnionShape.new(name: 'CaseFilter')
    CaseFilterAndAllList = Shapes::ListShape.new(name: 'CaseFilterAndAllList')
    CaseFilterOrAllList = Shapes::ListShape.new(name: 'CaseFilterOrAllList')
    CaseId = Shapes::StringShape.new(name: 'CaseId')
    CaseIdList = Shapes::ListShape.new(name: 'CaseIdList')
    CaseIdentifier = Shapes::StructureShape.new(name: 'CaseIdentifier')
    CaseIdentifierUnion = Shapes::UnionShape.new(name: 'CaseIdentifierUnion')
    CaseRuleArn = Shapes::StringShape.new(name: 'CaseRuleArn')
    CaseRuleDescription = Shapes::StringShape.new(name: 'CaseRuleDescription')
    CaseRuleDetails = Shapes::UnionShape.new(name: 'CaseRuleDetails')
    CaseRuleError = Shapes::StructureShape.new(name: 'CaseRuleError')
    CaseRuleId = Shapes::StringShape.new(name: 'CaseRuleId')
    CaseRuleIdentifier = Shapes::StructureShape.new(name: 'CaseRuleIdentifier')
    CaseRuleIdentifierList = Shapes::ListShape.new(name: 'CaseRuleIdentifierList')
    CaseRuleName = Shapes::StringShape.new(name: 'CaseRuleName')
    CaseRuleSummary = Shapes::StructureShape.new(name: 'CaseRuleSummary')
    CaseStatus = Shapes::StringShape.new(name: 'CaseStatus')
    CaseSummary = Shapes::StructureShape.new(name: 'CaseSummary')
    CaseTitle = Shapes::StringShape.new(name: 'CaseTitle')
    Channel = Shapes::StringShape.new(name: 'Channel')
    CommentBody = Shapes::StringShape.new(name: 'CommentBody')
    CommentBodyTextType = Shapes::StringShape.new(name: 'CommentBodyTextType')
    CommentContent = Shapes::StructureShape.new(name: 'CommentContent')
    CommentFilter = Shapes::StructureShape.new(name: 'CommentFilter')
    CommentUpdateContent = Shapes::StructureShape.new(name: 'CommentUpdateContent')
    CompoundCondition = Shapes::StructureShape.new(name: 'CompoundCondition')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConnectCaseContent = Shapes::StructureShape.new(name: 'ConnectCaseContent')
    ConnectCaseFilter = Shapes::StructureShape.new(name: 'ConnectCaseFilter')
    ConnectCaseInputContent = Shapes::StructureShape.new(name: 'ConnectCaseInputContent')
    ConnectedToSystemTime = Shapes::TimestampShape.new(name: 'ConnectedToSystemTime', timestampFormat: "iso8601")
    Contact = Shapes::StructureShape.new(name: 'Contact')
    ContactArn = Shapes::StringShape.new(name: 'ContactArn')
    ContactContent = Shapes::StructureShape.new(name: 'ContactContent')
    ContactFilter = Shapes::StructureShape.new(name: 'ContactFilter')
    ContactFilterChannelList = Shapes::ListShape.new(name: 'ContactFilterChannelList')
    CreateCaseRequest = Shapes::StructureShape.new(name: 'CreateCaseRequest')
    CreateCaseRequestClientTokenString = Shapes::StringShape.new(name: 'CreateCaseRequestClientTokenString')
    CreateCaseRequestFieldsList = Shapes::ListShape.new(name: 'CreateCaseRequestFieldsList')
    CreateCaseResponse = Shapes::StructureShape.new(name: 'CreateCaseResponse')
    CreateCaseRuleRequest = Shapes::StructureShape.new(name: 'CreateCaseRuleRequest')
    CreateCaseRuleResponse = Shapes::StructureShape.new(name: 'CreateCaseRuleResponse')
    CreateDomainRequest = Shapes::StructureShape.new(name: 'CreateDomainRequest')
    CreateDomainResponse = Shapes::StructureShape.new(name: 'CreateDomainResponse')
    CreateFieldRequest = Shapes::StructureShape.new(name: 'CreateFieldRequest')
    CreateFieldResponse = Shapes::StructureShape.new(name: 'CreateFieldResponse')
    CreateLayoutRequest = Shapes::StructureShape.new(name: 'CreateLayoutRequest')
    CreateLayoutResponse = Shapes::StructureShape.new(name: 'CreateLayoutResponse')
    CreateRelatedItemRequest = Shapes::StructureShape.new(name: 'CreateRelatedItemRequest')
    CreateRelatedItemResponse = Shapes::StructureShape.new(name: 'CreateRelatedItemResponse')
    CreateTemplateRequest = Shapes::StructureShape.new(name: 'CreateTemplateRequest')
    CreateTemplateResponse = Shapes::StructureShape.new(name: 'CreateTemplateResponse')
    CreatedTime = Shapes::TimestampShape.new(name: 'CreatedTime', timestampFormat: "iso8601")
    CustomContent = Shapes::StructureShape.new(name: 'CustomContent')
    CustomEntity = Shapes::StringShape.new(name: 'CustomEntity')
    CustomFieldsFilter = Shapes::UnionShape.new(name: 'CustomFieldsFilter')
    CustomFieldsFilterAndAllList = Shapes::ListShape.new(name: 'CustomFieldsFilterAndAllList')
    CustomFieldsFilterOrAllList = Shapes::ListShape.new(name: 'CustomFieldsFilterOrAllList')
    CustomFilter = Shapes::StructureShape.new(name: 'CustomFilter')
    CustomInputContent = Shapes::StructureShape.new(name: 'CustomInputContent')
    CustomInputContentFieldsList = Shapes::ListShape.new(name: 'CustomInputContentFieldsList')
    CustomUpdateContent = Shapes::StructureShape.new(name: 'CustomUpdateContent')
    CustomUpdateContentFieldsList = Shapes::ListShape.new(name: 'CustomUpdateContentFieldsList')
    CustomerProfileArn = Shapes::StringShape.new(name: 'CustomerProfileArn')
    DeleteCaseRequest = Shapes::StructureShape.new(name: 'DeleteCaseRequest')
    DeleteCaseResponse = Shapes::StructureShape.new(name: 'DeleteCaseResponse')
    DeleteCaseRuleRequest = Shapes::StructureShape.new(name: 'DeleteCaseRuleRequest')
    DeleteCaseRuleResponse = Shapes::StructureShape.new(name: 'DeleteCaseRuleResponse')
    DeleteDomainRequest = Shapes::StructureShape.new(name: 'DeleteDomainRequest')
    DeleteDomainResponse = Shapes::StructureShape.new(name: 'DeleteDomainResponse')
    DeleteFieldRequest = Shapes::StructureShape.new(name: 'DeleteFieldRequest')
    DeleteFieldResponse = Shapes::StructureShape.new(name: 'DeleteFieldResponse')
    DeleteLayoutRequest = Shapes::StructureShape.new(name: 'DeleteLayoutRequest')
    DeleteLayoutResponse = Shapes::StructureShape.new(name: 'DeleteLayoutResponse')
    DeleteRelatedItemRequest = Shapes::StructureShape.new(name: 'DeleteRelatedItemRequest')
    DeleteRelatedItemResponse = Shapes::StructureShape.new(name: 'DeleteRelatedItemResponse')
    DeleteTemplateRequest = Shapes::StructureShape.new(name: 'DeleteTemplateRequest')
    DeleteTemplateResponse = Shapes::StructureShape.new(name: 'DeleteTemplateResponse')
    Deleted = Shapes::BooleanShape.new(name: 'Deleted')
    DomainArn = Shapes::StringShape.new(name: 'DomainArn')
    DomainId = Shapes::StringShape.new(name: 'DomainId')
    DomainName = Shapes::StringShape.new(name: 'DomainName')
    DomainStatus = Shapes::StringShape.new(name: 'DomainStatus')
    DomainSummary = Shapes::StructureShape.new(name: 'DomainSummary')
    DomainSummaryList = Shapes::ListShape.new(name: 'DomainSummaryList')
    Double = Shapes::FloatShape.new(name: 'Double')
    EmptyFieldValue = Shapes::StructureShape.new(name: 'EmptyFieldValue')
    EmptyOperandValue = Shapes::StructureShape.new(name: 'EmptyOperandValue')
    EventBridgeConfiguration = Shapes::StructureShape.new(name: 'EventBridgeConfiguration')
    EventIncludedData = Shapes::StructureShape.new(name: 'EventIncludedData')
    FieldArn = Shapes::StringShape.new(name: 'FieldArn')
    FieldAttributes = Shapes::UnionShape.new(name: 'FieldAttributes')
    FieldDescription = Shapes::StringShape.new(name: 'FieldDescription')
    FieldError = Shapes::StructureShape.new(name: 'FieldError')
    FieldFilter = Shapes::UnionShape.new(name: 'FieldFilter')
    FieldGroup = Shapes::StructureShape.new(name: 'FieldGroup')
    FieldGroupFieldsList = Shapes::ListShape.new(name: 'FieldGroupFieldsList')
    FieldGroupNameString = Shapes::StringShape.new(name: 'FieldGroupNameString')
    FieldId = Shapes::StringShape.new(name: 'FieldId')
    FieldIdentifier = Shapes::StructureShape.new(name: 'FieldIdentifier')
    FieldIdentifierList = Shapes::ListShape.new(name: 'FieldIdentifierList')
    FieldIdentifierUnion = Shapes::UnionShape.new(name: 'FieldIdentifierUnion')
    FieldItem = Shapes::StructureShape.new(name: 'FieldItem')
    FieldName = Shapes::StringShape.new(name: 'FieldName')
    FieldNamespace = Shapes::StringShape.new(name: 'FieldNamespace')
    FieldOption = Shapes::StructureShape.new(name: 'FieldOption')
    FieldOptionError = Shapes::StructureShape.new(name: 'FieldOptionError')
    FieldOptionName = Shapes::StringShape.new(name: 'FieldOptionName')
    FieldOptionValue = Shapes::StringShape.new(name: 'FieldOptionValue')
    FieldOptionsCaseRule = Shapes::StructureShape.new(name: 'FieldOptionsCaseRule')
    FieldOptionsList = Shapes::ListShape.new(name: 'FieldOptionsList')
    FieldSummary = Shapes::StructureShape.new(name: 'FieldSummary')
    FieldType = Shapes::StringShape.new(name: 'FieldType')
    FieldValue = Shapes::StructureShape.new(name: 'FieldValue')
    FieldValueInput = Shapes::StructureShape.new(name: 'FieldValueInput')
    FieldValueList = Shapes::ListShape.new(name: 'FieldValueList')
    FieldValueUnion = Shapes::UnionShape.new(name: 'FieldValueUnion')
    FieldValueUnionStringValueString = Shapes::StringShape.new(name: 'FieldValueUnionStringValueString')
    FieldsConfiguration = Shapes::StructureShape.new(name: 'FieldsConfiguration')
    FieldsConfigurationList = Shapes::ListShape.new(name: 'FieldsConfigurationList')
    FileArn = Shapes::StringShape.new(name: 'FileArn')
    FileContent = Shapes::StructureShape.new(name: 'FileContent')
    FileFilter = Shapes::StructureShape.new(name: 'FileFilter')
    GetCaseAuditEventsRequest = Shapes::StructureShape.new(name: 'GetCaseAuditEventsRequest')
    GetCaseAuditEventsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'GetCaseAuditEventsRequestMaxResultsInteger')
    GetCaseAuditEventsResponse = Shapes::StructureShape.new(name: 'GetCaseAuditEventsResponse')
    GetCaseAuditEventsResponseAuditEventsList = Shapes::ListShape.new(name: 'GetCaseAuditEventsResponseAuditEventsList')
    GetCaseEventConfigurationRequest = Shapes::StructureShape.new(name: 'GetCaseEventConfigurationRequest')
    GetCaseEventConfigurationResponse = Shapes::StructureShape.new(name: 'GetCaseEventConfigurationResponse')
    GetCaseRequest = Shapes::StructureShape.new(name: 'GetCaseRequest')
    GetCaseRequestFieldsList = Shapes::ListShape.new(name: 'GetCaseRequestFieldsList')
    GetCaseResponse = Shapes::StructureShape.new(name: 'GetCaseResponse')
    GetCaseRuleResponse = Shapes::StructureShape.new(name: 'GetCaseRuleResponse')
    GetDomainRequest = Shapes::StructureShape.new(name: 'GetDomainRequest')
    GetDomainResponse = Shapes::StructureShape.new(name: 'GetDomainResponse')
    GetFieldResponse = Shapes::StructureShape.new(name: 'GetFieldResponse')
    GetLayoutRequest = Shapes::StructureShape.new(name: 'GetLayoutRequest')
    GetLayoutResponse = Shapes::StructureShape.new(name: 'GetLayoutResponse')
    GetMergeCasesStatusRequest = Shapes::StructureShape.new(name: 'GetMergeCasesStatusRequest')
    GetMergeCasesStatusResponse = Shapes::StructureShape.new(name: 'GetMergeCasesStatusResponse')
    GetTemplateRequest = Shapes::StructureShape.new(name: 'GetTemplateRequest')
    GetTemplateResponse = Shapes::StructureShape.new(name: 'GetTemplateResponse')
    HiddenCaseRule = Shapes::StructureShape.new(name: 'HiddenCaseRule')
    IamPrincipalArn = Shapes::StringShape.new(name: 'IamPrincipalArn')
    IdentifierType = Shapes::StringShape.new(name: 'IdentifierType')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    LastModifiedTime = Shapes::TimestampShape.new(name: 'LastModifiedTime', timestampFormat: "iso8601")
    LayoutArn = Shapes::StringShape.new(name: 'LayoutArn')
    LayoutConfiguration = Shapes::StructureShape.new(name: 'LayoutConfiguration')
    LayoutContent = Shapes::UnionShape.new(name: 'LayoutContent')
    LayoutId = Shapes::StringShape.new(name: 'LayoutId')
    LayoutName = Shapes::StringShape.new(name: 'LayoutName')
    LayoutSections = Shapes::StructureShape.new(name: 'LayoutSections')
    LayoutSummary = Shapes::StructureShape.new(name: 'LayoutSummary')
    LayoutSummaryList = Shapes::ListShape.new(name: 'LayoutSummaryList')
    ListCaseRulesRequest = Shapes::StructureShape.new(name: 'ListCaseRulesRequest')
    ListCaseRulesResponse = Shapes::StructureShape.new(name: 'ListCaseRulesResponse')
    ListCaseRulesResponseCaseRulesList = Shapes::ListShape.new(name: 'ListCaseRulesResponseCaseRulesList')
    ListCasesForContactRequest = Shapes::StructureShape.new(name: 'ListCasesForContactRequest')
    ListCasesForContactRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListCasesForContactRequestMaxResultsInteger')
    ListCasesForContactResponse = Shapes::StructureShape.new(name: 'ListCasesForContactResponse')
    ListCasesForContactResponseCasesList = Shapes::ListShape.new(name: 'ListCasesForContactResponseCasesList')
    ListDomainsRequest = Shapes::StructureShape.new(name: 'ListDomainsRequest')
    ListDomainsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListDomainsRequestMaxResultsInteger')
    ListDomainsResponse = Shapes::StructureShape.new(name: 'ListDomainsResponse')
    ListFieldOptionsRequest = Shapes::StructureShape.new(name: 'ListFieldOptionsRequest')
    ListFieldOptionsResponse = Shapes::StructureShape.new(name: 'ListFieldOptionsResponse')
    ListFieldsRequest = Shapes::StructureShape.new(name: 'ListFieldsRequest')
    ListFieldsResponse = Shapes::StructureShape.new(name: 'ListFieldsResponse')
    ListFieldsResponseFieldsList = Shapes::ListShape.new(name: 'ListFieldsResponseFieldsList')
    ListLayoutsRequest = Shapes::StructureShape.new(name: 'ListLayoutsRequest')
    ListLayoutsResponse = Shapes::StructureShape.new(name: 'ListLayoutsResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    ListTemplatesRequest = Shapes::StructureShape.new(name: 'ListTemplatesRequest')
    ListTemplatesResponse = Shapes::StructureShape.new(name: 'ListTemplatesResponse')
    ListTemplatesResponseTemplatesList = Shapes::ListShape.new(name: 'ListTemplatesResponseTemplatesList')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    MergeStatus = Shapes::StringShape.new(name: 'MergeStatus')
    MutableTagKey = Shapes::StringShape.new(name: 'MutableTagKey')
    MutableTags = Shapes::MapShape.new(name: 'MutableTags')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    OperandOne = Shapes::UnionShape.new(name: 'OperandOne')
    OperandTwo = Shapes::UnionShape.new(name: 'OperandTwo')
    OperandTwoStringValueString = Shapes::StringShape.new(name: 'OperandTwoStringValueString')
    Order = Shapes::StringShape.new(name: 'Order')
    ParentChildFieldOptionValue = Shapes::StringShape.new(name: 'ParentChildFieldOptionValue')
    ParentChildFieldOptionsMapping = Shapes::StructureShape.new(name: 'ParentChildFieldOptionsMapping')
    ParentChildFieldOptionsMappingChildFieldOptionValuesList = Shapes::ListShape.new(name: 'ParentChildFieldOptionsMappingChildFieldOptionValuesList')
    ParentChildFieldOptionsMappingList = Shapes::ListShape.new(name: 'ParentChildFieldOptionsMappingList')
    PutCaseEventConfigurationRequest = Shapes::StructureShape.new(name: 'PutCaseEventConfigurationRequest')
    PutCaseEventConfigurationResponse = Shapes::StructureShape.new(name: 'PutCaseEventConfigurationResponse')
    ReferenceId = Shapes::StringShape.new(name: 'ReferenceId')
    ReferenceNumber = Shapes::StringShape.new(name: 'ReferenceNumber')
    RelatedItemArn = Shapes::StringShape.new(name: 'RelatedItemArn')
    RelatedItemContent = Shapes::UnionShape.new(name: 'RelatedItemContent')
    RelatedItemEventIncludedData = Shapes::StructureShape.new(name: 'RelatedItemEventIncludedData')
    RelatedItemId = Shapes::StringShape.new(name: 'RelatedItemId')
    RelatedItemInputContent = Shapes::UnionShape.new(name: 'RelatedItemInputContent')
    RelatedItemType = Shapes::StringShape.new(name: 'RelatedItemType')
    RelatedItemTypeFilter = Shapes::UnionShape.new(name: 'RelatedItemTypeFilter')
    RelatedItemUpdateContent = Shapes::UnionShape.new(name: 'RelatedItemUpdateContent')
    RelatedItemsConfiguration = Shapes::StructureShape.new(name: 'RelatedItemsConfiguration')
    RequiredCaseRule = Shapes::StructureShape.new(name: 'RequiredCaseRule')
    RequiredField = Shapes::StructureShape.new(name: 'RequiredField')
    RequiredFieldList = Shapes::ListShape.new(name: 'RequiredFieldList')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    RuleType = Shapes::StringShape.new(name: 'RuleType')
    SearchAllRelatedItemsRequest = Shapes::StructureShape.new(name: 'SearchAllRelatedItemsRequest')
    SearchAllRelatedItemsRequestFiltersList = Shapes::ListShape.new(name: 'SearchAllRelatedItemsRequestFiltersList')
    SearchAllRelatedItemsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'SearchAllRelatedItemsRequestMaxResultsInteger')
    SearchAllRelatedItemsRequestSortsList = Shapes::ListShape.new(name: 'SearchAllRelatedItemsRequestSortsList')
    SearchAllRelatedItemsResponse = Shapes::StructureShape.new(name: 'SearchAllRelatedItemsResponse')
    SearchAllRelatedItemsResponseItem = Shapes::StructureShape.new(name: 'SearchAllRelatedItemsResponseItem')
    SearchAllRelatedItemsResponseRelatedItemsList = Shapes::ListShape.new(name: 'SearchAllRelatedItemsResponseRelatedItemsList')
    SearchAllRelatedItemsSort = Shapes::StructureShape.new(name: 'SearchAllRelatedItemsSort')
    SearchAllRelatedItemsSortProperty = Shapes::StringShape.new(name: 'SearchAllRelatedItemsSortProperty')
    SearchCasesRequest = Shapes::StructureShape.new(name: 'SearchCasesRequest')
    SearchCasesRequestFieldsList = Shapes::ListShape.new(name: 'SearchCasesRequestFieldsList')
    SearchCasesRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'SearchCasesRequestMaxResultsInteger')
    SearchCasesRequestSearchTermString = Shapes::StringShape.new(name: 'SearchCasesRequestSearchTermString')
    SearchCasesRequestSortsList = Shapes::ListShape.new(name: 'SearchCasesRequestSortsList')
    SearchCasesResponse = Shapes::StructureShape.new(name: 'SearchCasesResponse')
    SearchCasesResponseCasesList = Shapes::ListShape.new(name: 'SearchCasesResponseCasesList')
    SearchCasesResponseItem = Shapes::StructureShape.new(name: 'SearchCasesResponseItem')
    SearchCasesResponseItemFieldsList = Shapes::ListShape.new(name: 'SearchCasesResponseItemFieldsList')
    SearchRelatedItemsRequest = Shapes::StructureShape.new(name: 'SearchRelatedItemsRequest')
    SearchRelatedItemsRequestFiltersList = Shapes::ListShape.new(name: 'SearchRelatedItemsRequestFiltersList')
    SearchRelatedItemsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'SearchRelatedItemsRequestMaxResultsInteger')
    SearchRelatedItemsResponse = Shapes::StructureShape.new(name: 'SearchRelatedItemsResponse')
    SearchRelatedItemsResponseItem = Shapes::StructureShape.new(name: 'SearchRelatedItemsResponseItem')
    SearchRelatedItemsResponseRelatedItemsList = Shapes::ListShape.new(name: 'SearchRelatedItemsResponseRelatedItemsList')
    SearchTagKey = Shapes::StringShape.new(name: 'SearchTagKey')
    Section = Shapes::UnionShape.new(name: 'Section')
    SectionsList = Shapes::ListShape.new(name: 'SectionsList')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SlaCompletionTime = Shapes::TimestampShape.new(name: 'SlaCompletionTime', timestampFormat: "iso8601")
    SlaConfiguration = Shapes::StructureShape.new(name: 'SlaConfiguration')
    SlaContent = Shapes::StructureShape.new(name: 'SlaContent')
    SlaFieldValueUnionList = Shapes::ListShape.new(name: 'SlaFieldValueUnionList')
    SlaFilter = Shapes::StructureShape.new(name: 'SlaFilter')
    SlaInputConfiguration = Shapes::StructureShape.new(name: 'SlaInputConfiguration')
    SlaInputContent = Shapes::UnionShape.new(name: 'SlaInputContent')
    SlaName = Shapes::StringShape.new(name: 'SlaName')
    SlaStatus = Shapes::StringShape.new(name: 'SlaStatus')
    SlaTargetTime = Shapes::TimestampShape.new(name: 'SlaTargetTime', timestampFormat: "iso8601")
    SlaType = Shapes::StringShape.new(name: 'SlaType')
    SlaUpdateConfiguration = Shapes::StructureShape.new(name: 'SlaUpdateConfiguration')
    SlaUpdateContent = Shapes::UnionShape.new(name: 'SlaUpdateContent')
    Sort = Shapes::StructureShape.new(name: 'Sort')
    StartMergeCasesRequest = Shapes::StructureShape.new(name: 'StartMergeCasesRequest')
    StartMergeCasesRequestSecondaryCaseIdsList = Shapes::ListShape.new(name: 'StartMergeCasesRequestSecondaryCaseIdsList')
    StartMergeCasesResponse = Shapes::StructureShape.new(name: 'StartMergeCasesResponse')
    String = Shapes::StringShape.new(name: 'String')
    TagFilter = Shapes::UnionShape.new(name: 'TagFilter')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagPropagationConfiguration = Shapes::StructureShape.new(name: 'TagPropagationConfiguration')
    TagPropagationConfigurationList = Shapes::ListShape.new(name: 'TagPropagationConfigurationList')
    TagPropagationConfigurationTagMapMap = Shapes::MapShape.new(name: 'TagPropagationConfigurationTagMapMap')
    TagPropagationResourceType = Shapes::StringShape.new(name: 'TagPropagationResourceType')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagValue = Shapes::StructureShape.new(name: 'TagValue')
    TagValueString = Shapes::StringShape.new(name: 'TagValueString')
    Tags = Shapes::MapShape.new(name: 'Tags')
    TargetSlaMinutes = Shapes::IntegerShape.new(name: 'TargetSlaMinutes')
    TemplateArn = Shapes::StringShape.new(name: 'TemplateArn')
    TemplateCaseRuleList = Shapes::ListShape.new(name: 'TemplateCaseRuleList')
    TemplateDescription = Shapes::StringShape.new(name: 'TemplateDescription')
    TemplateId = Shapes::StringShape.new(name: 'TemplateId')
    TemplateName = Shapes::StringShape.new(name: 'TemplateName')
    TemplateRule = Shapes::StructureShape.new(name: 'TemplateRule')
    TemplateStatus = Shapes::StringShape.new(name: 'TemplateStatus')
    TemplateStatusFilters = Shapes::ListShape.new(name: 'TemplateStatusFilters')
    TemplateSummary = Shapes::StructureShape.new(name: 'TemplateSummary')
    TextAttributes = Shapes::StructureShape.new(name: 'TextAttributes')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    TotalCount = Shapes::IntegerShape.new(name: 'TotalCount')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UpdateCaseRequest = Shapes::StructureShape.new(name: 'UpdateCaseRequest')
    UpdateCaseRequestFieldsList = Shapes::ListShape.new(name: 'UpdateCaseRequestFieldsList')
    UpdateCaseResponse = Shapes::StructureShape.new(name: 'UpdateCaseResponse')
    UpdateCaseRuleRequest = Shapes::StructureShape.new(name: 'UpdateCaseRuleRequest')
    UpdateCaseRuleResponse = Shapes::StructureShape.new(name: 'UpdateCaseRuleResponse')
    UpdateFieldRequest = Shapes::StructureShape.new(name: 'UpdateFieldRequest')
    UpdateFieldResponse = Shapes::StructureShape.new(name: 'UpdateFieldResponse')
    UpdateLayoutRequest = Shapes::StructureShape.new(name: 'UpdateLayoutRequest')
    UpdateLayoutResponse = Shapes::StructureShape.new(name: 'UpdateLayoutResponse')
    UpdateRelatedItemRequest = Shapes::StructureShape.new(name: 'UpdateRelatedItemRequest')
    UpdateRelatedItemResponse = Shapes::StructureShape.new(name: 'UpdateRelatedItemResponse')
    UpdateTemplateRequest = Shapes::StructureShape.new(name: 'UpdateTemplateRequest')
    UpdateTemplateResponse = Shapes::StructureShape.new(name: 'UpdateTemplateResponse')
    UserArn = Shapes::StringShape.new(name: 'UserArn')
    UserUnion = Shapes::UnionShape.new(name: 'UserUnion')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    Value = Shapes::StringShape.new(name: 'Value')
    ValuesList = Shapes::ListShape.new(name: 'ValuesList')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AuditEvent.add_member(:event_id, Shapes::ShapeRef.new(shape: AuditEventId, required: true, location_name: "eventId"))
    AuditEvent.add_member(:type, Shapes::ShapeRef.new(shape: AuditEventType, required: true, location_name: "type"))
    AuditEvent.add_member(:related_item_type, Shapes::ShapeRef.new(shape: RelatedItemType, location_name: "relatedItemType"))
    AuditEvent.add_member(:performed_time, Shapes::ShapeRef.new(shape: AuditEventDateTime, required: true, location_name: "performedTime"))
    AuditEvent.add_member(:fields, Shapes::ShapeRef.new(shape: AuditEventFieldList, required: true, location_name: "fields"))
    AuditEvent.add_member(:performed_by, Shapes::ShapeRef.new(shape: AuditEventPerformedBy, location_name: "performedBy"))
    AuditEvent.add_member(:merge_metadata, Shapes::ShapeRef.new(shape: AuditMergeMetadata, location_name: "mergeMetadata"))
    AuditEvent.struct_class = Types::AuditEvent

    AuditEventField.add_member(:event_field_id, Shapes::ShapeRef.new(shape: AuditEventFieldId, required: true, location_name: "eventFieldId"))
    AuditEventField.add_member(:old_value, Shapes::ShapeRef.new(shape: AuditEventFieldValueUnion, location_name: "oldValue"))
    AuditEventField.add_member(:new_value, Shapes::ShapeRef.new(shape: AuditEventFieldValueUnion, required: true, location_name: "newValue"))
    AuditEventField.struct_class = Types::AuditEventField

    AuditEventFieldList.member = Shapes::ShapeRef.new(shape: AuditEventField)

    AuditEventFieldValueUnion.add_member(:string_value, Shapes::ShapeRef.new(shape: AuditEventFieldValueUnionStringValueString, location_name: "stringValue"))
    AuditEventFieldValueUnion.add_member(:double_value, Shapes::ShapeRef.new(shape: Double, location_name: "doubleValue"))
    AuditEventFieldValueUnion.add_member(:boolean_value, Shapes::ShapeRef.new(shape: Boolean, location_name: "booleanValue"))
    AuditEventFieldValueUnion.add_member(:empty_value, Shapes::ShapeRef.new(shape: EmptyFieldValue, location_name: "emptyValue"))
    AuditEventFieldValueUnion.add_member(:user_arn_value, Shapes::ShapeRef.new(shape: String, location_name: "userArnValue"))
    AuditEventFieldValueUnion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AuditEventFieldValueUnion.add_member_subclass(:string_value, Types::AuditEventFieldValueUnion::StringValue)
    AuditEventFieldValueUnion.add_member_subclass(:double_value, Types::AuditEventFieldValueUnion::DoubleValue)
    AuditEventFieldValueUnion.add_member_subclass(:boolean_value, Types::AuditEventFieldValueUnion::BooleanValue)
    AuditEventFieldValueUnion.add_member_subclass(:empty_value, Types::AuditEventFieldValueUnion::EmptyValue)
    AuditEventFieldValueUnion.add_member_subclass(:user_arn_value, Types::AuditEventFieldValueUnion::UserArnValue)
    AuditEventFieldValueUnion.add_member_subclass(:unknown, Types::AuditEventFieldValueUnion::Unknown)
    AuditEventFieldValueUnion.struct_class = Types::AuditEventFieldValueUnion

    AuditEventPerformedBy.add_member(:user, Shapes::ShapeRef.new(shape: UserUnion, location_name: "user"))
    AuditEventPerformedBy.add_member(:iam_principal_arn, Shapes::ShapeRef.new(shape: IamPrincipalArn, required: true, location_name: "iamPrincipalArn"))
    AuditEventPerformedBy.struct_class = Types::AuditEventPerformedBy

    AuditMergeMetadata.add_member(:merge_event_id, Shapes::ShapeRef.new(shape: AuditMergeMetadataMergeEventIdString, required: true, location_name: "mergeEventId"))
    AuditMergeMetadata.add_member(:primary_case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "primaryCaseId"))
    AuditMergeMetadata.add_member(:secondary_case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "secondaryCaseId"))
    AuditMergeMetadata.struct_class = Types::AuditMergeMetadata

    BasicLayout.add_member(:top_panel, Shapes::ShapeRef.new(shape: LayoutSections, location_name: "topPanel"))
    BasicLayout.add_member(:more_info, Shapes::ShapeRef.new(shape: LayoutSections, location_name: "moreInfo"))
    BasicLayout.struct_class = Types::BasicLayout

    BatchCreateRelatedItemErrorEntry.add_member(:case_identifier, Shapes::ShapeRef.new(shape: CaseIdentifier, required: true, location_name: "caseIdentifier"))
    BatchCreateRelatedItemErrorEntry.add_member(:error_code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "errorCode"))
    BatchCreateRelatedItemErrorEntry.add_member(:error_message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "errorMessage"))
    BatchCreateRelatedItemErrorEntry.struct_class = Types::BatchCreateRelatedItemErrorEntry

    BatchCreateRelatedItemErrorEntryList.member = Shapes::ShapeRef.new(shape: BatchCreateRelatedItemErrorEntry)

    BatchCreateRelatedItemIdentifier.add_member(:case_identifier, Shapes::ShapeRef.new(shape: CaseIdentifierUnion, required: true, location_name: "caseIdentifier"))
    BatchCreateRelatedItemIdentifier.struct_class = Types::BatchCreateRelatedItemIdentifier

    BatchCreateRelatedItemRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    BatchCreateRelatedItemRequest.add_member(:content, Shapes::ShapeRef.new(shape: RelatedItemInputContent, required: true, location_name: "content"))
    BatchCreateRelatedItemRequest.add_member(:cases, Shapes::ShapeRef.new(shape: BatchCreateRelatedItemRequestCasesList, required: true, location_name: "cases"))
    BatchCreateRelatedItemRequest.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    BatchCreateRelatedItemRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: BatchCreateRelatedItemRequestClientTokenString, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    BatchCreateRelatedItemRequest.struct_class = Types::BatchCreateRelatedItemRequest

    BatchCreateRelatedItemRequestCasesList.member = Shapes::ShapeRef.new(shape: BatchCreateRelatedItemIdentifier)

    BatchCreateRelatedItemResponse.add_member(:successful_items, Shapes::ShapeRef.new(shape: BatchCreateRelatedItemSuccessEntryList, required: true, location_name: "successfulItems"))
    BatchCreateRelatedItemResponse.add_member(:failed_items, Shapes::ShapeRef.new(shape: BatchCreateRelatedItemErrorEntryList, required: true, location_name: "failedItems"))
    BatchCreateRelatedItemResponse.struct_class = Types::BatchCreateRelatedItemResponse

    BatchCreateRelatedItemSuccessEntry.add_member(:case_identifier, Shapes::ShapeRef.new(shape: CaseIdentifier, required: true, location_name: "caseIdentifier"))
    BatchCreateRelatedItemSuccessEntry.add_member(:related_item_id, Shapes::ShapeRef.new(shape: RelatedItemId, required: true, location_name: "relatedItemId"))
    BatchCreateRelatedItemSuccessEntry.add_member(:related_item_arn, Shapes::ShapeRef.new(shape: RelatedItemArn, required: true, location_name: "relatedItemArn"))
    BatchCreateRelatedItemSuccessEntry.struct_class = Types::BatchCreateRelatedItemSuccessEntry

    BatchCreateRelatedItemSuccessEntryList.member = Shapes::ShapeRef.new(shape: BatchCreateRelatedItemSuccessEntry)

    BatchGetCaseRuleRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    BatchGetCaseRuleRequest.add_member(:case_rules, Shapes::ShapeRef.new(shape: CaseRuleIdentifierList, required: true, location_name: "caseRules"))
    BatchGetCaseRuleRequest.struct_class = Types::BatchGetCaseRuleRequest

    BatchGetCaseRuleResponse.add_member(:case_rules, Shapes::ShapeRef.new(shape: BatchGetCaseRuleResponseCaseRulesList, required: true, location_name: "caseRules"))
    BatchGetCaseRuleResponse.add_member(:errors, Shapes::ShapeRef.new(shape: BatchGetCaseRuleResponseErrorsList, required: true, location_name: "errors"))
    BatchGetCaseRuleResponse.add_member(:unprocessed_case_rules, Shapes::ShapeRef.new(shape: BatchGetCaseRuleResponseUnprocessedCaseRulesList, location_name: "unprocessedCaseRules"))
    BatchGetCaseRuleResponse.struct_class = Types::BatchGetCaseRuleResponse

    BatchGetCaseRuleResponseCaseRulesList.member = Shapes::ShapeRef.new(shape: GetCaseRuleResponse)

    BatchGetCaseRuleResponseErrorsList.member = Shapes::ShapeRef.new(shape: CaseRuleError)

    BatchGetCaseRuleResponseUnprocessedCaseRulesList.member = Shapes::ShapeRef.new(shape: CaseRuleId)

    BatchGetFieldIdentifierList.member = Shapes::ShapeRef.new(shape: FieldIdentifier)

    BatchGetFieldRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    BatchGetFieldRequest.add_member(:fields, Shapes::ShapeRef.new(shape: BatchGetFieldIdentifierList, required: true, location_name: "fields"))
    BatchGetFieldRequest.struct_class = Types::BatchGetFieldRequest

    BatchGetFieldResponse.add_member(:fields, Shapes::ShapeRef.new(shape: BatchGetFieldResponseFieldsList, required: true, location_name: "fields"))
    BatchGetFieldResponse.add_member(:errors, Shapes::ShapeRef.new(shape: BatchGetFieldResponseErrorsList, required: true, location_name: "errors"))
    BatchGetFieldResponse.struct_class = Types::BatchGetFieldResponse

    BatchGetFieldResponseErrorsList.member = Shapes::ShapeRef.new(shape: FieldError)

    BatchGetFieldResponseFieldsList.member = Shapes::ShapeRef.new(shape: GetFieldResponse)

    BatchPutFieldOptionsRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    BatchPutFieldOptionsRequest.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location: "uri", location_name: "fieldId"))
    BatchPutFieldOptionsRequest.add_member(:options, Shapes::ShapeRef.new(shape: BatchPutFieldOptionsRequestOptionsList, required: true, location_name: "options"))
    BatchPutFieldOptionsRequest.struct_class = Types::BatchPutFieldOptionsRequest

    BatchPutFieldOptionsRequestOptionsList.member = Shapes::ShapeRef.new(shape: FieldOption)

    BatchPutFieldOptionsResponse.add_member(:errors, Shapes::ShapeRef.new(shape: BatchPutFieldOptionsResponseErrorsList, location_name: "errors"))
    BatchPutFieldOptionsResponse.struct_class = Types::BatchPutFieldOptionsResponse

    BatchPutFieldOptionsResponseErrorsList.member = Shapes::ShapeRef.new(shape: FieldOptionError)

    BatchUpdateCaseErrorEntry.add_member(:case_identifier, Shapes::ShapeRef.new(shape: CaseIdentifier, required: true, location_name: "caseIdentifier"))
    BatchUpdateCaseErrorEntry.add_member(:error_code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "errorCode"))
    BatchUpdateCaseErrorEntry.add_member(:error_message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "errorMessage"))
    BatchUpdateCaseErrorEntry.struct_class = Types::BatchUpdateCaseErrorEntry

    BatchUpdateCaseErrorEntryList.member = Shapes::ShapeRef.new(shape: BatchUpdateCaseErrorEntry)

    BatchUpdateCaseIdentifier.add_member(:case_identifier, Shapes::ShapeRef.new(shape: CaseIdentifierUnion, required: true, location_name: "caseIdentifier"))
    BatchUpdateCaseIdentifier.struct_class = Types::BatchUpdateCaseIdentifier

    BatchUpdateCaseRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    BatchUpdateCaseRequest.add_member(:cases, Shapes::ShapeRef.new(shape: BatchUpdateCaseRequestCasesList, required: true, location_name: "cases"))
    BatchUpdateCaseRequest.add_member(:fields, Shapes::ShapeRef.new(shape: BatchUpdateCaseRequestFieldsList, required: true, location_name: "fields"))
    BatchUpdateCaseRequest.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    BatchUpdateCaseRequest.add_member(:title, Shapes::ShapeRef.new(shape: CaseTitle, location_name: "title"))
    BatchUpdateCaseRequest.add_member(:status, Shapes::ShapeRef.new(shape: CaseStatus, location_name: "status"))
    BatchUpdateCaseRequest.add_member(:customer_id, Shapes::ShapeRef.new(shape: CustomerProfileArn, location_name: "customerId"))
    BatchUpdateCaseRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: BatchUpdateCaseRequestClientTokenString, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    BatchUpdateCaseRequest.struct_class = Types::BatchUpdateCaseRequest

    BatchUpdateCaseRequestCasesList.member = Shapes::ShapeRef.new(shape: BatchUpdateCaseIdentifier)

    BatchUpdateCaseRequestFieldsList.member = Shapes::ShapeRef.new(shape: FieldValueInput)

    BatchUpdateCaseResponse.add_member(:successful_cases, Shapes::ShapeRef.new(shape: BatchUpdateCaseSuccessEntryList, required: true, location_name: "successfulCases"))
    BatchUpdateCaseResponse.add_member(:failed_cases, Shapes::ShapeRef.new(shape: BatchUpdateCaseErrorEntryList, required: true, location_name: "failedCases"))
    BatchUpdateCaseResponse.struct_class = Types::BatchUpdateCaseResponse

    BatchUpdateCaseSuccessEntry.add_member(:case_identifier, Shapes::ShapeRef.new(shape: CaseIdentifier, required: true, location_name: "caseIdentifier"))
    BatchUpdateCaseSuccessEntry.struct_class = Types::BatchUpdateCaseSuccessEntry

    BatchUpdateCaseSuccessEntryList.member = Shapes::ShapeRef.new(shape: BatchUpdateCaseSuccessEntry)

    BooleanCondition.add_member(:equal_to, Shapes::ShapeRef.new(shape: BooleanOperands, location_name: "equalTo"))
    BooleanCondition.add_member(:not_equal_to, Shapes::ShapeRef.new(shape: BooleanOperands, location_name: "notEqualTo"))
    BooleanCondition.add_member(:and_all, Shapes::ShapeRef.new(shape: CompoundCondition, location_name: "andAll"))
    BooleanCondition.add_member(:or_all, Shapes::ShapeRef.new(shape: CompoundCondition, location_name: "orAll"))
    BooleanCondition.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    BooleanCondition.add_member_subclass(:equal_to, Types::BooleanCondition::EqualTo)
    BooleanCondition.add_member_subclass(:not_equal_to, Types::BooleanCondition::NotEqualTo)
    BooleanCondition.add_member_subclass(:and_all, Types::BooleanCondition::AndAll)
    BooleanCondition.add_member_subclass(:or_all, Types::BooleanCondition::OrAll)
    BooleanCondition.add_member_subclass(:unknown, Types::BooleanCondition::Unknown)
    BooleanCondition.struct_class = Types::BooleanCondition

    BooleanConditionList.member = Shapes::ShapeRef.new(shape: BooleanCondition)

    BooleanOperands.add_member(:operand_one, Shapes::ShapeRef.new(shape: OperandOne, required: true, location_name: "operandOne"))
    BooleanOperands.add_member(:operand_two, Shapes::ShapeRef.new(shape: OperandTwo, required: true, location_name: "operandTwo"))
    BooleanOperands.add_member(:result, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "result"))
    BooleanOperands.struct_class = Types::BooleanOperands

    CaseEventIncludedData.add_member(:fields, Shapes::ShapeRef.new(shape: CaseEventIncludedDataFieldsList, required: true, location_name: "fields"))
    CaseEventIncludedData.add_member(:auto_include_fields, Shapes::ShapeRef.new(shape: AutoIncludeFields, location_name: "autoIncludeFields"))
    CaseEventIncludedData.struct_class = Types::CaseEventIncludedData

    CaseEventIncludedDataFieldsList.member = Shapes::ShapeRef.new(shape: FieldIdentifier)

    CaseFilter.add_member(:field, Shapes::ShapeRef.new(shape: FieldFilter, location_name: "field"))
    CaseFilter.add_member(:not, Shapes::ShapeRef.new(shape: CaseFilter, location_name: "not"))
    CaseFilter.add_member(:tag, Shapes::ShapeRef.new(shape: TagFilter, location_name: "tag"))
    CaseFilter.add_member(:and_all, Shapes::ShapeRef.new(shape: CaseFilterAndAllList, location_name: "andAll"))
    CaseFilter.add_member(:or_all, Shapes::ShapeRef.new(shape: CaseFilterOrAllList, location_name: "orAll"))
    CaseFilter.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CaseFilter.add_member_subclass(:field, Types::CaseFilter::Field)
    CaseFilter.add_member_subclass(:not, Types::CaseFilter::Not)
    CaseFilter.add_member_subclass(:tag, Types::CaseFilter::Tag)
    CaseFilter.add_member_subclass(:and_all, Types::CaseFilter::AndAll)
    CaseFilter.add_member_subclass(:or_all, Types::CaseFilter::OrAll)
    CaseFilter.add_member_subclass(:unknown, Types::CaseFilter::Unknown)
    CaseFilter.struct_class = Types::CaseFilter

    CaseFilterAndAllList.member = Shapes::ShapeRef.new(shape: CaseFilter)

    CaseFilterOrAllList.member = Shapes::ShapeRef.new(shape: CaseFilter)

    CaseIdList.member = Shapes::ShapeRef.new(shape: CaseId)

    CaseIdentifier.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, location_name: "caseId"))
    CaseIdentifier.add_member(:reference_number, Shapes::ShapeRef.new(shape: ReferenceNumber, location_name: "referenceNumber"))
    CaseIdentifier.add_member(:reference_id, Shapes::ShapeRef.new(shape: ReferenceId, location_name: "referenceId"))
    CaseIdentifier.struct_class = Types::CaseIdentifier

    CaseIdentifierUnion.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, location_name: "caseId"))
    CaseIdentifierUnion.add_member(:reference_id, Shapes::ShapeRef.new(shape: ReferenceId, location_name: "referenceId"))
    CaseIdentifierUnion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CaseIdentifierUnion.add_member_subclass(:case_id, Types::CaseIdentifierUnion::CaseId)
    CaseIdentifierUnion.add_member_subclass(:reference_id, Types::CaseIdentifierUnion::ReferenceId)
    CaseIdentifierUnion.add_member_subclass(:unknown, Types::CaseIdentifierUnion::Unknown)
    CaseIdentifierUnion.struct_class = Types::CaseIdentifierUnion

    CaseRuleDetails.add_member(:required, Shapes::ShapeRef.new(shape: RequiredCaseRule, location_name: "required"))
    CaseRuleDetails.add_member(:field_options, Shapes::ShapeRef.new(shape: FieldOptionsCaseRule, location_name: "fieldOptions"))
    CaseRuleDetails.add_member(:hidden, Shapes::ShapeRef.new(shape: HiddenCaseRule, location_name: "hidden"))
    CaseRuleDetails.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CaseRuleDetails.add_member_subclass(:required, Types::CaseRuleDetails::Required)
    CaseRuleDetails.add_member_subclass(:field_options, Types::CaseRuleDetails::FieldOptions)
    CaseRuleDetails.add_member_subclass(:hidden, Types::CaseRuleDetails::Hidden)
    CaseRuleDetails.add_member_subclass(:unknown, Types::CaseRuleDetails::Unknown)
    CaseRuleDetails.struct_class = Types::CaseRuleDetails

    CaseRuleError.add_member(:id, Shapes::ShapeRef.new(shape: CaseRuleId, required: true, location_name: "id"))
    CaseRuleError.add_member(:error_code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "errorCode"))
    CaseRuleError.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    CaseRuleError.struct_class = Types::CaseRuleError

    CaseRuleIdentifier.add_member(:id, Shapes::ShapeRef.new(shape: CaseRuleId, location_name: "id"))
    CaseRuleIdentifier.add_member(:name, Shapes::ShapeRef.new(shape: CaseRuleName, location_name: "name"))
    CaseRuleIdentifier.struct_class = Types::CaseRuleIdentifier

    CaseRuleIdentifierList.member = Shapes::ShapeRef.new(shape: CaseRuleIdentifier)

    CaseRuleSummary.add_member(:case_rule_id, Shapes::ShapeRef.new(shape: CaseRuleId, required: true, location_name: "caseRuleId"))
    CaseRuleSummary.add_member(:name, Shapes::ShapeRef.new(shape: CaseRuleName, required: true, location_name: "name"))
    CaseRuleSummary.add_member(:case_rule_arn, Shapes::ShapeRef.new(shape: CaseRuleArn, required: true, location_name: "caseRuleArn"))
    CaseRuleSummary.add_member(:rule_type, Shapes::ShapeRef.new(shape: RuleType, required: true, location_name: "ruleType"))
    CaseRuleSummary.add_member(:description, Shapes::ShapeRef.new(shape: CaseRuleDescription, location_name: "description"))
    CaseRuleSummary.struct_class = Types::CaseRuleSummary

    CaseSummary.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    CaseSummary.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location_name: "templateId"))
    CaseSummary.struct_class = Types::CaseSummary

    CommentContent.add_member(:body, Shapes::ShapeRef.new(shape: CommentBody, required: true, location_name: "body"))
    CommentContent.add_member(:content_type, Shapes::ShapeRef.new(shape: CommentBodyTextType, required: true, location_name: "contentType"))
    CommentContent.struct_class = Types::CommentContent

    CommentFilter.struct_class = Types::CommentFilter

    CommentUpdateContent.add_member(:body, Shapes::ShapeRef.new(shape: CommentBody, required: true, location_name: "body"))
    CommentUpdateContent.add_member(:content_type, Shapes::ShapeRef.new(shape: CommentBodyTextType, required: true, location_name: "contentType"))
    CommentUpdateContent.struct_class = Types::CommentUpdateContent

    CompoundCondition.add_member(:conditions, Shapes::ShapeRef.new(shape: BooleanConditionList, required: true, location_name: "conditions"))
    CompoundCondition.struct_class = Types::CompoundCondition

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.struct_class = Types::ConflictException

    ConnectCaseContent.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    ConnectCaseContent.struct_class = Types::ConnectCaseContent

    ConnectCaseFilter.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, location_name: "caseId"))
    ConnectCaseFilter.struct_class = Types::ConnectCaseFilter

    ConnectCaseInputContent.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    ConnectCaseInputContent.struct_class = Types::ConnectCaseInputContent

    Contact.add_member(:contact_arn, Shapes::ShapeRef.new(shape: ContactArn, required: true, location_name: "contactArn"))
    Contact.struct_class = Types::Contact

    ContactContent.add_member(:contact_arn, Shapes::ShapeRef.new(shape: ContactArn, required: true, location_name: "contactArn"))
    ContactContent.add_member(:channel, Shapes::ShapeRef.new(shape: Channel, required: true, location_name: "channel"))
    ContactContent.add_member(:connected_to_system_time, Shapes::ShapeRef.new(shape: ConnectedToSystemTime, required: true, location_name: "connectedToSystemTime"))
    ContactContent.struct_class = Types::ContactContent

    ContactFilter.add_member(:channel, Shapes::ShapeRef.new(shape: ContactFilterChannelList, location_name: "channel"))
    ContactFilter.add_member(:contact_arn, Shapes::ShapeRef.new(shape: ContactArn, location_name: "contactArn"))
    ContactFilter.struct_class = Types::ContactFilter

    ContactFilterChannelList.member = Shapes::ShapeRef.new(shape: Channel)

    CreateCaseRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    CreateCaseRequest.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, location_name: "templateId"))
    CreateCaseRequest.add_member(:fields, Shapes::ShapeRef.new(shape: CreateCaseRequestFieldsList, location_name: "fields"))
    CreateCaseRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: CreateCaseRequestClientTokenString, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateCaseRequest.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    CreateCaseRequest.add_member(:tags, Shapes::ShapeRef.new(shape: MutableTags, location_name: "tags"))
    CreateCaseRequest.add_member(:customer_id, Shapes::ShapeRef.new(shape: CustomerProfileArn, location_name: "customerId"))
    CreateCaseRequest.add_member(:title, Shapes::ShapeRef.new(shape: CaseTitle, location_name: "title"))
    CreateCaseRequest.add_member(:status, Shapes::ShapeRef.new(shape: CaseStatus, location_name: "status"))
    CreateCaseRequest.add_member(:template_name, Shapes::ShapeRef.new(shape: TemplateName, location_name: "templateName"))
    CreateCaseRequest.struct_class = Types::CreateCaseRequest

    CreateCaseRequestFieldsList.member = Shapes::ShapeRef.new(shape: FieldValue)

    CreateCaseResponse.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    CreateCaseResponse.add_member(:case_arn, Shapes::ShapeRef.new(shape: CaseArn, required: true, location_name: "caseArn"))
    CreateCaseResponse.struct_class = Types::CreateCaseResponse

    CreateCaseRuleRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    CreateCaseRuleRequest.add_member(:name, Shapes::ShapeRef.new(shape: CaseRuleName, required: true, location_name: "name"))
    CreateCaseRuleRequest.add_member(:description, Shapes::ShapeRef.new(shape: CaseRuleDescription, location_name: "description"))
    CreateCaseRuleRequest.add_member(:rule, Shapes::ShapeRef.new(shape: CaseRuleDetails, required: true, location_name: "rule"))
    CreateCaseRuleRequest.struct_class = Types::CreateCaseRuleRequest

    CreateCaseRuleResponse.add_member(:case_rule_id, Shapes::ShapeRef.new(shape: CaseRuleId, required: true, location_name: "caseRuleId"))
    CreateCaseRuleResponse.add_member(:case_rule_arn, Shapes::ShapeRef.new(shape: CaseRuleArn, required: true, location_name: "caseRuleArn"))
    CreateCaseRuleResponse.struct_class = Types::CreateCaseRuleResponse

    CreateDomainRequest.add_member(:name, Shapes::ShapeRef.new(shape: DomainName, required: true, location_name: "name"))
    CreateDomainRequest.struct_class = Types::CreateDomainRequest

    CreateDomainResponse.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    CreateDomainResponse.add_member(:domain_arn, Shapes::ShapeRef.new(shape: DomainArn, required: true, location_name: "domainArn"))
    CreateDomainResponse.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainStatus, required: true, location_name: "domainStatus"))
    CreateDomainResponse.struct_class = Types::CreateDomainResponse

    CreateFieldRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    CreateFieldRequest.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, required: true, location_name: "name"))
    CreateFieldRequest.add_member(:type, Shapes::ShapeRef.new(shape: FieldType, required: true, location_name: "type"))
    CreateFieldRequest.add_member(:description, Shapes::ShapeRef.new(shape: FieldDescription, location_name: "description"))
    CreateFieldRequest.add_member(:attributes, Shapes::ShapeRef.new(shape: FieldAttributes, location_name: "attributes"))
    CreateFieldRequest.struct_class = Types::CreateFieldRequest

    CreateFieldResponse.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location_name: "fieldId"))
    CreateFieldResponse.add_member(:field_arn, Shapes::ShapeRef.new(shape: FieldArn, required: true, location_name: "fieldArn"))
    CreateFieldResponse.struct_class = Types::CreateFieldResponse

    CreateLayoutRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    CreateLayoutRequest.add_member(:name, Shapes::ShapeRef.new(shape: LayoutName, required: true, location_name: "name"))
    CreateLayoutRequest.add_member(:content, Shapes::ShapeRef.new(shape: LayoutContent, required: true, location_name: "content"))
    CreateLayoutRequest.struct_class = Types::CreateLayoutRequest

    CreateLayoutResponse.add_member(:layout_id, Shapes::ShapeRef.new(shape: LayoutId, required: true, location_name: "layoutId"))
    CreateLayoutResponse.add_member(:layout_arn, Shapes::ShapeRef.new(shape: LayoutArn, required: true, location_name: "layoutArn"))
    CreateLayoutResponse.struct_class = Types::CreateLayoutResponse

    CreateRelatedItemRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    CreateRelatedItemRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    CreateRelatedItemRequest.add_member(:type, Shapes::ShapeRef.new(shape: RelatedItemType, required: true, location_name: "type"))
    CreateRelatedItemRequest.add_member(:content, Shapes::ShapeRef.new(shape: RelatedItemInputContent, required: true, location_name: "content"))
    CreateRelatedItemRequest.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    CreateRelatedItemRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    CreateRelatedItemRequest.struct_class = Types::CreateRelatedItemRequest

    CreateRelatedItemResponse.add_member(:related_item_id, Shapes::ShapeRef.new(shape: RelatedItemId, required: true, location_name: "relatedItemId"))
    CreateRelatedItemResponse.add_member(:related_item_arn, Shapes::ShapeRef.new(shape: RelatedItemArn, required: true, location_name: "relatedItemArn"))
    CreateRelatedItemResponse.struct_class = Types::CreateRelatedItemResponse

    CreateTemplateRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    CreateTemplateRequest.add_member(:name, Shapes::ShapeRef.new(shape: TemplateName, required: true, location_name: "name"))
    CreateTemplateRequest.add_member(:description, Shapes::ShapeRef.new(shape: TemplateDescription, location_name: "description"))
    CreateTemplateRequest.add_member(:layout_configuration, Shapes::ShapeRef.new(shape: LayoutConfiguration, location_name: "layoutConfiguration"))
    CreateTemplateRequest.add_member(:required_fields, Shapes::ShapeRef.new(shape: RequiredFieldList, location_name: "requiredFields"))
    CreateTemplateRequest.add_member(:status, Shapes::ShapeRef.new(shape: TemplateStatus, location_name: "status"))
    CreateTemplateRequest.add_member(:rules, Shapes::ShapeRef.new(shape: TemplateCaseRuleList, location_name: "rules"))
    CreateTemplateRequest.add_member(:tag_propagation_configurations, Shapes::ShapeRef.new(shape: TagPropagationConfigurationList, location_name: "tagPropagationConfigurations"))
    CreateTemplateRequest.struct_class = Types::CreateTemplateRequest

    CreateTemplateResponse.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location_name: "templateId"))
    CreateTemplateResponse.add_member(:template_arn, Shapes::ShapeRef.new(shape: TemplateArn, required: true, location_name: "templateArn"))
    CreateTemplateResponse.struct_class = Types::CreateTemplateResponse

    CustomContent.add_member(:fields, Shapes::ShapeRef.new(shape: FieldValueList, required: true, location_name: "fields"))
    CustomContent.struct_class = Types::CustomContent

    CustomFieldsFilter.add_member(:field, Shapes::ShapeRef.new(shape: FieldFilter, location_name: "field"))
    CustomFieldsFilter.add_member(:not, Shapes::ShapeRef.new(shape: CustomFieldsFilter, location_name: "not"))
    CustomFieldsFilter.add_member(:and_all, Shapes::ShapeRef.new(shape: CustomFieldsFilterAndAllList, location_name: "andAll"))
    CustomFieldsFilter.add_member(:or_all, Shapes::ShapeRef.new(shape: CustomFieldsFilterOrAllList, location_name: "orAll"))
    CustomFieldsFilter.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CustomFieldsFilter.add_member_subclass(:field, Types::CustomFieldsFilter::Field)
    CustomFieldsFilter.add_member_subclass(:not, Types::CustomFieldsFilter::Not)
    CustomFieldsFilter.add_member_subclass(:and_all, Types::CustomFieldsFilter::AndAll)
    CustomFieldsFilter.add_member_subclass(:or_all, Types::CustomFieldsFilter::OrAll)
    CustomFieldsFilter.add_member_subclass(:unknown, Types::CustomFieldsFilter::Unknown)
    CustomFieldsFilter.struct_class = Types::CustomFieldsFilter

    CustomFieldsFilterAndAllList.member = Shapes::ShapeRef.new(shape: CustomFieldsFilter)

    CustomFieldsFilterOrAllList.member = Shapes::ShapeRef.new(shape: CustomFieldsFilter)

    CustomFilter.add_member(:fields, Shapes::ShapeRef.new(shape: CustomFieldsFilter, location_name: "fields"))
    CustomFilter.struct_class = Types::CustomFilter

    CustomInputContent.add_member(:fields, Shapes::ShapeRef.new(shape: CustomInputContentFieldsList, required: true, location_name: "fields"))
    CustomInputContent.struct_class = Types::CustomInputContent

    CustomInputContentFieldsList.member = Shapes::ShapeRef.new(shape: FieldValue)

    CustomUpdateContent.add_member(:fields, Shapes::ShapeRef.new(shape: CustomUpdateContentFieldsList, required: true, location_name: "fields"))
    CustomUpdateContent.struct_class = Types::CustomUpdateContent

    CustomUpdateContentFieldsList.member = Shapes::ShapeRef.new(shape: FieldValue)

    DeleteCaseRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    DeleteCaseRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    DeleteCaseRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    DeleteCaseRequest.struct_class = Types::DeleteCaseRequest

    DeleteCaseResponse.struct_class = Types::DeleteCaseResponse

    DeleteCaseRuleRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    DeleteCaseRuleRequest.add_member(:case_rule_id, Shapes::ShapeRef.new(shape: CaseRuleId, required: true, location: "uri", location_name: "caseRuleId"))
    DeleteCaseRuleRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    DeleteCaseRuleRequest.struct_class = Types::DeleteCaseRuleRequest

    DeleteCaseRuleResponse.struct_class = Types::DeleteCaseRuleResponse

    DeleteDomainRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    DeleteDomainRequest.struct_class = Types::DeleteDomainRequest

    DeleteDomainResponse.struct_class = Types::DeleteDomainResponse

    DeleteFieldRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    DeleteFieldRequest.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location: "uri", location_name: "fieldId"))
    DeleteFieldRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    DeleteFieldRequest.struct_class = Types::DeleteFieldRequest

    DeleteFieldResponse.struct_class = Types::DeleteFieldResponse

    DeleteLayoutRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    DeleteLayoutRequest.add_member(:layout_id, Shapes::ShapeRef.new(shape: LayoutId, required: true, location: "uri", location_name: "layoutId"))
    DeleteLayoutRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    DeleteLayoutRequest.struct_class = Types::DeleteLayoutRequest

    DeleteLayoutResponse.struct_class = Types::DeleteLayoutResponse

    DeleteRelatedItemRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    DeleteRelatedItemRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    DeleteRelatedItemRequest.add_member(:related_item_id, Shapes::ShapeRef.new(shape: RelatedItemId, required: true, location: "uri", location_name: "relatedItemId"))
    DeleteRelatedItemRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    DeleteRelatedItemRequest.struct_class = Types::DeleteRelatedItemRequest

    DeleteRelatedItemResponse.struct_class = Types::DeleteRelatedItemResponse

    DeleteTemplateRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    DeleteTemplateRequest.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location: "uri", location_name: "templateId"))
    DeleteTemplateRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    DeleteTemplateRequest.struct_class = Types::DeleteTemplateRequest

    DeleteTemplateResponse.struct_class = Types::DeleteTemplateResponse

    DomainSummary.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    DomainSummary.add_member(:domain_arn, Shapes::ShapeRef.new(shape: DomainArn, required: true, location_name: "domainArn"))
    DomainSummary.add_member(:name, Shapes::ShapeRef.new(shape: DomainName, required: true, location_name: "name"))
    DomainSummary.struct_class = Types::DomainSummary

    DomainSummaryList.member = Shapes::ShapeRef.new(shape: DomainSummary)

    EmptyFieldValue.struct_class = Types::EmptyFieldValue

    EmptyOperandValue.struct_class = Types::EmptyOperandValue

    EventBridgeConfiguration.add_member(:enabled, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "enabled"))
    EventBridgeConfiguration.add_member(:included_data, Shapes::ShapeRef.new(shape: EventIncludedData, location_name: "includedData"))
    EventBridgeConfiguration.struct_class = Types::EventBridgeConfiguration

    EventIncludedData.add_member(:case_data, Shapes::ShapeRef.new(shape: CaseEventIncludedData, location_name: "caseData"))
    EventIncludedData.add_member(:related_item_data, Shapes::ShapeRef.new(shape: RelatedItemEventIncludedData, location_name: "relatedItemData"))
    EventIncludedData.struct_class = Types::EventIncludedData

    FieldAttributes.add_member(:text, Shapes::ShapeRef.new(shape: TextAttributes, location_name: "text"))
    FieldAttributes.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FieldAttributes.add_member_subclass(:text, Types::FieldAttributes::Text)
    FieldAttributes.add_member_subclass(:unknown, Types::FieldAttributes::Unknown)
    FieldAttributes.struct_class = Types::FieldAttributes

    FieldError.add_member(:id, Shapes::ShapeRef.new(shape: FieldId, required: true, location_name: "id"))
    FieldError.add_member(:error_code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "errorCode"))
    FieldError.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    FieldError.struct_class = Types::FieldError

    FieldFilter.add_member(:equal_to, Shapes::ShapeRef.new(shape: FieldValue, location_name: "equalTo"))
    FieldFilter.add_member(:contains, Shapes::ShapeRef.new(shape: FieldValue, location_name: "contains"))
    FieldFilter.add_member(:greater_than, Shapes::ShapeRef.new(shape: FieldValue, location_name: "greaterThan"))
    FieldFilter.add_member(:greater_than_or_equal_to, Shapes::ShapeRef.new(shape: FieldValue, location_name: "greaterThanOrEqualTo"))
    FieldFilter.add_member(:less_than, Shapes::ShapeRef.new(shape: FieldValue, location_name: "lessThan"))
    FieldFilter.add_member(:less_than_or_equal_to, Shapes::ShapeRef.new(shape: FieldValue, location_name: "lessThanOrEqualTo"))
    FieldFilter.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FieldFilter.add_member_subclass(:equal_to, Types::FieldFilter::EqualTo)
    FieldFilter.add_member_subclass(:contains, Types::FieldFilter::Contains)
    FieldFilter.add_member_subclass(:greater_than, Types::FieldFilter::GreaterThan)
    FieldFilter.add_member_subclass(:greater_than_or_equal_to, Types::FieldFilter::GreaterThanOrEqualTo)
    FieldFilter.add_member_subclass(:less_than, Types::FieldFilter::LessThan)
    FieldFilter.add_member_subclass(:less_than_or_equal_to, Types::FieldFilter::LessThanOrEqualTo)
    FieldFilter.add_member_subclass(:unknown, Types::FieldFilter::Unknown)
    FieldFilter.struct_class = Types::FieldFilter

    FieldGroup.add_member(:name, Shapes::ShapeRef.new(shape: FieldGroupNameString, location_name: "name"))
    FieldGroup.add_member(:fields, Shapes::ShapeRef.new(shape: FieldGroupFieldsList, required: true, location_name: "fields"))
    FieldGroup.struct_class = Types::FieldGroup

    FieldGroupFieldsList.member = Shapes::ShapeRef.new(shape: FieldItem)

    FieldIdentifier.add_member(:id, Shapes::ShapeRef.new(shape: FieldId, location_name: "id"))
    FieldIdentifier.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, location_name: "name"))
    FieldIdentifier.struct_class = Types::FieldIdentifier

    FieldIdentifierList.member = Shapes::ShapeRef.new(shape: FieldIdentifier)

    FieldIdentifierUnion.add_member(:id, Shapes::ShapeRef.new(shape: FieldId, location_name: "id"))
    FieldIdentifierUnion.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, location_name: "name"))
    FieldIdentifierUnion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FieldIdentifierUnion.add_member_subclass(:id, Types::FieldIdentifierUnion::Id)
    FieldIdentifierUnion.add_member_subclass(:name, Types::FieldIdentifierUnion::Name)
    FieldIdentifierUnion.add_member_subclass(:unknown, Types::FieldIdentifierUnion::Unknown)
    FieldIdentifierUnion.struct_class = Types::FieldIdentifierUnion

    FieldItem.add_member(:id, Shapes::ShapeRef.new(shape: FieldId, location_name: "id"))
    FieldItem.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, location_name: "name"))
    FieldItem.struct_class = Types::FieldItem

    FieldOption.add_member(:name, Shapes::ShapeRef.new(shape: FieldOptionName, required: true, location_name: "name"))
    FieldOption.add_member(:value, Shapes::ShapeRef.new(shape: FieldOptionValue, required: true, location_name: "value"))
    FieldOption.add_member(:active, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "active"))
    FieldOption.struct_class = Types::FieldOption

    FieldOptionError.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    FieldOptionError.add_member(:error_code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "errorCode"))
    FieldOptionError.add_member(:value, Shapes::ShapeRef.new(shape: FieldOptionValue, required: true, location_name: "value"))
    FieldOptionError.struct_class = Types::FieldOptionError

    FieldOptionsCaseRule.add_member(:parent_field_id, Shapes::ShapeRef.new(shape: FieldId, location_name: "parentFieldId"))
    FieldOptionsCaseRule.add_member(:child_field_id, Shapes::ShapeRef.new(shape: FieldId, location_name: "childFieldId"))
    FieldOptionsCaseRule.add_member(:parent_child_field_options_mappings, Shapes::ShapeRef.new(shape: ParentChildFieldOptionsMappingList, required: true, location_name: "parentChildFieldOptionsMappings"))
    FieldOptionsCaseRule.struct_class = Types::FieldOptionsCaseRule

    FieldOptionsList.member = Shapes::ShapeRef.new(shape: FieldOption)

    FieldSummary.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location_name: "fieldId"))
    FieldSummary.add_member(:field_arn, Shapes::ShapeRef.new(shape: FieldArn, required: true, location_name: "fieldArn"))
    FieldSummary.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, required: true, location_name: "name"))
    FieldSummary.add_member(:type, Shapes::ShapeRef.new(shape: FieldType, required: true, location_name: "type"))
    FieldSummary.add_member(:namespace, Shapes::ShapeRef.new(shape: FieldNamespace, required: true, location_name: "namespace"))
    FieldSummary.add_member(:attributes, Shapes::ShapeRef.new(shape: FieldAttributes, location_name: "attributes"))
    FieldSummary.struct_class = Types::FieldSummary

    FieldValue.add_member(:id, Shapes::ShapeRef.new(shape: FieldId, location_name: "id"))
    FieldValue.add_member(:value, Shapes::ShapeRef.new(shape: FieldValueUnion, required: true, location_name: "value"))
    FieldValue.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, location_name: "name"))
    FieldValue.struct_class = Types::FieldValue

    FieldValueInput.add_member(:field_identifier, Shapes::ShapeRef.new(shape: FieldIdentifierUnion, required: true, location_name: "fieldIdentifier"))
    FieldValueInput.add_member(:value, Shapes::ShapeRef.new(shape: FieldValueUnion, required: true, location_name: "value"))
    FieldValueInput.struct_class = Types::FieldValueInput

    FieldValueList.member = Shapes::ShapeRef.new(shape: FieldValue)

    FieldValueUnion.add_member(:string_value, Shapes::ShapeRef.new(shape: FieldValueUnionStringValueString, location_name: "stringValue"))
    FieldValueUnion.add_member(:double_value, Shapes::ShapeRef.new(shape: Double, location_name: "doubleValue"))
    FieldValueUnion.add_member(:boolean_value, Shapes::ShapeRef.new(shape: Boolean, location_name: "booleanValue"))
    FieldValueUnion.add_member(:empty_value, Shapes::ShapeRef.new(shape: EmptyFieldValue, location_name: "emptyValue"))
    FieldValueUnion.add_member(:user_arn_value, Shapes::ShapeRef.new(shape: String, location_name: "userArnValue"))
    FieldValueUnion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FieldValueUnion.add_member_subclass(:string_value, Types::FieldValueUnion::StringValue)
    FieldValueUnion.add_member_subclass(:double_value, Types::FieldValueUnion::DoubleValue)
    FieldValueUnion.add_member_subclass(:boolean_value, Types::FieldValueUnion::BooleanValue)
    FieldValueUnion.add_member_subclass(:empty_value, Types::FieldValueUnion::EmptyValue)
    FieldValueUnion.add_member_subclass(:user_arn_value, Types::FieldValueUnion::UserArnValue)
    FieldValueUnion.add_member_subclass(:unknown, Types::FieldValueUnion::Unknown)
    FieldValueUnion.struct_class = Types::FieldValueUnion

    FieldsConfiguration.add_member(:field_ids, Shapes::ShapeRef.new(shape: FieldIdentifierList, required: true, location_name: "fieldIds"))
    FieldsConfiguration.add_member(:source_case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "sourceCaseId"))
    FieldsConfiguration.struct_class = Types::FieldsConfiguration

    FieldsConfigurationList.member = Shapes::ShapeRef.new(shape: FieldsConfiguration)

    FileContent.add_member(:file_arn, Shapes::ShapeRef.new(shape: FileArn, required: true, location_name: "fileArn"))
    FileContent.struct_class = Types::FileContent

    FileFilter.add_member(:file_arn, Shapes::ShapeRef.new(shape: FileArn, location_name: "fileArn"))
    FileFilter.struct_class = Types::FileFilter

    GetCaseAuditEventsRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    GetCaseAuditEventsRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    GetCaseAuditEventsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: GetCaseAuditEventsRequestMaxResultsInteger, location_name: "maxResults"))
    GetCaseAuditEventsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetCaseAuditEventsRequest.struct_class = Types::GetCaseAuditEventsRequest

    GetCaseAuditEventsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetCaseAuditEventsResponse.add_member(:audit_events, Shapes::ShapeRef.new(shape: GetCaseAuditEventsResponseAuditEventsList, required: true, location_name: "auditEvents"))
    GetCaseAuditEventsResponse.struct_class = Types::GetCaseAuditEventsResponse

    GetCaseAuditEventsResponseAuditEventsList.member = Shapes::ShapeRef.new(shape: AuditEvent)

    GetCaseEventConfigurationRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    GetCaseEventConfigurationRequest.struct_class = Types::GetCaseEventConfigurationRequest

    GetCaseEventConfigurationResponse.add_member(:event_bridge, Shapes::ShapeRef.new(shape: EventBridgeConfiguration, required: true, location_name: "eventBridge"))
    GetCaseEventConfigurationResponse.struct_class = Types::GetCaseEventConfigurationResponse

    GetCaseRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    GetCaseRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    GetCaseRequest.add_member(:fields, Shapes::ShapeRef.new(shape: GetCaseRequestFieldsList, location_name: "fields"))
    GetCaseRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetCaseRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    GetCaseRequest.struct_class = Types::GetCaseRequest

    GetCaseRequestFieldsList.member = Shapes::ShapeRef.new(shape: FieldIdentifier)

    GetCaseResponse.add_member(:fields, Shapes::ShapeRef.new(shape: FieldValueList, required: true, location_name: "fields"))
    GetCaseResponse.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location_name: "templateId"))
    GetCaseResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetCaseResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    GetCaseResponse.struct_class = Types::GetCaseResponse

    GetCaseRuleResponse.add_member(:case_rule_id, Shapes::ShapeRef.new(shape: CaseRuleId, required: true, location_name: "caseRuleId"))
    GetCaseRuleResponse.add_member(:name, Shapes::ShapeRef.new(shape: CaseRuleName, required: true, location_name: "name"))
    GetCaseRuleResponse.add_member(:case_rule_arn, Shapes::ShapeRef.new(shape: CaseRuleArn, required: true, location_name: "caseRuleArn"))
    GetCaseRuleResponse.add_member(:rule, Shapes::ShapeRef.new(shape: CaseRuleDetails, required: true, location_name: "rule"))
    GetCaseRuleResponse.add_member(:description, Shapes::ShapeRef.new(shape: CaseRuleDescription, location_name: "description"))
    GetCaseRuleResponse.add_member(:deleted, Shapes::ShapeRef.new(shape: Deleted, location_name: "deleted"))
    GetCaseRuleResponse.add_member(:created_time, Shapes::ShapeRef.new(shape: CreatedTime, location_name: "createdTime"))
    GetCaseRuleResponse.add_member(:last_modified_time, Shapes::ShapeRef.new(shape: LastModifiedTime, location_name: "lastModifiedTime"))
    GetCaseRuleResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    GetCaseRuleResponse.struct_class = Types::GetCaseRuleResponse

    GetDomainRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    GetDomainRequest.struct_class = Types::GetDomainRequest

    GetDomainResponse.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location_name: "domainId"))
    GetDomainResponse.add_member(:domain_arn, Shapes::ShapeRef.new(shape: DomainArn, required: true, location_name: "domainArn"))
    GetDomainResponse.add_member(:name, Shapes::ShapeRef.new(shape: DomainName, required: true, location_name: "name"))
    GetDomainResponse.add_member(:created_time, Shapes::ShapeRef.new(shape: CreatedTime, required: true, location_name: "createdTime"))
    GetDomainResponse.add_member(:domain_status, Shapes::ShapeRef.new(shape: DomainStatus, required: true, location_name: "domainStatus"))
    GetDomainResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    GetDomainResponse.struct_class = Types::GetDomainResponse

    GetFieldResponse.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location_name: "fieldId"))
    GetFieldResponse.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, required: true, location_name: "name"))
    GetFieldResponse.add_member(:field_arn, Shapes::ShapeRef.new(shape: FieldArn, required: true, location_name: "fieldArn"))
    GetFieldResponse.add_member(:description, Shapes::ShapeRef.new(shape: FieldDescription, location_name: "description"))
    GetFieldResponse.add_member(:type, Shapes::ShapeRef.new(shape: FieldType, required: true, location_name: "type"))
    GetFieldResponse.add_member(:namespace, Shapes::ShapeRef.new(shape: FieldNamespace, required: true, location_name: "namespace"))
    GetFieldResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    GetFieldResponse.add_member(:deleted, Shapes::ShapeRef.new(shape: Deleted, location_name: "deleted"))
    GetFieldResponse.add_member(:created_time, Shapes::ShapeRef.new(shape: CreatedTime, location_name: "createdTime"))
    GetFieldResponse.add_member(:last_modified_time, Shapes::ShapeRef.new(shape: LastModifiedTime, location_name: "lastModifiedTime"))
    GetFieldResponse.add_member(:attributes, Shapes::ShapeRef.new(shape: FieldAttributes, location_name: "attributes"))
    GetFieldResponse.struct_class = Types::GetFieldResponse

    GetLayoutRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    GetLayoutRequest.add_member(:layout_id, Shapes::ShapeRef.new(shape: LayoutId, required: true, location: "uri", location_name: "layoutId"))
    GetLayoutRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    GetLayoutRequest.struct_class = Types::GetLayoutRequest

    GetLayoutResponse.add_member(:layout_id, Shapes::ShapeRef.new(shape: LayoutId, required: true, location_name: "layoutId"))
    GetLayoutResponse.add_member(:layout_arn, Shapes::ShapeRef.new(shape: LayoutArn, required: true, location_name: "layoutArn"))
    GetLayoutResponse.add_member(:name, Shapes::ShapeRef.new(shape: LayoutName, required: true, location_name: "name"))
    GetLayoutResponse.add_member(:content, Shapes::ShapeRef.new(shape: LayoutContent, required: true, location_name: "content"))
    GetLayoutResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    GetLayoutResponse.add_member(:deleted, Shapes::ShapeRef.new(shape: Deleted, location_name: "deleted"))
    GetLayoutResponse.add_member(:created_time, Shapes::ShapeRef.new(shape: CreatedTime, location_name: "createdTime"))
    GetLayoutResponse.add_member(:last_modified_time, Shapes::ShapeRef.new(shape: LastModifiedTime, location_name: "lastModifiedTime"))
    GetLayoutResponse.struct_class = Types::GetLayoutResponse

    GetMergeCasesStatusRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    GetMergeCasesStatusRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    GetMergeCasesStatusRequest.struct_class = Types::GetMergeCasesStatusRequest

    GetMergeCasesStatusResponse.add_member(:status, Shapes::ShapeRef.new(shape: MergeStatus, required: true, location_name: "status"))
    GetMergeCasesStatusResponse.add_member(:primary_case_id, Shapes::ShapeRef.new(shape: CaseId, location_name: "primaryCaseId"))
    GetMergeCasesStatusResponse.add_member(:secondary_case_ids, Shapes::ShapeRef.new(shape: CaseIdList, location_name: "secondaryCaseIds"))
    GetMergeCasesStatusResponse.struct_class = Types::GetMergeCasesStatusResponse

    GetTemplateRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    GetTemplateRequest.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location: "uri", location_name: "templateId"))
    GetTemplateRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    GetTemplateRequest.struct_class = Types::GetTemplateRequest

    GetTemplateResponse.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location_name: "templateId"))
    GetTemplateResponse.add_member(:template_arn, Shapes::ShapeRef.new(shape: TemplateArn, required: true, location_name: "templateArn"))
    GetTemplateResponse.add_member(:name, Shapes::ShapeRef.new(shape: TemplateName, required: true, location_name: "name"))
    GetTemplateResponse.add_member(:description, Shapes::ShapeRef.new(shape: TemplateDescription, location_name: "description"))
    GetTemplateResponse.add_member(:layout_configuration, Shapes::ShapeRef.new(shape: LayoutConfiguration, location_name: "layoutConfiguration"))
    GetTemplateResponse.add_member(:required_fields, Shapes::ShapeRef.new(shape: RequiredFieldList, location_name: "requiredFields"))
    GetTemplateResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    GetTemplateResponse.add_member(:status, Shapes::ShapeRef.new(shape: TemplateStatus, required: true, location_name: "status"))
    GetTemplateResponse.add_member(:deleted, Shapes::ShapeRef.new(shape: Deleted, location_name: "deleted"))
    GetTemplateResponse.add_member(:created_time, Shapes::ShapeRef.new(shape: CreatedTime, location_name: "createdTime"))
    GetTemplateResponse.add_member(:last_modified_time, Shapes::ShapeRef.new(shape: LastModifiedTime, location_name: "lastModifiedTime"))
    GetTemplateResponse.add_member(:rules, Shapes::ShapeRef.new(shape: TemplateCaseRuleList, location_name: "rules"))
    GetTemplateResponse.add_member(:tag_propagation_configurations, Shapes::ShapeRef.new(shape: TagPropagationConfigurationList, location_name: "tagPropagationConfigurations"))
    GetTemplateResponse.struct_class = Types::GetTemplateResponse

    HiddenCaseRule.add_member(:default_value, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "defaultValue"))
    HiddenCaseRule.add_member(:conditions, Shapes::ShapeRef.new(shape: BooleanConditionList, required: true, location_name: "conditions"))
    HiddenCaseRule.struct_class = Types::HiddenCaseRule

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    LayoutConfiguration.add_member(:default_layout, Shapes::ShapeRef.new(shape: LayoutId, location_name: "defaultLayout"))
    LayoutConfiguration.add_member(:default_layout_name, Shapes::ShapeRef.new(shape: LayoutName, location_name: "defaultLayoutName"))
    LayoutConfiguration.struct_class = Types::LayoutConfiguration

    LayoutContent.add_member(:basic, Shapes::ShapeRef.new(shape: BasicLayout, location_name: "basic"))
    LayoutContent.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    LayoutContent.add_member_subclass(:basic, Types::LayoutContent::Basic)
    LayoutContent.add_member_subclass(:unknown, Types::LayoutContent::Unknown)
    LayoutContent.struct_class = Types::LayoutContent

    LayoutSections.add_member(:sections, Shapes::ShapeRef.new(shape: SectionsList, location_name: "sections"))
    LayoutSections.struct_class = Types::LayoutSections

    LayoutSummary.add_member(:layout_id, Shapes::ShapeRef.new(shape: LayoutId, required: true, location_name: "layoutId"))
    LayoutSummary.add_member(:layout_arn, Shapes::ShapeRef.new(shape: LayoutArn, required: true, location_name: "layoutArn"))
    LayoutSummary.add_member(:name, Shapes::ShapeRef.new(shape: LayoutName, required: true, location_name: "name"))
    LayoutSummary.struct_class = Types::LayoutSummary

    LayoutSummaryList.member = Shapes::ShapeRef.new(shape: LayoutSummary)

    ListCaseRulesRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    ListCaseRulesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListCaseRulesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListCaseRulesRequest.struct_class = Types::ListCaseRulesRequest

    ListCaseRulesResponse.add_member(:case_rules, Shapes::ShapeRef.new(shape: ListCaseRulesResponseCaseRulesList, required: true, location_name: "caseRules"))
    ListCaseRulesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListCaseRulesResponse.struct_class = Types::ListCaseRulesResponse

    ListCaseRulesResponseCaseRulesList.member = Shapes::ShapeRef.new(shape: CaseRuleSummary)

    ListCasesForContactRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    ListCasesForContactRequest.add_member(:contact_arn, Shapes::ShapeRef.new(shape: ContactArn, required: true, location_name: "contactArn"))
    ListCasesForContactRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListCasesForContactRequestMaxResultsInteger, location_name: "maxResults"))
    ListCasesForContactRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListCasesForContactRequest.struct_class = Types::ListCasesForContactRequest

    ListCasesForContactResponse.add_member(:cases, Shapes::ShapeRef.new(shape: ListCasesForContactResponseCasesList, required: true, location_name: "cases"))
    ListCasesForContactResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListCasesForContactResponse.struct_class = Types::ListCasesForContactResponse

    ListCasesForContactResponseCasesList.member = Shapes::ShapeRef.new(shape: CaseSummary)

    ListDomainsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListDomainsRequestMaxResultsInteger, location: "querystring", location_name: "maxResults"))
    ListDomainsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListDomainsRequest.struct_class = Types::ListDomainsRequest

    ListDomainsResponse.add_member(:domains, Shapes::ShapeRef.new(shape: DomainSummaryList, required: true, location_name: "domains"))
    ListDomainsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDomainsResponse.struct_class = Types::ListDomainsResponse

    ListFieldOptionsRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    ListFieldOptionsRequest.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location: "uri", location_name: "fieldId"))
    ListFieldOptionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListFieldOptionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListFieldOptionsRequest.add_member(:values, Shapes::ShapeRef.new(shape: ValuesList, location: "querystring", location_name: "values"))
    ListFieldOptionsRequest.struct_class = Types::ListFieldOptionsRequest

    ListFieldOptionsResponse.add_member(:options, Shapes::ShapeRef.new(shape: FieldOptionsList, required: true, location_name: "options"))
    ListFieldOptionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListFieldOptionsResponse.struct_class = Types::ListFieldOptionsResponse

    ListFieldsRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    ListFieldsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListFieldsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListFieldsRequest.struct_class = Types::ListFieldsRequest

    ListFieldsResponse.add_member(:fields, Shapes::ShapeRef.new(shape: ListFieldsResponseFieldsList, required: true, location_name: "fields"))
    ListFieldsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListFieldsResponse.struct_class = Types::ListFieldsResponse

    ListFieldsResponseFieldsList.member = Shapes::ShapeRef.new(shape: FieldSummary)

    ListLayoutsRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    ListLayoutsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListLayoutsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListLayoutsRequest.struct_class = Types::ListLayoutsRequest

    ListLayoutsResponse.add_member(:layouts, Shapes::ShapeRef.new(shape: LayoutSummaryList, required: true, location_name: "layouts"))
    ListLayoutsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListLayoutsResponse.struct_class = Types::ListLayoutsResponse

    ListTagsForResourceRequest.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "arn"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    ListTemplatesRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    ListTemplatesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListTemplatesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListTemplatesRequest.add_member(:status, Shapes::ShapeRef.new(shape: TemplateStatusFilters, location: "querystring", location_name: "status"))
    ListTemplatesRequest.struct_class = Types::ListTemplatesRequest

    ListTemplatesResponse.add_member(:templates, Shapes::ShapeRef.new(shape: ListTemplatesResponseTemplatesList, required: true, location_name: "templates"))
    ListTemplatesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListTemplatesResponse.struct_class = Types::ListTemplatesResponse

    ListTemplatesResponseTemplatesList.member = Shapes::ShapeRef.new(shape: TemplateSummary)

    MutableTags.key = Shapes::ShapeRef.new(shape: MutableTagKey)
    MutableTags.value = Shapes::ShapeRef.new(shape: TagValueString)

    OperandOne.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, location_name: "fieldId"))
    OperandOne.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OperandOne.add_member_subclass(:field_id, Types::OperandOne::FieldId)
    OperandOne.add_member_subclass(:unknown, Types::OperandOne::Unknown)
    OperandOne.struct_class = Types::OperandOne

    OperandTwo.add_member(:string_value, Shapes::ShapeRef.new(shape: OperandTwoStringValueString, location_name: "stringValue"))
    OperandTwo.add_member(:boolean_value, Shapes::ShapeRef.new(shape: Boolean, location_name: "booleanValue"))
    OperandTwo.add_member(:double_value, Shapes::ShapeRef.new(shape: Double, location_name: "doubleValue"))
    OperandTwo.add_member(:empty_value, Shapes::ShapeRef.new(shape: EmptyOperandValue, location_name: "emptyValue"))
    OperandTwo.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OperandTwo.add_member_subclass(:string_value, Types::OperandTwo::StringValue)
    OperandTwo.add_member_subclass(:boolean_value, Types::OperandTwo::BooleanValue)
    OperandTwo.add_member_subclass(:double_value, Types::OperandTwo::DoubleValue)
    OperandTwo.add_member_subclass(:empty_value, Types::OperandTwo::EmptyValue)
    OperandTwo.add_member_subclass(:unknown, Types::OperandTwo::Unknown)
    OperandTwo.struct_class = Types::OperandTwo

    ParentChildFieldOptionsMapping.add_member(:parent_field_option_value, Shapes::ShapeRef.new(shape: ParentChildFieldOptionValue, required: true, location_name: "parentFieldOptionValue"))
    ParentChildFieldOptionsMapping.add_member(:child_field_option_values, Shapes::ShapeRef.new(shape: ParentChildFieldOptionsMappingChildFieldOptionValuesList, required: true, location_name: "childFieldOptionValues"))
    ParentChildFieldOptionsMapping.struct_class = Types::ParentChildFieldOptionsMapping

    ParentChildFieldOptionsMappingChildFieldOptionValuesList.member = Shapes::ShapeRef.new(shape: ParentChildFieldOptionValue)

    ParentChildFieldOptionsMappingList.member = Shapes::ShapeRef.new(shape: ParentChildFieldOptionsMapping)

    PutCaseEventConfigurationRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    PutCaseEventConfigurationRequest.add_member(:event_bridge, Shapes::ShapeRef.new(shape: EventBridgeConfiguration, required: true, location_name: "eventBridge"))
    PutCaseEventConfigurationRequest.struct_class = Types::PutCaseEventConfigurationRequest

    PutCaseEventConfigurationResponse.struct_class = Types::PutCaseEventConfigurationResponse

    RelatedItemContent.add_member(:contact, Shapes::ShapeRef.new(shape: ContactContent, location_name: "contact"))
    RelatedItemContent.add_member(:comment, Shapes::ShapeRef.new(shape: CommentContent, location_name: "comment"))
    RelatedItemContent.add_member(:file, Shapes::ShapeRef.new(shape: FileContent, location_name: "file"))
    RelatedItemContent.add_member(:sla, Shapes::ShapeRef.new(shape: SlaContent, location_name: "sla"))
    RelatedItemContent.add_member(:connect_case, Shapes::ShapeRef.new(shape: ConnectCaseContent, location_name: "connectCase"))
    RelatedItemContent.add_member(:custom, Shapes::ShapeRef.new(shape: CustomContent, location_name: "custom"))
    RelatedItemContent.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    RelatedItemContent.add_member_subclass(:contact, Types::RelatedItemContent::Contact)
    RelatedItemContent.add_member_subclass(:comment, Types::RelatedItemContent::Comment)
    RelatedItemContent.add_member_subclass(:file, Types::RelatedItemContent::File)
    RelatedItemContent.add_member_subclass(:sla, Types::RelatedItemContent::Sla)
    RelatedItemContent.add_member_subclass(:connect_case, Types::RelatedItemContent::ConnectCase)
    RelatedItemContent.add_member_subclass(:custom, Types::RelatedItemContent::Custom)
    RelatedItemContent.add_member_subclass(:unknown, Types::RelatedItemContent::Unknown)
    RelatedItemContent.struct_class = Types::RelatedItemContent

    RelatedItemEventIncludedData.add_member(:include_content, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "includeContent"))
    RelatedItemEventIncludedData.struct_class = Types::RelatedItemEventIncludedData

    RelatedItemInputContent.add_member(:contact, Shapes::ShapeRef.new(shape: Contact, location_name: "contact"))
    RelatedItemInputContent.add_member(:comment, Shapes::ShapeRef.new(shape: CommentContent, location_name: "comment"))
    RelatedItemInputContent.add_member(:file, Shapes::ShapeRef.new(shape: FileContent, location_name: "file"))
    RelatedItemInputContent.add_member(:sla, Shapes::ShapeRef.new(shape: SlaInputContent, location_name: "sla"))
    RelatedItemInputContent.add_member(:connect_case, Shapes::ShapeRef.new(shape: ConnectCaseInputContent, location_name: "connectCase"))
    RelatedItemInputContent.add_member(:custom, Shapes::ShapeRef.new(shape: CustomInputContent, location_name: "custom"))
    RelatedItemInputContent.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    RelatedItemInputContent.add_member_subclass(:contact, Types::RelatedItemInputContent::Contact)
    RelatedItemInputContent.add_member_subclass(:comment, Types::RelatedItemInputContent::Comment)
    RelatedItemInputContent.add_member_subclass(:file, Types::RelatedItemInputContent::File)
    RelatedItemInputContent.add_member_subclass(:sla, Types::RelatedItemInputContent::Sla)
    RelatedItemInputContent.add_member_subclass(:connect_case, Types::RelatedItemInputContent::ConnectCase)
    RelatedItemInputContent.add_member_subclass(:custom, Types::RelatedItemInputContent::Custom)
    RelatedItemInputContent.add_member_subclass(:unknown, Types::RelatedItemInputContent::Unknown)
    RelatedItemInputContent.struct_class = Types::RelatedItemInputContent

    RelatedItemTypeFilter.add_member(:contact, Shapes::ShapeRef.new(shape: ContactFilter, location_name: "contact"))
    RelatedItemTypeFilter.add_member(:comment, Shapes::ShapeRef.new(shape: CommentFilter, location_name: "comment"))
    RelatedItemTypeFilter.add_member(:file, Shapes::ShapeRef.new(shape: FileFilter, location_name: "file"))
    RelatedItemTypeFilter.add_member(:sla, Shapes::ShapeRef.new(shape: SlaFilter, location_name: "sla"))
    RelatedItemTypeFilter.add_member(:connect_case, Shapes::ShapeRef.new(shape: ConnectCaseFilter, location_name: "connectCase"))
    RelatedItemTypeFilter.add_member(:custom, Shapes::ShapeRef.new(shape: CustomFilter, location_name: "custom"))
    RelatedItemTypeFilter.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    RelatedItemTypeFilter.add_member_subclass(:contact, Types::RelatedItemTypeFilter::Contact)
    RelatedItemTypeFilter.add_member_subclass(:comment, Types::RelatedItemTypeFilter::Comment)
    RelatedItemTypeFilter.add_member_subclass(:file, Types::RelatedItemTypeFilter::File)
    RelatedItemTypeFilter.add_member_subclass(:sla, Types::RelatedItemTypeFilter::Sla)
    RelatedItemTypeFilter.add_member_subclass(:connect_case, Types::RelatedItemTypeFilter::ConnectCase)
    RelatedItemTypeFilter.add_member_subclass(:custom, Types::RelatedItemTypeFilter::Custom)
    RelatedItemTypeFilter.add_member_subclass(:unknown, Types::RelatedItemTypeFilter::Unknown)
    RelatedItemTypeFilter.struct_class = Types::RelatedItemTypeFilter

    RelatedItemUpdateContent.add_member(:comment, Shapes::ShapeRef.new(shape: CommentUpdateContent, location_name: "comment"))
    RelatedItemUpdateContent.add_member(:custom, Shapes::ShapeRef.new(shape: CustomUpdateContent, location_name: "custom"))
    RelatedItemUpdateContent.add_member(:sla, Shapes::ShapeRef.new(shape: SlaUpdateContent, location_name: "sla"))
    RelatedItemUpdateContent.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    RelatedItemUpdateContent.add_member_subclass(:comment, Types::RelatedItemUpdateContent::Comment)
    RelatedItemUpdateContent.add_member_subclass(:custom, Types::RelatedItemUpdateContent::Custom)
    RelatedItemUpdateContent.add_member_subclass(:sla, Types::RelatedItemUpdateContent::Sla)
    RelatedItemUpdateContent.add_member_subclass(:unknown, Types::RelatedItemUpdateContent::Unknown)
    RelatedItemUpdateContent.struct_class = Types::RelatedItemUpdateContent

    RelatedItemsConfiguration.add_member(:comment, Shapes::ShapeRef.new(shape: Boolean, location_name: "comment"))
    RelatedItemsConfiguration.add_member(:connect_case, Shapes::ShapeRef.new(shape: Boolean, location_name: "connectCase"))
    RelatedItemsConfiguration.add_member(:contact, Shapes::ShapeRef.new(shape: Boolean, location_name: "contact"))
    RelatedItemsConfiguration.add_member(:custom, Shapes::ShapeRef.new(shape: Boolean, location_name: "custom"))
    RelatedItemsConfiguration.struct_class = Types::RelatedItemsConfiguration

    RequiredCaseRule.add_member(:default_value, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "defaultValue"))
    RequiredCaseRule.add_member(:conditions, Shapes::ShapeRef.new(shape: BooleanConditionList, required: true, location_name: "conditions"))
    RequiredCaseRule.struct_class = Types::RequiredCaseRule

    RequiredField.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, location_name: "fieldId"))
    RequiredField.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, location_name: "name"))
    RequiredField.struct_class = Types::RequiredField

    RequiredFieldList.member = Shapes::ShapeRef.new(shape: RequiredField)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    SearchAllRelatedItemsRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    SearchAllRelatedItemsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: SearchAllRelatedItemsRequestMaxResultsInteger, location_name: "maxResults"))
    SearchAllRelatedItemsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchAllRelatedItemsRequest.add_member(:filters, Shapes::ShapeRef.new(shape: SearchAllRelatedItemsRequestFiltersList, location_name: "filters"))
    SearchAllRelatedItemsRequest.add_member(:sorts, Shapes::ShapeRef.new(shape: SearchAllRelatedItemsRequestSortsList, location_name: "sorts"))
    SearchAllRelatedItemsRequest.struct_class = Types::SearchAllRelatedItemsRequest

    SearchAllRelatedItemsRequestFiltersList.member = Shapes::ShapeRef.new(shape: RelatedItemTypeFilter)

    SearchAllRelatedItemsRequestSortsList.member = Shapes::ShapeRef.new(shape: SearchAllRelatedItemsSort)

    SearchAllRelatedItemsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchAllRelatedItemsResponse.add_member(:related_items, Shapes::ShapeRef.new(shape: SearchAllRelatedItemsResponseRelatedItemsList, required: true, location_name: "relatedItems"))
    SearchAllRelatedItemsResponse.struct_class = Types::SearchAllRelatedItemsResponse

    SearchAllRelatedItemsResponseItem.add_member(:related_item_id, Shapes::ShapeRef.new(shape: RelatedItemId, required: true, location_name: "relatedItemId"))
    SearchAllRelatedItemsResponseItem.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    SearchAllRelatedItemsResponseItem.add_member(:type, Shapes::ShapeRef.new(shape: RelatedItemType, required: true, location_name: "type"))
    SearchAllRelatedItemsResponseItem.add_member(:association_time, Shapes::ShapeRef.new(shape: AssociationTime, required: true, location_name: "associationTime"))
    SearchAllRelatedItemsResponseItem.add_member(:content, Shapes::ShapeRef.new(shape: RelatedItemContent, required: true, location_name: "content"))
    SearchAllRelatedItemsResponseItem.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    SearchAllRelatedItemsResponseItem.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    SearchAllRelatedItemsResponseItem.struct_class = Types::SearchAllRelatedItemsResponseItem

    SearchAllRelatedItemsResponseRelatedItemsList.member = Shapes::ShapeRef.new(shape: SearchAllRelatedItemsResponseItem)

    SearchAllRelatedItemsSort.add_member(:sort_property, Shapes::ShapeRef.new(shape: SearchAllRelatedItemsSortProperty, required: true, location_name: "sortProperty"))
    SearchAllRelatedItemsSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: Order, required: true, location_name: "sortOrder"))
    SearchAllRelatedItemsSort.struct_class = Types::SearchAllRelatedItemsSort

    SearchCasesRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    SearchCasesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: SearchCasesRequestMaxResultsInteger, location_name: "maxResults"))
    SearchCasesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchCasesRequest.add_member(:search_term, Shapes::ShapeRef.new(shape: SearchCasesRequestSearchTermString, location_name: "searchTerm"))
    SearchCasesRequest.add_member(:filter, Shapes::ShapeRef.new(shape: CaseFilter, location_name: "filter"))
    SearchCasesRequest.add_member(:sorts, Shapes::ShapeRef.new(shape: SearchCasesRequestSortsList, location_name: "sorts"))
    SearchCasesRequest.add_member(:fields, Shapes::ShapeRef.new(shape: SearchCasesRequestFieldsList, location_name: "fields"))
    SearchCasesRequest.struct_class = Types::SearchCasesRequest

    SearchCasesRequestFieldsList.member = Shapes::ShapeRef.new(shape: FieldIdentifier)

    SearchCasesRequestSortsList.member = Shapes::ShapeRef.new(shape: Sort)

    SearchCasesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchCasesResponse.add_member(:cases, Shapes::ShapeRef.new(shape: SearchCasesResponseCasesList, required: true, location_name: "cases"))
    SearchCasesResponse.add_member(:total_count, Shapes::ShapeRef.new(shape: TotalCount, location_name: "totalCount"))
    SearchCasesResponse.struct_class = Types::SearchCasesResponse

    SearchCasesResponseCasesList.member = Shapes::ShapeRef.new(shape: SearchCasesResponseItem)

    SearchCasesResponseItem.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location_name: "caseId"))
    SearchCasesResponseItem.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location_name: "templateId"))
    SearchCasesResponseItem.add_member(:fields, Shapes::ShapeRef.new(shape: SearchCasesResponseItemFieldsList, required: true, location_name: "fields"))
    SearchCasesResponseItem.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    SearchCasesResponseItem.struct_class = Types::SearchCasesResponseItem

    SearchCasesResponseItemFieldsList.member = Shapes::ShapeRef.new(shape: FieldValue)

    SearchRelatedItemsRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    SearchRelatedItemsRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    SearchRelatedItemsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: SearchRelatedItemsRequestMaxResultsInteger, location_name: "maxResults"))
    SearchRelatedItemsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchRelatedItemsRequest.add_member(:filters, Shapes::ShapeRef.new(shape: SearchRelatedItemsRequestFiltersList, location_name: "filters"))
    SearchRelatedItemsRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    SearchRelatedItemsRequest.struct_class = Types::SearchRelatedItemsRequest

    SearchRelatedItemsRequestFiltersList.member = Shapes::ShapeRef.new(shape: RelatedItemTypeFilter)

    SearchRelatedItemsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchRelatedItemsResponse.add_member(:related_items, Shapes::ShapeRef.new(shape: SearchRelatedItemsResponseRelatedItemsList, required: true, location_name: "relatedItems"))
    SearchRelatedItemsResponse.struct_class = Types::SearchRelatedItemsResponse

    SearchRelatedItemsResponseItem.add_member(:related_item_id, Shapes::ShapeRef.new(shape: RelatedItemId, required: true, location_name: "relatedItemId"))
    SearchRelatedItemsResponseItem.add_member(:type, Shapes::ShapeRef.new(shape: RelatedItemType, required: true, location_name: "type"))
    SearchRelatedItemsResponseItem.add_member(:association_time, Shapes::ShapeRef.new(shape: AssociationTime, required: true, location_name: "associationTime"))
    SearchRelatedItemsResponseItem.add_member(:content, Shapes::ShapeRef.new(shape: RelatedItemContent, required: true, location_name: "content"))
    SearchRelatedItemsResponseItem.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    SearchRelatedItemsResponseItem.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    SearchRelatedItemsResponseItem.struct_class = Types::SearchRelatedItemsResponseItem

    SearchRelatedItemsResponseRelatedItemsList.member = Shapes::ShapeRef.new(shape: SearchRelatedItemsResponseItem)

    Section.add_member(:field_group, Shapes::ShapeRef.new(shape: FieldGroup, location_name: "fieldGroup"))
    Section.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Section.add_member_subclass(:field_group, Types::Section::FieldGroup)
    Section.add_member_subclass(:unknown, Types::Section::Unknown)
    Section.struct_class = Types::Section

    SectionsList.member = Shapes::ShapeRef.new(shape: Section)

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SlaConfiguration.add_member(:name, Shapes::ShapeRef.new(shape: SlaName, required: true, location_name: "name"))
    SlaConfiguration.add_member(:type, Shapes::ShapeRef.new(shape: SlaType, required: true, location_name: "type"))
    SlaConfiguration.add_member(:status, Shapes::ShapeRef.new(shape: SlaStatus, required: true, location_name: "status"))
    SlaConfiguration.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, location_name: "fieldId"))
    SlaConfiguration.add_member(:target_field_values, Shapes::ShapeRef.new(shape: SlaFieldValueUnionList, location_name: "targetFieldValues"))
    SlaConfiguration.add_member(:target_time, Shapes::ShapeRef.new(shape: SlaTargetTime, required: true, location_name: "targetTime"))
    SlaConfiguration.add_member(:completion_time, Shapes::ShapeRef.new(shape: SlaCompletionTime, location_name: "completionTime"))
    SlaConfiguration.struct_class = Types::SlaConfiguration

    SlaContent.add_member(:sla_configuration, Shapes::ShapeRef.new(shape: SlaConfiguration, required: true, location_name: "slaConfiguration"))
    SlaContent.struct_class = Types::SlaContent

    SlaFieldValueUnionList.member = Shapes::ShapeRef.new(shape: FieldValueUnion)

    SlaFilter.add_member(:name, Shapes::ShapeRef.new(shape: SlaName, location_name: "name"))
    SlaFilter.add_member(:status, Shapes::ShapeRef.new(shape: SlaStatus, location_name: "status"))
    SlaFilter.struct_class = Types::SlaFilter

    SlaInputConfiguration.add_member(:name, Shapes::ShapeRef.new(shape: SlaName, required: true, location_name: "name"))
    SlaInputConfiguration.add_member(:type, Shapes::ShapeRef.new(shape: SlaType, required: true, location_name: "type"))
    SlaInputConfiguration.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, location_name: "fieldId"))
    SlaInputConfiguration.add_member(:field_name, Shapes::ShapeRef.new(shape: FieldName, location_name: "fieldName"))
    SlaInputConfiguration.add_member(:target_field_values, Shapes::ShapeRef.new(shape: SlaFieldValueUnionList, location_name: "targetFieldValues"))
    SlaInputConfiguration.add_member(:target_sla_minutes, Shapes::ShapeRef.new(shape: TargetSlaMinutes, required: true, location_name: "targetSlaMinutes"))
    SlaInputConfiguration.struct_class = Types::SlaInputConfiguration

    SlaInputContent.add_member(:sla_input_configuration, Shapes::ShapeRef.new(shape: SlaInputConfiguration, location_name: "slaInputConfiguration"))
    SlaInputContent.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SlaInputContent.add_member_subclass(:sla_input_configuration, Types::SlaInputContent::SlaInputConfiguration)
    SlaInputContent.add_member_subclass(:unknown, Types::SlaInputContent::Unknown)
    SlaInputContent.struct_class = Types::SlaInputContent

    SlaUpdateConfiguration.add_member(:target_sla_minutes, Shapes::ShapeRef.new(shape: TargetSlaMinutes, required: true, location_name: "targetSlaMinutes"))
    SlaUpdateConfiguration.struct_class = Types::SlaUpdateConfiguration

    SlaUpdateContent.add_member(:sla_update_configuration, Shapes::ShapeRef.new(shape: SlaUpdateConfiguration, location_name: "slaUpdateConfiguration"))
    SlaUpdateContent.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SlaUpdateContent.add_member_subclass(:sla_update_configuration, Types::SlaUpdateContent::SlaUpdateConfiguration)
    SlaUpdateContent.add_member_subclass(:unknown, Types::SlaUpdateContent::Unknown)
    SlaUpdateContent.struct_class = Types::SlaUpdateContent

    Sort.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location_name: "fieldId"))
    Sort.add_member(:sort_order, Shapes::ShapeRef.new(shape: Order, required: true, location_name: "sortOrder"))
    Sort.struct_class = Types::Sort

    StartMergeCasesRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    StartMergeCasesRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    StartMergeCasesRequest.add_member(:secondary_case_ids, Shapes::ShapeRef.new(shape: StartMergeCasesRequestSecondaryCaseIdsList, required: true, location_name: "secondaryCaseIds"))
    StartMergeCasesRequest.add_member(:fields_configuration, Shapes::ShapeRef.new(shape: FieldsConfigurationList, location_name: "fieldsConfiguration"))
    StartMergeCasesRequest.add_member(:related_items_configuration, Shapes::ShapeRef.new(shape: RelatedItemsConfiguration, location_name: "relatedItemsConfiguration"))
    StartMergeCasesRequest.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    StartMergeCasesRequest.struct_class = Types::StartMergeCasesRequest

    StartMergeCasesRequestSecondaryCaseIdsList.member = Shapes::ShapeRef.new(shape: CaseId)

    StartMergeCasesResponse.struct_class = Types::StartMergeCasesResponse

    TagFilter.add_member(:equal_to, Shapes::ShapeRef.new(shape: TagValue, location_name: "equalTo"))
    TagFilter.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TagFilter.add_member_subclass(:equal_to, Types::TagFilter::EqualTo)
    TagFilter.add_member_subclass(:unknown, Types::TagFilter::Unknown)
    TagFilter.struct_class = Types::TagFilter

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagPropagationConfiguration.add_member(:resource_type, Shapes::ShapeRef.new(shape: TagPropagationResourceType, required: true, location_name: "resourceType"))
    TagPropagationConfiguration.add_member(:tag_map, Shapes::ShapeRef.new(shape: TagPropagationConfigurationTagMapMap, required: true, location_name: "tagMap"))
    TagPropagationConfiguration.struct_class = Types::TagPropagationConfiguration

    TagPropagationConfigurationList.member = Shapes::ShapeRef.new(shape: TagPropagationConfiguration)

    TagPropagationConfigurationTagMapMap.key = Shapes::ShapeRef.new(shape: MutableTagKey)
    TagPropagationConfigurationTagMapMap.value = Shapes::ShapeRef.new(shape: TagValueString)

    TagResourceRequest.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "arn"))
    TagResourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, required: true, location_name: "tags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagValue.add_member(:key, Shapes::ShapeRef.new(shape: SearchTagKey, location_name: "key"))
    TagValue.add_member(:value, Shapes::ShapeRef.new(shape: TagValueString, location_name: "value"))
    TagValue.struct_class = Types::TagValue

    Tags.key = Shapes::ShapeRef.new(shape: String)
    Tags.value = Shapes::ShapeRef.new(shape: String)

    TemplateCaseRuleList.member = Shapes::ShapeRef.new(shape: TemplateRule)

    TemplateRule.add_member(:case_rule_id, Shapes::ShapeRef.new(shape: CaseRuleId, required: true, location_name: "caseRuleId"))
    TemplateRule.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, location_name: "fieldId"))
    TemplateRule.struct_class = Types::TemplateRule

    TemplateStatusFilters.member = Shapes::ShapeRef.new(shape: TemplateStatus)

    TemplateSummary.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location_name: "templateId"))
    TemplateSummary.add_member(:template_arn, Shapes::ShapeRef.new(shape: TemplateArn, required: true, location_name: "templateArn"))
    TemplateSummary.add_member(:name, Shapes::ShapeRef.new(shape: TemplateName, required: true, location_name: "name"))
    TemplateSummary.add_member(:status, Shapes::ShapeRef.new(shape: TemplateStatus, required: true, location_name: "status"))
    TemplateSummary.add_member(:tag_propagation_configurations, Shapes::ShapeRef.new(shape: TagPropagationConfigurationList, location_name: "tagPropagationConfigurations"))
    TemplateSummary.struct_class = Types::TemplateSummary

    TextAttributes.add_member(:is_multiline, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "isMultiline"))
    TextAttributes.struct_class = Types::TextAttributes

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UntagResourceRequest.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "arn"))
    UntagResourceRequest.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location: "querystring", location_name: "tagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UpdateCaseRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    UpdateCaseRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    UpdateCaseRequest.add_member(:fields, Shapes::ShapeRef.new(shape: UpdateCaseRequestFieldsList, location_name: "fields"))
    UpdateCaseRequest.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    UpdateCaseRequest.add_member(:customer_id, Shapes::ShapeRef.new(shape: CustomerProfileArn, location_name: "customerId"))
    UpdateCaseRequest.add_member(:title, Shapes::ShapeRef.new(shape: CaseTitle, location_name: "title"))
    UpdateCaseRequest.add_member(:status, Shapes::ShapeRef.new(shape: CaseStatus, location_name: "status"))
    UpdateCaseRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    UpdateCaseRequest.struct_class = Types::UpdateCaseRequest

    UpdateCaseRequestFieldsList.member = Shapes::ShapeRef.new(shape: FieldValue)

    UpdateCaseResponse.struct_class = Types::UpdateCaseResponse

    UpdateCaseRuleRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    UpdateCaseRuleRequest.add_member(:case_rule_id, Shapes::ShapeRef.new(shape: CaseRuleId, required: true, location: "uri", location_name: "caseRuleId"))
    UpdateCaseRuleRequest.add_member(:name, Shapes::ShapeRef.new(shape: CaseRuleName, location_name: "name"))
    UpdateCaseRuleRequest.add_member(:description, Shapes::ShapeRef.new(shape: CaseRuleDescription, location_name: "description"))
    UpdateCaseRuleRequest.add_member(:rule, Shapes::ShapeRef.new(shape: CaseRuleDetails, location_name: "rule"))
    UpdateCaseRuleRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    UpdateCaseRuleRequest.struct_class = Types::UpdateCaseRuleRequest

    UpdateCaseRuleResponse.struct_class = Types::UpdateCaseRuleResponse

    UpdateFieldRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    UpdateFieldRequest.add_member(:field_id, Shapes::ShapeRef.new(shape: FieldId, required: true, location: "uri", location_name: "fieldId"))
    UpdateFieldRequest.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, location_name: "name"))
    UpdateFieldRequest.add_member(:description, Shapes::ShapeRef.new(shape: FieldDescription, location_name: "description"))
    UpdateFieldRequest.add_member(:attributes, Shapes::ShapeRef.new(shape: FieldAttributes, location_name: "attributes"))
    UpdateFieldRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    UpdateFieldRequest.struct_class = Types::UpdateFieldRequest

    UpdateFieldResponse.struct_class = Types::UpdateFieldResponse

    UpdateLayoutRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    UpdateLayoutRequest.add_member(:layout_id, Shapes::ShapeRef.new(shape: LayoutId, required: true, location: "uri", location_name: "layoutId"))
    UpdateLayoutRequest.add_member(:name, Shapes::ShapeRef.new(shape: LayoutName, location_name: "name"))
    UpdateLayoutRequest.add_member(:content, Shapes::ShapeRef.new(shape: LayoutContent, location_name: "content"))
    UpdateLayoutRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    UpdateLayoutRequest.struct_class = Types::UpdateLayoutRequest

    UpdateLayoutResponse.struct_class = Types::UpdateLayoutResponse

    UpdateRelatedItemRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    UpdateRelatedItemRequest.add_member(:case_id, Shapes::ShapeRef.new(shape: CaseId, required: true, location: "uri", location_name: "caseId"))
    UpdateRelatedItemRequest.add_member(:related_item_id, Shapes::ShapeRef.new(shape: RelatedItemId, required: true, location: "uri", location_name: "relatedItemId"))
    UpdateRelatedItemRequest.add_member(:content, Shapes::ShapeRef.new(shape: RelatedItemUpdateContent, required: true, location_name: "content"))
    UpdateRelatedItemRequest.add_member(:performed_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "performedBy"))
    UpdateRelatedItemRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    UpdateRelatedItemRequest.struct_class = Types::UpdateRelatedItemRequest

    UpdateRelatedItemResponse.add_member(:related_item_id, Shapes::ShapeRef.new(shape: RelatedItemId, required: true, location_name: "relatedItemId"))
    UpdateRelatedItemResponse.add_member(:related_item_arn, Shapes::ShapeRef.new(shape: RelatedItemArn, required: true, location_name: "relatedItemArn"))
    UpdateRelatedItemResponse.add_member(:type, Shapes::ShapeRef.new(shape: RelatedItemType, required: true, location_name: "type"))
    UpdateRelatedItemResponse.add_member(:content, Shapes::ShapeRef.new(shape: RelatedItemContent, required: true, location_name: "content"))
    UpdateRelatedItemResponse.add_member(:association_time, Shapes::ShapeRef.new(shape: AssociationTime, required: true, location_name: "associationTime"))
    UpdateRelatedItemResponse.add_member(:tags, Shapes::ShapeRef.new(shape: Tags, location_name: "tags"))
    UpdateRelatedItemResponse.add_member(:last_updated_user, Shapes::ShapeRef.new(shape: UserUnion, location_name: "lastUpdatedUser"))
    UpdateRelatedItemResponse.add_member(:created_by, Shapes::ShapeRef.new(shape: UserUnion, location_name: "createdBy"))
    UpdateRelatedItemResponse.struct_class = Types::UpdateRelatedItemResponse

    UpdateTemplateRequest.add_member(:domain_id, Shapes::ShapeRef.new(shape: DomainId, required: true, location: "uri", location_name: "domainId"))
    UpdateTemplateRequest.add_member(:template_id, Shapes::ShapeRef.new(shape: TemplateId, required: true, location: "uri", location_name: "templateId"))
    UpdateTemplateRequest.add_member(:name, Shapes::ShapeRef.new(shape: TemplateName, location_name: "name"))
    UpdateTemplateRequest.add_member(:description, Shapes::ShapeRef.new(shape: TemplateDescription, location_name: "description"))
    UpdateTemplateRequest.add_member(:layout_configuration, Shapes::ShapeRef.new(shape: LayoutConfiguration, location_name: "layoutConfiguration"))
    UpdateTemplateRequest.add_member(:required_fields, Shapes::ShapeRef.new(shape: RequiredFieldList, location_name: "requiredFields"))
    UpdateTemplateRequest.add_member(:status, Shapes::ShapeRef.new(shape: TemplateStatus, location_name: "status"))
    UpdateTemplateRequest.add_member(:rules, Shapes::ShapeRef.new(shape: TemplateCaseRuleList, location_name: "rules"))
    UpdateTemplateRequest.add_member(:tag_propagation_configurations, Shapes::ShapeRef.new(shape: TagPropagationConfigurationList, location_name: "tagPropagationConfigurations"))
    UpdateTemplateRequest.add_member(:identifier_type, Shapes::ShapeRef.new(shape: IdentifierType, location: "querystring", location_name: "identifierType"))
    UpdateTemplateRequest.struct_class = Types::UpdateTemplateRequest

    UpdateTemplateResponse.struct_class = Types::UpdateTemplateResponse

    UserUnion.add_member(:user_arn, Shapes::ShapeRef.new(shape: UserArn, location_name: "userArn"))
    UserUnion.add_member(:custom_entity, Shapes::ShapeRef.new(shape: CustomEntity, location_name: "customEntity"))
    UserUnion.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    UserUnion.add_member_subclass(:user_arn, Types::UserUnion::UserArn)
    UserUnion.add_member_subclass(:custom_entity, Types::UserUnion::CustomEntity)
    UserUnion.add_member_subclass(:unknown, Types::UserUnion::Unknown)
    UserUnion.struct_class = Types::UserUnion

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.struct_class = Types::ValidationException

    ValuesList.member = Shapes::ShapeRef.new(shape: Value)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2022-10-03"

      api.metadata = {
        "apiVersion" => "2022-10-03",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "cases",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceAbbreviation" => "ConnectCases",
        "serviceFullName" => "Amazon Connect Cases",
        "serviceId" => "ConnectCases",
        "signatureVersion" => "v4",
        "signingName" => "cases",
        "uid" => "connectcases-2022-10-03",
      }

      api.add_operation(:batch_create_related_item, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchCreateRelatedItem"
        o.http_method = "POST"
        o.http_request_uri = "/cases:batchCreateRelatedItem"
        o.input = Shapes::ShapeRef.new(shape: BatchCreateRelatedItemRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchCreateRelatedItemResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:batch_get_case_rule, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetCaseRule"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/rules-batch"
        o.input = Shapes::ShapeRef.new(shape: BatchGetCaseRuleRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchGetCaseRuleResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:batch_get_field, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetField"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/fields-batch"
        o.input = Shapes::ShapeRef.new(shape: BatchGetFieldRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchGetFieldResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:batch_put_field_options, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchPutFieldOptions"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/fields/{fieldId}/options"
        o.input = Shapes::ShapeRef.new(shape: BatchPutFieldOptionsRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchPutFieldOptionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:batch_update_case, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchUpdateCase"
        o.http_method = "PUT"
        o.http_request_uri = "/cases:batchUpdateCase"
        o.input = Shapes::ShapeRef.new(shape: BatchUpdateCaseRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchUpdateCaseResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_case, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCase"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases"
        o.input = Shapes::ShapeRef.new(shape: CreateCaseRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCaseResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_case_rule, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCaseRule"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/case-rules"
        o.input = Shapes::ShapeRef.new(shape: CreateCaseRuleRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCaseRuleResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_domain, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDomain"
        o.http_method = "POST"
        o.http_request_uri = "/domains"
        o.input = Shapes::ShapeRef.new(shape: CreateDomainRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateDomainResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_field, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateField"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/fields"
        o.input = Shapes::ShapeRef.new(shape: CreateFieldRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateFieldResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_layout, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateLayout"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/layouts"
        o.input = Shapes::ShapeRef.new(shape: CreateLayoutRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateLayoutResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_related_item, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateRelatedItem"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}/related-items/"
        o.input = Shapes::ShapeRef.new(shape: CreateRelatedItemRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateRelatedItemResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:create_template, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateTemplate"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/templates"
        o.input = Shapes::ShapeRef.new(shape: CreateTemplateRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateTemplateResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:delete_case, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCase"
        o.http_method = "DELETE"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteCaseRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCaseResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_case_rule, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCaseRule"
        o.http_method = "DELETE"
        o.http_request_uri = "/domains/{domainId}/case-rules/{caseRuleId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteCaseRuleRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCaseRuleResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_domain, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDomain"
        o.http_method = "DELETE"
        o.http_request_uri = "/domains/{domainId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteDomainRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteDomainResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_field, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteField"
        o.http_method = "DELETE"
        o.http_request_uri = "/domains/{domainId}/fields/{fieldId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteFieldRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteFieldResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:delete_layout, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteLayout"
        o.http_method = "DELETE"
        o.http_request_uri = "/domains/{domainId}/layouts/{layoutId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteLayoutRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteLayoutResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_related_item, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteRelatedItem"
        o.http_method = "DELETE"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}/related-items/{relatedItemId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteRelatedItemRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteRelatedItemResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_template, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteTemplate"
        o.http_method = "DELETE"
        o.http_request_uri = "/domains/{domainId}/templates/{templateId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteTemplateRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteTemplateResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:get_case, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCase"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}"
        o.input = Shapes::ShapeRef.new(shape: GetCaseRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCaseResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_case_audit_events, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCaseAuditEvents"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}/audit-history"
        o.input = Shapes::ShapeRef.new(shape: GetCaseAuditEventsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCaseAuditEventsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_case_event_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCaseEventConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/case-event-configuration"
        o.input = Shapes::ShapeRef.new(shape: GetCaseEventConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCaseEventConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_domain, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDomain"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}"
        o.input = Shapes::ShapeRef.new(shape: GetDomainRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDomainResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_layout, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLayout"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/layouts/{layoutId}"
        o.input = Shapes::ShapeRef.new(shape: GetLayoutRequest)
        o.output = Shapes::ShapeRef.new(shape: GetLayoutResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_merge_cases_status, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetMergeCasesStatus"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}/merge-status"
        o.input = Shapes::ShapeRef.new(shape: GetMergeCasesStatusRequest)
        o.output = Shapes::ShapeRef.new(shape: GetMergeCasesStatusResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_template, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTemplate"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/templates/{templateId}"
        o.input = Shapes::ShapeRef.new(shape: GetTemplateRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTemplateResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:list_case_rules, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCaseRules"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/rules-list/"
        o.input = Shapes::ShapeRef.new(shape: ListCaseRulesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCaseRulesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_cases_for_contact, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCasesForContact"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/list-cases-for-contact"
        o.input = Shapes::ShapeRef.new(shape: ListCasesForContactRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCasesForContactResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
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
        o.http_request_uri = "/domains-list"
        o.input = Shapes::ShapeRef.new(shape: ListDomainsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListDomainsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_field_options, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListFieldOptions"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/fields/{fieldId}/options-list"
        o.input = Shapes::ShapeRef.new(shape: ListFieldOptionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListFieldOptionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_fields, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListFields"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/fields-list"
        o.input = Shapes::ShapeRef.new(shape: ListFieldsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListFieldsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_layouts, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListLayouts"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/layouts-list"
        o.input = Shapes::ShapeRef.new(shape: ListLayoutsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListLayoutsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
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
        o.http_method = "GET"
        o.http_request_uri = "/tags/{arn}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:list_templates, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTemplates"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/templates-list"
        o.input = Shapes::ShapeRef.new(shape: ListTemplatesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTemplatesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:put_case_event_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutCaseEventConfiguration"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/case-event-configuration"
        o.input = Shapes::ShapeRef.new(shape: PutCaseEventConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: PutCaseEventConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:search_all_related_items, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchAllRelatedItems"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/related-items-search"
        o.input = Shapes::ShapeRef.new(shape: SearchAllRelatedItemsRequest)
        o.output = Shapes::ShapeRef.new(shape: SearchAllRelatedItemsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:search_cases, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchCases"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases-search"
        o.input = Shapes::ShapeRef.new(shape: SearchCasesRequest)
        o.output = Shapes::ShapeRef.new(shape: SearchCasesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:search_related_items, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchRelatedItems"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}/related-items-search"
        o.input = Shapes::ShapeRef.new(shape: SearchRelatedItemsRequest)
        o.output = Shapes::ShapeRef.new(shape: SearchRelatedItemsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:start_merge_cases, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartMergeCases"
        o.http_method = "POST"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}/merge"
        o.input = Shapes::ShapeRef.new(shape: StartMergeCasesRequest)
        o.output = Shapes::ShapeRef.new(shape: StartMergeCasesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{arn}"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "DELETE"
        o.http_request_uri = "/tags/{arn}"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_case, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateCase"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateCaseRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateCaseResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_case_rule, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateCaseRule"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/case-rules/{caseRuleId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateCaseRuleRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateCaseRuleResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:update_field, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateField"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/fields/{fieldId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateFieldRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateFieldResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_layout, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateLayout"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/layouts/{layoutId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateLayoutRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateLayoutResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:update_related_item, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateRelatedItem"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/cases/{caseId}/related-items/{relatedItemId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateRelatedItemRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateRelatedItemResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:update_template, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateTemplate"
        o.http_method = "PUT"
        o.http_request_uri = "/domains/{domainId}/templates/{templateId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateTemplateRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateTemplateResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)
    end

  end
end
