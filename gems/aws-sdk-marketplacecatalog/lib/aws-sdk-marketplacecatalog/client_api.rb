# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::MarketplaceCatalog
  # @api private
  module ClientApi

    include Seahorse::Model

    AMISecurityFilters = Shapes::StructureShape.new(name: 'AMISecurityFilters')
    AMISecuritySummary = Shapes::StructureShape.new(name: 'AMISecuritySummary')
    ARN = Shapes::StringShape.new(name: 'ARN')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AdditionalResource = Shapes::StructureShape.new(name: 'AdditionalResource')
    AdditionalResourceList = Shapes::ListShape.new(name: 'AdditionalResourceList')
    AdditionalResourcesAlternative = Shapes::StructureShape.new(name: 'AdditionalResourcesAlternative')
    AdditionalResourcesAlternativeList = Shapes::ListShape.new(name: 'AdditionalResourcesAlternativeList')
    AmiProductEntityIdFilter = Shapes::StructureShape.new(name: 'AmiProductEntityIdFilter')
    AmiProductEntityIdFilterValueList = Shapes::ListShape.new(name: 'AmiProductEntityIdFilterValueList')
    AmiProductEntityIdString = Shapes::StringShape.new(name: 'AmiProductEntityIdString')
    AmiProductFilters = Shapes::StructureShape.new(name: 'AmiProductFilters')
    AmiProductLastModifiedDateFilter = Shapes::StructureShape.new(name: 'AmiProductLastModifiedDateFilter')
    AmiProductLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'AmiProductLastModifiedDateFilterDateRange')
    AmiProductSort = Shapes::StructureShape.new(name: 'AmiProductSort')
    AmiProductSortBy = Shapes::StringShape.new(name: 'AmiProductSortBy')
    AmiProductSummary = Shapes::StructureShape.new(name: 'AmiProductSummary')
    AmiProductTitleFilter = Shapes::StructureShape.new(name: 'AmiProductTitleFilter')
    AmiProductTitleFilterValueList = Shapes::ListShape.new(name: 'AmiProductTitleFilterValueList')
    AmiProductTitleString = Shapes::StringShape.new(name: 'AmiProductTitleString')
    AmiProductVisibilityFilter = Shapes::StructureShape.new(name: 'AmiProductVisibilityFilter')
    AmiProductVisibilityFilterValueList = Shapes::ListShape.new(name: 'AmiProductVisibilityFilterValueList')
    AmiProductVisibilityString = Shapes::StringShape.new(name: 'AmiProductVisibilityString')
    AssessmentIdentifier = Shapes::StringShape.new(name: 'AssessmentIdentifier')
    AssessmentResult = Shapes::StringShape.new(name: 'AssessmentResult')
    AssessmentSummary = Shapes::StructureShape.new(name: 'AssessmentSummary')
    AssessmentSummaryList = Shapes::ListShape.new(name: 'AssessmentSummaryList')
    AssessmentTargetFilter = Shapes::StructureShape.new(name: 'AssessmentTargetFilter')
    AssessmentTargetSummary = Shapes::StructureShape.new(name: 'AssessmentTargetSummary')
    BatchDescribeEntitiesRequest = Shapes::StructureShape.new(name: 'BatchDescribeEntitiesRequest')
    BatchDescribeEntitiesResponse = Shapes::StructureShape.new(name: 'BatchDescribeEntitiesResponse')
    BatchDescribeErrorCodeString = Shapes::StringShape.new(name: 'BatchDescribeErrorCodeString')
    BatchDescribeErrorDetail = Shapes::StructureShape.new(name: 'BatchDescribeErrorDetail')
    BatchDescribeErrorMessageContent = Shapes::StringShape.new(name: 'BatchDescribeErrorMessageContent')
    CancelChangeSetRequest = Shapes::StructureShape.new(name: 'CancelChangeSetRequest')
    CancelChangeSetResponse = Shapes::StructureShape.new(name: 'CancelChangeSetResponse')
    CaseStudiesAlternative = Shapes::StructureShape.new(name: 'CaseStudiesAlternative')
    CaseStudiesAlternativeList = Shapes::ListShape.new(name: 'CaseStudiesAlternativeList')
    CaseStudyList = Shapes::ListShape.new(name: 'CaseStudyList')
    CaseStudyTitle = Shapes::StringShape.new(name: 'CaseStudyTitle')
    Catalog = Shapes::StringShape.new(name: 'Catalog')
    Change = Shapes::StructureShape.new(name: 'Change')
    ChangeName = Shapes::StringShape.new(name: 'ChangeName')
    ChangeSetDescription = Shapes::ListShape.new(name: 'ChangeSetDescription')
    ChangeSetName = Shapes::StringShape.new(name: 'ChangeSetName')
    ChangeSetSummaryList = Shapes::ListShape.new(name: 'ChangeSetSummaryList')
    ChangeSetSummaryListItem = Shapes::StructureShape.new(name: 'ChangeSetSummaryListItem')
    ChangeStatus = Shapes::StringShape.new(name: 'ChangeStatus')
    ChangeSummary = Shapes::StructureShape.new(name: 'ChangeSummary')
    ChangeType = Shapes::StringShape.new(name: 'ChangeType')
    CitationList = Shapes::ListShape.new(name: 'CitationList')
    CitationUrl = Shapes::StringShape.new(name: 'CitationUrl')
    ClientRequestToken = Shapes::StringShape.new(name: 'ClientRequestToken')
    ContainerProductEntityIdFilter = Shapes::StructureShape.new(name: 'ContainerProductEntityIdFilter')
    ContainerProductEntityIdFilterValueList = Shapes::ListShape.new(name: 'ContainerProductEntityIdFilterValueList')
    ContainerProductEntityIdString = Shapes::StringShape.new(name: 'ContainerProductEntityIdString')
    ContainerProductFilters = Shapes::StructureShape.new(name: 'ContainerProductFilters')
    ContainerProductLastModifiedDateFilter = Shapes::StructureShape.new(name: 'ContainerProductLastModifiedDateFilter')
    ContainerProductLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'ContainerProductLastModifiedDateFilterDateRange')
    ContainerProductSort = Shapes::StructureShape.new(name: 'ContainerProductSort')
    ContainerProductSortBy = Shapes::StringShape.new(name: 'ContainerProductSortBy')
    ContainerProductSummary = Shapes::StructureShape.new(name: 'ContainerProductSummary')
    ContainerProductTitleFilter = Shapes::StructureShape.new(name: 'ContainerProductTitleFilter')
    ContainerProductTitleFilterValueList = Shapes::ListShape.new(name: 'ContainerProductTitleFilterValueList')
    ContainerProductTitleString = Shapes::StringShape.new(name: 'ContainerProductTitleString')
    ContainerProductVisibilityFilter = Shapes::StructureShape.new(name: 'ContainerProductVisibilityFilter')
    ContainerProductVisibilityFilterValueList = Shapes::ListShape.new(name: 'ContainerProductVisibilityFilterValueList')
    ContainerProductVisibilityString = Shapes::StringShape.new(name: 'ContainerProductVisibilityString')
    ContainerSecurityFilters = Shapes::StructureShape.new(name: 'ContainerSecurityFilters')
    ContainerSecuritySummary = Shapes::StructureShape.new(name: 'ContainerSecuritySummary')
    ContentAlternatives = Shapes::UnionShape.new(name: 'ContentAlternatives')
    ContentRecommendation = Shapes::StructureShape.new(name: 'ContentRecommendation')
    ContentRecommendationStatus = Shapes::StringShape.new(name: 'ContentRecommendationStatus')
    ControlAssessment = Shapes::StructureShape.new(name: 'ControlAssessment')
    ControlAssessmentList = Shapes::ListShape.new(name: 'ControlAssessmentList')
    ControlAssessmentResult = Shapes::StringShape.new(name: 'ControlAssessmentResult')
    ControlError = Shapes::StructureShape.new(name: 'ControlError')
    ControlErrorList = Shapes::ListShape.new(name: 'ControlErrorList')
    ControlInput = Shapes::StructureShape.new(name: 'ControlInput')
    ControlInputList = Shapes::ListShape.new(name: 'ControlInputList')
    ControlSummary = Shapes::UnionShape.new(name: 'ControlSummary')
    DataProductEntityIdFilter = Shapes::StructureShape.new(name: 'DataProductEntityIdFilter')
    DataProductEntityIdFilterValueList = Shapes::ListShape.new(name: 'DataProductEntityIdFilterValueList')
    DataProductEntityIdString = Shapes::StringShape.new(name: 'DataProductEntityIdString')
    DataProductFilters = Shapes::StructureShape.new(name: 'DataProductFilters')
    DataProductLastModifiedDateFilter = Shapes::StructureShape.new(name: 'DataProductLastModifiedDateFilter')
    DataProductLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'DataProductLastModifiedDateFilterDateRange')
    DataProductSort = Shapes::StructureShape.new(name: 'DataProductSort')
    DataProductSortBy = Shapes::StringShape.new(name: 'DataProductSortBy')
    DataProductSummary = Shapes::StructureShape.new(name: 'DataProductSummary')
    DataProductTitleFilter = Shapes::StructureShape.new(name: 'DataProductTitleFilter')
    DataProductTitleFilterValueList = Shapes::ListShape.new(name: 'DataProductTitleFilterValueList')
    DataProductTitleString = Shapes::StringShape.new(name: 'DataProductTitleString')
    DataProductVisibilityFilter = Shapes::StructureShape.new(name: 'DataProductVisibilityFilter')
    DataProductVisibilityFilterValueList = Shapes::ListShape.new(name: 'DataProductVisibilityFilterValueList')
    DataProductVisibilityString = Shapes::StringShape.new(name: 'DataProductVisibilityString')
    DateTimeISO8601 = Shapes::StringShape.new(name: 'DateTimeISO8601')
    DeleteResourcePolicyRequest = Shapes::StructureShape.new(name: 'DeleteResourcePolicyRequest')
    DeleteResourcePolicyResponse = Shapes::StructureShape.new(name: 'DeleteResourcePolicyResponse')
    DescribeAssessmentMaxResultInteger = Shapes::IntegerShape.new(name: 'DescribeAssessmentMaxResultInteger')
    DescribeAssessmentRequest = Shapes::StructureShape.new(name: 'DescribeAssessmentRequest')
    DescribeAssessmentResponse = Shapes::StructureShape.new(name: 'DescribeAssessmentResponse')
    DescribeChangeSetRequest = Shapes::StructureShape.new(name: 'DescribeChangeSetRequest')
    DescribeChangeSetResponse = Shapes::StructureShape.new(name: 'DescribeChangeSetResponse')
    DescribeEntityRequest = Shapes::StructureShape.new(name: 'DescribeEntityRequest')
    DescribeEntityResponse = Shapes::StructureShape.new(name: 'DescribeEntityResponse')
    Entity = Shapes::StructureShape.new(name: 'Entity')
    EntityDetail = Shapes::StructureShape.new(name: 'EntityDetail')
    EntityDetails = Shapes::MapShape.new(name: 'EntityDetails')
    EntityId = Shapes::StringShape.new(name: 'EntityId')
    EntityIdList = Shapes::ListShape.new(name: 'EntityIdList')
    EntityNameString = Shapes::StringShape.new(name: 'EntityNameString')
    EntityRequest = Shapes::StructureShape.new(name: 'EntityRequest')
    EntityRequestList = Shapes::ListShape.new(name: 'EntityRequestList')
    EntityRevision = Shapes::StringShape.new(name: 'EntityRevision')
    EntitySummary = Shapes::StructureShape.new(name: 'EntitySummary')
    EntitySummaryList = Shapes::ListShape.new(name: 'EntitySummaryList')
    EntityType = Shapes::StringShape.new(name: 'EntityType')
    EntityTypeFilters = Shapes::UnionShape.new(name: 'EntityTypeFilters')
    EntityTypeSort = Shapes::UnionShape.new(name: 'EntityTypeSort')
    ErrorCode = Shapes::StringShape.new(name: 'ErrorCode')
    ErrorCodeString = Shapes::StringShape.new(name: 'ErrorCodeString')
    ErrorDetail = Shapes::StructureShape.new(name: 'ErrorDetail')
    ErrorDetailList = Shapes::ListShape.new(name: 'ErrorDetailList')
    ErrorMessage = Shapes::StringShape.new(name: 'ErrorMessage')
    ErrorScope = Shapes::StructureShape.new(name: 'ErrorScope')
    ErrorScopeList = Shapes::ListShape.new(name: 'ErrorScopeList')
    Errors = Shapes::MapShape.new(name: 'Errors')
    ExceptionMessageContent = Shapes::StringShape.new(name: 'ExceptionMessageContent')
    ExpressPrivateOfferConfigurationEntityIdFilter = Shapes::StructureShape.new(name: 'ExpressPrivateOfferConfigurationEntityIdFilter')
    ExpressPrivateOfferConfigurationEntityIdFilterValueList = Shapes::ListShape.new(name: 'ExpressPrivateOfferConfigurationEntityIdFilterValueList')
    ExpressPrivateOfferConfigurationEntityIdString = Shapes::StringShape.new(name: 'ExpressPrivateOfferConfigurationEntityIdString')
    ExpressPrivateOfferConfigurationFilters = Shapes::StructureShape.new(name: 'ExpressPrivateOfferConfigurationFilters')
    ExpressPrivateOfferConfigurationProductIdFilter = Shapes::StructureShape.new(name: 'ExpressPrivateOfferConfigurationProductIdFilter')
    ExpressPrivateOfferConfigurationProductIdFilterValueList = Shapes::ListShape.new(name: 'ExpressPrivateOfferConfigurationProductIdFilterValueList')
    ExpressPrivateOfferConfigurationProductIdString = Shapes::StringShape.new(name: 'ExpressPrivateOfferConfigurationProductIdString')
    ExpressPrivateOfferConfigurationSort = Shapes::StructureShape.new(name: 'ExpressPrivateOfferConfigurationSort')
    ExpressPrivateOfferConfigurationSortBy = Shapes::StringShape.new(name: 'ExpressPrivateOfferConfigurationSortBy')
    ExpressPrivateOfferConfigurationStateFilter = Shapes::StructureShape.new(name: 'ExpressPrivateOfferConfigurationStateFilter')
    ExpressPrivateOfferConfigurationStateFilterValueList = Shapes::ListShape.new(name: 'ExpressPrivateOfferConfigurationStateFilterValueList')
    ExpressPrivateOfferConfigurationStateString = Shapes::StringShape.new(name: 'ExpressPrivateOfferConfigurationStateString')
    ExpressPrivateOfferConfigurationSummary = Shapes::StructureShape.new(name: 'ExpressPrivateOfferConfigurationSummary')
    FailureCode = Shapes::StringShape.new(name: 'FailureCode')
    FeatureRecommendation = Shapes::StructureShape.new(name: 'FeatureRecommendation')
    FeatureRecommendationList = Shapes::ListShape.new(name: 'FeatureRecommendationList')
    FeatureRecommendations = Shapes::StructureShape.new(name: 'FeatureRecommendations')
    FieldName = Shapes::StringShape.new(name: 'FieldName')
    FieldText = Shapes::StringShape.new(name: 'FieldText')
    FieldTextItem = Shapes::StringShape.new(name: 'FieldTextItem')
    FieldTextList = Shapes::ListShape.new(name: 'FieldTextList')
    Filter = Shapes::StructureShape.new(name: 'Filter')
    FilterList = Shapes::ListShape.new(name: 'FilterList')
    FilterName = Shapes::StringShape.new(name: 'FilterName')
    FilterValueContent = Shapes::StringShape.new(name: 'FilterValueContent')
    FindingDescription = Shapes::StringShape.new(name: 'FindingDescription')
    FindingList = Shapes::ListShape.new(name: 'FindingList')
    FollowUpQuestion = Shapes::StructureShape.new(name: 'FollowUpQuestion')
    FollowUpQuestionJustification = Shapes::StringShape.new(name: 'FollowUpQuestionJustification')
    FollowUpQuestionList = Shapes::ListShape.new(name: 'FollowUpQuestionList')
    FollowUpQuestionText = Shapes::StringShape.new(name: 'FollowUpQuestionText')
    FrameworkFilters = Shapes::UnionShape.new(name: 'FrameworkFilters')
    FrameworkId = Shapes::StringShape.new(name: 'FrameworkId')
    FrameworkSummary = Shapes::UnionShape.new(name: 'FrameworkSummary')
    GetResourcePolicyRequest = Shapes::StructureShape.new(name: 'GetResourcePolicyRequest')
    GetResourcePolicyResponse = Shapes::StructureShape.new(name: 'GetResourcePolicyResponse')
    Identifier = Shapes::StringShape.new(name: 'Identifier')
    Intent = Shapes::StringShape.new(name: 'Intent')
    InternalServiceException = Shapes::StructureShape.new(name: 'InternalServiceException')
    Json = Shapes::StringShape.new(name: 'Json')
    JsonDocumentType = Shapes::DocumentShape.new(name: 'JsonDocumentType', document: true)
    ListAssessmentsMaxResultInteger = Shapes::IntegerShape.new(name: 'ListAssessmentsMaxResultInteger')
    ListAssessmentsRequest = Shapes::StructureShape.new(name: 'ListAssessmentsRequest')
    ListAssessmentsResponse = Shapes::StructureShape.new(name: 'ListAssessmentsResponse')
    ListChangeSetsMaxResultInteger = Shapes::IntegerShape.new(name: 'ListChangeSetsMaxResultInteger')
    ListChangeSetsRequest = Shapes::StructureShape.new(name: 'ListChangeSetsRequest')
    ListChangeSetsResponse = Shapes::StructureShape.new(name: 'ListChangeSetsResponse')
    ListEntitiesMaxResultInteger = Shapes::IntegerShape.new(name: 'ListEntitiesMaxResultInteger')
    ListEntitiesRequest = Shapes::StructureShape.new(name: 'ListEntitiesRequest')
    ListEntitiesResponse = Shapes::StructureShape.new(name: 'ListEntitiesResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    ListingCaseStudy = Shapes::StructureShape.new(name: 'ListingCaseStudy')
    ListingFinding = Shapes::StructureShape.new(name: 'ListingFinding')
    ListingFindingStatus = Shapes::StringShape.new(name: 'ListingFindingStatus')
    ListingQualitySummary = Shapes::StructureShape.new(name: 'ListingQualitySummary')
    ListingQualityTier = Shapes::StringShape.new(name: 'ListingQualityTier')
    ListingRecommendations = Shapes::UnionShape.new(name: 'ListingRecommendations')
    ListingRecommendationsSummary = Shapes::StructureShape.new(name: 'ListingRecommendationsSummary')
    ListingUseCase = Shapes::StructureShape.new(name: 'ListingUseCase')
    MachineLearningProductEntityIdFilter = Shapes::StructureShape.new(name: 'MachineLearningProductEntityIdFilter')
    MachineLearningProductEntityIdFilterValueList = Shapes::ListShape.new(name: 'MachineLearningProductEntityIdFilterValueList')
    MachineLearningProductEntityIdString = Shapes::StringShape.new(name: 'MachineLearningProductEntityIdString')
    MachineLearningProductFilters = Shapes::StructureShape.new(name: 'MachineLearningProductFilters')
    MachineLearningProductLastModifiedDateFilter = Shapes::StructureShape.new(name: 'MachineLearningProductLastModifiedDateFilter')
    MachineLearningProductLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'MachineLearningProductLastModifiedDateFilterDateRange')
    MachineLearningProductSort = Shapes::StructureShape.new(name: 'MachineLearningProductSort')
    MachineLearningProductSortBy = Shapes::StringShape.new(name: 'MachineLearningProductSortBy')
    MachineLearningProductSummary = Shapes::StructureShape.new(name: 'MachineLearningProductSummary')
    MachineLearningProductTitleFilter = Shapes::StructureShape.new(name: 'MachineLearningProductTitleFilter')
    MachineLearningProductTitleFilterValueList = Shapes::ListShape.new(name: 'MachineLearningProductTitleFilterValueList')
    MachineLearningProductTitleString = Shapes::StringShape.new(name: 'MachineLearningProductTitleString')
    MachineLearningProductVisibilityFilter = Shapes::StructureShape.new(name: 'MachineLearningProductVisibilityFilter')
    MachineLearningProductVisibilityFilterValueList = Shapes::ListShape.new(name: 'MachineLearningProductVisibilityFilterValueList')
    MachineLearningProductVisibilityString = Shapes::StringShape.new(name: 'MachineLearningProductVisibilityString')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    OfferAvailabilityEndDateFilter = Shapes::StructureShape.new(name: 'OfferAvailabilityEndDateFilter')
    OfferAvailabilityEndDateFilterDateRange = Shapes::StructureShape.new(name: 'OfferAvailabilityEndDateFilterDateRange')
    OfferBuyerAccountsFilter = Shapes::StructureShape.new(name: 'OfferBuyerAccountsFilter')
    OfferBuyerAccountsFilterWildcard = Shapes::StringShape.new(name: 'OfferBuyerAccountsFilterWildcard')
    OfferBuyerAccountsList = Shapes::ListShape.new(name: 'OfferBuyerAccountsList')
    OfferBuyerAccountsString = Shapes::StringShape.new(name: 'OfferBuyerAccountsString')
    OfferCreatedBySourceFilter = Shapes::StructureShape.new(name: 'OfferCreatedBySourceFilter')
    OfferCreatedBySourceFilterValueList = Shapes::ListShape.new(name: 'OfferCreatedBySourceFilterValueList')
    OfferCreatedBySourceString = Shapes::StringShape.new(name: 'OfferCreatedBySourceString')
    OfferEntityIdFilter = Shapes::StructureShape.new(name: 'OfferEntityIdFilter')
    OfferEntityIdFilterValueList = Shapes::ListShape.new(name: 'OfferEntityIdFilterValueList')
    OfferEntityIdString = Shapes::StringShape.new(name: 'OfferEntityIdString')
    OfferFilters = Shapes::StructureShape.new(name: 'OfferFilters')
    OfferLastModifiedDateFilter = Shapes::StructureShape.new(name: 'OfferLastModifiedDateFilter')
    OfferLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'OfferLastModifiedDateFilterDateRange')
    OfferNameFilter = Shapes::StructureShape.new(name: 'OfferNameFilter')
    OfferNameFilterValueList = Shapes::ListShape.new(name: 'OfferNameFilterValueList')
    OfferNameString = Shapes::StringShape.new(name: 'OfferNameString')
    OfferProductIdFilter = Shapes::StructureShape.new(name: 'OfferProductIdFilter')
    OfferProductIdFilterValueList = Shapes::ListShape.new(name: 'OfferProductIdFilterValueList')
    OfferProductIdString = Shapes::StringShape.new(name: 'OfferProductIdString')
    OfferReleaseDateFilter = Shapes::StructureShape.new(name: 'OfferReleaseDateFilter')
    OfferReleaseDateFilterDateRange = Shapes::StructureShape.new(name: 'OfferReleaseDateFilterDateRange')
    OfferResaleAuthorizationIdFilter = Shapes::StructureShape.new(name: 'OfferResaleAuthorizationIdFilter')
    OfferResaleAuthorizationIdFilterValueList = Shapes::ListShape.new(name: 'OfferResaleAuthorizationIdFilterValueList')
    OfferResaleAuthorizationIdString = Shapes::StringShape.new(name: 'OfferResaleAuthorizationIdString')
    OfferSetAssociatedOfferIdsFilter = Shapes::StructureShape.new(name: 'OfferSetAssociatedOfferIdsFilter')
    OfferSetAssociatedOfferIdsFilterValueList = Shapes::ListShape.new(name: 'OfferSetAssociatedOfferIdsFilterValueList')
    OfferSetAssociatedOfferIdsList = Shapes::ListShape.new(name: 'OfferSetAssociatedOfferIdsList')
    OfferSetAssociatedOfferIdsString = Shapes::StringShape.new(name: 'OfferSetAssociatedOfferIdsString')
    OfferSetEntityIdFilter = Shapes::StructureShape.new(name: 'OfferSetEntityIdFilter')
    OfferSetEntityIdFilterValueList = Shapes::ListShape.new(name: 'OfferSetEntityIdFilterValueList')
    OfferSetEntityIdString = Shapes::StringShape.new(name: 'OfferSetEntityIdString')
    OfferSetFilters = Shapes::StructureShape.new(name: 'OfferSetFilters')
    OfferSetIdFilter = Shapes::StructureShape.new(name: 'OfferSetIdFilter')
    OfferSetIdFilterValueList = Shapes::ListShape.new(name: 'OfferSetIdFilterValueList')
    OfferSetIdString = Shapes::StringShape.new(name: 'OfferSetIdString')
    OfferSetLastModifiedDateFilter = Shapes::StructureShape.new(name: 'OfferSetLastModifiedDateFilter')
    OfferSetLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'OfferSetLastModifiedDateFilterDateRange')
    OfferSetNameFilter = Shapes::StructureShape.new(name: 'OfferSetNameFilter')
    OfferSetNameFilterValueList = Shapes::ListShape.new(name: 'OfferSetNameFilterValueList')
    OfferSetNameString = Shapes::StringShape.new(name: 'OfferSetNameString')
    OfferSetReleaseDateFilter = Shapes::StructureShape.new(name: 'OfferSetReleaseDateFilter')
    OfferSetReleaseDateFilterDateRange = Shapes::StructureShape.new(name: 'OfferSetReleaseDateFilterDateRange')
    OfferSetSolutionIdFilter = Shapes::StructureShape.new(name: 'OfferSetSolutionIdFilter')
    OfferSetSolutionIdFilterValueList = Shapes::ListShape.new(name: 'OfferSetSolutionIdFilterValueList')
    OfferSetSolutionIdString = Shapes::StringShape.new(name: 'OfferSetSolutionIdString')
    OfferSetSort = Shapes::StructureShape.new(name: 'OfferSetSort')
    OfferSetSortBy = Shapes::StringShape.new(name: 'OfferSetSortBy')
    OfferSetStateFilter = Shapes::StructureShape.new(name: 'OfferSetStateFilter')
    OfferSetStateFilterValueList = Shapes::ListShape.new(name: 'OfferSetStateFilterValueList')
    OfferSetStateString = Shapes::StringShape.new(name: 'OfferSetStateString')
    OfferSetSummary = Shapes::StructureShape.new(name: 'OfferSetSummary')
    OfferSort = Shapes::StructureShape.new(name: 'OfferSort')
    OfferSortBy = Shapes::StringShape.new(name: 'OfferSortBy')
    OfferStateFilter = Shapes::StructureShape.new(name: 'OfferStateFilter')
    OfferStateFilterValueList = Shapes::ListShape.new(name: 'OfferStateFilterValueList')
    OfferStateString = Shapes::StringShape.new(name: 'OfferStateString')
    OfferSubsidiaryAuthorizationIdFilter = Shapes::StructureShape.new(name: 'OfferSubsidiaryAuthorizationIdFilter')
    OfferSubsidiaryAuthorizationIdFilterValueList = Shapes::ListShape.new(name: 'OfferSubsidiaryAuthorizationIdFilterValueList')
    OfferSubsidiaryAuthorizationIdString = Shapes::StringShape.new(name: 'OfferSubsidiaryAuthorizationIdString')
    OfferSummary = Shapes::StructureShape.new(name: 'OfferSummary')
    OfferTargetAgreementIdFilter = Shapes::StructureShape.new(name: 'OfferTargetAgreementIdFilter')
    OfferTargetAgreementIdFilterValueList = Shapes::ListShape.new(name: 'OfferTargetAgreementIdFilterValueList')
    OfferTargetAgreementIdString = Shapes::StringShape.new(name: 'OfferTargetAgreementIdString')
    OfferTargetAgreementIntentFilter = Shapes::StructureShape.new(name: 'OfferTargetAgreementIntentFilter')
    OfferTargetAgreementIntentFilterValueList = Shapes::ListShape.new(name: 'OfferTargetAgreementIntentFilterValueList')
    OfferTargetAgreementIntentString = Shapes::StringShape.new(name: 'OfferTargetAgreementIntentString')
    OfferTargetingFilter = Shapes::StructureShape.new(name: 'OfferTargetingFilter')
    OfferTargetingFilterValueList = Shapes::ListShape.new(name: 'OfferTargetingFilterValueList')
    OfferTargetingList = Shapes::ListShape.new(name: 'OfferTargetingList')
    OfferTargetingString = Shapes::StringShape.new(name: 'OfferTargetingString')
    OwnershipType = Shapes::StringShape.new(name: 'OwnershipType')
    PrincipalOfferAcceptanceStrategyFilter = Shapes::StructureShape.new(name: 'PrincipalOfferAcceptanceStrategyFilter')
    PrincipalOfferAcceptanceStrategyFilterValueList = Shapes::ListShape.new(name: 'PrincipalOfferAcceptanceStrategyFilterValueList')
    PrincipalOfferAcceptanceStrategyString = Shapes::StringShape.new(name: 'PrincipalOfferAcceptanceStrategyString')
    PrincipalOfferAvailabilityEndDateFilter = Shapes::StructureShape.new(name: 'PrincipalOfferAvailabilityEndDateFilter')
    PrincipalOfferAvailabilityEndDateFilterDateRange = Shapes::StructureShape.new(name: 'PrincipalOfferAvailabilityEndDateFilterDateRange')
    PrincipalOfferBuyerAccountsFilter = Shapes::StructureShape.new(name: 'PrincipalOfferBuyerAccountsFilter')
    PrincipalOfferBuyerAccountsFilterWildcard = Shapes::StringShape.new(name: 'PrincipalOfferBuyerAccountsFilterWildcard')
    PrincipalOfferBuyerAccountsList = Shapes::ListShape.new(name: 'PrincipalOfferBuyerAccountsList')
    PrincipalOfferBuyerAccountsString = Shapes::StringShape.new(name: 'PrincipalOfferBuyerAccountsString')
    PrincipalOfferEntityIdFilter = Shapes::StructureShape.new(name: 'PrincipalOfferEntityIdFilter')
    PrincipalOfferEntityIdFilterValueList = Shapes::ListShape.new(name: 'PrincipalOfferEntityIdFilterValueList')
    PrincipalOfferEntityIdString = Shapes::StringShape.new(name: 'PrincipalOfferEntityIdString')
    PrincipalOfferFilters = Shapes::StructureShape.new(name: 'PrincipalOfferFilters')
    PrincipalOfferLastModifiedDateFilter = Shapes::StructureShape.new(name: 'PrincipalOfferLastModifiedDateFilter')
    PrincipalOfferLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'PrincipalOfferLastModifiedDateFilterDateRange')
    PrincipalOfferNameFilter = Shapes::StructureShape.new(name: 'PrincipalOfferNameFilter')
    PrincipalOfferNameFilterValueList = Shapes::ListShape.new(name: 'PrincipalOfferNameFilterValueList')
    PrincipalOfferNameString = Shapes::StringShape.new(name: 'PrincipalOfferNameString')
    PrincipalOfferReleaseDateFilter = Shapes::StructureShape.new(name: 'PrincipalOfferReleaseDateFilter')
    PrincipalOfferReleaseDateFilterDateRange = Shapes::StructureShape.new(name: 'PrincipalOfferReleaseDateFilterDateRange')
    PrincipalOfferSort = Shapes::StructureShape.new(name: 'PrincipalOfferSort')
    PrincipalOfferSortBy = Shapes::StringShape.new(name: 'PrincipalOfferSortBy')
    PrincipalOfferStateFilter = Shapes::StructureShape.new(name: 'PrincipalOfferStateFilter')
    PrincipalOfferStateFilterValueList = Shapes::ListShape.new(name: 'PrincipalOfferStateFilterValueList')
    PrincipalOfferStateString = Shapes::StringShape.new(name: 'PrincipalOfferStateString')
    PrincipalOfferSummary = Shapes::StructureShape.new(name: 'PrincipalOfferSummary')
    PrincipalOfferTargetAgreementIdFilter = Shapes::StructureShape.new(name: 'PrincipalOfferTargetAgreementIdFilter')
    PrincipalOfferTargetAgreementIdFilterValueList = Shapes::ListShape.new(name: 'PrincipalOfferTargetAgreementIdFilterValueList')
    PrincipalOfferTargetAgreementIdString = Shapes::StringShape.new(name: 'PrincipalOfferTargetAgreementIdString')
    PrincipalOfferTargetAgreementIntentFilter = Shapes::StructureShape.new(name: 'PrincipalOfferTargetAgreementIntentFilter')
    PrincipalOfferTargetAgreementIntentFilterValueList = Shapes::ListShape.new(name: 'PrincipalOfferTargetAgreementIntentFilterValueList')
    PrincipalOfferTargetAgreementIntentString = Shapes::StringShape.new(name: 'PrincipalOfferTargetAgreementIntentString')
    ProductContentRecommendations = Shapes::StructureShape.new(name: 'ProductContentRecommendations')
    PutResourcePolicyRequest = Shapes::StructureShape.new(name: 'PutResourcePolicyRequest')
    PutResourcePolicyResponse = Shapes::StructureShape.new(name: 'PutResourcePolicyResponse')
    Rationale = Shapes::StringShape.new(name: 'Rationale')
    RecommendationCitation = Shapes::StructureShape.new(name: 'RecommendationCitation')
    RecommendationSeverity = Shapes::StringShape.new(name: 'RecommendationSeverity')
    RecommendedAction = Shapes::StringShape.new(name: 'RecommendedAction')
    RecommendedFeatureId = Shapes::StringShape.new(name: 'RecommendedFeatureId')
    RecommendedFeatureStatus = Shapes::StringShape.new(name: 'RecommendedFeatureStatus')
    RequestedChangeList = Shapes::ListShape.new(name: 'RequestedChangeList')
    ResaleAuthorizationAvailabilityEndDateFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationAvailabilityEndDateFilter')
    ResaleAuthorizationAvailabilityEndDateFilterDateRange = Shapes::StructureShape.new(name: 'ResaleAuthorizationAvailabilityEndDateFilterDateRange')
    ResaleAuthorizationAvailabilityEndDateFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationAvailabilityEndDateFilterValueList')
    ResaleAuthorizationCreatedDateFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationCreatedDateFilter')
    ResaleAuthorizationCreatedDateFilterDateRange = Shapes::StructureShape.new(name: 'ResaleAuthorizationCreatedDateFilterDateRange')
    ResaleAuthorizationCreatedDateFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationCreatedDateFilterValueList')
    ResaleAuthorizationEntityIdFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationEntityIdFilter')
    ResaleAuthorizationEntityIdFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationEntityIdFilterValueList')
    ResaleAuthorizationEntityIdString = Shapes::StringShape.new(name: 'ResaleAuthorizationEntityIdString')
    ResaleAuthorizationFilters = Shapes::StructureShape.new(name: 'ResaleAuthorizationFilters')
    ResaleAuthorizationIssuerAccountIdFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationIssuerAccountIdFilter')
    ResaleAuthorizationIssuerAccountIdFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationIssuerAccountIdFilterValueList')
    ResaleAuthorizationIssuerAccountIdString = Shapes::StringShape.new(name: 'ResaleAuthorizationIssuerAccountIdString')
    ResaleAuthorizationLastModifiedDateFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationLastModifiedDateFilter')
    ResaleAuthorizationLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'ResaleAuthorizationLastModifiedDateFilterDateRange')
    ResaleAuthorizationManufacturerAccountIdFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationManufacturerAccountIdFilter')
    ResaleAuthorizationManufacturerAccountIdFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationManufacturerAccountIdFilterValueList')
    ResaleAuthorizationManufacturerAccountIdFilterWildcard = Shapes::StringShape.new(name: 'ResaleAuthorizationManufacturerAccountIdFilterWildcard')
    ResaleAuthorizationManufacturerAccountIdString = Shapes::StringShape.new(name: 'ResaleAuthorizationManufacturerAccountIdString')
    ResaleAuthorizationManufacturerLegalNameFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationManufacturerLegalNameFilter')
    ResaleAuthorizationManufacturerLegalNameFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationManufacturerLegalNameFilterValueList')
    ResaleAuthorizationManufacturerLegalNameFilterWildcard = Shapes::StringShape.new(name: 'ResaleAuthorizationManufacturerLegalNameFilterWildcard')
    ResaleAuthorizationManufacturerLegalNameString = Shapes::StringShape.new(name: 'ResaleAuthorizationManufacturerLegalNameString')
    ResaleAuthorizationNameFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationNameFilter')
    ResaleAuthorizationNameFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationNameFilterValueList')
    ResaleAuthorizationNameFilterWildcard = Shapes::StringShape.new(name: 'ResaleAuthorizationNameFilterWildcard')
    ResaleAuthorizationNameString = Shapes::StringShape.new(name: 'ResaleAuthorizationNameString')
    ResaleAuthorizationOfferExtendedStatusFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationOfferExtendedStatusFilter')
    ResaleAuthorizationOfferExtendedStatusFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationOfferExtendedStatusFilterValueList')
    ResaleAuthorizationOfferExtendedStatusString = Shapes::StringShape.new(name: 'ResaleAuthorizationOfferExtendedStatusString')
    ResaleAuthorizationProductIdFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationProductIdFilter')
    ResaleAuthorizationProductIdFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationProductIdFilterValueList')
    ResaleAuthorizationProductIdFilterWildcard = Shapes::StringShape.new(name: 'ResaleAuthorizationProductIdFilterWildcard')
    ResaleAuthorizationProductIdString = Shapes::StringShape.new(name: 'ResaleAuthorizationProductIdString')
    ResaleAuthorizationProductNameFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationProductNameFilter')
    ResaleAuthorizationProductNameFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationProductNameFilterValueList')
    ResaleAuthorizationProductNameFilterWildcard = Shapes::StringShape.new(name: 'ResaleAuthorizationProductNameFilterWildcard')
    ResaleAuthorizationProductNameString = Shapes::StringShape.new(name: 'ResaleAuthorizationProductNameString')
    ResaleAuthorizationResellerAccountIDFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationResellerAccountIDFilter')
    ResaleAuthorizationResellerAccountIDFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationResellerAccountIDFilterValueList')
    ResaleAuthorizationResellerAccountIDFilterWildcard = Shapes::StringShape.new(name: 'ResaleAuthorizationResellerAccountIDFilterWildcard')
    ResaleAuthorizationResellerAccountIDString = Shapes::StringShape.new(name: 'ResaleAuthorizationResellerAccountIDString')
    ResaleAuthorizationResellerLegalNameFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationResellerLegalNameFilter')
    ResaleAuthorizationResellerLegalNameFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationResellerLegalNameFilterValueList')
    ResaleAuthorizationResellerLegalNameFilterWildcard = Shapes::StringShape.new(name: 'ResaleAuthorizationResellerLegalNameFilterWildcard')
    ResaleAuthorizationResellerLegalNameString = Shapes::StringShape.new(name: 'ResaleAuthorizationResellerLegalNameString')
    ResaleAuthorizationResellerRoleFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationResellerRoleFilter')
    ResaleAuthorizationResellerRoleFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationResellerRoleFilterValueList')
    ResaleAuthorizationResellerRoleString = Shapes::StringShape.new(name: 'ResaleAuthorizationResellerRoleString')
    ResaleAuthorizationSort = Shapes::StructureShape.new(name: 'ResaleAuthorizationSort')
    ResaleAuthorizationSortBy = Shapes::StringShape.new(name: 'ResaleAuthorizationSortBy')
    ResaleAuthorizationSourceAuthorizationFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationSourceAuthorizationFilter')
    ResaleAuthorizationSourceAuthorizationFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationSourceAuthorizationFilterValueList')
    ResaleAuthorizationSourceAuthorizationString = Shapes::StringShape.new(name: 'ResaleAuthorizationSourceAuthorizationString')
    ResaleAuthorizationStatusFilter = Shapes::StructureShape.new(name: 'ResaleAuthorizationStatusFilter')
    ResaleAuthorizationStatusFilterValueList = Shapes::ListShape.new(name: 'ResaleAuthorizationStatusFilterValueList')
    ResaleAuthorizationStatusString = Shapes::StringShape.new(name: 'ResaleAuthorizationStatusString')
    ResaleAuthorizationSummary = Shapes::StructureShape.new(name: 'ResaleAuthorizationSummary')
    ResourceARN = Shapes::StringShape.new(name: 'ResourceARN')
    ResourceId = Shapes::StringShape.new(name: 'ResourceId')
    ResourceIdList = Shapes::ListShape.new(name: 'ResourceIdList')
    ResourceInUseException = Shapes::StructureShape.new(name: 'ResourceInUseException')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceNotSupportedException = Shapes::StructureShape.new(name: 'ResourceNotSupportedException')
    ResourcePolicyJson = Shapes::StringShape.new(name: 'ResourcePolicyJson')
    ResourceText = Shapes::StringShape.new(name: 'ResourceText')
    ResourceType = Shapes::StringShape.new(name: 'ResourceType')
    ResourceUrl = Shapes::StringShape.new(name: 'ResourceUrl')
    SaaSProductEntityIdFilter = Shapes::StructureShape.new(name: 'SaaSProductEntityIdFilter')
    SaaSProductEntityIdFilterValueList = Shapes::ListShape.new(name: 'SaaSProductEntityIdFilterValueList')
    SaaSProductEntityIdString = Shapes::StringShape.new(name: 'SaaSProductEntityIdString')
    SaaSProductFilters = Shapes::StructureShape.new(name: 'SaaSProductFilters')
    SaaSProductLastModifiedDateFilter = Shapes::StructureShape.new(name: 'SaaSProductLastModifiedDateFilter')
    SaaSProductLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'SaaSProductLastModifiedDateFilterDateRange')
    SaaSProductSort = Shapes::StructureShape.new(name: 'SaaSProductSort')
    SaaSProductSortBy = Shapes::StringShape.new(name: 'SaaSProductSortBy')
    SaaSProductSummary = Shapes::StructureShape.new(name: 'SaaSProductSummary')
    SaaSProductTitleFilter = Shapes::StructureShape.new(name: 'SaaSProductTitleFilter')
    SaaSProductTitleFilterValueList = Shapes::ListShape.new(name: 'SaaSProductTitleFilterValueList')
    SaaSProductTitleString = Shapes::StringShape.new(name: 'SaaSProductTitleString')
    SaaSProductVisibilityFilter = Shapes::StructureShape.new(name: 'SaaSProductVisibilityFilter')
    SaaSProductVisibilityFilterValueList = Shapes::ListShape.new(name: 'SaaSProductVisibilityFilterValueList')
    SaaSProductVisibilityString = Shapes::StringShape.new(name: 'SaaSProductVisibilityString')
    ScopeName = Shapes::StringShape.new(name: 'ScopeName')
    ScopeValue = Shapes::StringShape.new(name: 'ScopeValue')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SolutionContentRecommendations = Shapes::StructureShape.new(name: 'SolutionContentRecommendations')
    Sort = Shapes::StructureShape.new(name: 'Sort')
    SortBy = Shapes::StringShape.new(name: 'SortBy')
    SortOrder = Shapes::StringShape.new(name: 'SortOrder')
    StartAssessmentRequest = Shapes::StructureShape.new(name: 'StartAssessmentRequest')
    StartAssessmentResponse = Shapes::StructureShape.new(name: 'StartAssessmentResponse')
    StartChangeSetRequest = Shapes::StructureShape.new(name: 'StartChangeSetRequest')
    StartChangeSetResponse = Shapes::StructureShape.new(name: 'StartChangeSetResponse')
    SubsidiaryAuthorizationCreatedDateFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationCreatedDateFilter')
    SubsidiaryAuthorizationCreatedDateFilterDateRange = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationCreatedDateFilterDateRange')
    SubsidiaryAuthorizationEntityIdFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationEntityIdFilter')
    SubsidiaryAuthorizationEntityIdFilterValueList = Shapes::ListShape.new(name: 'SubsidiaryAuthorizationEntityIdFilterValueList')
    SubsidiaryAuthorizationEntityIdString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationEntityIdString')
    SubsidiaryAuthorizationFilters = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationFilters')
    SubsidiaryAuthorizationLastModifiedDateFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationLastModifiedDateFilter')
    SubsidiaryAuthorizationLastModifiedDateFilterDateRange = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationLastModifiedDateFilterDateRange')
    SubsidiaryAuthorizationNameFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationNameFilter')
    SubsidiaryAuthorizationNameFilterValueList = Shapes::ListShape.new(name: 'SubsidiaryAuthorizationNameFilterValueList')
    SubsidiaryAuthorizationNameFilterWildcard = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationNameFilterWildcard')
    SubsidiaryAuthorizationNameString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationNameString')
    SubsidiaryAuthorizationResourceIdFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationResourceIdFilter')
    SubsidiaryAuthorizationResourceIdFilterValueList = Shapes::ListShape.new(name: 'SubsidiaryAuthorizationResourceIdFilterValueList')
    SubsidiaryAuthorizationResourceIdString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationResourceIdString')
    SubsidiaryAuthorizationResourceNameFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationResourceNameFilter')
    SubsidiaryAuthorizationResourceNameFilterValueList = Shapes::ListShape.new(name: 'SubsidiaryAuthorizationResourceNameFilterValueList')
    SubsidiaryAuthorizationResourceNameFilterWildcard = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationResourceNameFilterWildcard')
    SubsidiaryAuthorizationResourceNameString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationResourceNameString')
    SubsidiaryAuthorizationSort = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationSort')
    SubsidiaryAuthorizationSortBy = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationSortBy')
    SubsidiaryAuthorizationStatusFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationStatusFilter')
    SubsidiaryAuthorizationStatusFilterValueList = Shapes::ListShape.new(name: 'SubsidiaryAuthorizationStatusFilterValueList')
    SubsidiaryAuthorizationStatusString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationStatusString')
    SubsidiaryAuthorizationSubsidiaryAccountIdFilter = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationSubsidiaryAccountIdFilter')
    SubsidiaryAuthorizationSubsidiaryAccountIdFilterValueList = Shapes::ListShape.new(name: 'SubsidiaryAuthorizationSubsidiaryAccountIdFilterValueList')
    SubsidiaryAuthorizationSubsidiaryAccountIdString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationSubsidiaryAccountIdString')
    SubsidiaryAuthorizationSummary = Shapes::StructureShape.new(name: 'SubsidiaryAuthorizationSummary')
    SubsidiaryAuthorizationSummaryNameString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationSummaryNameString')
    SubsidiaryAuthorizationSummaryResourceIdString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationSummaryResourceIdString')
    SubsidiaryAuthorizationSummaryResourceNameString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationSummaryResourceNameString')
    SubsidiaryAuthorizationSummaryStatusString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationSummaryStatusString')
    SubsidiaryAuthorizationSummarySubsidiaryAccountIdString = Shapes::StringShape.new(name: 'SubsidiaryAuthorizationSummarySubsidiaryAccountIdString')
    Tag = Shapes::StructureShape.new(name: 'Tag')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagList = Shapes::ListShape.new(name: 'TagList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagResourceResponse = Shapes::StructureShape.new(name: 'TagResourceResponse')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TextAlternative = Shapes::StructureShape.new(name: 'TextAlternative')
    TextAlternativeList = Shapes::ListShape.new(name: 'TextAlternativeList')
    TextListAlternative = Shapes::StructureShape.new(name: 'TextListAlternative')
    TextListAlternativeList = Shapes::ListShape.new(name: 'TextListAlternativeList')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UntagResourceResponse = Shapes::StructureShape.new(name: 'UntagResourceResponse')
    UseCaseDetails = Shapes::StringShape.new(name: 'UseCaseDetails')
    UseCaseId = Shapes::StringShape.new(name: 'UseCaseId')
    UseCaseList = Shapes::ListShape.new(name: 'UseCaseList')
    UseCaseRank = Shapes::IntegerShape.new(name: 'UseCaseRank')
    UseCaseTaxonomyValue = Shapes::StringShape.new(name: 'UseCaseTaxonomyValue')
    UseCasesAlternative = Shapes::StructureShape.new(name: 'UseCasesAlternative')
    UseCasesAlternativeList = Shapes::ListShape.new(name: 'UseCasesAlternativeList')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionField = Shapes::StructureShape.new(name: 'ValidationExceptionField')
    ValidationExceptionFieldList = Shapes::ListShape.new(name: 'ValidationExceptionFieldList')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    ValueList = Shapes::ListShape.new(name: 'ValueList')
    VerificationSource = Shapes::StringShape.new(name: 'VerificationSource')
    VersionedFrameworkId = Shapes::StringShape.new(name: 'VersionedFrameworkId')
    VisibilityValue = Shapes::StringShape.new(name: 'VisibilityValue')

    AMISecurityFilters.add_member(:delivery_option_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "DeliveryOptionId"))
    AMISecurityFilters.struct_class = Types::AMISecurityFilters

    AMISecuritySummary.add_member(:delivery_option_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "DeliveryOptionId"))
    AMISecuritySummary.struct_class = Types::AMISecuritySummary

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AdditionalResource.add_member(:type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "Type"))
    AdditionalResource.add_member(:text, Shapes::ShapeRef.new(shape: ResourceText, required: true, location_name: "Text"))
    AdditionalResource.add_member(:url, Shapes::ShapeRef.new(shape: ResourceUrl, required: true, location_name: "Url"))
    AdditionalResource.struct_class = Types::AdditionalResource

    AdditionalResourceList.member = Shapes::ShapeRef.new(shape: AdditionalResource)

    AdditionalResourcesAlternative.add_member(:value, Shapes::ShapeRef.new(shape: AdditionalResourceList, required: true, location_name: "Value"))
    AdditionalResourcesAlternative.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    AdditionalResourcesAlternative.struct_class = Types::AdditionalResourcesAlternative

    AdditionalResourcesAlternativeList.member = Shapes::ShapeRef.new(shape: AdditionalResourcesAlternative)

    AmiProductEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: AmiProductEntityIdFilterValueList, location_name: "ValueList"))
    AmiProductEntityIdFilter.struct_class = Types::AmiProductEntityIdFilter

    AmiProductEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: AmiProductEntityIdString)

    AmiProductFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: AmiProductEntityIdFilter, location_name: "EntityId"))
    AmiProductFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: AmiProductLastModifiedDateFilter, location_name: "LastModifiedDate"))
    AmiProductFilters.add_member(:product_title, Shapes::ShapeRef.new(shape: AmiProductTitleFilter, location_name: "ProductTitle"))
    AmiProductFilters.add_member(:visibility, Shapes::ShapeRef.new(shape: AmiProductVisibilityFilter, location_name: "Visibility"))
    AmiProductFilters.struct_class = Types::AmiProductFilters

    AmiProductLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: AmiProductLastModifiedDateFilterDateRange, location_name: "DateRange"))
    AmiProductLastModifiedDateFilter.struct_class = Types::AmiProductLastModifiedDateFilter

    AmiProductLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    AmiProductLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    AmiProductLastModifiedDateFilterDateRange.struct_class = Types::AmiProductLastModifiedDateFilterDateRange

    AmiProductSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: AmiProductSortBy, location_name: "SortBy"))
    AmiProductSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    AmiProductSort.struct_class = Types::AmiProductSort

    AmiProductSummary.add_member(:product_title, Shapes::ShapeRef.new(shape: AmiProductTitleString, location_name: "ProductTitle"))
    AmiProductSummary.add_member(:visibility, Shapes::ShapeRef.new(shape: AmiProductVisibilityString, location_name: "Visibility"))
    AmiProductSummary.struct_class = Types::AmiProductSummary

    AmiProductTitleFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: AmiProductTitleFilterValueList, location_name: "ValueList"))
    AmiProductTitleFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: AmiProductTitleString, location_name: "WildCardValue"))
    AmiProductTitleFilter.struct_class = Types::AmiProductTitleFilter

    AmiProductTitleFilterValueList.member = Shapes::ShapeRef.new(shape: AmiProductTitleString)

    AmiProductVisibilityFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: AmiProductVisibilityFilterValueList, location_name: "ValueList"))
    AmiProductVisibilityFilter.struct_class = Types::AmiProductVisibilityFilter

    AmiProductVisibilityFilterValueList.member = Shapes::ShapeRef.new(shape: AmiProductVisibilityString)

    AssessmentSummary.add_member(:assessment_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "AssessmentArn"))
    AssessmentSummary.add_member(:assessment_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "AssessmentId"))
    AssessmentSummary.add_member(:framework_id, Shapes::ShapeRef.new(shape: VersionedFrameworkId, location_name: "FrameworkId"))
    AssessmentSummary.add_member(:assessment_target_summary, Shapes::ShapeRef.new(shape: AssessmentTargetSummary, location_name: "AssessmentTargetSummary"))
    AssessmentSummary.add_member(:framework_summary, Shapes::ShapeRef.new(shape: FrameworkSummary, location_name: "FrameworkSummary"))
    AssessmentSummary.add_member(:assessment_result, Shapes::ShapeRef.new(shape: AssessmentResult, location_name: "AssessmentResult"))
    AssessmentSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "CreatedAt"))
    AssessmentSummary.add_member(:expires_at, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "ExpiresAt"))
    AssessmentSummary.struct_class = Types::AssessmentSummary

    AssessmentSummaryList.member = Shapes::ShapeRef.new(shape: AssessmentSummary)

    AssessmentTargetFilter.add_member(:entity_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "EntityId"))
    AssessmentTargetFilter.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "ChangeSetId"))
    AssessmentTargetFilter.add_member(:entity_ids, Shapes::ShapeRef.new(shape: EntityIdList, location_name: "EntityIds"))
    AssessmentTargetFilter.struct_class = Types::AssessmentTargetFilter

    AssessmentTargetSummary.add_member(:entity_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "EntityId"))
    AssessmentTargetSummary.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "ChangeSetId"))
    AssessmentTargetSummary.struct_class = Types::AssessmentTargetSummary

    BatchDescribeEntitiesRequest.add_member(:entity_request_list, Shapes::ShapeRef.new(shape: EntityRequestList, required: true, location_name: "EntityRequestList"))
    BatchDescribeEntitiesRequest.struct_class = Types::BatchDescribeEntitiesRequest

    BatchDescribeEntitiesResponse.add_member(:entity_details, Shapes::ShapeRef.new(shape: EntityDetails, location_name: "EntityDetails"))
    BatchDescribeEntitiesResponse.add_member(:errors, Shapes::ShapeRef.new(shape: Errors, location_name: "Errors"))
    BatchDescribeEntitiesResponse.struct_class = Types::BatchDescribeEntitiesResponse

    BatchDescribeErrorDetail.add_member(:error_code, Shapes::ShapeRef.new(shape: BatchDescribeErrorCodeString, location_name: "ErrorCode"))
    BatchDescribeErrorDetail.add_member(:error_message, Shapes::ShapeRef.new(shape: BatchDescribeErrorMessageContent, location_name: "ErrorMessage"))
    BatchDescribeErrorDetail.struct_class = Types::BatchDescribeErrorDetail

    CancelChangeSetRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location: "querystring", location_name: "catalog"))
    CancelChangeSetRequest.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "querystring", location_name: "changeSetId"))
    CancelChangeSetRequest.struct_class = Types::CancelChangeSetRequest

    CancelChangeSetResponse.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "ChangeSetId"))
    CancelChangeSetResponse.add_member(:change_set_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "ChangeSetArn"))
    CancelChangeSetResponse.struct_class = Types::CancelChangeSetResponse

    CaseStudiesAlternative.add_member(:value, Shapes::ShapeRef.new(shape: CaseStudyList, required: true, location_name: "Value"))
    CaseStudiesAlternative.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    CaseStudiesAlternative.struct_class = Types::CaseStudiesAlternative

    CaseStudiesAlternativeList.member = Shapes::ShapeRef.new(shape: CaseStudiesAlternative)

    CaseStudyList.member = Shapes::ShapeRef.new(shape: ListingCaseStudy)

    Change.add_member(:change_type, Shapes::ShapeRef.new(shape: ChangeType, required: true, location_name: "ChangeType"))
    Change.add_member(:entity, Shapes::ShapeRef.new(shape: Entity, required: true, location_name: "Entity"))
    Change.add_member(:entity_tags, Shapes::ShapeRef.new(shape: TagList, location_name: "EntityTags"))
    Change.add_member(:details, Shapes::ShapeRef.new(shape: Json, location_name: "Details"))
    Change.add_member(:details_document, Shapes::ShapeRef.new(shape: JsonDocumentType, location_name: "DetailsDocument"))
    Change.add_member(:change_name, Shapes::ShapeRef.new(shape: ChangeName, location_name: "ChangeName"))
    Change.struct_class = Types::Change

    ChangeSetDescription.member = Shapes::ShapeRef.new(shape: ChangeSummary)

    ChangeSetSummaryList.member = Shapes::ShapeRef.new(shape: ChangeSetSummaryListItem)

    ChangeSetSummaryListItem.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "ChangeSetId"))
    ChangeSetSummaryListItem.add_member(:change_set_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "ChangeSetArn"))
    ChangeSetSummaryListItem.add_member(:change_set_name, Shapes::ShapeRef.new(shape: ChangeSetName, location_name: "ChangeSetName"))
    ChangeSetSummaryListItem.add_member(:start_time, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "StartTime"))
    ChangeSetSummaryListItem.add_member(:end_time, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "EndTime"))
    ChangeSetSummaryListItem.add_member(:status, Shapes::ShapeRef.new(shape: ChangeStatus, location_name: "Status"))
    ChangeSetSummaryListItem.add_member(:entity_id_list, Shapes::ShapeRef.new(shape: ResourceIdList, location_name: "EntityIdList"))
    ChangeSetSummaryListItem.add_member(:failure_code, Shapes::ShapeRef.new(shape: FailureCode, location_name: "FailureCode"))
    ChangeSetSummaryListItem.struct_class = Types::ChangeSetSummaryListItem

    ChangeSummary.add_member(:change_type, Shapes::ShapeRef.new(shape: ChangeType, location_name: "ChangeType"))
    ChangeSummary.add_member(:entity, Shapes::ShapeRef.new(shape: Entity, location_name: "Entity"))
    ChangeSummary.add_member(:details, Shapes::ShapeRef.new(shape: Json, location_name: "Details"))
    ChangeSummary.add_member(:details_document, Shapes::ShapeRef.new(shape: JsonDocumentType, location_name: "DetailsDocument"))
    ChangeSummary.add_member(:error_detail_list, Shapes::ShapeRef.new(shape: ErrorDetailList, location_name: "ErrorDetailList"))
    ChangeSummary.add_member(:change_name, Shapes::ShapeRef.new(shape: ChangeName, location_name: "ChangeName"))
    ChangeSummary.struct_class = Types::ChangeSummary

    CitationList.member = Shapes::ShapeRef.new(shape: RecommendationCitation)

    ContainerProductEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ContainerProductEntityIdFilterValueList, location_name: "ValueList"))
    ContainerProductEntityIdFilter.struct_class = Types::ContainerProductEntityIdFilter

    ContainerProductEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: ContainerProductEntityIdString)

    ContainerProductFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: ContainerProductEntityIdFilter, location_name: "EntityId"))
    ContainerProductFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: ContainerProductLastModifiedDateFilter, location_name: "LastModifiedDate"))
    ContainerProductFilters.add_member(:product_title, Shapes::ShapeRef.new(shape: ContainerProductTitleFilter, location_name: "ProductTitle"))
    ContainerProductFilters.add_member(:visibility, Shapes::ShapeRef.new(shape: ContainerProductVisibilityFilter, location_name: "Visibility"))
    ContainerProductFilters.struct_class = Types::ContainerProductFilters

    ContainerProductLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: ContainerProductLastModifiedDateFilterDateRange, location_name: "DateRange"))
    ContainerProductLastModifiedDateFilter.struct_class = Types::ContainerProductLastModifiedDateFilter

    ContainerProductLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    ContainerProductLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    ContainerProductLastModifiedDateFilterDateRange.struct_class = Types::ContainerProductLastModifiedDateFilterDateRange

    ContainerProductSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: ContainerProductSortBy, location_name: "SortBy"))
    ContainerProductSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    ContainerProductSort.struct_class = Types::ContainerProductSort

    ContainerProductSummary.add_member(:product_title, Shapes::ShapeRef.new(shape: ContainerProductTitleString, location_name: "ProductTitle"))
    ContainerProductSummary.add_member(:visibility, Shapes::ShapeRef.new(shape: ContainerProductVisibilityString, location_name: "Visibility"))
    ContainerProductSummary.struct_class = Types::ContainerProductSummary

    ContainerProductTitleFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ContainerProductTitleFilterValueList, location_name: "ValueList"))
    ContainerProductTitleFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ContainerProductTitleString, location_name: "WildCardValue"))
    ContainerProductTitleFilter.struct_class = Types::ContainerProductTitleFilter

    ContainerProductTitleFilterValueList.member = Shapes::ShapeRef.new(shape: ContainerProductTitleString)

    ContainerProductVisibilityFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ContainerProductVisibilityFilterValueList, location_name: "ValueList"))
    ContainerProductVisibilityFilter.struct_class = Types::ContainerProductVisibilityFilter

    ContainerProductVisibilityFilterValueList.member = Shapes::ShapeRef.new(shape: ContainerProductVisibilityString)

    ContainerSecurityFilters.add_member(:delivery_option_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "DeliveryOptionId"))
    ContainerSecurityFilters.struct_class = Types::ContainerSecurityFilters

    ContainerSecuritySummary.add_member(:delivery_option_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "DeliveryOptionId"))
    ContainerSecuritySummary.struct_class = Types::ContainerSecuritySummary

    ContentAlternatives.add_member(:text, Shapes::ShapeRef.new(shape: TextAlternativeList, location_name: "Text"))
    ContentAlternatives.add_member(:text_list, Shapes::ShapeRef.new(shape: TextListAlternativeList, location_name: "TextList"))
    ContentAlternatives.add_member(:additional_resources, Shapes::ShapeRef.new(shape: AdditionalResourcesAlternativeList, location_name: "AdditionalResources"))
    ContentAlternatives.add_member(:use_cases, Shapes::ShapeRef.new(shape: UseCasesAlternativeList, location_name: "UseCases"))
    ContentAlternatives.add_member(:case_studies, Shapes::ShapeRef.new(shape: CaseStudiesAlternativeList, location_name: "CaseStudies"))
    ContentAlternatives.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ContentAlternatives.add_member_subclass(:text, Types::ContentAlternatives::Text)
    ContentAlternatives.add_member_subclass(:text_list, Types::ContentAlternatives::TextList)
    ContentAlternatives.add_member_subclass(:additional_resources, Types::ContentAlternatives::AdditionalResources)
    ContentAlternatives.add_member_subclass(:use_cases, Types::ContentAlternatives::UseCases)
    ContentAlternatives.add_member_subclass(:case_studies, Types::ContentAlternatives::CaseStudies)
    ContentAlternatives.add_member_subclass(:unknown, Types::ContentAlternatives::Unknown)
    ContentAlternatives.struct_class = Types::ContentAlternatives

    ContentRecommendation.add_member(:status, Shapes::ShapeRef.new(shape: ContentRecommendationStatus, required: true, location_name: "Status"))
    ContentRecommendation.add_member(:alternatives, Shapes::ShapeRef.new(shape: ContentAlternatives, required: true, location_name: "Alternatives"))
    ContentRecommendation.add_member(:follow_up_questions, Shapes::ShapeRef.new(shape: FollowUpQuestionList, required: true, location_name: "FollowUpQuestions"))
    ContentRecommendation.add_member(:findings, Shapes::ShapeRef.new(shape: FindingList, required: true, location_name: "Findings"))
    ContentRecommendation.struct_class = Types::ContentRecommendation

    ControlAssessment.add_member(:control_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "ControlId"))
    ControlAssessment.add_member(:control_assessment_result, Shapes::ShapeRef.new(shape: ControlAssessmentResult, location_name: "ControlAssessmentResult"))
    ControlAssessment.add_member(:verification_source, Shapes::ShapeRef.new(shape: VerificationSource, location_name: "VerificationSource"))
    ControlAssessment.add_member(:errors, Shapes::ShapeRef.new(shape: ControlErrorList, location_name: "Errors"))
    ControlAssessment.add_member(:control_summary, Shapes::ShapeRef.new(shape: ControlSummary, location_name: "ControlSummary"))
    ControlAssessment.struct_class = Types::ControlAssessment

    ControlAssessmentList.member = Shapes::ShapeRef.new(shape: ControlAssessment)

    ControlError.add_member(:code, Shapes::ShapeRef.new(shape: ErrorCode, location_name: "Code"))
    ControlError.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    ControlError.add_member(:scope, Shapes::ShapeRef.new(shape: ErrorScopeList, location_name: "Scope"))
    ControlError.struct_class = Types::ControlError

    ControlErrorList.member = Shapes::ShapeRef.new(shape: ControlError)

    ControlInput.add_member(:control_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "ControlId"))
    ControlInput.add_member(:input, Shapes::ShapeRef.new(shape: JsonDocumentType, location_name: "Input"))
    ControlInput.struct_class = Types::ControlInput

    ControlInputList.member = Shapes::ShapeRef.new(shape: ControlInput)

    ControlSummary.add_member(:listing_recommendations, Shapes::ShapeRef.new(shape: ListingRecommendations, location_name: "ListingRecommendations"))
    ControlSummary.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ControlSummary.add_member_subclass(:listing_recommendations, Types::ControlSummary::ListingRecommendations)
    ControlSummary.add_member_subclass(:unknown, Types::ControlSummary::Unknown)
    ControlSummary.struct_class = Types::ControlSummary

    DataProductEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: DataProductEntityIdFilterValueList, location_name: "ValueList"))
    DataProductEntityIdFilter.struct_class = Types::DataProductEntityIdFilter

    DataProductEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: DataProductEntityIdString)

    DataProductFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: DataProductEntityIdFilter, location_name: "EntityId"))
    DataProductFilters.add_member(:product_title, Shapes::ShapeRef.new(shape: DataProductTitleFilter, location_name: "ProductTitle"))
    DataProductFilters.add_member(:visibility, Shapes::ShapeRef.new(shape: DataProductVisibilityFilter, location_name: "Visibility"))
    DataProductFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: DataProductLastModifiedDateFilter, location_name: "LastModifiedDate"))
    DataProductFilters.struct_class = Types::DataProductFilters

    DataProductLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: DataProductLastModifiedDateFilterDateRange, location_name: "DateRange"))
    DataProductLastModifiedDateFilter.struct_class = Types::DataProductLastModifiedDateFilter

    DataProductLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    DataProductLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    DataProductLastModifiedDateFilterDateRange.struct_class = Types::DataProductLastModifiedDateFilterDateRange

    DataProductSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: DataProductSortBy, location_name: "SortBy"))
    DataProductSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    DataProductSort.struct_class = Types::DataProductSort

    DataProductSummary.add_member(:product_title, Shapes::ShapeRef.new(shape: DataProductTitleString, location_name: "ProductTitle"))
    DataProductSummary.add_member(:visibility, Shapes::ShapeRef.new(shape: DataProductVisibilityString, location_name: "Visibility"))
    DataProductSummary.struct_class = Types::DataProductSummary

    DataProductTitleFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: DataProductTitleFilterValueList, location_name: "ValueList"))
    DataProductTitleFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: DataProductTitleString, location_name: "WildCardValue"))
    DataProductTitleFilter.struct_class = Types::DataProductTitleFilter

    DataProductTitleFilterValueList.member = Shapes::ShapeRef.new(shape: DataProductTitleString)

    DataProductVisibilityFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: DataProductVisibilityFilterValueList, location_name: "ValueList"))
    DataProductVisibilityFilter.struct_class = Types::DataProductVisibilityFilter

    DataProductVisibilityFilterValueList.member = Shapes::ShapeRef.new(shape: DataProductVisibilityString)

    DeleteResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceARN, required: true, location: "querystring", location_name: "resourceArn"))
    DeleteResourcePolicyRequest.struct_class = Types::DeleteResourcePolicyRequest

    DeleteResourcePolicyResponse.struct_class = Types::DeleteResourcePolicyResponse

    DescribeAssessmentRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "Catalog"))
    DescribeAssessmentRequest.add_member(:assessment_identifier, Shapes::ShapeRef.new(shape: AssessmentIdentifier, required: true, location_name: "AssessmentIdentifier"))
    DescribeAssessmentRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: DescribeAssessmentMaxResultInteger, location_name: "MaxResults"))
    DescribeAssessmentRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    DescribeAssessmentRequest.struct_class = Types::DescribeAssessmentRequest

    DescribeAssessmentResponse.add_member(:assessment_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "AssessmentArn"))
    DescribeAssessmentResponse.add_member(:assessment_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "AssessmentId"))
    DescribeAssessmentResponse.add_member(:framework_id, Shapes::ShapeRef.new(shape: VersionedFrameworkId, location_name: "FrameworkId"))
    DescribeAssessmentResponse.add_member(:assessment_target_summary, Shapes::ShapeRef.new(shape: AssessmentTargetSummary, location_name: "AssessmentTargetSummary"))
    DescribeAssessmentResponse.add_member(:framework_summary, Shapes::ShapeRef.new(shape: FrameworkSummary, location_name: "FrameworkSummary"))
    DescribeAssessmentResponse.add_member(:assessment_result, Shapes::ShapeRef.new(shape: AssessmentResult, location_name: "AssessmentResult"))
    DescribeAssessmentResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "CreatedAt"))
    DescribeAssessmentResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "ExpiresAt"))
    DescribeAssessmentResponse.add_member(:control_assessments, Shapes::ShapeRef.new(shape: ControlAssessmentList, location_name: "ControlAssessments"))
    DescribeAssessmentResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    DescribeAssessmentResponse.struct_class = Types::DescribeAssessmentResponse

    DescribeChangeSetRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location: "querystring", location_name: "catalog"))
    DescribeChangeSetRequest.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "querystring", location_name: "changeSetId"))
    DescribeChangeSetRequest.struct_class = Types::DescribeChangeSetRequest

    DescribeChangeSetResponse.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "ChangeSetId"))
    DescribeChangeSetResponse.add_member(:change_set_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "ChangeSetArn"))
    DescribeChangeSetResponse.add_member(:change_set_name, Shapes::ShapeRef.new(shape: ChangeSetName, location_name: "ChangeSetName"))
    DescribeChangeSetResponse.add_member(:intent, Shapes::ShapeRef.new(shape: Intent, location_name: "Intent"))
    DescribeChangeSetResponse.add_member(:start_time, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "StartTime"))
    DescribeChangeSetResponse.add_member(:end_time, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "EndTime"))
    DescribeChangeSetResponse.add_member(:status, Shapes::ShapeRef.new(shape: ChangeStatus, location_name: "Status"))
    DescribeChangeSetResponse.add_member(:failure_code, Shapes::ShapeRef.new(shape: FailureCode, location_name: "FailureCode"))
    DescribeChangeSetResponse.add_member(:failure_description, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "FailureDescription"))
    DescribeChangeSetResponse.add_member(:change_set, Shapes::ShapeRef.new(shape: ChangeSetDescription, location_name: "ChangeSet"))
    DescribeChangeSetResponse.struct_class = Types::DescribeChangeSetResponse

    DescribeEntityRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location: "querystring", location_name: "catalog"))
    DescribeEntityRequest.add_member(:entity_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "querystring", location_name: "entityId"))
    DescribeEntityRequest.struct_class = Types::DescribeEntityRequest

    DescribeEntityResponse.add_member(:entity_type, Shapes::ShapeRef.new(shape: EntityType, location_name: "EntityType"))
    DescribeEntityResponse.add_member(:entity_identifier, Shapes::ShapeRef.new(shape: Identifier, location_name: "EntityIdentifier"))
    DescribeEntityResponse.add_member(:entity_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "EntityArn"))
    DescribeEntityResponse.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "LastModifiedDate"))
    DescribeEntityResponse.add_member(:details, Shapes::ShapeRef.new(shape: Json, location_name: "Details"))
    DescribeEntityResponse.add_member(:details_document, Shapes::ShapeRef.new(shape: JsonDocumentType, location_name: "DetailsDocument"))
    DescribeEntityResponse.struct_class = Types::DescribeEntityResponse

    Entity.add_member(:type, Shapes::ShapeRef.new(shape: EntityType, required: true, location_name: "Type"))
    Entity.add_member(:identifier, Shapes::ShapeRef.new(shape: Identifier, location_name: "Identifier"))
    Entity.struct_class = Types::Entity

    EntityDetail.add_member(:entity_type, Shapes::ShapeRef.new(shape: EntityType, location_name: "EntityType"))
    EntityDetail.add_member(:entity_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "EntityArn"))
    EntityDetail.add_member(:entity_identifier, Shapes::ShapeRef.new(shape: Identifier, location_name: "EntityIdentifier"))
    EntityDetail.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "LastModifiedDate"))
    EntityDetail.add_member(:details_document, Shapes::ShapeRef.new(shape: JsonDocumentType, location_name: "DetailsDocument"))
    EntityDetail.struct_class = Types::EntityDetail

    EntityDetails.key = Shapes::ShapeRef.new(shape: EntityId)
    EntityDetails.value = Shapes::ShapeRef.new(shape: EntityDetail)

    EntityIdList.member = Shapes::ShapeRef.new(shape: ResourceId)

    EntityRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "Catalog"))
    EntityRequest.add_member(:entity_id, Shapes::ShapeRef.new(shape: EntityId, required: true, location_name: "EntityId"))
    EntityRequest.struct_class = Types::EntityRequest

    EntityRequestList.member = Shapes::ShapeRef.new(shape: EntityRequest)

    EntitySummary.add_member(:name, Shapes::ShapeRef.new(shape: EntityNameString, location_name: "Name"))
    EntitySummary.add_member(:entity_type, Shapes::ShapeRef.new(shape: EntityType, location_name: "EntityType"))
    EntitySummary.add_member(:entity_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "EntityId"))
    EntitySummary.add_member(:entity_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "EntityArn"))
    EntitySummary.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "LastModifiedDate"))
    EntitySummary.add_member(:visibility, Shapes::ShapeRef.new(shape: VisibilityValue, location_name: "Visibility"))
    EntitySummary.add_member(:ami_product_summary, Shapes::ShapeRef.new(shape: AmiProductSummary, location_name: "AmiProductSummary"))
    EntitySummary.add_member(:container_product_summary, Shapes::ShapeRef.new(shape: ContainerProductSummary, location_name: "ContainerProductSummary"))
    EntitySummary.add_member(:data_product_summary, Shapes::ShapeRef.new(shape: DataProductSummary, location_name: "DataProductSummary"))
    EntitySummary.add_member(:saa_s_product_summary, Shapes::ShapeRef.new(shape: SaaSProductSummary, location_name: "SaaSProductSummary"))
    EntitySummary.add_member(:offer_summary, Shapes::ShapeRef.new(shape: OfferSummary, location_name: "OfferSummary"))
    EntitySummary.add_member(:principal_offer_summary, Shapes::ShapeRef.new(shape: PrincipalOfferSummary, location_name: "PrincipalOfferSummary"))
    EntitySummary.add_member(:resale_authorization_summary, Shapes::ShapeRef.new(shape: ResaleAuthorizationSummary, location_name: "ResaleAuthorizationSummary"))
    EntitySummary.add_member(:machine_learning_product_summary, Shapes::ShapeRef.new(shape: MachineLearningProductSummary, location_name: "MachineLearningProductSummary"))
    EntitySummary.add_member(:offer_set_summary, Shapes::ShapeRef.new(shape: OfferSetSummary, location_name: "OfferSetSummary"))
    EntitySummary.add_member(:express_private_offer_configuration_summary, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationSummary, location_name: "ExpressPrivateOfferConfigurationSummary"))
    EntitySummary.add_member(:subsidiary_authorization_summary, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSummary, location_name: "SubsidiaryAuthorizationSummary"))
    EntitySummary.struct_class = Types::EntitySummary

    EntitySummaryList.member = Shapes::ShapeRef.new(shape: EntitySummary)

    EntityTypeFilters.add_member(:data_product_filters, Shapes::ShapeRef.new(shape: DataProductFilters, location_name: "DataProductFilters"))
    EntityTypeFilters.add_member(:saa_s_product_filters, Shapes::ShapeRef.new(shape: SaaSProductFilters, location_name: "SaaSProductFilters"))
    EntityTypeFilters.add_member(:ami_product_filters, Shapes::ShapeRef.new(shape: AmiProductFilters, location_name: "AmiProductFilters"))
    EntityTypeFilters.add_member(:offer_filters, Shapes::ShapeRef.new(shape: OfferFilters, location_name: "OfferFilters"))
    EntityTypeFilters.add_member(:principal_offer_filters, Shapes::ShapeRef.new(shape: PrincipalOfferFilters, location_name: "PrincipalOfferFilters"))
    EntityTypeFilters.add_member(:container_product_filters, Shapes::ShapeRef.new(shape: ContainerProductFilters, location_name: "ContainerProductFilters"))
    EntityTypeFilters.add_member(:resale_authorization_filters, Shapes::ShapeRef.new(shape: ResaleAuthorizationFilters, location_name: "ResaleAuthorizationFilters"))
    EntityTypeFilters.add_member(:machine_learning_product_filters, Shapes::ShapeRef.new(shape: MachineLearningProductFilters, location_name: "MachineLearningProductFilters"))
    EntityTypeFilters.add_member(:offer_set_filters, Shapes::ShapeRef.new(shape: OfferSetFilters, location_name: "OfferSetFilters"))
    EntityTypeFilters.add_member(:express_private_offer_configuration_filters, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationFilters, location_name: "ExpressPrivateOfferConfigurationFilters"))
    EntityTypeFilters.add_member(:subsidiary_authorization_filters, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationFilters, location_name: "SubsidiaryAuthorizationFilters"))
    EntityTypeFilters.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EntityTypeFilters.add_member_subclass(:data_product_filters, Types::EntityTypeFilters::DataProductFilters)
    EntityTypeFilters.add_member_subclass(:saa_s_product_filters, Types::EntityTypeFilters::SaaSProductFilters)
    EntityTypeFilters.add_member_subclass(:ami_product_filters, Types::EntityTypeFilters::AmiProductFilters)
    EntityTypeFilters.add_member_subclass(:offer_filters, Types::EntityTypeFilters::OfferFilters)
    EntityTypeFilters.add_member_subclass(:principal_offer_filters, Types::EntityTypeFilters::PrincipalOfferFilters)
    EntityTypeFilters.add_member_subclass(:container_product_filters, Types::EntityTypeFilters::ContainerProductFilters)
    EntityTypeFilters.add_member_subclass(:resale_authorization_filters, Types::EntityTypeFilters::ResaleAuthorizationFilters)
    EntityTypeFilters.add_member_subclass(:machine_learning_product_filters, Types::EntityTypeFilters::MachineLearningProductFilters)
    EntityTypeFilters.add_member_subclass(:offer_set_filters, Types::EntityTypeFilters::OfferSetFilters)
    EntityTypeFilters.add_member_subclass(:express_private_offer_configuration_filters, Types::EntityTypeFilters::ExpressPrivateOfferConfigurationFilters)
    EntityTypeFilters.add_member_subclass(:subsidiary_authorization_filters, Types::EntityTypeFilters::SubsidiaryAuthorizationFilters)
    EntityTypeFilters.add_member_subclass(:unknown, Types::EntityTypeFilters::Unknown)
    EntityTypeFilters.struct_class = Types::EntityTypeFilters

    EntityTypeSort.add_member(:data_product_sort, Shapes::ShapeRef.new(shape: DataProductSort, location_name: "DataProductSort"))
    EntityTypeSort.add_member(:saa_s_product_sort, Shapes::ShapeRef.new(shape: SaaSProductSort, location_name: "SaaSProductSort"))
    EntityTypeSort.add_member(:ami_product_sort, Shapes::ShapeRef.new(shape: AmiProductSort, location_name: "AmiProductSort"))
    EntityTypeSort.add_member(:offer_sort, Shapes::ShapeRef.new(shape: OfferSort, location_name: "OfferSort"))
    EntityTypeSort.add_member(:principal_offer_sort, Shapes::ShapeRef.new(shape: PrincipalOfferSort, location_name: "PrincipalOfferSort"))
    EntityTypeSort.add_member(:container_product_sort, Shapes::ShapeRef.new(shape: ContainerProductSort, location_name: "ContainerProductSort"))
    EntityTypeSort.add_member(:resale_authorization_sort, Shapes::ShapeRef.new(shape: ResaleAuthorizationSort, location_name: "ResaleAuthorizationSort"))
    EntityTypeSort.add_member(:machine_learning_product_sort, Shapes::ShapeRef.new(shape: MachineLearningProductSort, location_name: "MachineLearningProductSort"))
    EntityTypeSort.add_member(:offer_set_sort, Shapes::ShapeRef.new(shape: OfferSetSort, location_name: "OfferSetSort"))
    EntityTypeSort.add_member(:express_private_offer_configuration_sort, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationSort, location_name: "ExpressPrivateOfferConfigurationSort"))
    EntityTypeSort.add_member(:subsidiary_authorization_sort, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSort, location_name: "SubsidiaryAuthorizationSort"))
    EntityTypeSort.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EntityTypeSort.add_member_subclass(:data_product_sort, Types::EntityTypeSort::DataProductSort)
    EntityTypeSort.add_member_subclass(:saa_s_product_sort, Types::EntityTypeSort::SaaSProductSort)
    EntityTypeSort.add_member_subclass(:ami_product_sort, Types::EntityTypeSort::AmiProductSort)
    EntityTypeSort.add_member_subclass(:offer_sort, Types::EntityTypeSort::OfferSort)
    EntityTypeSort.add_member_subclass(:principal_offer_sort, Types::EntityTypeSort::PrincipalOfferSort)
    EntityTypeSort.add_member_subclass(:container_product_sort, Types::EntityTypeSort::ContainerProductSort)
    EntityTypeSort.add_member_subclass(:resale_authorization_sort, Types::EntityTypeSort::ResaleAuthorizationSort)
    EntityTypeSort.add_member_subclass(:machine_learning_product_sort, Types::EntityTypeSort::MachineLearningProductSort)
    EntityTypeSort.add_member_subclass(:offer_set_sort, Types::EntityTypeSort::OfferSetSort)
    EntityTypeSort.add_member_subclass(:express_private_offer_configuration_sort, Types::EntityTypeSort::ExpressPrivateOfferConfigurationSort)
    EntityTypeSort.add_member_subclass(:subsidiary_authorization_sort, Types::EntityTypeSort::SubsidiaryAuthorizationSort)
    EntityTypeSort.add_member_subclass(:unknown, Types::EntityTypeSort::Unknown)
    EntityTypeSort.struct_class = Types::EntityTypeSort

    ErrorDetail.add_member(:error_code, Shapes::ShapeRef.new(shape: ErrorCodeString, location_name: "ErrorCode"))
    ErrorDetail.add_member(:error_message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "ErrorMessage"))
    ErrorDetail.struct_class = Types::ErrorDetail

    ErrorDetailList.member = Shapes::ShapeRef.new(shape: ErrorDetail)

    ErrorScope.add_member(:name, Shapes::ShapeRef.new(shape: ScopeName, location_name: "Name"))
    ErrorScope.add_member(:value, Shapes::ShapeRef.new(shape: ScopeValue, location_name: "Value"))
    ErrorScope.struct_class = Types::ErrorScope

    ErrorScopeList.member = Shapes::ShapeRef.new(shape: ErrorScope)

    Errors.key = Shapes::ShapeRef.new(shape: EntityId)
    Errors.value = Shapes::ShapeRef.new(shape: BatchDescribeErrorDetail)

    ExpressPrivateOfferConfigurationEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationEntityIdFilterValueList, location_name: "ValueList"))
    ExpressPrivateOfferConfigurationEntityIdFilter.struct_class = Types::ExpressPrivateOfferConfigurationEntityIdFilter

    ExpressPrivateOfferConfigurationEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationEntityIdString)

    ExpressPrivateOfferConfigurationFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationEntityIdFilter, location_name: "EntityId"))
    ExpressPrivateOfferConfigurationFilters.add_member(:product_id, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationProductIdFilter, location_name: "ProductId"))
    ExpressPrivateOfferConfigurationFilters.add_member(:state, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationStateFilter, location_name: "State"))
    ExpressPrivateOfferConfigurationFilters.struct_class = Types::ExpressPrivateOfferConfigurationFilters

    ExpressPrivateOfferConfigurationProductIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationProductIdFilterValueList, location_name: "ValueList"))
    ExpressPrivateOfferConfigurationProductIdFilter.struct_class = Types::ExpressPrivateOfferConfigurationProductIdFilter

    ExpressPrivateOfferConfigurationProductIdFilterValueList.member = Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationProductIdString)

    ExpressPrivateOfferConfigurationSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationSortBy, location_name: "SortBy"))
    ExpressPrivateOfferConfigurationSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    ExpressPrivateOfferConfigurationSort.struct_class = Types::ExpressPrivateOfferConfigurationSort

    ExpressPrivateOfferConfigurationStateFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationStateFilterValueList, location_name: "ValueList"))
    ExpressPrivateOfferConfigurationStateFilter.struct_class = Types::ExpressPrivateOfferConfigurationStateFilter

    ExpressPrivateOfferConfigurationStateFilterValueList.member = Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationStateString)

    ExpressPrivateOfferConfigurationSummary.add_member(:product_id, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationProductIdString, location_name: "ProductId"))
    ExpressPrivateOfferConfigurationSummary.add_member(:state, Shapes::ShapeRef.new(shape: ExpressPrivateOfferConfigurationStateString, location_name: "State"))
    ExpressPrivateOfferConfigurationSummary.struct_class = Types::ExpressPrivateOfferConfigurationSummary

    FeatureRecommendation.add_member(:feature_id, Shapes::ShapeRef.new(shape: RecommendedFeatureId, required: true, location_name: "FeatureId"))
    FeatureRecommendation.add_member(:action, Shapes::ShapeRef.new(shape: RecommendedAction, required: true, location_name: "Action"))
    FeatureRecommendation.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    FeatureRecommendation.add_member(:severity, Shapes::ShapeRef.new(shape: RecommendationSeverity, required: true, location_name: "Severity"))
    FeatureRecommendation.add_member(:status, Shapes::ShapeRef.new(shape: RecommendedFeatureStatus, required: true, location_name: "Status"))
    FeatureRecommendation.struct_class = Types::FeatureRecommendation

    FeatureRecommendationList.member = Shapes::ShapeRef.new(shape: FeatureRecommendation)

    FeatureRecommendations.add_member(:recommendations, Shapes::ShapeRef.new(shape: FeatureRecommendationList, required: true, location_name: "Recommendations"))
    FeatureRecommendations.struct_class = Types::FeatureRecommendations

    FieldTextList.member = Shapes::ShapeRef.new(shape: FieldTextItem)

    Filter.add_member(:name, Shapes::ShapeRef.new(shape: FilterName, location_name: "Name"))
    Filter.add_member(:value_list, Shapes::ShapeRef.new(shape: ValueList, location_name: "ValueList"))
    Filter.struct_class = Types::Filter

    FilterList.member = Shapes::ShapeRef.new(shape: Filter)

    FindingList.member = Shapes::ShapeRef.new(shape: ListingFinding)

    FollowUpQuestion.add_member(:question, Shapes::ShapeRef.new(shape: FollowUpQuestionText, required: true, location_name: "Question"))
    FollowUpQuestion.add_member(:justification, Shapes::ShapeRef.new(shape: FollowUpQuestionJustification, required: true, location_name: "Justification"))
    FollowUpQuestion.struct_class = Types::FollowUpQuestion

    FollowUpQuestionList.member = Shapes::ShapeRef.new(shape: FollowUpQuestion)

    FrameworkFilters.add_member(:ami_security_filters, Shapes::ShapeRef.new(shape: AMISecurityFilters, location_name: "AMISecurityFilters"))
    FrameworkFilters.add_member(:container_security_filters, Shapes::ShapeRef.new(shape: ContainerSecurityFilters, location_name: "ContainerSecurityFilters"))
    FrameworkFilters.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FrameworkFilters.add_member_subclass(:ami_security_filters, Types::FrameworkFilters::AmiSecurityFilters)
    FrameworkFilters.add_member_subclass(:container_security_filters, Types::FrameworkFilters::ContainerSecurityFilters)
    FrameworkFilters.add_member_subclass(:unknown, Types::FrameworkFilters::Unknown)
    FrameworkFilters.struct_class = Types::FrameworkFilters

    FrameworkSummary.add_member(:ami_security_summary, Shapes::ShapeRef.new(shape: AMISecuritySummary, location_name: "AMISecuritySummary"))
    FrameworkSummary.add_member(:container_security_summary, Shapes::ShapeRef.new(shape: ContainerSecuritySummary, location_name: "ContainerSecuritySummary"))
    FrameworkSummary.add_member(:listing_quality_summary, Shapes::ShapeRef.new(shape: ListingQualitySummary, location_name: "ListingQualitySummary"))
    FrameworkSummary.add_member(:listing_recommendations_summary, Shapes::ShapeRef.new(shape: ListingRecommendationsSummary, location_name: "ListingRecommendationsSummary"))
    FrameworkSummary.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FrameworkSummary.add_member_subclass(:ami_security_summary, Types::FrameworkSummary::AmiSecuritySummary)
    FrameworkSummary.add_member_subclass(:container_security_summary, Types::FrameworkSummary::ContainerSecuritySummary)
    FrameworkSummary.add_member_subclass(:listing_quality_summary, Types::FrameworkSummary::ListingQualitySummary)
    FrameworkSummary.add_member_subclass(:listing_recommendations_summary, Types::FrameworkSummary::ListingRecommendationsSummary)
    FrameworkSummary.add_member_subclass(:unknown, Types::FrameworkSummary::Unknown)
    FrameworkSummary.struct_class = Types::FrameworkSummary

    GetResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceARN, required: true, location: "querystring", location_name: "resourceArn"))
    GetResourcePolicyRequest.struct_class = Types::GetResourcePolicyRequest

    GetResourcePolicyResponse.add_member(:policy, Shapes::ShapeRef.new(shape: ResourcePolicyJson, location_name: "Policy"))
    GetResourcePolicyResponse.struct_class = Types::GetResourcePolicyResponse

    InternalServiceException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    InternalServiceException.struct_class = Types::InternalServiceException

    ListAssessmentsRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "Catalog"))
    ListAssessmentsRequest.add_member(:framework_id, Shapes::ShapeRef.new(shape: FrameworkId, location_name: "FrameworkId"))
    ListAssessmentsRequest.add_member(:assessment_target_filter, Shapes::ShapeRef.new(shape: AssessmentTargetFilter, location_name: "AssessmentTargetFilter"))
    ListAssessmentsRequest.add_member(:framework_filters, Shapes::ShapeRef.new(shape: FrameworkFilters, location_name: "FrameworkFilters"))
    ListAssessmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAssessmentsMaxResultInteger, location_name: "MaxResults"))
    ListAssessmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAssessmentsRequest.struct_class = Types::ListAssessmentsRequest

    ListAssessmentsResponse.add_member(:assessment_summary_list, Shapes::ShapeRef.new(shape: AssessmentSummaryList, location_name: "AssessmentSummaryList"))
    ListAssessmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAssessmentsResponse.struct_class = Types::ListAssessmentsResponse

    ListChangeSetsRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "Catalog"))
    ListChangeSetsRequest.add_member(:filter_list, Shapes::ShapeRef.new(shape: FilterList, location_name: "FilterList"))
    ListChangeSetsRequest.add_member(:sort, Shapes::ShapeRef.new(shape: Sort, location_name: "Sort"))
    ListChangeSetsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListChangeSetsMaxResultInteger, location_name: "MaxResults"))
    ListChangeSetsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListChangeSetsRequest.struct_class = Types::ListChangeSetsRequest

    ListChangeSetsResponse.add_member(:change_set_summary_list, Shapes::ShapeRef.new(shape: ChangeSetSummaryList, location_name: "ChangeSetSummaryList"))
    ListChangeSetsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListChangeSetsResponse.struct_class = Types::ListChangeSetsResponse

    ListEntitiesRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "Catalog"))
    ListEntitiesRequest.add_member(:entity_type, Shapes::ShapeRef.new(shape: EntityType, required: true, location_name: "EntityType"))
    ListEntitiesRequest.add_member(:filter_list, Shapes::ShapeRef.new(shape: FilterList, location_name: "FilterList"))
    ListEntitiesRequest.add_member(:sort, Shapes::ShapeRef.new(shape: Sort, location_name: "Sort"))
    ListEntitiesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListEntitiesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListEntitiesMaxResultInteger, location_name: "MaxResults"))
    ListEntitiesRequest.add_member(:ownership_type, Shapes::ShapeRef.new(shape: OwnershipType, location_name: "OwnershipType"))
    ListEntitiesRequest.add_member(:entity_type_filters, Shapes::ShapeRef.new(shape: EntityTypeFilters, location_name: "EntityTypeFilters"))
    ListEntitiesRequest.add_member(:entity_type_sort, Shapes::ShapeRef.new(shape: EntityTypeSort, location_name: "EntityTypeSort"))
    ListEntitiesRequest.struct_class = Types::ListEntitiesRequest

    ListEntitiesResponse.add_member(:entity_summary_list, Shapes::ShapeRef.new(shape: EntitySummaryList, location_name: "EntitySummaryList"))
    ListEntitiesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListEntitiesResponse.struct_class = Types::ListEntitiesResponse

    ListTagsForResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceARN, required: true, location_name: "ResourceArn"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceARN, location_name: "ResourceArn"))
    ListTagsForResourceResponse.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    ListingCaseStudy.add_member(:id, Shapes::ShapeRef.new(shape: EntityId, required: true, location_name: "Id"))
    ListingCaseStudy.add_member(:title, Shapes::ShapeRef.new(shape: CaseStudyTitle, required: true, location_name: "Title"))
    ListingCaseStudy.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    ListingCaseStudy.struct_class = Types::ListingCaseStudy

    ListingFinding.add_member(:action, Shapes::ShapeRef.new(shape: RecommendedAction, required: true, location_name: "Action"))
    ListingFinding.add_member(:description, Shapes::ShapeRef.new(shape: FindingDescription, required: true, location_name: "Description"))
    ListingFinding.add_member(:severity, Shapes::ShapeRef.new(shape: RecommendationSeverity, required: true, location_name: "Severity"))
    ListingFinding.add_member(:status, Shapes::ShapeRef.new(shape: ListingFindingStatus, required: true, location_name: "Status"))
    ListingFinding.struct_class = Types::ListingFinding

    ListingQualitySummary.add_member(:tier, Shapes::ShapeRef.new(shape: ListingQualityTier, required: true, location_name: "Tier"))
    ListingQualitySummary.add_member(:entity_revision, Shapes::ShapeRef.new(shape: EntityRevision, location_name: "EntityRevision"))
    ListingQualitySummary.struct_class = Types::ListingQualitySummary

    ListingRecommendations.add_member(:product_content_recommendations, Shapes::ShapeRef.new(shape: ProductContentRecommendations, location_name: "ProductContentRecommendations"))
    ListingRecommendations.add_member(:solution_content_recommendations, Shapes::ShapeRef.new(shape: SolutionContentRecommendations, location_name: "SolutionContentRecommendations"))
    ListingRecommendations.add_member(:feature_recommendations, Shapes::ShapeRef.new(shape: FeatureRecommendations, location_name: "FeatureRecommendations"))
    ListingRecommendations.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ListingRecommendations.add_member_subclass(:product_content_recommendations, Types::ListingRecommendations::ProductContentRecommendations)
    ListingRecommendations.add_member_subclass(:solution_content_recommendations, Types::ListingRecommendations::SolutionContentRecommendations)
    ListingRecommendations.add_member_subclass(:feature_recommendations, Types::ListingRecommendations::FeatureRecommendations)
    ListingRecommendations.add_member_subclass(:unknown, Types::ListingRecommendations::Unknown)
    ListingRecommendations.struct_class = Types::ListingRecommendations

    ListingRecommendationsSummary.add_member(:tier, Shapes::ShapeRef.new(shape: ListingQualityTier, required: true, location_name: "Tier"))
    ListingRecommendationsSummary.add_member(:entity_revision, Shapes::ShapeRef.new(shape: EntityRevision, location_name: "EntityRevision"))
    ListingRecommendationsSummary.struct_class = Types::ListingRecommendationsSummary

    ListingUseCase.add_member(:id, Shapes::ShapeRef.new(shape: UseCaseId, required: true, location_name: "Id"))
    ListingUseCase.add_member(:rank, Shapes::ShapeRef.new(shape: UseCaseRank, required: true, location_name: "Rank"))
    ListingUseCase.add_member(:name, Shapes::ShapeRef.new(shape: UseCaseTaxonomyValue, required: true, location_name: "Name"))
    ListingUseCase.add_member(:group, Shapes::ShapeRef.new(shape: UseCaseTaxonomyValue, required: true, location_name: "Group"))
    ListingUseCase.add_member(:subgroup, Shapes::ShapeRef.new(shape: UseCaseTaxonomyValue, required: true, location_name: "Subgroup"))
    ListingUseCase.add_member(:use_case_details, Shapes::ShapeRef.new(shape: UseCaseDetails, location_name: "UseCaseDetails"))
    ListingUseCase.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    ListingUseCase.struct_class = Types::ListingUseCase

    MachineLearningProductEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: MachineLearningProductEntityIdFilterValueList, location_name: "ValueList"))
    MachineLearningProductEntityIdFilter.struct_class = Types::MachineLearningProductEntityIdFilter

    MachineLearningProductEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: MachineLearningProductEntityIdString)

    MachineLearningProductFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: MachineLearningProductEntityIdFilter, location_name: "EntityId"))
    MachineLearningProductFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: MachineLearningProductLastModifiedDateFilter, location_name: "LastModifiedDate"))
    MachineLearningProductFilters.add_member(:product_title, Shapes::ShapeRef.new(shape: MachineLearningProductTitleFilter, location_name: "ProductTitle"))
    MachineLearningProductFilters.add_member(:visibility, Shapes::ShapeRef.new(shape: MachineLearningProductVisibilityFilter, location_name: "Visibility"))
    MachineLearningProductFilters.struct_class = Types::MachineLearningProductFilters

    MachineLearningProductLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: MachineLearningProductLastModifiedDateFilterDateRange, location_name: "DateRange"))
    MachineLearningProductLastModifiedDateFilter.struct_class = Types::MachineLearningProductLastModifiedDateFilter

    MachineLearningProductLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    MachineLearningProductLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    MachineLearningProductLastModifiedDateFilterDateRange.struct_class = Types::MachineLearningProductLastModifiedDateFilterDateRange

    MachineLearningProductSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: MachineLearningProductSortBy, location_name: "SortBy"))
    MachineLearningProductSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    MachineLearningProductSort.struct_class = Types::MachineLearningProductSort

    MachineLearningProductSummary.add_member(:product_title, Shapes::ShapeRef.new(shape: MachineLearningProductTitleString, location_name: "ProductTitle"))
    MachineLearningProductSummary.add_member(:visibility, Shapes::ShapeRef.new(shape: MachineLearningProductVisibilityString, location_name: "Visibility"))
    MachineLearningProductSummary.struct_class = Types::MachineLearningProductSummary

    MachineLearningProductTitleFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: MachineLearningProductTitleFilterValueList, location_name: "ValueList"))
    MachineLearningProductTitleFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: MachineLearningProductTitleString, location_name: "WildCardValue"))
    MachineLearningProductTitleFilter.struct_class = Types::MachineLearningProductTitleFilter

    MachineLearningProductTitleFilterValueList.member = Shapes::ShapeRef.new(shape: MachineLearningProductTitleString)

    MachineLearningProductVisibilityFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: MachineLearningProductVisibilityFilterValueList, location_name: "ValueList"))
    MachineLearningProductVisibilityFilter.struct_class = Types::MachineLearningProductVisibilityFilter

    MachineLearningProductVisibilityFilterValueList.member = Shapes::ShapeRef.new(shape: MachineLearningProductVisibilityString)

    OfferAvailabilityEndDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: OfferAvailabilityEndDateFilterDateRange, location_name: "DateRange"))
    OfferAvailabilityEndDateFilter.struct_class = Types::OfferAvailabilityEndDateFilter

    OfferAvailabilityEndDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    OfferAvailabilityEndDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    OfferAvailabilityEndDateFilterDateRange.struct_class = Types::OfferAvailabilityEndDateFilterDateRange

    OfferBuyerAccountsFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: OfferBuyerAccountsFilterWildcard, location_name: "WildCardValue"))
    OfferBuyerAccountsFilter.struct_class = Types::OfferBuyerAccountsFilter

    OfferBuyerAccountsList.member = Shapes::ShapeRef.new(shape: OfferBuyerAccountsString)

    OfferCreatedBySourceFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferCreatedBySourceFilterValueList, location_name: "ValueList"))
    OfferCreatedBySourceFilter.struct_class = Types::OfferCreatedBySourceFilter

    OfferCreatedBySourceFilterValueList.member = Shapes::ShapeRef.new(shape: OfferCreatedBySourceString)

    OfferEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferEntityIdFilterValueList, location_name: "ValueList"))
    OfferEntityIdFilter.struct_class = Types::OfferEntityIdFilter

    OfferEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferEntityIdString)

    OfferFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: OfferEntityIdFilter, location_name: "EntityId"))
    OfferFilters.add_member(:name, Shapes::ShapeRef.new(shape: OfferNameFilter, location_name: "Name"))
    OfferFilters.add_member(:product_id, Shapes::ShapeRef.new(shape: OfferProductIdFilter, location_name: "ProductId"))
    OfferFilters.add_member(:resale_authorization_id, Shapes::ShapeRef.new(shape: OfferResaleAuthorizationIdFilter, location_name: "ResaleAuthorizationId"))
    OfferFilters.add_member(:subsidiary_authorization_id, Shapes::ShapeRef.new(shape: OfferSubsidiaryAuthorizationIdFilter, location_name: "SubsidiaryAuthorizationId"))
    OfferFilters.add_member(:release_date, Shapes::ShapeRef.new(shape: OfferReleaseDateFilter, location_name: "ReleaseDate"))
    OfferFilters.add_member(:availability_end_date, Shapes::ShapeRef.new(shape: OfferAvailabilityEndDateFilter, location_name: "AvailabilityEndDate"))
    OfferFilters.add_member(:buyer_accounts, Shapes::ShapeRef.new(shape: OfferBuyerAccountsFilter, location_name: "BuyerAccounts"))
    OfferFilters.add_member(:state, Shapes::ShapeRef.new(shape: OfferStateFilter, location_name: "State"))
    OfferFilters.add_member(:targeting, Shapes::ShapeRef.new(shape: OfferTargetingFilter, location_name: "Targeting"))
    OfferFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: OfferLastModifiedDateFilter, location_name: "LastModifiedDate"))
    OfferFilters.add_member(:offer_set_id, Shapes::ShapeRef.new(shape: OfferSetIdFilter, location_name: "OfferSetId"))
    OfferFilters.add_member(:target_agreement_id, Shapes::ShapeRef.new(shape: OfferTargetAgreementIdFilter, location_name: "TargetAgreementId"))
    OfferFilters.add_member(:target_agreement_intent, Shapes::ShapeRef.new(shape: OfferTargetAgreementIntentFilter, location_name: "TargetAgreementIntent"))
    OfferFilters.add_member(:created_by_source, Shapes::ShapeRef.new(shape: OfferCreatedBySourceFilter, location_name: "CreatedBySource"))
    OfferFilters.struct_class = Types::OfferFilters

    OfferLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: OfferLastModifiedDateFilterDateRange, location_name: "DateRange"))
    OfferLastModifiedDateFilter.struct_class = Types::OfferLastModifiedDateFilter

    OfferLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    OfferLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    OfferLastModifiedDateFilterDateRange.struct_class = Types::OfferLastModifiedDateFilterDateRange

    OfferNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferNameFilterValueList, location_name: "ValueList"))
    OfferNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: OfferNameString, location_name: "WildCardValue"))
    OfferNameFilter.struct_class = Types::OfferNameFilter

    OfferNameFilterValueList.member = Shapes::ShapeRef.new(shape: OfferNameString)

    OfferProductIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferProductIdFilterValueList, location_name: "ValueList"))
    OfferProductIdFilter.struct_class = Types::OfferProductIdFilter

    OfferProductIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferProductIdString)

    OfferReleaseDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: OfferReleaseDateFilterDateRange, location_name: "DateRange"))
    OfferReleaseDateFilter.struct_class = Types::OfferReleaseDateFilter

    OfferReleaseDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    OfferReleaseDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    OfferReleaseDateFilterDateRange.struct_class = Types::OfferReleaseDateFilterDateRange

    OfferResaleAuthorizationIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferResaleAuthorizationIdFilterValueList, location_name: "ValueList"))
    OfferResaleAuthorizationIdFilter.struct_class = Types::OfferResaleAuthorizationIdFilter

    OfferResaleAuthorizationIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferResaleAuthorizationIdString)

    OfferSetAssociatedOfferIdsFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferSetAssociatedOfferIdsFilterValueList, location_name: "ValueList"))
    OfferSetAssociatedOfferIdsFilter.struct_class = Types::OfferSetAssociatedOfferIdsFilter

    OfferSetAssociatedOfferIdsFilterValueList.member = Shapes::ShapeRef.new(shape: OfferSetAssociatedOfferIdsString)

    OfferSetAssociatedOfferIdsList.member = Shapes::ShapeRef.new(shape: OfferSetAssociatedOfferIdsString)

    OfferSetEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferSetEntityIdFilterValueList, location_name: "ValueList"))
    OfferSetEntityIdFilter.struct_class = Types::OfferSetEntityIdFilter

    OfferSetEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferSetEntityIdString)

    OfferSetFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: OfferSetEntityIdFilter, location_name: "EntityId"))
    OfferSetFilters.add_member(:name, Shapes::ShapeRef.new(shape: OfferSetNameFilter, location_name: "Name"))
    OfferSetFilters.add_member(:state, Shapes::ShapeRef.new(shape: OfferSetStateFilter, location_name: "State"))
    OfferSetFilters.add_member(:release_date, Shapes::ShapeRef.new(shape: OfferSetReleaseDateFilter, location_name: "ReleaseDate"))
    OfferSetFilters.add_member(:associated_offer_ids, Shapes::ShapeRef.new(shape: OfferSetAssociatedOfferIdsFilter, location_name: "AssociatedOfferIds"))
    OfferSetFilters.add_member(:solution_id, Shapes::ShapeRef.new(shape: OfferSetSolutionIdFilter, location_name: "SolutionId"))
    OfferSetFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: OfferSetLastModifiedDateFilter, location_name: "LastModifiedDate"))
    OfferSetFilters.struct_class = Types::OfferSetFilters

    OfferSetIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferSetIdFilterValueList, location_name: "ValueList"))
    OfferSetIdFilter.struct_class = Types::OfferSetIdFilter

    OfferSetIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferSetIdString)

    OfferSetLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: OfferSetLastModifiedDateFilterDateRange, location_name: "DateRange"))
    OfferSetLastModifiedDateFilter.struct_class = Types::OfferSetLastModifiedDateFilter

    OfferSetLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    OfferSetLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    OfferSetLastModifiedDateFilterDateRange.struct_class = Types::OfferSetLastModifiedDateFilterDateRange

    OfferSetNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferSetNameFilterValueList, location_name: "ValueList"))
    OfferSetNameFilter.struct_class = Types::OfferSetNameFilter

    OfferSetNameFilterValueList.member = Shapes::ShapeRef.new(shape: OfferSetNameString)

    OfferSetReleaseDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: OfferSetReleaseDateFilterDateRange, location_name: "DateRange"))
    OfferSetReleaseDateFilter.struct_class = Types::OfferSetReleaseDateFilter

    OfferSetReleaseDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    OfferSetReleaseDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    OfferSetReleaseDateFilterDateRange.struct_class = Types::OfferSetReleaseDateFilterDateRange

    OfferSetSolutionIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferSetSolutionIdFilterValueList, location_name: "ValueList"))
    OfferSetSolutionIdFilter.struct_class = Types::OfferSetSolutionIdFilter

    OfferSetSolutionIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferSetSolutionIdString)

    OfferSetSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: OfferSetSortBy, location_name: "SortBy"))
    OfferSetSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    OfferSetSort.struct_class = Types::OfferSetSort

    OfferSetStateFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferSetStateFilterValueList, location_name: "ValueList"))
    OfferSetStateFilter.struct_class = Types::OfferSetStateFilter

    OfferSetStateFilterValueList.member = Shapes::ShapeRef.new(shape: OfferSetStateString)

    OfferSetSummary.add_member(:name, Shapes::ShapeRef.new(shape: OfferSetNameString, location_name: "Name"))
    OfferSetSummary.add_member(:state, Shapes::ShapeRef.new(shape: OfferSetStateString, location_name: "State"))
    OfferSetSummary.add_member(:release_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "ReleaseDate"))
    OfferSetSummary.add_member(:associated_offer_ids, Shapes::ShapeRef.new(shape: OfferSetAssociatedOfferIdsList, location_name: "AssociatedOfferIds"))
    OfferSetSummary.add_member(:solution_id, Shapes::ShapeRef.new(shape: OfferSetSolutionIdString, location_name: "SolutionId"))
    OfferSetSummary.struct_class = Types::OfferSetSummary

    OfferSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: OfferSortBy, location_name: "SortBy"))
    OfferSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    OfferSort.struct_class = Types::OfferSort

    OfferStateFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferStateFilterValueList, location_name: "ValueList"))
    OfferStateFilter.struct_class = Types::OfferStateFilter

    OfferStateFilterValueList.member = Shapes::ShapeRef.new(shape: OfferStateString)

    OfferSubsidiaryAuthorizationIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferSubsidiaryAuthorizationIdFilterValueList, location_name: "ValueList"))
    OfferSubsidiaryAuthorizationIdFilter.struct_class = Types::OfferSubsidiaryAuthorizationIdFilter

    OfferSubsidiaryAuthorizationIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferSubsidiaryAuthorizationIdString)

    OfferSummary.add_member(:name, Shapes::ShapeRef.new(shape: OfferNameString, location_name: "Name"))
    OfferSummary.add_member(:product_id, Shapes::ShapeRef.new(shape: OfferProductIdString, location_name: "ProductId"))
    OfferSummary.add_member(:resale_authorization_id, Shapes::ShapeRef.new(shape: OfferResaleAuthorizationIdString, location_name: "ResaleAuthorizationId"))
    OfferSummary.add_member(:subsidiary_authorization_id, Shapes::ShapeRef.new(shape: OfferSubsidiaryAuthorizationIdString, location_name: "SubsidiaryAuthorizationId"))
    OfferSummary.add_member(:release_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "ReleaseDate"))
    OfferSummary.add_member(:availability_end_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AvailabilityEndDate"))
    OfferSummary.add_member(:buyer_accounts, Shapes::ShapeRef.new(shape: OfferBuyerAccountsList, location_name: "BuyerAccounts"))
    OfferSummary.add_member(:state, Shapes::ShapeRef.new(shape: OfferStateString, location_name: "State"))
    OfferSummary.add_member(:targeting, Shapes::ShapeRef.new(shape: OfferTargetingList, location_name: "Targeting"))
    OfferSummary.add_member(:offer_set_id, Shapes::ShapeRef.new(shape: OfferSetIdString, location_name: "OfferSetId"))
    OfferSummary.add_member(:target_agreement_id, Shapes::ShapeRef.new(shape: OfferTargetAgreementIdString, location_name: "TargetAgreementId"))
    OfferSummary.add_member(:target_agreement_intent, Shapes::ShapeRef.new(shape: OfferTargetAgreementIntentString, location_name: "TargetAgreementIntent"))
    OfferSummary.add_member(:created_by_source, Shapes::ShapeRef.new(shape: OfferCreatedBySourceString, location_name: "CreatedBySource"))
    OfferSummary.struct_class = Types::OfferSummary

    OfferTargetAgreementIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferTargetAgreementIdFilterValueList, location_name: "ValueList"))
    OfferTargetAgreementIdFilter.struct_class = Types::OfferTargetAgreementIdFilter

    OfferTargetAgreementIdFilterValueList.member = Shapes::ShapeRef.new(shape: OfferTargetAgreementIdString)

    OfferTargetAgreementIntentFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferTargetAgreementIntentFilterValueList, location_name: "ValueList"))
    OfferTargetAgreementIntentFilter.struct_class = Types::OfferTargetAgreementIntentFilter

    OfferTargetAgreementIntentFilterValueList.member = Shapes::ShapeRef.new(shape: OfferTargetAgreementIntentString)

    OfferTargetingFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: OfferTargetingFilterValueList, location_name: "ValueList"))
    OfferTargetingFilter.struct_class = Types::OfferTargetingFilter

    OfferTargetingFilterValueList.member = Shapes::ShapeRef.new(shape: OfferTargetingString)

    OfferTargetingList.member = Shapes::ShapeRef.new(shape: OfferTargetingString)

    PrincipalOfferAcceptanceStrategyFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: PrincipalOfferAcceptanceStrategyFilterValueList, location_name: "ValueList"))
    PrincipalOfferAcceptanceStrategyFilter.struct_class = Types::PrincipalOfferAcceptanceStrategyFilter

    PrincipalOfferAcceptanceStrategyFilterValueList.member = Shapes::ShapeRef.new(shape: PrincipalOfferAcceptanceStrategyString)

    PrincipalOfferAvailabilityEndDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: PrincipalOfferAvailabilityEndDateFilterDateRange, location_name: "DateRange"))
    PrincipalOfferAvailabilityEndDateFilter.struct_class = Types::PrincipalOfferAvailabilityEndDateFilter

    PrincipalOfferAvailabilityEndDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    PrincipalOfferAvailabilityEndDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    PrincipalOfferAvailabilityEndDateFilterDateRange.struct_class = Types::PrincipalOfferAvailabilityEndDateFilterDateRange

    PrincipalOfferBuyerAccountsFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: PrincipalOfferBuyerAccountsFilterWildcard, location_name: "WildCardValue"))
    PrincipalOfferBuyerAccountsFilter.struct_class = Types::PrincipalOfferBuyerAccountsFilter

    PrincipalOfferBuyerAccountsList.member = Shapes::ShapeRef.new(shape: PrincipalOfferBuyerAccountsString)

    PrincipalOfferEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: PrincipalOfferEntityIdFilterValueList, location_name: "ValueList"))
    PrincipalOfferEntityIdFilter.struct_class = Types::PrincipalOfferEntityIdFilter

    PrincipalOfferEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: PrincipalOfferEntityIdString)

    PrincipalOfferFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: PrincipalOfferEntityIdFilter, location_name: "EntityId"))
    PrincipalOfferFilters.add_member(:name, Shapes::ShapeRef.new(shape: PrincipalOfferNameFilter, location_name: "Name"))
    PrincipalOfferFilters.add_member(:release_date, Shapes::ShapeRef.new(shape: PrincipalOfferReleaseDateFilter, location_name: "ReleaseDate"))
    PrincipalOfferFilters.add_member(:availability_end_date, Shapes::ShapeRef.new(shape: PrincipalOfferAvailabilityEndDateFilter, location_name: "AvailabilityEndDate"))
    PrincipalOfferFilters.add_member(:buyer_accounts, Shapes::ShapeRef.new(shape: PrincipalOfferBuyerAccountsFilter, location_name: "BuyerAccounts"))
    PrincipalOfferFilters.add_member(:state, Shapes::ShapeRef.new(shape: PrincipalOfferStateFilter, location_name: "State"))
    PrincipalOfferFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: PrincipalOfferLastModifiedDateFilter, location_name: "LastModifiedDate"))
    PrincipalOfferFilters.add_member(:target_agreement_id, Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIdFilter, location_name: "TargetAgreementId"))
    PrincipalOfferFilters.add_member(:target_agreement_intent, Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIntentFilter, location_name: "TargetAgreementIntent"))
    PrincipalOfferFilters.add_member(:acceptance_strategy, Shapes::ShapeRef.new(shape: PrincipalOfferAcceptanceStrategyFilter, location_name: "AcceptanceStrategy"))
    PrincipalOfferFilters.struct_class = Types::PrincipalOfferFilters

    PrincipalOfferLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: PrincipalOfferLastModifiedDateFilterDateRange, location_name: "DateRange"))
    PrincipalOfferLastModifiedDateFilter.struct_class = Types::PrincipalOfferLastModifiedDateFilter

    PrincipalOfferLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    PrincipalOfferLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    PrincipalOfferLastModifiedDateFilterDateRange.struct_class = Types::PrincipalOfferLastModifiedDateFilterDateRange

    PrincipalOfferNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: PrincipalOfferNameFilterValueList, location_name: "ValueList"))
    PrincipalOfferNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: PrincipalOfferNameString, location_name: "WildCardValue"))
    PrincipalOfferNameFilter.struct_class = Types::PrincipalOfferNameFilter

    PrincipalOfferNameFilterValueList.member = Shapes::ShapeRef.new(shape: PrincipalOfferNameString)

    PrincipalOfferReleaseDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: PrincipalOfferReleaseDateFilterDateRange, location_name: "DateRange"))
    PrincipalOfferReleaseDateFilter.struct_class = Types::PrincipalOfferReleaseDateFilter

    PrincipalOfferReleaseDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    PrincipalOfferReleaseDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    PrincipalOfferReleaseDateFilterDateRange.struct_class = Types::PrincipalOfferReleaseDateFilterDateRange

    PrincipalOfferSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: PrincipalOfferSortBy, location_name: "SortBy"))
    PrincipalOfferSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    PrincipalOfferSort.struct_class = Types::PrincipalOfferSort

    PrincipalOfferStateFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: PrincipalOfferStateFilterValueList, location_name: "ValueList"))
    PrincipalOfferStateFilter.struct_class = Types::PrincipalOfferStateFilter

    PrincipalOfferStateFilterValueList.member = Shapes::ShapeRef.new(shape: PrincipalOfferStateString)

    PrincipalOfferSummary.add_member(:name, Shapes::ShapeRef.new(shape: PrincipalOfferNameString, location_name: "Name"))
    PrincipalOfferSummary.add_member(:release_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "ReleaseDate"))
    PrincipalOfferSummary.add_member(:availability_end_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AvailabilityEndDate"))
    PrincipalOfferSummary.add_member(:buyer_accounts, Shapes::ShapeRef.new(shape: PrincipalOfferBuyerAccountsList, location_name: "BuyerAccounts"))
    PrincipalOfferSummary.add_member(:state, Shapes::ShapeRef.new(shape: PrincipalOfferStateString, location_name: "State"))
    PrincipalOfferSummary.add_member(:target_agreement_id, Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIdString, location_name: "TargetAgreementId"))
    PrincipalOfferSummary.add_member(:target_agreement_intent, Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIntentString, location_name: "TargetAgreementIntent"))
    PrincipalOfferSummary.add_member(:acceptance_strategy, Shapes::ShapeRef.new(shape: PrincipalOfferAcceptanceStrategyString, location_name: "AcceptanceStrategy"))
    PrincipalOfferSummary.struct_class = Types::PrincipalOfferSummary

    PrincipalOfferTargetAgreementIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIdFilterValueList, location_name: "ValueList"))
    PrincipalOfferTargetAgreementIdFilter.struct_class = Types::PrincipalOfferTargetAgreementIdFilter

    PrincipalOfferTargetAgreementIdFilterValueList.member = Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIdString)

    PrincipalOfferTargetAgreementIntentFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIntentFilterValueList, location_name: "ValueList"))
    PrincipalOfferTargetAgreementIntentFilter.struct_class = Types::PrincipalOfferTargetAgreementIntentFilter

    PrincipalOfferTargetAgreementIntentFilterValueList.member = Shapes::ShapeRef.new(shape: PrincipalOfferTargetAgreementIntentString)

    ProductContentRecommendations.add_member(:product_title, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "ProductTitle"))
    ProductContentRecommendations.add_member(:short_description, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "ShortDescription"))
    ProductContentRecommendations.add_member(:long_description, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "LongDescription"))
    ProductContentRecommendations.add_member(:support_description, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "SupportDescription"))
    ProductContentRecommendations.add_member(:highlights, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "Highlights"))
    ProductContentRecommendations.add_member(:search_keywords, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "SearchKeywords"))
    ProductContentRecommendations.add_member(:categories, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "Categories"))
    ProductContentRecommendations.add_member(:additional_resources, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "AdditionalResources"))
    ProductContentRecommendations.add_member(:citations, Shapes::ShapeRef.new(shape: CitationList, required: true, location_name: "Citations"))
    ProductContentRecommendations.struct_class = Types::ProductContentRecommendations

    PutResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceARN, required: true, location_name: "ResourceArn"))
    PutResourcePolicyRequest.add_member(:policy, Shapes::ShapeRef.new(shape: ResourcePolicyJson, required: true, location_name: "Policy"))
    PutResourcePolicyRequest.struct_class = Types::PutResourcePolicyRequest

    PutResourcePolicyResponse.struct_class = Types::PutResourcePolicyResponse

    RecommendationCitation.add_member(:url, Shapes::ShapeRef.new(shape: CitationUrl, required: true, location_name: "Url"))
    RecommendationCitation.struct_class = Types::RecommendationCitation

    RequestedChangeList.member = Shapes::ShapeRef.new(shape: Change)

    ResaleAuthorizationAvailabilityEndDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: ResaleAuthorizationAvailabilityEndDateFilterDateRange, location_name: "DateRange"))
    ResaleAuthorizationAvailabilityEndDateFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationAvailabilityEndDateFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationAvailabilityEndDateFilter.struct_class = Types::ResaleAuthorizationAvailabilityEndDateFilter

    ResaleAuthorizationAvailabilityEndDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    ResaleAuthorizationAvailabilityEndDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    ResaleAuthorizationAvailabilityEndDateFilterDateRange.struct_class = Types::ResaleAuthorizationAvailabilityEndDateFilterDateRange

    ResaleAuthorizationAvailabilityEndDateFilterValueList.member = Shapes::ShapeRef.new(shape: DateTimeISO8601)

    ResaleAuthorizationCreatedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: ResaleAuthorizationCreatedDateFilterDateRange, location_name: "DateRange"))
    ResaleAuthorizationCreatedDateFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationCreatedDateFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationCreatedDateFilter.struct_class = Types::ResaleAuthorizationCreatedDateFilter

    ResaleAuthorizationCreatedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    ResaleAuthorizationCreatedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    ResaleAuthorizationCreatedDateFilterDateRange.struct_class = Types::ResaleAuthorizationCreatedDateFilterDateRange

    ResaleAuthorizationCreatedDateFilterValueList.member = Shapes::ShapeRef.new(shape: DateTimeISO8601)

    ResaleAuthorizationEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationEntityIdFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationEntityIdFilter.struct_class = Types::ResaleAuthorizationEntityIdFilter

    ResaleAuthorizationEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationEntityIdString)

    ResaleAuthorizationFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationEntityIdFilter, location_name: "EntityId"))
    ResaleAuthorizationFilters.add_member(:name, Shapes::ShapeRef.new(shape: ResaleAuthorizationNameFilter, location_name: "Name"))
    ResaleAuthorizationFilters.add_member(:product_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductIdFilter, location_name: "ProductId"))
    ResaleAuthorizationFilters.add_member(:created_date, Shapes::ShapeRef.new(shape: ResaleAuthorizationCreatedDateFilter, location_name: "CreatedDate"))
    ResaleAuthorizationFilters.add_member(:availability_end_date, Shapes::ShapeRef.new(shape: ResaleAuthorizationAvailabilityEndDateFilter, location_name: "AvailabilityEndDate"))
    ResaleAuthorizationFilters.add_member(:manufacturer_account_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerAccountIdFilter, location_name: "ManufacturerAccountId"))
    ResaleAuthorizationFilters.add_member(:product_name, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductNameFilter, location_name: "ProductName"))
    ResaleAuthorizationFilters.add_member(:manufacturer_legal_name, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerLegalNameFilter, location_name: "ManufacturerLegalName"))
    ResaleAuthorizationFilters.add_member(:reseller_account_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerAccountIDFilter, location_name: "ResellerAccountID"))
    ResaleAuthorizationFilters.add_member(:reseller_legal_name, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerLegalNameFilter, location_name: "ResellerLegalName"))
    ResaleAuthorizationFilters.add_member(:status, Shapes::ShapeRef.new(shape: ResaleAuthorizationStatusFilter, location_name: "Status"))
    ResaleAuthorizationFilters.add_member(:offer_extended_status, Shapes::ShapeRef.new(shape: ResaleAuthorizationOfferExtendedStatusFilter, location_name: "OfferExtendedStatus"))
    ResaleAuthorizationFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: ResaleAuthorizationLastModifiedDateFilter, location_name: "LastModifiedDate"))
    ResaleAuthorizationFilters.add_member(:reseller_role, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerRoleFilter, location_name: "ResellerRole"))
    ResaleAuthorizationFilters.add_member(:source_authorization, Shapes::ShapeRef.new(shape: ResaleAuthorizationSourceAuthorizationFilter, location_name: "SourceAuthorization"))
    ResaleAuthorizationFilters.add_member(:issuer_account_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationIssuerAccountIdFilter, location_name: "IssuerAccountId"))
    ResaleAuthorizationFilters.struct_class = Types::ResaleAuthorizationFilters

    ResaleAuthorizationIssuerAccountIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationIssuerAccountIdFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationIssuerAccountIdFilter.struct_class = Types::ResaleAuthorizationIssuerAccountIdFilter

    ResaleAuthorizationIssuerAccountIdFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationIssuerAccountIdString)

    ResaleAuthorizationLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: ResaleAuthorizationLastModifiedDateFilterDateRange, location_name: "DateRange"))
    ResaleAuthorizationLastModifiedDateFilter.struct_class = Types::ResaleAuthorizationLastModifiedDateFilter

    ResaleAuthorizationLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    ResaleAuthorizationLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    ResaleAuthorizationLastModifiedDateFilterDateRange.struct_class = Types::ResaleAuthorizationLastModifiedDateFilterDateRange

    ResaleAuthorizationManufacturerAccountIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerAccountIdFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationManufacturerAccountIdFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerAccountIdFilterWildcard, location_name: "WildCardValue"))
    ResaleAuthorizationManufacturerAccountIdFilter.struct_class = Types::ResaleAuthorizationManufacturerAccountIdFilter

    ResaleAuthorizationManufacturerAccountIdFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerAccountIdString)

    ResaleAuthorizationManufacturerLegalNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerLegalNameFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationManufacturerLegalNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerLegalNameFilterWildcard, location_name: "WildCardValue"))
    ResaleAuthorizationManufacturerLegalNameFilter.struct_class = Types::ResaleAuthorizationManufacturerLegalNameFilter

    ResaleAuthorizationManufacturerLegalNameFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerLegalNameString)

    ResaleAuthorizationNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationNameFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ResaleAuthorizationNameFilterWildcard, location_name: "WildCardValue"))
    ResaleAuthorizationNameFilter.struct_class = Types::ResaleAuthorizationNameFilter

    ResaleAuthorizationNameFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationNameString)

    ResaleAuthorizationOfferExtendedStatusFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationOfferExtendedStatusFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationOfferExtendedStatusFilter.struct_class = Types::ResaleAuthorizationOfferExtendedStatusFilter

    ResaleAuthorizationOfferExtendedStatusFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationOfferExtendedStatusString)

    ResaleAuthorizationProductIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductIdFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationProductIdFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductIdFilterWildcard, location_name: "WildCardValue"))
    ResaleAuthorizationProductIdFilter.struct_class = Types::ResaleAuthorizationProductIdFilter

    ResaleAuthorizationProductIdFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationProductIdString)

    ResaleAuthorizationProductNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductNameFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationProductNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductNameFilterWildcard, location_name: "WildCardValue"))
    ResaleAuthorizationProductNameFilter.struct_class = Types::ResaleAuthorizationProductNameFilter

    ResaleAuthorizationProductNameFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationProductNameString)

    ResaleAuthorizationResellerAccountIDFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerAccountIDFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationResellerAccountIDFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerAccountIDFilterWildcard, location_name: "WildCardValue"))
    ResaleAuthorizationResellerAccountIDFilter.struct_class = Types::ResaleAuthorizationResellerAccountIDFilter

    ResaleAuthorizationResellerAccountIDFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerAccountIDString)

    ResaleAuthorizationResellerLegalNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerLegalNameFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationResellerLegalNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerLegalNameFilterWildcard, location_name: "WildCardValue"))
    ResaleAuthorizationResellerLegalNameFilter.struct_class = Types::ResaleAuthorizationResellerLegalNameFilter

    ResaleAuthorizationResellerLegalNameFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerLegalNameString)

    ResaleAuthorizationResellerRoleFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerRoleFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationResellerRoleFilter.struct_class = Types::ResaleAuthorizationResellerRoleFilter

    ResaleAuthorizationResellerRoleFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerRoleString)

    ResaleAuthorizationSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: ResaleAuthorizationSortBy, location_name: "SortBy"))
    ResaleAuthorizationSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    ResaleAuthorizationSort.struct_class = Types::ResaleAuthorizationSort

    ResaleAuthorizationSourceAuthorizationFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationSourceAuthorizationFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationSourceAuthorizationFilter.struct_class = Types::ResaleAuthorizationSourceAuthorizationFilter

    ResaleAuthorizationSourceAuthorizationFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationSourceAuthorizationString)

    ResaleAuthorizationStatusFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: ResaleAuthorizationStatusFilterValueList, location_name: "ValueList"))
    ResaleAuthorizationStatusFilter.struct_class = Types::ResaleAuthorizationStatusFilter

    ResaleAuthorizationStatusFilterValueList.member = Shapes::ShapeRef.new(shape: ResaleAuthorizationStatusString)

    ResaleAuthorizationSummary.add_member(:name, Shapes::ShapeRef.new(shape: ResaleAuthorizationNameString, location_name: "Name"))
    ResaleAuthorizationSummary.add_member(:product_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductIdString, location_name: "ProductId"))
    ResaleAuthorizationSummary.add_member(:product_name, Shapes::ShapeRef.new(shape: ResaleAuthorizationProductNameString, location_name: "ProductName"))
    ResaleAuthorizationSummary.add_member(:manufacturer_account_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerAccountIdString, location_name: "ManufacturerAccountId"))
    ResaleAuthorizationSummary.add_member(:manufacturer_legal_name, Shapes::ShapeRef.new(shape: ResaleAuthorizationManufacturerLegalNameString, location_name: "ManufacturerLegalName"))
    ResaleAuthorizationSummary.add_member(:reseller_account_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerAccountIDString, location_name: "ResellerAccountID"))
    ResaleAuthorizationSummary.add_member(:reseller_legal_name, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerLegalNameString, location_name: "ResellerLegalName"))
    ResaleAuthorizationSummary.add_member(:status, Shapes::ShapeRef.new(shape: ResaleAuthorizationStatusString, location_name: "Status"))
    ResaleAuthorizationSummary.add_member(:offer_extended_status, Shapes::ShapeRef.new(shape: ResaleAuthorizationOfferExtendedStatusString, location_name: "OfferExtendedStatus"))
    ResaleAuthorizationSummary.add_member(:created_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "CreatedDate"))
    ResaleAuthorizationSummary.add_member(:availability_end_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AvailabilityEndDate"))
    ResaleAuthorizationSummary.add_member(:reseller_role, Shapes::ShapeRef.new(shape: ResaleAuthorizationResellerRoleString, location_name: "ResellerRole"))
    ResaleAuthorizationSummary.add_member(:source_authorization, Shapes::ShapeRef.new(shape: ResaleAuthorizationSourceAuthorizationString, location_name: "SourceAuthorization"))
    ResaleAuthorizationSummary.add_member(:issuer_account_id, Shapes::ShapeRef.new(shape: ResaleAuthorizationIssuerAccountIdString, location_name: "IssuerAccountId"))
    ResaleAuthorizationSummary.struct_class = Types::ResaleAuthorizationSummary

    ResourceIdList.member = Shapes::ShapeRef.new(shape: ResourceId)

    ResourceInUseException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    ResourceInUseException.struct_class = Types::ResourceInUseException

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ResourceNotSupportedException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    ResourceNotSupportedException.struct_class = Types::ResourceNotSupportedException

    SaaSProductEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SaaSProductEntityIdFilterValueList, location_name: "ValueList"))
    SaaSProductEntityIdFilter.struct_class = Types::SaaSProductEntityIdFilter

    SaaSProductEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: SaaSProductEntityIdString)

    SaaSProductFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: SaaSProductEntityIdFilter, location_name: "EntityId"))
    SaaSProductFilters.add_member(:product_title, Shapes::ShapeRef.new(shape: SaaSProductTitleFilter, location_name: "ProductTitle"))
    SaaSProductFilters.add_member(:visibility, Shapes::ShapeRef.new(shape: SaaSProductVisibilityFilter, location_name: "Visibility"))
    SaaSProductFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: SaaSProductLastModifiedDateFilter, location_name: "LastModifiedDate"))
    SaaSProductFilters.struct_class = Types::SaaSProductFilters

    SaaSProductLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: SaaSProductLastModifiedDateFilterDateRange, location_name: "DateRange"))
    SaaSProductLastModifiedDateFilter.struct_class = Types::SaaSProductLastModifiedDateFilter

    SaaSProductLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    SaaSProductLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    SaaSProductLastModifiedDateFilterDateRange.struct_class = Types::SaaSProductLastModifiedDateFilterDateRange

    SaaSProductSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: SaaSProductSortBy, location_name: "SortBy"))
    SaaSProductSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    SaaSProductSort.struct_class = Types::SaaSProductSort

    SaaSProductSummary.add_member(:product_title, Shapes::ShapeRef.new(shape: SaaSProductTitleString, location_name: "ProductTitle"))
    SaaSProductSummary.add_member(:visibility, Shapes::ShapeRef.new(shape: SaaSProductVisibilityString, location_name: "Visibility"))
    SaaSProductSummary.struct_class = Types::SaaSProductSummary

    SaaSProductTitleFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SaaSProductTitleFilterValueList, location_name: "ValueList"))
    SaaSProductTitleFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: SaaSProductTitleString, location_name: "WildCardValue"))
    SaaSProductTitleFilter.struct_class = Types::SaaSProductTitleFilter

    SaaSProductTitleFilterValueList.member = Shapes::ShapeRef.new(shape: SaaSProductTitleString)

    SaaSProductVisibilityFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SaaSProductVisibilityFilterValueList, location_name: "ValueList"))
    SaaSProductVisibilityFilter.struct_class = Types::SaaSProductVisibilityFilter

    SaaSProductVisibilityFilterValueList.member = Shapes::ShapeRef.new(shape: SaaSProductVisibilityString)

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SolutionContentRecommendations.add_member(:title, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "Title"))
    SolutionContentRecommendations.add_member(:short_description, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "ShortDescription"))
    SolutionContentRecommendations.add_member(:long_description, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "LongDescription"))
    SolutionContentRecommendations.add_member(:integration_details, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "IntegrationDetails"))
    SolutionContentRecommendations.add_member(:additional_resources, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "AdditionalResources"))
    SolutionContentRecommendations.add_member(:use_cases, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "UseCases"))
    SolutionContentRecommendations.add_member(:case_studies, Shapes::ShapeRef.new(shape: ContentRecommendation, location_name: "CaseStudies"))
    SolutionContentRecommendations.add_member(:citations, Shapes::ShapeRef.new(shape: CitationList, required: true, location_name: "Citations"))
    SolutionContentRecommendations.struct_class = Types::SolutionContentRecommendations

    Sort.add_member(:sort_by, Shapes::ShapeRef.new(shape: SortBy, location_name: "SortBy"))
    Sort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    Sort.struct_class = Types::Sort

    StartAssessmentRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "Catalog"))
    StartAssessmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientRequestToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    StartAssessmentRequest.add_member(:framework_id, Shapes::ShapeRef.new(shape: FrameworkId, required: true, location_name: "FrameworkId"))
    StartAssessmentRequest.add_member(:entity_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "EntityId"))
    StartAssessmentRequest.add_member(:controls, Shapes::ShapeRef.new(shape: ControlInputList, location_name: "Controls"))
    StartAssessmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    StartAssessmentRequest.struct_class = Types::StartAssessmentRequest

    StartAssessmentResponse.add_member(:assessment_id, Shapes::ShapeRef.new(shape: AssessmentIdentifier, location_name: "AssessmentId"))
    StartAssessmentResponse.struct_class = Types::StartAssessmentResponse

    StartChangeSetRequest.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "Catalog"))
    StartChangeSetRequest.add_member(:change_set, Shapes::ShapeRef.new(shape: RequestedChangeList, required: true, location_name: "ChangeSet"))
    StartChangeSetRequest.add_member(:change_set_name, Shapes::ShapeRef.new(shape: ChangeSetName, location_name: "ChangeSetName"))
    StartChangeSetRequest.add_member(:client_request_token, Shapes::ShapeRef.new(shape: ClientRequestToken, location_name: "ClientRequestToken", metadata: {"idempotencyToken" => true}))
    StartChangeSetRequest.add_member(:change_set_tags, Shapes::ShapeRef.new(shape: TagList, location_name: "ChangeSetTags"))
    StartChangeSetRequest.add_member(:intent, Shapes::ShapeRef.new(shape: Intent, location_name: "Intent"))
    StartChangeSetRequest.struct_class = Types::StartChangeSetRequest

    StartChangeSetResponse.add_member(:change_set_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "ChangeSetId"))
    StartChangeSetResponse.add_member(:change_set_arn, Shapes::ShapeRef.new(shape: ARN, location_name: "ChangeSetArn"))
    StartChangeSetResponse.struct_class = Types::StartChangeSetResponse

    SubsidiaryAuthorizationCreatedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationCreatedDateFilterDateRange, location_name: "DateRange"))
    SubsidiaryAuthorizationCreatedDateFilter.struct_class = Types::SubsidiaryAuthorizationCreatedDateFilter

    SubsidiaryAuthorizationCreatedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    SubsidiaryAuthorizationCreatedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    SubsidiaryAuthorizationCreatedDateFilterDateRange.struct_class = Types::SubsidiaryAuthorizationCreatedDateFilterDateRange

    SubsidiaryAuthorizationEntityIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationEntityIdFilterValueList, location_name: "ValueList"))
    SubsidiaryAuthorizationEntityIdFilter.struct_class = Types::SubsidiaryAuthorizationEntityIdFilter

    SubsidiaryAuthorizationEntityIdFilterValueList.member = Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationEntityIdString)

    SubsidiaryAuthorizationFilters.add_member(:entity_id, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationEntityIdFilter, location_name: "EntityId"))
    SubsidiaryAuthorizationFilters.add_member(:status, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationStatusFilter, location_name: "Status"))
    SubsidiaryAuthorizationFilters.add_member(:resource_id, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationResourceIdFilter, location_name: "ResourceId"))
    SubsidiaryAuthorizationFilters.add_member(:resource_name, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationResourceNameFilter, location_name: "ResourceName"))
    SubsidiaryAuthorizationFilters.add_member(:name, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationNameFilter, location_name: "Name"))
    SubsidiaryAuthorizationFilters.add_member(:subsidiary_account_id, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSubsidiaryAccountIdFilter, location_name: "SubsidiaryAccountId"))
    SubsidiaryAuthorizationFilters.add_member(:created_date, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationCreatedDateFilter, location_name: "CreatedDate"))
    SubsidiaryAuthorizationFilters.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationLastModifiedDateFilter, location_name: "LastModifiedDate"))
    SubsidiaryAuthorizationFilters.struct_class = Types::SubsidiaryAuthorizationFilters

    SubsidiaryAuthorizationLastModifiedDateFilter.add_member(:date_range, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationLastModifiedDateFilterDateRange, location_name: "DateRange"))
    SubsidiaryAuthorizationLastModifiedDateFilter.struct_class = Types::SubsidiaryAuthorizationLastModifiedDateFilter

    SubsidiaryAuthorizationLastModifiedDateFilterDateRange.add_member(:after_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "AfterValue"))
    SubsidiaryAuthorizationLastModifiedDateFilterDateRange.add_member(:before_value, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "BeforeValue"))
    SubsidiaryAuthorizationLastModifiedDateFilterDateRange.struct_class = Types::SubsidiaryAuthorizationLastModifiedDateFilterDateRange

    SubsidiaryAuthorizationNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationNameFilterValueList, location_name: "ValueList"))
    SubsidiaryAuthorizationNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationNameFilterWildcard, location_name: "WildCardValue"))
    SubsidiaryAuthorizationNameFilter.struct_class = Types::SubsidiaryAuthorizationNameFilter

    SubsidiaryAuthorizationNameFilterValueList.member = Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationNameString)

    SubsidiaryAuthorizationResourceIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationResourceIdFilterValueList, location_name: "ValueList"))
    SubsidiaryAuthorizationResourceIdFilter.struct_class = Types::SubsidiaryAuthorizationResourceIdFilter

    SubsidiaryAuthorizationResourceIdFilterValueList.member = Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationResourceIdString)

    SubsidiaryAuthorizationResourceNameFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationResourceNameFilterValueList, location_name: "ValueList"))
    SubsidiaryAuthorizationResourceNameFilter.add_member(:wild_card_value, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationResourceNameFilterWildcard, location_name: "WildCardValue"))
    SubsidiaryAuthorizationResourceNameFilter.struct_class = Types::SubsidiaryAuthorizationResourceNameFilter

    SubsidiaryAuthorizationResourceNameFilterValueList.member = Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationResourceNameString)

    SubsidiaryAuthorizationSort.add_member(:sort_by, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSortBy, location_name: "SortBy"))
    SubsidiaryAuthorizationSort.add_member(:sort_order, Shapes::ShapeRef.new(shape: SortOrder, location_name: "SortOrder"))
    SubsidiaryAuthorizationSort.struct_class = Types::SubsidiaryAuthorizationSort

    SubsidiaryAuthorizationStatusFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationStatusFilterValueList, location_name: "ValueList"))
    SubsidiaryAuthorizationStatusFilter.struct_class = Types::SubsidiaryAuthorizationStatusFilter

    SubsidiaryAuthorizationStatusFilterValueList.member = Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationStatusString)

    SubsidiaryAuthorizationSubsidiaryAccountIdFilter.add_member(:value_list, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSubsidiaryAccountIdFilterValueList, location_name: "ValueList"))
    SubsidiaryAuthorizationSubsidiaryAccountIdFilter.struct_class = Types::SubsidiaryAuthorizationSubsidiaryAccountIdFilter

    SubsidiaryAuthorizationSubsidiaryAccountIdFilterValueList.member = Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSubsidiaryAccountIdString)

    SubsidiaryAuthorizationSummary.add_member(:name, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSummaryNameString, location_name: "Name"))
    SubsidiaryAuthorizationSummary.add_member(:status, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSummaryStatusString, location_name: "Status"))
    SubsidiaryAuthorizationSummary.add_member(:resource_id, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSummaryResourceIdString, location_name: "ResourceId"))
    SubsidiaryAuthorizationSummary.add_member(:resource_name, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSummaryResourceNameString, location_name: "ResourceName"))
    SubsidiaryAuthorizationSummary.add_member(:subsidiary_account_id, Shapes::ShapeRef.new(shape: SubsidiaryAuthorizationSummarySubsidiaryAccountIdString, location_name: "SubsidiaryAccountId"))
    SubsidiaryAuthorizationSummary.add_member(:created_date, Shapes::ShapeRef.new(shape: DateTimeISO8601, location_name: "CreatedDate"))
    SubsidiaryAuthorizationSummary.struct_class = Types::SubsidiaryAuthorizationSummary

    Tag.add_member(:key, Shapes::ShapeRef.new(shape: TagKey, required: true, location_name: "Key"))
    Tag.add_member(:value, Shapes::ShapeRef.new(shape: TagValue, required: true, location_name: "Value"))
    Tag.struct_class = Types::Tag

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagList.member = Shapes::ShapeRef.new(shape: Tag)

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceARN, required: true, location_name: "ResourceArn"))
    TagResourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, required: true, location_name: "Tags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagResourceResponse.struct_class = Types::TagResourceResponse

    TextAlternative.add_member(:value, Shapes::ShapeRef.new(shape: FieldText, required: true, location_name: "Value"))
    TextAlternative.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    TextAlternative.struct_class = Types::TextAlternative

    TextAlternativeList.member = Shapes::ShapeRef.new(shape: TextAlternative)

    TextListAlternative.add_member(:value, Shapes::ShapeRef.new(shape: FieldTextList, required: true, location_name: "Value"))
    TextListAlternative.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    TextListAlternative.struct_class = Types::TextListAlternative

    TextListAlternativeList.member = Shapes::ShapeRef.new(shape: TextListAlternative)

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UntagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceARN, required: true, location_name: "ResourceArn"))
    UntagResourceRequest.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location_name: "TagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UntagResourceResponse.struct_class = Types::UntagResourceResponse

    UseCaseList.member = Shapes::ShapeRef.new(shape: ListingUseCase)

    UseCasesAlternative.add_member(:value, Shapes::ShapeRef.new(shape: UseCaseList, required: true, location_name: "Value"))
    UseCasesAlternative.add_member(:rationale, Shapes::ShapeRef.new(shape: Rationale, required: true, location_name: "Rationale"))
    UseCasesAlternative.struct_class = Types::UseCasesAlternative

    UseCasesAlternativeList.member = Shapes::ShapeRef.new(shape: UseCasesAlternative)

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    ValidationException.add_member(:validation_exception_field_list, Shapes::ShapeRef.new(shape: ValidationExceptionFieldList, location_name: "ValidationExceptionFieldList"))
    ValidationException.struct_class = Types::ValidationException

    ValidationExceptionField.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, location_name: "Reason"))
    ValidationExceptionField.add_member(:entity_type, Shapes::ShapeRef.new(shape: EntityType, location_name: "EntityType"))
    ValidationExceptionField.add_member(:entity_id, Shapes::ShapeRef.new(shape: EntityId, location_name: "EntityId"))
    ValidationExceptionField.add_member(:change_type, Shapes::ShapeRef.new(shape: ChangeType, location_name: "ChangeType"))
    ValidationExceptionField.add_member(:field, Shapes::ShapeRef.new(shape: FieldName, location_name: "Field"))
    ValidationExceptionField.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessageContent, location_name: "Message"))
    ValidationExceptionField.struct_class = Types::ValidationExceptionField

    ValidationExceptionFieldList.member = Shapes::ShapeRef.new(shape: ValidationExceptionField)

    ValueList.member = Shapes::ShapeRef.new(shape: FilterValueContent)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2018-09-17"

      api.metadata = {
        "apiVersion" => "2018-09-17",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "catalog.marketplace",
        "jsonVersion" => "1.1",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceAbbreviation" => "AWS Marketplace Catalog",
        "serviceFullName" => "AWS Marketplace Catalog Service",
        "serviceId" => "Marketplace Catalog",
        "signatureVersion" => "v4",
        "signingName" => "aws-marketplace",
        "uid" => "marketplace-catalog-2018-09-17",
      }

      api.add_operation(:batch_describe_entities, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchDescribeEntities"
        o.http_method = "POST"
        o.http_request_uri = "/BatchDescribeEntities"
        o.input = Shapes::ShapeRef.new(shape: BatchDescribeEntitiesRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchDescribeEntitiesResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:cancel_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelChangeSet"
        o.http_method = "PATCH"
        o.http_request_uri = "/CancelChangeSet"
        o.input = Shapes::ShapeRef.new(shape: CancelChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: CancelChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceInUseException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:delete_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteResourcePolicy"
        o.http_method = "DELETE"
        o.http_request_uri = "/DeleteResourcePolicy"
        o.input = Shapes::ShapeRef.new(shape: DeleteResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:describe_assessment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DescribeAssessment"
        o.http_method = "POST"
        o.http_request_uri = "/DescribeAssessment"
        o.input = Shapes::ShapeRef.new(shape: DescribeAssessmentRequest)
        o.output = Shapes::ShapeRef.new(shape: DescribeAssessmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:describe_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DescribeChangeSet"
        o.http_method = "GET"
        o.http_request_uri = "/DescribeChangeSet"
        o.input = Shapes::ShapeRef.new(shape: DescribeChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: DescribeChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:describe_entity, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DescribeEntity"
        o.http_method = "GET"
        o.http_request_uri = "/DescribeEntity"
        o.input = Shapes::ShapeRef.new(shape: DescribeEntityRequest)
        o.output = Shapes::ShapeRef.new(shape: DescribeEntityResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotSupportedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourcePolicy"
        o.http_method = "GET"
        o.http_request_uri = "/GetResourcePolicy"
        o.input = Shapes::ShapeRef.new(shape: GetResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:list_assessments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAssessments"
        o.http_method = "POST"
        o.http_request_uri = "/ListAssessments"
        o.input = Shapes::ShapeRef.new(shape: ListAssessmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAssessmentsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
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
        o.http_request_uri = "/ListChangeSets"
        o.input = Shapes::ShapeRef.new(shape: ListChangeSetsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListChangeSetsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_entities, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEntities"
        o.http_method = "POST"
        o.http_request_uri = "/ListEntities"
        o.input = Shapes::ShapeRef.new(shape: ListEntitiesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListEntitiesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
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
        o.http_request_uri = "/ListTagsForResource"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:put_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutResourcePolicy"
        o.http_method = "POST"
        o.http_request_uri = "/PutResourcePolicy"
        o.input = Shapes::ShapeRef.new(shape: PutResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: PutResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:start_assessment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartAssessment"
        o.http_method = "POST"
        o.http_request_uri = "/StartAssessment"
        o.input = Shapes::ShapeRef.new(shape: StartAssessmentRequest)
        o.output = Shapes::ShapeRef.new(shape: StartAssessmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceInUseException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:start_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartChangeSet"
        o.http_method = "POST"
        o.http_request_uri = "/StartChangeSet"
        o.input = Shapes::ShapeRef.new(shape: StartChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: StartChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceInUseException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/TagResource"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: TagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/UntagResource"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServiceException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)
    end

  end
end
