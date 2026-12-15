# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::MarketplaceDiscovery
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AgreementResourceId = Shapes::StringShape.new(name: 'AgreementResourceId')
    AmazonMachineImageCidrIpAddressList = Shapes::ListShape.new(name: 'AmazonMachineImageCidrIpAddressList')
    AmazonMachineImageEbsVolume = Shapes::StructureShape.new(name: 'AmazonMachineImageEbsVolume')
    AmazonMachineImageEbsVolumeIopsInteger = Shapes::IntegerShape.new(name: 'AmazonMachineImageEbsVolumeIopsInteger')
    AmazonMachineImageEbsVolumeTypeList = Shapes::ListShape.new(name: 'AmazonMachineImageEbsVolumeTypeList')
    AmazonMachineImageEbsVolumeTypeListMemberString = Shapes::StringShape.new(name: 'AmazonMachineImageEbsVolumeTypeListMemberString')
    AmazonMachineImageFulfillmentOption = Shapes::StructureShape.new(name: 'AmazonMachineImageFulfillmentOption')
    AmazonMachineImageFulfillmentOptionAccessUrlTemplateString = Shapes::StringShape.new(name: 'AmazonMachineImageFulfillmentOptionAccessUrlTemplateString')
    AmazonMachineImageFulfillmentOptionAmiAliasString = Shapes::StringShape.new(name: 'AmazonMachineImageFulfillmentOptionAmiAliasString')
    AmazonMachineImageFulfillmentOptionArchitectureString = Shapes::StringShape.new(name: 'AmazonMachineImageFulfillmentOptionArchitectureString')
    AmazonMachineImageFulfillmentOptionShortDescriptionString = Shapes::StringShape.new(name: 'AmazonMachineImageFulfillmentOptionShortDescriptionString')
    AmazonMachineImageOperatingSystem = Shapes::StructureShape.new(name: 'AmazonMachineImageOperatingSystem')
    AmazonMachineImageOperatingSystemList = Shapes::ListShape.new(name: 'AmazonMachineImageOperatingSystemList')
    AmazonMachineImageRecommendation = Shapes::StructureShape.new(name: 'AmazonMachineImageRecommendation')
    AmazonMachineImageSecurityGroup = Shapes::StructureShape.new(name: 'AmazonMachineImageSecurityGroup')
    AmazonMachineImageSecurityGroupList = Shapes::ListShape.new(name: 'AmazonMachineImageSecurityGroupList')
    ApiAccessConfiguration = Shapes::UnionShape.new(name: 'ApiAccessConfiguration')
    ApiAccessConfigurationList = Shapes::ListShape.new(name: 'ApiAccessConfigurationList')
    ApiAgenticCommerceConfiguration = Shapes::StructureShape.new(name: 'ApiAgenticCommerceConfiguration')
    ApiAuthorizationType = Shapes::StringShape.new(name: 'ApiAuthorizationType')
    ApiAuthorizationTypeList = Shapes::ListShape.new(name: 'ApiAuthorizationTypeList')
    ApiEndpoint = Shapes::StructureShape.new(name: 'ApiEndpoint')
    ApiEndpointDescriptionString = Shapes::StringShape.new(name: 'ApiEndpointDescriptionString')
    ApiEndpointEstimatedCostDescriptionString = Shapes::StringShape.new(name: 'ApiEndpointEstimatedCostDescriptionString')
    ApiEndpointList = Shapes::ListShape.new(name: 'ApiEndpointList')
    ApiEndpointNameString = Shapes::StringShape.new(name: 'ApiEndpointNameString')
    ApiEndpointSchema = Shapes::StructureShape.new(name: 'ApiEndpointSchema')
    ApiEndpointSchemaList = Shapes::ListShape.new(name: 'ApiEndpointSchemaList')
    ApiEndpointSchemaType = Shapes::StringShape.new(name: 'ApiEndpointSchemaType')
    ApiEndpointType = Shapes::StringShape.new(name: 'ApiEndpointType')
    ApiEndpointUrlParameter = Shapes::StructureShape.new(name: 'ApiEndpointUrlParameter')
    ApiEndpointUrlParameterDefaultValueString = Shapes::StringShape.new(name: 'ApiEndpointUrlParameterDefaultValueString')
    ApiEndpointUrlParameterDescriptionString = Shapes::StringShape.new(name: 'ApiEndpointUrlParameterDescriptionString')
    ApiEndpointUrlParameterList = Shapes::ListShape.new(name: 'ApiEndpointUrlParameterList')
    ApiEndpointUrlParameterNameString = Shapes::StringShape.new(name: 'ApiEndpointUrlParameterNameString')
    ApiFulfillmentOption = Shapes::StructureShape.new(name: 'ApiFulfillmentOption')
    ApiIntegrationProtocol = Shapes::StructureShape.new(name: 'ApiIntegrationProtocol')
    ApiIntegrationProtocolList = Shapes::ListShape.new(name: 'ApiIntegrationProtocolList')
    ApiIntegrationProtocolType = Shapes::StringShape.new(name: 'ApiIntegrationProtocolType')
    ApiIntegrationProtocolUsageInstructionsString = Shapes::StringShape.new(name: 'ApiIntegrationProtocolUsageInstructionsString')
    ApiJwksKeySource = Shapes::StructureShape.new(name: 'ApiJwksKeySource')
    ApiKmsKeySource = Shapes::StructureShape.new(name: 'ApiKmsKeySource')
    ApiPaymentProtocol = Shapes::StringShape.new(name: 'ApiPaymentProtocol')
    ApiPaymentProtocolList = Shapes::ListShape.new(name: 'ApiPaymentProtocolList')
    ApiPublicKeySource = Shapes::UnionShape.new(name: 'ApiPublicKeySource')
    ApiQuickLaunchStatus = Shapes::StringShape.new(name: 'ApiQuickLaunchStatus')
    ApiRegistrationWithSellerConfiguration = Shapes::StructureShape.new(name: 'ApiRegistrationWithSellerConfiguration')
    ApiType = Shapes::StringShape.new(name: 'ApiType')
    AwsSupportedService = Shapes::StructureShape.new(name: 'AwsSupportedService')
    AwsSupportedServiceList = Shapes::ListShape.new(name: 'AwsSupportedServiceList')
    AwsVpcSseConnectFulfillmentOption = Shapes::StructureShape.new(name: 'AwsVpcSseConnectFulfillmentOption')
    BatchGetError = Shapes::StructureShape.new(name: 'BatchGetError')
    BatchGetErrorCode = Shapes::StringShape.new(name: 'BatchGetErrorCode')
    BatchGetErrorList = Shapes::ListShape.new(name: 'BatchGetErrorList')
    BatchGetOfferInput = Shapes::StructureShape.new(name: 'BatchGetOfferInput')
    BatchGetOfferOutput = Shapes::StructureShape.new(name: 'BatchGetOfferOutput')
    BatchGetOfferRequestEntry = Shapes::StructureShape.new(name: 'BatchGetOfferRequestEntry')
    BatchGetOfferRequestEntryList = Shapes::ListShape.new(name: 'BatchGetOfferRequestEntryList')
    BatchGetOfferResultList = Shapes::ListShape.new(name: 'BatchGetOfferResultList')
    BatchGetProductInput = Shapes::StructureShape.new(name: 'BatchGetProductInput')
    BatchGetProductOutput = Shapes::StructureShape.new(name: 'BatchGetProductOutput')
    BatchGetProductRequestEntry = Shapes::StructureShape.new(name: 'BatchGetProductRequestEntry')
    BatchGetProductRequestEntryList = Shapes::ListShape.new(name: 'BatchGetProductRequestEntryList')
    BatchGetProductResultList = Shapes::ListShape.new(name: 'BatchGetProductResultList')
    BillingPeriodType = Shapes::StringShape.new(name: 'BillingPeriodType')
    BoundedString = Shapes::StringShape.new(name: 'BoundedString')
    ByolPricingTerm = Shapes::StructureShape.new(name: 'ByolPricingTerm')
    CaseStudiesSummary = Shapes::StructureShape.new(name: 'CaseStudiesSummary')
    CaseStudy = Shapes::StructureShape.new(name: 'CaseStudy')
    CaseStudyChallengeString = Shapes::StringShape.new(name: 'CaseStudyChallengeString')
    CaseStudyId = Shapes::StringShape.new(name: 'CaseStudyId')
    CaseStudyIdList = Shapes::ListShape.new(name: 'CaseStudyIdList')
    CaseStudyImplementationApproachString = Shapes::StringShape.new(name: 'CaseStudyImplementationApproachString')
    CaseStudyOutcomeString = Shapes::StringShape.new(name: 'CaseStudyOutcomeString')
    CaseStudyResolutionString = Shapes::StringShape.new(name: 'CaseStudyResolutionString')
    CaseStudyResource = Shapes::StructureShape.new(name: 'CaseStudyResource')
    CaseStudyResourceDisplayNameString = Shapes::StringShape.new(name: 'CaseStudyResourceDisplayNameString')
    CaseStudyResourceList = Shapes::ListShape.new(name: 'CaseStudyResourceList')
    CaseStudyResourceType = Shapes::StringShape.new(name: 'CaseStudyResourceType')
    CaseStudyResourceValueString = Shapes::StringShape.new(name: 'CaseStudyResourceValueString')
    Catalog = Shapes::StringShape.new(name: 'Catalog')
    Category = Shapes::StructureShape.new(name: 'Category')
    CategoryList = Shapes::ListShape.new(name: 'CategoryList')
    CloudFormationFulfillmentOption = Shapes::StructureShape.new(name: 'CloudFormationFulfillmentOption')
    CloudFormationFulfillmentOptionLongDescriptionString = Shapes::StringShape.new(name: 'CloudFormationFulfillmentOptionLongDescriptionString')
    CloudFormationFulfillmentOptionShortDescriptionString = Shapes::StringShape.new(name: 'CloudFormationFulfillmentOptionShortDescriptionString')
    CommitmentTerm = Shapes::StructureShape.new(name: 'CommitmentTerm')
    ConfigurableUpfrontPricingTerm = Shapes::StructureShape.new(name: 'ConfigurableUpfrontPricingTerm')
    ConfigurableUpfrontRateCardItem = Shapes::StructureShape.new(name: 'ConfigurableUpfrontRateCardItem')
    ConfigurableUpfrontRateCardList = Shapes::ListShape.new(name: 'ConfigurableUpfrontRateCardList')
    Constraints = Shapes::StructureShape.new(name: 'Constraints')
    ContainerFulfillmentOption = Shapes::StructureShape.new(name: 'ContainerFulfillmentOption')
    ContainerOperatingSystem = Shapes::StructureShape.new(name: 'ContainerOperatingSystem')
    ContainerOperatingSystemList = Shapes::ListShape.new(name: 'ContainerOperatingSystemList')
    CountryCode = Shapes::StringShape.new(name: 'CountryCode')
    CurrencyCode = Shapes::StringShape.new(name: 'CurrencyCode')
    DataArtifact = Shapes::StructureShape.new(name: 'DataArtifact')
    DataArtifactList = Shapes::ListShape.new(name: 'DataArtifactList')
    DataAsAServiceFulfillmentOption = Shapes::StructureShape.new(name: 'DataAsAServiceFulfillmentOption')
    DataExchangeFulfillmentOption = Shapes::StructureShape.new(name: 'DataExchangeFulfillmentOption')
    DeployedOnAwsStatus = Shapes::StringShape.new(name: 'DeployedOnAwsStatus')
    DimensionDiscount = Shapes::StructureShape.new(name: 'DimensionDiscount')
    DimensionDiscountList = Shapes::ListShape.new(name: 'DimensionDiscountList')
    DimensionLabel = Shapes::StructureShape.new(name: 'DimensionLabel')
    DimensionLabelList = Shapes::ListShape.new(name: 'DimensionLabelList')
    DimensionLabelType = Shapes::StringShape.new(name: 'DimensionLabelType')
    DiscountAppliesTo = Shapes::StructureShape.new(name: 'DiscountAppliesTo')
    DiscountPricingTerm = Shapes::StructureShape.new(name: 'DiscountPricingTerm')
    DiscountProduct = Shapes::StructureShape.new(name: 'DiscountProduct')
    DiscountRule = Shapes::StructureShape.new(name: 'DiscountRule')
    DiscountRuleList = Shapes::ListShape.new(name: 'DiscountRuleList')
    DocumentItem = Shapes::StructureShape.new(name: 'DocumentItem')
    DocumentList = Shapes::ListShape.new(name: 'DocumentList')
    Ec2ImageBuilderComponentFulfillmentOption = Shapes::StructureShape.new(name: 'Ec2ImageBuilderComponentFulfillmentOption')
    EcrPublicFulfillmentOption = Shapes::StructureShape.new(name: 'EcrPublicFulfillmentOption')
    EksAddOnFulfillmentOption = Shapes::StructureShape.new(name: 'EksAddOnFulfillmentOption')
    EksAddOnOperatingSystem = Shapes::StructureShape.new(name: 'EksAddOnOperatingSystem')
    EksAddOnOperatingSystemList = Shapes::ListShape.new(name: 'EksAddOnOperatingSystemList')
    EngagementDates = Shapes::StructureShape.new(name: 'EngagementDates')
    ExceptionMessage = Shapes::StringShape.new(name: 'ExceptionMessage')
    FacetTypeList = Shapes::ListShape.new(name: 'FacetTypeList')
    FixedPercentage = Shapes::StructureShape.new(name: 'FixedPercentage')
    FixedUpfrontPricingTerm = Shapes::StructureShape.new(name: 'FixedUpfrontPricingTerm')
    FreeTrialPricingTerm = Shapes::StructureShape.new(name: 'FreeTrialPricingTerm')
    FulfillmentOption = Shapes::UnionShape.new(name: 'FulfillmentOption')
    FulfillmentOptionSummary = Shapes::StructureShape.new(name: 'FulfillmentOptionSummary')
    FulfillmentOptionSummaryList = Shapes::ListShape.new(name: 'FulfillmentOptionSummaryList')
    FulfillmentOptionType = Shapes::StringShape.new(name: 'FulfillmentOptionType')
    FulfillmentOptionsList = Shapes::ListShape.new(name: 'FulfillmentOptionsList')
    GetListingInput = Shapes::StructureShape.new(name: 'GetListingInput')
    GetListingOutput = Shapes::StructureShape.new(name: 'GetListingOutput')
    GetListingOutputLongDescriptionString = Shapes::StringShape.new(name: 'GetListingOutputLongDescriptionString')
    GetOfferInput = Shapes::StructureShape.new(name: 'GetOfferInput')
    GetOfferOutput = Shapes::StructureShape.new(name: 'GetOfferOutput')
    GetOfferResult = Shapes::StructureShape.new(name: 'GetOfferResult')
    GetOfferSetInput = Shapes::StructureShape.new(name: 'GetOfferSetInput')
    GetOfferSetOutput = Shapes::StructureShape.new(name: 'GetOfferSetOutput')
    GetOfferTermsInput = Shapes::StructureShape.new(name: 'GetOfferTermsInput')
    GetOfferTermsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'GetOfferTermsInputMaxResultsInteger')
    GetOfferTermsOutput = Shapes::StructureShape.new(name: 'GetOfferTermsOutput')
    GetPrincipalOfferInput = Shapes::StructureShape.new(name: 'GetPrincipalOfferInput')
    GetPrincipalOfferOutput = Shapes::StructureShape.new(name: 'GetPrincipalOfferOutput')
    GetPrincipalOfferTermsInput = Shapes::StructureShape.new(name: 'GetPrincipalOfferTermsInput')
    GetPrincipalOfferTermsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'GetPrincipalOfferTermsInputMaxResultsInteger')
    GetPrincipalOfferTermsOutput = Shapes::StructureShape.new(name: 'GetPrincipalOfferTermsOutput')
    GetProductInput = Shapes::StructureShape.new(name: 'GetProductInput')
    GetProductOutput = Shapes::StructureShape.new(name: 'GetProductOutput')
    GetProductOutputLongDescriptionString = Shapes::StringShape.new(name: 'GetProductOutputLongDescriptionString')
    GetProductResult = Shapes::StructureShape.new(name: 'GetProductResult')
    GetProductResultLongDescriptionString = Shapes::StringShape.new(name: 'GetProductResultLongDescriptionString')
    GrantItem = Shapes::StructureShape.new(name: 'GrantItem')
    GrantList = Shapes::ListShape.new(name: 'GrantList')
    HelmFulfillmentOption = Shapes::StructureShape.new(name: 'HelmFulfillmentOption')
    HelmOperatingSystem = Shapes::StructureShape.new(name: 'HelmOperatingSystem')
    HelmOperatingSystemList = Shapes::ListShape.new(name: 'HelmOperatingSystemList')
    HighlightList = Shapes::ListShape.new(name: 'HighlightList')
    IamRoleArn = Shapes::StringShape.new(name: 'IamRoleArn')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    KmsAliasArn = Shapes::StringShape.new(name: 'KmsAliasArn')
    LegalDocumentType = Shapes::StringShape.new(name: 'LegalDocumentType')
    LegalTerm = Shapes::StructureShape.new(name: 'LegalTerm')
    ListFulfillmentOptionsInput = Shapes::StructureShape.new(name: 'ListFulfillmentOptionsInput')
    ListFulfillmentOptionsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListFulfillmentOptionsInputMaxResultsInteger')
    ListFulfillmentOptionsOutput = Shapes::StructureShape.new(name: 'ListFulfillmentOptionsOutput')
    ListListingAttributesInput = Shapes::StructureShape.new(name: 'ListListingAttributesInput')
    ListListingAttributesOutput = Shapes::StructureShape.new(name: 'ListListingAttributesOutput')
    ListPurchaseOptionsInput = Shapes::StructureShape.new(name: 'ListPurchaseOptionsInput')
    ListPurchaseOptionsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListPurchaseOptionsInputMaxResultsInteger')
    ListPurchaseOptionsOutput = Shapes::StructureShape.new(name: 'ListPurchaseOptionsOutput')
    ListingAssociatedEntity = Shapes::StructureShape.new(name: 'ListingAssociatedEntity')
    ListingAssociatedEntityList = Shapes::ListShape.new(name: 'ListingAssociatedEntityList')
    ListingAttributeResults = Shapes::UnionShape.new(name: 'ListingAttributeResults')
    ListingAttributeResultsList = Shapes::ListShape.new(name: 'ListingAttributeResultsList')
    ListingAttributeType = Shapes::StringShape.new(name: 'ListingAttributeType')
    ListingAttributeTypeList = Shapes::ListShape.new(name: 'ListingAttributeTypeList')
    ListingBadge = Shapes::StructureShape.new(name: 'ListingBadge')
    ListingBadgeList = Shapes::ListShape.new(name: 'ListingBadgeList')
    ListingBadgeType = Shapes::StringShape.new(name: 'ListingBadgeType')
    ListingFacet = Shapes::StructureShape.new(name: 'ListingFacet')
    ListingFacetList = Shapes::ListShape.new(name: 'ListingFacetList')
    ListingId = Shapes::StringShape.new(name: 'ListingId')
    ListingSummary = Shapes::StructureShape.new(name: 'ListingSummary')
    ListingSummaryAssociatedEntity = Shapes::StructureShape.new(name: 'ListingSummaryAssociatedEntity')
    ListingSummaryAssociatedEntityList = Shapes::ListShape.new(name: 'ListingSummaryAssociatedEntityList')
    ListingSummaryList = Shapes::ListShape.new(name: 'ListingSummaryList')
    Locale = Shapes::StringShape.new(name: 'Locale')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    NetPaymentTerm = Shapes::StructureShape.new(name: 'NetPaymentTerm')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    NonEmptyString = Shapes::StringShape.new(name: 'NonEmptyString')
    NonNegativeCount = Shapes::IntegerShape.new(name: 'NonNegativeCount')
    NullableString = Shapes::StringShape.new(name: 'NullableString')
    OfferAssociatedEntity = Shapes::StructureShape.new(name: 'OfferAssociatedEntity')
    OfferAssociatedEntityList = Shapes::ListShape.new(name: 'OfferAssociatedEntityList')
    OfferId = Shapes::StringShape.new(name: 'OfferId')
    OfferInformation = Shapes::StructureShape.new(name: 'OfferInformation')
    OfferSetAssociatedEntity = Shapes::StructureShape.new(name: 'OfferSetAssociatedEntity')
    OfferSetAssociatedEntityList = Shapes::ListShape.new(name: 'OfferSetAssociatedEntityList')
    OfferSetId = Shapes::StringShape.new(name: 'OfferSetId')
    OfferSetInformation = Shapes::StructureShape.new(name: 'OfferSetInformation')
    OfferTerm = Shapes::UnionShape.new(name: 'OfferTerm')
    OfferTermsList = Shapes::ListShape.new(name: 'OfferTermsList')
    PaymentProtocol = Shapes::StructureShape.new(name: 'PaymentProtocol')
    PaymentProtocolList = Shapes::ListShape.new(name: 'PaymentProtocolList')
    PaymentProtocolType = Shapes::StringShape.new(name: 'PaymentProtocolType')
    PaymentScheduleEntry = Shapes::StructureShape.new(name: 'PaymentScheduleEntry')
    PaymentScheduleEntryDayOfMonthInteger = Shapes::IntegerShape.new(name: 'PaymentScheduleEntryDayOfMonthInteger')
    PaymentScheduleEntryList = Shapes::ListShape.new(name: 'PaymentScheduleEntryList')
    PaymentScheduleTerm = Shapes::StructureShape.new(name: 'PaymentScheduleTerm')
    PaymentScheduleTermTemplate = Shapes::StructureShape.new(name: 'PaymentScheduleTermTemplate')
    PercentageRange = Shapes::StructureShape.new(name: 'PercentageRange')
    PriceIncrease = Shapes::UnionShape.new(name: 'PriceIncrease')
    PriceProtection = Shapes::StringShape.new(name: 'PriceProtection')
    PricingModel = Shapes::StructureShape.new(name: 'PricingModel')
    PricingModelList = Shapes::ListShape.new(name: 'PricingModelList')
    PricingModelType = Shapes::StringShape.new(name: 'PricingModelType')
    PricingUnit = Shapes::StructureShape.new(name: 'PricingUnit')
    PricingUnitList = Shapes::ListShape.new(name: 'PricingUnitList')
    PricingUnitType = Shapes::StringShape.new(name: 'PricingUnitType')
    PrincipalOfferId = Shapes::StringShape.new(name: 'PrincipalOfferId')
    PrincipalOfferTerm = Shapes::UnionShape.new(name: 'PrincipalOfferTerm')
    PrincipalOfferTermsList = Shapes::ListShape.new(name: 'PrincipalOfferTermsList')
    ProductId = Shapes::StringShape.new(name: 'ProductId')
    ProductInformation = Shapes::StructureShape.new(name: 'ProductInformation')
    ProductList = Shapes::ListShape.new(name: 'ProductList')
    ProfessionalServicesFulfillmentOption = Shapes::StructureShape.new(name: 'ProfessionalServicesFulfillmentOption')
    PromotionalEmbeddedImage = Shapes::StructureShape.new(name: 'PromotionalEmbeddedImage')
    PromotionalEmbeddedVideo = Shapes::StructureShape.new(name: 'PromotionalEmbeddedVideo')
    PromotionalMedia = Shapes::UnionShape.new(name: 'PromotionalMedia')
    PromotionalMediaList = Shapes::ListShape.new(name: 'PromotionalMediaList')
    PurchaseIndicator = Shapes::StructureShape.new(name: 'PurchaseIndicator')
    PurchaseIndicatorList = Shapes::ListShape.new(name: 'PurchaseIndicatorList')
    PurchaseIndicatorType = Shapes::StringShape.new(name: 'PurchaseIndicatorType')
    PurchaseOptionAssociatedEntity = Shapes::StructureShape.new(name: 'PurchaseOptionAssociatedEntity')
    PurchaseOptionAssociatedEntityList = Shapes::ListShape.new(name: 'PurchaseOptionAssociatedEntityList')
    PurchaseOptionBadge = Shapes::StructureShape.new(name: 'PurchaseOptionBadge')
    PurchaseOptionBadgeList = Shapes::ListShape.new(name: 'PurchaseOptionBadgeList')
    PurchaseOptionBadgeType = Shapes::StringShape.new(name: 'PurchaseOptionBadgeType')
    PurchaseOptionFilter = Shapes::StructureShape.new(name: 'PurchaseOptionFilter')
    PurchaseOptionFilterList = Shapes::ListShape.new(name: 'PurchaseOptionFilterList')
    PurchaseOptionFilterType = Shapes::StringShape.new(name: 'PurchaseOptionFilterType')
    PurchaseOptionFilterValue = Shapes::StringShape.new(name: 'PurchaseOptionFilterValue')
    PurchaseOptionFilterValueList = Shapes::ListShape.new(name: 'PurchaseOptionFilterValueList')
    PurchaseOptionSummary = Shapes::StructureShape.new(name: 'PurchaseOptionSummary')
    PurchaseOptionSummaryList = Shapes::ListShape.new(name: 'PurchaseOptionSummaryList')
    PurchaseOptionType = Shapes::StringShape.new(name: 'PurchaseOptionType')
    RateCardConstraintType = Shapes::StringShape.new(name: 'RateCardConstraintType')
    RateCardItem = Shapes::StructureShape.new(name: 'RateCardItem')
    RateCardList = Shapes::ListShape.new(name: 'RateCardList')
    RecurringPaymentTerm = Shapes::StructureShape.new(name: 'RecurringPaymentTerm')
    RegionalPrice = Shapes::StructureShape.new(name: 'RegionalPrice')
    RegionalPriceList = Shapes::ListShape.new(name: 'RegionalPriceList')
    RegionalPriceRegionString = Shapes::StringShape.new(name: 'RegionalPriceRegionString')
    RenewalTerm = Shapes::StructureShape.new(name: 'RenewalTerm')
    RenewalTermMaxRenewalsInteger = Shapes::IntegerShape.new(name: 'RenewalTermMaxRenewalsInteger')
    Resource = Shapes::StructureShape.new(name: 'Resource')
    ResourceContentType = Shapes::StringShape.new(name: 'ResourceContentType')
    ResourceList = Shapes::ListShape.new(name: 'ResourceList')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceType = Shapes::StringShape.new(name: 'ResourceType')
    ReviewSourceId = Shapes::StringShape.new(name: 'ReviewSourceId')
    ReviewSourceSummary = Shapes::StructureShape.new(name: 'ReviewSourceSummary')
    ReviewSourceSummaryList = Shapes::ListShape.new(name: 'ReviewSourceSummaryList')
    ReviewSummary = Shapes::StructureShape.new(name: 'ReviewSummary')
    RtbModuleFulfillmentOption = Shapes::StructureShape.new(name: 'RtbModuleFulfillmentOption')
    SaasCloudFormationDeploymentTemplate = Shapes::StructureShape.new(name: 'SaasCloudFormationDeploymentTemplate')
    SaasCloudFormationDeploymentTemplateDescriptionString = Shapes::StringShape.new(name: 'SaasCloudFormationDeploymentTemplateDescriptionString')
    SaasCloudFormationDeploymentTemplateIamPolicyString = Shapes::StringShape.new(name: 'SaasCloudFormationDeploymentTemplateIamPolicyString')
    SaasDeploymentTemplate = Shapes::UnionShape.new(name: 'SaasDeploymentTemplate')
    SaasDeploymentTemplateList = Shapes::ListShape.new(name: 'SaasDeploymentTemplateList')
    SaasFulfillmentOption = Shapes::StructureShape.new(name: 'SaasFulfillmentOption')
    SaasQuickLaunchStatus = Shapes::StringShape.new(name: 'SaasQuickLaunchStatus')
    SageMakerAlgorithmFulfillmentOption = Shapes::StructureShape.new(name: 'SageMakerAlgorithmFulfillmentOption')
    SageMakerAlgorithmRecommendation = Shapes::StructureShape.new(name: 'SageMakerAlgorithmRecommendation')
    SageMakerModelContentTypeList = Shapes::ListShape.new(name: 'SageMakerModelContentTypeList')
    SageMakerModelContentTypeListMemberString = Shapes::StringShape.new(name: 'SageMakerModelContentTypeListMemberString')
    SageMakerModelFulfillmentOption = Shapes::StructureShape.new(name: 'SageMakerModelFulfillmentOption')
    SageMakerModelRecommendation = Shapes::StructureShape.new(name: 'SageMakerModelRecommendation')
    SageMakerModelResponseMimeTypeList = Shapes::ListShape.new(name: 'SageMakerModelResponseMimeTypeList')
    SageMakerModelResponseMimeTypeListMemberString = Shapes::StringShape.new(name: 'SageMakerModelResponseMimeTypeListMemberString')
    ScheduleItem = Shapes::StructureShape.new(name: 'ScheduleItem')
    ScheduleList = Shapes::ListShape.new(name: 'ScheduleList')
    SearchFacetType = Shapes::StringShape.new(name: 'SearchFacetType')
    SearchFacetsInput = Shapes::StructureShape.new(name: 'SearchFacetsInput')
    SearchFacetsOutput = Shapes::StructureShape.new(name: 'SearchFacetsOutput')
    SearchFilter = Shapes::StructureShape.new(name: 'SearchFilter')
    SearchFilterFilterValuesList = Shapes::ListShape.new(name: 'SearchFilterFilterValuesList')
    SearchFilterList = Shapes::ListShape.new(name: 'SearchFilterList')
    SearchFilterType = Shapes::StringShape.new(name: 'SearchFilterType')
    SearchFilterValue = Shapes::StringShape.new(name: 'SearchFilterValue')
    SearchListingsInput = Shapes::StructureShape.new(name: 'SearchListingsInput')
    SearchListingsOutput = Shapes::StructureShape.new(name: 'SearchListingsOutput')
    SearchListingsSortBy = Shapes::StringShape.new(name: 'SearchListingsSortBy')
    SearchListingsSortOrder = Shapes::StringShape.new(name: 'SearchListingsSortOrder')
    SearchText = Shapes::StringShape.new(name: 'SearchText')
    Selector = Shapes::StructureShape.new(name: 'Selector')
    SelectorType = Shapes::StringShape.new(name: 'SelectorType')
    SellerComplianceDocument = Shapes::StructureShape.new(name: 'SellerComplianceDocument')
    SellerComplianceDocumentDisplayNameString = Shapes::StringShape.new(name: 'SellerComplianceDocumentDisplayNameString')
    SellerComplianceDocumentList = Shapes::ListShape.new(name: 'SellerComplianceDocumentList')
    SellerComplianceDocumentMap = Shapes::MapShape.new(name: 'SellerComplianceDocumentMap')
    SellerComplianceDocumentType = Shapes::StringShape.new(name: 'SellerComplianceDocumentType')
    SellerComplianceDocumentValueString = Shapes::StringShape.new(name: 'SellerComplianceDocumentValueString')
    SellerEngagement = Shapes::StructureShape.new(name: 'SellerEngagement')
    SellerEngagementContentType = Shapes::StringShape.new(name: 'SellerEngagementContentType')
    SellerEngagementList = Shapes::ListShape.new(name: 'SellerEngagementList')
    SellerEngagementType = Shapes::StringShape.new(name: 'SellerEngagementType')
    SellerInformation = Shapes::StructureShape.new(name: 'SellerInformation')
    SellerProfileId = Shapes::StringShape.new(name: 'SellerProfileId')
    Specialization = Shapes::StructureShape.new(name: 'Specialization')
    SpecializationCategory = Shapes::StructureShape.new(name: 'SpecializationCategory')
    SpecializationDetail = Shapes::UnionShape.new(name: 'SpecializationDetail')
    SpecializationId = Shapes::StringShape.new(name: 'SpecializationId')
    SpecializationType = Shapes::StringShape.new(name: 'SpecializationType')
    SpecializationTypeDetail = Shapes::StructureShape.new(name: 'SpecializationTypeDetail')
    SpecializationTypeList = Shapes::ListShape.new(name: 'SpecializationTypeList')
    String = Shapes::StringShape.new(name: 'String')
    SupportTerm = Shapes::StructureShape.new(name: 'SupportTerm')
    TermId = Shapes::StringShape.new(name: 'TermId')
    TermTemplate = Shapes::UnionShape.new(name: 'TermTemplate')
    TermTemplateList = Shapes::ListShape.new(name: 'TermTemplateList')
    TermType = Shapes::StringShape.new(name: 'TermType')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    TrustCenterCertificationAttribute = Shapes::StructureShape.new(name: 'TrustCenterCertificationAttribute')
    TrustCenterCertificationSummary = Shapes::StructureShape.new(name: 'TrustCenterCertificationSummary')
    TrustCenterCertificationSummaryList = Shapes::ListShape.new(name: 'TrustCenterCertificationSummaryList')
    TrustCenterControl = Shapes::StructureShape.new(name: 'TrustCenterControl')
    TrustCenterControlDescriptionString = Shapes::StringShape.new(name: 'TrustCenterControlDescriptionString')
    TrustCenterControlDomain = Shapes::StringShape.new(name: 'TrustCenterControlDomain')
    TrustCenterControlDomainList = Shapes::ListShape.new(name: 'TrustCenterControlDomainList')
    TrustCenterDocumentAccessType = Shapes::StringShape.new(name: 'TrustCenterDocumentAccessType')
    TrustCenterDocumentAttribute = Shapes::StructureShape.new(name: 'TrustCenterDocumentAttribute')
    TrustCenterDocumentAttributeDisplayNameString = Shapes::StringShape.new(name: 'TrustCenterDocumentAttributeDisplayNameString')
    TrustCenterDocumentAttributeValueString = Shapes::StringShape.new(name: 'TrustCenterDocumentAttributeValueString')
    TrustCenterFaqAttribute = Shapes::StructureShape.new(name: 'TrustCenterFaqAttribute')
    TrustCenterFaqAttributeAnswerString = Shapes::StringShape.new(name: 'TrustCenterFaqAttributeAnswerString')
    TrustCenterProvider = Shapes::StringShape.new(name: 'TrustCenterProvider')
    TrustCenterSource = Shapes::StructureShape.new(name: 'TrustCenterSource')
    TrustCenterSourceDisplayNameString = Shapes::StringShape.new(name: 'TrustCenterSourceDisplayNameString')
    TrustCenterSourceSummary = Shapes::StructureShape.new(name: 'TrustCenterSourceSummary')
    TrustCenterSourceSummaryDisplayNameString = Shapes::StringShape.new(name: 'TrustCenterSourceSummaryDisplayNameString')
    TrustCenterSourceSummaryList = Shapes::ListShape.new(name: 'TrustCenterSourceSummaryList')
    TrustCenterSourceSummaryValueString = Shapes::StringShape.new(name: 'TrustCenterSourceSummaryValueString')
    TrustCenterSourceValueString = Shapes::StringShape.new(name: 'TrustCenterSourceValueString')
    TrustCenterSummary = Shapes::StructureShape.new(name: 'TrustCenterSummary')
    TrustCenterUpdateAttribute = Shapes::StructureShape.new(name: 'TrustCenterUpdateAttribute')
    TrustCenterUpdateAttributeDescriptionString = Shapes::StringShape.new(name: 'TrustCenterUpdateAttributeDescriptionString')
    TypeToFacetMap = Shapes::MapShape.new(name: 'TypeToFacetMap')
    URL = Shapes::StringShape.new(name: 'URL')
    UsageBasedPricingTerm = Shapes::StructureShape.new(name: 'UsageBasedPricingTerm')
    UsageBasedRateCardItem = Shapes::StructureShape.new(name: 'UsageBasedRateCardItem')
    UsageBasedRateCardList = Shapes::ListShape.new(name: 'UsageBasedRateCardList')
    UseCase = Shapes::StructureShape.new(name: 'UseCase')
    UseCaseEntry = Shapes::StructureShape.new(name: 'UseCaseEntry')
    UseCaseInformation = Shapes::StructureShape.new(name: 'UseCaseInformation')
    UseCaseList = Shapes::ListShape.new(name: 'UseCaseList')
    UseCaseSummary = Shapes::StructureShape.new(name: 'UseCaseSummary')
    UseCaseSummaryEntry = Shapes::StructureShape.new(name: 'UseCaseSummaryEntry')
    UseCaseSummaryList = Shapes::ListShape.new(name: 'UseCaseSummaryList')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    ValidityTerm = Shapes::StructureShape.new(name: 'ValidityTerm')
    VariablePaymentRequestApprovalStrategy = Shapes::StringShape.new(name: 'VariablePaymentRequestApprovalStrategy')
    VariablePaymentRequestApprovalStrategyList = Shapes::ListShape.new(name: 'VariablePaymentRequestApprovalStrategyList')
    VariablePaymentTerm = Shapes::StructureShape.new(name: 'VariablePaymentTerm')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessage, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AmazonMachineImageCidrIpAddressList.member = Shapes::ShapeRef.new(shape: String)

    AmazonMachineImageEbsVolume.add_member(:volume_types, Shapes::ShapeRef.new(shape: AmazonMachineImageEbsVolumeTypeList, required: true, location_name: "volumeTypes"))
    AmazonMachineImageEbsVolume.add_member(:iops, Shapes::ShapeRef.new(shape: AmazonMachineImageEbsVolumeIopsInteger, location_name: "iops"))
    AmazonMachineImageEbsVolume.struct_class = Types::AmazonMachineImageEbsVolume

    AmazonMachineImageEbsVolumeTypeList.member = Shapes::ShapeRef.new(shape: AmazonMachineImageEbsVolumeTypeListMemberString)

    AmazonMachineImageFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    AmazonMachineImageFulfillmentOption.add_member(:fulfillment_option_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionName"))
    AmazonMachineImageFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    AmazonMachineImageFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    AmazonMachineImageFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    AmazonMachineImageFulfillmentOption.add_member(:operating_systems, Shapes::ShapeRef.new(shape: AmazonMachineImageOperatingSystemList, required: true, location_name: "operatingSystems"))
    AmazonMachineImageFulfillmentOption.add_member(:recommendation, Shapes::ShapeRef.new(shape: AmazonMachineImageRecommendation, location_name: "recommendation"))
    AmazonMachineImageFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    AmazonMachineImageFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    AmazonMachineImageFulfillmentOption.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    AmazonMachineImageFulfillmentOption.add_member(:access_url_template, Shapes::ShapeRef.new(shape: AmazonMachineImageFulfillmentOptionAccessUrlTemplateString, location_name: "accessUrlTemplate"))
    AmazonMachineImageFulfillmentOption.add_member(:architecture, Shapes::ShapeRef.new(shape: AmazonMachineImageFulfillmentOptionArchitectureString, required: true, location_name: "architecture"))
    AmazonMachineImageFulfillmentOption.add_member(:ami_alias, Shapes::ShapeRef.new(shape: AmazonMachineImageFulfillmentOptionAmiAliasString, location_name: "amiAlias"))
    AmazonMachineImageFulfillmentOption.add_member(:ebs_volume, Shapes::ShapeRef.new(shape: AmazonMachineImageEbsVolume, location_name: "ebsVolume"))
    AmazonMachineImageFulfillmentOption.add_member(:short_description, Shapes::ShapeRef.new(shape: AmazonMachineImageFulfillmentOptionShortDescriptionString, location_name: "shortDescription"))
    AmazonMachineImageFulfillmentOption.struct_class = Types::AmazonMachineImageFulfillmentOption

    AmazonMachineImageOperatingSystem.add_member(:operating_system_family_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemFamilyName"))
    AmazonMachineImageOperatingSystem.add_member(:operating_system_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemName"))
    AmazonMachineImageOperatingSystem.add_member(:operating_system_version, Shapes::ShapeRef.new(shape: String, location_name: "operatingSystemVersion"))
    AmazonMachineImageOperatingSystem.struct_class = Types::AmazonMachineImageOperatingSystem

    AmazonMachineImageOperatingSystemList.member = Shapes::ShapeRef.new(shape: AmazonMachineImageOperatingSystem)

    AmazonMachineImageRecommendation.add_member(:instance_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "instanceType"))
    AmazonMachineImageRecommendation.add_member(:security_groups, Shapes::ShapeRef.new(shape: AmazonMachineImageSecurityGroupList, location_name: "securityGroups"))
    AmazonMachineImageRecommendation.struct_class = Types::AmazonMachineImageRecommendation

    AmazonMachineImageSecurityGroup.add_member(:protocol, Shapes::ShapeRef.new(shape: String, required: true, location_name: "protocol"))
    AmazonMachineImageSecurityGroup.add_member(:from_port, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "fromPort"))
    AmazonMachineImageSecurityGroup.add_member(:to_port, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "toPort"))
    AmazonMachineImageSecurityGroup.add_member(:cidr_ip_addresses, Shapes::ShapeRef.new(shape: AmazonMachineImageCidrIpAddressList, required: true, location_name: "cidrIpAddresses"))
    AmazonMachineImageSecurityGroup.struct_class = Types::AmazonMachineImageSecurityGroup

    AmazonMachineImageSecurityGroupList.member = Shapes::ShapeRef.new(shape: AmazonMachineImageSecurityGroup)

    ApiAccessConfiguration.add_member(:registration_with_seller, Shapes::ShapeRef.new(shape: ApiRegistrationWithSellerConfiguration, location_name: "registrationWithSeller"))
    ApiAccessConfiguration.add_member(:agentic_commerce, Shapes::ShapeRef.new(shape: ApiAgenticCommerceConfiguration, location_name: "agenticCommerce"))
    ApiAccessConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ApiAccessConfiguration.add_member_subclass(:registration_with_seller, Types::ApiAccessConfiguration::RegistrationWithSeller)
    ApiAccessConfiguration.add_member_subclass(:agentic_commerce, Types::ApiAccessConfiguration::AgenticCommerce)
    ApiAccessConfiguration.add_member_subclass(:unknown, Types::ApiAccessConfiguration::Unknown)
    ApiAccessConfiguration.struct_class = Types::ApiAccessConfiguration

    ApiAccessConfigurationList.member = Shapes::ShapeRef.new(shape: ApiAccessConfiguration)

    ApiAgenticCommerceConfiguration.add_member(:payment_protocols, Shapes::ShapeRef.new(shape: ApiPaymentProtocolList, required: true, location_name: "paymentProtocols"))
    ApiAgenticCommerceConfiguration.add_member(:public_key_source, Shapes::ShapeRef.new(shape: ApiPublicKeySource, required: true, location_name: "publicKeySource"))
    ApiAgenticCommerceConfiguration.struct_class = Types::ApiAgenticCommerceConfiguration

    ApiAuthorizationTypeList.member = Shapes::ShapeRef.new(shape: ApiAuthorizationType)

    ApiEndpoint.add_member(:name, Shapes::ShapeRef.new(shape: ApiEndpointNameString, location_name: "name"))
    ApiEndpoint.add_member(:endpoint_type, Shapes::ShapeRef.new(shape: ApiEndpointType, location_name: "endpointType"))
    ApiEndpoint.add_member(:endpoint_url, Shapes::ShapeRef.new(shape: URL, location_name: "endpointUrl"))
    ApiEndpoint.add_member(:description, Shapes::ShapeRef.new(shape: ApiEndpointDescriptionString, location_name: "description"))
    ApiEndpoint.add_member(:authorization_types, Shapes::ShapeRef.new(shape: ApiAuthorizationTypeList, location_name: "authorizationTypes"))
    ApiEndpoint.add_member(:integration_protocols, Shapes::ShapeRef.new(shape: ApiIntegrationProtocolList, location_name: "integrationProtocols"))
    ApiEndpoint.add_member(:schemas, Shapes::ShapeRef.new(shape: ApiEndpointSchemaList, location_name: "schemas"))
    ApiEndpoint.add_member(:endpoint_url_parameters, Shapes::ShapeRef.new(shape: ApiEndpointUrlParameterList, location_name: "endpointUrlParameters"))
    ApiEndpoint.add_member(:estimated_cost_description, Shapes::ShapeRef.new(shape: ApiEndpointEstimatedCostDescriptionString, location_name: "estimatedCostDescription"))
    ApiEndpoint.struct_class = Types::ApiEndpoint

    ApiEndpointList.member = Shapes::ShapeRef.new(shape: ApiEndpoint)

    ApiEndpointSchema.add_member(:endpoint_schema_type, Shapes::ShapeRef.new(shape: ApiEndpointSchemaType, required: true, location_name: "endpointSchemaType"))
    ApiEndpointSchema.add_member(:schema_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "schemaUrl"))
    ApiEndpointSchema.struct_class = Types::ApiEndpointSchema

    ApiEndpointSchemaList.member = Shapes::ShapeRef.new(shape: ApiEndpointSchema)

    ApiEndpointUrlParameter.add_member(:name, Shapes::ShapeRef.new(shape: ApiEndpointUrlParameterNameString, required: true, location_name: "name"))
    ApiEndpointUrlParameter.add_member(:description, Shapes::ShapeRef.new(shape: ApiEndpointUrlParameterDescriptionString, location_name: "description"))
    ApiEndpointUrlParameter.add_member(:default_value, Shapes::ShapeRef.new(shape: ApiEndpointUrlParameterDefaultValueString, location_name: "defaultValue"))
    ApiEndpointUrlParameter.struct_class = Types::ApiEndpointUrlParameter

    ApiEndpointUrlParameterList.member = Shapes::ShapeRef.new(shape: ApiEndpointUrlParameter)

    ApiFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    ApiFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    ApiFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    ApiFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    ApiFulfillmentOption.add_member(:aws_supported_services, Shapes::ShapeRef.new(shape: AwsSupportedServiceList, required: true, location_name: "awsSupportedServices"))
    ApiFulfillmentOption.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    ApiFulfillmentOption.add_member(:api_type, Shapes::ShapeRef.new(shape: ApiType, location_name: "apiType"))
    ApiFulfillmentOption.add_member(:quick_launch, Shapes::ShapeRef.new(shape: ApiQuickLaunchStatus, location_name: "quickLaunch"))
    ApiFulfillmentOption.add_member(:endpoints, Shapes::ShapeRef.new(shape: ApiEndpointList, required: true, location_name: "endpoints"))
    ApiFulfillmentOption.add_member(:access_models, Shapes::ShapeRef.new(shape: ApiAccessConfigurationList, required: true, location_name: "accessModels"))
    ApiFulfillmentOption.struct_class = Types::ApiFulfillmentOption

    ApiIntegrationProtocol.add_member(:integration_protocol_type, Shapes::ShapeRef.new(shape: ApiIntegrationProtocolType, required: true, location_name: "integrationProtocolType"))
    ApiIntegrationProtocol.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: ApiIntegrationProtocolUsageInstructionsString, required: true, location_name: "usageInstructions"))
    ApiIntegrationProtocol.struct_class = Types::ApiIntegrationProtocol

    ApiIntegrationProtocolList.member = Shapes::ShapeRef.new(shape: ApiIntegrationProtocol)

    ApiJwksKeySource.add_member(:jwks_uri, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "jwksUri"))
    ApiJwksKeySource.struct_class = Types::ApiJwksKeySource

    ApiKmsKeySource.add_member(:alias_arn, Shapes::ShapeRef.new(shape: KmsAliasArn, required: true, location_name: "aliasArn"))
    ApiKmsKeySource.add_member(:role_arn, Shapes::ShapeRef.new(shape: IamRoleArn, required: true, location_name: "roleArn"))
    ApiKmsKeySource.struct_class = Types::ApiKmsKeySource

    ApiPaymentProtocolList.member = Shapes::ShapeRef.new(shape: ApiPaymentProtocol)

    ApiPublicKeySource.add_member(:jwks_key_source, Shapes::ShapeRef.new(shape: ApiJwksKeySource, location_name: "jwksKeySource"))
    ApiPublicKeySource.add_member(:kms_key_source, Shapes::ShapeRef.new(shape: ApiKmsKeySource, location_name: "kmsKeySource"))
    ApiPublicKeySource.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ApiPublicKeySource.add_member_subclass(:jwks_key_source, Types::ApiPublicKeySource::JwksKeySource)
    ApiPublicKeySource.add_member_subclass(:kms_key_source, Types::ApiPublicKeySource::KmsKeySource)
    ApiPublicKeySource.add_member_subclass(:unknown, Types::ApiPublicKeySource::Unknown)
    ApiPublicKeySource.struct_class = Types::ApiPublicKeySource

    ApiRegistrationWithSellerConfiguration.add_member(:fulfillment_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "fulfillmentUrl"))
    ApiRegistrationWithSellerConfiguration.struct_class = Types::ApiRegistrationWithSellerConfiguration

    AwsSupportedService.add_member(:supported_service_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "supportedServiceType"))
    AwsSupportedService.add_member(:display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "displayName"))
    AwsSupportedService.add_member(:description, Shapes::ShapeRef.new(shape: String, required: true, location_name: "description"))
    AwsSupportedService.struct_class = Types::AwsSupportedService

    AwsSupportedServiceList.member = Shapes::ShapeRef.new(shape: AwsSupportedService)

    AwsVpcSseConnectFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    AwsVpcSseConnectFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    AwsVpcSseConnectFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    AwsVpcSseConnectFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    AwsVpcSseConnectFulfillmentOption.add_member(:fulfillment_url, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentUrl"))
    AwsVpcSseConnectFulfillmentOption.struct_class = Types::AwsVpcSseConnectFulfillmentOption

    BatchGetError.add_member(:identifier, Shapes::ShapeRef.new(shape: String, required: true, location_name: "identifier"))
    BatchGetError.add_member(:code, Shapes::ShapeRef.new(shape: BatchGetErrorCode, required: true, location_name: "code"))
    BatchGetError.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    BatchGetError.struct_class = Types::BatchGetError

    BatchGetErrorList.member = Shapes::ShapeRef.new(shape: BatchGetError)

    BatchGetOfferInput.add_member(:requests, Shapes::ShapeRef.new(shape: BatchGetOfferRequestEntryList, required: true, location_name: "requests"))
    BatchGetOfferInput.struct_class = Types::BatchGetOfferInput

    BatchGetOfferOutput.add_member(:offers, Shapes::ShapeRef.new(shape: BatchGetOfferResultList, required: true, location_name: "offers"))
    BatchGetOfferOutput.add_member(:errors, Shapes::ShapeRef.new(shape: BatchGetErrorList, required: true, location_name: "errors"))
    BatchGetOfferOutput.struct_class = Types::BatchGetOfferOutput

    BatchGetOfferRequestEntry.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    BatchGetOfferRequestEntry.add_member(:offer_id, Shapes::ShapeRef.new(shape: OfferId, required: true, location_name: "offerId"))
    BatchGetOfferRequestEntry.struct_class = Types::BatchGetOfferRequestEntry

    BatchGetOfferRequestEntryList.member = Shapes::ShapeRef.new(shape: BatchGetOfferRequestEntry)

    BatchGetOfferResultList.member = Shapes::ShapeRef.new(shape: GetOfferResult)

    BatchGetProductInput.add_member(:requests, Shapes::ShapeRef.new(shape: BatchGetProductRequestEntryList, required: true, location_name: "requests"))
    BatchGetProductInput.struct_class = Types::BatchGetProductInput

    BatchGetProductOutput.add_member(:products, Shapes::ShapeRef.new(shape: BatchGetProductResultList, required: true, location_name: "products"))
    BatchGetProductOutput.add_member(:errors, Shapes::ShapeRef.new(shape: BatchGetErrorList, required: true, location_name: "errors"))
    BatchGetProductOutput.struct_class = Types::BatchGetProductOutput

    BatchGetProductRequestEntry.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    BatchGetProductRequestEntry.add_member(:product_id, Shapes::ShapeRef.new(shape: ProductId, required: true, location_name: "productId"))
    BatchGetProductRequestEntry.struct_class = Types::BatchGetProductRequestEntry

    BatchGetProductRequestEntryList.member = Shapes::ShapeRef.new(shape: BatchGetProductRequestEntry)

    BatchGetProductResultList.member = Shapes::ShapeRef.new(shape: GetProductResult)

    ByolPricingTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    ByolPricingTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    ByolPricingTerm.struct_class = Types::ByolPricingTerm

    CaseStudiesSummary.add_member(:case_study_count, Shapes::ShapeRef.new(shape: NonNegativeCount, required: true, location_name: "caseStudyCount"))
    CaseStudiesSummary.struct_class = Types::CaseStudiesSummary

    CaseStudy.add_member(:case_study_id, Shapes::ShapeRef.new(shape: CaseStudyId, required: true, location_name: "caseStudyId"))
    CaseStudy.add_member(:case_study_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "caseStudyName"))
    CaseStudy.add_member(:short_description, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "shortDescription"))
    CaseStudy.add_member(:engagement_dates, Shapes::ShapeRef.new(shape: EngagementDates, location_name: "engagementDates"))
    CaseStudy.add_member(:challenge, Shapes::ShapeRef.new(shape: CaseStudyChallengeString, location_name: "challenge"))
    CaseStudy.add_member(:resolution, Shapes::ShapeRef.new(shape: CaseStudyResolutionString, location_name: "resolution"))
    CaseStudy.add_member(:implementation_approach, Shapes::ShapeRef.new(shape: CaseStudyImplementationApproachString, location_name: "implementationApproach"))
    CaseStudy.add_member(:outcome, Shapes::ShapeRef.new(shape: CaseStudyOutcomeString, location_name: "outcome"))
    CaseStudy.add_member(:resources, Shapes::ShapeRef.new(shape: CaseStudyResourceList, location_name: "resources"))
    CaseStudy.struct_class = Types::CaseStudy

    CaseStudyIdList.member = Shapes::ShapeRef.new(shape: CaseStudyId)

    CaseStudyResource.add_member(:content_type, Shapes::ShapeRef.new(shape: ResourceContentType, required: true, location_name: "contentType"))
    CaseStudyResource.add_member(:value, Shapes::ShapeRef.new(shape: CaseStudyResourceValueString, required: true, location_name: "value"))
    CaseStudyResource.add_member(:display_name, Shapes::ShapeRef.new(shape: CaseStudyResourceDisplayNameString, location_name: "displayName"))
    CaseStudyResource.add_member(:resource_type, Shapes::ShapeRef.new(shape: CaseStudyResourceType, required: true, location_name: "resourceType"))
    CaseStudyResource.struct_class = Types::CaseStudyResource

    CaseStudyResourceList.member = Shapes::ShapeRef.new(shape: CaseStudyResource)

    Category.add_member(:category_id, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "categoryId"))
    Category.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    Category.struct_class = Types::Category

    CategoryList.member = Shapes::ShapeRef.new(shape: Category)

    CloudFormationFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    CloudFormationFulfillmentOption.add_member(:fulfillment_option_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionName"))
    CloudFormationFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    CloudFormationFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    CloudFormationFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    CloudFormationFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    CloudFormationFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    CloudFormationFulfillmentOption.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    CloudFormationFulfillmentOption.add_member(:architecture_diagram_url, Shapes::ShapeRef.new(shape: String, location_name: "architectureDiagramUrl"))
    CloudFormationFulfillmentOption.add_member(:deployment_template_url, Shapes::ShapeRef.new(shape: String, location_name: "deploymentTemplateUrl"))
    CloudFormationFulfillmentOption.add_member(:short_description, Shapes::ShapeRef.new(shape: CloudFormationFulfillmentOptionShortDescriptionString, location_name: "shortDescription"))
    CloudFormationFulfillmentOption.add_member(:long_description, Shapes::ShapeRef.new(shape: CloudFormationFulfillmentOptionLongDescriptionString, location_name: "longDescription"))
    CloudFormationFulfillmentOption.struct_class = Types::CloudFormationFulfillmentOption

    CommitmentTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    CommitmentTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    CommitmentTerm.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    CommitmentTerm.add_member(:total_amount, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "totalAmount"))
    CommitmentTerm.struct_class = Types::CommitmentTerm

    ConfigurableUpfrontPricingTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    ConfigurableUpfrontPricingTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    ConfigurableUpfrontPricingTerm.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    ConfigurableUpfrontPricingTerm.add_member(:rate_cards, Shapes::ShapeRef.new(shape: ConfigurableUpfrontRateCardList, location_name: "rateCards"))
    ConfigurableUpfrontPricingTerm.struct_class = Types::ConfigurableUpfrontPricingTerm

    ConfigurableUpfrontRateCardItem.add_member(:selector, Shapes::ShapeRef.new(shape: Selector, required: true, location_name: "selector"))
    ConfigurableUpfrontRateCardItem.add_member(:constraints, Shapes::ShapeRef.new(shape: Constraints, required: true, location_name: "constraints"))
    ConfigurableUpfrontRateCardItem.add_member(:rate_card, Shapes::ShapeRef.new(shape: RateCardList, required: true, location_name: "rateCard"))
    ConfigurableUpfrontRateCardItem.struct_class = Types::ConfigurableUpfrontRateCardItem

    ConfigurableUpfrontRateCardList.member = Shapes::ShapeRef.new(shape: ConfigurableUpfrontRateCardItem)

    Constraints.add_member(:multiple_dimension_selection, Shapes::ShapeRef.new(shape: RateCardConstraintType, required: true, location_name: "multipleDimensionSelection"))
    Constraints.add_member(:quantity_configuration, Shapes::ShapeRef.new(shape: RateCardConstraintType, required: true, location_name: "quantityConfiguration"))
    Constraints.struct_class = Types::Constraints

    ContainerFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    ContainerFulfillmentOption.add_member(:fulfillment_option_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionName"))
    ContainerFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    ContainerFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    ContainerFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    ContainerFulfillmentOption.add_member(:operating_systems, Shapes::ShapeRef.new(shape: ContainerOperatingSystemList, location_name: "operatingSystems"))
    ContainerFulfillmentOption.add_member(:aws_supported_services, Shapes::ShapeRef.new(shape: AwsSupportedServiceList, location_name: "awsSupportedServices"))
    ContainerFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    ContainerFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    ContainerFulfillmentOption.struct_class = Types::ContainerFulfillmentOption

    ContainerOperatingSystem.add_member(:operating_system_family_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemFamilyName"))
    ContainerOperatingSystem.add_member(:operating_system_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemName"))
    ContainerOperatingSystem.struct_class = Types::ContainerOperatingSystem

    ContainerOperatingSystemList.member = Shapes::ShapeRef.new(shape: ContainerOperatingSystem)

    DataArtifact.add_member(:description, Shapes::ShapeRef.new(shape: String, location_name: "description"))
    DataArtifact.add_member(:resource_arn, Shapes::ShapeRef.new(shape: String, location_name: "resourceArn"))
    DataArtifact.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceType"))
    DataArtifact.add_member(:data_classification, Shapes::ShapeRef.new(shape: String, required: true, location_name: "dataClassification"))
    DataArtifact.struct_class = Types::DataArtifact

    DataArtifactList.member = Shapes::ShapeRef.new(shape: DataArtifact)

    DataAsAServiceFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    DataAsAServiceFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    DataAsAServiceFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    DataAsAServiceFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    DataAsAServiceFulfillmentOption.add_member(:fulfillment_url, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentUrl"))
    DataAsAServiceFulfillmentOption.struct_class = Types::DataAsAServiceFulfillmentOption

    DataExchangeFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    DataExchangeFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    DataExchangeFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    DataExchangeFulfillmentOption.add_member(:data_artifacts, Shapes::ShapeRef.new(shape: DataArtifactList, location_name: "dataArtifacts"))
    DataExchangeFulfillmentOption.struct_class = Types::DataExchangeFulfillmentOption

    DimensionDiscount.add_member(:dimension_key, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "dimensionKey"))
    DimensionDiscount.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    DimensionDiscount.add_member(:discount_percentage, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "discountPercentage"))
    DimensionDiscount.struct_class = Types::DimensionDiscount

    DimensionDiscountList.member = Shapes::ShapeRef.new(shape: DimensionDiscount)

    DimensionLabel.add_member(:label_type, Shapes::ShapeRef.new(shape: DimensionLabelType, required: true, location_name: "labelType"))
    DimensionLabel.add_member(:label_value, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "labelValue"))
    DimensionLabel.add_member(:display_name, Shapes::ShapeRef.new(shape: BoundedString, location_name: "displayName"))
    DimensionLabel.struct_class = Types::DimensionLabel

    DimensionLabelList.member = Shapes::ShapeRef.new(shape: DimensionLabel)

    DiscountAppliesTo.add_member(:products, Shapes::ShapeRef.new(shape: ProductList, required: true, location_name: "products"))
    DiscountAppliesTo.struct_class = Types::DiscountAppliesTo

    DiscountPricingTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    DiscountPricingTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    DiscountPricingTerm.add_member(:discounts, Shapes::ShapeRef.new(shape: DiscountRuleList, required: true, location_name: "discounts"))
    DiscountPricingTerm.struct_class = Types::DiscountPricingTerm

    DiscountProduct.add_member(:id, Shapes::ShapeRef.new(shape: ProductId, required: true, location_name: "id"))
    DiscountProduct.add_member(:product_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "productName"))
    DiscountProduct.struct_class = Types::DiscountProduct

    DiscountRule.add_member(:applies_to, Shapes::ShapeRef.new(shape: DiscountAppliesTo, required: true, location_name: "appliesTo"))
    DiscountRule.add_member(:dimension_discounts, Shapes::ShapeRef.new(shape: DimensionDiscountList, required: true, location_name: "dimensionDiscounts"))
    DiscountRule.add_member(:price_protection, Shapes::ShapeRef.new(shape: PriceProtection, required: true, location_name: "priceProtection"))
    DiscountRule.struct_class = Types::DiscountRule

    DiscountRuleList.member = Shapes::ShapeRef.new(shape: DiscountRule)

    DocumentItem.add_member(:type, Shapes::ShapeRef.new(shape: LegalDocumentType, required: true, location_name: "type"))
    DocumentItem.add_member(:url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "url"))
    DocumentItem.add_member(:version, Shapes::ShapeRef.new(shape: String, location_name: "version"))
    DocumentItem.struct_class = Types::DocumentItem

    DocumentList.member = Shapes::ShapeRef.new(shape: DocumentItem)

    Ec2ImageBuilderComponentFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:fulfillment_option_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionName"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:operating_systems, Shapes::ShapeRef.new(shape: ContainerOperatingSystemList, location_name: "operatingSystems"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:aws_supported_services, Shapes::ShapeRef.new(shape: AwsSupportedServiceList, location_name: "awsSupportedServices"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    Ec2ImageBuilderComponentFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    Ec2ImageBuilderComponentFulfillmentOption.struct_class = Types::Ec2ImageBuilderComponentFulfillmentOption

    EcrPublicFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    EcrPublicFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    EcrPublicFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    EcrPublicFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    EcrPublicFulfillmentOption.add_member(:fulfillment_url, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentUrl"))
    EcrPublicFulfillmentOption.struct_class = Types::EcrPublicFulfillmentOption

    EksAddOnFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    EksAddOnFulfillmentOption.add_member(:fulfillment_option_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionName"))
    EksAddOnFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    EksAddOnFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    EksAddOnFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    EksAddOnFulfillmentOption.add_member(:operating_systems, Shapes::ShapeRef.new(shape: EksAddOnOperatingSystemList, location_name: "operatingSystems"))
    EksAddOnFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    EksAddOnFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    EksAddOnFulfillmentOption.add_member(:aws_supported_services, Shapes::ShapeRef.new(shape: AwsSupportedServiceList, location_name: "awsSupportedServices"))
    EksAddOnFulfillmentOption.struct_class = Types::EksAddOnFulfillmentOption

    EksAddOnOperatingSystem.add_member(:operating_system_family_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemFamilyName"))
    EksAddOnOperatingSystem.add_member(:operating_system_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemName"))
    EksAddOnOperatingSystem.struct_class = Types::EksAddOnOperatingSystem

    EksAddOnOperatingSystemList.member = Shapes::ShapeRef.new(shape: EksAddOnOperatingSystem)

    EngagementDates.add_member(:start_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "startDate"))
    EngagementDates.add_member(:completion_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "completionDate"))
    EngagementDates.struct_class = Types::EngagementDates

    FacetTypeList.member = Shapes::ShapeRef.new(shape: SearchFacetType)

    FixedPercentage.add_member(:percentage_value, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "percentageValue"))
    FixedPercentage.struct_class = Types::FixedPercentage

    FixedUpfrontPricingTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    FixedUpfrontPricingTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    FixedUpfrontPricingTerm.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    FixedUpfrontPricingTerm.add_member(:duration, Shapes::ShapeRef.new(shape: BoundedString, location_name: "duration"))
    FixedUpfrontPricingTerm.add_member(:price, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "price"))
    FixedUpfrontPricingTerm.add_member(:grants, Shapes::ShapeRef.new(shape: GrantList, required: true, location_name: "grants"))
    FixedUpfrontPricingTerm.struct_class = Types::FixedUpfrontPricingTerm

    FreeTrialPricingTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    FreeTrialPricingTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    FreeTrialPricingTerm.add_member(:duration, Shapes::ShapeRef.new(shape: BoundedString, location_name: "duration"))
    FreeTrialPricingTerm.add_member(:grants, Shapes::ShapeRef.new(shape: GrantList, required: true, location_name: "grants"))
    FreeTrialPricingTerm.struct_class = Types::FreeTrialPricingTerm

    FulfillmentOption.add_member(:amazon_machine_image_fulfillment_option, Shapes::ShapeRef.new(shape: AmazonMachineImageFulfillmentOption, location_name: "amazonMachineImageFulfillmentOption"))
    FulfillmentOption.add_member(:api_fulfillment_option, Shapes::ShapeRef.new(shape: ApiFulfillmentOption, location_name: "apiFulfillmentOption"))
    FulfillmentOption.add_member(:cloud_formation_fulfillment_option, Shapes::ShapeRef.new(shape: CloudFormationFulfillmentOption, location_name: "cloudFormationFulfillmentOption"))
    FulfillmentOption.add_member(:container_fulfillment_option, Shapes::ShapeRef.new(shape: ContainerFulfillmentOption, location_name: "containerFulfillmentOption"))
    FulfillmentOption.add_member(:helm_fulfillment_option, Shapes::ShapeRef.new(shape: HelmFulfillmentOption, location_name: "helmFulfillmentOption"))
    FulfillmentOption.add_member(:eks_add_on_fulfillment_option, Shapes::ShapeRef.new(shape: EksAddOnFulfillmentOption, location_name: "eksAddOnFulfillmentOption"))
    FulfillmentOption.add_member(:ec2_image_builder_component_fulfillment_option, Shapes::ShapeRef.new(shape: Ec2ImageBuilderComponentFulfillmentOption, location_name: "ec2ImageBuilderComponentFulfillmentOption"))
    FulfillmentOption.add_member(:data_exchange_fulfillment_option, Shapes::ShapeRef.new(shape: DataExchangeFulfillmentOption, location_name: "dataExchangeFulfillmentOption"))
    FulfillmentOption.add_member(:professional_services_fulfillment_option, Shapes::ShapeRef.new(shape: ProfessionalServicesFulfillmentOption, location_name: "professionalServicesFulfillmentOption"))
    FulfillmentOption.add_member(:saas_fulfillment_option, Shapes::ShapeRef.new(shape: SaasFulfillmentOption, location_name: "saasFulfillmentOption"))
    FulfillmentOption.add_member(:sage_maker_algorithm_fulfillment_option, Shapes::ShapeRef.new(shape: SageMakerAlgorithmFulfillmentOption, location_name: "sageMakerAlgorithmFulfillmentOption"))
    FulfillmentOption.add_member(:sage_maker_model_fulfillment_option, Shapes::ShapeRef.new(shape: SageMakerModelFulfillmentOption, location_name: "sageMakerModelFulfillmentOption"))
    FulfillmentOption.add_member(:rtb_module_fulfillment_option, Shapes::ShapeRef.new(shape: RtbModuleFulfillmentOption, location_name: "rtbModuleFulfillmentOption"))
    FulfillmentOption.add_member(:ecr_public_fulfillment_option, Shapes::ShapeRef.new(shape: EcrPublicFulfillmentOption, location_name: "ecrPublicFulfillmentOption"))
    FulfillmentOption.add_member(:data_as_a_service_fulfillment_option, Shapes::ShapeRef.new(shape: DataAsAServiceFulfillmentOption, location_name: "dataAsAServiceFulfillmentOption"))
    FulfillmentOption.add_member(:aws_vpc_sse_connect_fulfillment_option, Shapes::ShapeRef.new(shape: AwsVpcSseConnectFulfillmentOption, location_name: "awsVpcSseConnectFulfillmentOption"))
    FulfillmentOption.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FulfillmentOption.add_member_subclass(:amazon_machine_image_fulfillment_option, Types::FulfillmentOption::AmazonMachineImageFulfillmentOption)
    FulfillmentOption.add_member_subclass(:api_fulfillment_option, Types::FulfillmentOption::ApiFulfillmentOption)
    FulfillmentOption.add_member_subclass(:cloud_formation_fulfillment_option, Types::FulfillmentOption::CloudFormationFulfillmentOption)
    FulfillmentOption.add_member_subclass(:container_fulfillment_option, Types::FulfillmentOption::ContainerFulfillmentOption)
    FulfillmentOption.add_member_subclass(:helm_fulfillment_option, Types::FulfillmentOption::HelmFulfillmentOption)
    FulfillmentOption.add_member_subclass(:eks_add_on_fulfillment_option, Types::FulfillmentOption::EksAddOnFulfillmentOption)
    FulfillmentOption.add_member_subclass(:ec2_image_builder_component_fulfillment_option, Types::FulfillmentOption::Ec2ImageBuilderComponentFulfillmentOption)
    FulfillmentOption.add_member_subclass(:data_exchange_fulfillment_option, Types::FulfillmentOption::DataExchangeFulfillmentOption)
    FulfillmentOption.add_member_subclass(:professional_services_fulfillment_option, Types::FulfillmentOption::ProfessionalServicesFulfillmentOption)
    FulfillmentOption.add_member_subclass(:saas_fulfillment_option, Types::FulfillmentOption::SaasFulfillmentOption)
    FulfillmentOption.add_member_subclass(:sage_maker_algorithm_fulfillment_option, Types::FulfillmentOption::SageMakerAlgorithmFulfillmentOption)
    FulfillmentOption.add_member_subclass(:sage_maker_model_fulfillment_option, Types::FulfillmentOption::SageMakerModelFulfillmentOption)
    FulfillmentOption.add_member_subclass(:rtb_module_fulfillment_option, Types::FulfillmentOption::RtbModuleFulfillmentOption)
    FulfillmentOption.add_member_subclass(:ecr_public_fulfillment_option, Types::FulfillmentOption::EcrPublicFulfillmentOption)
    FulfillmentOption.add_member_subclass(:data_as_a_service_fulfillment_option, Types::FulfillmentOption::DataAsAServiceFulfillmentOption)
    FulfillmentOption.add_member_subclass(:aws_vpc_sse_connect_fulfillment_option, Types::FulfillmentOption::AwsVpcSseConnectFulfillmentOption)
    FulfillmentOption.add_member_subclass(:unknown, Types::FulfillmentOption::Unknown)
    FulfillmentOption.struct_class = Types::FulfillmentOption

    FulfillmentOptionSummary.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    FulfillmentOptionSummary.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    FulfillmentOptionSummary.struct_class = Types::FulfillmentOptionSummary

    FulfillmentOptionSummaryList.member = Shapes::ShapeRef.new(shape: FulfillmentOptionSummary)

    FulfillmentOptionsList.member = Shapes::ShapeRef.new(shape: FulfillmentOption)

    GetListingInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetListingInput.add_member(:listing_id, Shapes::ShapeRef.new(shape: ListingId, required: true, location_name: "listingId"))
    GetListingInput.struct_class = Types::GetListingInput

    GetListingOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetListingOutput.add_member(:associated_entities, Shapes::ShapeRef.new(shape: ListingAssociatedEntityList, required: true, location_name: "associatedEntities"))
    GetListingOutput.add_member(:badges, Shapes::ShapeRef.new(shape: ListingBadgeList, required: true, location_name: "badges"))
    GetListingOutput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetListingOutput.add_member(:categories, Shapes::ShapeRef.new(shape: CategoryList, required: true, location_name: "categories"))
    GetListingOutput.add_member(:fulfillment_option_summaries, Shapes::ShapeRef.new(shape: FulfillmentOptionSummaryList, required: true, location_name: "fulfillmentOptionSummaries"))
    GetListingOutput.add_member(:highlights, Shapes::ShapeRef.new(shape: HighlightList, required: true, location_name: "highlights"))
    GetListingOutput.add_member(:integration_guide, Shapes::ShapeRef.new(shape: NullableString, location_name: "integrationGuide"))
    GetListingOutput.add_member(:listing_id, Shapes::ShapeRef.new(shape: ListingId, required: true, location_name: "listingId"))
    GetListingOutput.add_member(:listing_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "listingName"))
    GetListingOutput.add_member(:logo_thumbnail_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "logoThumbnailUrl"))
    GetListingOutput.add_member(:long_description, Shapes::ShapeRef.new(shape: GetListingOutputLongDescriptionString, required: true, location_name: "longDescription"))
    GetListingOutput.add_member(:pricing_models, Shapes::ShapeRef.new(shape: PricingModelList, required: true, location_name: "pricingModels"))
    GetListingOutput.add_member(:pricing_units, Shapes::ShapeRef.new(shape: PricingUnitList, required: true, location_name: "pricingUnits"))
    GetListingOutput.add_member(:promotional_media, Shapes::ShapeRef.new(shape: PromotionalMediaList, required: true, location_name: "promotionalMedia"))
    GetListingOutput.add_member(:publisher, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "publisher"))
    GetListingOutput.add_member(:resources, Shapes::ShapeRef.new(shape: ResourceList, required: true, location_name: "resources"))
    GetListingOutput.add_member(:review_summary, Shapes::ShapeRef.new(shape: ReviewSummary, location_name: "reviewSummary"))
    GetListingOutput.add_member(:seller_engagements, Shapes::ShapeRef.new(shape: SellerEngagementList, required: true, location_name: "sellerEngagements"))
    GetListingOutput.add_member(:short_description, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "shortDescription"))
    GetListingOutput.add_member(:use_cases, Shapes::ShapeRef.new(shape: UseCaseList, required: true, location_name: "useCases"))
    GetListingOutput.add_member(:purchase_indicators, Shapes::ShapeRef.new(shape: PurchaseIndicatorList, required: true, location_name: "purchaseIndicators"))
    GetListingOutput.struct_class = Types::GetListingOutput

    GetOfferInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetOfferInput.add_member(:offer_id, Shapes::ShapeRef.new(shape: OfferId, required: true, location_name: "offerId"))
    GetOfferInput.struct_class = Types::GetOfferInput

    GetOfferOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetOfferOutput.add_member(:offer_id, Shapes::ShapeRef.new(shape: OfferId, required: true, location_name: "offerId"))
    GetOfferOutput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetOfferOutput.add_member(:offer_name, Shapes::ShapeRef.new(shape: NullableString, location_name: "offerName"))
    GetOfferOutput.add_member(:expiration_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expirationTime"))
    GetOfferOutput.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    GetOfferOutput.add_member(:seller_of_record, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "sellerOfRecord"))
    GetOfferOutput.add_member(:associated_entities, Shapes::ShapeRef.new(shape: OfferAssociatedEntityList, required: true, location_name: "associatedEntities"))
    GetOfferOutput.add_member(:agreement_proposal_id, Shapes::ShapeRef.new(shape: AgreementResourceId, required: true, location_name: "agreementProposalId"))
    GetOfferOutput.add_member(:replacement_agreement_id, Shapes::ShapeRef.new(shape: AgreementResourceId, location_name: "replacementAgreementId"))
    GetOfferOutput.add_member(:amendment_agreement_id, Shapes::ShapeRef.new(shape: AgreementResourceId, location_name: "amendmentAgreementId"))
    GetOfferOutput.add_member(:pricing_model, Shapes::ShapeRef.new(shape: PricingModel, required: true, location_name: "pricingModel"))
    GetOfferOutput.add_member(:badges, Shapes::ShapeRef.new(shape: PurchaseOptionBadgeList, required: true, location_name: "badges"))
    GetOfferOutput.add_member(:seller_compliance_documents, Shapes::ShapeRef.new(shape: SellerComplianceDocumentMap, location_name: "sellerComplianceDocuments"))
    GetOfferOutput.struct_class = Types::GetOfferOutput

    GetOfferResult.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetOfferResult.add_member(:offer_id, Shapes::ShapeRef.new(shape: OfferId, required: true, location_name: "offerId"))
    GetOfferResult.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetOfferResult.add_member(:offer_name, Shapes::ShapeRef.new(shape: NullableString, location_name: "offerName"))
    GetOfferResult.add_member(:expiration_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expirationTime"))
    GetOfferResult.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    GetOfferResult.add_member(:seller_of_record, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "sellerOfRecord"))
    GetOfferResult.add_member(:associated_entities, Shapes::ShapeRef.new(shape: OfferAssociatedEntityList, required: true, location_name: "associatedEntities"))
    GetOfferResult.add_member(:agreement_proposal_id, Shapes::ShapeRef.new(shape: AgreementResourceId, required: true, location_name: "agreementProposalId"))
    GetOfferResult.add_member(:replacement_agreement_id, Shapes::ShapeRef.new(shape: AgreementResourceId, location_name: "replacementAgreementId"))
    GetOfferResult.add_member(:amendment_agreement_id, Shapes::ShapeRef.new(shape: AgreementResourceId, location_name: "amendmentAgreementId"))
    GetOfferResult.add_member(:pricing_model, Shapes::ShapeRef.new(shape: PricingModel, required: true, location_name: "pricingModel"))
    GetOfferResult.add_member(:badges, Shapes::ShapeRef.new(shape: PurchaseOptionBadgeList, required: true, location_name: "badges"))
    GetOfferResult.add_member(:seller_compliance_documents, Shapes::ShapeRef.new(shape: SellerComplianceDocumentMap, location_name: "sellerComplianceDocuments"))
    GetOfferResult.struct_class = Types::GetOfferResult

    GetOfferSetInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetOfferSetInput.add_member(:offer_set_id, Shapes::ShapeRef.new(shape: OfferSetId, required: true, location_name: "offerSetId"))
    GetOfferSetInput.struct_class = Types::GetOfferSetInput

    GetOfferSetOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetOfferSetOutput.add_member(:offer_set_id, Shapes::ShapeRef.new(shape: OfferSetId, required: true, location_name: "offerSetId"))
    GetOfferSetOutput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetOfferSetOutput.add_member(:offer_set_name, Shapes::ShapeRef.new(shape: NonEmptyString, location_name: "offerSetName"))
    GetOfferSetOutput.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    GetOfferSetOutput.add_member(:expiration_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expirationTime"))
    GetOfferSetOutput.add_member(:buyer_notes, Shapes::ShapeRef.new(shape: NullableString, location_name: "buyerNotes"))
    GetOfferSetOutput.add_member(:seller_of_record, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "sellerOfRecord"))
    GetOfferSetOutput.add_member(:badges, Shapes::ShapeRef.new(shape: PurchaseOptionBadgeList, required: true, location_name: "badges"))
    GetOfferSetOutput.add_member(:associated_entities, Shapes::ShapeRef.new(shape: OfferSetAssociatedEntityList, required: true, location_name: "associatedEntities"))
    GetOfferSetOutput.struct_class = Types::GetOfferSetOutput

    GetOfferTermsInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetOfferTermsInput.add_member(:offer_id, Shapes::ShapeRef.new(shape: OfferId, required: true, location_name: "offerId"))
    GetOfferTermsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: GetOfferTermsInputMaxResultsInteger, location_name: "maxResults"))
    GetOfferTermsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetOfferTermsInput.struct_class = Types::GetOfferTermsInput

    GetOfferTermsOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetOfferTermsOutput.add_member(:offer_terms, Shapes::ShapeRef.new(shape: OfferTermsList, required: true, location_name: "offerTerms"))
    GetOfferTermsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetOfferTermsOutput.struct_class = Types::GetOfferTermsOutput

    GetPrincipalOfferInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetPrincipalOfferInput.add_member(:principal_offer_id, Shapes::ShapeRef.new(shape: PrincipalOfferId, required: true, location_name: "principalOfferId"))
    GetPrincipalOfferInput.struct_class = Types::GetPrincipalOfferInput

    GetPrincipalOfferOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetPrincipalOfferOutput.add_member(:principal_offer_id, Shapes::ShapeRef.new(shape: PrincipalOfferId, required: true, location_name: "principalOfferId"))
    GetPrincipalOfferOutput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetPrincipalOfferOutput.add_member(:principal_offer_name, Shapes::ShapeRef.new(shape: NullableString, location_name: "principalOfferName"))
    GetPrincipalOfferOutput.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    GetPrincipalOfferOutput.add_member(:expiration_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expirationTime"))
    GetPrincipalOfferOutput.add_member(:seller_of_record, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "sellerOfRecord"))
    GetPrincipalOfferOutput.add_member(:agreement_proposal_id, Shapes::ShapeRef.new(shape: AgreementResourceId, required: true, location_name: "agreementProposalId"))
    GetPrincipalOfferOutput.add_member(:badges, Shapes::ShapeRef.new(shape: PurchaseOptionBadgeList, required: true, location_name: "badges"))
    GetPrincipalOfferOutput.struct_class = Types::GetPrincipalOfferOutput

    GetPrincipalOfferTermsInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetPrincipalOfferTermsInput.add_member(:principal_offer_id, Shapes::ShapeRef.new(shape: PrincipalOfferId, required: true, location_name: "principalOfferId"))
    GetPrincipalOfferTermsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: GetPrincipalOfferTermsInputMaxResultsInteger, location_name: "maxResults"))
    GetPrincipalOfferTermsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetPrincipalOfferTermsInput.struct_class = Types::GetPrincipalOfferTermsInput

    GetPrincipalOfferTermsOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetPrincipalOfferTermsOutput.add_member(:terms, Shapes::ShapeRef.new(shape: PrincipalOfferTermsList, required: true, location_name: "terms"))
    GetPrincipalOfferTermsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    GetPrincipalOfferTermsOutput.struct_class = Types::GetPrincipalOfferTermsOutput

    GetProductInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetProductInput.add_member(:product_id, Shapes::ShapeRef.new(shape: ProductId, required: true, location_name: "productId"))
    GetProductInput.struct_class = Types::GetProductInput

    GetProductOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetProductOutput.add_member(:product_id, Shapes::ShapeRef.new(shape: ProductId, required: true, location_name: "productId"))
    GetProductOutput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetProductOutput.add_member(:product_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "productName"))
    GetProductOutput.add_member(:manufacturer, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "manufacturer"))
    GetProductOutput.add_member(:deployed_on_aws, Shapes::ShapeRef.new(shape: DeployedOnAwsStatus, required: true, location_name: "deployedOnAws"))
    GetProductOutput.add_member(:short_description, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "shortDescription"))
    GetProductOutput.add_member(:long_description, Shapes::ShapeRef.new(shape: GetProductOutputLongDescriptionString, required: true, location_name: "longDescription"))
    GetProductOutput.add_member(:logo_thumbnail_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "logoThumbnailUrl"))
    GetProductOutput.add_member(:fulfillment_option_summaries, Shapes::ShapeRef.new(shape: FulfillmentOptionSummaryList, required: true, location_name: "fulfillmentOptionSummaries"))
    GetProductOutput.add_member(:categories, Shapes::ShapeRef.new(shape: CategoryList, required: true, location_name: "categories"))
    GetProductOutput.add_member(:highlights, Shapes::ShapeRef.new(shape: HighlightList, required: true, location_name: "highlights"))
    GetProductOutput.add_member(:promotional_media, Shapes::ShapeRef.new(shape: PromotionalMediaList, required: true, location_name: "promotionalMedia"))
    GetProductOutput.add_member(:resources, Shapes::ShapeRef.new(shape: ResourceList, required: true, location_name: "resources"))
    GetProductOutput.add_member(:seller_engagements, Shapes::ShapeRef.new(shape: SellerEngagementList, required: true, location_name: "sellerEngagements"))
    GetProductOutput.add_member(:listing_id, Shapes::ShapeRef.new(shape: ListingId, required: true, location_name: "listingId"))
    GetProductOutput.add_member(:purchase_indicators, Shapes::ShapeRef.new(shape: PurchaseIndicatorList, required: true, location_name: "purchaseIndicators"))
    GetProductOutput.struct_class = Types::GetProductOutput

    GetProductResult.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    GetProductResult.add_member(:product_id, Shapes::ShapeRef.new(shape: ProductId, required: true, location_name: "productId"))
    GetProductResult.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetProductResult.add_member(:product_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "productName"))
    GetProductResult.add_member(:manufacturer, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "manufacturer"))
    GetProductResult.add_member(:deployed_on_aws, Shapes::ShapeRef.new(shape: DeployedOnAwsStatus, required: true, location_name: "deployedOnAws"))
    GetProductResult.add_member(:short_description, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "shortDescription"))
    GetProductResult.add_member(:long_description, Shapes::ShapeRef.new(shape: GetProductResultLongDescriptionString, required: true, location_name: "longDescription"))
    GetProductResult.add_member(:logo_thumbnail_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "logoThumbnailUrl"))
    GetProductResult.add_member(:fulfillment_option_summaries, Shapes::ShapeRef.new(shape: FulfillmentOptionSummaryList, required: true, location_name: "fulfillmentOptionSummaries"))
    GetProductResult.add_member(:categories, Shapes::ShapeRef.new(shape: CategoryList, required: true, location_name: "categories"))
    GetProductResult.add_member(:highlights, Shapes::ShapeRef.new(shape: HighlightList, required: true, location_name: "highlights"))
    GetProductResult.add_member(:promotional_media, Shapes::ShapeRef.new(shape: PromotionalMediaList, required: true, location_name: "promotionalMedia"))
    GetProductResult.add_member(:resources, Shapes::ShapeRef.new(shape: ResourceList, required: true, location_name: "resources"))
    GetProductResult.add_member(:seller_engagements, Shapes::ShapeRef.new(shape: SellerEngagementList, required: true, location_name: "sellerEngagements"))
    GetProductResult.add_member(:listing_id, Shapes::ShapeRef.new(shape: ListingId, required: true, location_name: "listingId"))
    GetProductResult.add_member(:purchase_indicators, Shapes::ShapeRef.new(shape: PurchaseIndicatorList, required: true, location_name: "purchaseIndicators"))
    GetProductResult.struct_class = Types::GetProductResult

    GrantItem.add_member(:dimension_key, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "dimensionKey"))
    GrantItem.add_member(:display_name, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "displayName"))
    GrantItem.add_member(:description, Shapes::ShapeRef.new(shape: BoundedString, location_name: "description"))
    GrantItem.add_member(:dimension_labels, Shapes::ShapeRef.new(shape: DimensionLabelList, location_name: "dimensionLabels"))
    GrantItem.add_member(:unit, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "unit"))
    GrantItem.add_member(:max_quantity, Shapes::ShapeRef.new(shape: Integer, location_name: "maxQuantity"))
    GrantItem.struct_class = Types::GrantItem

    GrantList.member = Shapes::ShapeRef.new(shape: GrantItem)

    HelmFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    HelmFulfillmentOption.add_member(:fulfillment_option_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionName"))
    HelmFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    HelmFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    HelmFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    HelmFulfillmentOption.add_member(:operating_systems, Shapes::ShapeRef.new(shape: HelmOperatingSystemList, location_name: "operatingSystems"))
    HelmFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    HelmFulfillmentOption.add_member(:aws_supported_services, Shapes::ShapeRef.new(shape: AwsSupportedServiceList, location_name: "awsSupportedServices"))
    HelmFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    HelmFulfillmentOption.struct_class = Types::HelmFulfillmentOption

    HelmOperatingSystem.add_member(:operating_system_family_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemFamilyName"))
    HelmOperatingSystem.add_member(:operating_system_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "operatingSystemName"))
    HelmOperatingSystem.struct_class = Types::HelmOperatingSystem

    HelmOperatingSystemList.member = Shapes::ShapeRef.new(shape: HelmOperatingSystem)

    HighlightList.member = Shapes::ShapeRef.new(shape: NonEmptyString)

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessage, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    LegalTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    LegalTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    LegalTerm.add_member(:documents, Shapes::ShapeRef.new(shape: DocumentList, required: true, location_name: "documents"))
    LegalTerm.struct_class = Types::LegalTerm

    ListFulfillmentOptionsInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    ListFulfillmentOptionsInput.add_member(:product_id, Shapes::ShapeRef.new(shape: ProductId, required: true, location_name: "productId"))
    ListFulfillmentOptionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListFulfillmentOptionsInputMaxResultsInteger, location_name: "maxResults"))
    ListFulfillmentOptionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListFulfillmentOptionsInput.struct_class = Types::ListFulfillmentOptionsInput

    ListFulfillmentOptionsOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    ListFulfillmentOptionsOutput.add_member(:fulfillment_options, Shapes::ShapeRef.new(shape: FulfillmentOptionsList, required: true, location_name: "fulfillmentOptions"))
    ListFulfillmentOptionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListFulfillmentOptionsOutput.struct_class = Types::ListFulfillmentOptionsOutput

    ListListingAttributesInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    ListListingAttributesInput.add_member(:listing_id, Shapes::ShapeRef.new(shape: ListingId, required: true, location_name: "listingId"))
    ListListingAttributesInput.add_member(:attribute_types, Shapes::ShapeRef.new(shape: ListingAttributeTypeList, required: true, location_name: "attributeTypes"))
    ListListingAttributesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    ListListingAttributesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListListingAttributesInput.struct_class = Types::ListListingAttributesInput

    ListListingAttributesOutput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    ListListingAttributesOutput.add_member(:listing_attributes, Shapes::ShapeRef.new(shape: ListingAttributeResultsList, required: true, location_name: "listingAttributes"))
    ListListingAttributesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListListingAttributesOutput.struct_class = Types::ListListingAttributesOutput

    ListPurchaseOptionsInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    ListPurchaseOptionsInput.add_member(:filters, Shapes::ShapeRef.new(shape: PurchaseOptionFilterList, location_name: "filters"))
    ListPurchaseOptionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListPurchaseOptionsInputMaxResultsInteger, location_name: "maxResults"))
    ListPurchaseOptionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListPurchaseOptionsInput.struct_class = Types::ListPurchaseOptionsInput

    ListPurchaseOptionsOutput.add_member(:purchase_options, Shapes::ShapeRef.new(shape: PurchaseOptionSummaryList, location_name: "purchaseOptions"))
    ListPurchaseOptionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListPurchaseOptionsOutput.struct_class = Types::ListPurchaseOptionsOutput

    ListingAssociatedEntity.add_member(:product, Shapes::ShapeRef.new(shape: ProductInformation, location_name: "product"))
    ListingAssociatedEntity.add_member(:offer, Shapes::ShapeRef.new(shape: OfferInformation, location_name: "offer"))
    ListingAssociatedEntity.struct_class = Types::ListingAssociatedEntity

    ListingAssociatedEntityList.member = Shapes::ShapeRef.new(shape: ListingAssociatedEntity)

    ListingAttributeResults.add_member(:case_study, Shapes::ShapeRef.new(shape: CaseStudy, location_name: "caseStudy"))
    ListingAttributeResults.add_member(:specialization_detail, Shapes::ShapeRef.new(shape: SpecializationDetail, location_name: "specializationDetail"))
    ListingAttributeResults.add_member(:trust_center_source, Shapes::ShapeRef.new(shape: TrustCenterSource, location_name: "trustCenterSource"))
    ListingAttributeResults.add_member(:trust_center_certification, Shapes::ShapeRef.new(shape: TrustCenterCertificationAttribute, location_name: "trustCenterCertification"))
    ListingAttributeResults.add_member(:trust_center_document, Shapes::ShapeRef.new(shape: TrustCenterDocumentAttribute, location_name: "trustCenterDocument"))
    ListingAttributeResults.add_member(:trust_center_control, Shapes::ShapeRef.new(shape: TrustCenterControl, location_name: "trustCenterControl"))
    ListingAttributeResults.add_member(:trust_center_faq, Shapes::ShapeRef.new(shape: TrustCenterFaqAttribute, location_name: "trustCenterFaq"))
    ListingAttributeResults.add_member(:trust_center_update, Shapes::ShapeRef.new(shape: TrustCenterUpdateAttribute, location_name: "trustCenterUpdate"))
    ListingAttributeResults.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ListingAttributeResults.add_member_subclass(:case_study, Types::ListingAttributeResults::CaseStudy)
    ListingAttributeResults.add_member_subclass(:specialization_detail, Types::ListingAttributeResults::SpecializationDetail)
    ListingAttributeResults.add_member_subclass(:trust_center_source, Types::ListingAttributeResults::TrustCenterSource)
    ListingAttributeResults.add_member_subclass(:trust_center_certification, Types::ListingAttributeResults::TrustCenterCertification)
    ListingAttributeResults.add_member_subclass(:trust_center_document, Types::ListingAttributeResults::TrustCenterDocument)
    ListingAttributeResults.add_member_subclass(:trust_center_control, Types::ListingAttributeResults::TrustCenterControl)
    ListingAttributeResults.add_member_subclass(:trust_center_faq, Types::ListingAttributeResults::TrustCenterFaq)
    ListingAttributeResults.add_member_subclass(:trust_center_update, Types::ListingAttributeResults::TrustCenterUpdate)
    ListingAttributeResults.add_member_subclass(:unknown, Types::ListingAttributeResults::Unknown)
    ListingAttributeResults.struct_class = Types::ListingAttributeResults

    ListingAttributeResultsList.member = Shapes::ShapeRef.new(shape: ListingAttributeResults)

    ListingAttributeTypeList.member = Shapes::ShapeRef.new(shape: ListingAttributeType)

    ListingBadge.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    ListingBadge.add_member(:badge_type, Shapes::ShapeRef.new(shape: ListingBadgeType, required: true, location_name: "badgeType"))
    ListingBadge.struct_class = Types::ListingBadge

    ListingBadgeList.member = Shapes::ShapeRef.new(shape: ListingBadge)

    ListingFacet.add_member(:value, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "value"))
    ListingFacet.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    ListingFacet.add_member(:parent, Shapes::ShapeRef.new(shape: NullableString, location_name: "parent"))
    ListingFacet.add_member(:count, Shapes::ShapeRef.new(shape: NonNegativeCount, required: true, location_name: "count"))
    ListingFacet.struct_class = Types::ListingFacet

    ListingFacetList.member = Shapes::ShapeRef.new(shape: ListingFacet)

    ListingSummary.add_member(:listing_id, Shapes::ShapeRef.new(shape: ListingId, required: true, location_name: "listingId"))
    ListingSummary.add_member(:listing_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "listingName"))
    ListingSummary.add_member(:publisher, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "publisher"))
    ListingSummary.add_member(:fulfillment_option_summaries, Shapes::ShapeRef.new(shape: FulfillmentOptionSummaryList, required: true, location_name: "fulfillmentOptionSummaries"))
    ListingSummary.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    ListingSummary.add_member(:short_description, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "shortDescription"))
    ListingSummary.add_member(:logo_thumbnail_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "logoThumbnailUrl"))
    ListingSummary.add_member(:categories, Shapes::ShapeRef.new(shape: CategoryList, required: true, location_name: "categories"))
    ListingSummary.add_member(:badges, Shapes::ShapeRef.new(shape: ListingBadgeList, required: true, location_name: "badges"))
    ListingSummary.add_member(:review_summary, Shapes::ShapeRef.new(shape: ReviewSummary, required: true, location_name: "reviewSummary"))
    ListingSummary.add_member(:pricing_models, Shapes::ShapeRef.new(shape: PricingModelList, required: true, location_name: "pricingModels"))
    ListingSummary.add_member(:pricing_units, Shapes::ShapeRef.new(shape: PricingUnitList, required: true, location_name: "pricingUnits"))
    ListingSummary.add_member(:associated_entities, Shapes::ShapeRef.new(shape: ListingSummaryAssociatedEntityList, required: true, location_name: "associatedEntities"))
    ListingSummary.add_member(:trust_center_summary, Shapes::ShapeRef.new(shape: TrustCenterSummary, location_name: "trustCenterSummary"))
    ListingSummary.add_member(:case_studies_summary, Shapes::ShapeRef.new(shape: CaseStudiesSummary, location_name: "caseStudiesSummary"))
    ListingSummary.add_member(:use_case_summary, Shapes::ShapeRef.new(shape: UseCaseSummary, location_name: "useCaseSummary"))
    ListingSummary.add_member(:seller_engagements, Shapes::ShapeRef.new(shape: SellerEngagementList, location_name: "sellerEngagements"))
    ListingSummary.add_member(:payment_protocols, Shapes::ShapeRef.new(shape: PaymentProtocolList, location_name: "paymentProtocols"))
    ListingSummary.struct_class = Types::ListingSummary

    ListingSummaryAssociatedEntity.add_member(:product, Shapes::ShapeRef.new(shape: ProductInformation, location_name: "product"))
    ListingSummaryAssociatedEntity.struct_class = Types::ListingSummaryAssociatedEntity

    ListingSummaryAssociatedEntityList.member = Shapes::ShapeRef.new(shape: ListingSummaryAssociatedEntity)

    ListingSummaryList.member = Shapes::ShapeRef.new(shape: ListingSummary)

    NetPaymentTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    NetPaymentTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    NetPaymentTerm.add_member(:payment_due_period, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "paymentDuePeriod"))
    NetPaymentTerm.struct_class = Types::NetPaymentTerm

    OfferAssociatedEntity.add_member(:product, Shapes::ShapeRef.new(shape: ProductInformation, required: true, location_name: "product"))
    OfferAssociatedEntity.add_member(:offer_set, Shapes::ShapeRef.new(shape: OfferSetInformation, location_name: "offerSet"))
    OfferAssociatedEntity.struct_class = Types::OfferAssociatedEntity

    OfferAssociatedEntityList.member = Shapes::ShapeRef.new(shape: OfferAssociatedEntity)

    OfferInformation.add_member(:offer_id, Shapes::ShapeRef.new(shape: OfferId, required: true, location_name: "offerId"))
    OfferInformation.add_member(:offer_name, Shapes::ShapeRef.new(shape: NullableString, location_name: "offerName"))
    OfferInformation.add_member(:seller_of_record, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "sellerOfRecord"))
    OfferInformation.struct_class = Types::OfferInformation

    OfferSetAssociatedEntity.add_member(:product, Shapes::ShapeRef.new(shape: ProductInformation, required: true, location_name: "product"))
    OfferSetAssociatedEntity.add_member(:offer, Shapes::ShapeRef.new(shape: OfferInformation, required: true, location_name: "offer"))
    OfferSetAssociatedEntity.struct_class = Types::OfferSetAssociatedEntity

    OfferSetAssociatedEntityList.member = Shapes::ShapeRef.new(shape: OfferSetAssociatedEntity)

    OfferSetInformation.add_member(:offer_set_id, Shapes::ShapeRef.new(shape: OfferSetId, required: true, location_name: "offerSetId"))
    OfferSetInformation.add_member(:seller_of_record, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "sellerOfRecord"))
    OfferSetInformation.struct_class = Types::OfferSetInformation

    OfferTerm.add_member(:byol_pricing_term, Shapes::ShapeRef.new(shape: ByolPricingTerm, location_name: "byolPricingTerm"))
    OfferTerm.add_member(:configurable_upfront_pricing_term, Shapes::ShapeRef.new(shape: ConfigurableUpfrontPricingTerm, location_name: "configurableUpfrontPricingTerm"))
    OfferTerm.add_member(:fixed_upfront_pricing_term, Shapes::ShapeRef.new(shape: FixedUpfrontPricingTerm, location_name: "fixedUpfrontPricingTerm"))
    OfferTerm.add_member(:free_trial_pricing_term, Shapes::ShapeRef.new(shape: FreeTrialPricingTerm, location_name: "freeTrialPricingTerm"))
    OfferTerm.add_member(:legal_term, Shapes::ShapeRef.new(shape: LegalTerm, location_name: "legalTerm"))
    OfferTerm.add_member(:payment_schedule_term, Shapes::ShapeRef.new(shape: PaymentScheduleTerm, location_name: "paymentScheduleTerm"))
    OfferTerm.add_member(:recurring_payment_term, Shapes::ShapeRef.new(shape: RecurringPaymentTerm, location_name: "recurringPaymentTerm"))
    OfferTerm.add_member(:renewal_term, Shapes::ShapeRef.new(shape: RenewalTerm, location_name: "renewalTerm"))
    OfferTerm.add_member(:support_term, Shapes::ShapeRef.new(shape: SupportTerm, location_name: "supportTerm"))
    OfferTerm.add_member(:usage_based_pricing_term, Shapes::ShapeRef.new(shape: UsageBasedPricingTerm, location_name: "usageBasedPricingTerm"))
    OfferTerm.add_member(:validity_term, Shapes::ShapeRef.new(shape: ValidityTerm, location_name: "validityTerm"))
    OfferTerm.add_member(:variable_payment_term, Shapes::ShapeRef.new(shape: VariablePaymentTerm, location_name: "variablePaymentTerm"))
    OfferTerm.add_member(:net_payment_term, Shapes::ShapeRef.new(shape: NetPaymentTerm, location_name: "netPaymentTerm"))
    OfferTerm.add_member(:commitment_term, Shapes::ShapeRef.new(shape: CommitmentTerm, location_name: "commitmentTerm"))
    OfferTerm.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OfferTerm.add_member_subclass(:byol_pricing_term, Types::OfferTerm::ByolPricingTerm)
    OfferTerm.add_member_subclass(:configurable_upfront_pricing_term, Types::OfferTerm::ConfigurableUpfrontPricingTerm)
    OfferTerm.add_member_subclass(:fixed_upfront_pricing_term, Types::OfferTerm::FixedUpfrontPricingTerm)
    OfferTerm.add_member_subclass(:free_trial_pricing_term, Types::OfferTerm::FreeTrialPricingTerm)
    OfferTerm.add_member_subclass(:legal_term, Types::OfferTerm::LegalTerm)
    OfferTerm.add_member_subclass(:payment_schedule_term, Types::OfferTerm::PaymentScheduleTerm)
    OfferTerm.add_member_subclass(:recurring_payment_term, Types::OfferTerm::RecurringPaymentTerm)
    OfferTerm.add_member_subclass(:renewal_term, Types::OfferTerm::RenewalTerm)
    OfferTerm.add_member_subclass(:support_term, Types::OfferTerm::SupportTerm)
    OfferTerm.add_member_subclass(:usage_based_pricing_term, Types::OfferTerm::UsageBasedPricingTerm)
    OfferTerm.add_member_subclass(:validity_term, Types::OfferTerm::ValidityTerm)
    OfferTerm.add_member_subclass(:variable_payment_term, Types::OfferTerm::VariablePaymentTerm)
    OfferTerm.add_member_subclass(:net_payment_term, Types::OfferTerm::NetPaymentTerm)
    OfferTerm.add_member_subclass(:commitment_term, Types::OfferTerm::CommitmentTerm)
    OfferTerm.add_member_subclass(:unknown, Types::OfferTerm::Unknown)
    OfferTerm.struct_class = Types::OfferTerm

    OfferTermsList.member = Shapes::ShapeRef.new(shape: OfferTerm)

    PaymentProtocol.add_member(:payment_protocol_type, Shapes::ShapeRef.new(shape: PaymentProtocolType, required: true, location_name: "paymentProtocolType"))
    PaymentProtocol.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    PaymentProtocol.struct_class = Types::PaymentProtocol

    PaymentProtocolList.member = Shapes::ShapeRef.new(shape: PaymentProtocol)

    PaymentScheduleEntry.add_member(:charge_date_offset, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "chargeDateOffset"))
    PaymentScheduleEntry.add_member(:charge_percentage, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "chargePercentage"))
    PaymentScheduleEntry.add_member(:day_of_month, Shapes::ShapeRef.new(shape: PaymentScheduleEntryDayOfMonthInteger, location_name: "dayOfMonth"))
    PaymentScheduleEntry.struct_class = Types::PaymentScheduleEntry

    PaymentScheduleEntryList.member = Shapes::ShapeRef.new(shape: PaymentScheduleEntry)

    PaymentScheduleTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    PaymentScheduleTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    PaymentScheduleTerm.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    PaymentScheduleTerm.add_member(:schedule, Shapes::ShapeRef.new(shape: ScheduleList, required: true, location_name: "schedule"))
    PaymentScheduleTerm.struct_class = Types::PaymentScheduleTerm

    PaymentScheduleTermTemplate.add_member(:schedule, Shapes::ShapeRef.new(shape: PaymentScheduleEntryList, required: true, location_name: "schedule"))
    PaymentScheduleTermTemplate.struct_class = Types::PaymentScheduleTermTemplate

    PercentageRange.add_member(:minimum_value, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "minimumValue"))
    PercentageRange.add_member(:maximum_value, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "maximumValue"))
    PercentageRange.add_member(:default_value, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "defaultValue"))
    PercentageRange.struct_class = Types::PercentageRange

    PriceIncrease.add_member(:fixed_percentage, Shapes::ShapeRef.new(shape: FixedPercentage, location_name: "fixedPercentage"))
    PriceIncrease.add_member(:percentage_range, Shapes::ShapeRef.new(shape: PercentageRange, location_name: "percentageRange"))
    PriceIncrease.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    PriceIncrease.add_member_subclass(:fixed_percentage, Types::PriceIncrease::FixedPercentage)
    PriceIncrease.add_member_subclass(:percentage_range, Types::PriceIncrease::PercentageRange)
    PriceIncrease.add_member_subclass(:unknown, Types::PriceIncrease::Unknown)
    PriceIncrease.struct_class = Types::PriceIncrease

    PricingModel.add_member(:pricing_model_type, Shapes::ShapeRef.new(shape: PricingModelType, required: true, location_name: "pricingModelType"))
    PricingModel.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    PricingModel.struct_class = Types::PricingModel

    PricingModelList.member = Shapes::ShapeRef.new(shape: PricingModel)

    PricingUnit.add_member(:pricing_unit_type, Shapes::ShapeRef.new(shape: PricingUnitType, required: true, location_name: "pricingUnitType"))
    PricingUnit.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    PricingUnit.struct_class = Types::PricingUnit

    PricingUnitList.member = Shapes::ShapeRef.new(shape: PricingUnit)

    PrincipalOfferTerm.add_member(:discount_pricing_term, Shapes::ShapeRef.new(shape: DiscountPricingTerm, location_name: "discountPricingTerm"))
    PrincipalOfferTerm.add_member(:validity_term, Shapes::ShapeRef.new(shape: ValidityTerm, location_name: "validityTerm"))
    PrincipalOfferTerm.add_member(:legal_term, Shapes::ShapeRef.new(shape: LegalTerm, location_name: "legalTerm"))
    PrincipalOfferTerm.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    PrincipalOfferTerm.add_member_subclass(:discount_pricing_term, Types::PrincipalOfferTerm::DiscountPricingTerm)
    PrincipalOfferTerm.add_member_subclass(:validity_term, Types::PrincipalOfferTerm::ValidityTerm)
    PrincipalOfferTerm.add_member_subclass(:legal_term, Types::PrincipalOfferTerm::LegalTerm)
    PrincipalOfferTerm.add_member_subclass(:unknown, Types::PrincipalOfferTerm::Unknown)
    PrincipalOfferTerm.struct_class = Types::PrincipalOfferTerm

    PrincipalOfferTermsList.member = Shapes::ShapeRef.new(shape: PrincipalOfferTerm)

    ProductInformation.add_member(:product_id, Shapes::ShapeRef.new(shape: ProductId, required: true, location_name: "productId"))
    ProductInformation.add_member(:product_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "productName"))
    ProductInformation.add_member(:manufacturer, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "manufacturer"))
    ProductInformation.struct_class = Types::ProductInformation

    ProductList.member = Shapes::ShapeRef.new(shape: DiscountProduct)

    ProfessionalServicesFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    ProfessionalServicesFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    ProfessionalServicesFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    ProfessionalServicesFulfillmentOption.struct_class = Types::ProfessionalServicesFulfillmentOption

    PromotionalEmbeddedImage.add_member(:title, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "title"))
    PromotionalEmbeddedImage.add_member(:url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "url"))
    PromotionalEmbeddedImage.add_member(:description, Shapes::ShapeRef.new(shape: NullableString, location_name: "description"))
    PromotionalEmbeddedImage.struct_class = Types::PromotionalEmbeddedImage

    PromotionalEmbeddedVideo.add_member(:title, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "title"))
    PromotionalEmbeddedVideo.add_member(:url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "url"))
    PromotionalEmbeddedVideo.add_member(:preview, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "preview"))
    PromotionalEmbeddedVideo.add_member(:thumbnail, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "thumbnail"))
    PromotionalEmbeddedVideo.add_member(:description, Shapes::ShapeRef.new(shape: NullableString, location_name: "description"))
    PromotionalEmbeddedVideo.struct_class = Types::PromotionalEmbeddedVideo

    PromotionalMedia.add_member(:embedded_image, Shapes::ShapeRef.new(shape: PromotionalEmbeddedImage, location_name: "embeddedImage"))
    PromotionalMedia.add_member(:embedded_video, Shapes::ShapeRef.new(shape: PromotionalEmbeddedVideo, location_name: "embeddedVideo"))
    PromotionalMedia.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    PromotionalMedia.add_member_subclass(:embedded_image, Types::PromotionalMedia::EmbeddedImage)
    PromotionalMedia.add_member_subclass(:embedded_video, Types::PromotionalMedia::EmbeddedVideo)
    PromotionalMedia.add_member_subclass(:unknown, Types::PromotionalMedia::Unknown)
    PromotionalMedia.struct_class = Types::PromotionalMedia

    PromotionalMediaList.member = Shapes::ShapeRef.new(shape: PromotionalMedia)

    PurchaseIndicator.add_member(:indicator_type, Shapes::ShapeRef.new(shape: PurchaseIndicatorType, required: true, location_name: "indicatorType"))
    PurchaseIndicator.struct_class = Types::PurchaseIndicator

    PurchaseIndicatorList.member = Shapes::ShapeRef.new(shape: PurchaseIndicator)

    PurchaseOptionAssociatedEntity.add_member(:product, Shapes::ShapeRef.new(shape: ProductInformation, required: true, location_name: "product"))
    PurchaseOptionAssociatedEntity.add_member(:offer, Shapes::ShapeRef.new(shape: OfferInformation, required: true, location_name: "offer"))
    PurchaseOptionAssociatedEntity.add_member(:offer_set, Shapes::ShapeRef.new(shape: OfferSetInformation, location_name: "offerSet"))
    PurchaseOptionAssociatedEntity.struct_class = Types::PurchaseOptionAssociatedEntity

    PurchaseOptionAssociatedEntityList.member = Shapes::ShapeRef.new(shape: PurchaseOptionAssociatedEntity)

    PurchaseOptionBadge.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    PurchaseOptionBadge.add_member(:badge_type, Shapes::ShapeRef.new(shape: PurchaseOptionBadgeType, required: true, location_name: "badgeType"))
    PurchaseOptionBadge.struct_class = Types::PurchaseOptionBadge

    PurchaseOptionBadgeList.member = Shapes::ShapeRef.new(shape: PurchaseOptionBadge)

    PurchaseOptionFilter.add_member(:filter_type, Shapes::ShapeRef.new(shape: PurchaseOptionFilterType, required: true, location_name: "filterType"))
    PurchaseOptionFilter.add_member(:filter_values, Shapes::ShapeRef.new(shape: PurchaseOptionFilterValueList, required: true, location_name: "filterValues"))
    PurchaseOptionFilter.struct_class = Types::PurchaseOptionFilter

    PurchaseOptionFilterList.member = Shapes::ShapeRef.new(shape: PurchaseOptionFilter)

    PurchaseOptionFilterValueList.member = Shapes::ShapeRef.new(shape: PurchaseOptionFilterValue)

    PurchaseOptionSummary.add_member(:purchase_option_id, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "purchaseOptionId"))
    PurchaseOptionSummary.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    PurchaseOptionSummary.add_member(:purchase_option_type, Shapes::ShapeRef.new(shape: PurchaseOptionType, required: true, location_name: "purchaseOptionType"))
    PurchaseOptionSummary.add_member(:purchase_option_name, Shapes::ShapeRef.new(shape: NonEmptyString, location_name: "purchaseOptionName"))
    PurchaseOptionSummary.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    PurchaseOptionSummary.add_member(:expiration_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expirationTime"))
    PurchaseOptionSummary.add_member(:seller_of_record, Shapes::ShapeRef.new(shape: SellerInformation, required: true, location_name: "sellerOfRecord"))
    PurchaseOptionSummary.add_member(:badges, Shapes::ShapeRef.new(shape: PurchaseOptionBadgeList, location_name: "badges"))
    PurchaseOptionSummary.add_member(:associated_entities, Shapes::ShapeRef.new(shape: PurchaseOptionAssociatedEntityList, required: true, location_name: "associatedEntities"))
    PurchaseOptionSummary.struct_class = Types::PurchaseOptionSummary

    PurchaseOptionSummaryList.member = Shapes::ShapeRef.new(shape: PurchaseOptionSummary)

    RateCardItem.add_member(:dimension_key, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "dimensionKey"))
    RateCardItem.add_member(:display_name, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "displayName"))
    RateCardItem.add_member(:description, Shapes::ShapeRef.new(shape: BoundedString, location_name: "description"))
    RateCardItem.add_member(:dimension_labels, Shapes::ShapeRef.new(shape: DimensionLabelList, location_name: "dimensionLabels"))
    RateCardItem.add_member(:unit, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "unit"))
    RateCardItem.add_member(:price, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "price"))
    RateCardItem.add_member(:regional_prices, Shapes::ShapeRef.new(shape: RegionalPriceList, required: true, location_name: "regionalPrices"))
    RateCardItem.struct_class = Types::RateCardItem

    RateCardList.member = Shapes::ShapeRef.new(shape: RateCardItem)

    RecurringPaymentTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    RecurringPaymentTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    RecurringPaymentTerm.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    RecurringPaymentTerm.add_member(:billing_period, Shapes::ShapeRef.new(shape: BillingPeriodType, required: true, location_name: "billingPeriod"))
    RecurringPaymentTerm.add_member(:price, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "price"))
    RecurringPaymentTerm.struct_class = Types::RecurringPaymentTerm

    RegionalPrice.add_member(:region, Shapes::ShapeRef.new(shape: RegionalPriceRegionString, required: true, location_name: "region"))
    RegionalPrice.add_member(:display_name, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "displayName"))
    RegionalPrice.add_member(:price, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "price"))
    RegionalPrice.struct_class = Types::RegionalPrice

    RegionalPriceList.member = Shapes::ShapeRef.new(shape: RegionalPrice)

    RenewalTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    RenewalTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    RenewalTerm.add_member(:max_renewals, Shapes::ShapeRef.new(shape: RenewalTermMaxRenewalsInteger, location_name: "maxRenewals"))
    RenewalTerm.add_member(:lockout_period, Shapes::ShapeRef.new(shape: BoundedString, location_name: "lockoutPeriod"))
    RenewalTerm.add_member(:adjustment_deadline, Shapes::ShapeRef.new(shape: BoundedString, location_name: "adjustmentDeadline"))
    RenewalTerm.add_member(:price_increase, Shapes::ShapeRef.new(shape: PriceIncrease, location_name: "priceIncrease"))
    RenewalTerm.add_member(:term_templates, Shapes::ShapeRef.new(shape: TermTemplateList, location_name: "termTemplates"))
    RenewalTerm.struct_class = Types::RenewalTerm

    Resource.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "resourceType"))
    Resource.add_member(:content_type, Shapes::ShapeRef.new(shape: ResourceContentType, required: true, location_name: "contentType"))
    Resource.add_member(:value, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "value"))
    Resource.add_member(:display_name, Shapes::ShapeRef.new(shape: NullableString, location_name: "displayName"))
    Resource.struct_class = Types::Resource

    ResourceList.member = Shapes::ShapeRef.new(shape: Resource)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessage, location_name: "message"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ReviewSourceSummary.add_member(:source_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "sourceName"))
    ReviewSourceSummary.add_member(:source_id, Shapes::ShapeRef.new(shape: ReviewSourceId, required: true, location_name: "sourceId"))
    ReviewSourceSummary.add_member(:source_url, Shapes::ShapeRef.new(shape: URL, location_name: "sourceUrl"))
    ReviewSourceSummary.add_member(:average_rating, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "averageRating"))
    ReviewSourceSummary.add_member(:total_reviews, Shapes::ShapeRef.new(shape: NonNegativeCount, required: true, location_name: "totalReviews"))
    ReviewSourceSummary.struct_class = Types::ReviewSourceSummary

    ReviewSourceSummaryList.member = Shapes::ShapeRef.new(shape: ReviewSourceSummary)

    ReviewSummary.add_member(:review_source_summaries, Shapes::ShapeRef.new(shape: ReviewSourceSummaryList, required: true, location_name: "reviewSourceSummaries"))
    ReviewSummary.struct_class = Types::ReviewSummary

    RtbModuleFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    RtbModuleFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    RtbModuleFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    RtbModuleFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    RtbModuleFulfillmentOption.add_member(:fulfillment_url, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentUrl"))
    RtbModuleFulfillmentOption.struct_class = Types::RtbModuleFulfillmentOption

    SaasCloudFormationDeploymentTemplate.add_member(:template_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "templateName"))
    SaasCloudFormationDeploymentTemplate.add_member(:description, Shapes::ShapeRef.new(shape: SaasCloudFormationDeploymentTemplateDescriptionString, location_name: "description"))
    SaasCloudFormationDeploymentTemplate.add_member(:default_stack_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "defaultStackName"))
    SaasCloudFormationDeploymentTemplate.add_member(:template_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "templateUrl"))
    SaasCloudFormationDeploymentTemplate.add_member(:iam_policy, Shapes::ShapeRef.new(shape: SaasCloudFormationDeploymentTemplateIamPolicyString, required: true, location_name: "iamPolicy"))
    SaasCloudFormationDeploymentTemplate.struct_class = Types::SaasCloudFormationDeploymentTemplate

    SaasDeploymentTemplate.add_member(:cloud_formation_deployment_template, Shapes::ShapeRef.new(shape: SaasCloudFormationDeploymentTemplate, location_name: "cloudFormationDeploymentTemplate"))
    SaasDeploymentTemplate.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SaasDeploymentTemplate.add_member_subclass(:cloud_formation_deployment_template, Types::SaasDeploymentTemplate::CloudFormationDeploymentTemplate)
    SaasDeploymentTemplate.add_member_subclass(:unknown, Types::SaasDeploymentTemplate::Unknown)
    SaasDeploymentTemplate.struct_class = Types::SaasDeploymentTemplate

    SaasDeploymentTemplateList.member = Shapes::ShapeRef.new(shape: SaasDeploymentTemplate)

    SaasFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    SaasFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    SaasFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    SaasFulfillmentOption.add_member(:fulfillment_url, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentUrl"))
    SaasFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    SaasFulfillmentOption.add_member(:available_from_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "availableFromTime"))
    SaasFulfillmentOption.add_member(:launch_url, Shapes::ShapeRef.new(shape: URL, location_name: "launchUrl"))
    SaasFulfillmentOption.add_member(:quick_launch, Shapes::ShapeRef.new(shape: SaasQuickLaunchStatus, required: true, location_name: "quickLaunch"))
    SaasFulfillmentOption.add_member(:deployment_templates, Shapes::ShapeRef.new(shape: SaasDeploymentTemplateList, required: true, location_name: "deploymentTemplates"))
    SaasFulfillmentOption.struct_class = Types::SaasFulfillmentOption

    SageMakerAlgorithmFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    SageMakerAlgorithmFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    SageMakerAlgorithmFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    SageMakerAlgorithmFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    SageMakerAlgorithmFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    SageMakerAlgorithmFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    SageMakerAlgorithmFulfillmentOption.add_member(:recommendation, Shapes::ShapeRef.new(shape: SageMakerAlgorithmRecommendation, location_name: "recommendation"))
    SageMakerAlgorithmFulfillmentOption.struct_class = Types::SageMakerAlgorithmFulfillmentOption

    SageMakerAlgorithmRecommendation.add_member(:recommended_batch_transform_instance_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "recommendedBatchTransformInstanceType"))
    SageMakerAlgorithmRecommendation.add_member(:recommended_realtime_inference_instance_type, Shapes::ShapeRef.new(shape: String, location_name: "recommendedRealtimeInferenceInstanceType"))
    SageMakerAlgorithmRecommendation.add_member(:recommended_training_instance_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "recommendedTrainingInstanceType"))
    SageMakerAlgorithmRecommendation.struct_class = Types::SageMakerAlgorithmRecommendation

    SageMakerModelContentTypeList.member = Shapes::ShapeRef.new(shape: SageMakerModelContentTypeListMemberString)

    SageMakerModelFulfillmentOption.add_member(:fulfillment_option_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionId"))
    SageMakerModelFulfillmentOption.add_member(:fulfillment_option_type, Shapes::ShapeRef.new(shape: FulfillmentOptionType, required: true, location_name: "fulfillmentOptionType"))
    SageMakerModelFulfillmentOption.add_member(:fulfillment_option_display_name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "fulfillmentOptionDisplayName"))
    SageMakerModelFulfillmentOption.add_member(:fulfillment_option_version, Shapes::ShapeRef.new(shape: String, location_name: "fulfillmentOptionVersion"))
    SageMakerModelFulfillmentOption.add_member(:release_notes, Shapes::ShapeRef.new(shape: String, location_name: "releaseNotes"))
    SageMakerModelFulfillmentOption.add_member(:usage_instructions, Shapes::ShapeRef.new(shape: String, location_name: "usageInstructions"))
    SageMakerModelFulfillmentOption.add_member(:recommendation, Shapes::ShapeRef.new(shape: SageMakerModelRecommendation, location_name: "recommendation"))
    SageMakerModelFulfillmentOption.add_member(:supported_content_types, Shapes::ShapeRef.new(shape: SageMakerModelContentTypeList, location_name: "supportedContentTypes"))
    SageMakerModelFulfillmentOption.add_member(:supported_response_mime_types, Shapes::ShapeRef.new(shape: SageMakerModelResponseMimeTypeList, location_name: "supportedResponseMimeTypes"))
    SageMakerModelFulfillmentOption.struct_class = Types::SageMakerModelFulfillmentOption

    SageMakerModelRecommendation.add_member(:recommended_batch_transform_instance_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "recommendedBatchTransformInstanceType"))
    SageMakerModelRecommendation.add_member(:recommended_realtime_inference_instance_type, Shapes::ShapeRef.new(shape: String, location_name: "recommendedRealtimeInferenceInstanceType"))
    SageMakerModelRecommendation.struct_class = Types::SageMakerModelRecommendation

    SageMakerModelResponseMimeTypeList.member = Shapes::ShapeRef.new(shape: SageMakerModelResponseMimeTypeListMemberString)

    ScheduleItem.add_member(:charge_date, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "chargeDate"))
    ScheduleItem.add_member(:charge_amount, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "chargeAmount"))
    ScheduleItem.struct_class = Types::ScheduleItem

    ScheduleList.member = Shapes::ShapeRef.new(shape: ScheduleItem)

    SearchFacetsInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    SearchFacetsInput.add_member(:search_text, Shapes::ShapeRef.new(shape: SearchText, location_name: "searchText"))
    SearchFacetsInput.add_member(:filters, Shapes::ShapeRef.new(shape: SearchFilterList, location_name: "filters"))
    SearchFacetsInput.add_member(:facet_types, Shapes::ShapeRef.new(shape: FacetTypeList, location_name: "facetTypes"))
    SearchFacetsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchFacetsInput.struct_class = Types::SearchFacetsInput

    SearchFacetsOutput.add_member(:total_results, Shapes::ShapeRef.new(shape: NonNegativeCount, required: true, location_name: "totalResults"))
    SearchFacetsOutput.add_member(:listing_facets, Shapes::ShapeRef.new(shape: TypeToFacetMap, required: true, location_name: "listingFacets"))
    SearchFacetsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchFacetsOutput.struct_class = Types::SearchFacetsOutput

    SearchFilter.add_member(:filter_type, Shapes::ShapeRef.new(shape: SearchFilterType, required: true, location_name: "filterType"))
    SearchFilter.add_member(:filter_values, Shapes::ShapeRef.new(shape: SearchFilterFilterValuesList, required: true, location_name: "filterValues"))
    SearchFilter.struct_class = Types::SearchFilter

    SearchFilterFilterValuesList.member = Shapes::ShapeRef.new(shape: SearchFilterValue)

    SearchFilterList.member = Shapes::ShapeRef.new(shape: SearchFilter)

    SearchListingsInput.add_member(:locale, Shapes::ShapeRef.new(shape: Locale, location_name: "locale"))
    SearchListingsInput.add_member(:search_text, Shapes::ShapeRef.new(shape: SearchText, location_name: "searchText"))
    SearchListingsInput.add_member(:filters, Shapes::ShapeRef.new(shape: SearchFilterList, location_name: "filters"))
    SearchListingsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "maxResults"))
    SearchListingsInput.add_member(:sort_by, Shapes::ShapeRef.new(shape: SearchListingsSortBy, location_name: "sortBy"))
    SearchListingsInput.add_member(:sort_order, Shapes::ShapeRef.new(shape: SearchListingsSortOrder, location_name: "sortOrder"))
    SearchListingsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchListingsInput.struct_class = Types::SearchListingsInput

    SearchListingsOutput.add_member(:total_results, Shapes::ShapeRef.new(shape: NonNegativeCount, required: true, location_name: "totalResults"))
    SearchListingsOutput.add_member(:listing_summaries, Shapes::ShapeRef.new(shape: ListingSummaryList, required: true, location_name: "listingSummaries"))
    SearchListingsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    SearchListingsOutput.struct_class = Types::SearchListingsOutput

    Selector.add_member(:type, Shapes::ShapeRef.new(shape: SelectorType, required: true, location_name: "type"))
    Selector.add_member(:value, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "value"))
    Selector.struct_class = Types::Selector

    SellerComplianceDocument.add_member(:content_type, Shapes::ShapeRef.new(shape: ResourceContentType, required: true, location_name: "contentType"))
    SellerComplianceDocument.add_member(:value, Shapes::ShapeRef.new(shape: SellerComplianceDocumentValueString, required: true, location_name: "value"))
    SellerComplianceDocument.add_member(:display_name, Shapes::ShapeRef.new(shape: SellerComplianceDocumentDisplayNameString, location_name: "displayName"))
    SellerComplianceDocument.add_member(:document_type, Shapes::ShapeRef.new(shape: SellerComplianceDocumentType, required: true, location_name: "documentType"))
    SellerComplianceDocument.struct_class = Types::SellerComplianceDocument

    SellerComplianceDocumentList.member = Shapes::ShapeRef.new(shape: SellerComplianceDocument)

    SellerComplianceDocumentMap.key = Shapes::ShapeRef.new(shape: CountryCode)
    SellerComplianceDocumentMap.value = Shapes::ShapeRef.new(shape: SellerComplianceDocumentList)

    SellerEngagement.add_member(:engagement_type, Shapes::ShapeRef.new(shape: SellerEngagementType, required: true, location_name: "engagementType"))
    SellerEngagement.add_member(:content_type, Shapes::ShapeRef.new(shape: SellerEngagementContentType, required: true, location_name: "contentType"))
    SellerEngagement.add_member(:value, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "value"))
    SellerEngagement.struct_class = Types::SellerEngagement

    SellerEngagementList.member = Shapes::ShapeRef.new(shape: SellerEngagement)

    SellerInformation.add_member(:seller_profile_id, Shapes::ShapeRef.new(shape: SellerProfileId, required: true, location_name: "sellerProfileId"))
    SellerInformation.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    SellerInformation.struct_class = Types::SellerInformation

    Specialization.add_member(:specialization_id, Shapes::ShapeRef.new(shape: SpecializationId, required: true, location_name: "specializationId"))
    Specialization.add_member(:specialization_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "specializationName"))
    Specialization.add_member(:description, Shapes::ShapeRef.new(shape: NonEmptyString, location_name: "description"))
    Specialization.add_member(:specialization_types, Shapes::ShapeRef.new(shape: SpecializationTypeList, required: true, location_name: "specializationTypes"))
    Specialization.add_member(:case_study_ids, Shapes::ShapeRef.new(shape: CaseStudyIdList, location_name: "caseStudyIds"))
    Specialization.struct_class = Types::Specialization

    SpecializationCategory.add_member(:specialization_category_id, Shapes::ShapeRef.new(shape: SpecializationId, required: true, location_name: "specializationCategoryId"))
    SpecializationCategory.add_member(:specialization_category_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "specializationCategoryName"))
    SpecializationCategory.add_member(:parent_specialization_id, Shapes::ShapeRef.new(shape: SpecializationId, required: true, location_name: "parentSpecializationId"))
    SpecializationCategory.struct_class = Types::SpecializationCategory

    SpecializationDetail.add_member(:specialization, Shapes::ShapeRef.new(shape: Specialization, location_name: "specialization"))
    SpecializationDetail.add_member(:specialization_category, Shapes::ShapeRef.new(shape: SpecializationCategory, location_name: "specializationCategory"))
    SpecializationDetail.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SpecializationDetail.add_member_subclass(:specialization, Types::SpecializationDetail::Specialization)
    SpecializationDetail.add_member_subclass(:specialization_category, Types::SpecializationDetail::SpecializationCategory)
    SpecializationDetail.add_member_subclass(:unknown, Types::SpecializationDetail::Unknown)
    SpecializationDetail.struct_class = Types::SpecializationDetail

    SpecializationTypeDetail.add_member(:specialization_type, Shapes::ShapeRef.new(shape: SpecializationType, required: true, location_name: "specializationType"))
    SpecializationTypeDetail.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    SpecializationTypeDetail.struct_class = Types::SpecializationTypeDetail

    SpecializationTypeList.member = Shapes::ShapeRef.new(shape: SpecializationTypeDetail)

    SupportTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    SupportTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    SupportTerm.add_member(:refund_policy, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "refundPolicy"))
    SupportTerm.struct_class = Types::SupportTerm

    TermTemplate.add_member(:payment_schedule_term_template, Shapes::ShapeRef.new(shape: PaymentScheduleTermTemplate, location_name: "paymentScheduleTermTemplate"))
    TermTemplate.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TermTemplate.add_member_subclass(:payment_schedule_term_template, Types::TermTemplate::PaymentScheduleTermTemplate)
    TermTemplate.add_member_subclass(:unknown, Types::TermTemplate::Unknown)
    TermTemplate.struct_class = Types::TermTemplate

    TermTemplateList.member = Shapes::ShapeRef.new(shape: TermTemplate)

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessage, location_name: "message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TrustCenterCertificationAttribute.add_member(:certification_type, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "certificationType"))
    TrustCenterCertificationAttribute.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    TrustCenterCertificationAttribute.add_member(:logo_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "logoUrl"))
    TrustCenterCertificationAttribute.struct_class = Types::TrustCenterCertificationAttribute

    TrustCenterCertificationSummary.add_member(:certification_type, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "certificationType"))
    TrustCenterCertificationSummary.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    TrustCenterCertificationSummary.add_member(:logo_url, Shapes::ShapeRef.new(shape: URL, required: true, location_name: "logoUrl"))
    TrustCenterCertificationSummary.struct_class = Types::TrustCenterCertificationSummary

    TrustCenterCertificationSummaryList.member = Shapes::ShapeRef.new(shape: TrustCenterCertificationSummary)

    TrustCenterControl.add_member(:name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "name"))
    TrustCenterControl.add_member(:description, Shapes::ShapeRef.new(shape: TrustCenterControlDescriptionString, location_name: "description"))
    TrustCenterControl.add_member(:domains, Shapes::ShapeRef.new(shape: TrustCenterControlDomainList, required: true, location_name: "domains"))
    TrustCenterControl.struct_class = Types::TrustCenterControl

    TrustCenterControlDomainList.member = Shapes::ShapeRef.new(shape: TrustCenterControlDomain)

    TrustCenterDocumentAttribute.add_member(:content_type, Shapes::ShapeRef.new(shape: ResourceContentType, required: true, location_name: "contentType"))
    TrustCenterDocumentAttribute.add_member(:value, Shapes::ShapeRef.new(shape: TrustCenterDocumentAttributeValueString, required: true, location_name: "value"))
    TrustCenterDocumentAttribute.add_member(:display_name, Shapes::ShapeRef.new(shape: TrustCenterDocumentAttributeDisplayNameString, location_name: "displayName"))
    TrustCenterDocumentAttribute.add_member(:subject_area, Shapes::ShapeRef.new(shape: NonEmptyString, location_name: "subjectArea"))
    TrustCenterDocumentAttribute.add_member(:access_type, Shapes::ShapeRef.new(shape: TrustCenterDocumentAccessType, required: true, location_name: "accessType"))
    TrustCenterDocumentAttribute.struct_class = Types::TrustCenterDocumentAttribute

    TrustCenterFaqAttribute.add_member(:question, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "question"))
    TrustCenterFaqAttribute.add_member(:answer, Shapes::ShapeRef.new(shape: TrustCenterFaqAttributeAnswerString, required: true, location_name: "answer"))
    TrustCenterFaqAttribute.add_member(:subject_area, Shapes::ShapeRef.new(shape: NonEmptyString, location_name: "subjectArea"))
    TrustCenterFaqAttribute.struct_class = Types::TrustCenterFaqAttribute

    TrustCenterSource.add_member(:content_type, Shapes::ShapeRef.new(shape: ResourceContentType, required: true, location_name: "contentType"))
    TrustCenterSource.add_member(:value, Shapes::ShapeRef.new(shape: TrustCenterSourceValueString, required: true, location_name: "value"))
    TrustCenterSource.add_member(:display_name, Shapes::ShapeRef.new(shape: TrustCenterSourceDisplayNameString, location_name: "displayName"))
    TrustCenterSource.add_member(:provider, Shapes::ShapeRef.new(shape: TrustCenterProvider, required: true, location_name: "provider"))
    TrustCenterSource.struct_class = Types::TrustCenterSource

    TrustCenterSourceSummary.add_member(:content_type, Shapes::ShapeRef.new(shape: ResourceContentType, required: true, location_name: "contentType"))
    TrustCenterSourceSummary.add_member(:value, Shapes::ShapeRef.new(shape: TrustCenterSourceSummaryValueString, required: true, location_name: "value"))
    TrustCenterSourceSummary.add_member(:display_name, Shapes::ShapeRef.new(shape: TrustCenterSourceSummaryDisplayNameString, location_name: "displayName"))
    TrustCenterSourceSummary.add_member(:provider, Shapes::ShapeRef.new(shape: TrustCenterProvider, required: true, location_name: "provider"))
    TrustCenterSourceSummary.struct_class = Types::TrustCenterSourceSummary

    TrustCenterSourceSummaryList.member = Shapes::ShapeRef.new(shape: TrustCenterSourceSummary)

    TrustCenterSummary.add_member(:source_summaries, Shapes::ShapeRef.new(shape: TrustCenterSourceSummaryList, required: true, location_name: "sourceSummaries"))
    TrustCenterSummary.add_member(:certification_summaries, Shapes::ShapeRef.new(shape: TrustCenterCertificationSummaryList, required: true, location_name: "certificationSummaries"))
    TrustCenterSummary.add_member(:total_certification_count, Shapes::ShapeRef.new(shape: NonNegativeCount, required: true, location_name: "totalCertificationCount"))
    TrustCenterSummary.struct_class = Types::TrustCenterSummary

    TrustCenterUpdateAttribute.add_member(:title, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "title"))
    TrustCenterUpdateAttribute.add_member(:description, Shapes::ShapeRef.new(shape: TrustCenterUpdateAttributeDescriptionString, required: true, location_name: "description"))
    TrustCenterUpdateAttribute.add_member(:published_time, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "publishedTime"))
    TrustCenterUpdateAttribute.struct_class = Types::TrustCenterUpdateAttribute

    TypeToFacetMap.key = Shapes::ShapeRef.new(shape: SearchFacetType)
    TypeToFacetMap.value = Shapes::ShapeRef.new(shape: ListingFacetList)

    UsageBasedPricingTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    UsageBasedPricingTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    UsageBasedPricingTerm.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    UsageBasedPricingTerm.add_member(:rate_cards, Shapes::ShapeRef.new(shape: UsageBasedRateCardList, required: true, location_name: "rateCards"))
    UsageBasedPricingTerm.struct_class = Types::UsageBasedPricingTerm

    UsageBasedRateCardItem.add_member(:rate_card, Shapes::ShapeRef.new(shape: RateCardList, required: true, location_name: "rateCard"))
    UsageBasedRateCardItem.struct_class = Types::UsageBasedRateCardItem

    UsageBasedRateCardList.member = Shapes::ShapeRef.new(shape: UsageBasedRateCardItem)

    UseCase.add_member(:description, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "description"))
    UseCase.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    UseCase.add_member(:value, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "value"))
    UseCase.struct_class = Types::UseCase

    UseCaseEntry.add_member(:use_case, Shapes::ShapeRef.new(shape: UseCase, required: true, location_name: "useCase"))
    UseCaseEntry.struct_class = Types::UseCaseEntry

    UseCaseInformation.add_member(:display_name, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "displayName"))
    UseCaseInformation.add_member(:value, Shapes::ShapeRef.new(shape: NonEmptyString, required: true, location_name: "value"))
    UseCaseInformation.struct_class = Types::UseCaseInformation

    UseCaseList.member = Shapes::ShapeRef.new(shape: UseCaseEntry)

    UseCaseSummary.add_member(:use_cases, Shapes::ShapeRef.new(shape: UseCaseSummaryList, required: true, location_name: "useCases"))
    UseCaseSummary.struct_class = Types::UseCaseSummary

    UseCaseSummaryEntry.add_member(:use_case, Shapes::ShapeRef.new(shape: UseCaseInformation, required: true, location_name: "useCase"))
    UseCaseSummaryEntry.struct_class = Types::UseCaseSummaryEntry

    UseCaseSummaryList.member = Shapes::ShapeRef.new(shape: UseCaseSummaryEntry)

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: ExceptionMessage, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, location_name: "reason"))
    ValidationException.struct_class = Types::ValidationException

    ValidityTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    ValidityTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    ValidityTerm.add_member(:agreement_duration, Shapes::ShapeRef.new(shape: BoundedString, location_name: "agreementDuration"))
    ValidityTerm.add_member(:agreement_end_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "agreementEndDate"))
    ValidityTerm.add_member(:agreement_start_date, Shapes::ShapeRef.new(shape: Timestamp, location_name: "agreementStartDate"))
    ValidityTerm.struct_class = Types::ValidityTerm

    VariablePaymentRequestApprovalStrategyList.member = Shapes::ShapeRef.new(shape: VariablePaymentRequestApprovalStrategy)

    VariablePaymentTerm.add_member(:id, Shapes::ShapeRef.new(shape: TermId, required: true, location_name: "id"))
    VariablePaymentTerm.add_member(:type, Shapes::ShapeRef.new(shape: TermType, required: true, location_name: "type"))
    VariablePaymentTerm.add_member(:currency_code, Shapes::ShapeRef.new(shape: CurrencyCode, required: true, location_name: "currencyCode"))
    VariablePaymentTerm.add_member(:max_total_charge_amount, Shapes::ShapeRef.new(shape: BoundedString, required: true, location_name: "maxTotalChargeAmount"))
    VariablePaymentTerm.add_member(:payment_request_approval_strategies, Shapes::ShapeRef.new(shape: VariablePaymentRequestApprovalStrategyList, required: true, location_name: "paymentRequestApprovalStrategies"))
    VariablePaymentTerm.struct_class = Types::VariablePaymentTerm


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-02-05"

      api.metadata = {
        "apiVersion" => "2026-02-05",
        "auth" => ["aws.auth#sigv4", "aws.auth#sigv4a"],
        "endpointPrefix" => "discovery-marketplace",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceAbbreviation" => "Marketplace Discovery",
        "serviceFullName" => "AWS Marketplace Discovery",
        "serviceId" => "Marketplace Discovery",
        "signatureVersion" => "v4",
        "signingName" => "aws-marketplace",
        "uid" => "marketplace-discovery-2026-02-05",
      }

      api.add_operation(:batch_get_offer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetOffer"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/batchGetOffer"
        o.input = Shapes::ShapeRef.new(shape: BatchGetOfferInput)
        o.output = Shapes::ShapeRef.new(shape: BatchGetOfferOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:batch_get_product, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchGetProduct"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/batchGetProduct"
        o.input = Shapes::ShapeRef.new(shape: BatchGetProductInput)
        o.output = Shapes::ShapeRef.new(shape: BatchGetProductOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_listing, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetListing"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/getListing"
        o.input = Shapes::ShapeRef.new(shape: GetListingInput)
        o.output = Shapes::ShapeRef.new(shape: GetListingOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_offer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOffer"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/getOffer"
        o.input = Shapes::ShapeRef.new(shape: GetOfferInput)
        o.output = Shapes::ShapeRef.new(shape: GetOfferOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_offer_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOfferSet"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/getOfferSet"
        o.input = Shapes::ShapeRef.new(shape: GetOfferSetInput)
        o.output = Shapes::ShapeRef.new(shape: GetOfferSetOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_offer_terms, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOfferTerms"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/getOfferTerms"
        o.input = Shapes::ShapeRef.new(shape: GetOfferTermsInput)
        o.output = Shapes::ShapeRef.new(shape: GetOfferTermsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_principal_offer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPrincipalOffer"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/getPrincipalOffer"
        o.input = Shapes::ShapeRef.new(shape: GetPrincipalOfferInput)
        o.output = Shapes::ShapeRef.new(shape: GetPrincipalOfferOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_principal_offer_terms, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPrincipalOfferTerms"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/getPrincipalOfferTerms"
        o.input = Shapes::ShapeRef.new(shape: GetPrincipalOfferTermsInput)
        o.output = Shapes::ShapeRef.new(shape: GetPrincipalOfferTermsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_product, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetProduct"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/getProduct"
        o.input = Shapes::ShapeRef.new(shape: GetProductInput)
        o.output = Shapes::ShapeRef.new(shape: GetProductOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:list_fulfillment_options, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListFulfillmentOptions"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/listFulfillmentOptions"
        o.input = Shapes::ShapeRef.new(shape: ListFulfillmentOptionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListFulfillmentOptionsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_listing_attributes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListListingAttributes"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/listListingAttributes"
        o.input = Shapes::ShapeRef.new(shape: ListListingAttributesInput)
        o.output = Shapes::ShapeRef.new(shape: ListListingAttributesOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_purchase_options, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPurchaseOptions"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/listPurchaseOptions"
        o.input = Shapes::ShapeRef.new(shape: ListPurchaseOptionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListPurchaseOptionsOutput)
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

      api.add_operation(:search_facets, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchFacets"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/searchFacets"
        o.input = Shapes::ShapeRef.new(shape: SearchFacetsInput)
        o.output = Shapes::ShapeRef.new(shape: SearchFacetsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:search_listings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SearchListings"
        o.http_method = "POST"
        o.http_request_uri = "/2026-02-05/searchListings"
        o.input = Shapes::ShapeRef.new(shape: SearchListingsInput)
        o.output = Shapes::ShapeRef.new(shape: SearchListingsOutput)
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
    end

  end
end
