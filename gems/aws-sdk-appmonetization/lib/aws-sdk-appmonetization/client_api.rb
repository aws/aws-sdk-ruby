# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::AppMonetization
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    ActionName = Shapes::StringShape.new(name: 'ActionName')
    AdditionalAppEligibility = Shapes::StringShape.new(name: 'AdditionalAppEligibility')
    AddressCity = Shapes::StringShape.new(name: 'AddressCity')
    AddressLine = Shapes::StringShape.new(name: 'AddressLine')
    AddressState = Shapes::StringShape.new(name: 'AddressState')
    AggregationFunction = Shapes::StringShape.new(name: 'AggregationFunction')
    AlternativeInputs = Shapes::StructureShape.new(name: 'AlternativeInputs')
    AlternativeQuality = Shapes::FloatShape.new(name: 'AlternativeQuality')
    AlternativesOutcome = Shapes::StructureShape.new(name: 'AlternativesOutcome')
    App = Shapes::StructureShape.new(name: 'App')
    AppDescription = Shapes::StringShape.new(name: 'AppDescription')
    AppId = Shapes::StringShape.new(name: 'AppId')
    AppList = Shapes::ListShape.new(name: 'AppList')
    AppName = Shapes::StringShape.new(name: 'AppName')
    AppPaymentRegistration = Shapes::StructureShape.new(name: 'AppPaymentRegistration')
    AppPaymentRegistrationStatus = Shapes::StringShape.new(name: 'AppPaymentRegistrationStatus')
    AppQuota = Shapes::StructureShape.new(name: 'AppQuota')
    AppQuotaConfig = Shapes::UnionShape.new(name: 'AppQuotaConfig')
    AppQuotaMap = Shapes::MapShape.new(name: 'AppQuotaMap')
    AppStatus = Shapes::StringShape.new(name: 'AppStatus')
    AppTieredQuota = Shapes::StructureShape.new(name: 'AppTieredQuota')
    ArchiveMetricRequest = Shapes::StructureShape.new(name: 'ArchiveMetricRequest')
    ArchiveMetricResponse = Shapes::StructureShape.new(name: 'ArchiveMetricResponse')
    ArchivePlanRequest = Shapes::StructureShape.new(name: 'ArchivePlanRequest')
    ArchivePlanResponse = Shapes::StructureShape.new(name: 'ArchivePlanResponse')
    BillableAction = Shapes::StructureShape.new(name: 'BillableAction')
    BillableActionList = Shapes::ListShape.new(name: 'BillableActionList')
    BillableActionName = Shapes::StringShape.new(name: 'BillableActionName')
    BillableUnit = Shapes::StringShape.new(name: 'BillableUnit')
    BillingCycle = Shapes::StringShape.new(name: 'BillingCycle')
    BillingPeriod = Shapes::StringShape.new(name: 'BillingPeriod')
    BreakEvenPoint = Shapes::StructureShape.new(name: 'BreakEvenPoint')
    BreakEvenRange = Shapes::StructureShape.new(name: 'BreakEvenRange')
    BusinessType = Shapes::StringShape.new(name: 'BusinessType')
    CancelSubscriptionRequest = Shapes::StructureShape.new(name: 'CancelSubscriptionRequest')
    CancelSubscriptionResponse = Shapes::StructureShape.new(name: 'CancelSubscriptionResponse')
    ChargeId = Shapes::StringShape.new(name: 'ChargeId')
    CheckoutDropOff = Shapes::StructureShape.new(name: 'CheckoutDropOff')
    CheckoutDropOffShare = Shapes::FloatShape.new(name: 'CheckoutDropOffShare')
    CheckoutItem = Shapes::StructureShape.new(name: 'CheckoutItem')
    CheckoutItemList = Shapes::ListShape.new(name: 'CheckoutItemList')
    CheckoutItemQuantityInteger = Shapes::IntegerShape.new(name: 'CheckoutItemQuantityInteger')
    CheckoutOutcome = Shapes::UnionShape.new(name: 'CheckoutOutcome')
    CheckoutRedirect = Shapes::StructureShape.new(name: 'CheckoutRedirect')
    CheckoutSessionId = Shapes::StringShape.new(name: 'CheckoutSessionId')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    Comparable = Shapes::StructureShape.new(name: 'Comparable')
    ComparableList = Shapes::ListShape.new(name: 'ComparableList')
    ComparableMechanism = Shapes::StringShape.new(name: 'ComparableMechanism')
    ComparableName = Shapes::StringShape.new(name: 'ComparableName')
    ComparableNameList = Shapes::ListShape.new(name: 'ComparableNameList')
    ComparableUrl = Shapes::StringShape.new(name: 'ComparableUrl')
    ComparablesOptIn = Shapes::StringShape.new(name: 'ComparablesOptIn')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    CostAmount = Shapes::FloatShape.new(name: 'CostAmount')
    CostCover = Shapes::StructureShape.new(name: 'CostCover')
    CostCoverList = Shapes::ListShape.new(name: 'CostCoverList')
    CostCoverStatus = Shapes::StringShape.new(name: 'CostCoverStatus')
    CostGroup = Shapes::StructureShape.new(name: 'CostGroup')
    CostGroupList = Shapes::ListShape.new(name: 'CostGroupList')
    CostInputs = Shapes::StructureShape.new(name: 'CostInputs')
    CostOutcome = Shapes::StructureShape.new(name: 'CostOutcome')
    CostSource = Shapes::StringShape.new(name: 'CostSource')
    CostTrackingConfiguration = Shapes::StructureShape.new(name: 'CostTrackingConfiguration')
    CostTrackingRoleArn = Shapes::StringShape.new(name: 'CostTrackingRoleArn')
    CostType = Shapes::StringShape.new(name: 'CostType')
    CostValue = Shapes::StringShape.new(name: 'CostValue')
    Count = Shapes::IntegerShape.new(name: 'Count')
    CountryCode = Shapes::StringShape.new(name: 'CountryCode')
    CreateAppPaymentRegistrationRequest = Shapes::StructureShape.new(name: 'CreateAppPaymentRegistrationRequest')
    CreateAppPaymentRegistrationResponse = Shapes::StructureShape.new(name: 'CreateAppPaymentRegistrationResponse')
    CreateAppRequest = Shapes::StructureShape.new(name: 'CreateAppRequest')
    CreateAppResponse = Shapes::StructureShape.new(name: 'CreateAppResponse')
    CreateBillingPortalSessionRequest = Shapes::StructureShape.new(name: 'CreateBillingPortalSessionRequest')
    CreateBillingPortalSessionResponse = Shapes::StructureShape.new(name: 'CreateBillingPortalSessionResponse')
    CreateMetricRequest = Shapes::StructureShape.new(name: 'CreateMetricRequest')
    CreateMetricResponse = Shapes::StructureShape.new(name: 'CreateMetricResponse')
    CreateOneTimeCheckoutSessionRequest = Shapes::StructureShape.new(name: 'CreateOneTimeCheckoutSessionRequest')
    CreateOneTimeCheckoutSessionResponse = Shapes::StructureShape.new(name: 'CreateOneTimeCheckoutSessionResponse')
    CreateOneTimePriceRequest = Shapes::StructureShape.new(name: 'CreateOneTimePriceRequest')
    CreateOneTimePriceResponse = Shapes::StructureShape.new(name: 'CreateOneTimePriceResponse')
    CreatePlanRequest = Shapes::StructureShape.new(name: 'CreatePlanRequest')
    CreatePlanResponse = Shapes::StructureShape.new(name: 'CreatePlanResponse')
    CreateSubscriptionCheckoutSessionRequest = Shapes::StructureShape.new(name: 'CreateSubscriptionCheckoutSessionRequest')
    CreateSubscriptionCheckoutSessionResponse = Shapes::StructureShape.new(name: 'CreateSubscriptionCheckoutSessionResponse')
    Currency = Shapes::StringShape.new(name: 'Currency')
    CurrencyCode = Shapes::StringShape.new(name: 'CurrencyCode')
    CustomCharge = Shapes::StructureShape.new(name: 'CustomCharge')
    CustomChargeDescription = Shapes::StringShape.new(name: 'CustomChargeDescription')
    CustomChargeList = Shapes::ListShape.new(name: 'CustomChargeList')
    CustomerSegment = Shapes::StringShape.new(name: 'CustomerSegment')
    CustomerSegmentShare = Shapes::FloatShape.new(name: 'CustomerSegmentShare')
    CustomerType = Shapes::StructureShape.new(name: 'CustomerType')
    CustomerTypeDescriptionMap = Shapes::MapShape.new(name: 'CustomerTypeDescriptionMap')
    CustomerTypeList = Shapes::ListShape.new(name: 'CustomerTypeList')
    CustomerTypeName = Shapes::StringShape.new(name: 'CustomerTypeName')
    DeleteAppRequest = Shapes::StructureShape.new(name: 'DeleteAppRequest')
    DeleteAppResponse = Shapes::StructureShape.new(name: 'DeleteAppResponse')
    DeleteOneTimePriceRequest = Shapes::StructureShape.new(name: 'DeleteOneTimePriceRequest')
    DeleteOneTimePriceResponse = Shapes::StructureShape.new(name: 'DeleteOneTimePriceResponse')
    DeleteThirdPartyCostRequest = Shapes::StructureShape.new(name: 'DeleteThirdPartyCostRequest')
    DeleteThirdPartyCostResponse = Shapes::StructureShape.new(name: 'DeleteThirdPartyCostResponse')
    Description = Shapes::StringShape.new(name: 'Description')
    DeveloperAddress = Shapes::StructureShape.new(name: 'DeveloperAddress')
    DisplayName = Shapes::StringShape.new(name: 'DisplayName')
    Double = Shapes::FloatShape.new(name: 'Double')
    DroppedComparable = Shapes::StructureShape.new(name: 'DroppedComparable')
    DroppedComparableList = Shapes::ListShape.new(name: 'DroppedComparableList')
    Email = Shapes::StringShape.new(name: 'Email')
    EndUserPricingUrl = Shapes::StringShape.new(name: 'EndUserPricingUrl')
    EntitlementDecision = Shapes::StringShape.new(name: 'EntitlementDecision')
    EntitlementMetricStatus = Shapes::StructureShape.new(name: 'EntitlementMetricStatus')
    EntitlementMetricsList = Shapes::ListShape.new(name: 'EntitlementMetricsList')
    EntitlementReason = Shapes::StructureShape.new(name: 'EntitlementReason')
    EntitlementReasonCategory = Shapes::StringShape.new(name: 'EntitlementReasonCategory')
    EntitlementReasonCode = Shapes::StringShape.new(name: 'EntitlementReasonCode')
    ErrorMessage = Shapes::StringShape.new(name: 'ErrorMessage')
    EvaluatedPlanPrice = Shapes::StructureShape.new(name: 'EvaluatedPlanPrice')
    EvaluatedPlanPriceList = Shapes::ListShape.new(name: 'EvaluatedPlanPriceList')
    EventProperties = Shapes::MapShape.new(name: 'EventProperties')
    ExpectedUsers = Shapes::IntegerShape.new(name: 'ExpectedUsers')
    FeatureName = Shapes::StringShape.new(name: 'FeatureName')
    FeatureScore = Shapes::FloatShape.new(name: 'FeatureScore')
    FeatureScoreMap = Shapes::MapShape.new(name: 'FeatureScoreMap')
    FeatureScores = Shapes::StructureShape.new(name: 'FeatureScores')
    FeatureWeight = Shapes::FloatShape.new(name: 'FeatureWeight')
    FeatureWeightMap = Shapes::MapShape.new(name: 'FeatureWeightMap')
    FilterOperator = Shapes::StringShape.new(name: 'FilterOperator')
    FilterValue = Shapes::StringShape.new(name: 'FilterValue')
    FilterValueList = Shapes::ListShape.new(name: 'FilterValueList')
    FilterValueListMemberString = Shapes::StringShape.new(name: 'FilterValueListMemberString')
    FilterValues = Shapes::ListShape.new(name: 'FilterValues')
    Fraction = Shapes::FloatShape.new(name: 'Fraction')
    FreeTierOutcome = Shapes::StructureShape.new(name: 'FreeTierOutcome')
    FreeTierStatus = Shapes::StringShape.new(name: 'FreeTierStatus')
    FreeTierStatusSource = Shapes::StringShape.new(name: 'FreeTierStatusSource')
    GetAppInfraCostSummaryRequest = Shapes::StructureShape.new(name: 'GetAppInfraCostSummaryRequest')
    GetAppInfraCostSummaryResponse = Shapes::StructureShape.new(name: 'GetAppInfraCostSummaryResponse')
    GetAppPaymentRegistrationRequest = Shapes::StructureShape.new(name: 'GetAppPaymentRegistrationRequest')
    GetAppPaymentRegistrationResponse = Shapes::StructureShape.new(name: 'GetAppPaymentRegistrationResponse')
    GetAppRequest = Shapes::StructureShape.new(name: 'GetAppRequest')
    GetAppResponse = Shapes::StructureShape.new(name: 'GetAppResponse')
    GetAppRevenueSummaryRequest = Shapes::StructureShape.new(name: 'GetAppRevenueSummaryRequest')
    GetAppRevenueSummaryResponse = Shapes::StructureShape.new(name: 'GetAppRevenueSummaryResponse')
    GetAppSubscriptionSummaryRequest = Shapes::StructureShape.new(name: 'GetAppSubscriptionSummaryRequest')
    GetAppSubscriptionSummaryResponse = Shapes::StructureShape.new(name: 'GetAppSubscriptionSummaryResponse')
    GetAppUsageSummaryRequest = Shapes::StructureShape.new(name: 'GetAppUsageSummaryRequest')
    GetAppUsageSummaryResponse = Shapes::StructureShape.new(name: 'GetAppUsageSummaryResponse')
    GetEntitlementDecisionRequest = Shapes::StructureShape.new(name: 'GetEntitlementDecisionRequest')
    GetEntitlementDecisionResponse = Shapes::StructureShape.new(name: 'GetEntitlementDecisionResponse')
    GetMetricRequest = Shapes::StructureShape.new(name: 'GetMetricRequest')
    GetMetricResponse = Shapes::StructureShape.new(name: 'GetMetricResponse')
    GetMetricUsageMaxResults = Shapes::IntegerShape.new(name: 'GetMetricUsageMaxResults')
    GetMetricUsageRequest = Shapes::StructureShape.new(name: 'GetMetricUsageRequest')
    GetMetricUsageResponse = Shapes::StructureShape.new(name: 'GetMetricUsageResponse')
    GetOneTimePriceRequest = Shapes::StructureShape.new(name: 'GetOneTimePriceRequest')
    GetOneTimePriceResponse = Shapes::StructureShape.new(name: 'GetOneTimePriceResponse')
    GetPlanRecommendationRequest = Shapes::StructureShape.new(name: 'GetPlanRecommendationRequest')
    GetPlanRecommendationResponse = Shapes::StructureShape.new(name: 'GetPlanRecommendationResponse')
    GetPlanRequest = Shapes::StructureShape.new(name: 'GetPlanRequest')
    GetPlanResponse = Shapes::StructureShape.new(name: 'GetPlanResponse')
    GetSubscriptionHistoryRequest = Shapes::StructureShape.new(name: 'GetSubscriptionHistoryRequest')
    GetSubscriptionHistoryResponse = Shapes::StructureShape.new(name: 'GetSubscriptionHistoryResponse')
    GetSubscriptionRequest = Shapes::StructureShape.new(name: 'GetSubscriptionRequest')
    GetSubscriptionResponse = Shapes::StructureShape.new(name: 'GetSubscriptionResponse')
    GetThirdPartyCostRequest = Shapes::StructureShape.new(name: 'GetThirdPartyCostRequest')
    GetThirdPartyCostResponse = Shapes::StructureShape.new(name: 'GetThirdPartyCostResponse')
    GroupByFieldList = Shapes::ListShape.new(name: 'GroupByFieldList')
    GroupKey = Shapes::StringShape.new(name: 'GroupKey')
    HourlyRate = Shapes::FloatShape.new(name: 'HourlyRate')
    IdempotencyConflictException = Shapes::StructureShape.new(name: 'IdempotencyConflictException')
    IdentifierField = Shapes::StringShape.new(name: 'IdentifierField')
    InfraCostSummaryDimension = Shapes::StringShape.new(name: 'InfraCostSummaryDimension')
    InfraCostSummaryFilterBy = Shapes::MapShape.new(name: 'InfraCostSummaryFilterBy')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    InvalidConfigurationException = Shapes::StructureShape.new(name: 'InvalidConfigurationException')
    InvoiceLogo = Shapes::BlobShape.new(name: 'InvoiceLogo')
    LegalName = Shapes::StringShape.new(name: 'LegalName')
    ListAppsRequest = Shapes::StructureShape.new(name: 'ListAppsRequest')
    ListAppsResponse = Shapes::StructureShape.new(name: 'ListAppsResponse')
    ListMetricsRequest = Shapes::StructureShape.new(name: 'ListMetricsRequest')
    ListMetricsResponse = Shapes::StructureShape.new(name: 'ListMetricsResponse')
    ListOneTimePricesRequest = Shapes::StructureShape.new(name: 'ListOneTimePricesRequest')
    ListOneTimePricesResponse = Shapes::StructureShape.new(name: 'ListOneTimePricesResponse')
    ListPlansRequest = Shapes::StructureShape.new(name: 'ListPlansRequest')
    ListPlansResponse = Shapes::StructureShape.new(name: 'ListPlansResponse')
    ListSubscriptionsRequest = Shapes::StructureShape.new(name: 'ListSubscriptionsRequest')
    ListSubscriptionsResponse = Shapes::StructureShape.new(name: 'ListSubscriptionsResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    ListThirdPartyCostsRequest = Shapes::StructureShape.new(name: 'ListThirdPartyCostsRequest')
    ListThirdPartyCostsResponse = Shapes::StructureShape.new(name: 'ListThirdPartyCostsResponse')
    Long = Shapes::IntegerShape.new(name: 'Long')
    MarginFraction = Shapes::FloatShape.new(name: 'MarginFraction')
    MarginList = Shapes::ListShape.new(name: 'MarginList')
    MarketInputs = Shapes::StructureShape.new(name: 'MarketInputs')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    MaxTierOutcome = Shapes::StructureShape.new(name: 'MaxTierOutcome')
    MaxTierStatus = Shapes::StringShape.new(name: 'MaxTierStatus')
    MeasuredConversion = Shapes::StructureShape.new(name: 'MeasuredConversion')
    Metric = Shapes::StructureShape.new(name: 'Metric')
    MetricDefinition = Shapes::StructureShape.new(name: 'MetricDefinition')
    MetricDescription = Shapes::StringShape.new(name: 'MetricDescription')
    MetricDisplayName = Shapes::StringShape.new(name: 'MetricDisplayName')
    MetricFilter = Shapes::StructureShape.new(name: 'MetricFilter')
    MetricFilterList = Shapes::ListShape.new(name: 'MetricFilterList')
    MetricId = Shapes::StringShape.new(name: 'MetricId')
    MetricList = Shapes::ListShape.new(name: 'MetricList')
    MetricName = Shapes::StringShape.new(name: 'MetricName')
    MetricUsage = Shapes::StructureShape.new(name: 'MetricUsage')
    MetricUsageList = Shapes::ListShape.new(name: 'MetricUsageList')
    ModelComparison = Shapes::StructureShape.new(name: 'ModelComparison')
    ModelComparisonList = Shapes::ListShape.new(name: 'ModelComparisonList')
    ModeledCount = Shapes::FloatShape.new(name: 'ModeledCount')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    NonNegativeQuantity = Shapes::FloatShape.new(name: 'NonNegativeQuantity')
    OneTimePrice = Shapes::StructureShape.new(name: 'OneTimePrice')
    OneTimePriceDefinition = Shapes::StructureShape.new(name: 'OneTimePriceDefinition')
    OneTimePriceId = Shapes::StringShape.new(name: 'OneTimePriceId')
    OneTimePriceList = Shapes::ListShape.new(name: 'OneTimePriceList')
    OperationName = Shapes::StringShape.new(name: 'OperationName')
    OutsideOption = Shapes::StructureShape.new(name: 'OutsideOption')
    OutsideOptionList = Shapes::ListShape.new(name: 'OutsideOptionList')
    OveragePolicy = Shapes::StringShape.new(name: 'OveragePolicy')
    PayingUserCount = Shapes::IntegerShape.new(name: 'PayingUserCount')
    PaymentFailurePolicy = Shapes::StructureShape.new(name: 'PaymentFailurePolicy')
    PaymentFailurePolicyRetryAttemptsInteger = Shapes::IntegerShape.new(name: 'PaymentFailurePolicyRetryAttemptsInteger')
    PaymentFailurePolicyRetryWindowDaysInteger = Shapes::IntegerShape.new(name: 'PaymentFailurePolicyRetryWindowDaysInteger')
    PaymentRegistrationId = Shapes::StringShape.new(name: 'PaymentRegistrationId')
    PaymentRegistrationStatus = Shapes::StringShape.new(name: 'PaymentRegistrationStatus')
    PendingChange = Shapes::StructureShape.new(name: 'PendingChange')
    PeriodType = Shapes::StringShape.new(name: 'PeriodType')
    Plan = Shapes::StructureShape.new(name: 'Plan')
    PlanDefinition = Shapes::StructureShape.new(name: 'PlanDefinition')
    PlanId = Shapes::StringShape.new(name: 'PlanId')
    PlanInclusion = Shapes::StringShape.new(name: 'PlanInclusion')
    PlanList = Shapes::ListShape.new(name: 'PlanList')
    PlanName = Shapes::StringShape.new(name: 'PlanName')
    PlanOptions = Shapes::StructureShape.new(name: 'PlanOptions')
    PlanOptionsOutcome = Shapes::StructureShape.new(name: 'PlanOptionsOutcome')
    PlanPrice = Shapes::StructureShape.new(name: 'PlanPrice')
    PlanPriceList = Shapes::ListShape.new(name: 'PlanPriceList')
    PlanRecommendationAppName = Shapes::StringShape.new(name: 'PlanRecommendationAppName')
    PlanRecommendationAppType = Shapes::StringShape.new(name: 'PlanRecommendationAppType')
    PlanRecommendationCostStatus = Shapes::StringShape.new(name: 'PlanRecommendationCostStatus')
    PlanSelectionRedirect = Shapes::StructureShape.new(name: 'PlanSelectionRedirect')
    PlanStage = Shapes::StringShape.new(name: 'PlanStage')
    PositiveQuantity = Shapes::FloatShape.new(name: 'PositiveQuantity')
    PostalCode = Shapes::StringShape.new(name: 'PostalCode')
    Price = Shapes::StructureShape.new(name: 'Price')
    PriceAmount = Shapes::StringShape.new(name: 'PriceAmount')
    PriceRange = Shapes::StructureShape.new(name: 'PriceRange')
    PricingAnalysis = Shapes::StructureShape.new(name: 'PricingAnalysis')
    PricingModel = Shapes::StringShape.new(name: 'PricingModel')
    PricingModelCaveat = Shapes::StringShape.new(name: 'PricingModelCaveat')
    PricingModelCaveatList = Shapes::ListShape.new(name: 'PricingModelCaveatList')
    PricingPreferenceOutcome = Shapes::StringShape.new(name: 'PricingPreferenceOutcome')
    ProductTaxCode = Shapes::StringShape.new(name: 'ProductTaxCode')
    PropertyKey = Shapes::StringShape.new(name: 'PropertyKey')
    PropertyValue = Shapes::StringShape.new(name: 'PropertyValue')
    PublishDraftRequest = Shapes::StructureShape.new(name: 'PublishDraftRequest')
    PublishDraftResponse = Shapes::StructureShape.new(name: 'PublishDraftResponse')
    PublishedPrice = Shapes::StructureShape.new(name: 'PublishedPrice')
    PutAwsServiceEventRequest = Shapes::StructureShape.new(name: 'PutAwsServiceEventRequest')
    PutAwsServiceEventResponse = Shapes::StructureShape.new(name: 'PutAwsServiceEventResponse')
    PutCustomChargesRequest = Shapes::StructureShape.new(name: 'PutCustomChargesRequest')
    PutCustomChargesResponse = Shapes::StructureShape.new(name: 'PutCustomChargesResponse')
    PutEventRequest = Shapes::StructureShape.new(name: 'PutEventRequest')
    PutEventResponse = Shapes::StructureShape.new(name: 'PutEventResponse')
    PutThirdPartyCostRequest = Shapes::StructureShape.new(name: 'PutThirdPartyCostRequest')
    PutThirdPartyCostResponse = Shapes::StructureShape.new(name: 'PutThirdPartyCostResponse')
    Quantity = Shapes::StringShape.new(name: 'Quantity')
    QuotaAmount = Shapes::IntegerShape.new(name: 'QuotaAmount')
    RecommendationConfidence = Shapes::StringShape.new(name: 'RecommendationConfidence')
    RecommendationText = Shapes::StringShape.new(name: 'RecommendationText')
    RecommendationVerdict = Shapes::StringShape.new(name: 'RecommendationVerdict')
    RecommendationVersion = Shapes::StringShape.new(name: 'RecommendationVersion')
    RecommendedCreditPack = Shapes::StructureShape.new(name: 'RecommendedCreditPack')
    RecommendedCreditPackList = Shapes::ListShape.new(name: 'RecommendedCreditPackList')
    RecommendedPlan = Shapes::StructureShape.new(name: 'RecommendedPlan')
    RecommendedPlanCode = Shapes::StringShape.new(name: 'RecommendedPlanCode')
    RecommendedPlanCodeList = Shapes::ListShape.new(name: 'RecommendedPlanCodeList')
    RecommendedPlanList = Shapes::ListShape.new(name: 'RecommendedPlanList')
    RecommendedPlanName = Shapes::StringShape.new(name: 'RecommendedPlanName')
    RecommendedQuota = Shapes::StructureShape.new(name: 'RecommendedQuota')
    RecommendedQuotaList = Shapes::ListShape.new(name: 'RecommendedQuotaList')
    Region = Shapes::StringShape.new(name: 'Region')
    RenderedText = Shapes::StringShape.new(name: 'RenderedText')
    RequestContext = Shapes::StructureShape.new(name: 'RequestContext')
    RequestScope = Shapes::StringShape.new(name: 'RequestScope')
    ResourceArn = Shapes::StringShape.new(name: 'ResourceArn')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    RevenueGroup = Shapes::StructureShape.new(name: 'RevenueGroup')
    RevenueGroupList = Shapes::ListShape.new(name: 'RevenueGroupList')
    RevenueSummaryDimension = Shapes::StringShape.new(name: 'RevenueSummaryDimension')
    RevenueSummaryFilterBy = Shapes::MapShape.new(name: 'RevenueSummaryFilterBy')
    Revision = Shapes::IntegerShape.new(name: 'Revision')
    RevisionConflictException = Shapes::StructureShape.new(name: 'RevisionConflictException')
    SegmentMultiplier = Shapes::FloatShape.new(name: 'SegmentMultiplier')
    SellerDisplayName = Shapes::StringShape.new(name: 'SellerDisplayName')
    SensitiveAssumptionText = Shapes::StringShape.new(name: 'SensitiveAssumptionText')
    ServiceEventStatus = Shapes::StringShape.new(name: 'ServiceEventStatus')
    ServiceName = Shapes::StringShape.new(name: 'ServiceName')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    ServiceUnavailableException = Shapes::StructureShape.new(name: 'ServiceUnavailableException')
    SessionDurationSeconds = Shapes::IntegerShape.new(name: 'SessionDurationSeconds')
    SessionToken = Shapes::StringShape.new(name: 'SessionToken')
    SignedUsdAmount = Shapes::StringShape.new(name: 'SignedUsdAmount')
    SourceEventType = Shapes::StringShape.new(name: 'SourceEventType')
    String = Shapes::StringShape.new(name: 'String')
    Subscription = Shapes::StructureShape.new(name: 'Subscription')
    SubscriptionChange = Shapes::StructureShape.new(name: 'SubscriptionChange')
    SubscriptionGroup = Shapes::StructureShape.new(name: 'SubscriptionGroup')
    SubscriptionGroupList = Shapes::ListShape.new(name: 'SubscriptionGroupList')
    SubscriptionRecordList = Shapes::ListShape.new(name: 'SubscriptionRecordList')
    SubscriptionSummary = Shapes::StructureShape.new(name: 'SubscriptionSummary')
    SubscriptionSummaryDimension = Shapes::StringShape.new(name: 'SubscriptionSummaryDimension')
    SubscriptionSummaryFilterBy = Shapes::MapShape.new(name: 'SubscriptionSummaryFilterBy')
    SubscriptionSummaryList = Shapes::ListShape.new(name: 'SubscriptionSummaryList')
    SupportPhone = Shapes::StringShape.new(name: 'SupportPhone')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagResourceResponse = Shapes::StructureShape.new(name: 'TagResourceResponse')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TaggableResourceArn = Shapes::StringShape.new(name: 'TaggableResourceArn')
    TaxCollectionType = Shapes::StringShape.new(name: 'TaxCollectionType')
    TaxLocalityCode = Shapes::StringShape.new(name: 'TaxLocalityCode')
    TaxRegistration = Shapes::StructureShape.new(name: 'TaxRegistration')
    TaxRegistrationId = Shapes::StringShape.new(name: 'TaxRegistrationId')
    TaxRegistrationList = Shapes::ListShape.new(name: 'TaxRegistrationList')
    TaxRegistrationNumber = Shapes::StringShape.new(name: 'TaxRegistrationNumber')
    TaxRegistrationType = Shapes::StringShape.new(name: 'TaxRegistrationType')
    ThirdPartyCostDescription = Shapes::StringShape.new(name: 'ThirdPartyCostDescription')
    ThirdPartyCostFrequency = Shapes::StringShape.new(name: 'ThirdPartyCostFrequency')
    ThirdPartyCostId = Shapes::StringShape.new(name: 'ThirdPartyCostId')
    ThirdPartyCostItem = Shapes::StructureShape.new(name: 'ThirdPartyCostItem')
    ThirdPartyCostItemList = Shapes::ListShape.new(name: 'ThirdPartyCostItemList')
    ThirdPartyCostLabel = Shapes::StringShape.new(name: 'ThirdPartyCostLabel')
    ThirdPartyCostMonth = Shapes::StringShape.new(name: 'ThirdPartyCostMonth')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    TierBand = Shapes::StructureShape.new(name: 'TierBand')
    TierBandList = Shapes::ListShape.new(name: 'TierBandList')
    TierSemantics = Shapes::StringShape.new(name: 'TierSemantics')
    TierUnit = Shapes::IntegerShape.new(name: 'TierUnit')
    TieredOverage = Shapes::StructureShape.new(name: 'TieredOverage')
    TieredPrice = Shapes::StructureShape.new(name: 'TieredPrice')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    TrialDays = Shapes::IntegerShape.new(name: 'TrialDays')
    UnitName = Shapes::StringShape.new(name: 'UnitName')
    UnitPrice = Shapes::StructureShape.new(name: 'UnitPrice')
    UnitPriceList = Shapes::ListShape.new(name: 'UnitPriceList')
    UnknownCostList = Shapes::ListShape.new(name: 'UnknownCostList')
    UnknownCostName = Shapes::StringShape.new(name: 'UnknownCostName')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UntagResourceResponse = Shapes::StructureShape.new(name: 'UntagResourceResponse')
    UpdateAppPaymentRegistrationRequest = Shapes::StructureShape.new(name: 'UpdateAppPaymentRegistrationRequest')
    UpdateAppPaymentRegistrationResponse = Shapes::StructureShape.new(name: 'UpdateAppPaymentRegistrationResponse')
    UpdateAppRequest = Shapes::StructureShape.new(name: 'UpdateAppRequest')
    UpdateAppResponse = Shapes::StructureShape.new(name: 'UpdateAppResponse')
    UpdateMetricRequest = Shapes::StructureShape.new(name: 'UpdateMetricRequest')
    UpdateMetricResponse = Shapes::StructureShape.new(name: 'UpdateMetricResponse')
    UpdateOneTimePriceRequest = Shapes::StructureShape.new(name: 'UpdateOneTimePriceRequest')
    UpdateOneTimePriceResponse = Shapes::StructureShape.new(name: 'UpdateOneTimePriceResponse')
    UpdatePlanRequest = Shapes::StructureShape.new(name: 'UpdatePlanRequest')
    UpdatePlanResponse = Shapes::StructureShape.new(name: 'UpdatePlanResponse')
    Url = Shapes::StringShape.new(name: 'Url')
    UsageGroup = Shapes::StructureShape.new(name: 'UsageGroup')
    UsageGroupList = Shapes::ListShape.new(name: 'UsageGroupList')
    UsageSource = Shapes::StringShape.new(name: 'UsageSource')
    UsageSourceMap = Shapes::MapShape.new(name: 'UsageSourceMap')
    UsageSpread = Shapes::StringShape.new(name: 'UsageSpread')
    UsageSummaryDimension = Shapes::StringShape.new(name: 'UsageSummaryDimension')
    UsageSummaryFilterBy = Shapes::MapShape.new(name: 'UsageSummaryFilterBy')
    UserCount = Shapes::IntegerShape.new(name: 'UserCount')
    UserId = Shapes::StringShape.new(name: 'UserId')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionField = Shapes::StructureShape.new(name: 'ValidationExceptionField')
    ValidationExceptionFieldList = Shapes::ListShape.new(name: 'ValidationExceptionFieldList')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    ValueKind = Shapes::StringShape.new(name: 'ValueKind')
    ValueShare = Shapes::FloatShape.new(name: 'ValueShare')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AlternativeInputs.add_member(:comparables_opt_in, Shapes::ShapeRef.new(shape: ComparablesOptIn, location_name: "comparablesOptIn"))
    AlternativeInputs.add_member(:comparables, Shapes::ShapeRef.new(shape: ComparableList, location_name: "comparables"))
    AlternativeInputs.add_member(:outside_options, Shapes::ShapeRef.new(shape: OutsideOptionList, location_name: "outsideOptions"))
    AlternativeInputs.struct_class = Types::AlternativeInputs

    AlternativesOutcome.add_member(:comparables_used, Shapes::ShapeRef.new(shape: ComparableNameList, required: true, location_name: "comparablesUsed"))
    AlternativesOutcome.add_member(:comparables_dropped, Shapes::ShapeRef.new(shape: DroppedComparableList, required: true, location_name: "comparablesDropped"))
    AlternativesOutcome.struct_class = Types::AlternativesOutcome

    App.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    App.add_member(:name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "name"))
    App.add_member(:description, Shapes::ShapeRef.new(shape: AppDescription, location_name: "description"))
    App.add_member(:status, Shapes::ShapeRef.new(shape: AppStatus, required: true, location_name: "status"))
    App.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    App.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "arn"))
    App.struct_class = Types::App

    AppList.member = Shapes::ShapeRef.new(shape: App)

    AppPaymentRegistration.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    AppPaymentRegistration.add_member(:status, Shapes::ShapeRef.new(shape: AppPaymentRegistrationStatus, required: true, location_name: "status"))
    AppPaymentRegistration.add_member(:payment_registration_id, Shapes::ShapeRef.new(shape: PaymentRegistrationId, location_name: "paymentRegistrationId"))
    AppPaymentRegistration.add_member(:payment_registration_status, Shapes::ShapeRef.new(shape: PaymentRegistrationStatus, location_name: "paymentRegistrationStatus"))
    AppPaymentRegistration.add_member(:additional_app_eligibility, Shapes::ShapeRef.new(shape: AdditionalAppEligibility, location_name: "additionalAppEligibility"))
    AppPaymentRegistration.add_member(:legal_name, Shapes::ShapeRef.new(shape: LegalName, location_name: "legalName"))
    AppPaymentRegistration.add_member(:developer_address, Shapes::ShapeRef.new(shape: DeveloperAddress, location_name: "developerAddress"))
    AppPaymentRegistration.add_member(:tax_registration_number, Shapes::ShapeRef.new(shape: TaxRegistrationNumber, location_name: "taxRegistrationNumber"))
    AppPaymentRegistration.add_member(:business_type, Shapes::ShapeRef.new(shape: BusinessType, location_name: "businessType"))
    AppPaymentRegistration.add_member(:email, Shapes::ShapeRef.new(shape: Email, location_name: "email"))
    AppPaymentRegistration.add_member(:support_email, Shapes::ShapeRef.new(shape: Email, location_name: "supportEmail"))
    AppPaymentRegistration.add_member(:display_name, Shapes::ShapeRef.new(shape: SellerDisplayName, location_name: "displayName"))
    AppPaymentRegistration.add_member(:support_phone, Shapes::ShapeRef.new(shape: SupportPhone, location_name: "supportPhone"))
    AppPaymentRegistration.add_member(:tax_registrations, Shapes::ShapeRef.new(shape: TaxRegistrationList, location_name: "taxRegistrations"))
    AppPaymentRegistration.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    AppPaymentRegistration.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    AppPaymentRegistration.struct_class = Types::AppPaymentRegistration

    AppQuota.add_member(:included_quantity, Shapes::ShapeRef.new(shape: QuotaAmount, required: true, location_name: "includedQuantity"))
    AppQuota.add_member(:overage_policy, Shapes::ShapeRef.new(shape: OveragePolicy, location_name: "overagePolicy"))
    AppQuota.add_member(:overage_price, Shapes::ShapeRef.new(shape: Price, location_name: "overagePrice"))
    AppQuota.add_member(:tiered_overage, Shapes::ShapeRef.new(shape: TieredOverage, location_name: "tieredOverage"))
    AppQuota.add_member(:max_quantity, Shapes::ShapeRef.new(shape: QuotaAmount, location_name: "maxQuantity"))
    AppQuota.struct_class = Types::AppQuota

    AppQuotaConfig.add_member(:flat, Shapes::ShapeRef.new(shape: AppQuota, location_name: "flat"))
    AppQuotaConfig.add_member(:tiered, Shapes::ShapeRef.new(shape: AppTieredQuota, location_name: "tiered"))
    AppQuotaConfig.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    AppQuotaConfig.add_member_subclass(:flat, Types::AppQuotaConfig::Flat)
    AppQuotaConfig.add_member_subclass(:tiered, Types::AppQuotaConfig::Tiered)
    AppQuotaConfig.add_member_subclass(:unknown, Types::AppQuotaConfig::Unknown)
    AppQuotaConfig.struct_class = Types::AppQuotaConfig

    AppQuotaMap.key = Shapes::ShapeRef.new(shape: MetricId)
    AppQuotaMap.value = Shapes::ShapeRef.new(shape: AppQuotaConfig)

    AppTieredQuota.add_member(:included_quantity, Shapes::ShapeRef.new(shape: QuotaAmount, required: true, location_name: "includedQuantity"))
    AppTieredQuota.add_member(:tiered_price, Shapes::ShapeRef.new(shape: TieredPrice, required: true, location_name: "tieredPrice"))
    AppTieredQuota.add_member(:max_quantity, Shapes::ShapeRef.new(shape: QuotaAmount, location_name: "maxQuantity"))
    AppTieredQuota.struct_class = Types::AppTieredQuota

    ArchiveMetricRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    ArchiveMetricRequest.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location: "uri", location_name: "metricId"))
    ArchiveMetricRequest.struct_class = Types::ArchiveMetricRequest

    ArchiveMetricResponse.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    ArchiveMetricResponse.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location_name: "metricId"))
    ArchiveMetricResponse.struct_class = Types::ArchiveMetricResponse

    ArchivePlanRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    ArchivePlanRequest.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, required: true, location: "uri", location_name: "planId"))
    ArchivePlanRequest.struct_class = Types::ArchivePlanRequest

    ArchivePlanResponse.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    ArchivePlanResponse.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, required: true, location_name: "planId"))
    ArchivePlanResponse.struct_class = Types::ArchivePlanResponse

    BillableAction.add_member(:name, Shapes::ShapeRef.new(shape: ActionName, location_name: "name"))
    BillableAction.add_member(:unit, Shapes::ShapeRef.new(shape: BillableUnit, location_name: "unit"))
    BillableAction.add_member(:unit_cost, Shapes::ShapeRef.new(shape: CostAmount, location_name: "unitCost"))
    BillableAction.add_member(:typical_monthly_usage, Shapes::ShapeRef.new(shape: PositiveQuantity, required: true, location_name: "typicalMonthlyUsage"))
    BillableAction.add_member(:minutes_saved, Shapes::ShapeRef.new(shape: NonNegativeQuantity, location_name: "minutesSaved"))
    BillableAction.add_member(:money_saved, Shapes::ShapeRef.new(shape: CostAmount, location_name: "moneySaved"))
    BillableAction.add_member(:value_per_use, Shapes::ShapeRef.new(shape: CostAmount, location_name: "valuePerUse"))
    BillableAction.struct_class = Types::BillableAction

    BillableActionList.member = Shapes::ShapeRef.new(shape: BillableAction)

    BreakEvenPoint.add_member(:cost_per_payer, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "costPerPayer"))
    BreakEvenPoint.add_member(:payers, Shapes::ShapeRef.new(shape: ModeledCount, required: true, location_name: "payers"))
    BreakEvenPoint.struct_class = Types::BreakEvenPoint

    BreakEvenRange.add_member(:expected, Shapes::ShapeRef.new(shape: BreakEvenPoint, required: true, location_name: "expected"))
    BreakEvenRange.add_member(:low, Shapes::ShapeRef.new(shape: BreakEvenPoint, required: true, location_name: "low"))
    BreakEvenRange.add_member(:high, Shapes::ShapeRef.new(shape: BreakEvenPoint, required: true, location_name: "high"))
    BreakEvenRange.struct_class = Types::BreakEvenRange

    CancelSubscriptionRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CancelSubscriptionRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    CancelSubscriptionRequest.add_member(:effective_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "effectiveAt"))
    CancelSubscriptionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    CancelSubscriptionRequest.struct_class = Types::CancelSubscriptionRequest

    CancelSubscriptionResponse.add_member(:subscription, Shapes::ShapeRef.new(shape: Subscription, required: true, location_name: "subscription"))
    CancelSubscriptionResponse.add_member(:cancellation_effective_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "cancellationEffectiveAt"))
    CancelSubscriptionResponse.struct_class = Types::CancelSubscriptionResponse

    CheckoutDropOff.add_member(:free_plan, Shapes::ShapeRef.new(shape: CheckoutDropOffShare, location_name: "freePlan"))
    CheckoutDropOff.add_member(:flat, Shapes::ShapeRef.new(shape: CheckoutDropOffShare, location_name: "flat"))
    CheckoutDropOff.add_member(:per_use, Shapes::ShapeRef.new(shape: CheckoutDropOffShare, location_name: "perUse"))
    CheckoutDropOff.add_member(:tiered, Shapes::ShapeRef.new(shape: CheckoutDropOffShare, location_name: "tiered"))
    CheckoutDropOff.struct_class = Types::CheckoutDropOff

    CheckoutItem.add_member(:one_time_price_id, Shapes::ShapeRef.new(shape: OneTimePriceId, required: true, location_name: "oneTimePriceId"))
    CheckoutItem.add_member(:quantity, Shapes::ShapeRef.new(shape: CheckoutItemQuantityInteger, location_name: "quantity"))
    CheckoutItem.struct_class = Types::CheckoutItem

    CheckoutItemList.member = Shapes::ShapeRef.new(shape: CheckoutItem)

    CheckoutOutcome.add_member(:payment_required, Shapes::ShapeRef.new(shape: CheckoutRedirect, location_name: "paymentRequired"))
    CheckoutOutcome.add_member(:payment_not_required, Shapes::ShapeRef.new(shape: SubscriptionChange, location_name: "paymentNotRequired"))
    CheckoutOutcome.add_member(:plan_selection_required, Shapes::ShapeRef.new(shape: PlanSelectionRedirect, location_name: "planSelectionRequired"))
    CheckoutOutcome.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CheckoutOutcome.add_member_subclass(:payment_required, Types::CheckoutOutcome::PaymentRequired)
    CheckoutOutcome.add_member_subclass(:payment_not_required, Types::CheckoutOutcome::PaymentNotRequired)
    CheckoutOutcome.add_member_subclass(:plan_selection_required, Types::CheckoutOutcome::PlanSelectionRequired)
    CheckoutOutcome.add_member_subclass(:unknown, Types::CheckoutOutcome::Unknown)
    CheckoutOutcome.struct_class = Types::CheckoutOutcome

    CheckoutRedirect.add_member(:checkout_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "checkoutUrl"))
    CheckoutRedirect.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "expiresAt"))
    CheckoutRedirect.struct_class = Types::CheckoutRedirect

    Comparable.add_member(:name, Shapes::ShapeRef.new(shape: ComparableName, location_name: "name"))
    Comparable.add_member(:url, Shapes::ShapeRef.new(shape: ComparableUrl, required: true, location_name: "url"))
    Comparable.add_member(:mechanism, Shapes::ShapeRef.new(shape: ComparableMechanism, required: true, location_name: "mechanism"))
    Comparable.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    Comparable.add_member(:cap, Shapes::ShapeRef.new(shape: NonNegativeQuantity, location_name: "cap"))
    Comparable.add_member(:included_units, Shapes::ShapeRef.new(shape: NonNegativeQuantity, location_name: "includedUnits"))
    Comparable.add_member(:overage_rate, Shapes::ShapeRef.new(shape: CostAmount, location_name: "overageRate"))
    Comparable.add_member(:quality, Shapes::ShapeRef.new(shape: AlternativeQuality, location_name: "quality"))
    Comparable.add_member(:features, Shapes::ShapeRef.new(shape: FeatureScoreMap, location_name: "features"))
    Comparable.struct_class = Types::Comparable

    ComparableList.member = Shapes::ShapeRef.new(shape: Comparable)

    ComparableNameList.member = Shapes::ShapeRef.new(shape: ComparableName)

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ConflictException.struct_class = Types::ConflictException

    CostCover.add_member(:margin, Shapes::ShapeRef.new(shape: MarginFraction, required: true, location_name: "margin"))
    CostCover.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    CostCover.struct_class = Types::CostCover

    CostCoverList.member = Shapes::ShapeRef.new(shape: CostCover)

    CostGroup.add_member(:key, Shapes::ShapeRef.new(shape: GroupKey, required: true, location_name: "key"))
    CostGroup.add_member(:cost, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "cost"))
    CostGroup.struct_class = Types::CostGroup

    CostGroupList.member = Shapes::ShapeRef.new(shape: CostGroup)

    CostInputs.add_member(:source, Shapes::ShapeRef.new(shape: CostSource, location_name: "source"))
    CostInputs.add_member(:unknown, Shapes::ShapeRef.new(shape: UnknownCostList, location_name: "unknown"))
    CostInputs.add_member(:fixed_monthly_cost, Shapes::ShapeRef.new(shape: CostAmount, location_name: "fixedMonthlyCost"))
    CostInputs.add_member(:margins, Shapes::ShapeRef.new(shape: MarginList, location_name: "margins"))
    CostInputs.struct_class = Types::CostInputs

    CostOutcome.add_member(:status, Shapes::ShapeRef.new(shape: PlanRecommendationCostStatus, required: true, location_name: "status"))
    CostOutcome.add_member(:cover_status, Shapes::ShapeRef.new(shape: CostCoverStatus, required: true, location_name: "coverStatus"))
    CostOutcome.add_member(:cover_prices, Shapes::ShapeRef.new(shape: CostCoverList, required: true, location_name: "coverPrices"))
    CostOutcome.add_member(:break_even, Shapes::ShapeRef.new(shape: BreakEvenRange, location_name: "breakEven"))
    CostOutcome.add_member(:implied_margin, Shapes::ShapeRef.new(shape: Double, location_name: "impliedMargin"))
    CostOutcome.struct_class = Types::CostOutcome

    CostTrackingConfiguration.add_member(:role_arn, Shapes::ShapeRef.new(shape: CostTrackingRoleArn, required: true, location_name: "roleArn"))
    CostTrackingConfiguration.struct_class = Types::CostTrackingConfiguration

    CreateAppPaymentRegistrationRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CreateAppPaymentRegistrationRequest.add_member(:legal_name, Shapes::ShapeRef.new(shape: LegalName, location_name: "legalName"))
    CreateAppPaymentRegistrationRequest.add_member(:developer_address, Shapes::ShapeRef.new(shape: DeveloperAddress, location_name: "developerAddress"))
    CreateAppPaymentRegistrationRequest.add_member(:tax_registration_number, Shapes::ShapeRef.new(shape: TaxRegistrationNumber, location_name: "taxRegistrationNumber"))
    CreateAppPaymentRegistrationRequest.add_member(:business_type, Shapes::ShapeRef.new(shape: BusinessType, location_name: "businessType"))
    CreateAppPaymentRegistrationRequest.add_member(:email, Shapes::ShapeRef.new(shape: Email, location_name: "email"))
    CreateAppPaymentRegistrationRequest.add_member(:support_email, Shapes::ShapeRef.new(shape: Email, location_name: "supportEmail"))
    CreateAppPaymentRegistrationRequest.add_member(:display_name, Shapes::ShapeRef.new(shape: SellerDisplayName, location_name: "displayName"))
    CreateAppPaymentRegistrationRequest.add_member(:support_phone, Shapes::ShapeRef.new(shape: SupportPhone, location_name: "supportPhone"))
    CreateAppPaymentRegistrationRequest.add_member(:invoice_logo, Shapes::ShapeRef.new(shape: InvoiceLogo, location_name: "invoiceLogo"))
    CreateAppPaymentRegistrationRequest.add_member(:tax_registrations, Shapes::ShapeRef.new(shape: TaxRegistrationList, location_name: "taxRegistrations"))
    CreateAppPaymentRegistrationRequest.add_member(:return_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "returnUrl"))
    CreateAppPaymentRegistrationRequest.add_member(:refresh_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "refreshUrl"))
    CreateAppPaymentRegistrationRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateAppPaymentRegistrationRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    CreateAppPaymentRegistrationRequest.struct_class = Types::CreateAppPaymentRegistrationRequest

    CreateAppPaymentRegistrationResponse.add_member(:registration_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "registrationUrl"))
    CreateAppPaymentRegistrationResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "expiresAt"))
    CreateAppPaymentRegistrationResponse.struct_class = Types::CreateAppPaymentRegistrationResponse

    CreateAppRequest.add_member(:name, Shapes::ShapeRef.new(shape: AppName, required: true, location_name: "name"))
    CreateAppRequest.add_member(:description, Shapes::ShapeRef.new(shape: AppDescription, location_name: "description"))
    CreateAppRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateAppRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateAppRequest.add_member(:cost_tracking, Shapes::ShapeRef.new(shape: CostTrackingConfiguration, location_name: "costTracking"))
    CreateAppRequest.struct_class = Types::CreateAppRequest

    CreateAppResponse.add_member(:app, Shapes::ShapeRef.new(shape: App, required: true, location_name: "app"))
    CreateAppResponse.struct_class = Types::CreateAppResponse

    CreateBillingPortalSessionRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CreateBillingPortalSessionRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    CreateBillingPortalSessionRequest.add_member(:return_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "returnUrl"))
    CreateBillingPortalSessionRequest.add_member(:refresh_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "refreshUrl"))
    CreateBillingPortalSessionRequest.add_member(:session_duration_seconds, Shapes::ShapeRef.new(shape: SessionDurationSeconds, location_name: "sessionDurationSeconds"))
    CreateBillingPortalSessionRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateBillingPortalSessionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    CreateBillingPortalSessionRequest.struct_class = Types::CreateBillingPortalSessionRequest

    CreateBillingPortalSessionResponse.add_member(:billing_portal_url, Shapes::ShapeRef.new(shape: EndUserPricingUrl, required: true, location_name: "billingPortalUrl"))
    CreateBillingPortalSessionResponse.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionToken, location_name: "sessionToken"))
    CreateBillingPortalSessionResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "expiresAt"))
    CreateBillingPortalSessionResponse.add_member(:manage_token, Shapes::ShapeRef.new(shape: SessionToken, location_name: "manageToken"))
    CreateBillingPortalSessionResponse.struct_class = Types::CreateBillingPortalSessionResponse

    CreateMetricRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CreateMetricRequest.add_member(:name, Shapes::ShapeRef.new(shape: MetricDisplayName, required: true, location_name: "name"))
    CreateMetricRequest.add_member(:description, Shapes::ShapeRef.new(shape: MetricDescription, required: true, location_name: "description"))
    CreateMetricRequest.add_member(:event_type, Shapes::ShapeRef.new(shape: SourceEventType, required: true, location_name: "eventType"))
    CreateMetricRequest.add_member(:unit_name, Shapes::ShapeRef.new(shape: UnitName, required: true, location_name: "unitName"))
    CreateMetricRequest.add_member(:definition, Shapes::ShapeRef.new(shape: MetricDefinition, required: true, location_name: "definition"))
    CreateMetricRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateMetricRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateMetricRequest.struct_class = Types::CreateMetricRequest

    CreateMetricResponse.add_member(:metric, Shapes::ShapeRef.new(shape: Metric, required: true, location_name: "metric"))
    CreateMetricResponse.struct_class = Types::CreateMetricResponse

    CreateOneTimeCheckoutSessionRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CreateOneTimeCheckoutSessionRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    CreateOneTimeCheckoutSessionRequest.add_member(:items, Shapes::ShapeRef.new(shape: CheckoutItemList, required: true, location_name: "items"))
    CreateOneTimeCheckoutSessionRequest.add_member(:return_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "returnUrl"))
    CreateOneTimeCheckoutSessionRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateOneTimeCheckoutSessionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    CreateOneTimeCheckoutSessionRequest.struct_class = Types::CreateOneTimeCheckoutSessionRequest

    CreateOneTimeCheckoutSessionResponse.add_member(:checkout_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "checkoutUrl"))
    CreateOneTimeCheckoutSessionResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "expiresAt"))
    CreateOneTimeCheckoutSessionResponse.add_member(:checkout_session_id, Shapes::ShapeRef.new(shape: CheckoutSessionId, required: true, location_name: "checkoutSessionId"))
    CreateOneTimeCheckoutSessionResponse.struct_class = Types::CreateOneTimeCheckoutSessionResponse

    CreateOneTimePriceRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CreateOneTimePriceRequest.add_member(:definition, Shapes::ShapeRef.new(shape: OneTimePriceDefinition, required: true, location_name: "definition"))
    CreateOneTimePriceRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateOneTimePriceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateOneTimePriceRequest.struct_class = Types::CreateOneTimePriceRequest

    CreateOneTimePriceResponse.add_member(:one_time_price, Shapes::ShapeRef.new(shape: OneTimePrice, required: true, location_name: "oneTimePrice"))
    CreateOneTimePriceResponse.struct_class = Types::CreateOneTimePriceResponse

    CreatePlanRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CreatePlanRequest.add_member(:definition, Shapes::ShapeRef.new(shape: PlanDefinition, required: true, location_name: "definition"))
    CreatePlanRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreatePlanRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreatePlanRequest.struct_class = Types::CreatePlanRequest

    CreatePlanResponse.add_member(:plan, Shapes::ShapeRef.new(shape: Plan, required: true, location_name: "plan"))
    CreatePlanResponse.struct_class = Types::CreatePlanResponse

    CreateSubscriptionCheckoutSessionRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    CreateSubscriptionCheckoutSessionRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    CreateSubscriptionCheckoutSessionRequest.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, location_name: "planId"))
    CreateSubscriptionCheckoutSessionRequest.add_member(:return_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "returnUrl"))
    CreateSubscriptionCheckoutSessionRequest.add_member(:refresh_url, Shapes::ShapeRef.new(shape: Url, required: true, location_name: "refreshUrl"))
    CreateSubscriptionCheckoutSessionRequest.add_member(:session_duration_seconds, Shapes::ShapeRef.new(shape: SessionDurationSeconds, location_name: "sessionDurationSeconds"))
    CreateSubscriptionCheckoutSessionRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateSubscriptionCheckoutSessionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    CreateSubscriptionCheckoutSessionRequest.struct_class = Types::CreateSubscriptionCheckoutSessionRequest

    CreateSubscriptionCheckoutSessionResponse.add_member(:outcome, Shapes::ShapeRef.new(shape: CheckoutOutcome, required: true, location_name: "outcome"))
    CreateSubscriptionCheckoutSessionResponse.struct_class = Types::CreateSubscriptionCheckoutSessionResponse

    CustomCharge.add_member(:charge_id, Shapes::ShapeRef.new(shape: ChargeId, required: true, location_name: "chargeId"))
    CustomCharge.add_member(:description, Shapes::ShapeRef.new(shape: CustomChargeDescription, required: true, location_name: "description"))
    CustomCharge.add_member(:amount, Shapes::ShapeRef.new(shape: PriceAmount, required: true, location_name: "amount"))
    CustomCharge.add_member(:currency, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currency"))
    CustomCharge.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, location_name: "metricId"))
    CustomCharge.add_member(:tax_code, Shapes::ShapeRef.new(shape: ProductTaxCode, location_name: "taxCode"))
    CustomCharge.struct_class = Types::CustomCharge

    CustomChargeList.member = Shapes::ShapeRef.new(shape: CustomCharge)

    CustomerType.add_member(:name, Shapes::ShapeRef.new(shape: CustomerTypeName, required: true, location_name: "name"))
    CustomerType.add_member(:share, Shapes::ShapeRef.new(shape: CustomerSegmentShare, required: true, location_name: "share"))
    CustomerType.add_member(:usage_multiplier, Shapes::ShapeRef.new(shape: SegmentMultiplier, required: true, location_name: "usageMultiplier"))
    CustomerType.add_member(:value_per_use_multiplier, Shapes::ShapeRef.new(shape: SegmentMultiplier, required: true, location_name: "valuePerUseMultiplier"))
    CustomerType.add_member(:usage_spread, Shapes::ShapeRef.new(shape: UsageSpread, location_name: "usageSpread"))
    CustomerType.add_member(:feature_weights, Shapes::ShapeRef.new(shape: FeatureWeightMap, location_name: "featureWeights"))
    CustomerType.struct_class = Types::CustomerType

    CustomerTypeDescriptionMap.key = Shapes::ShapeRef.new(shape: CustomerTypeName)
    CustomerTypeDescriptionMap.value = Shapes::ShapeRef.new(shape: SensitiveAssumptionText)

    CustomerTypeList.member = Shapes::ShapeRef.new(shape: CustomerType)

    DeleteAppRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    DeleteAppRequest.add_member(:identifier, Shapes::ShapeRef.new(shape: ResourceArn, location: "header", location_name: "x-amz-monetization-resource-arn"))
    DeleteAppRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, location: "querystring", location_name: "scope"))
    DeleteAppRequest.struct_class = Types::DeleteAppRequest

    DeleteAppResponse.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    DeleteAppResponse.add_member(:status, Shapes::ShapeRef.new(shape: AppStatus, required: true, location_name: "status"))
    DeleteAppResponse.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "arn"))
    DeleteAppResponse.struct_class = Types::DeleteAppResponse

    DeleteOneTimePriceRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    DeleteOneTimePriceRequest.add_member(:one_time_price_id, Shapes::ShapeRef.new(shape: OneTimePriceId, required: true, location: "uri", location_name: "oneTimePriceId"))
    DeleteOneTimePriceRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location: "querystring", location_name: "clientToken"))
    DeleteOneTimePriceRequest.struct_class = Types::DeleteOneTimePriceRequest

    DeleteOneTimePriceResponse.struct_class = Types::DeleteOneTimePriceResponse

    DeleteThirdPartyCostRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    DeleteThirdPartyCostRequest.add_member(:cost_id, Shapes::ShapeRef.new(shape: ThirdPartyCostId, required: true, location: "uri", location_name: "costId"))
    DeleteThirdPartyCostRequest.struct_class = Types::DeleteThirdPartyCostRequest

    DeleteThirdPartyCostResponse.struct_class = Types::DeleteThirdPartyCostResponse

    DeveloperAddress.add_member(:street1, Shapes::ShapeRef.new(shape: AddressLine, required: true, location_name: "street1"))
    DeveloperAddress.add_member(:street2, Shapes::ShapeRef.new(shape: AddressLine, location_name: "street2"))
    DeveloperAddress.add_member(:city, Shapes::ShapeRef.new(shape: AddressCity, required: true, location_name: "city"))
    DeveloperAddress.add_member(:state, Shapes::ShapeRef.new(shape: AddressState, required: true, location_name: "state"))
    DeveloperAddress.add_member(:postal_code, Shapes::ShapeRef.new(shape: PostalCode, required: true, location_name: "postalCode"))
    DeveloperAddress.add_member(:country, Shapes::ShapeRef.new(shape: CountryCode, required: true, location_name: "country"))
    DeveloperAddress.struct_class = Types::DeveloperAddress

    DroppedComparable.add_member(:name, Shapes::ShapeRef.new(shape: ComparableName, required: true, location_name: "name"))
    DroppedComparable.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    DroppedComparable.add_member(:reason, Shapes::ShapeRef.new(shape: RecommendationText, required: true, location_name: "reason"))
    DroppedComparable.struct_class = Types::DroppedComparable

    DroppedComparableList.member = Shapes::ShapeRef.new(shape: DroppedComparable)

    EntitlementMetricStatus.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location_name: "metricId"))
    EntitlementMetricStatus.add_member(:used_quantity, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "usedQuantity"))
    EntitlementMetricStatus.add_member(:included_quantity, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "includedQuantity"))
    EntitlementMetricStatus.add_member(:remaining_quantity, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "remainingQuantity"))
    EntitlementMetricStatus.struct_class = Types::EntitlementMetricStatus

    EntitlementMetricsList.member = Shapes::ShapeRef.new(shape: EntitlementMetricStatus)

    EntitlementReason.add_member(:category, Shapes::ShapeRef.new(shape: EntitlementReasonCategory, required: true, location_name: "category"))
    EntitlementReason.add_member(:code, Shapes::ShapeRef.new(shape: EntitlementReasonCode, required: true, location_name: "code"))
    EntitlementReason.struct_class = Types::EntitlementReason

    EvaluatedPlanPrice.add_member(:plan_code, Shapes::ShapeRef.new(shape: RecommendedPlanCode, required: true, location_name: "planCode"))
    EvaluatedPlanPrice.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    EvaluatedPlanPrice.add_member(:monthly_profit, Shapes::ShapeRef.new(shape: SignedUsdAmount, required: true, location_name: "monthlyProfit"))
    EvaluatedPlanPrice.add_member(:paid_share, Shapes::ShapeRef.new(shape: Fraction, required: true, location_name: "paidShare"))
    EvaluatedPlanPrice.add_member(:verdict, Shapes::ShapeRef.new(shape: RecommendationVerdict, required: true, location_name: "verdict"))
    EvaluatedPlanPrice.add_member(:plans, Shapes::ShapeRef.new(shape: RecommendedPlanList, location_name: "plans"))
    EvaluatedPlanPrice.add_member(:credit_packs, Shapes::ShapeRef.new(shape: RecommendedCreditPackList, location_name: "creditPacks"))
    EvaluatedPlanPrice.struct_class = Types::EvaluatedPlanPrice

    EvaluatedPlanPriceList.member = Shapes::ShapeRef.new(shape: EvaluatedPlanPrice)

    EventProperties.key = Shapes::ShapeRef.new(shape: PropertyKey)
    EventProperties.value = Shapes::ShapeRef.new(shape: PropertyValue)

    FeatureScoreMap.key = Shapes::ShapeRef.new(shape: FeatureName)
    FeatureScoreMap.value = Shapes::ShapeRef.new(shape: FeatureScore)

    FeatureScores.add_member(:app_scores, Shapes::ShapeRef.new(shape: FeatureScoreMap, required: true, location_name: "appScores"))
    FeatureScores.add_member(:weights, Shapes::ShapeRef.new(shape: FeatureWeightMap, location_name: "weights"))
    FeatureScores.struct_class = Types::FeatureScores

    FeatureWeightMap.key = Shapes::ShapeRef.new(shape: FeatureName)
    FeatureWeightMap.value = Shapes::ShapeRef.new(shape: FeatureWeight)

    FilterValueList.member = Shapes::ShapeRef.new(shape: FilterValueListMemberString)

    FilterValues.member = Shapes::ShapeRef.new(shape: FilterValue)

    FreeTierOutcome.add_member(:status, Shapes::ShapeRef.new(shape: FreeTierStatus, required: true, location_name: "status"))
    FreeTierOutcome.add_member(:status_source, Shapes::ShapeRef.new(shape: FreeTierStatusSource, location_name: "statusSource"))
    FreeTierOutcome.add_member(:trial_days, Shapes::ShapeRef.new(shape: TrialDays, location_name: "trialDays"))
    FreeTierOutcome.add_member(:free_users, Shapes::ShapeRef.new(shape: ModeledCount, location_name: "freeUsers"))
    FreeTierOutcome.add_member(:conversion, Shapes::ShapeRef.new(shape: Fraction, location_name: "conversion"))
    FreeTierOutcome.add_member(:monthly_cost, Shapes::ShapeRef.new(shape: Price, location_name: "monthlyCost"))
    FreeTierOutcome.struct_class = Types::FreeTierOutcome

    GetAppInfraCostSummaryRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetAppInfraCostSummaryRequest.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startedAt"))
    GetAppInfraCostSummaryRequest.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "endedAt"))
    GetAppInfraCostSummaryRequest.add_member(:cost_type, Shapes::ShapeRef.new(shape: CostType, required: true, location_name: "costType"))
    GetAppInfraCostSummaryRequest.add_member(:group_by, Shapes::ShapeRef.new(shape: InfraCostSummaryDimension, location_name: "groupBy"))
    GetAppInfraCostSummaryRequest.add_member(:filter_by, Shapes::ShapeRef.new(shape: InfraCostSummaryFilterBy, location_name: "filterBy"))
    GetAppInfraCostSummaryRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetAppInfraCostSummaryRequest.struct_class = Types::GetAppInfraCostSummaryRequest

    GetAppInfraCostSummaryResponse.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    GetAppInfraCostSummaryResponse.add_member(:cost_type, Shapes::ShapeRef.new(shape: CostType, required: true, location_name: "costType"))
    GetAppInfraCostSummaryResponse.add_member(:currency, Shapes::ShapeRef.new(shape: Currency, required: true, location_name: "currency"))
    GetAppInfraCostSummaryResponse.add_member(:group_by, Shapes::ShapeRef.new(shape: InfraCostSummaryDimension, required: true, location_name: "groupBy"))
    GetAppInfraCostSummaryResponse.add_member(:total, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "total"))
    GetAppInfraCostSummaryResponse.add_member(:groups, Shapes::ShapeRef.new(shape: CostGroupList, required: true, location_name: "groups"))
    GetAppInfraCostSummaryResponse.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startedAt"))
    GetAppInfraCostSummaryResponse.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "endedAt"))
    GetAppInfraCostSummaryResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetAppInfraCostSummaryResponse.struct_class = Types::GetAppInfraCostSummaryResponse

    GetAppPaymentRegistrationRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetAppPaymentRegistrationRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetAppPaymentRegistrationRequest.struct_class = Types::GetAppPaymentRegistrationRequest

    GetAppPaymentRegistrationResponse.add_member(:app_payment_registration, Shapes::ShapeRef.new(shape: AppPaymentRegistration, required: true, location_name: "appPaymentRegistration"))
    GetAppPaymentRegistrationResponse.struct_class = Types::GetAppPaymentRegistrationResponse

    GetAppRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetAppRequest.add_member(:identifier, Shapes::ShapeRef.new(shape: ResourceArn, location: "header", location_name: "x-amz-monetization-resource-arn"))
    GetAppRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, location: "querystring", location_name: "scope"))
    GetAppRequest.struct_class = Types::GetAppRequest

    GetAppResponse.add_member(:app, Shapes::ShapeRef.new(shape: App, required: true, location_name: "app"))
    GetAppResponse.struct_class = Types::GetAppResponse

    GetAppRevenueSummaryRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetAppRevenueSummaryRequest.add_member(:period, Shapes::ShapeRef.new(shape: BillingPeriod, location_name: "period"))
    GetAppRevenueSummaryRequest.add_member(:group_by, Shapes::ShapeRef.new(shape: RevenueSummaryDimension, location_name: "groupBy"))
    GetAppRevenueSummaryRequest.add_member(:filter_by, Shapes::ShapeRef.new(shape: RevenueSummaryFilterBy, location_name: "filterBy"))
    GetAppRevenueSummaryRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetAppRevenueSummaryRequest.struct_class = Types::GetAppRevenueSummaryRequest

    GetAppRevenueSummaryResponse.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    GetAppRevenueSummaryResponse.add_member(:period, Shapes::ShapeRef.new(shape: BillingPeriod, required: true, location_name: "period"))
    GetAppRevenueSummaryResponse.add_member(:currency, Shapes::ShapeRef.new(shape: Currency, required: true, location_name: "currency"))
    GetAppRevenueSummaryResponse.add_member(:group_by, Shapes::ShapeRef.new(shape: RevenueSummaryDimension, required: true, location_name: "groupBy"))
    GetAppRevenueSummaryResponse.add_member(:total_revenue, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "totalRevenue"))
    GetAppRevenueSummaryResponse.add_member(:subscription_revenue, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "subscriptionRevenue"))
    GetAppRevenueSummaryResponse.add_member(:usage_revenue, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "usageRevenue"))
    GetAppRevenueSummaryResponse.add_member(:groups, Shapes::ShapeRef.new(shape: RevenueGroupList, required: true, location_name: "groups"))
    GetAppRevenueSummaryResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetAppRevenueSummaryResponse.struct_class = Types::GetAppRevenueSummaryResponse

    GetAppSubscriptionSummaryRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetAppSubscriptionSummaryRequest.add_member(:group_by, Shapes::ShapeRef.new(shape: SubscriptionSummaryDimension, location_name: "groupBy"))
    GetAppSubscriptionSummaryRequest.add_member(:filter_by, Shapes::ShapeRef.new(shape: SubscriptionSummaryFilterBy, location_name: "filterBy"))
    GetAppSubscriptionSummaryRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetAppSubscriptionSummaryRequest.struct_class = Types::GetAppSubscriptionSummaryRequest

    GetAppSubscriptionSummaryResponse.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    GetAppSubscriptionSummaryResponse.add_member(:group_by, Shapes::ShapeRef.new(shape: SubscriptionSummaryDimension, required: true, location_name: "groupBy"))
    GetAppSubscriptionSummaryResponse.add_member(:total_subscribers, Shapes::ShapeRef.new(shape: Count, required: true, location_name: "totalSubscribers"))
    GetAppSubscriptionSummaryResponse.add_member(:groups, Shapes::ShapeRef.new(shape: SubscriptionGroupList, required: true, location_name: "groups"))
    GetAppSubscriptionSummaryResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetAppSubscriptionSummaryResponse.struct_class = Types::GetAppSubscriptionSummaryResponse

    GetAppUsageSummaryRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetAppUsageSummaryRequest.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startedAt"))
    GetAppUsageSummaryRequest.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "endedAt"))
    GetAppUsageSummaryRequest.add_member(:group_by, Shapes::ShapeRef.new(shape: UsageSummaryDimension, location_name: "groupBy"))
    GetAppUsageSummaryRequest.add_member(:filter_by, Shapes::ShapeRef.new(shape: UsageSummaryFilterBy, location_name: "filterBy"))
    GetAppUsageSummaryRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetAppUsageSummaryRequest.struct_class = Types::GetAppUsageSummaryRequest

    GetAppUsageSummaryResponse.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    GetAppUsageSummaryResponse.add_member(:group_by, Shapes::ShapeRef.new(shape: UsageSummaryDimension, required: true, location_name: "groupBy"))
    GetAppUsageSummaryResponse.add_member(:total_events, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "totalEvents"))
    GetAppUsageSummaryResponse.add_member(:groups, Shapes::ShapeRef.new(shape: UsageGroupList, required: true, location_name: "groups"))
    GetAppUsageSummaryResponse.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startedAt"))
    GetAppUsageSummaryResponse.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "endedAt"))
    GetAppUsageSummaryResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    GetAppUsageSummaryResponse.struct_class = Types::GetAppUsageSummaryResponse

    GetEntitlementDecisionRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetEntitlementDecisionRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location_name: "userId"))
    GetEntitlementDecisionRequest.add_member(:event_type, Shapes::ShapeRef.new(shape: SourceEventType, required: true, location_name: "eventType"))
    GetEntitlementDecisionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location_name: "scope"))
    GetEntitlementDecisionRequest.add_member(:quantity, Shapes::ShapeRef.new(shape: Quantity, required: true, location_name: "quantity"))
    GetEntitlementDecisionRequest.add_member(:properties, Shapes::ShapeRef.new(shape: EventProperties, location_name: "properties"))
    GetEntitlementDecisionRequest.struct_class = Types::GetEntitlementDecisionRequest

    GetEntitlementDecisionResponse.add_member(:decision, Shapes::ShapeRef.new(shape: EntitlementDecision, required: true, location_name: "decision"))
    GetEntitlementDecisionResponse.add_member(:reason, Shapes::ShapeRef.new(shape: EntitlementReason, required: true, location_name: "reason"))
    GetEntitlementDecisionResponse.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, location_name: "planId"))
    GetEntitlementDecisionResponse.add_member(:metrics, Shapes::ShapeRef.new(shape: EntitlementMetricsList, location_name: "metrics"))
    GetEntitlementDecisionResponse.struct_class = Types::GetEntitlementDecisionResponse

    GetMetricRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetMetricRequest.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location: "uri", location_name: "metricId"))
    GetMetricRequest.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location: "querystring", location_name: "stage"))
    GetMetricRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetMetricRequest.struct_class = Types::GetMetricRequest

    GetMetricResponse.add_member(:metric, Shapes::ShapeRef.new(shape: Metric, required: true, location_name: "metric"))
    GetMetricResponse.struct_class = Types::GetMetricResponse

    GetMetricUsageRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetMetricUsageRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    GetMetricUsageRequest.add_member(:started_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location: "querystring", location_name: "startedAt"))
    GetMetricUsageRequest.add_member(:ended_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location: "querystring", location_name: "endedAt"))
    GetMetricUsageRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetMetricUsageRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: GetMetricUsageMaxResults, location: "querystring", location_name: "maxResults"))
    GetMetricUsageRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetMetricUsageRequest.struct_class = Types::GetMetricUsageRequest

    GetMetricUsageResponse.add_member(:usage, Shapes::ShapeRef.new(shape: MetricUsageList, required: true, location_name: "usage"))
    GetMetricUsageResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetMetricUsageResponse.struct_class = Types::GetMetricUsageResponse

    GetOneTimePriceRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetOneTimePriceRequest.add_member(:one_time_price_id, Shapes::ShapeRef.new(shape: OneTimePriceId, required: true, location: "uri", location_name: "oneTimePriceId"))
    GetOneTimePriceRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetOneTimePriceRequest.struct_class = Types::GetOneTimePriceRequest

    GetOneTimePriceResponse.add_member(:one_time_price, Shapes::ShapeRef.new(shape: OneTimePrice, required: true, location_name: "oneTimePrice"))
    GetOneTimePriceResponse.struct_class = Types::GetOneTimePriceResponse

    GetPlanRecommendationRequest.add_member(:app_name, Shapes::ShapeRef.new(shape: PlanRecommendationAppName, location_name: "appName"))
    GetPlanRecommendationRequest.add_member(:segment, Shapes::ShapeRef.new(shape: CustomerSegment, required: true, location_name: "segment"))
    GetPlanRecommendationRequest.add_member(:app_type, Shapes::ShapeRef.new(shape: PlanRecommendationAppType, required: true, location_name: "appType"))
    GetPlanRecommendationRequest.add_member(:value_kind, Shapes::ShapeRef.new(shape: ValueKind, location_name: "valueKind"))
    GetPlanRecommendationRequest.add_member(:actions, Shapes::ShapeRef.new(shape: BillableActionList, required: true, location_name: "actions"))
    GetPlanRecommendationRequest.add_member(:hourly_rate, Shapes::ShapeRef.new(shape: HourlyRate, location_name: "hourlyRate"))
    GetPlanRecommendationRequest.add_member(:value_share, Shapes::ShapeRef.new(shape: ValueShare, location_name: "valueShare"))
    GetPlanRecommendationRequest.add_member(:features, Shapes::ShapeRef.new(shape: FeatureScores, location_name: "features"))
    GetPlanRecommendationRequest.add_member(:costs, Shapes::ShapeRef.new(shape: CostInputs, location_name: "costs"))
    GetPlanRecommendationRequest.add_member(:alternatives, Shapes::ShapeRef.new(shape: AlternativeInputs, location_name: "alternatives"))
    GetPlanRecommendationRequest.add_member(:market, Shapes::ShapeRef.new(shape: MarketInputs, location_name: "market"))
    GetPlanRecommendationRequest.add_member(:plan_options, Shapes::ShapeRef.new(shape: PlanOptions, location_name: "planOptions"))
    GetPlanRecommendationRequest.add_member(:context, Shapes::ShapeRef.new(shape: RequestContext, location_name: "context"))
    GetPlanRecommendationRequest.struct_class = Types::GetPlanRecommendationRequest

    GetPlanRecommendationResponse.add_member(:pricing_model, Shapes::ShapeRef.new(shape: PricingModel, required: true, location_name: "pricingModel"))
    GetPlanRecommendationResponse.add_member(:recommended_price, Shapes::ShapeRef.new(shape: Price, location_name: "recommendedPrice"))
    GetPlanRecommendationResponse.add_member(:recommended_price_range, Shapes::ShapeRef.new(shape: PriceRange, location_name: "recommendedPriceRange"))
    GetPlanRecommendationResponse.add_member(:unit_prices, Shapes::ShapeRef.new(shape: UnitPriceList, location_name: "unitPrices"))
    GetPlanRecommendationResponse.add_member(:plans, Shapes::ShapeRef.new(shape: RecommendedPlanList, required: true, location_name: "plans"))
    GetPlanRecommendationResponse.add_member(:credit_packs, Shapes::ShapeRef.new(shape: RecommendedCreditPackList, required: true, location_name: "creditPacks"))
    GetPlanRecommendationResponse.add_member(:verdict, Shapes::ShapeRef.new(shape: RecommendationVerdict, required: true, location_name: "verdict"))
    GetPlanRecommendationResponse.add_member(:confidence, Shapes::ShapeRef.new(shape: RecommendationConfidence, required: true, location_name: "confidence"))
    GetPlanRecommendationResponse.add_member(:confidence_reason, Shapes::ShapeRef.new(shape: RecommendationText, required: true, location_name: "confidenceReason"))
    GetPlanRecommendationResponse.add_member(:basis, Shapes::ShapeRef.new(shape: RecommendationText, required: true, location_name: "basis"))
    GetPlanRecommendationResponse.add_member(:costs, Shapes::ShapeRef.new(shape: CostOutcome, required: true, location_name: "costs"))
    GetPlanRecommendationResponse.add_member(:alternatives, Shapes::ShapeRef.new(shape: AlternativesOutcome, required: true, location_name: "alternatives"))
    GetPlanRecommendationResponse.add_member(:plan_options, Shapes::ShapeRef.new(shape: PlanOptionsOutcome, required: true, location_name: "planOptions"))
    GetPlanRecommendationResponse.add_member(:analysis, Shapes::ShapeRef.new(shape: PricingAnalysis, required: true, location_name: "analysis"))
    GetPlanRecommendationResponse.add_member(:recommendation_version, Shapes::ShapeRef.new(shape: RecommendationVersion, required: true, location_name: "recommendationVersion"))
    GetPlanRecommendationResponse.add_member(:summary, Shapes::ShapeRef.new(shape: RenderedText, required: true, location_name: "summary"))
    GetPlanRecommendationResponse.add_member(:details, Shapes::ShapeRef.new(shape: RenderedText, required: true, location_name: "details"))
    GetPlanRecommendationResponse.struct_class = Types::GetPlanRecommendationResponse

    GetPlanRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetPlanRequest.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, required: true, location: "uri", location_name: "planId"))
    GetPlanRequest.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location: "querystring", location_name: "stage"))
    GetPlanRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetPlanRequest.struct_class = Types::GetPlanRequest

    GetPlanResponse.add_member(:plan, Shapes::ShapeRef.new(shape: Plan, required: true, location_name: "plan"))
    GetPlanResponse.struct_class = Types::GetPlanResponse

    GetSubscriptionHistoryRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetSubscriptionHistoryRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    GetSubscriptionHistoryRequest.add_member(:effective_after, Shapes::ShapeRef.new(shape: Timestamp, location: "querystring", location_name: "effectiveAfter"))
    GetSubscriptionHistoryRequest.add_member(:effective_before, Shapes::ShapeRef.new(shape: Timestamp, location: "querystring", location_name: "effectiveBefore"))
    GetSubscriptionHistoryRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetSubscriptionHistoryRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetSubscriptionHistoryRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetSubscriptionHistoryRequest.struct_class = Types::GetSubscriptionHistoryRequest

    GetSubscriptionHistoryResponse.add_member(:items, Shapes::ShapeRef.new(shape: SubscriptionRecordList, required: true, location_name: "items"))
    GetSubscriptionHistoryResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetSubscriptionHistoryResponse.struct_class = Types::GetSubscriptionHistoryResponse

    GetSubscriptionRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetSubscriptionRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    GetSubscriptionRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    GetSubscriptionRequest.struct_class = Types::GetSubscriptionRequest

    GetSubscriptionResponse.add_member(:subscription, Shapes::ShapeRef.new(shape: Subscription, required: true, location_name: "subscription"))
    GetSubscriptionResponse.add_member(:pending_change, Shapes::ShapeRef.new(shape: PendingChange, location_name: "pendingChange"))
    GetSubscriptionResponse.add_member(:current_period_ends_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "currentPeriodEndsAt"))
    GetSubscriptionResponse.struct_class = Types::GetSubscriptionResponse

    GetThirdPartyCostRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    GetThirdPartyCostRequest.add_member(:cost_id, Shapes::ShapeRef.new(shape: ThirdPartyCostId, required: true, location: "uri", location_name: "costId"))
    GetThirdPartyCostRequest.struct_class = Types::GetThirdPartyCostRequest

    GetThirdPartyCostResponse.add_member(:item, Shapes::ShapeRef.new(shape: ThirdPartyCostItem, required: true, location_name: "item"))
    GetThirdPartyCostResponse.struct_class = Types::GetThirdPartyCostResponse

    GroupByFieldList.member = Shapes::ShapeRef.new(shape: IdentifierField)

    IdempotencyConflictException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    IdempotencyConflictException.struct_class = Types::IdempotencyConflictException

    InfraCostSummaryFilterBy.key = Shapes::ShapeRef.new(shape: InfraCostSummaryDimension)
    InfraCostSummaryFilterBy.value = Shapes::ShapeRef.new(shape: FilterValues)

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    InvalidConfigurationException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    InvalidConfigurationException.struct_class = Types::InvalidConfigurationException

    ListAppsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListAppsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListAppsRequest.struct_class = Types::ListAppsRequest

    ListAppsResponse.add_member(:apps, Shapes::ShapeRef.new(shape: AppList, required: true, location_name: "apps"))
    ListAppsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListAppsResponse.struct_class = Types::ListAppsResponse

    ListMetricsRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    ListMetricsRequest.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location: "querystring", location_name: "stage"))
    ListMetricsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListMetricsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListMetricsRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    ListMetricsRequest.struct_class = Types::ListMetricsRequest

    ListMetricsResponse.add_member(:metrics, Shapes::ShapeRef.new(shape: MetricList, required: true, location_name: "metrics"))
    ListMetricsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListMetricsResponse.struct_class = Types::ListMetricsResponse

    ListOneTimePricesRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    ListOneTimePricesRequest.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location: "querystring", location_name: "stage"))
    ListOneTimePricesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: Integer, location: "querystring", location_name: "maxResults"))
    ListOneTimePricesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location: "querystring", location_name: "nextToken"))
    ListOneTimePricesRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    ListOneTimePricesRequest.struct_class = Types::ListOneTimePricesRequest

    ListOneTimePricesResponse.add_member(:one_time_prices, Shapes::ShapeRef.new(shape: OneTimePriceList, required: true, location_name: "oneTimePrices"))
    ListOneTimePricesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "nextToken"))
    ListOneTimePricesResponse.struct_class = Types::ListOneTimePricesResponse

    ListPlansRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    ListPlansRequest.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location: "querystring", location_name: "stage"))
    ListPlansRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListPlansRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListPlansRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    ListPlansRequest.struct_class = Types::ListPlansRequest

    ListPlansResponse.add_member(:plans, Shapes::ShapeRef.new(shape: PlanList, required: true, location_name: "plans"))
    ListPlansResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListPlansResponse.struct_class = Types::ListPlansResponse

    ListSubscriptionsRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    ListSubscriptionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListSubscriptionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListSubscriptionsRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    ListSubscriptionsRequest.struct_class = Types::ListSubscriptionsRequest

    ListSubscriptionsResponse.add_member(:items, Shapes::ShapeRef.new(shape: SubscriptionSummaryList, required: true, location_name: "items"))
    ListSubscriptionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListSubscriptionsResponse.struct_class = Types::ListSubscriptionsResponse

    ListTagsForResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    ListThirdPartyCostsRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    ListThirdPartyCostsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListThirdPartyCostsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListThirdPartyCostsRequest.struct_class = Types::ListThirdPartyCostsRequest

    ListThirdPartyCostsResponse.add_member(:items, Shapes::ShapeRef.new(shape: ThirdPartyCostItemList, required: true, location_name: "items"))
    ListThirdPartyCostsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListThirdPartyCostsResponse.struct_class = Types::ListThirdPartyCostsResponse

    MarginList.member = Shapes::ShapeRef.new(shape: MarginFraction)

    MarketInputs.add_member(:expected_users, Shapes::ShapeRef.new(shape: ExpectedUsers, location_name: "expectedUsers"))
    MarketInputs.add_member(:measured_conversion, Shapes::ShapeRef.new(shape: MeasuredConversion, location_name: "measuredConversion"))
    MarketInputs.add_member(:customer_types, Shapes::ShapeRef.new(shape: CustomerTypeList, location_name: "customerTypes"))
    MarketInputs.add_member(:checkout_drop_off, Shapes::ShapeRef.new(shape: CheckoutDropOff, location_name: "checkoutDropOff"))
    MarketInputs.struct_class = Types::MarketInputs

    MaxTierOutcome.add_member(:status, Shapes::ShapeRef.new(shape: MaxTierStatus, required: true, location_name: "status"))
    MaxTierOutcome.add_member(:price, Shapes::ShapeRef.new(shape: Price, location_name: "price"))
    MaxTierOutcome.struct_class = Types::MaxTierOutcome

    MeasuredConversion.add_member(:paying_users, Shapes::ShapeRef.new(shape: PayingUserCount, required: true, location_name: "payingUsers"))
    MeasuredConversion.add_member(:users, Shapes::ShapeRef.new(shape: UserCount, required: true, location_name: "users"))
    MeasuredConversion.struct_class = Types::MeasuredConversion

    Metric.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    Metric.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location_name: "metricId"))
    Metric.add_member(:name, Shapes::ShapeRef.new(shape: MetricDisplayName, required: true, location_name: "name"))
    Metric.add_member(:description, Shapes::ShapeRef.new(shape: MetricDescription, required: true, location_name: "description"))
    Metric.add_member(:event_type, Shapes::ShapeRef.new(shape: SourceEventType, required: true, location_name: "eventType"))
    Metric.add_member(:unit_name, Shapes::ShapeRef.new(shape: UnitName, required: true, location_name: "unitName"))
    Metric.add_member(:definition, Shapes::ShapeRef.new(shape: MetricDefinition, required: true, location_name: "definition"))
    Metric.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "arn"))
    Metric.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location_name: "stage"))
    Metric.struct_class = Types::Metric

    MetricDefinition.add_member(:filters, Shapes::ShapeRef.new(shape: MetricFilterList, required: true, location_name: "filters"))
    MetricDefinition.add_member(:function, Shapes::ShapeRef.new(shape: AggregationFunction, required: true, location_name: "function"))
    MetricDefinition.add_member(:function_field, Shapes::ShapeRef.new(shape: IdentifierField, location_name: "functionField"))
    MetricDefinition.add_member(:group_by, Shapes::ShapeRef.new(shape: GroupByFieldList, required: true, location_name: "groupBy"))
    MetricDefinition.add_member(:period, Shapes::ShapeRef.new(shape: PeriodType, required: true, location_name: "period"))
    MetricDefinition.struct_class = Types::MetricDefinition

    MetricFilter.add_member(:field, Shapes::ShapeRef.new(shape: IdentifierField, required: true, location_name: "field"))
    MetricFilter.add_member(:operator, Shapes::ShapeRef.new(shape: FilterOperator, required: true, location_name: "operator"))
    MetricFilter.add_member(:values, Shapes::ShapeRef.new(shape: FilterValueList, required: true, location_name: "values"))
    MetricFilter.struct_class = Types::MetricFilter

    MetricFilterList.member = Shapes::ShapeRef.new(shape: MetricFilter)

    MetricList.member = Shapes::ShapeRef.new(shape: Metric)

    MetricUsage.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location_name: "metricId"))
    MetricUsage.add_member(:quantity, Shapes::ShapeRef.new(shape: Quantity, required: true, location_name: "quantity"))
    MetricUsage.struct_class = Types::MetricUsage

    MetricUsageList.member = Shapes::ShapeRef.new(shape: MetricUsage)

    ModelComparison.add_member(:pricing_model, Shapes::ShapeRef.new(shape: PricingModel, required: true, location_name: "pricingModel"))
    ModelComparison.add_member(:monthly_profit, Shapes::ShapeRef.new(shape: SignedUsdAmount, required: true, location_name: "monthlyProfit"))
    ModelComparison.add_member(:monthly_revenue, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "monthlyRevenue"))
    ModelComparison.add_member(:margin, Shapes::ShapeRef.new(shape: Double, location_name: "margin"))
    ModelComparison.add_member(:paid_share, Shapes::ShapeRef.new(shape: Fraction, required: true, location_name: "paidShare"))
    ModelComparison.struct_class = Types::ModelComparison

    ModelComparisonList.member = Shapes::ShapeRef.new(shape: ModelComparison)

    OneTimePrice.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "arn"))
    OneTimePrice.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    OneTimePrice.add_member(:one_time_price_id, Shapes::ShapeRef.new(shape: OneTimePriceId, required: true, location_name: "oneTimePriceId"))
    OneTimePrice.add_member(:definition, Shapes::ShapeRef.new(shape: OneTimePriceDefinition, required: true, location_name: "definition"))
    OneTimePrice.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location_name: "stage"))
    OneTimePrice.struct_class = Types::OneTimePrice

    OneTimePriceDefinition.add_member(:name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "name"))
    OneTimePriceDefinition.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    OneTimePriceDefinition.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location_name: "metricId"))
    OneTimePriceDefinition.add_member(:capacity, Shapes::ShapeRef.new(shape: QuotaAmount, required: true, location_name: "capacity"))
    OneTimePriceDefinition.struct_class = Types::OneTimePriceDefinition

    OneTimePriceList.member = Shapes::ShapeRef.new(shape: OneTimePrice)

    OutsideOption.add_member(:name, Shapes::ShapeRef.new(shape: ComparableName, required: true, location_name: "name"))
    OutsideOption.add_member(:monthly_cost, Shapes::ShapeRef.new(shape: CostAmount, required: true, location_name: "monthlyCost"))
    OutsideOption.add_member(:quality, Shapes::ShapeRef.new(shape: AlternativeQuality, location_name: "quality"))
    OutsideOption.add_member(:features, Shapes::ShapeRef.new(shape: FeatureScoreMap, location_name: "features"))
    OutsideOption.struct_class = Types::OutsideOption

    OutsideOptionList.member = Shapes::ShapeRef.new(shape: OutsideOption)

    PaymentFailurePolicy.add_member(:retry_attempts, Shapes::ShapeRef.new(shape: PaymentFailurePolicyRetryAttemptsInteger, location_name: "retryAttempts"))
    PaymentFailurePolicy.add_member(:retry_window_days, Shapes::ShapeRef.new(shape: PaymentFailurePolicyRetryWindowDaysInteger, location_name: "retryWindowDays"))
    PaymentFailurePolicy.add_member(:downgrade_to_plan_id, Shapes::ShapeRef.new(shape: PlanId, location_name: "downgradeToPlanId"))
    PaymentFailurePolicy.struct_class = Types::PaymentFailurePolicy

    PendingChange.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, location_name: "planId"))
    PendingChange.add_member(:plan_name, Shapes::ShapeRef.new(shape: PlanName, location_name: "planName"))
    PendingChange.add_member(:effective_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "effectiveAt"))
    PendingChange.struct_class = Types::PendingChange

    Plan.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    Plan.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, required: true, location_name: "planId"))
    Plan.add_member(:definition, Shapes::ShapeRef.new(shape: PlanDefinition, required: true, location_name: "definition"))
    Plan.add_member(:stage, Shapes::ShapeRef.new(shape: PlanStage, location_name: "stage"))
    Plan.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    Plan.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    Plan.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "arn"))
    Plan.struct_class = Types::Plan

    PlanDefinition.add_member(:name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "name"))
    PlanDefinition.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "description"))
    PlanDefinition.add_member(:billing_cycle, Shapes::ShapeRef.new(shape: BillingCycle, required: true, location_name: "billingCycle"))
    PlanDefinition.add_member(:subscription_price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "subscriptionPrice"))
    PlanDefinition.add_member(:included_quotas, Shapes::ShapeRef.new(shape: AppQuotaMap, location_name: "includedQuotas"))
    PlanDefinition.add_member(:tax_code, Shapes::ShapeRef.new(shape: ProductTaxCode, location_name: "taxCode"))
    PlanDefinition.add_member(:payment_failure_policy, Shapes::ShapeRef.new(shape: PaymentFailurePolicy, location_name: "paymentFailurePolicy"))
    PlanDefinition.struct_class = Types::PlanDefinition

    PlanList.member = Shapes::ShapeRef.new(shape: Plan)

    PlanOptions.add_member(:pricing_model_preference, Shapes::ShapeRef.new(shape: PricingModel, location_name: "pricingModelPreference"))
    PlanOptions.add_member(:free_tier_inclusion, Shapes::ShapeRef.new(shape: PlanInclusion, location_name: "freeTierInclusion"))
    PlanOptions.add_member(:max_tier_inclusion, Shapes::ShapeRef.new(shape: PlanInclusion, location_name: "maxTierInclusion"))
    PlanOptions.add_member(:annual_plan_inclusion, Shapes::ShapeRef.new(shape: PlanInclusion, location_name: "annualPlanInclusion"))
    PlanOptions.add_member(:credit_pack_inclusion, Shapes::ShapeRef.new(shape: PlanInclusion, location_name: "creditPackInclusion"))
    PlanOptions.add_member(:plan_prices, Shapes::ShapeRef.new(shape: PlanPriceList, location_name: "planPrices"))
    PlanOptions.add_member(:published_price, Shapes::ShapeRef.new(shape: PublishedPrice, location_name: "publishedPrice"))
    PlanOptions.struct_class = Types::PlanOptions

    PlanOptionsOutcome.add_member(:preference_outcome, Shapes::ShapeRef.new(shape: PricingPreferenceOutcome, required: true, location_name: "preferenceOutcome"))
    PlanOptionsOutcome.add_member(:free_tier, Shapes::ShapeRef.new(shape: FreeTierOutcome, location_name: "freeTier"))
    PlanOptionsOutcome.add_member(:max_tier, Shapes::ShapeRef.new(shape: MaxTierOutcome, location_name: "maxTier"))
    PlanOptionsOutcome.add_member(:evaluated_plan_prices, Shapes::ShapeRef.new(shape: EvaluatedPlanPriceList, required: true, location_name: "evaluatedPlanPrices"))
    PlanOptionsOutcome.struct_class = Types::PlanOptionsOutcome

    PlanPrice.add_member(:plan_code, Shapes::ShapeRef.new(shape: RecommendedPlanCode, required: true, location_name: "planCode"))
    PlanPrice.add_member(:action_name, Shapes::ShapeRef.new(shape: ActionName, location_name: "actionName"))
    PlanPrice.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    PlanPrice.struct_class = Types::PlanPrice

    PlanPriceList.member = Shapes::ShapeRef.new(shape: PlanPrice)

    PlanSelectionRedirect.add_member(:pricing_url, Shapes::ShapeRef.new(shape: EndUserPricingUrl, required: true, location_name: "pricingUrl"))
    PlanSelectionRedirect.add_member(:session_token, Shapes::ShapeRef.new(shape: SessionToken, location_name: "sessionToken"))
    PlanSelectionRedirect.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    PlanSelectionRedirect.struct_class = Types::PlanSelectionRedirect

    Price.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    Price.add_member(:amount, Shapes::ShapeRef.new(shape: PriceAmount, required: true, location_name: "amount"))
    Price.struct_class = Types::Price

    PriceRange.add_member(:low, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "low"))
    PriceRange.add_member(:high, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "high"))
    PriceRange.struct_class = Types::PriceRange

    PricingAnalysis.add_member(:model_comparison, Shapes::ShapeRef.new(shape: ModelComparisonList, required: true, location_name: "modelComparison"))
    PricingAnalysis.add_member(:pricing_model_caveats, Shapes::ShapeRef.new(shape: PricingModelCaveatList, required: true, location_name: "pricingModelCaveats"))
    PricingAnalysis.add_member(:friction_alternative, Shapes::ShapeRef.new(shape: PricingModel, location_name: "frictionAlternative"))
    PricingAnalysis.struct_class = Types::PricingAnalysis

    PricingModelCaveatList.member = Shapes::ShapeRef.new(shape: PricingModelCaveat)

    PublishDraftRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    PublishDraftRequest.struct_class = Types::PublishDraftRequest

    PublishDraftResponse.add_member(:app, Shapes::ShapeRef.new(shape: App, required: true, location_name: "app"))
    PublishDraftResponse.struct_class = Types::PublishDraftResponse

    PublishedPrice.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    PublishedPrice.add_member(:amount, Shapes::ShapeRef.new(shape: PriceAmount, required: true, location_name: "amount"))
    PublishedPrice.struct_class = Types::PublishedPrice

    PutAwsServiceEventRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    PutAwsServiceEventRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    PutAwsServiceEventRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location_name: "userId"))
    PutAwsServiceEventRequest.add_member(:service, Shapes::ShapeRef.new(shape: ServiceName, required: true, location_name: "service"))
    PutAwsServiceEventRequest.add_member(:operation, Shapes::ShapeRef.new(shape: OperationName, required: true, location_name: "operation"))
    PutAwsServiceEventRequest.add_member(:quantity, Shapes::ShapeRef.new(shape: Quantity, location_name: "quantity"))
    PutAwsServiceEventRequest.add_member(:timestamp, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "timestamp"))
    PutAwsServiceEventRequest.add_member(:aws_region, Shapes::ShapeRef.new(shape: Region, location_name: "awsRegion"))
    PutAwsServiceEventRequest.add_member(:properties, Shapes::ShapeRef.new(shape: EventProperties, location_name: "properties"))
    PutAwsServiceEventRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    PutAwsServiceEventRequest.struct_class = Types::PutAwsServiceEventRequest

    PutAwsServiceEventResponse.add_member(:event_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "eventId"))
    PutAwsServiceEventResponse.add_member(:status, Shapes::ShapeRef.new(shape: ServiceEventStatus, required: true, location_name: "status"))
    PutAwsServiceEventResponse.struct_class = Types::PutAwsServiceEventResponse

    PutCustomChargesRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    PutCustomChargesRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location: "uri", location_name: "userId"))
    PutCustomChargesRequest.add_member(:charges, Shapes::ShapeRef.new(shape: CustomChargeList, required: true, location_name: "charges"))
    PutCustomChargesRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    PutCustomChargesRequest.struct_class = Types::PutCustomChargesRequest

    PutCustomChargesResponse.add_member(:billing_period_start_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "billingPeriodStartAt"))
    PutCustomChargesResponse.add_member(:billing_period_end_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "billingPeriodEndAt"))
    PutCustomChargesResponse.struct_class = Types::PutCustomChargesResponse

    PutEventRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    PutEventRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    PutEventRequest.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location_name: "userId"))
    PutEventRequest.add_member(:event_type, Shapes::ShapeRef.new(shape: SourceEventType, required: true, location_name: "eventType"))
    PutEventRequest.add_member(:quantity, Shapes::ShapeRef.new(shape: Quantity, required: true, location_name: "quantity"))
    PutEventRequest.add_member(:timestamp, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "timestamp"))
    PutEventRequest.add_member(:properties, Shapes::ShapeRef.new(shape: EventProperties, location_name: "properties"))
    PutEventRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    PutEventRequest.struct_class = Types::PutEventRequest

    PutEventResponse.add_member(:event_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "eventId"))
    PutEventResponse.add_member(:status, Shapes::ShapeRef.new(shape: String, required: true, location_name: "status"))
    PutEventResponse.struct_class = Types::PutEventResponse

    PutThirdPartyCostRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    PutThirdPartyCostRequest.add_member(:cost_id, Shapes::ShapeRef.new(shape: ThirdPartyCostId, location_name: "costId"))
    PutThirdPartyCostRequest.add_member(:label, Shapes::ShapeRef.new(shape: ThirdPartyCostLabel, required: true, location_name: "label"))
    PutThirdPartyCostRequest.add_member(:amount, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "amount"))
    PutThirdPartyCostRequest.add_member(:frequency, Shapes::ShapeRef.new(shape: ThirdPartyCostFrequency, location_name: "frequency"))
    PutThirdPartyCostRequest.add_member(:currency, Shapes::ShapeRef.new(shape: Currency, location_name: "currency"))
    PutThirdPartyCostRequest.add_member(:description, Shapes::ShapeRef.new(shape: ThirdPartyCostDescription, location_name: "description"))
    PutThirdPartyCostRequest.add_member(:effective_from, Shapes::ShapeRef.new(shape: ThirdPartyCostMonth, location_name: "effectiveFrom"))
    PutThirdPartyCostRequest.add_member(:effective_to, Shapes::ShapeRef.new(shape: ThirdPartyCostMonth, location_name: "effectiveTo"))
    PutThirdPartyCostRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    PutThirdPartyCostRequest.struct_class = Types::PutThirdPartyCostRequest

    PutThirdPartyCostResponse.add_member(:item, Shapes::ShapeRef.new(shape: ThirdPartyCostItem, required: true, location_name: "item"))
    PutThirdPartyCostResponse.struct_class = Types::PutThirdPartyCostResponse

    RecommendedCreditPack.add_member(:name, Shapes::ShapeRef.new(shape: RecommendedPlanName, required: true, location_name: "name"))
    RecommendedCreditPack.add_member(:action_name, Shapes::ShapeRef.new(shape: ActionName, required: true, location_name: "actionName"))
    RecommendedCreditPack.add_member(:quantity, Shapes::ShapeRef.new(shape: QuotaAmount, required: true, location_name: "quantity"))
    RecommendedCreditPack.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    RecommendedCreditPack.struct_class = Types::RecommendedCreditPack

    RecommendedCreditPackList.member = Shapes::ShapeRef.new(shape: RecommendedCreditPack)

    RecommendedPlan.add_member(:plan_code, Shapes::ShapeRef.new(shape: RecommendedPlanCode, required: true, location_name: "planCode"))
    RecommendedPlan.add_member(:name, Shapes::ShapeRef.new(shape: RecommendedPlanName, required: true, location_name: "name"))
    RecommendedPlan.add_member(:billing_cycle, Shapes::ShapeRef.new(shape: BillingCycle, required: true, location_name: "billingCycle"))
    RecommendedPlan.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    RecommendedPlan.add_member(:included_quotas, Shapes::ShapeRef.new(shape: RecommendedQuotaList, required: true, location_name: "includedQuotas"))
    RecommendedPlan.add_member(:upgrade_plan_codes, Shapes::ShapeRef.new(shape: RecommendedPlanCodeList, required: true, location_name: "upgradePlanCodes"))
    RecommendedPlan.add_member(:downgrade_plan_codes, Shapes::ShapeRef.new(shape: RecommendedPlanCodeList, required: true, location_name: "downgradePlanCodes"))
    RecommendedPlan.struct_class = Types::RecommendedPlan

    RecommendedPlanCodeList.member = Shapes::ShapeRef.new(shape: RecommendedPlanCode)

    RecommendedPlanList.member = Shapes::ShapeRef.new(shape: RecommendedPlan)

    RecommendedQuota.add_member(:action_name, Shapes::ShapeRef.new(shape: ActionName, required: true, location_name: "actionName"))
    RecommendedQuota.add_member(:included_quantity, Shapes::ShapeRef.new(shape: QuotaAmount, required: true, location_name: "includedQuantity"))
    RecommendedQuota.add_member(:overage_policy, Shapes::ShapeRef.new(shape: OveragePolicy, required: true, location_name: "overagePolicy"))
    RecommendedQuota.add_member(:overage_price, Shapes::ShapeRef.new(shape: Price, location_name: "overagePrice"))
    RecommendedQuota.struct_class = Types::RecommendedQuota

    RecommendedQuotaList.member = Shapes::ShapeRef.new(shape: RecommendedQuota)

    RequestContext.add_member(:non_aws_costs_note, Shapes::ShapeRef.new(shape: SensitiveAssumptionText, location_name: "nonAwsCostsNote"))
    RequestContext.add_member(:value_basis, Shapes::ShapeRef.new(shape: SensitiveAssumptionText, location_name: "valueBasis"))
    RequestContext.add_member(:expected_users_basis, Shapes::ShapeRef.new(shape: SensitiveAssumptionText, location_name: "expectedUsersBasis"))
    RequestContext.add_member(:usage_sources, Shapes::ShapeRef.new(shape: UsageSourceMap, location_name: "usageSources"))
    RequestContext.add_member(:customer_type_descriptions, Shapes::ShapeRef.new(shape: CustomerTypeDescriptionMap, location_name: "customerTypeDescriptions"))
    RequestContext.struct_class = Types::RequestContext

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    RevenueGroup.add_member(:key, Shapes::ShapeRef.new(shape: GroupKey, required: true, location_name: "key"))
    RevenueGroup.add_member(:users, Shapes::ShapeRef.new(shape: Count, location_name: "users"))
    RevenueGroup.add_member(:subscription_revenue, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "subscriptionRevenue"))
    RevenueGroup.add_member(:usage_revenue, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "usageRevenue"))
    RevenueGroup.add_member(:total_revenue, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "totalRevenue"))
    RevenueGroup.struct_class = Types::RevenueGroup

    RevenueGroupList.member = Shapes::ShapeRef.new(shape: RevenueGroup)

    RevenueSummaryFilterBy.key = Shapes::ShapeRef.new(shape: RevenueSummaryDimension)
    RevenueSummaryFilterBy.value = Shapes::ShapeRef.new(shape: FilterValues)

    RevisionConflictException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    RevisionConflictException.add_member(:current_revision, Shapes::ShapeRef.new(shape: Revision, required: true, location_name: "currentRevision"))
    RevisionConflictException.struct_class = Types::RevisionConflictException

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    ServiceUnavailableException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ServiceUnavailableException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ServiceUnavailableException.struct_class = Types::ServiceUnavailableException

    Subscription.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    Subscription.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location_name: "userId"))
    Subscription.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, location_name: "planId"))
    Subscription.add_member(:effective_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "effectiveAt"))
    Subscription.add_member(:billing_anchor_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "billingAnchorDate"))
    Subscription.add_member(:billing_cycle, Shapes::ShapeRef.new(shape: BillingCycle, location_name: "billingCycle"))
    Subscription.struct_class = Types::Subscription

    SubscriptionChange.add_member(:effective_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "effectiveAt"))
    SubscriptionChange.struct_class = Types::SubscriptionChange

    SubscriptionGroup.add_member(:key, Shapes::ShapeRef.new(shape: GroupKey, required: true, location_name: "key"))
    SubscriptionGroup.add_member(:count, Shapes::ShapeRef.new(shape: Count, required: true, location_name: "count"))
    SubscriptionGroup.struct_class = Types::SubscriptionGroup

    SubscriptionGroupList.member = Shapes::ShapeRef.new(shape: SubscriptionGroup)

    SubscriptionRecordList.member = Shapes::ShapeRef.new(shape: Subscription)

    SubscriptionSummary.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    SubscriptionSummary.add_member(:user_id, Shapes::ShapeRef.new(shape: UserId, required: true, location_name: "userId"))
    SubscriptionSummary.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, location_name: "planId"))
    SubscriptionSummary.add_member(:effective_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "effectiveAt"))
    SubscriptionSummary.add_member(:billing_anchor_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "billingAnchorDate"))
    SubscriptionSummary.add_member(:billing_cycle, Shapes::ShapeRef.new(shape: BillingCycle, location_name: "billingCycle"))
    SubscriptionSummary.struct_class = Types::SubscriptionSummary

    SubscriptionSummaryFilterBy.key = Shapes::ShapeRef.new(shape: SubscriptionSummaryDimension)
    SubscriptionSummaryFilterBy.value = Shapes::ShapeRef.new(shape: FilterValues)

    SubscriptionSummaryList.member = Shapes::ShapeRef.new(shape: SubscriptionSummary)

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    TagResourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagResourceResponse.struct_class = Types::TagResourceResponse

    TaxRegistration.add_member(:country_code, Shapes::ShapeRef.new(shape: CountryCode, required: true, location_name: "countryCode"))
    TaxRegistration.add_member(:state, Shapes::ShapeRef.new(shape: AddressState, location_name: "state"))
    TaxRegistration.add_member(:collection_type, Shapes::ShapeRef.new(shape: TaxCollectionType, required: true, location_name: "collectionType"))
    TaxRegistration.add_member(:registration_type, Shapes::ShapeRef.new(shape: TaxRegistrationType, location_name: "registrationType"))
    TaxRegistration.add_member(:registration_id, Shapes::ShapeRef.new(shape: TaxRegistrationId, location_name: "registrationId"))
    TaxRegistration.add_member(:locality, Shapes::ShapeRef.new(shape: TaxLocalityCode, location_name: "locality"))
    TaxRegistration.struct_class = Types::TaxRegistration

    TaxRegistrationList.member = Shapes::ShapeRef.new(shape: TaxRegistration)

    ThirdPartyCostItem.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location_name: "appId"))
    ThirdPartyCostItem.add_member(:cost_id, Shapes::ShapeRef.new(shape: ThirdPartyCostId, required: true, location_name: "costId"))
    ThirdPartyCostItem.add_member(:label, Shapes::ShapeRef.new(shape: ThirdPartyCostLabel, required: true, location_name: "label"))
    ThirdPartyCostItem.add_member(:amount, Shapes::ShapeRef.new(shape: CostValue, required: true, location_name: "amount"))
    ThirdPartyCostItem.add_member(:frequency, Shapes::ShapeRef.new(shape: ThirdPartyCostFrequency, required: true, location_name: "frequency"))
    ThirdPartyCostItem.add_member(:currency, Shapes::ShapeRef.new(shape: Currency, required: true, location_name: "currency"))
    ThirdPartyCostItem.add_member(:description, Shapes::ShapeRef.new(shape: ThirdPartyCostDescription, location_name: "description"))
    ThirdPartyCostItem.add_member(:effective_from, Shapes::ShapeRef.new(shape: ThirdPartyCostMonth, location_name: "effectiveFrom"))
    ThirdPartyCostItem.add_member(:effective_to, Shapes::ShapeRef.new(shape: ThirdPartyCostMonth, location_name: "effectiveTo"))
    ThirdPartyCostItem.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createdAt"))
    ThirdPartyCostItem.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    ThirdPartyCostItem.struct_class = Types::ThirdPartyCostItem

    ThirdPartyCostItemList.member = Shapes::ShapeRef.new(shape: ThirdPartyCostItem)

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ThrottlingException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ThrottlingException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TierBand.add_member(:first_unit, Shapes::ShapeRef.new(shape: TierUnit, required: true, location_name: "firstUnit"))
    TierBand.add_member(:last_unit, Shapes::ShapeRef.new(shape: TierUnit, location_name: "lastUnit"))
    TierBand.add_member(:unit_price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "unitPrice"))
    TierBand.struct_class = Types::TierBand

    TierBandList.member = Shapes::ShapeRef.new(shape: TierBand)

    TieredOverage.add_member(:semantics, Shapes::ShapeRef.new(shape: TierSemantics, required: true, location_name: "semantics"))
    TieredOverage.add_member(:tiers, Shapes::ShapeRef.new(shape: TierBandList, required: true, location_name: "tiers"))
    TieredOverage.struct_class = Types::TieredOverage

    TieredPrice.add_member(:semantics, Shapes::ShapeRef.new(shape: TierSemantics, required: true, location_name: "semantics"))
    TieredPrice.add_member(:tiers, Shapes::ShapeRef.new(shape: TierBandList, required: true, location_name: "tiers"))
    TieredPrice.struct_class = Types::TieredPrice

    UnitPrice.add_member(:action_name, Shapes::ShapeRef.new(shape: ActionName, required: true, location_name: "actionName"))
    UnitPrice.add_member(:price, Shapes::ShapeRef.new(shape: Price, required: true, location_name: "price"))
    UnitPrice.struct_class = Types::UnitPrice

    UnitPriceList.member = Shapes::ShapeRef.new(shape: UnitPrice)

    UnknownCostList.member = Shapes::ShapeRef.new(shape: UnknownCostName)

    UntagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: TaggableResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    UntagResourceRequest.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location: "querystring", location_name: "tagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UntagResourceResponse.struct_class = Types::UntagResourceResponse

    UpdateAppPaymentRegistrationRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    UpdateAppPaymentRegistrationRequest.add_member(:payment_registration_id, Shapes::ShapeRef.new(shape: PaymentRegistrationId, location_name: "paymentRegistrationId"))
    UpdateAppPaymentRegistrationRequest.add_member(:legal_name, Shapes::ShapeRef.new(shape: LegalName, location_name: "legalName"))
    UpdateAppPaymentRegistrationRequest.add_member(:developer_address, Shapes::ShapeRef.new(shape: DeveloperAddress, location_name: "developerAddress"))
    UpdateAppPaymentRegistrationRequest.add_member(:tax_registration_number, Shapes::ShapeRef.new(shape: TaxRegistrationNumber, location_name: "taxRegistrationNumber"))
    UpdateAppPaymentRegistrationRequest.add_member(:email, Shapes::ShapeRef.new(shape: Email, location_name: "email"))
    UpdateAppPaymentRegistrationRequest.add_member(:support_email, Shapes::ShapeRef.new(shape: Email, location_name: "supportEmail"))
    UpdateAppPaymentRegistrationRequest.add_member(:display_name, Shapes::ShapeRef.new(shape: SellerDisplayName, location_name: "displayName"))
    UpdateAppPaymentRegistrationRequest.add_member(:support_phone, Shapes::ShapeRef.new(shape: SupportPhone, location_name: "supportPhone"))
    UpdateAppPaymentRegistrationRequest.add_member(:invoice_logo, Shapes::ShapeRef.new(shape: InvoiceLogo, location_name: "invoiceLogo"))
    UpdateAppPaymentRegistrationRequest.add_member(:tax_registrations, Shapes::ShapeRef.new(shape: TaxRegistrationList, location_name: "taxRegistrations"))
    UpdateAppPaymentRegistrationRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, required: true, location: "querystring", location_name: "scope"))
    UpdateAppPaymentRegistrationRequest.struct_class = Types::UpdateAppPaymentRegistrationRequest

    UpdateAppPaymentRegistrationResponse.add_member(:app_payment_registration, Shapes::ShapeRef.new(shape: AppPaymentRegistration, required: true, location_name: "appPaymentRegistration"))
    UpdateAppPaymentRegistrationResponse.struct_class = Types::UpdateAppPaymentRegistrationResponse

    UpdateAppRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    UpdateAppRequest.add_member(:name, Shapes::ShapeRef.new(shape: AppName, location_name: "name"))
    UpdateAppRequest.add_member(:description, Shapes::ShapeRef.new(shape: AppDescription, location_name: "description"))
    UpdateAppRequest.add_member(:identifier, Shapes::ShapeRef.new(shape: ResourceArn, location: "header", location_name: "x-amz-monetization-resource-arn"))
    UpdateAppRequest.add_member(:scope, Shapes::ShapeRef.new(shape: RequestScope, location: "querystring", location_name: "scope"))
    UpdateAppRequest.add_member(:cost_tracking, Shapes::ShapeRef.new(shape: CostTrackingConfiguration, location_name: "costTracking"))
    UpdateAppRequest.struct_class = Types::UpdateAppRequest

    UpdateAppResponse.add_member(:app, Shapes::ShapeRef.new(shape: App, required: true, location_name: "app"))
    UpdateAppResponse.struct_class = Types::UpdateAppResponse

    UpdateMetricRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    UpdateMetricRequest.add_member(:metric_id, Shapes::ShapeRef.new(shape: MetricId, required: true, location: "uri", location_name: "metricId"))
    UpdateMetricRequest.add_member(:name, Shapes::ShapeRef.new(shape: MetricDisplayName, location_name: "name"))
    UpdateMetricRequest.add_member(:description, Shapes::ShapeRef.new(shape: MetricDescription, location_name: "description"))
    UpdateMetricRequest.add_member(:event_type, Shapes::ShapeRef.new(shape: SourceEventType, location_name: "eventType"))
    UpdateMetricRequest.add_member(:unit_name, Shapes::ShapeRef.new(shape: UnitName, location_name: "unitName"))
    UpdateMetricRequest.add_member(:definition, Shapes::ShapeRef.new(shape: MetricDefinition, location_name: "definition"))
    UpdateMetricRequest.struct_class = Types::UpdateMetricRequest

    UpdateMetricResponse.add_member(:metric, Shapes::ShapeRef.new(shape: Metric, required: true, location_name: "metric"))
    UpdateMetricResponse.struct_class = Types::UpdateMetricResponse

    UpdateOneTimePriceRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    UpdateOneTimePriceRequest.add_member(:one_time_price_id, Shapes::ShapeRef.new(shape: OneTimePriceId, required: true, location: "uri", location_name: "oneTimePriceId"))
    UpdateOneTimePriceRequest.add_member(:definition, Shapes::ShapeRef.new(shape: OneTimePriceDefinition, required: true, location_name: "definition"))
    UpdateOneTimePriceRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    UpdateOneTimePriceRequest.struct_class = Types::UpdateOneTimePriceRequest

    UpdateOneTimePriceResponse.add_member(:one_time_price, Shapes::ShapeRef.new(shape: OneTimePrice, required: true, location_name: "oneTimePrice"))
    UpdateOneTimePriceResponse.struct_class = Types::UpdateOneTimePriceResponse

    UpdatePlanRequest.add_member(:app_id, Shapes::ShapeRef.new(shape: AppId, required: true, location: "uri", location_name: "appId"))
    UpdatePlanRequest.add_member(:plan_id, Shapes::ShapeRef.new(shape: PlanId, required: true, location: "uri", location_name: "planId"))
    UpdatePlanRequest.add_member(:definition, Shapes::ShapeRef.new(shape: PlanDefinition, required: true, location_name: "definition"))
    UpdatePlanRequest.struct_class = Types::UpdatePlanRequest

    UpdatePlanResponse.add_member(:plan, Shapes::ShapeRef.new(shape: Plan, required: true, location_name: "plan"))
    UpdatePlanResponse.struct_class = Types::UpdatePlanResponse

    UsageGroup.add_member(:key, Shapes::ShapeRef.new(shape: GroupKey, required: true, location_name: "key"))
    UsageGroup.add_member(:metric_name, Shapes::ShapeRef.new(shape: MetricName, location_name: "metricName"))
    UsageGroup.add_member(:usage, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "usage"))
    UsageGroup.struct_class = Types::UsageGroup

    UsageGroupList.member = Shapes::ShapeRef.new(shape: UsageGroup)

    UsageSourceMap.key = Shapes::ShapeRef.new(shape: BillableActionName)
    UsageSourceMap.value = Shapes::ShapeRef.new(shape: UsageSource)

    UsageSummaryFilterBy.key = Shapes::ShapeRef.new(shape: UsageSummaryDimension)
    UsageSummaryFilterBy.value = Shapes::ShapeRef.new(shape: FilterValues)

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, location_name: "reason"))
    ValidationException.add_member(:field_list, Shapes::ShapeRef.new(shape: ValidationExceptionFieldList, location_name: "fieldList"))
    ValidationException.struct_class = Types::ValidationException

    ValidationExceptionField.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    ValidationExceptionField.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "message"))
    ValidationExceptionField.struct_class = Types::ValidationExceptionField

    ValidationExceptionFieldList.member = Shapes::ShapeRef.new(shape: ValidationExceptionField)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2022-07-26"

      api.metadata = {
        "apiVersion" => "2022-07-26",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "appmonetization",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS App Monetization",
        "serviceId" => "AppMonetization",
        "signatureVersion" => "v4",
        "signingName" => "appmonetization",
        "uid" => "appmonetization-2022-07-26",
      }

      api.add_operation(:archive_metric, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ArchiveMetric"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/metrics/{metricId}/archive"
        o.input = Shapes::ShapeRef.new(shape: ArchiveMetricRequest)
        o.output = Shapes::ShapeRef.new(shape: ArchiveMetricResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:archive_plan, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ArchivePlan"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/plans/{planId}/archive"
        o.input = Shapes::ShapeRef.new(shape: ArchivePlanRequest)
        o.output = Shapes::ShapeRef.new(shape: ArchivePlanResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:cancel_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelSubscription"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/subscriptions/{userId}/cancel"
        o.input = Shapes::ShapeRef.new(shape: CancelSubscriptionRequest)
        o.output = Shapes::ShapeRef.new(shape: CancelSubscriptionResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateApp"
        o.http_method = "POST"
        o.http_request_uri = "/apps"
        o.input = Shapes::ShapeRef.new(shape: CreateAppRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: IdempotencyConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_app_payment_registration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAppPaymentRegistration"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/payment"
        o.input = Shapes::ShapeRef.new(shape: CreateAppPaymentRegistrationRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateAppPaymentRegistrationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_billing_portal_session, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateBillingPortalSession"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/users/{userId}/billing-portal-sessions"
        o.input = Shapes::ShapeRef.new(shape: CreateBillingPortalSessionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateBillingPortalSessionResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_metric, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateMetric"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/metrics"
        o.input = Shapes::ShapeRef.new(shape: CreateMetricRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateMetricResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: IdempotencyConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_one_time_checkout_session, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateOneTimeCheckoutSession"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/users/{userId}/one-time-checkout-sessions"
        o.input = Shapes::ShapeRef.new(shape: CreateOneTimeCheckoutSessionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateOneTimeCheckoutSessionResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_one_time_price, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateOneTimePrice"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/one-time-price"
        o.input = Shapes::ShapeRef.new(shape: CreateOneTimePriceRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateOneTimePriceResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: IdempotencyConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_plan, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreatePlan"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/plans"
        o.input = Shapes::ShapeRef.new(shape: CreatePlanRequest)
        o.output = Shapes::ShapeRef.new(shape: CreatePlanResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: IdempotencyConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_subscription_checkout_session, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSubscriptionCheckoutSession"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/users/{userId}/checkout-sessions"
        o.input = Shapes::ShapeRef.new(shape: CreateSubscriptionCheckoutSessionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateSubscriptionCheckoutSessionResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:delete_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteApp"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{appId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteAppRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:delete_one_time_price, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteOneTimePrice"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{appId}/one-time-price/{oneTimePriceId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteOneTimePriceRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteOneTimePriceResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:delete_third_party_cost, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteThirdPartyCost"
        o.http_method = "DELETE"
        o.http_request_uri = "/apps/{appId}/third-party-cost/{costId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteThirdPartyCostRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteThirdPartyCostResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetApp"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}"
        o.input = Shapes::ShapeRef.new(shape: GetAppRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_app_infra_cost_summary, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAppInfraCostSummary"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/analytics/infra-cost"
        o.input = Shapes::ShapeRef.new(shape: GetAppInfraCostSummaryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAppInfraCostSummaryResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_app_payment_registration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAppPaymentRegistration"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/payment"
        o.input = Shapes::ShapeRef.new(shape: GetAppPaymentRegistrationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAppPaymentRegistrationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_app_revenue_summary, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAppRevenueSummary"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/analytics/revenue"
        o.input = Shapes::ShapeRef.new(shape: GetAppRevenueSummaryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAppRevenueSummaryResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_app_subscription_summary, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAppSubscriptionSummary"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/analytics/subscription"
        o.input = Shapes::ShapeRef.new(shape: GetAppSubscriptionSummaryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAppSubscriptionSummaryResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_app_usage_summary, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAppUsageSummary"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/analytics/usage"
        o.input = Shapes::ShapeRef.new(shape: GetAppUsageSummaryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAppUsageSummaryResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_entitlement_decision, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetEntitlementDecision"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/entitlements/check"
        o.input = Shapes::ShapeRef.new(shape: GetEntitlementDecisionRequest)
        o.output = Shapes::ShapeRef.new(shape: GetEntitlementDecisionResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_metric, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetMetric"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/metrics/{metricId}"
        o.input = Shapes::ShapeRef.new(shape: GetMetricRequest)
        o.output = Shapes::ShapeRef.new(shape: GetMetricResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_metric_usage, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetMetricUsage"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/users/{userId}/usage"
        o.input = Shapes::ShapeRef.new(shape: GetMetricUsageRequest)
        o.output = Shapes::ShapeRef.new(shape: GetMetricUsageResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_one_time_price, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOneTimePrice"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/one-time-price/{oneTimePriceId}"
        o.input = Shapes::ShapeRef.new(shape: GetOneTimePriceRequest)
        o.output = Shapes::ShapeRef.new(shape: GetOneTimePriceResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_plan, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPlan"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/plans/{planId}"
        o.input = Shapes::ShapeRef.new(shape: GetPlanRequest)
        o.output = Shapes::ShapeRef.new(shape: GetPlanResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_plan_recommendation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPlanRecommendation"
        o.http_method = "POST"
        o.http_request_uri = "/plan-recommendation"
        o.input = Shapes::ShapeRef.new(shape: GetPlanRecommendationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetPlanRecommendationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSubscription"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/subscriptions/{userId}"
        o.input = Shapes::ShapeRef.new(shape: GetSubscriptionRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSubscriptionResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_subscription_history, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSubscriptionHistory"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/subscriptions/{userId}/history"
        o.input = Shapes::ShapeRef.new(shape: GetSubscriptionHistoryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSubscriptionHistoryResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_third_party_cost, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetThirdPartyCost"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/third-party-cost/{costId}"
        o.input = Shapes::ShapeRef.new(shape: GetThirdPartyCostRequest)
        o.output = Shapes::ShapeRef.new(shape: GetThirdPartyCostResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:list_apps, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListApps"
        o.http_method = "GET"
        o.http_request_uri = "/apps"
        o.input = Shapes::ShapeRef.new(shape: ListAppsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAppsResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_metrics, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListMetrics"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/metrics"
        o.input = Shapes::ShapeRef.new(shape: ListMetricsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListMetricsResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_one_time_prices, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListOneTimePrices"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/one-time-price"
        o.input = Shapes::ShapeRef.new(shape: ListOneTimePricesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListOneTimePricesResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_plans, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPlans"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/plans"
        o.input = Shapes::ShapeRef.new(shape: ListPlansRequest)
        o.output = Shapes::ShapeRef.new(shape: ListPlansResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_subscriptions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSubscriptions"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/subscriptions"
        o.input = Shapes::ShapeRef.new(shape: ListSubscriptionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListSubscriptionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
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
        o.http_method = "GET"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:list_third_party_costs, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListThirdPartyCosts"
        o.http_method = "GET"
        o.http_request_uri = "/apps/{appId}/third-party-cost"
        o.input = Shapes::ShapeRef.new(shape: ListThirdPartyCostsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListThirdPartyCostsResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:publish_draft, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PublishDraft"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/publish"
        o.input = Shapes::ShapeRef.new(shape: PublishDraftRequest)
        o.output = Shapes::ShapeRef.new(shape: PublishDraftResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:put_aws_service_event, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutAwsServiceEvent"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/service-events"
        o.input = Shapes::ShapeRef.new(shape: PutAwsServiceEventRequest)
        o.output = Shapes::ShapeRef.new(shape: PutAwsServiceEventResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:put_custom_charges, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutCustomCharges"
        o.http_method = "PUT"
        o.http_request_uri = "/apps/{appId}/users/{userId}/custom-charges"
        o.input = Shapes::ShapeRef.new(shape: PutCustomChargesRequest)
        o.output = Shapes::ShapeRef.new(shape: PutCustomChargesResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:put_event, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutEvent"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/events"
        o.input = Shapes::ShapeRef.new(shape: PutEventRequest)
        o.output = Shapes::ShapeRef.new(shape: PutEventResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:put_third_party_cost, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutThirdPartyCost"
        o.http_method = "POST"
        o.http_request_uri = "/apps/{appId}/third-party-cost"
        o.input = Shapes::ShapeRef.new(shape: PutThirdPartyCostRequest)
        o.output = Shapes::ShapeRef.new(shape: PutThirdPartyCostResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: TagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "DELETE"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:update_app, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateApp"
        o.http_method = "PUT"
        o.http_request_uri = "/apps/{appId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateAppRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAppResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:update_app_payment_registration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAppPaymentRegistration"
        o.http_method = "PATCH"
        o.http_request_uri = "/apps/{appId}/payment"
        o.input = Shapes::ShapeRef.new(shape: UpdateAppPaymentRegistrationRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAppPaymentRegistrationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:update_metric, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateMetric"
        o.http_method = "PUT"
        o.http_request_uri = "/apps/{appId}/metrics/{metricId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateMetricRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateMetricResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:update_one_time_price, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateOneTimePrice"
        o.http_method = "PUT"
        o.http_request_uri = "/apps/{appId}/one-time-price/{oneTimePriceId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateOneTimePriceRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateOneTimePriceResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: IdempotencyConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:update_plan, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdatePlan"
        o.http_method = "PUT"
        o.http_request_uri = "/apps/{appId}/plans/{planId}"
        o.input = Shapes::ShapeRef.new(shape: UpdatePlanRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdatePlanResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidConfigurationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: RevisionConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)
    end

  end
end
