# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::Billing
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccountId = Shapes::StringShape.new(name: 'AccountId')
    AccountList = Shapes::ListShape.new(name: 'AccountList')
    AccountName = Shapes::StringShape.new(name: 'AccountName')
    ActiveTimeRange = Shapes::StructureShape.new(name: 'ActiveTimeRange')
    AdditionalCharge = Shapes::StructureShape.new(name: 'AdditionalCharge')
    AdditionalChargeList = Shapes::ListShape.new(name: 'AdditionalChargeList')
    AdditionalRecipient = Shapes::StructureShape.new(name: 'AdditionalRecipient')
    AdditionalRecipients = Shapes::ListShape.new(name: 'AdditionalRecipients')
    Amount = Shapes::StructureShape.new(name: 'Amount')
    ApplicationType = Shapes::StringShape.new(name: 'ApplicationType')
    ApproverDetails = Shapes::StructureShape.new(name: 'ApproverDetails')
    ArnString = Shapes::StringShape.new(name: 'ArnString')
    AssociateContractRequest = Shapes::StructureShape.new(name: 'AssociateContractRequest')
    AssociateContractResponse = Shapes::StructureShape.new(name: 'AssociateContractResponse')
    AssociateSourceViewsRequest = Shapes::StructureShape.new(name: 'AssociateSourceViewsRequest')
    AssociateSourceViewsResponse = Shapes::StructureShape.new(name: 'AssociateSourceViewsResponse')
    AssociationStatus = Shapes::StringShape.new(name: 'AssociationStatus')
    AttestationClientToken = Shapes::StringShape.new(name: 'AttestationClientToken')
    AttestationDetails = Shapes::StructureShape.new(name: 'AttestationDetails')
    AttestationQuantities = Shapes::ListShape.new(name: 'AttestationQuantities')
    AttestationQuantity = Shapes::StructureShape.new(name: 'AttestationQuantity')
    AttestationQuantityAttestationUnitString = Shapes::StringShape.new(name: 'AttestationQuantityAttestationUnitString')
    AttestationQuantityAttestationVolumeString = Shapes::StringShape.new(name: 'AttestationQuantityAttestationVolumeString')
    AttestationValue = Shapes::UnionShape.new(name: 'AttestationValue')
    BillingDomain = Shapes::StringShape.new(name: 'BillingDomain')
    BillingFeature = Shapes::StringShape.new(name: 'BillingFeature')
    BillingFeatureFilter = Shapes::StructureShape.new(name: 'BillingFeatureFilter')
    BillingFeatureFilterName = Shapes::StringShape.new(name: 'BillingFeatureFilterName')
    BillingFeatureFilterValue = Shapes::StringShape.new(name: 'BillingFeatureFilterValue')
    BillingFeatureFilterValues = Shapes::ListShape.new(name: 'BillingFeatureFilterValues')
    BillingMonth = Shapes::StringShape.new(name: 'BillingMonth')
    BillingPeriod = Shapes::StructureShape.new(name: 'BillingPeriod')
    BillingPreferenceForKey = Shapes::StructureShape.new(name: 'BillingPreferenceForKey')
    BillingPreferenceSummary = Shapes::StructureShape.new(name: 'BillingPreferenceSummary')
    BillingPreferences = Shapes::ListShape.new(name: 'BillingPreferences')
    BillingPreferencesPerKey = Shapes::ListShape.new(name: 'BillingPreferencesPerKey')
    BillingViewArn = Shapes::StringShape.new(name: 'BillingViewArn')
    BillingViewArnList = Shapes::ListShape.new(name: 'BillingViewArnList')
    BillingViewDescription = Shapes::StringShape.new(name: 'BillingViewDescription')
    BillingViewElement = Shapes::StructureShape.new(name: 'BillingViewElement')
    BillingViewHealthStatus = Shapes::StructureShape.new(name: 'BillingViewHealthStatus')
    BillingViewHealthStatusException = Shapes::StructureShape.new(name: 'BillingViewHealthStatusException')
    BillingViewList = Shapes::ListShape.new(name: 'BillingViewList')
    BillingViewListElement = Shapes::StructureShape.new(name: 'BillingViewListElement')
    BillingViewName = Shapes::StringShape.new(name: 'BillingViewName')
    BillingViewSegmentTimeRange = Shapes::StructureShape.new(name: 'BillingViewSegmentTimeRange')
    BillingViewSegmentsList = Shapes::ListShape.new(name: 'BillingViewSegmentsList')
    BillingViewSegmentsListElement = Shapes::StructureShape.new(name: 'BillingViewSegmentsListElement')
    BillingViewSourceViewsList = Shapes::ListShape.new(name: 'BillingViewSourceViewsList')
    BillingViewStatus = Shapes::StringShape.new(name: 'BillingViewStatus')
    BillingViewStatusReason = Shapes::StringShape.new(name: 'BillingViewStatusReason')
    BillingViewStatusReasons = Shapes::ListShape.new(name: 'BillingViewStatusReasons')
    BillingViewType = Shapes::StringShape.new(name: 'BillingViewType')
    BillingViewTypeList = Shapes::ListShape.new(name: 'BillingViewTypeList')
    BillingViewsMaxResults = Shapes::IntegerShape.new(name: 'BillingViewsMaxResults')
    BillingYear = Shapes::IntegerShape.new(name: 'BillingYear')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    BusinessSupportAccountCharge = Shapes::StructureShape.new(name: 'BusinessSupportAccountCharge')
    BusinessSupportAccountChargeList = Shapes::ListShape.new(name: 'BusinessSupportAccountChargeList')
    BusinessSupportBillingMonth = Shapes::StringShape.new(name: 'BusinessSupportBillingMonth')
    BusinessSupportDiscount = Shapes::StructureShape.new(name: 'BusinessSupportDiscount')
    BusinessSupportServiceSpend = Shapes::StructureShape.new(name: 'BusinessSupportServiceSpend')
    BusinessSupportServiceSpendList = Shapes::ListShape.new(name: 'BusinessSupportServiceSpendList')
    BusinessSupportSubscriptionContract = Shapes::StructureShape.new(name: 'BusinessSupportSubscriptionContract')
    BusinessSupportSubscriptionContractList = Shapes::ListShape.new(name: 'BusinessSupportSubscriptionContractList')
    BusinessSupportTierCharge = Shapes::StructureShape.new(name: 'BusinessSupportTierCharge')
    BusinessSupportTierChargeList = Shapes::ListShape.new(name: 'BusinessSupportTierChargeList')
    CancelContractualInvestmentAttestationRequest = Shapes::StructureShape.new(name: 'CancelContractualInvestmentAttestationRequest')
    CancelContractualInvestmentAttestationResponse = Shapes::StructureShape.new(name: 'CancelContractualInvestmentAttestationResponse')
    CancellationReason = Shapes::StringShape.new(name: 'CancellationReason')
    ChargeAccount = Shapes::StructureShape.new(name: 'ChargeAccount')
    ChargeAccountList = Shapes::ListShape.new(name: 'ChargeAccountList')
    ChildCredit = Shapes::StructureShape.new(name: 'ChildCredit')
    ChildCredits = Shapes::ListShape.new(name: 'ChildCredits')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ContractAccount = Shapes::StructureShape.new(name: 'ContractAccount')
    ContractAccountList = Shapes::ListShape.new(name: 'ContractAccountList')
    ContractDetails = Shapes::UnionShape.new(name: 'ContractDetails')
    ContractDocumentId = Shapes::StringShape.new(name: 'ContractDocumentId')
    ContractRestriction = Shapes::StringShape.new(name: 'ContractRestriction')
    ContractRestrictions = Shapes::ListShape.new(name: 'ContractRestrictions')
    ContractSummaries = Shapes::ListShape.new(name: 'ContractSummaries')
    ContractSummary = Shapes::StructureShape.new(name: 'ContractSummary')
    ContractType = Shapes::StringShape.new(name: 'ContractType')
    CostCategoryName = Shapes::StringShape.new(name: 'CostCategoryName')
    CostCategoryValues = Shapes::StructureShape.new(name: 'CostCategoryValues')
    CreateBillingViewRequest = Shapes::StructureShape.new(name: 'CreateBillingViewRequest')
    CreateBillingViewResponse = Shapes::StructureShape.new(name: 'CreateBillingViewResponse')
    CreateContractualInvestmentAttestationRequest = Shapes::StructureShape.new(name: 'CreateContractualInvestmentAttestationRequest')
    CreateContractualInvestmentAttestationResponse = Shapes::StructureShape.new(name: 'CreateContractualInvestmentAttestationResponse')
    CreditAllocationHistoryEntry = Shapes::StructureShape.new(name: 'CreditAllocationHistoryEntry')
    CreditAllocationHistoryList = Shapes::ListShape.new(name: 'CreditAllocationHistoryList')
    CreditData = Shapes::StructureShape.new(name: 'CreditData')
    CreditDataList = Shapes::ListShape.new(name: 'CreditDataList')
    CreditId = Shapes::StringShape.new(name: 'CreditId')
    CreditSharingType = Shapes::StringShape.new(name: 'CreditSharingType')
    CreditStatus = Shapes::StringShape.new(name: 'CreditStatus')
    CurrencyAmount = Shapes::StringShape.new(name: 'CurrencyAmount')
    CurrencyCode = Shapes::StringShape.new(name: 'CurrencyCode')
    DecimalAmountString = Shapes::StringShape.new(name: 'DecimalAmountString')
    DeleteBillingViewRequest = Shapes::StructureShape.new(name: 'DeleteBillingViewRequest')
    DeleteBillingViewResponse = Shapes::StructureShape.new(name: 'DeleteBillingViewResponse')
    Dimension = Shapes::StringShape.new(name: 'Dimension')
    DimensionValues = Shapes::StructureShape.new(name: 'DimensionValues')
    DisassociateContractRequest = Shapes::StructureShape.new(name: 'DisassociateContractRequest')
    DisassociateContractResponse = Shapes::StructureShape.new(name: 'DisassociateContractResponse')
    DisassociateSourceViewsRequest = Shapes::StructureShape.new(name: 'DisassociateSourceViewsRequest')
    DisassociateSourceViewsResponse = Shapes::StructureShape.new(name: 'DisassociateSourceViewsResponse')
    EnterpriseSupportBillingMonth = Shapes::StringShape.new(name: 'EnterpriseSupportBillingMonth')
    EnterpriseSupportTimePeriod = Shapes::StructureShape.new(name: 'EnterpriseSupportTimePeriod')
    ErrorMessage = Shapes::StringShape.new(name: 'ErrorMessage')
    Expression = Shapes::StructureShape.new(name: 'Expression')
    FailedMonthsList = Shapes::ListShape.new(name: 'FailedMonthsList')
    FieldName = Shapes::StringShape.new(name: 'FieldName')
    GetBillingPreferencesRequest = Shapes::StructureShape.new(name: 'GetBillingPreferencesRequest')
    GetBillingPreferencesRequestFeaturesList = Shapes::ListShape.new(name: 'GetBillingPreferencesRequestFeaturesList')
    GetBillingPreferencesRequestFiltersList = Shapes::ListShape.new(name: 'GetBillingPreferencesRequestFiltersList')
    GetBillingPreferencesRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'GetBillingPreferencesRequestMaxResultsInteger')
    GetBillingPreferencesResponse = Shapes::StructureShape.new(name: 'GetBillingPreferencesResponse')
    GetBillingViewRequest = Shapes::StructureShape.new(name: 'GetBillingViewRequest')
    GetBillingViewResponse = Shapes::StructureShape.new(name: 'GetBillingViewResponse')
    GetContractInformationRequest = Shapes::StructureShape.new(name: 'GetContractInformationRequest')
    GetContractInformationResponse = Shapes::StructureShape.new(name: 'GetContractInformationResponse')
    GetCreditAllocationHistoryRequest = Shapes::StructureShape.new(name: 'GetCreditAllocationHistoryRequest')
    GetCreditAllocationHistoryRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'GetCreditAllocationHistoryRequestMaxResultsInteger')
    GetCreditAllocationHistoryResponse = Shapes::StructureShape.new(name: 'GetCreditAllocationHistoryResponse')
    GetCreditsRequest = Shapes::StructureShape.new(name: 'GetCreditsRequest')
    GetCreditsResponse = Shapes::StructureShape.new(name: 'GetCreditsResponse')
    GetEnterpriseSupportChargeSummaryRequest = Shapes::StructureShape.new(name: 'GetEnterpriseSupportChargeSummaryRequest')
    GetEnterpriseSupportChargeSummaryResponse = Shapes::StructureShape.new(name: 'GetEnterpriseSupportChargeSummaryResponse')
    GetEnterpriseSupportContractDetailsRequest = Shapes::StructureShape.new(name: 'GetEnterpriseSupportContractDetailsRequest')
    GetEnterpriseSupportContractDetailsResponse = Shapes::StructureShape.new(name: 'GetEnterpriseSupportContractDetailsResponse')
    GetResourcePolicyRequest = Shapes::StructureShape.new(name: 'GetResourcePolicyRequest')
    GetResourcePolicyResponse = Shapes::StructureShape.new(name: 'GetResourcePolicyResponse')
    IdentifierString = Shapes::StringShape.new(name: 'IdentifierString')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    Interval = Shapes::StructureShape.new(name: 'Interval')
    Investment = Shapes::UnionShape.new(name: 'Investment')
    InvestmentAttestation = Shapes::StructureShape.new(name: 'InvestmentAttestation')
    InvestmentAttestationInvestmentNameString = Shapes::StringShape.new(name: 'InvestmentAttestationInvestmentNameString')
    InvestmentAttestationOutcomeDescriptionString = Shapes::StringShape.new(name: 'InvestmentAttestationOutcomeDescriptionString')
    InvestmentAttestationStatus = Shapes::StringShape.new(name: 'InvestmentAttestationStatus')
    InvestmentAttestations = Shapes::ListShape.new(name: 'InvestmentAttestations')
    InvestmentDistribution = Shapes::StructureShape.new(name: 'InvestmentDistribution')
    InvestmentDistributions = Shapes::ListShape.new(name: 'InvestmentDistributions')
    InvestmentMultiplier = Shapes::StructureShape.new(name: 'InvestmentMultiplier')
    InvestmentMultiplierInvestmentAttestationInputUnitString = Shapes::StringShape.new(name: 'InvestmentMultiplierInvestmentAttestationInputUnitString')
    InvestmentMultiplierValueString = Shapes::StringShape.new(name: 'InvestmentMultiplierValueString')
    InvestmentMultipliers = Shapes::ListShape.new(name: 'InvestmentMultipliers')
    InvestmentRestriction = Shapes::StructureShape.new(name: 'InvestmentRestriction')
    InvestmentRestrictions = Shapes::ListShape.new(name: 'InvestmentRestrictions')
    InvestmentSummaries = Shapes::ListShape.new(name: 'InvestmentSummaries')
    InvestmentSummary = Shapes::StructureShape.new(name: 'InvestmentSummary')
    InvestmentSummaryInvestmentNameString = Shapes::StringShape.new(name: 'InvestmentSummaryInvestmentNameString')
    InvestmentType = Shapes::StringShape.new(name: 'InvestmentType')
    Investments = Shapes::ListShape.new(name: 'Investments')
    LegalEntities = Shapes::ListShape.new(name: 'LegalEntities')
    LegalEntity = Shapes::StructureShape.new(name: 'LegalEntity')
    LinkedAccountCharge = Shapes::StructureShape.new(name: 'LinkedAccountCharge')
    LinkedAccountChargeList = Shapes::ListShape.new(name: 'LinkedAccountChargeList')
    ListBillingViewSegmentsRequest = Shapes::StructureShape.new(name: 'ListBillingViewSegmentsRequest')
    ListBillingViewSegmentsResponse = Shapes::StructureShape.new(name: 'ListBillingViewSegmentsResponse')
    ListBillingViewsRequest = Shapes::StructureShape.new(name: 'ListBillingViewsRequest')
    ListBillingViewsResponse = Shapes::StructureShape.new(name: 'ListBillingViewsResponse')
    ListBusinessSupportAccountChargesRequest = Shapes::StructureShape.new(name: 'ListBusinessSupportAccountChargesRequest')
    ListBusinessSupportAccountChargesRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListBusinessSupportAccountChargesRequestMaxResultsInteger')
    ListBusinessSupportAccountChargesResponse = Shapes::StructureShape.new(name: 'ListBusinessSupportAccountChargesResponse')
    ListBusinessSupportSubscriptionHistoryRequest = Shapes::StructureShape.new(name: 'ListBusinessSupportSubscriptionHistoryRequest')
    ListBusinessSupportSubscriptionHistoryRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListBusinessSupportSubscriptionHistoryRequestMaxResultsInteger')
    ListBusinessSupportSubscriptionHistoryResponse = Shapes::StructureShape.new(name: 'ListBusinessSupportSubscriptionHistoryResponse')
    ListContractsRequest = Shapes::StructureShape.new(name: 'ListContractsRequest')
    ListContractsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListContractsRequestMaxResultsInteger')
    ListContractsResponse = Shapes::StructureShape.new(name: 'ListContractsResponse')
    ListContractualInvestmentAttestationsRequest = Shapes::StructureShape.new(name: 'ListContractualInvestmentAttestationsRequest')
    ListContractualInvestmentAttestationsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListContractualInvestmentAttestationsRequestMaxResultsInteger')
    ListContractualInvestmentAttestationsResponse = Shapes::StructureShape.new(name: 'ListContractualInvestmentAttestationsResponse')
    ListContractualInvestmentSummariesRequest = Shapes::StructureShape.new(name: 'ListContractualInvestmentSummariesRequest')
    ListContractualInvestmentSummariesRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListContractualInvestmentSummariesRequestMaxResultsInteger')
    ListContractualInvestmentSummariesResponse = Shapes::StructureShape.new(name: 'ListContractualInvestmentSummariesResponse')
    ListContractualInvestmentsRequest = Shapes::StructureShape.new(name: 'ListContractualInvestmentsRequest')
    ListContractualInvestmentsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListContractualInvestmentsRequestMaxResultsInteger')
    ListContractualInvestmentsResponse = Shapes::StructureShape.new(name: 'ListContractualInvestmentsResponse')
    ListEnterpriseSupportLinkedAccountChargesRequest = Shapes::StructureShape.new(name: 'ListEnterpriseSupportLinkedAccountChargesRequest')
    ListEnterpriseSupportLinkedAccountChargesRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListEnterpriseSupportLinkedAccountChargesRequestMaxResultsInteger')
    ListEnterpriseSupportLinkedAccountChargesResponse = Shapes::StructureShape.new(name: 'ListEnterpriseSupportLinkedAccountChargesResponse')
    ListSourceViewsForBillingViewRequest = Shapes::StructureShape.new(name: 'ListSourceViewsForBillingViewRequest')
    ListSourceViewsForBillingViewResponse = Shapes::StructureShape.new(name: 'ListSourceViewsForBillingViewResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    Long = Shapes::IntegerShape.new(name: 'Long')
    MilestoneBasedInvestment = Shapes::StructureShape.new(name: 'MilestoneBasedInvestment')
    Month = Shapes::IntegerShape.new(name: 'Month')
    MultiplierType = Shapes::StringShape.new(name: 'MultiplierType')
    OutcomeBasedInvestment = Shapes::StructureShape.new(name: 'OutcomeBasedInvestment')
    OutcomeBasedInvestmentOutcomeDescriptionString = Shapes::StringShape.new(name: 'OutcomeBasedInvestmentOutcomeDescriptionString')
    PageToken = Shapes::StringShape.new(name: 'PageToken')
    PolicyDocument = Shapes::StringShape.new(name: 'PolicyDocument')
    PreferenceKey = Shapes::StringShape.new(name: 'PreferenceKey')
    PreferenceValue = Shapes::StringShape.new(name: 'PreferenceValue')
    PricingPlan = Shapes::StructureShape.new(name: 'PricingPlan')
    PricingPlanList = Shapes::ListShape.new(name: 'PricingPlanList')
    PricingPlanTier = Shapes::StructureShape.new(name: 'PricingPlanTier')
    PricingPlanTierList = Shapes::ListShape.new(name: 'PricingPlanTierList')
    PrivatePricingAddendum = Shapes::StructureShape.new(name: 'PrivatePricingAddendum')
    ProductName = Shapes::StringShape.new(name: 'ProductName')
    ProductNames = Shapes::ListShape.new(name: 'ProductNames')
    PromoCode = Shapes::StringShape.new(name: 'PromoCode')
    PurchaseType = Shapes::StringShape.new(name: 'PurchaseType')
    PurchaseTypeApplications = Shapes::ListShape.new(name: 'PurchaseTypeApplications')
    QuotaCode = Shapes::StringShape.new(name: 'QuotaCode')
    RedeemCreditsRequest = Shapes::StructureShape.new(name: 'RedeemCreditsRequest')
    RedeemCreditsResponse = Shapes::StructureShape.new(name: 'RedeemCreditsResponse')
    RejectionReason = Shapes::StringShape.new(name: 'RejectionReason')
    RejectionReasons = Shapes::ListShape.new(name: 'RejectionReasons')
    ResourceArn = Shapes::StringShape.new(name: 'ResourceArn')
    ResourceId = Shapes::StringShape.new(name: 'ResourceId')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceTag = Shapes::StructureShape.new(name: 'ResourceTag')
    ResourceTagKey = Shapes::StringShape.new(name: 'ResourceTagKey')
    ResourceTagKeyList = Shapes::ListShape.new(name: 'ResourceTagKeyList')
    ResourceTagList = Shapes::ListShape.new(name: 'ResourceTagList')
    ResourceTagValue = Shapes::StringShape.new(name: 'ResourceTagValue')
    ResourceType = Shapes::StringShape.new(name: 'ResourceType')
    SearchOption = Shapes::StringShape.new(name: 'SearchOption')
    SearchValue = Shapes::StringShape.new(name: 'SearchValue')
    SensitiveEmail = Shapes::StringShape.new(name: 'SensitiveEmail')
    SensitiveString = Shapes::StringShape.new(name: 'SensitiveString')
    ServiceCode = Shapes::StringShape.new(name: 'ServiceCode')
    ServiceLevelAccountUsage = Shapes::StructureShape.new(name: 'ServiceLevelAccountUsage')
    ServiceLevelAccountUsageList = Shapes::ListShape.new(name: 'ServiceLevelAccountUsageList')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    ShareableAccountIds = Shapes::ListShape.new(name: 'ShareableAccountIds')
    SplitCreditRequest = Shapes::StructureShape.new(name: 'SplitCreditRequest')
    SplitCreditResponse = Shapes::StructureShape.new(name: 'SplitCreditResponse')
    SplitPortion = Shapes::StructureShape.new(name: 'SplitPortion')
    SplitPortionDescriptionString = Shapes::StringShape.new(name: 'SplitPortionDescriptionString')
    SplitPortions = Shapes::ListShape.new(name: 'SplitPortions')
    String = Shapes::StringShape.new(name: 'String')
    StringSearch = Shapes::StructureShape.new(name: 'StringSearch')
    StringSearches = Shapes::ListShape.new(name: 'StringSearches')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagResourceResponse = Shapes::StructureShape.new(name: 'TagResourceResponse')
    TagValues = Shapes::StructureShape.new(name: 'TagValues')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    TimePeriodList = Shapes::ListShape.new(name: 'TimePeriodList')
    TimeRange = Shapes::StructureShape.new(name: 'TimeRange')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    TransferCreditRequest = Shapes::StructureShape.new(name: 'TransferCreditRequest')
    TransferCreditResponse = Shapes::StructureShape.new(name: 'TransferCreditResponse')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UntagResourceResponse = Shapes::StructureShape.new(name: 'UntagResourceResponse')
    UpdateBillingPreferencesRequest = Shapes::StructureShape.new(name: 'UpdateBillingPreferencesRequest')
    UpdateBillingPreferencesResponse = Shapes::StructureShape.new(name: 'UpdateBillingPreferencesResponse')
    UpdateBillingViewRequest = Shapes::StructureShape.new(name: 'UpdateBillingViewRequest')
    UpdateBillingViewResponse = Shapes::StructureShape.new(name: 'UpdateBillingViewResponse')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionField = Shapes::StructureShape.new(name: 'ValidationExceptionField')
    ValidationExceptionFieldList = Shapes::ListShape.new(name: 'ValidationExceptionFieldList')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    Value = Shapes::StringShape.new(name: 'Value')
    Values = Shapes::ListShape.new(name: 'Values')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AccountList.member = Shapes::ShapeRef.new(shape: AccountId)

    ActiveTimeRange.add_member(:active_after_inclusive, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "activeAfterInclusive"))
    ActiveTimeRange.add_member(:active_before_inclusive, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "activeBeforeInclusive"))
    ActiveTimeRange.struct_class = Types::ActiveTimeRange

    AdditionalCharge.add_member(:description, Shapes::ShapeRef.new(shape: String, required: true, location_name: "description"))
    AdditionalCharge.add_member(:amount, Shapes::ShapeRef.new(shape: String, location_name: "amount"))
    AdditionalCharge.add_member(:charge_type, Shapes::ShapeRef.new(shape: String, location_name: "chargeType"))
    AdditionalCharge.struct_class = Types::AdditionalCharge

    AdditionalChargeList.member = Shapes::ShapeRef.new(shape: AdditionalCharge)

    AdditionalRecipient.add_member(:email, Shapes::ShapeRef.new(shape: SensitiveEmail, required: true, location_name: "email"))
    AdditionalRecipient.struct_class = Types::AdditionalRecipient

    AdditionalRecipients.member = Shapes::ShapeRef.new(shape: AdditionalRecipient)

    Amount.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    Amount.add_member(:currency_amount, Shapes::ShapeRef.new(shape: CurrencyAmount, required: true, location_name: "currencyAmount"))
    Amount.struct_class = Types::Amount

    ApproverDetails.add_member(:name, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "name"))
    ApproverDetails.add_member(:title, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "title"))
    ApproverDetails.add_member(:email, Shapes::ShapeRef.new(shape: SensitiveEmail, required: true, location_name: "email"))
    ApproverDetails.struct_class = Types::ApproverDetails

    AssociateContractRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    AssociateContractRequest.add_member(:contract_document_id, Shapes::ShapeRef.new(shape: ContractDocumentId, required: true, location_name: "contractDocumentId"))
    AssociateContractRequest.struct_class = Types::AssociateContractRequest

    AssociateContractResponse.struct_class = Types::AssociateContractResponse

    AssociateSourceViewsRequest.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    AssociateSourceViewsRequest.add_member(:source_views, Shapes::ShapeRef.new(shape: BillingViewSourceViewsList, required: true, location_name: "sourceViews"))
    AssociateSourceViewsRequest.struct_class = Types::AssociateSourceViewsRequest

    AssociateSourceViewsResponse.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    AssociateSourceViewsResponse.struct_class = Types::AssociateSourceViewsResponse

    AttestationDetails.add_member(:attestation_value, Shapes::ShapeRef.new(shape: AttestationValue, required: true, location_name: "attestationValue"))
    AttestationDetails.add_member(:investment_distributions, Shapes::ShapeRef.new(shape: InvestmentDistributions, location_name: "investmentDistributions"))
    AttestationDetails.struct_class = Types::AttestationDetails

    AttestationQuantities.member = Shapes::ShapeRef.new(shape: AttestationQuantity)

    AttestationQuantity.add_member(:attestation_volume, Shapes::ShapeRef.new(shape: AttestationQuantityAttestationVolumeString, required: true, location_name: "attestationVolume"))
    AttestationQuantity.add_member(:attestation_unit, Shapes::ShapeRef.new(shape: AttestationQuantityAttestationUnitString, required: true, location_name: "attestationUnit"))
    AttestationQuantity.struct_class = Types::AttestationQuantity

    AttestationValue.add_member(:attestation_amount, Shapes::ShapeRef.new(shape: Amount, location_name: "attestationAmount"))
    AttestationValue.add_member(:attestation_quantities, Shapes::ShapeRef.new(shape: AttestationQuantities, location_name: "attestationQuantities"))
    AttestationValue.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AttestationValue.add_member_subclass(:attestation_amount, Types::AttestationValue::AttestationAmount)
    AttestationValue.add_member_subclass(:attestation_quantities, Types::AttestationValue::AttestationQuantities)
    AttestationValue.add_member_subclass(:unknown, Types::AttestationValue::Unknown)
    AttestationValue.struct_class = Types::AttestationValue

    BillingFeatureFilter.add_member(:name, Shapes::ShapeRef.new(shape: BillingFeatureFilterName, location_name: "name"))
    BillingFeatureFilter.add_member(:value, Shapes::ShapeRef.new(shape: BillingFeatureFilterValues, location_name: "value"))
    BillingFeatureFilter.struct_class = Types::BillingFeatureFilter

    BillingFeatureFilterValues.member = Shapes::ShapeRef.new(shape: BillingFeatureFilterValue)

    BillingPeriod.add_member(:year, Shapes::ShapeRef.new(shape: BillingYear, required: true, location_name: "year"))
    BillingPeriod.add_member(:month, Shapes::ShapeRef.new(shape: Month, required: true, location_name: "month"))
    BillingPeriod.struct_class = Types::BillingPeriod

    BillingPreferenceForKey.add_member(:key, Shapes::ShapeRef.new(shape: PreferenceKey, required: true, location_name: "key"))
    BillingPreferenceForKey.add_member(:value, Shapes::ShapeRef.new(shape: PreferenceValue, required: true, location_name: "value"))
    BillingPreferenceForKey.struct_class = Types::BillingPreferenceForKey

    BillingPreferenceSummary.add_member(:feature, Shapes::ShapeRef.new(shape: BillingFeature, required: true, location_name: "feature"))
    BillingPreferenceSummary.add_member(:key, Shapes::ShapeRef.new(shape: PreferenceKey, required: true, location_name: "key"))
    BillingPreferenceSummary.add_member(:value, Shapes::ShapeRef.new(shape: PreferenceValue, required: true, location_name: "value"))
    BillingPreferenceSummary.add_member(:account_name, Shapes::ShapeRef.new(shape: AccountName, location_name: "accountName"))
    BillingPreferenceSummary.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "accountId"))
    BillingPreferenceSummary.add_member(:billing_period, Shapes::ShapeRef.new(shape: BillingPeriod, location_name: "billingPeriod"))
    BillingPreferenceSummary.struct_class = Types::BillingPreferenceSummary

    BillingPreferences.member = Shapes::ShapeRef.new(shape: BillingPreferenceSummary)

    BillingPreferencesPerKey.member = Shapes::ShapeRef.new(shape: BillingPreferenceForKey)

    BillingViewArnList.member = Shapes::ShapeRef.new(shape: BillingViewArn)

    BillingViewElement.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, location_name: "arn"))
    BillingViewElement.add_member(:name, Shapes::ShapeRef.new(shape: BillingViewName, location_name: "name"))
    BillingViewElement.add_member(:description, Shapes::ShapeRef.new(shape: BillingViewDescription, location_name: "description"))
    BillingViewElement.add_member(:billing_view_type, Shapes::ShapeRef.new(shape: BillingViewType, location_name: "billingViewType"))
    BillingViewElement.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "ownerAccountId"))
    BillingViewElement.add_member(:source_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "sourceAccountId"))
    BillingViewElement.add_member(:data_filter_expression, Shapes::ShapeRef.new(shape: Expression, location_name: "dataFilterExpression"))
    BillingViewElement.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    BillingViewElement.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    BillingViewElement.add_member(:derived_view_count, Shapes::ShapeRef.new(shape: Integer, location_name: "derivedViewCount"))
    BillingViewElement.add_member(:source_view_count, Shapes::ShapeRef.new(shape: Integer, location_name: "sourceViewCount"))
    BillingViewElement.add_member(:view_definition_last_updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "viewDefinitionLastUpdatedAt"))
    BillingViewElement.add_member(:health_status, Shapes::ShapeRef.new(shape: BillingViewHealthStatus, location_name: "healthStatus"))
    BillingViewElement.struct_class = Types::BillingViewElement

    BillingViewHealthStatus.add_member(:status_code, Shapes::ShapeRef.new(shape: BillingViewStatus, location_name: "statusCode"))
    BillingViewHealthStatus.add_member(:status_reasons, Shapes::ShapeRef.new(shape: BillingViewStatusReasons, location_name: "statusReasons"))
    BillingViewHealthStatus.struct_class = Types::BillingViewHealthStatus

    BillingViewHealthStatusException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    BillingViewHealthStatusException.struct_class = Types::BillingViewHealthStatusException

    BillingViewList.member = Shapes::ShapeRef.new(shape: BillingViewListElement)

    BillingViewListElement.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, location_name: "arn"))
    BillingViewListElement.add_member(:name, Shapes::ShapeRef.new(shape: BillingViewName, location_name: "name"))
    BillingViewListElement.add_member(:description, Shapes::ShapeRef.new(shape: BillingViewDescription, location_name: "description"))
    BillingViewListElement.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "ownerAccountId"))
    BillingViewListElement.add_member(:source_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "sourceAccountId"))
    BillingViewListElement.add_member(:billing_view_type, Shapes::ShapeRef.new(shape: BillingViewType, location_name: "billingViewType"))
    BillingViewListElement.add_member(:health_status, Shapes::ShapeRef.new(shape: BillingViewHealthStatus, location_name: "healthStatus"))
    BillingViewListElement.struct_class = Types::BillingViewListElement

    BillingViewSegmentTimeRange.add_member(:begin_date_inclusive, Shapes::ShapeRef.new(shape: Timestamp, location_name: "beginDateInclusive"))
    BillingViewSegmentTimeRange.add_member(:end_date_exclusive, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endDateExclusive"))
    BillingViewSegmentTimeRange.struct_class = Types::BillingViewSegmentTimeRange

    BillingViewSegmentsList.member = Shapes::ShapeRef.new(shape: BillingViewSegmentsListElement)

    BillingViewSegmentsListElement.add_member(:domain, Shapes::ShapeRef.new(shape: BillingDomain, location_name: "domain"))
    BillingViewSegmentsListElement.add_member(:time_range, Shapes::ShapeRef.new(shape: BillingViewSegmentTimeRange, location_name: "timeRange"))
    BillingViewSegmentsListElement.add_member(:billing_transfer_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "billingTransferAccountId"))
    BillingViewSegmentsListElement.add_member(:management_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "managementAccountId"))
    BillingViewSegmentsListElement.add_member(:billing_group_primary_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "billingGroupPrimaryAccountId"))
    BillingViewSegmentsListElement.struct_class = Types::BillingViewSegmentsListElement

    BillingViewSourceViewsList.member = Shapes::ShapeRef.new(shape: BillingViewArn)

    BillingViewStatusReasons.member = Shapes::ShapeRef.new(shape: BillingViewStatusReason)

    BillingViewTypeList.member = Shapes::ShapeRef.new(shape: BillingViewType)

    BusinessSupportAccountCharge.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    BusinessSupportAccountCharge.add_member(:support_plan_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "supportPlanName"))
    BusinessSupportAccountCharge.add_member(:total_charge, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalCharge"))
    BusinessSupportAccountCharge.add_member(:total_usage_basis, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalUsageBasis"))
    BusinessSupportAccountCharge.add_member(:tier_charges, Shapes::ShapeRef.new(shape: BusinessSupportTierChargeList, location_name: "tierCharges"))
    BusinessSupportAccountCharge.add_member(:support_discount, Shapes::ShapeRef.new(shape: BusinessSupportDiscount, location_name: "supportDiscount"))
    BusinessSupportAccountCharge.add_member(:support_eligible_spend_by_service, Shapes::ShapeRef.new(shape: BusinessSupportServiceSpendList, location_name: "supportEligibleSpendByService"))
    BusinessSupportAccountCharge.struct_class = Types::BusinessSupportAccountCharge

    BusinessSupportAccountChargeList.member = Shapes::ShapeRef.new(shape: BusinessSupportAccountCharge)

    BusinessSupportDiscount.add_member(:discount_amount, Shapes::ShapeRef.new(shape: String, location_name: "discountAmount"))
    BusinessSupportDiscount.add_member(:discount_percentage, Shapes::ShapeRef.new(shape: String, location_name: "discountPercentage"))
    BusinessSupportDiscount.add_member(:discount_type, Shapes::ShapeRef.new(shape: String, location_name: "discountType"))
    BusinessSupportDiscount.add_member(:discount_source, Shapes::ShapeRef.new(shape: String, location_name: "discountSource"))
    BusinessSupportDiscount.struct_class = Types::BusinessSupportDiscount

    BusinessSupportServiceSpend.add_member(:contributing_service, Shapes::ShapeRef.new(shape: String, required: true, location_name: "contributingService"))
    BusinessSupportServiceSpend.add_member(:item_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "itemType"))
    BusinessSupportServiceSpend.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    BusinessSupportServiceSpend.add_member(:charge_amount, Shapes::ShapeRef.new(shape: String, required: true, location_name: "chargeAmount"))
    BusinessSupportServiceSpend.add_member(:currency, Shapes::ShapeRef.new(shape: String, required: true, location_name: "currency"))
    BusinessSupportServiceSpend.struct_class = Types::BusinessSupportServiceSpend

    BusinessSupportServiceSpendList.member = Shapes::ShapeRef.new(shape: BusinessSupportServiceSpend)

    BusinessSupportSubscriptionContract.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    BusinessSupportSubscriptionContract.add_member(:plan_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "planName"))
    BusinessSupportSubscriptionContract.add_member(:contract_start_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "contractStartDate"))
    BusinessSupportSubscriptionContract.add_member(:contract_end_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "contractEndDate"))
    BusinessSupportSubscriptionContract.struct_class = Types::BusinessSupportSubscriptionContract

    BusinessSupportSubscriptionContractList.member = Shapes::ShapeRef.new(shape: BusinessSupportSubscriptionContract)

    BusinessSupportTierCharge.add_member(:tier_description, Shapes::ShapeRef.new(shape: String, required: true, location_name: "tierDescription"))
    BusinessSupportTierCharge.add_member(:tier_rate, Shapes::ShapeRef.new(shape: String, required: true, location_name: "tierRate"))
    BusinessSupportTierCharge.add_member(:usage_slice, Shapes::ShapeRef.new(shape: String, required: true, location_name: "usageSlice"))
    BusinessSupportTierCharge.add_member(:tier_charge, Shapes::ShapeRef.new(shape: String, required: true, location_name: "tierCharge"))
    BusinessSupportTierCharge.add_member(:charge_period_start_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "chargePeriodStartDate"))
    BusinessSupportTierCharge.add_member(:charge_period_end_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "chargePeriodEndDate"))
    BusinessSupportTierCharge.struct_class = Types::BusinessSupportTierCharge

    BusinessSupportTierChargeList.member = Shapes::ShapeRef.new(shape: BusinessSupportTierCharge)

    CancelContractualInvestmentAttestationRequest.add_member(:attestation_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "attestationId"))
    CancelContractualInvestmentAttestationRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    CancelContractualInvestmentAttestationRequest.add_member(:reason, Shapes::ShapeRef.new(shape: CancellationReason, required: true, location_name: "reason"))
    CancelContractualInvestmentAttestationRequest.struct_class = Types::CancelContractualInvestmentAttestationRequest

    CancelContractualInvestmentAttestationResponse.struct_class = Types::CancelContractualInvestmentAttestationResponse

    ChargeAccount.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    ChargeAccount.add_member(:charge_percentage, Shapes::ShapeRef.new(shape: String, required: true, location_name: "chargePercentage"))
    ChargeAccount.struct_class = Types::ChargeAccount

    ChargeAccountList.member = Shapes::ShapeRef.new(shape: ChargeAccount)

    ChildCredit.add_member(:credit_id, Shapes::ShapeRef.new(shape: CreditId, location_name: "creditId"))
    ChildCredit.add_member(:amount, Shapes::ShapeRef.new(shape: DecimalAmountString, required: true, location_name: "amount"))
    ChildCredit.struct_class = Types::ChildCredit

    ChildCredits.member = Shapes::ShapeRef.new(shape: ChildCredit)

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "resourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "resourceType"))
    ConflictException.struct_class = Types::ConflictException

    ContractAccount.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    ContractAccount.add_member(:is_gdn, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "isGdn"))
    ContractAccount.struct_class = Types::ContractAccount

    ContractAccountList.member = Shapes::ShapeRef.new(shape: ContractAccount)

    ContractDetails.add_member(:private_pricing_addendum, Shapes::ShapeRef.new(shape: PrivatePricingAddendum, location_name: "privatePricingAddendum"))
    ContractDetails.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ContractDetails.add_member_subclass(:private_pricing_addendum, Types::ContractDetails::PrivatePricingAddendum)
    ContractDetails.add_member_subclass(:unknown, Types::ContractDetails::Unknown)
    ContractDetails.struct_class = Types::ContractDetails

    ContractRestrictions.member = Shapes::ShapeRef.new(shape: ContractRestriction)

    ContractSummaries.member = Shapes::ShapeRef.new(shape: ContractSummary)

    ContractSummary.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    ContractSummary.add_member(:contract_term, Shapes::ShapeRef.new(shape: Interval, required: true, location_name: "contractTerm"))
    ContractSummary.add_member(:contract_type, Shapes::ShapeRef.new(shape: ContractType, location_name: "contractType"))
    ContractSummary.add_member(:association_status, Shapes::ShapeRef.new(shape: AssociationStatus, required: true, location_name: "associationStatus"))
    ContractSummary.add_member(:last_updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastUpdatedAt"))
    ContractSummary.struct_class = Types::ContractSummary

    CostCategoryValues.add_member(:key, Shapes::ShapeRef.new(shape: CostCategoryName, required: true, location_name: "key"))
    CostCategoryValues.add_member(:values, Shapes::ShapeRef.new(shape: Values, required: true, location_name: "values"))
    CostCategoryValues.struct_class = Types::CostCategoryValues

    CreateBillingViewRequest.add_member(:name, Shapes::ShapeRef.new(shape: BillingViewName, required: true, location_name: "name"))
    CreateBillingViewRequest.add_member(:description, Shapes::ShapeRef.new(shape: BillingViewDescription, location_name: "description"))
    CreateBillingViewRequest.add_member(:source_views, Shapes::ShapeRef.new(shape: BillingViewSourceViewsList, required: true, location_name: "sourceViews"))
    CreateBillingViewRequest.add_member(:data_filter_expression, Shapes::ShapeRef.new(shape: Expression, location_name: "dataFilterExpression"))
    CreateBillingViewRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateBillingViewRequest.add_member(:resource_tags, Shapes::ShapeRef.new(shape: ResourceTagList, location_name: "resourceTags"))
    CreateBillingViewRequest.struct_class = Types::CreateBillingViewRequest

    CreateBillingViewResponse.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    CreateBillingViewResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    CreateBillingViewResponse.struct_class = Types::CreateBillingViewResponse

    CreateContractualInvestmentAttestationRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    CreateContractualInvestmentAttestationRequest.add_member(:investment_summary_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentSummaryId"))
    CreateContractualInvestmentAttestationRequest.add_member(:investment_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentId"))
    CreateContractualInvestmentAttestationRequest.add_member(:contract_document_id, Shapes::ShapeRef.new(shape: ContractDocumentId, required: true, location_name: "contractDocumentId"))
    CreateContractualInvestmentAttestationRequest.add_member(:approver_details, Shapes::ShapeRef.new(shape: ApproverDetails, required: true, location_name: "approverDetails"))
    CreateContractualInvestmentAttestationRequest.add_member(:investment_disbursed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "investmentDisbursedAt"))
    CreateContractualInvestmentAttestationRequest.add_member(:attestation_details, Shapes::ShapeRef.new(shape: AttestationDetails, required: true, location_name: "attestationDetails"))
    CreateContractualInvestmentAttestationRequest.add_member(:additional_recipients, Shapes::ShapeRef.new(shape: AdditionalRecipients, location_name: "additionalRecipients"))
    CreateContractualInvestmentAttestationRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: AttestationClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateContractualInvestmentAttestationRequest.struct_class = Types::CreateContractualInvestmentAttestationRequest

    CreateContractualInvestmentAttestationResponse.add_member(:attestation_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "attestationId"))
    CreateContractualInvestmentAttestationResponse.struct_class = Types::CreateContractualInvestmentAttestationResponse

    CreditAllocationHistoryEntry.add_member(:credit_id, Shapes::ShapeRef.new(shape: CreditId, required: true, location_name: "creditId"))
    CreditAllocationHistoryEntry.add_member(:credit_amount, Shapes::ShapeRef.new(shape: Amount, required: true, location_name: "creditAmount"))
    CreditAllocationHistoryEntry.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    CreditAllocationHistoryEntry.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    CreditAllocationHistoryEntry.add_member(:applied_service_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "appliedServiceName"))
    CreditAllocationHistoryEntry.add_member(:billing_month, Shapes::ShapeRef.new(shape: BillingMonth, required: true, location_name: "billingMonth"))
    CreditAllocationHistoryEntry.add_member(:is_estimated_bill, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "isEstimatedBill"))
    CreditAllocationHistoryEntry.struct_class = Types::CreditAllocationHistoryEntry

    CreditAllocationHistoryList.member = Shapes::ShapeRef.new(shape: CreditAllocationHistoryEntry)

    CreditData.add_member(:credit_id, Shapes::ShapeRef.new(shape: CreditId, required: true, location_name: "creditId"))
    CreditData.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    CreditData.add_member(:credit_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "creditType"))
    CreditData.add_member(:initial_amount, Shapes::ShapeRef.new(shape: Amount, required: true, location_name: "initialAmount"))
    CreditData.add_member(:remaining_amount, Shapes::ShapeRef.new(shape: Amount, required: true, location_name: "remainingAmount"))
    CreditData.add_member(:estimated_amount, Shapes::ShapeRef.new(shape: Amount, location_name: "estimatedAmount"))
    CreditData.add_member(:applicable_product_names, Shapes::ShapeRef.new(shape: ProductNames, location_name: "applicableProductNames"))
    CreditData.add_member(:description, Shapes::ShapeRef.new(shape: String, required: true, location_name: "description"))
    CreditData.add_member(:start_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startDate"))
    CreditData.add_member(:end_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endDate"))
    CreditData.add_member(:exhaust_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "exhaustDate"))
    CreditData.add_member(:application_type, Shapes::ShapeRef.new(shape: ApplicationType, location_name: "applicationType"))
    CreditData.add_member(:shareable_accounts, Shapes::ShapeRef.new(shape: ShareableAccountIds, location_name: "shareableAccounts"))
    CreditData.add_member(:account_has_credit_sharing_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "accountHasCreditSharingEnabled"))
    CreditData.add_member(:credit_console_visibility, Shapes::ShapeRef.new(shape: String, location_name: "creditConsoleVisibility"))
    CreditData.add_member(:credit_sharing_type, Shapes::ShapeRef.new(shape: CreditSharingType, location_name: "creditSharingType"))
    CreditData.add_member(:cost_category_arn, Shapes::ShapeRef.new(shape: String, location_name: "costCategoryArn"))
    CreditData.add_member(:rule_name, Shapes::ShapeRef.new(shape: String, location_name: "ruleName"))
    CreditData.add_member(:credit_status, Shapes::ShapeRef.new(shape: CreditStatus, location_name: "creditStatus"))
    CreditData.add_member(:purchase_type_applications, Shapes::ShapeRef.new(shape: PurchaseTypeApplications, location_name: "purchaseTypeApplications"))
    CreditData.struct_class = Types::CreditData

    CreditDataList.member = Shapes::ShapeRef.new(shape: CreditData)

    DeleteBillingViewRequest.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    DeleteBillingViewRequest.add_member(:force, Shapes::ShapeRef.new(shape: Boolean, location_name: "force"))
    DeleteBillingViewRequest.struct_class = Types::DeleteBillingViewRequest

    DeleteBillingViewResponse.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    DeleteBillingViewResponse.struct_class = Types::DeleteBillingViewResponse

    DimensionValues.add_member(:key, Shapes::ShapeRef.new(shape: Dimension, required: true, location_name: "key"))
    DimensionValues.add_member(:values, Shapes::ShapeRef.new(shape: Values, required: true, location_name: "values"))
    DimensionValues.struct_class = Types::DimensionValues

    DisassociateContractRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    DisassociateContractRequest.struct_class = Types::DisassociateContractRequest

    DisassociateContractResponse.struct_class = Types::DisassociateContractResponse

    DisassociateSourceViewsRequest.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    DisassociateSourceViewsRequest.add_member(:source_views, Shapes::ShapeRef.new(shape: BillingViewSourceViewsList, required: true, location_name: "sourceViews"))
    DisassociateSourceViewsRequest.struct_class = Types::DisassociateSourceViewsRequest

    DisassociateSourceViewsResponse.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    DisassociateSourceViewsResponse.struct_class = Types::DisassociateSourceViewsResponse

    EnterpriseSupportTimePeriod.add_member(:begin_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "beginDate"))
    EnterpriseSupportTimePeriod.add_member(:end_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endDate"))
    EnterpriseSupportTimePeriod.struct_class = Types::EnterpriseSupportTimePeriod

    Expression.add_member(:dimensions, Shapes::ShapeRef.new(shape: DimensionValues, location_name: "dimensions"))
    Expression.add_member(:tags, Shapes::ShapeRef.new(shape: TagValues, location_name: "tags"))
    Expression.add_member(:cost_categories, Shapes::ShapeRef.new(shape: CostCategoryValues, location_name: "costCategories"))
    Expression.add_member(:time_range, Shapes::ShapeRef.new(shape: TimeRange, location_name: "timeRange"))
    Expression.struct_class = Types::Expression

    FailedMonthsList.member = Shapes::ShapeRef.new(shape: BillingMonth)

    GetBillingPreferencesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    GetBillingPreferencesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: GetBillingPreferencesRequestMaxResultsInteger, location_name: "maxResults"))
    GetBillingPreferencesRequest.add_member(:features, Shapes::ShapeRef.new(shape: GetBillingPreferencesRequestFeaturesList, required: true, location_name: "features"))
    GetBillingPreferencesRequest.add_member(:filters, Shapes::ShapeRef.new(shape: GetBillingPreferencesRequestFiltersList, location_name: "filters"))
    GetBillingPreferencesRequest.struct_class = Types::GetBillingPreferencesRequest

    GetBillingPreferencesRequestFeaturesList.member = Shapes::ShapeRef.new(shape: BillingFeature)

    GetBillingPreferencesRequestFiltersList.member = Shapes::ShapeRef.new(shape: BillingFeatureFilter)

    GetBillingPreferencesResponse.add_member(:billing_preferences, Shapes::ShapeRef.new(shape: BillingPreferences, required: true, location_name: "billingPreferences"))
    GetBillingPreferencesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    GetBillingPreferencesResponse.struct_class = Types::GetBillingPreferencesResponse

    GetBillingViewRequest.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    GetBillingViewRequest.struct_class = Types::GetBillingViewRequest

    GetBillingViewResponse.add_member(:billing_view, Shapes::ShapeRef.new(shape: BillingViewElement, required: true, location_name: "billingView"))
    GetBillingViewResponse.struct_class = Types::GetBillingViewResponse

    GetContractInformationRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    GetContractInformationRequest.struct_class = Types::GetContractInformationRequest

    GetContractInformationResponse.add_member(:contract, Shapes::ShapeRef.new(shape: ContractDetails, required: true, location_name: "contract"))
    GetContractInformationResponse.struct_class = Types::GetContractInformationResponse

    GetCreditAllocationHistoryRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    GetCreditAllocationHistoryRequest.add_member(:credit_id, Shapes::ShapeRef.new(shape: Long, location_name: "creditId"))
    GetCreditAllocationHistoryRequest.add_member(:start_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startDate"))
    GetCreditAllocationHistoryRequest.add_member(:end_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "endDate"))
    GetCreditAllocationHistoryRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    GetCreditAllocationHistoryRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: GetCreditAllocationHistoryRequestMaxResultsInteger, location_name: "maxResults"))
    GetCreditAllocationHistoryRequest.struct_class = Types::GetCreditAllocationHistoryRequest

    GetCreditAllocationHistoryResponse.add_member(:credit_allocation_history_list, Shapes::ShapeRef.new(shape: CreditAllocationHistoryList, location_name: "creditAllocationHistoryList"))
    GetCreditAllocationHistoryResponse.add_member(:partial_results, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "partialResults"))
    GetCreditAllocationHistoryResponse.add_member(:failed_months, Shapes::ShapeRef.new(shape: FailedMonthsList, location_name: "failedMonths"))
    GetCreditAllocationHistoryResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    GetCreditAllocationHistoryResponse.struct_class = Types::GetCreditAllocationHistoryResponse

    GetCreditsRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "accountId"))
    GetCreditsRequest.add_member(:start_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startDate"))
    GetCreditsRequest.add_member(:end_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endDate"))
    GetCreditsRequest.add_member(:payer_account_flag, Shapes::ShapeRef.new(shape: Boolean, location_name: "payerAccountFlag"))
    GetCreditsRequest.struct_class = Types::GetCreditsRequest

    GetCreditsResponse.add_member(:credits, Shapes::ShapeRef.new(shape: CreditDataList, location_name: "credits"))
    GetCreditsResponse.struct_class = Types::GetCreditsResponse

    GetEnterpriseSupportChargeSummaryRequest.add_member(:billing_month, Shapes::ShapeRef.new(shape: EnterpriseSupportBillingMonth, required: true, location_name: "billingMonth"))
    GetEnterpriseSupportChargeSummaryRequest.struct_class = Types::GetEnterpriseSupportChargeSummaryRequest

    GetEnterpriseSupportChargeSummaryResponse.add_member(:payer_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "payerAccountId"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:billing_month, Shapes::ShapeRef.new(shape: EnterpriseSupportBillingMonth, required: true, location_name: "billingMonth"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:billing_period_start_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "billingPeriodStartDate"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:billing_period_end_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "billingPeriodEndDate"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:is_estimated, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "isEstimated"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:bill_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "billDate"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:support_charge, Shapes::ShapeRef.new(shape: String, required: true, location_name: "supportCharge"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:total_support_charge, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportCharge"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:support_discount, Shapes::ShapeRef.new(shape: String, required: true, location_name: "supportDiscount"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:total_support_eligible_spend, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportEligibleSpend"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:total_support_eligible_usage_spend, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportEligibleUsageSpend"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:total_support_eligible_reserved_instance_spend, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportEligibleReservedInstanceSpend"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:total_support_eligible_savings_plan_spend, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportEligibleSavingsPlanSpend"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:support_charge_percentage, Shapes::ShapeRef.new(shape: String, required: true, location_name: "supportChargePercentage"))
    GetEnterpriseSupportChargeSummaryResponse.add_member(:support_effective_pricing_plan, Shapes::ShapeRef.new(shape: PricingPlan, required: true, location_name: "supportEffectivePricingPlan"))
    GetEnterpriseSupportChargeSummaryResponse.struct_class = Types::GetEnterpriseSupportChargeSummaryResponse

    GetEnterpriseSupportContractDetailsRequest.add_member(:billing_month, Shapes::ShapeRef.new(shape: EnterpriseSupportBillingMonth, required: true, location_name: "billingMonth"))
    GetEnterpriseSupportContractDetailsRequest.struct_class = Types::GetEnterpriseSupportContractDetailsRequest

    GetEnterpriseSupportContractDetailsResponse.add_member(:is_contract_active, Shapes::ShapeRef.new(shape: Boolean, location_name: "isContractActive"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:support_allocation_method, Shapes::ShapeRef.new(shape: String, required: true, location_name: "supportAllocationMethod"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:support_reserved_instance_amortization_start_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "supportReservedInstanceAmortizationStartDate"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:support_reserved_instance_treatment_method, Shapes::ShapeRef.new(shape: String, location_name: "supportReservedInstanceTreatmentMethod"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:support_savings_plans_amortization_start_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "supportSavingsPlansAmortizationStartDate"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:support_savings_plans_treatment_method, Shapes::ShapeRef.new(shape: String, location_name: "supportSavingsPlansTreatmentMethod"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:support_prorate_start_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "supportProrateStartDate"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:contract_payer_account_ids, Shapes::ShapeRef.new(shape: ContractAccountList, required: true, location_name: "contractPayerAccountIds"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:charged_payer_account_ids, Shapes::ShapeRef.new(shape: ChargeAccountList, required: true, location_name: "chargedPayerAccountIds"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:additional_support_charge, Shapes::ShapeRef.new(shape: AdditionalChargeList, location_name: "additionalSupportCharge"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:additional_support_eligible_usage_spend, Shapes::ShapeRef.new(shape: AdditionalChargeList, location_name: "additionalSupportEligibleUsageSpend"))
    GetEnterpriseSupportContractDetailsResponse.add_member(:pricing_plans, Shapes::ShapeRef.new(shape: PricingPlanList, required: true, location_name: "pricingPlans"))
    GetEnterpriseSupportContractDetailsResponse.struct_class = Types::GetEnterpriseSupportContractDetailsResponse

    GetResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    GetResourcePolicyRequest.struct_class = Types::GetResourcePolicyRequest

    GetResourcePolicyResponse.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    GetResourcePolicyResponse.add_member(:policy, Shapes::ShapeRef.new(shape: PolicyDocument, location_name: "policy"))
    GetResourcePolicyResponse.struct_class = Types::GetResourcePolicyResponse

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    Interval.add_member(:start_date_inclusive, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startDateInclusive"))
    Interval.add_member(:end_date_inclusive, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "endDateInclusive"))
    Interval.struct_class = Types::Interval

    Investment.add_member(:milestone_based_investment, Shapes::ShapeRef.new(shape: MilestoneBasedInvestment, location_name: "milestoneBasedInvestment"))
    Investment.add_member(:outcome_based_investment, Shapes::ShapeRef.new(shape: OutcomeBasedInvestment, location_name: "outcomeBasedInvestment"))
    Investment.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Investment.add_member_subclass(:milestone_based_investment, Types::Investment::MilestoneBasedInvestment)
    Investment.add_member_subclass(:outcome_based_investment, Types::Investment::OutcomeBasedInvestment)
    Investment.add_member_subclass(:unknown, Types::Investment::Unknown)
    Investment.struct_class = Types::Investment

    InvestmentAttestation.add_member(:attestation_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "attestationId"))
    InvestmentAttestation.add_member(:investment_name, Shapes::ShapeRef.new(shape: InvestmentAttestationInvestmentNameString, required: true, location_name: "investmentName"))
    InvestmentAttestation.add_member(:outcome_description, Shapes::ShapeRef.new(shape: InvestmentAttestationOutcomeDescriptionString, required: true, location_name: "outcomeDescription"))
    InvestmentAttestation.add_member(:investment_summary_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentSummaryId"))
    InvestmentAttestation.add_member(:investment_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentId"))
    InvestmentAttestation.add_member(:attested_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "attestedAt"))
    InvestmentAttestation.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    InvestmentAttestation.add_member(:attestation_status, Shapes::ShapeRef.new(shape: InvestmentAttestationStatus, required: true, location_name: "attestationStatus"))
    InvestmentAttestation.add_member(:investment_disbursed_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "investmentDisbursedAt"))
    InvestmentAttestation.add_member(:attested_value, Shapes::ShapeRef.new(shape: Amount, location_name: "attestedValue"))
    InvestmentAttestation.add_member(:investment_distributions, Shapes::ShapeRef.new(shape: InvestmentDistributions, location_name: "investmentDistributions"))
    InvestmentAttestation.add_member(:rejection_reasons, Shapes::ShapeRef.new(shape: RejectionReasons, location_name: "rejectionReasons"))
    InvestmentAttestation.add_member(:is_cancellable, Shapes::ShapeRef.new(shape: Boolean, location_name: "isCancellable"))
    InvestmentAttestation.struct_class = Types::InvestmentAttestation

    InvestmentAttestations.member = Shapes::ShapeRef.new(shape: InvestmentAttestation)

    InvestmentDistribution.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    InvestmentDistribution.add_member(:investment_amount, Shapes::ShapeRef.new(shape: Amount, required: true, location_name: "investmentAmount"))
    InvestmentDistribution.struct_class = Types::InvestmentDistribution

    InvestmentDistributions.member = Shapes::ShapeRef.new(shape: InvestmentDistribution)

    InvestmentMultiplier.add_member(:value, Shapes::ShapeRef.new(shape: InvestmentMultiplierValueString, required: true, location_name: "value"))
    InvestmentMultiplier.add_member(:investment_attestation_input_unit, Shapes::ShapeRef.new(shape: InvestmentMultiplierInvestmentAttestationInputUnitString, required: true, location_name: "investmentAttestationInputUnit"))
    InvestmentMultiplier.add_member(:multiplier_type, Shapes::ShapeRef.new(shape: MultiplierType, required: true, location_name: "multiplierType"))
    InvestmentMultiplier.struct_class = Types::InvestmentMultiplier

    InvestmentMultipliers.member = Shapes::ShapeRef.new(shape: InvestmentMultiplier)

    InvestmentRestriction.add_member(:amount, Shapes::ShapeRef.new(shape: Amount, required: true, location_name: "amount"))
    InvestmentRestriction.struct_class = Types::InvestmentRestriction

    InvestmentRestrictions.member = Shapes::ShapeRef.new(shape: InvestmentRestriction)

    InvestmentSummaries.member = Shapes::ShapeRef.new(shape: InvestmentSummary)

    InvestmentSummary.add_member(:investment_summary_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentSummaryId"))
    InvestmentSummary.add_member(:investment_name, Shapes::ShapeRef.new(shape: InvestmentSummaryInvestmentNameString, required: true, location_name: "investmentName"))
    InvestmentSummary.add_member(:investment_type, Shapes::ShapeRef.new(shape: InvestmentType, required: true, location_name: "investmentType"))
    InvestmentSummary.add_member(:max_allowed_investment_disbursement_value, Shapes::ShapeRef.new(shape: Amount, location_name: "maxAllowedInvestmentDisbursementValue"))
    InvestmentSummary.struct_class = Types::InvestmentSummary

    Investments.member = Shapes::ShapeRef.new(shape: Investment)

    LegalEntities.member = Shapes::ShapeRef.new(shape: LegalEntity)

    LegalEntity.add_member(:legal_entity_name, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "legalEntityName"))
    LegalEntity.struct_class = Types::LegalEntity

    LinkedAccountCharge.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "accountId"))
    LinkedAccountCharge.add_member(:payer_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "payerAccountId"))
    LinkedAccountCharge.add_member(:account_type, Shapes::ShapeRef.new(shape: String, location_name: "accountType"))
    LinkedAccountCharge.add_member(:billable_seconds, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "billableSeconds"))
    LinkedAccountCharge.add_member(:total_seconds, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "totalSeconds"))
    LinkedAccountCharge.add_member(:total_support_eligible_spend, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportEligibleSpend"))
    LinkedAccountCharge.add_member(:prorated_total_support_eligible_spend, Shapes::ShapeRef.new(shape: String, required: true, location_name: "proratedTotalSupportEligibleSpend"))
    LinkedAccountCharge.add_member(:linked_time_periods, Shapes::ShapeRef.new(shape: TimePeriodList, location_name: "linkedTimePeriods"))
    LinkedAccountCharge.add_member(:subscription_time_periods, Shapes::ShapeRef.new(shape: TimePeriodList, location_name: "subscriptionTimePeriods"))
    LinkedAccountCharge.add_member(:total_support_eligible_reserved_instance_spend, Shapes::ShapeRef.new(shape: String, location_name: "totalSupportEligibleReservedInstanceSpend"))
    LinkedAccountCharge.add_member(:total_support_eligible_savings_plan_spend, Shapes::ShapeRef.new(shape: String, location_name: "totalSupportEligibleSavingsPlanSpend"))
    LinkedAccountCharge.add_member(:support_eligible_spend_by_service, Shapes::ShapeRef.new(shape: ServiceLevelAccountUsageList, location_name: "supportEligibleSpendByService"))
    LinkedAccountCharge.struct_class = Types::LinkedAccountCharge

    LinkedAccountChargeList.member = Shapes::ShapeRef.new(shape: LinkedAccountCharge)

    ListBillingViewSegmentsRequest.add_member(:time_range, Shapes::ShapeRef.new(shape: BillingViewSegmentTimeRange, location_name: "timeRange"))
    ListBillingViewSegmentsRequest.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, location_name: "arn"))
    ListBillingViewSegmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: BillingViewsMaxResults, location_name: "maxResults"))
    ListBillingViewSegmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBillingViewSegmentsRequest.struct_class = Types::ListBillingViewSegmentsRequest

    ListBillingViewSegmentsResponse.add_member(:items, Shapes::ShapeRef.new(shape: BillingViewSegmentsList, required: true, location_name: "items"))
    ListBillingViewSegmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBillingViewSegmentsResponse.struct_class = Types::ListBillingViewSegmentsResponse

    ListBillingViewsRequest.add_member(:active_time_range, Shapes::ShapeRef.new(shape: ActiveTimeRange, location_name: "activeTimeRange"))
    ListBillingViewsRequest.add_member(:arns, Shapes::ShapeRef.new(shape: BillingViewArnList, location_name: "arns"))
    ListBillingViewsRequest.add_member(:billing_view_types, Shapes::ShapeRef.new(shape: BillingViewTypeList, location_name: "billingViewTypes"))
    ListBillingViewsRequest.add_member(:names, Shapes::ShapeRef.new(shape: StringSearches, location_name: "names"))
    ListBillingViewsRequest.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "ownerAccountId"))
    ListBillingViewsRequest.add_member(:source_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "sourceAccountId"))
    ListBillingViewsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: BillingViewsMaxResults, location_name: "maxResults"))
    ListBillingViewsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBillingViewsRequest.struct_class = Types::ListBillingViewsRequest

    ListBillingViewsResponse.add_member(:billing_views, Shapes::ShapeRef.new(shape: BillingViewList, required: true, location_name: "billingViews"))
    ListBillingViewsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBillingViewsResponse.struct_class = Types::ListBillingViewsResponse

    ListBusinessSupportAccountChargesRequest.add_member(:billing_month, Shapes::ShapeRef.new(shape: BusinessSupportBillingMonth, required: true, location_name: "billingMonth"))
    ListBusinessSupportAccountChargesRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "accountId"))
    ListBusinessSupportAccountChargesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListBusinessSupportAccountChargesRequestMaxResultsInteger, location_name: "maxResults"))
    ListBusinessSupportAccountChargesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBusinessSupportAccountChargesRequest.struct_class = Types::ListBusinessSupportAccountChargesRequest

    ListBusinessSupportAccountChargesResponse.add_member(:billing_month, Shapes::ShapeRef.new(shape: BusinessSupportBillingMonth, required: true, location_name: "billingMonth"))
    ListBusinessSupportAccountChargesResponse.add_member(:is_estimated, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "isEstimated"))
    ListBusinessSupportAccountChargesResponse.add_member(:total_support_charge, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportCharge"))
    ListBusinessSupportAccountChargesResponse.add_member(:total_support_eligible_spend, Shapes::ShapeRef.new(shape: String, required: true, location_name: "totalSupportEligibleSpend"))
    ListBusinessSupportAccountChargesResponse.add_member(:account_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "accountCount"))
    ListBusinessSupportAccountChargesResponse.add_member(:account_charges, Shapes::ShapeRef.new(shape: BusinessSupportAccountChargeList, required: true, location_name: "accountCharges"))
    ListBusinessSupportAccountChargesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBusinessSupportAccountChargesResponse.struct_class = Types::ListBusinessSupportAccountChargesResponse

    ListBusinessSupportSubscriptionHistoryRequest.add_member(:billing_month, Shapes::ShapeRef.new(shape: BusinessSupportBillingMonth, location_name: "billingMonth"))
    ListBusinessSupportSubscriptionHistoryRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "accountId"))
    ListBusinessSupportSubscriptionHistoryRequest.add_member(:start_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startDate"))
    ListBusinessSupportSubscriptionHistoryRequest.add_member(:end_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endDate"))
    ListBusinessSupportSubscriptionHistoryRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListBusinessSupportSubscriptionHistoryRequestMaxResultsInteger, location_name: "maxResults"))
    ListBusinessSupportSubscriptionHistoryRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBusinessSupportSubscriptionHistoryRequest.struct_class = Types::ListBusinessSupportSubscriptionHistoryRequest

    ListBusinessSupportSubscriptionHistoryResponse.add_member(:subscription_contracts, Shapes::ShapeRef.new(shape: BusinessSupportSubscriptionContractList, required: true, location_name: "subscriptionContracts"))
    ListBusinessSupportSubscriptionHistoryResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListBusinessSupportSubscriptionHistoryResponse.struct_class = Types::ListBusinessSupportSubscriptionHistoryResponse

    ListContractsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListContractsRequestMaxResultsInteger, location_name: "maxResults"))
    ListContractsRequest.struct_class = Types::ListContractsRequest

    ListContractsResponse.add_member(:items, Shapes::ShapeRef.new(shape: ContractSummaries, required: true, location_name: "items"))
    ListContractsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractsResponse.struct_class = Types::ListContractsResponse

    ListContractualInvestmentAttestationsRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    ListContractualInvestmentAttestationsRequest.add_member(:investment_summary_id, Shapes::ShapeRef.new(shape: IdentifierString, location_name: "investmentSummaryId"))
    ListContractualInvestmentAttestationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractualInvestmentAttestationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListContractualInvestmentAttestationsRequestMaxResultsInteger, location_name: "maxResults"))
    ListContractualInvestmentAttestationsRequest.struct_class = Types::ListContractualInvestmentAttestationsRequest

    ListContractualInvestmentAttestationsResponse.add_member(:items, Shapes::ShapeRef.new(shape: InvestmentAttestations, required: true, location_name: "items"))
    ListContractualInvestmentAttestationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractualInvestmentAttestationsResponse.struct_class = Types::ListContractualInvestmentAttestationsResponse

    ListContractualInvestmentSummariesRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    ListContractualInvestmentSummariesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractualInvestmentSummariesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListContractualInvestmentSummariesRequestMaxResultsInteger, location_name: "maxResults"))
    ListContractualInvestmentSummariesRequest.struct_class = Types::ListContractualInvestmentSummariesRequest

    ListContractualInvestmentSummariesResponse.add_member(:items, Shapes::ShapeRef.new(shape: InvestmentSummaries, required: true, location_name: "items"))
    ListContractualInvestmentSummariesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractualInvestmentSummariesResponse.struct_class = Types::ListContractualInvestmentSummariesResponse

    ListContractualInvestmentsRequest.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    ListContractualInvestmentsRequest.add_member(:investment_summary_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentSummaryId"))
    ListContractualInvestmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractualInvestmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListContractualInvestmentsRequestMaxResultsInteger, location_name: "maxResults"))
    ListContractualInvestmentsRequest.struct_class = Types::ListContractualInvestmentsRequest

    ListContractualInvestmentsResponse.add_member(:items, Shapes::ShapeRef.new(shape: Investments, required: true, location_name: "items"))
    ListContractualInvestmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListContractualInvestmentsResponse.struct_class = Types::ListContractualInvestmentsResponse

    ListEnterpriseSupportLinkedAccountChargesRequest.add_member(:billing_month, Shapes::ShapeRef.new(shape: EnterpriseSupportBillingMonth, required: true, location_name: "billingMonth"))
    ListEnterpriseSupportLinkedAccountChargesRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "accountId"))
    ListEnterpriseSupportLinkedAccountChargesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListEnterpriseSupportLinkedAccountChargesRequestMaxResultsInteger, location_name: "maxResults"))
    ListEnterpriseSupportLinkedAccountChargesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListEnterpriseSupportLinkedAccountChargesRequest.struct_class = Types::ListEnterpriseSupportLinkedAccountChargesRequest

    ListEnterpriseSupportLinkedAccountChargesResponse.add_member(:linked_account, Shapes::ShapeRef.new(shape: LinkedAccountChargeList, required: true, location_name: "linkedAccount"))
    ListEnterpriseSupportLinkedAccountChargesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListEnterpriseSupportLinkedAccountChargesResponse.struct_class = Types::ListEnterpriseSupportLinkedAccountChargesResponse

    ListSourceViewsForBillingViewRequest.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    ListSourceViewsForBillingViewRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: BillingViewsMaxResults, location_name: "maxResults"))
    ListSourceViewsForBillingViewRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListSourceViewsForBillingViewRequest.struct_class = Types::ListSourceViewsForBillingViewRequest

    ListSourceViewsForBillingViewResponse.add_member(:source_views, Shapes::ShapeRef.new(shape: BillingViewSourceViewsList, required: true, location_name: "sourceViews"))
    ListSourceViewsForBillingViewResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageToken, location_name: "nextToken"))
    ListSourceViewsForBillingViewResponse.struct_class = Types::ListSourceViewsForBillingViewResponse

    ListTagsForResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:resource_tags, Shapes::ShapeRef.new(shape: ResourceTagList, location_name: "resourceTags"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    MilestoneBasedInvestment.add_member(:investment_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentId"))
    MilestoneBasedInvestment.add_member(:investment_value, Shapes::ShapeRef.new(shape: Amount, required: true, location_name: "investmentValue"))
    MilestoneBasedInvestment.add_member(:investment_disbursed_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "investmentDisbursedAt"))
    MilestoneBasedInvestment.struct_class = Types::MilestoneBasedInvestment

    OutcomeBasedInvestment.add_member(:investment_id, Shapes::ShapeRef.new(shape: IdentifierString, required: true, location_name: "investmentId"))
    OutcomeBasedInvestment.add_member(:outcome_description, Shapes::ShapeRef.new(shape: OutcomeBasedInvestmentOutcomeDescriptionString, required: true, location_name: "outcomeDescription"))
    OutcomeBasedInvestment.add_member(:attestation_window, Shapes::ShapeRef.new(shape: Interval, required: true, location_name: "attestationWindow"))
    OutcomeBasedInvestment.add_member(:investment_restrictions, Shapes::ShapeRef.new(shape: InvestmentRestrictions, location_name: "investmentRestrictions"))
    OutcomeBasedInvestment.add_member(:investment_multipliers, Shapes::ShapeRef.new(shape: InvestmentMultipliers, location_name: "investmentMultipliers"))
    OutcomeBasedInvestment.add_member(:disbursed_value, Shapes::ShapeRef.new(shape: Amount, required: true, location_name: "disbursedValue"))
    OutcomeBasedInvestment.struct_class = Types::OutcomeBasedInvestment

    PricingPlan.add_member(:pricing_plan_id, Shapes::ShapeRef.new(shape: String, location_name: "pricingPlanId"))
    PricingPlan.add_member(:name, Shapes::ShapeRef.new(shape: String, location_name: "name"))
    PricingPlan.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    PricingPlan.add_member(:start_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "startDate"))
    PricingPlan.add_member(:end_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endDate"))
    PricingPlan.add_member(:plan_discount_percent, Shapes::ShapeRef.new(shape: String, location_name: "planDiscountPercent"))
    PricingPlan.add_member(:discount_applies_to_minimum_charge, Shapes::ShapeRef.new(shape: Boolean, location_name: "discountAppliesToMinimumCharge"))
    PricingPlan.add_member(:minimum_charge, Shapes::ShapeRef.new(shape: String, location_name: "minimumCharge"))
    PricingPlan.add_member(:tiered, Shapes::ShapeRef.new(shape: String, location_name: "tiered"))
    PricingPlan.add_member(:tiers, Shapes::ShapeRef.new(shape: PricingPlanTierList, required: true, location_name: "tiers"))
    PricingPlan.struct_class = Types::PricingPlan

    PricingPlanList.member = Shapes::ShapeRef.new(shape: PricingPlan)

    PricingPlanTier.add_member(:tier_minimum, Shapes::ShapeRef.new(shape: String, required: true, location_name: "tierMinimum"))
    PricingPlanTier.add_member(:tier_maximum, Shapes::ShapeRef.new(shape: String, location_name: "tierMaximum"))
    PricingPlanTier.add_member(:base_charge, Shapes::ShapeRef.new(shape: String, required: true, location_name: "baseCharge"))
    PricingPlanTier.add_member(:additional_percentage_of_aggregate_charges, Shapes::ShapeRef.new(shape: String, required: true, location_name: "additionalPercentageOfAggregateCharges"))
    PricingPlanTier.add_member(:aggregate_charges_adjustment, Shapes::ShapeRef.new(shape: String, required: true, location_name: "aggregateChargesAdjustment"))
    PricingPlanTier.add_member(:incremental, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "incremental"))
    PricingPlanTier.add_member(:increment, Shapes::ShapeRef.new(shape: String, location_name: "increment"))
    PricingPlanTier.add_member(:increment_charge, Shapes::ShapeRef.new(shape: String, location_name: "incrementCharge"))
    PricingPlanTier.struct_class = Types::PricingPlanTier

    PricingPlanTierList.member = Shapes::ShapeRef.new(shape: PricingPlanTier)

    PrivatePricingAddendum.add_member(:contract_arn, Shapes::ShapeRef.new(shape: ArnString, required: true, location_name: "contractArn"))
    PrivatePricingAddendum.add_member(:contract_term, Shapes::ShapeRef.new(shape: Interval, required: true, location_name: "contractTerm"))
    PrivatePricingAddendum.add_member(:eligible_payer_accounts, Shapes::ShapeRef.new(shape: AccountList, required: true, location_name: "eligiblePayerAccounts"))
    PrivatePricingAddendum.add_member(:investment_accounts, Shapes::ShapeRef.new(shape: AccountList, required: true, location_name: "investmentAccounts"))
    PrivatePricingAddendum.add_member(:legal_entities, Shapes::ShapeRef.new(shape: LegalEntities, required: true, location_name: "legalEntities"))
    PrivatePricingAddendum.add_member(:contract_restrictions, Shapes::ShapeRef.new(shape: ContractRestrictions, location_name: "contractRestrictions"))
    PrivatePricingAddendum.struct_class = Types::PrivatePricingAddendum

    ProductNames.member = Shapes::ShapeRef.new(shape: ProductName)

    PurchaseTypeApplications.member = Shapes::ShapeRef.new(shape: PurchaseType)

    RedeemCreditsRequest.add_member(:promo_code, Shapes::ShapeRef.new(shape: PromoCode, required: true, location_name: "promoCode"))
    RedeemCreditsRequest.struct_class = Types::RedeemCreditsRequest

    RedeemCreditsResponse.struct_class = Types::RedeemCreditsResponse

    RejectionReasons.member = Shapes::ShapeRef.new(shape: RejectionReason)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "resourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ResourceTag.add_member(:key, Shapes::ShapeRef.new(shape: ResourceTagKey, required: true, location_name: "key"))
    ResourceTag.add_member(:value, Shapes::ShapeRef.new(shape: ResourceTagValue, location_name: "value"))
    ResourceTag.struct_class = Types::ResourceTag

    ResourceTagKeyList.member = Shapes::ShapeRef.new(shape: ResourceTagKey)

    ResourceTagList.member = Shapes::ShapeRef.new(shape: ResourceTag)

    ServiceLevelAccountUsage.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ServiceLevelAccountUsage.add_member(:total_support_eligible_spend, Shapes::ShapeRef.new(shape: String, location_name: "totalSupportEligibleSpend"))
    ServiceLevelAccountUsage.struct_class = Types::ServiceLevelAccountUsage

    ServiceLevelAccountUsageList.member = Shapes::ShapeRef.new(shape: ServiceLevelAccountUsage)

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "resourceId"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "resourceType"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: ServiceCode, required: true, location_name: "serviceCode"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: QuotaCode, required: true, location_name: "quotaCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    ShareableAccountIds.member = Shapes::ShapeRef.new(shape: AccountId)

    SplitCreditRequest.add_member(:credit_id, Shapes::ShapeRef.new(shape: CreditId, required: true, location_name: "creditId"))
    SplitCreditRequest.add_member(:portions, Shapes::ShapeRef.new(shape: SplitPortions, required: true, location_name: "portions"))
    SplitCreditRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    SplitCreditRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, location_name: "dryRun"))
    SplitCreditRequest.struct_class = Types::SplitCreditRequest

    SplitCreditResponse.add_member(:parent_credit_id, Shapes::ShapeRef.new(shape: CreditId, required: true, location_name: "parentCreditId"))
    SplitCreditResponse.add_member(:child_credits, Shapes::ShapeRef.new(shape: ChildCredits, required: true, location_name: "childCredits"))
    SplitCreditResponse.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "dryRun"))
    SplitCreditResponse.struct_class = Types::SplitCreditResponse

    SplitPortion.add_member(:amount, Shapes::ShapeRef.new(shape: DecimalAmountString, required: true, location_name: "amount"))
    SplitPortion.add_member(:description, Shapes::ShapeRef.new(shape: SplitPortionDescriptionString, location_name: "description"))
    SplitPortion.struct_class = Types::SplitPortion

    SplitPortions.member = Shapes::ShapeRef.new(shape: SplitPortion)

    StringSearch.add_member(:search_option, Shapes::ShapeRef.new(shape: SearchOption, required: true, location_name: "searchOption"))
    StringSearch.add_member(:search_value, Shapes::ShapeRef.new(shape: SearchValue, required: true, location_name: "searchValue"))
    StringSearch.struct_class = Types::StringSearch

    StringSearches.member = Shapes::ShapeRef.new(shape: StringSearch)

    TagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    TagResourceRequest.add_member(:resource_tags, Shapes::ShapeRef.new(shape: ResourceTagList, required: true, location_name: "resourceTags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagResourceResponse.struct_class = Types::TagResourceResponse

    TagValues.add_member(:key, Shapes::ShapeRef.new(shape: TagKey, required: true, location_name: "key"))
    TagValues.add_member(:values, Shapes::ShapeRef.new(shape: Values, required: true, location_name: "values"))
    TagValues.struct_class = Types::TagValues

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TimePeriodList.member = Shapes::ShapeRef.new(shape: EnterpriseSupportTimePeriod)

    TimeRange.add_member(:begin_date_inclusive, Shapes::ShapeRef.new(shape: Timestamp, location_name: "beginDateInclusive"))
    TimeRange.add_member(:end_date_inclusive, Shapes::ShapeRef.new(shape: Timestamp, location_name: "endDateInclusive"))
    TimeRange.struct_class = Types::TimeRange

    TransferCreditRequest.add_member(:credit_id, Shapes::ShapeRef.new(shape: CreditId, required: true, location_name: "creditId"))
    TransferCreditRequest.add_member(:destination_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "destinationAccountId"))
    TransferCreditRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    TransferCreditRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, location_name: "dryRun"))
    TransferCreditRequest.struct_class = Types::TransferCreditRequest

    TransferCreditResponse.add_member(:source_credit_id, Shapes::ShapeRef.new(shape: CreditId, required: true, location_name: "sourceCreditId"))
    TransferCreditResponse.add_member(:new_credit_id, Shapes::ShapeRef.new(shape: CreditId, location_name: "newCreditId"))
    TransferCreditResponse.add_member(:destination_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "destinationAccountId"))
    TransferCreditResponse.add_member(:amount, Shapes::ShapeRef.new(shape: DecimalAmountString, required: true, location_name: "amount"))
    TransferCreditResponse.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "dryRun"))
    TransferCreditResponse.struct_class = Types::TransferCreditResponse

    UntagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    UntagResourceRequest.add_member(:resource_tag_keys, Shapes::ShapeRef.new(shape: ResourceTagKeyList, required: true, location_name: "resourceTagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UntagResourceResponse.struct_class = Types::UntagResourceResponse

    UpdateBillingPreferencesRequest.add_member(:feature, Shapes::ShapeRef.new(shape: BillingFeature, required: true, location_name: "feature"))
    UpdateBillingPreferencesRequest.add_member(:billing_preferences_per_key, Shapes::ShapeRef.new(shape: BillingPreferencesPerKey, required: true, location_name: "billingPreferencesPerKey"))
    UpdateBillingPreferencesRequest.struct_class = Types::UpdateBillingPreferencesRequest

    UpdateBillingPreferencesResponse.struct_class = Types::UpdateBillingPreferencesResponse

    UpdateBillingViewRequest.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    UpdateBillingViewRequest.add_member(:name, Shapes::ShapeRef.new(shape: BillingViewName, location_name: "name"))
    UpdateBillingViewRequest.add_member(:description, Shapes::ShapeRef.new(shape: BillingViewDescription, location_name: "description"))
    UpdateBillingViewRequest.add_member(:data_filter_expression, Shapes::ShapeRef.new(shape: Expression, location_name: "dataFilterExpression"))
    UpdateBillingViewRequest.struct_class = Types::UpdateBillingViewRequest

    UpdateBillingViewResponse.add_member(:arn, Shapes::ShapeRef.new(shape: BillingViewArn, required: true, location_name: "arn"))
    UpdateBillingViewResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    UpdateBillingViewResponse.struct_class = Types::UpdateBillingViewResponse

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, required: true, location_name: "reason"))
    ValidationException.add_member(:field_list, Shapes::ShapeRef.new(shape: ValidationExceptionFieldList, location_name: "fieldList"))
    ValidationException.struct_class = Types::ValidationException

    ValidationExceptionField.add_member(:name, Shapes::ShapeRef.new(shape: FieldName, required: true, location_name: "name"))
    ValidationExceptionField.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ValidationExceptionField.struct_class = Types::ValidationExceptionField

    ValidationExceptionFieldList.member = Shapes::ShapeRef.new(shape: ValidationExceptionField)

    Values.member = Shapes::ShapeRef.new(shape: Value)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2023-09-07"

      api.metadata = {
        "apiVersion" => "2023-09-07",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "billing",
        "jsonVersion" => "1.0",
        "protocol" => "json",
        "protocols" => ["json"],
        "serviceFullName" => "AWS Billing",
        "serviceId" => "Billing",
        "signatureVersion" => "v4",
        "signingName" => "billing",
        "targetPrefix" => "AWSBilling",
        "uid" => "billing-2023-09-07",
      }

      api.add_operation(:associate_contract, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateContract"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AssociateContractRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateContractResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:associate_source_views, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateSourceViews"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AssociateSourceViewsRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateSourceViewsResponse)
        o.errors << Shapes::ShapeRef.new(shape: BillingViewHealthStatusException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:cancel_contractual_investment_attestation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelContractualInvestmentAttestation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CancelContractualInvestmentAttestationRequest)
        o.output = Shapes::ShapeRef.new(shape: CancelContractualInvestmentAttestationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_billing_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateBillingView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateBillingViewRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateBillingViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: BillingViewHealthStatusException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_contractual_investment_attestation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateContractualInvestmentAttestation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateContractualInvestmentAttestationRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateContractualInvestmentAttestationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_billing_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteBillingView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteBillingViewRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteBillingViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disassociate_contract, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateContract"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DisassociateContractRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateContractResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disassociate_source_views, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateSourceViews"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DisassociateSourceViewsRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateSourceViewsResponse)
        o.errors << Shapes::ShapeRef.new(shape: BillingViewHealthStatusException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_billing_preferences, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetBillingPreferences"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetBillingPreferencesRequest)
        o.output = Shapes::ShapeRef.new(shape: GetBillingPreferencesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_billing_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetBillingView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetBillingViewRequest)
        o.output = Shapes::ShapeRef.new(shape: GetBillingViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_contract_information, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetContractInformation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetContractInformationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetContractInformationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_credit_allocation_history, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCreditAllocationHistory"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetCreditAllocationHistoryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCreditAllocationHistoryResponse)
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

      api.add_operation(:get_credits, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCredits"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetCreditsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCreditsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_enterprise_support_charge_summary, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEnterpriseSupportChargeSummary"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetEnterpriseSupportChargeSummaryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetEnterpriseSupportChargeSummaryResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_enterprise_support_contract_details, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEnterpriseSupportContractDetails"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetEnterpriseSupportContractDetailsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetEnterpriseSupportContractDetailsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourcePolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:list_billing_view_segments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListBillingViewSegments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListBillingViewSegmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListBillingViewSegmentsResponse)
        o.errors << Shapes::ShapeRef.new(shape: BillingViewHealthStatusException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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

      api.add_operation(:list_billing_views, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListBillingViews"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListBillingViewsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListBillingViewsResponse)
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

      api.add_operation(:list_business_support_account_charges, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListBusinessSupportAccountCharges"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListBusinessSupportAccountChargesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListBusinessSupportAccountChargesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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

      api.add_operation(:list_business_support_subscription_history, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListBusinessSupportSubscriptionHistory"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListBusinessSupportSubscriptionHistoryRequest)
        o.output = Shapes::ShapeRef.new(shape: ListBusinessSupportSubscriptionHistoryResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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

      api.add_operation(:list_contracts, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContracts"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListContractsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContractsResponse)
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

      api.add_operation(:list_contractual_investment_attestations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContractualInvestmentAttestations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListContractualInvestmentAttestationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContractualInvestmentAttestationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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

      api.add_operation(:list_contractual_investment_summaries, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContractualInvestmentSummaries"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListContractualInvestmentSummariesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContractualInvestmentSummariesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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

      api.add_operation(:list_contractual_investments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContractualInvestments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListContractualInvestmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContractualInvestmentsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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

      api.add_operation(:list_enterprise_support_linked_account_charges, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListEnterpriseSupportLinkedAccountCharges"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListEnterpriseSupportLinkedAccountChargesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListEnterpriseSupportLinkedAccountChargesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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

      api.add_operation(:list_source_views_for_billing_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSourceViewsForBillingView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListSourceViewsForBillingViewRequest)
        o.output = Shapes::ShapeRef.new(shape: ListSourceViewsForBillingViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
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
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:redeem_credits, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RedeemCredits"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RedeemCreditsRequest)
        o.output = Shapes::ShapeRef.new(shape: RedeemCreditsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:split_credit, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SplitCredit"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: SplitCreditRequest)
        o.output = Shapes::ShapeRef.new(shape: SplitCreditResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: TagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:transfer_credit, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TransferCredit"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: TransferCreditRequest)
        o.output = Shapes::ShapeRef.new(shape: TransferCreditResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_billing_preferences, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateBillingPreferences"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateBillingPreferencesRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateBillingPreferencesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_billing_view, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateBillingView"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateBillingViewRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateBillingViewResponse)
        o.errors << Shapes::ShapeRef.new(shape: BillingViewHealthStatusException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)
    end

  end
end
