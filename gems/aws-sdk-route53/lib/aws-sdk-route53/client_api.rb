# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::Route53
  # @api private
  module ClientApi

    include Seahorse::Model

    ARN = Shapes::StringShape.new(name: 'ARN')
    AWSAccountID = Shapes::StringShape.new(name: 'AWSAccountID')
    AWSRegion = Shapes::StringShape.new(name: 'AWSRegion')
    AZAffinity = Shapes::StructureShape.new(name: 'AZAffinity')
    AZAffinityLocationId = Shapes::StringShape.new(name: 'AZAffinityLocationId')
    AZAffinityLocationType = Shapes::StringShape.new(name: 'AZAffinityLocationType')
    AcceleratedRecoveryEnabled = Shapes::BooleanShape.new(name: 'AcceleratedRecoveryEnabled')
    AcceleratedRecoveryStatus = Shapes::StringShape.new(name: 'AcceleratedRecoveryStatus')
    AccountLimit = Shapes::StructureShape.new(name: 'AccountLimit')
    AccountLimitType = Shapes::StringShape.new(name: 'AccountLimitType')
    ActivateKeySigningKeyRequest = Shapes::StructureShape.new(name: 'ActivateKeySigningKeyRequest')
    ActivateKeySigningKeyResponse = Shapes::StructureShape.new(name: 'ActivateKeySigningKeyResponse')
    AlarmIdentifier = Shapes::StructureShape.new(name: 'AlarmIdentifier')
    AlarmName = Shapes::StringShape.new(name: 'AlarmName')
    AliasHealthEnabled = Shapes::BooleanShape.new(name: 'AliasHealthEnabled')
    AliasTarget = Shapes::StructureShape.new(name: 'AliasTarget')
    AssociateVPCComment = Shapes::StringShape.new(name: 'AssociateVPCComment')
    AssociateVPCWithHostedZoneRequest = Shapes::StructureShape.new(name: 'AssociateVPCWithHostedZoneRequest')
    AssociateVPCWithHostedZoneResponse = Shapes::StructureShape.new(name: 'AssociateVPCWithHostedZoneResponse')
    AvailabilityZoneId = Shapes::StringShape.new(name: 'AvailabilityZoneId')
    Bias = Shapes::IntegerShape.new(name: 'Bias')
    Change = Shapes::StructureShape.new(name: 'Change')
    ChangeAction = Shapes::StringShape.new(name: 'ChangeAction')
    ChangeBatch = Shapes::StructureShape.new(name: 'ChangeBatch')
    ChangeBatchSummaries = Shapes::ListShape.new(name: 'ChangeBatchSummaries')
    ChangeBatchSummary = Shapes::StructureShape.new(name: 'ChangeBatchSummary')
    ChangeCidrCollectionRequest = Shapes::StructureShape.new(name: 'ChangeCidrCollectionRequest')
    ChangeCidrCollectionResponse = Shapes::StructureShape.new(name: 'ChangeCidrCollectionResponse')
    ChangeCount = Shapes::IntegerShape.new(name: 'ChangeCount')
    ChangeGuardrail = Shapes::StructureShape.new(name: 'ChangeGuardrail')
    ChangeGuardrailName = Shapes::StringShape.new(name: 'ChangeGuardrailName')
    ChangeGuardrailStatus = Shapes::StringShape.new(name: 'ChangeGuardrailStatus')
    ChangeGuardrails = Shapes::ListShape.new(name: 'ChangeGuardrails')
    ChangeHistoryFeature = Shapes::StructureShape.new(name: 'ChangeHistoryFeature')
    ChangeHistoryOperation = Shapes::StringShape.new(name: 'ChangeHistoryOperation')
    ChangeHistorySortOrder = Shapes::StringShape.new(name: 'ChangeHistorySortOrder')
    ChangeHistoryTimeBound = Shapes::StringShape.new(name: 'ChangeHistoryTimeBound')
    ChangeId = Shapes::StringShape.new(name: 'ChangeId')
    ChangeInfo = Shapes::StructureShape.new(name: 'ChangeInfo')
    ChangeRequestId = Shapes::StringShape.new(name: 'ChangeRequestId')
    ChangeResourceRecordSetsRequest = Shapes::StructureShape.new(name: 'ChangeResourceRecordSetsRequest')
    ChangeResourceRecordSetsResponse = Shapes::StructureShape.new(name: 'ChangeResourceRecordSetsResponse')
    ChangeStatus = Shapes::StringShape.new(name: 'ChangeStatus')
    ChangeSubmitter = Shapes::StringShape.new(name: 'ChangeSubmitter')
    ChangeTagsForResourceRequest = Shapes::StructureShape.new(name: 'ChangeTagsForResourceRequest')
    ChangeTagsForResourceResponse = Shapes::StructureShape.new(name: 'ChangeTagsForResourceResponse')
    Changes = Shapes::ListShape.new(name: 'Changes')
    CheckerIpRanges = Shapes::ListShape.new(name: 'CheckerIpRanges')
    ChildHealthCheckList = Shapes::ListShape.new(name: 'ChildHealthCheckList')
    Cidr = Shapes::StringShape.new(name: 'Cidr')
    CidrBlockInUseException = Shapes::StructureShape.new(name: 'CidrBlockInUseException')
    CidrBlockSummaries = Shapes::ListShape.new(name: 'CidrBlockSummaries')
    CidrBlockSummary = Shapes::StructureShape.new(name: 'CidrBlockSummary')
    CidrCollection = Shapes::StructureShape.new(name: 'CidrCollection')
    CidrCollectionAlreadyExistsException = Shapes::StructureShape.new(name: 'CidrCollectionAlreadyExistsException')
    CidrCollectionChange = Shapes::StructureShape.new(name: 'CidrCollectionChange')
    CidrCollectionChangeAction = Shapes::StringShape.new(name: 'CidrCollectionChangeAction')
    CidrCollectionChanges = Shapes::ListShape.new(name: 'CidrCollectionChanges')
    CidrCollectionInUseException = Shapes::StructureShape.new(name: 'CidrCollectionInUseException')
    CidrCollectionVersionMismatchException = Shapes::StructureShape.new(name: 'CidrCollectionVersionMismatchException')
    CidrList = Shapes::ListShape.new(name: 'CidrList')
    CidrLocationNameDefaultAllowed = Shapes::StringShape.new(name: 'CidrLocationNameDefaultAllowed')
    CidrLocationNameDefaultNotAllowed = Shapes::StringShape.new(name: 'CidrLocationNameDefaultNotAllowed')
    CidrNonce = Shapes::StringShape.new(name: 'CidrNonce')
    CidrRoutingConfig = Shapes::StructureShape.new(name: 'CidrRoutingConfig')
    CloudWatchAlarmConfiguration = Shapes::StructureShape.new(name: 'CloudWatchAlarmConfiguration')
    CloudWatchLogsLogGroupArn = Shapes::StringShape.new(name: 'CloudWatchLogsLogGroupArn')
    CloudWatchRegion = Shapes::StringShape.new(name: 'CloudWatchRegion')
    CollectionName = Shapes::StringShape.new(name: 'CollectionName')
    CollectionSummaries = Shapes::ListShape.new(name: 'CollectionSummaries')
    CollectionSummary = Shapes::StructureShape.new(name: 'CollectionSummary')
    CollectionVersion = Shapes::IntegerShape.new(name: 'CollectionVersion')
    ComparisonOperator = Shapes::StringShape.new(name: 'ComparisonOperator')
    ConcurrentModification = Shapes::StructureShape.new(name: 'ConcurrentModification')
    ConflictingDomainExists = Shapes::StructureShape.new(name: 'ConflictingDomainExists')
    ConflictingTypes = Shapes::StructureShape.new(name: 'ConflictingTypes')
    Coordinates = Shapes::StructureShape.new(name: 'Coordinates')
    CreateCidrCollectionRequest = Shapes::StructureShape.new(name: 'CreateCidrCollectionRequest')
    CreateCidrCollectionResponse = Shapes::StructureShape.new(name: 'CreateCidrCollectionResponse')
    CreateHealthCheckRequest = Shapes::StructureShape.new(name: 'CreateHealthCheckRequest')
    CreateHealthCheckResponse = Shapes::StructureShape.new(name: 'CreateHealthCheckResponse')
    CreateHealthCheckSourceRequest = Shapes::StructureShape.new(name: 'CreateHealthCheckSourceRequest')
    CreateHealthCheckSourceResponse = Shapes::StructureShape.new(name: 'CreateHealthCheckSourceResponse')
    CreateHostedZoneRequest = Shapes::StructureShape.new(name: 'CreateHostedZoneRequest')
    CreateHostedZoneResponse = Shapes::StructureShape.new(name: 'CreateHostedZoneResponse')
    CreateKeySigningKeyRequest = Shapes::StructureShape.new(name: 'CreateKeySigningKeyRequest')
    CreateKeySigningKeyResponse = Shapes::StructureShape.new(name: 'CreateKeySigningKeyResponse')
    CreateQueryLoggingConfigRequest = Shapes::StructureShape.new(name: 'CreateQueryLoggingConfigRequest')
    CreateQueryLoggingConfigResponse = Shapes::StructureShape.new(name: 'CreateQueryLoggingConfigResponse')
    CreateResourceRecordSetProtectionsRequest = Shapes::StructureShape.new(name: 'CreateResourceRecordSetProtectionsRequest')
    CreateResourceRecordSetProtectionsResponse = Shapes::StructureShape.new(name: 'CreateResourceRecordSetProtectionsResponse')
    CreateReusableDelegationSetRequest = Shapes::StructureShape.new(name: 'CreateReusableDelegationSetRequest')
    CreateReusableDelegationSetResponse = Shapes::StructureShape.new(name: 'CreateReusableDelegationSetResponse')
    CreateTrafficPolicyInstanceRequest = Shapes::StructureShape.new(name: 'CreateTrafficPolicyInstanceRequest')
    CreateTrafficPolicyInstanceResponse = Shapes::StructureShape.new(name: 'CreateTrafficPolicyInstanceResponse')
    CreateTrafficPolicyRequest = Shapes::StructureShape.new(name: 'CreateTrafficPolicyRequest')
    CreateTrafficPolicyResponse = Shapes::StructureShape.new(name: 'CreateTrafficPolicyResponse')
    CreateTrafficPolicyVersionRequest = Shapes::StructureShape.new(name: 'CreateTrafficPolicyVersionRequest')
    CreateTrafficPolicyVersionResponse = Shapes::StructureShape.new(name: 'CreateTrafficPolicyVersionResponse')
    CreateVPCAssociationAuthorizationRequest = Shapes::StructureShape.new(name: 'CreateVPCAssociationAuthorizationRequest')
    CreateVPCAssociationAuthorizationResponse = Shapes::StructureShape.new(name: 'CreateVPCAssociationAuthorizationResponse')
    DNSName = Shapes::StringShape.new(name: 'DNSName')
    DNSRCode = Shapes::StringShape.new(name: 'DNSRCode')
    DNSSECNotFound = Shapes::StructureShape.new(name: 'DNSSECNotFound')
    DNSSECStatus = Shapes::StructureShape.new(name: 'DNSSECStatus')
    DeactivateKeySigningKeyRequest = Shapes::StructureShape.new(name: 'DeactivateKeySigningKeyRequest')
    DeactivateKeySigningKeyResponse = Shapes::StructureShape.new(name: 'DeactivateKeySigningKeyResponse')
    DelegationSet = Shapes::StructureShape.new(name: 'DelegationSet')
    DelegationSetAlreadyCreated = Shapes::StructureShape.new(name: 'DelegationSetAlreadyCreated')
    DelegationSetAlreadyReusable = Shapes::StructureShape.new(name: 'DelegationSetAlreadyReusable')
    DelegationSetInUse = Shapes::StructureShape.new(name: 'DelegationSetInUse')
    DelegationSetNameServers = Shapes::ListShape.new(name: 'DelegationSetNameServers')
    DelegationSetNotAvailable = Shapes::StructureShape.new(name: 'DelegationSetNotAvailable')
    DelegationSetNotReusable = Shapes::StructureShape.new(name: 'DelegationSetNotReusable')
    DelegationSets = Shapes::ListShape.new(name: 'DelegationSets')
    DeleteCidrCollectionRequest = Shapes::StructureShape.new(name: 'DeleteCidrCollectionRequest')
    DeleteCidrCollectionResponse = Shapes::StructureShape.new(name: 'DeleteCidrCollectionResponse')
    DeleteHealthCheckRequest = Shapes::StructureShape.new(name: 'DeleteHealthCheckRequest')
    DeleteHealthCheckResponse = Shapes::StructureShape.new(name: 'DeleteHealthCheckResponse')
    DeleteHealthCheckSourceRequest = Shapes::StructureShape.new(name: 'DeleteHealthCheckSourceRequest')
    DeleteHealthCheckSourceResponse = Shapes::StructureShape.new(name: 'DeleteHealthCheckSourceResponse')
    DeleteHostedZoneRequest = Shapes::StructureShape.new(name: 'DeleteHostedZoneRequest')
    DeleteHostedZoneResponse = Shapes::StructureShape.new(name: 'DeleteHostedZoneResponse')
    DeleteKeySigningKeyRequest = Shapes::StructureShape.new(name: 'DeleteKeySigningKeyRequest')
    DeleteKeySigningKeyResponse = Shapes::StructureShape.new(name: 'DeleteKeySigningKeyResponse')
    DeleteQueryLoggingConfigRequest = Shapes::StructureShape.new(name: 'DeleteQueryLoggingConfigRequest')
    DeleteQueryLoggingConfigResponse = Shapes::StructureShape.new(name: 'DeleteQueryLoggingConfigResponse')
    DeleteResourceRecordSetProtectionsRequest = Shapes::StructureShape.new(name: 'DeleteResourceRecordSetProtectionsRequest')
    DeleteResourceRecordSetProtectionsResponse = Shapes::StructureShape.new(name: 'DeleteResourceRecordSetProtectionsResponse')
    DeleteReusableDelegationSetRequest = Shapes::StructureShape.new(name: 'DeleteReusableDelegationSetRequest')
    DeleteReusableDelegationSetResponse = Shapes::StructureShape.new(name: 'DeleteReusableDelegationSetResponse')
    DeleteTrafficPolicyInstanceRequest = Shapes::StructureShape.new(name: 'DeleteTrafficPolicyInstanceRequest')
    DeleteTrafficPolicyInstanceResponse = Shapes::StructureShape.new(name: 'DeleteTrafficPolicyInstanceResponse')
    DeleteTrafficPolicyRequest = Shapes::StructureShape.new(name: 'DeleteTrafficPolicyRequest')
    DeleteTrafficPolicyResponse = Shapes::StructureShape.new(name: 'DeleteTrafficPolicyResponse')
    DeleteVPCAssociationAuthorizationRequest = Shapes::StructureShape.new(name: 'DeleteVPCAssociationAuthorizationRequest')
    DeleteVPCAssociationAuthorizationResponse = Shapes::StructureShape.new(name: 'DeleteVPCAssociationAuthorizationResponse')
    Dimension = Shapes::StructureShape.new(name: 'Dimension')
    DimensionField = Shapes::StringShape.new(name: 'DimensionField')
    DimensionList = Shapes::ListShape.new(name: 'DimensionList')
    DisableHostedZoneDNSSECRequest = Shapes::StructureShape.new(name: 'DisableHostedZoneDNSSECRequest')
    DisableHostedZoneDNSSECResponse = Shapes::StructureShape.new(name: 'DisableHostedZoneDNSSECResponse')
    Disabled = Shapes::BooleanShape.new(name: 'Disabled')
    DisassociateVPCComment = Shapes::StringShape.new(name: 'DisassociateVPCComment')
    DisassociateVPCFromHostedZoneRequest = Shapes::StructureShape.new(name: 'DisassociateVPCFromHostedZoneRequest')
    DisassociateVPCFromHostedZoneResponse = Shapes::StructureShape.new(name: 'DisassociateVPCFromHostedZoneResponse')
    DryRun = Shapes::BooleanShape.new(name: 'DryRun')
    EnableHostedZoneDNSSECRequest = Shapes::StructureShape.new(name: 'EnableHostedZoneDNSSECRequest')
    EnableHostedZoneDNSSECResponse = Shapes::StructureShape.new(name: 'EnableHostedZoneDNSSECResponse')
    EnableSNI = Shapes::BooleanShape.new(name: 'EnableSNI')
    EndpointType = Shapes::StringShape.new(name: 'EndpointType')
    ErrorMessage = Shapes::StringShape.new(name: 'ErrorMessage')
    ErrorMessages = Shapes::ListShape.new(name: 'ErrorMessages')
    EvaluationPeriods = Shapes::IntegerShape.new(name: 'EvaluationPeriods')
    FailureReason = Shapes::StringShape.new(name: 'FailureReason')
    FailureThreshold = Shapes::IntegerShape.new(name: 'FailureThreshold')
    FeatureEnablement = Shapes::StringShape.new(name: 'FeatureEnablement')
    FeatureNotEnabled = Shapes::StructureShape.new(name: 'FeatureNotEnabled')
    FeatureStatus = Shapes::StringShape.new(name: 'FeatureStatus')
    FullyQualifiedDomainName = Shapes::StringShape.new(name: 'FullyQualifiedDomainName')
    GeoLocation = Shapes::StructureShape.new(name: 'GeoLocation')
    GeoLocationContinentCode = Shapes::StringShape.new(name: 'GeoLocationContinentCode')
    GeoLocationContinentName = Shapes::StringShape.new(name: 'GeoLocationContinentName')
    GeoLocationCountryCode = Shapes::StringShape.new(name: 'GeoLocationCountryCode')
    GeoLocationCountryName = Shapes::StringShape.new(name: 'GeoLocationCountryName')
    GeoLocationDetails = Shapes::StructureShape.new(name: 'GeoLocationDetails')
    GeoLocationDetailsList = Shapes::ListShape.new(name: 'GeoLocationDetailsList')
    GeoLocationSubdivisionCode = Shapes::StringShape.new(name: 'GeoLocationSubdivisionCode')
    GeoLocationSubdivisionName = Shapes::StringShape.new(name: 'GeoLocationSubdivisionName')
    GeoProximityLocation = Shapes::StructureShape.new(name: 'GeoProximityLocation')
    GetAccountLimitRequest = Shapes::StructureShape.new(name: 'GetAccountLimitRequest')
    GetAccountLimitResponse = Shapes::StructureShape.new(name: 'GetAccountLimitResponse')
    GetChangeRequest = Shapes::StructureShape.new(name: 'GetChangeRequest')
    GetChangeResponse = Shapes::StructureShape.new(name: 'GetChangeResponse')
    GetCheckerIpRangesRequest = Shapes::StructureShape.new(name: 'GetCheckerIpRangesRequest')
    GetCheckerIpRangesResponse = Shapes::StructureShape.new(name: 'GetCheckerIpRangesResponse')
    GetDNSSECRequest = Shapes::StructureShape.new(name: 'GetDNSSECRequest')
    GetDNSSECResponse = Shapes::StructureShape.new(name: 'GetDNSSECResponse')
    GetGeoLocationRequest = Shapes::StructureShape.new(name: 'GetGeoLocationRequest')
    GetGeoLocationResponse = Shapes::StructureShape.new(name: 'GetGeoLocationResponse')
    GetHealthCheckCountRequest = Shapes::StructureShape.new(name: 'GetHealthCheckCountRequest')
    GetHealthCheckCountResponse = Shapes::StructureShape.new(name: 'GetHealthCheckCountResponse')
    GetHealthCheckLastFailureReasonRequest = Shapes::StructureShape.new(name: 'GetHealthCheckLastFailureReasonRequest')
    GetHealthCheckLastFailureReasonResponse = Shapes::StructureShape.new(name: 'GetHealthCheckLastFailureReasonResponse')
    GetHealthCheckRequest = Shapes::StructureShape.new(name: 'GetHealthCheckRequest')
    GetHealthCheckResponse = Shapes::StructureShape.new(name: 'GetHealthCheckResponse')
    GetHealthCheckSourceRequest = Shapes::StructureShape.new(name: 'GetHealthCheckSourceRequest')
    GetHealthCheckSourceResponse = Shapes::StructureShape.new(name: 'GetHealthCheckSourceResponse')
    GetHealthCheckStatusRequest = Shapes::StructureShape.new(name: 'GetHealthCheckStatusRequest')
    GetHealthCheckStatusResponse = Shapes::StructureShape.new(name: 'GetHealthCheckStatusResponse')
    GetHostedZoneChangeBatchRequest = Shapes::StructureShape.new(name: 'GetHostedZoneChangeBatchRequest')
    GetHostedZoneChangeBatchResponse = Shapes::StructureShape.new(name: 'GetHostedZoneChangeBatchResponse')
    GetHostedZoneCountRequest = Shapes::StructureShape.new(name: 'GetHostedZoneCountRequest')
    GetHostedZoneCountResponse = Shapes::StructureShape.new(name: 'GetHostedZoneCountResponse')
    GetHostedZoneLimitRequest = Shapes::StructureShape.new(name: 'GetHostedZoneLimitRequest')
    GetHostedZoneLimitResponse = Shapes::StructureShape.new(name: 'GetHostedZoneLimitResponse')
    GetHostedZoneRequest = Shapes::StructureShape.new(name: 'GetHostedZoneRequest')
    GetHostedZoneResponse = Shapes::StructureShape.new(name: 'GetHostedZoneResponse')
    GetQueryLoggingConfigRequest = Shapes::StructureShape.new(name: 'GetQueryLoggingConfigRequest')
    GetQueryLoggingConfigResponse = Shapes::StructureShape.new(name: 'GetQueryLoggingConfigResponse')
    GetReusableDelegationSetLimitRequest = Shapes::StructureShape.new(name: 'GetReusableDelegationSetLimitRequest')
    GetReusableDelegationSetLimitResponse = Shapes::StructureShape.new(name: 'GetReusableDelegationSetLimitResponse')
    GetReusableDelegationSetRequest = Shapes::StructureShape.new(name: 'GetReusableDelegationSetRequest')
    GetReusableDelegationSetResponse = Shapes::StructureShape.new(name: 'GetReusableDelegationSetResponse')
    GetTrafficPolicyInstanceCountRequest = Shapes::StructureShape.new(name: 'GetTrafficPolicyInstanceCountRequest')
    GetTrafficPolicyInstanceCountResponse = Shapes::StructureShape.new(name: 'GetTrafficPolicyInstanceCountResponse')
    GetTrafficPolicyInstanceRequest = Shapes::StructureShape.new(name: 'GetTrafficPolicyInstanceRequest')
    GetTrafficPolicyInstanceResponse = Shapes::StructureShape.new(name: 'GetTrafficPolicyInstanceResponse')
    GetTrafficPolicyRequest = Shapes::StructureShape.new(name: 'GetTrafficPolicyRequest')
    GetTrafficPolicyResponse = Shapes::StructureShape.new(name: 'GetTrafficPolicyResponse')
    HealthCheck = Shapes::StructureShape.new(name: 'HealthCheck')
    HealthCheckAlreadyExists = Shapes::StructureShape.new(name: 'HealthCheckAlreadyExists')
    HealthCheckConfig = Shapes::StructureShape.new(name: 'HealthCheckConfig')
    HealthCheckCount = Shapes::IntegerShape.new(name: 'HealthCheckCount')
    HealthCheckId = Shapes::StringShape.new(name: 'HealthCheckId')
    HealthCheckInUse = Shapes::StructureShape.new(name: 'HealthCheckInUse')
    HealthCheckNonce = Shapes::StringShape.new(name: 'HealthCheckNonce')
    HealthCheckObservation = Shapes::StructureShape.new(name: 'HealthCheckObservation')
    HealthCheckObservations = Shapes::ListShape.new(name: 'HealthCheckObservations')
    HealthCheckRegion = Shapes::StringShape.new(name: 'HealthCheckRegion')
    HealthCheckRegionList = Shapes::ListShape.new(name: 'HealthCheckRegionList')
    HealthCheckSource = Shapes::StructureShape.new(name: 'HealthCheckSource')
    HealthCheckSourceAlreadyExists = Shapes::StructureShape.new(name: 'HealthCheckSourceAlreadyExists')
    HealthCheckSourceConfig = Shapes::StructureShape.new(name: 'HealthCheckSourceConfig')
    HealthCheckSourceId = Shapes::StringShape.new(name: 'HealthCheckSourceId')
    HealthCheckSourceStatus = Shapes::StringShape.new(name: 'HealthCheckSourceStatus')
    HealthCheckSourceStatusReason = Shapes::StringShape.new(name: 'HealthCheckSourceStatusReason')
    HealthCheckSourceStatusReasonCode = Shapes::StringShape.new(name: 'HealthCheckSourceStatusReasonCode')
    HealthCheckSources = Shapes::ListShape.new(name: 'HealthCheckSources')
    HealthCheckType = Shapes::StringShape.new(name: 'HealthCheckType')
    HealthCheckVersion = Shapes::IntegerShape.new(name: 'HealthCheckVersion')
    HealthCheckVersionMismatch = Shapes::StructureShape.new(name: 'HealthCheckVersionMismatch')
    HealthChecks = Shapes::ListShape.new(name: 'HealthChecks')
    HealthThreshold = Shapes::IntegerShape.new(name: 'HealthThreshold')
    HostedZone = Shapes::StructureShape.new(name: 'HostedZone')
    HostedZoneAlreadyExists = Shapes::StructureShape.new(name: 'HostedZoneAlreadyExists')
    HostedZoneConfig = Shapes::StructureShape.new(name: 'HostedZoneConfig')
    HostedZoneCount = Shapes::IntegerShape.new(name: 'HostedZoneCount')
    HostedZoneFailureReasons = Shapes::StructureShape.new(name: 'HostedZoneFailureReasons')
    HostedZoneFeatures = Shapes::StructureShape.new(name: 'HostedZoneFeatures')
    HostedZoneLimit = Shapes::StructureShape.new(name: 'HostedZoneLimit')
    HostedZoneLimitType = Shapes::StringShape.new(name: 'HostedZoneLimitType')
    HostedZoneNotEmpty = Shapes::StructureShape.new(name: 'HostedZoneNotEmpty')
    HostedZoneNotFound = Shapes::StructureShape.new(name: 'HostedZoneNotFound')
    HostedZoneNotPrivate = Shapes::StructureShape.new(name: 'HostedZoneNotPrivate')
    HostedZoneOwner = Shapes::StructureShape.new(name: 'HostedZoneOwner')
    HostedZoneOwningService = Shapes::StringShape.new(name: 'HostedZoneOwningService')
    HostedZonePartiallyDelegated = Shapes::StructureShape.new(name: 'HostedZonePartiallyDelegated')
    HostedZoneRRSetCount = Shapes::IntegerShape.new(name: 'HostedZoneRRSetCount')
    HostedZoneSummaries = Shapes::ListShape.new(name: 'HostedZoneSummaries')
    HostedZoneSummary = Shapes::StructureShape.new(name: 'HostedZoneSummary')
    HostedZoneTier = Shapes::StringShape.new(name: 'HostedZoneTier')
    HostedZoneType = Shapes::StringShape.new(name: 'HostedZoneType')
    HostedZones = Shapes::ListShape.new(name: 'HostedZones')
    IPAddress = Shapes::StringShape.new(name: 'IPAddress')
    IPAddressCidr = Shapes::StringShape.new(name: 'IPAddressCidr')
    IncompatibleVersion = Shapes::StructureShape.new(name: 'IncompatibleVersion')
    InsufficientCloudWatchLogsResourcePolicy = Shapes::StructureShape.new(name: 'InsufficientCloudWatchLogsResourcePolicy')
    InsufficientDataHealthStatus = Shapes::StringShape.new(name: 'InsufficientDataHealthStatus')
    InvalidArgument = Shapes::StructureShape.new(name: 'InvalidArgument')
    InvalidChangeBatch = Shapes::StructureShape.new(name: 'InvalidChangeBatch')
    InvalidDomainName = Shapes::StructureShape.new(name: 'InvalidDomainName')
    InvalidInput = Shapes::StructureShape.new(name: 'InvalidInput')
    InvalidKMSArn = Shapes::StructureShape.new(name: 'InvalidKMSArn')
    InvalidKeySigningKeyName = Shapes::StructureShape.new(name: 'InvalidKeySigningKeyName')
    InvalidKeySigningKeyStatus = Shapes::StructureShape.new(name: 'InvalidKeySigningKeyStatus')
    InvalidPaginationToken = Shapes::StructureShape.new(name: 'InvalidPaginationToken')
    InvalidResourceRecordSetProtectionBatch = Shapes::StructureShape.new(name: 'InvalidResourceRecordSetProtectionBatch')
    InvalidSigningStatus = Shapes::StructureShape.new(name: 'InvalidSigningStatus')
    InvalidTrafficPolicyDocument = Shapes::StructureShape.new(name: 'InvalidTrafficPolicyDocument')
    InvalidVPCId = Shapes::StructureShape.new(name: 'InvalidVPCId')
    Inverted = Shapes::BooleanShape.new(name: 'Inverted')
    IsPrivateZone = Shapes::BooleanShape.new(name: 'IsPrivateZone')
    KeySigningKey = Shapes::StructureShape.new(name: 'KeySigningKey')
    KeySigningKeyAlreadyExists = Shapes::StructureShape.new(name: 'KeySigningKeyAlreadyExists')
    KeySigningKeyInParentDSRecord = Shapes::StructureShape.new(name: 'KeySigningKeyInParentDSRecord')
    KeySigningKeyInUse = Shapes::StructureShape.new(name: 'KeySigningKeyInUse')
    KeySigningKeyWithActiveStatusNotFound = Shapes::StructureShape.new(name: 'KeySigningKeyWithActiveStatusNotFound')
    KeySigningKeys = Shapes::ListShape.new(name: 'KeySigningKeys')
    LastVPCAssociation = Shapes::StructureShape.new(name: 'LastVPCAssociation')
    Latitude = Shapes::StringShape.new(name: 'Latitude')
    LimitValue = Shapes::IntegerShape.new(name: 'LimitValue')
    LimitsExceeded = Shapes::StructureShape.new(name: 'LimitsExceeded')
    LinkedService = Shapes::StructureShape.new(name: 'LinkedService')
    ListCidrBlocksRequest = Shapes::StructureShape.new(name: 'ListCidrBlocksRequest')
    ListCidrBlocksResponse = Shapes::StructureShape.new(name: 'ListCidrBlocksResponse')
    ListCidrCollectionsRequest = Shapes::StructureShape.new(name: 'ListCidrCollectionsRequest')
    ListCidrCollectionsResponse = Shapes::StructureShape.new(name: 'ListCidrCollectionsResponse')
    ListCidrLocationsRequest = Shapes::StructureShape.new(name: 'ListCidrLocationsRequest')
    ListCidrLocationsResponse = Shapes::StructureShape.new(name: 'ListCidrLocationsResponse')
    ListGeoLocationsRequest = Shapes::StructureShape.new(name: 'ListGeoLocationsRequest')
    ListGeoLocationsResponse = Shapes::StructureShape.new(name: 'ListGeoLocationsResponse')
    ListHealthCheckSourcesRequest = Shapes::StructureShape.new(name: 'ListHealthCheckSourcesRequest')
    ListHealthCheckSourcesResponse = Shapes::StructureShape.new(name: 'ListHealthCheckSourcesResponse')
    ListHealthChecksBySourceRequest = Shapes::StructureShape.new(name: 'ListHealthChecksBySourceRequest')
    ListHealthChecksBySourceResponse = Shapes::StructureShape.new(name: 'ListHealthChecksBySourceResponse')
    ListHealthChecksRequest = Shapes::StructureShape.new(name: 'ListHealthChecksRequest')
    ListHealthChecksResponse = Shapes::StructureShape.new(name: 'ListHealthChecksResponse')
    ListHostedZoneChangeBatchesRequest = Shapes::StructureShape.new(name: 'ListHostedZoneChangeBatchesRequest')
    ListHostedZoneChangeBatchesResponse = Shapes::StructureShape.new(name: 'ListHostedZoneChangeBatchesResponse')
    ListHostedZonesByNameRequest = Shapes::StructureShape.new(name: 'ListHostedZonesByNameRequest')
    ListHostedZonesByNameResponse = Shapes::StructureShape.new(name: 'ListHostedZonesByNameResponse')
    ListHostedZonesByVPCRequest = Shapes::StructureShape.new(name: 'ListHostedZonesByVPCRequest')
    ListHostedZonesByVPCResponse = Shapes::StructureShape.new(name: 'ListHostedZonesByVPCResponse')
    ListHostedZonesRequest = Shapes::StructureShape.new(name: 'ListHostedZonesRequest')
    ListHostedZonesResponse = Shapes::StructureShape.new(name: 'ListHostedZonesResponse')
    ListQueryLoggingConfigsRequest = Shapes::StructureShape.new(name: 'ListQueryLoggingConfigsRequest')
    ListQueryLoggingConfigsResponse = Shapes::StructureShape.new(name: 'ListQueryLoggingConfigsResponse')
    ListResourceRecordSetChangesRequest = Shapes::StructureShape.new(name: 'ListResourceRecordSetChangesRequest')
    ListResourceRecordSetChangesResponse = Shapes::StructureShape.new(name: 'ListResourceRecordSetChangesResponse')
    ListResourceRecordSetProtectionsRequest = Shapes::StructureShape.new(name: 'ListResourceRecordSetProtectionsRequest')
    ListResourceRecordSetProtectionsResponse = Shapes::StructureShape.new(name: 'ListResourceRecordSetProtectionsResponse')
    ListResourceRecordSetsRequest = Shapes::StructureShape.new(name: 'ListResourceRecordSetsRequest')
    ListResourceRecordSetsResponse = Shapes::StructureShape.new(name: 'ListResourceRecordSetsResponse')
    ListReusableDelegationSetsRequest = Shapes::StructureShape.new(name: 'ListReusableDelegationSetsRequest')
    ListReusableDelegationSetsResponse = Shapes::StructureShape.new(name: 'ListReusableDelegationSetsResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    ListTagsForResourcesRequest = Shapes::StructureShape.new(name: 'ListTagsForResourcesRequest')
    ListTagsForResourcesResponse = Shapes::StructureShape.new(name: 'ListTagsForResourcesResponse')
    ListTrafficPoliciesRequest = Shapes::StructureShape.new(name: 'ListTrafficPoliciesRequest')
    ListTrafficPoliciesResponse = Shapes::StructureShape.new(name: 'ListTrafficPoliciesResponse')
    ListTrafficPolicyInstancesByHostedZoneRequest = Shapes::StructureShape.new(name: 'ListTrafficPolicyInstancesByHostedZoneRequest')
    ListTrafficPolicyInstancesByHostedZoneResponse = Shapes::StructureShape.new(name: 'ListTrafficPolicyInstancesByHostedZoneResponse')
    ListTrafficPolicyInstancesByPolicyRequest = Shapes::StructureShape.new(name: 'ListTrafficPolicyInstancesByPolicyRequest')
    ListTrafficPolicyInstancesByPolicyResponse = Shapes::StructureShape.new(name: 'ListTrafficPolicyInstancesByPolicyResponse')
    ListTrafficPolicyInstancesRequest = Shapes::StructureShape.new(name: 'ListTrafficPolicyInstancesRequest')
    ListTrafficPolicyInstancesResponse = Shapes::StructureShape.new(name: 'ListTrafficPolicyInstancesResponse')
    ListTrafficPolicyVersionsRequest = Shapes::StructureShape.new(name: 'ListTrafficPolicyVersionsRequest')
    ListTrafficPolicyVersionsResponse = Shapes::StructureShape.new(name: 'ListTrafficPolicyVersionsResponse')
    ListVPCAssociationAuthorizationsRequest = Shapes::StructureShape.new(name: 'ListVPCAssociationAuthorizationsRequest')
    ListVPCAssociationAuthorizationsResponse = Shapes::StructureShape.new(name: 'ListVPCAssociationAuthorizationsResponse')
    LocalZoneGroup = Shapes::StringShape.new(name: 'LocalZoneGroup')
    LocationSummaries = Shapes::ListShape.new(name: 'LocationSummaries')
    LocationSummary = Shapes::StructureShape.new(name: 'LocationSummary')
    Longitude = Shapes::StringShape.new(name: 'Longitude')
    MaxResults = Shapes::StringShape.new(name: 'MaxResults')
    MeasureLatency = Shapes::BooleanShape.new(name: 'MeasureLatency')
    Message = Shapes::StringShape.new(name: 'Message')
    MetricName = Shapes::StringShape.new(name: 'MetricName')
    Nameserver = Shapes::StringShape.new(name: 'Nameserver')
    Namespace = Shapes::StringShape.new(name: 'Namespace')
    NoSuchChange = Shapes::StructureShape.new(name: 'NoSuchChange')
    NoSuchCidrCollectionException = Shapes::StructureShape.new(name: 'NoSuchCidrCollectionException')
    NoSuchCidrLocationException = Shapes::StructureShape.new(name: 'NoSuchCidrLocationException')
    NoSuchCloudWatchLogsLogGroup = Shapes::StructureShape.new(name: 'NoSuchCloudWatchLogsLogGroup')
    NoSuchDelegationSet = Shapes::StructureShape.new(name: 'NoSuchDelegationSet')
    NoSuchGeoLocation = Shapes::StructureShape.new(name: 'NoSuchGeoLocation')
    NoSuchHealthCheck = Shapes::StructureShape.new(name: 'NoSuchHealthCheck')
    NoSuchHealthCheckSource = Shapes::StructureShape.new(name: 'NoSuchHealthCheckSource')
    NoSuchHostedZone = Shapes::StructureShape.new(name: 'NoSuchHostedZone')
    NoSuchKeySigningKey = Shapes::StructureShape.new(name: 'NoSuchKeySigningKey')
    NoSuchQueryLoggingConfig = Shapes::StructureShape.new(name: 'NoSuchQueryLoggingConfig')
    NoSuchTrafficPolicy = Shapes::StructureShape.new(name: 'NoSuchTrafficPolicy')
    NoSuchTrafficPolicyInstance = Shapes::StructureShape.new(name: 'NoSuchTrafficPolicyInstance')
    Nonce = Shapes::StringShape.new(name: 'Nonce')
    NotAuthorizedException = Shapes::StructureShape.new(name: 'NotAuthorizedException')
    PageMarker = Shapes::StringShape.new(name: 'PageMarker')
    PageMaxItems = Shapes::IntegerShape.new(name: 'PageMaxItems')
    PageTruncated = Shapes::BooleanShape.new(name: 'PageTruncated')
    PaginationToken = Shapes::StringShape.new(name: 'PaginationToken')
    Period = Shapes::IntegerShape.new(name: 'Period')
    Port = Shapes::IntegerShape.new(name: 'Port')
    PriorRequestNotComplete = Shapes::StructureShape.new(name: 'PriorRequestNotComplete')
    ProtectionAlreadyExists = Shapes::StructureShape.new(name: 'ProtectionAlreadyExists')
    ProtectionError = Shapes::StructureShape.new(name: 'ProtectionError')
    ProtectionErrorCode = Shapes::StringShape.new(name: 'ProtectionErrorCode')
    ProtectionErrors = Shapes::ListShape.new(name: 'ProtectionErrors')
    PublicDNSFallbackEnabled = Shapes::BooleanShape.new(name: 'PublicDNSFallbackEnabled')
    PublicZoneVPCAssociation = Shapes::StructureShape.new(name: 'PublicZoneVPCAssociation')
    QueryLoggingConfig = Shapes::StructureShape.new(name: 'QueryLoggingConfig')
    QueryLoggingConfigAlreadyExists = Shapes::StructureShape.new(name: 'QueryLoggingConfigAlreadyExists')
    QueryLoggingConfigId = Shapes::StringShape.new(name: 'QueryLoggingConfigId')
    QueryLoggingConfigs = Shapes::ListShape.new(name: 'QueryLoggingConfigs')
    RData = Shapes::StringShape.new(name: 'RData')
    RRType = Shapes::StringShape.new(name: 'RRType')
    RecordData = Shapes::ListShape.new(name: 'RecordData')
    RecordDataEntry = Shapes::StringShape.new(name: 'RecordDataEntry')
    RequestInterval = Shapes::IntegerShape.new(name: 'RequestInterval')
    ResettableElementName = Shapes::StringShape.new(name: 'ResettableElementName')
    ResettableElementNameList = Shapes::ListShape.new(name: 'ResettableElementNameList')
    ResourceDescription = Shapes::StringShape.new(name: 'ResourceDescription')
    ResourceId = Shapes::StringShape.new(name: 'ResourceId')
    ResourcePath = Shapes::StringShape.new(name: 'ResourcePath')
    ResourceRecord = Shapes::StructureShape.new(name: 'ResourceRecord')
    ResourceRecordSet = Shapes::StructureShape.new(name: 'ResourceRecordSet')
    ResourceRecordSetChange = Shapes::StructureShape.new(name: 'ResourceRecordSetChange')
    ResourceRecordSetChanges = Shapes::ListShape.new(name: 'ResourceRecordSetChanges')
    ResourceRecordSetFailover = Shapes::StringShape.new(name: 'ResourceRecordSetFailover')
    ResourceRecordSetIdentifier = Shapes::StringShape.new(name: 'ResourceRecordSetIdentifier')
    ResourceRecordSetMultiValueAnswer = Shapes::BooleanShape.new(name: 'ResourceRecordSetMultiValueAnswer')
    ResourceRecordSetProtection = Shapes::StructureShape.new(name: 'ResourceRecordSetProtection')
    ResourceRecordSetProtectionConfig = Shapes::StructureShape.new(name: 'ResourceRecordSetProtectionConfig')
    ResourceRecordSetProtectionConfigBatch = Shapes::ListShape.new(name: 'ResourceRecordSetProtectionConfigBatch')
    ResourceRecordSetProtectionKey = Shapes::StructureShape.new(name: 'ResourceRecordSetProtectionKey')
    ResourceRecordSetProtectionKeyBatch = Shapes::ListShape.new(name: 'ResourceRecordSetProtectionKeyBatch')
    ResourceRecordSetProtections = Shapes::ListShape.new(name: 'ResourceRecordSetProtections')
    ResourceRecordSetRegion = Shapes::StringShape.new(name: 'ResourceRecordSetRegion')
    ResourceRecordSetWeight = Shapes::IntegerShape.new(name: 'ResourceRecordSetWeight')
    ResourceRecordSets = Shapes::ListShape.new(name: 'ResourceRecordSets')
    ResourceRecords = Shapes::ListShape.new(name: 'ResourceRecords')
    ResourceTagSet = Shapes::StructureShape.new(name: 'ResourceTagSet')
    ResourceTagSetList = Shapes::ListShape.new(name: 'ResourceTagSetList')
    ResourceURI = Shapes::StringShape.new(name: 'ResourceURI')
    ReusableDelegationSetLimit = Shapes::StructureShape.new(name: 'ReusableDelegationSetLimit')
    ReusableDelegationSetLimitType = Shapes::StringShape.new(name: 'ReusableDelegationSetLimitType')
    RoutingControlArn = Shapes::StringShape.new(name: 'RoutingControlArn')
    SearchString = Shapes::StringShape.new(name: 'SearchString')
    SecurityGroupId = Shapes::StringShape.new(name: 'SecurityGroupId')
    SecurityGroupIdList = Shapes::ListShape.new(name: 'SecurityGroupIdList')
    ServeSignature = Shapes::StringShape.new(name: 'ServeSignature')
    ServicePrincipal = Shapes::StringShape.new(name: 'ServicePrincipal')
    SigningKeyInteger = Shapes::IntegerShape.new(name: 'SigningKeyInteger')
    SigningKeyName = Shapes::StringShape.new(name: 'SigningKeyName')
    SigningKeyStatus = Shapes::StringShape.new(name: 'SigningKeyStatus')
    SigningKeyStatusMessage = Shapes::StringShape.new(name: 'SigningKeyStatusMessage')
    SigningKeyString = Shapes::StringShape.new(name: 'SigningKeyString')
    SigningKeyTag = Shapes::IntegerShape.new(name: 'SigningKeyTag')
    Statistic = Shapes::StringShape.new(name: 'Statistic')
    Status = Shapes::StringShape.new(name: 'Status')
    StatusReport = Shapes::StructureShape.new(name: 'StatusReport')
    SubnetConfiguration = Shapes::StructureShape.new(name: 'SubnetConfiguration')
    SubnetConfigurationList = Shapes::ListShape.new(name: 'SubnetConfigurationList')
    SubnetId = Shapes::StringShape.new(name: 'SubnetId')
    SubnetMask = Shapes::StringShape.new(name: 'SubnetMask')
    TTL = Shapes::IntegerShape.new(name: 'TTL')
    Tag = Shapes::StructureShape.new(name: 'Tag')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagList = Shapes::ListShape.new(name: 'TagList')
    TagResourceId = Shapes::StringShape.new(name: 'TagResourceId')
    TagResourceIdList = Shapes::ListShape.new(name: 'TagResourceIdList')
    TagResourceType = Shapes::StringShape.new(name: 'TagResourceType')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TestDNSAnswerRequest = Shapes::StructureShape.new(name: 'TestDNSAnswerRequest')
    TestDNSAnswerResponse = Shapes::StructureShape.new(name: 'TestDNSAnswerResponse')
    Threshold = Shapes::FloatShape.new(name: 'Threshold')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    TimeStamp = Shapes::TimestampShape.new(name: 'TimeStamp')
    TooManyHealthCheckSources = Shapes::StructureShape.new(name: 'TooManyHealthCheckSources')
    TooManyHealthChecks = Shapes::StructureShape.new(name: 'TooManyHealthChecks')
    TooManyHostedZones = Shapes::StructureShape.new(name: 'TooManyHostedZones')
    TooManyKeySigningKeys = Shapes::StructureShape.new(name: 'TooManyKeySigningKeys')
    TooManyTrafficPolicies = Shapes::StructureShape.new(name: 'TooManyTrafficPolicies')
    TooManyTrafficPolicyInstances = Shapes::StructureShape.new(name: 'TooManyTrafficPolicyInstances')
    TooManyTrafficPolicyVersionsForCurrentPolicy = Shapes::StructureShape.new(name: 'TooManyTrafficPolicyVersionsForCurrentPolicy')
    TooManyVPCAssociationAuthorizations = Shapes::StructureShape.new(name: 'TooManyVPCAssociationAuthorizations')
    TrafficPolicies = Shapes::ListShape.new(name: 'TrafficPolicies')
    TrafficPolicy = Shapes::StructureShape.new(name: 'TrafficPolicy')
    TrafficPolicyAlreadyExists = Shapes::StructureShape.new(name: 'TrafficPolicyAlreadyExists')
    TrafficPolicyComment = Shapes::StringShape.new(name: 'TrafficPolicyComment')
    TrafficPolicyDocument = Shapes::StringShape.new(name: 'TrafficPolicyDocument')
    TrafficPolicyId = Shapes::StringShape.new(name: 'TrafficPolicyId')
    TrafficPolicyInUse = Shapes::StructureShape.new(name: 'TrafficPolicyInUse')
    TrafficPolicyInstance = Shapes::StructureShape.new(name: 'TrafficPolicyInstance')
    TrafficPolicyInstanceAlreadyExists = Shapes::StructureShape.new(name: 'TrafficPolicyInstanceAlreadyExists')
    TrafficPolicyInstanceCount = Shapes::IntegerShape.new(name: 'TrafficPolicyInstanceCount')
    TrafficPolicyInstanceId = Shapes::StringShape.new(name: 'TrafficPolicyInstanceId')
    TrafficPolicyInstanceState = Shapes::StringShape.new(name: 'TrafficPolicyInstanceState')
    TrafficPolicyInstances = Shapes::ListShape.new(name: 'TrafficPolicyInstances')
    TrafficPolicyName = Shapes::StringShape.new(name: 'TrafficPolicyName')
    TrafficPolicySummaries = Shapes::ListShape.new(name: 'TrafficPolicySummaries')
    TrafficPolicySummary = Shapes::StructureShape.new(name: 'TrafficPolicySummary')
    TrafficPolicyVersion = Shapes::IntegerShape.new(name: 'TrafficPolicyVersion')
    TrafficPolicyVersionMarker = Shapes::StringShape.new(name: 'TrafficPolicyVersionMarker')
    TransportProtocol = Shapes::StringShape.new(name: 'TransportProtocol')
    UUID = Shapes::StringShape.new(name: 'UUID')
    UpdateHealthCheckRequest = Shapes::StructureShape.new(name: 'UpdateHealthCheckRequest')
    UpdateHealthCheckResponse = Shapes::StructureShape.new(name: 'UpdateHealthCheckResponse')
    UpdateHostedZoneCommentRequest = Shapes::StructureShape.new(name: 'UpdateHostedZoneCommentRequest')
    UpdateHostedZoneCommentResponse = Shapes::StructureShape.new(name: 'UpdateHostedZoneCommentResponse')
    UpdateHostedZoneFeaturesRequest = Shapes::StructureShape.new(name: 'UpdateHostedZoneFeaturesRequest')
    UpdateHostedZoneFeaturesResponse = Shapes::StructureShape.new(name: 'UpdateHostedZoneFeaturesResponse')
    UpdateHostedZoneTierRequest = Shapes::StructureShape.new(name: 'UpdateHostedZoneTierRequest')
    UpdateHostedZoneTierResponse = Shapes::StructureShape.new(name: 'UpdateHostedZoneTierResponse')
    UpdateTrafficPolicyCommentRequest = Shapes::StructureShape.new(name: 'UpdateTrafficPolicyCommentRequest')
    UpdateTrafficPolicyCommentResponse = Shapes::StructureShape.new(name: 'UpdateTrafficPolicyCommentResponse')
    UpdateTrafficPolicyInstanceRequest = Shapes::StructureShape.new(name: 'UpdateTrafficPolicyInstanceRequest')
    UpdateTrafficPolicyInstanceResponse = Shapes::StructureShape.new(name: 'UpdateTrafficPolicyInstanceResponse')
    UsageCount = Shapes::IntegerShape.new(name: 'UsageCount')
    VPC = Shapes::StructureShape.new(name: 'VPC')
    VPCAssociationAuthorizationNotFound = Shapes::StructureShape.new(name: 'VPCAssociationAuthorizationNotFound')
    VPCAssociationNotFound = Shapes::StructureShape.new(name: 'VPCAssociationNotFound')
    VPCId = Shapes::StringShape.new(name: 'VPCId')
    VPCRegion = Shapes::StringShape.new(name: 'VPCRegion')
    VPCs = Shapes::ListShape.new(name: 'VPCs')

    AZAffinity.add_member(:location_type, Shapes::ShapeRef.new(shape: AZAffinityLocationType, location_name: "LocationType"))
    AZAffinity.add_member(:location_id, Shapes::ShapeRef.new(shape: AZAffinityLocationId, location_name: "LocationId"))
    AZAffinity.struct_class = Types::AZAffinity

    AccountLimit.add_member(:type, Shapes::ShapeRef.new(shape: AccountLimitType, required: true, location_name: "Type"))
    AccountLimit.add_member(:value, Shapes::ShapeRef.new(shape: LimitValue, required: true, location_name: "Value"))
    AccountLimit.struct_class = Types::AccountLimit

    ActivateKeySigningKeyRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "HostedZoneId"))
    ActivateKeySigningKeyRequest.add_member(:name, Shapes::ShapeRef.new(shape: SigningKeyName, required: true, location: "uri", location_name: "Name"))
    ActivateKeySigningKeyRequest.struct_class = Types::ActivateKeySigningKeyRequest

    ActivateKeySigningKeyResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    ActivateKeySigningKeyResponse.struct_class = Types::ActivateKeySigningKeyResponse

    AlarmIdentifier.add_member(:region, Shapes::ShapeRef.new(shape: CloudWatchRegion, required: true, location_name: "Region"))
    AlarmIdentifier.add_member(:name, Shapes::ShapeRef.new(shape: AlarmName, required: true, location_name: "Name"))
    AlarmIdentifier.struct_class = Types::AlarmIdentifier

    AliasTarget.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    AliasTarget.add_member(:dns_name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "DNSName"))
    AliasTarget.add_member(:evaluate_target_health, Shapes::ShapeRef.new(shape: AliasHealthEnabled, required: true, location_name: "EvaluateTargetHealth"))
    AliasTarget.struct_class = Types::AliasTarget

    AssociateVPCWithHostedZoneRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    AssociateVPCWithHostedZoneRequest.add_member(:vpc, Shapes::ShapeRef.new(shape: VPC, required: true, location_name: "VPC"))
    AssociateVPCWithHostedZoneRequest.add_member(:comment, Shapes::ShapeRef.new(shape: AssociateVPCComment, location_name: "Comment"))
    AssociateVPCWithHostedZoneRequest.struct_class = Types::AssociateVPCWithHostedZoneRequest

    AssociateVPCWithHostedZoneResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    AssociateVPCWithHostedZoneResponse.struct_class = Types::AssociateVPCWithHostedZoneResponse

    Change.add_member(:action, Shapes::ShapeRef.new(shape: ChangeAction, required: true, location_name: "Action"))
    Change.add_member(:resource_record_set, Shapes::ShapeRef.new(shape: ResourceRecordSet, required: true, location_name: "ResourceRecordSet"))
    Change.struct_class = Types::Change

    ChangeBatch.add_member(:comment, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Comment"))
    ChangeBatch.add_member(:changes, Shapes::ShapeRef.new(shape: Changes, required: true, location_name: "Changes"))
    ChangeBatch.struct_class = Types::ChangeBatch

    ChangeBatchSummaries.member = Shapes::ShapeRef.new(shape: ChangeBatchSummary, location_name: "ChangeBatchSummary")

    ChangeBatchSummary.add_member(:change_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "ChangeId"))
    ChangeBatchSummary.add_member(:operation, Shapes::ShapeRef.new(shape: ChangeHistoryOperation, required: true, location_name: "Operation"))
    ChangeBatchSummary.add_member(:submitted_at, Shapes::ShapeRef.new(shape: TimeStamp, required: true, location_name: "SubmittedAt"))
    ChangeBatchSummary.add_member(:submitted_by, Shapes::ShapeRef.new(shape: ChangeSubmitter, location_name: "SubmittedBy"))
    ChangeBatchSummary.add_member(:request_id, Shapes::ShapeRef.new(shape: ChangeRequestId, location_name: "RequestId"))
    ChangeBatchSummary.add_member(:comment, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Comment"))
    ChangeBatchSummary.add_member(:change_count, Shapes::ShapeRef.new(shape: ChangeCount, required: true, location_name: "ChangeCount"))
    ChangeBatchSummary.struct_class = Types::ChangeBatchSummary

    ChangeCidrCollectionRequest.add_member(:id, Shapes::ShapeRef.new(shape: UUID, required: true, location: "uri", location_name: "CidrCollectionId"))
    ChangeCidrCollectionRequest.add_member(:collection_version, Shapes::ShapeRef.new(shape: CollectionVersion, location_name: "CollectionVersion"))
    ChangeCidrCollectionRequest.add_member(:changes, Shapes::ShapeRef.new(shape: CidrCollectionChanges, required: true, location_name: "Changes"))
    ChangeCidrCollectionRequest.struct_class = Types::ChangeCidrCollectionRequest

    ChangeCidrCollectionResponse.add_member(:id, Shapes::ShapeRef.new(shape: ChangeId, required: true, location_name: "Id"))
    ChangeCidrCollectionResponse.struct_class = Types::ChangeCidrCollectionResponse

    ChangeGuardrail.add_member(:name, Shapes::ShapeRef.new(shape: ChangeGuardrailName, required: true, location_name: "Name"))
    ChangeGuardrail.add_member(:status, Shapes::ShapeRef.new(shape: ChangeGuardrailStatus, required: true, location_name: "Status"))
    ChangeGuardrail.struct_class = Types::ChangeGuardrail

    ChangeGuardrails.member = Shapes::ShapeRef.new(shape: ChangeGuardrail, location_name: "ChangeGuardrail")

    ChangeHistoryFeature.add_member(:status, Shapes::ShapeRef.new(shape: FeatureEnablement, location_name: "Status"))
    ChangeHistoryFeature.add_member(:retention_starts_at, Shapes::ShapeRef.new(shape: TimeStamp, location_name: "RetentionStartsAt"))
    ChangeHistoryFeature.struct_class = Types::ChangeHistoryFeature

    ChangeInfo.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "Id"))
    ChangeInfo.add_member(:status, Shapes::ShapeRef.new(shape: ChangeStatus, required: true, location_name: "Status"))
    ChangeInfo.add_member(:submitted_at, Shapes::ShapeRef.new(shape: TimeStamp, required: true, location_name: "SubmittedAt"))
    ChangeInfo.add_member(:comment, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Comment"))
    ChangeInfo.struct_class = Types::ChangeInfo

    ChangeResourceRecordSetsRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    ChangeResourceRecordSetsRequest.add_member(:change_batch, Shapes::ShapeRef.new(shape: ChangeBatch, required: true, location_name: "ChangeBatch"))
    ChangeResourceRecordSetsRequest.struct_class = Types::ChangeResourceRecordSetsRequest

    ChangeResourceRecordSetsResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    ChangeResourceRecordSetsResponse.struct_class = Types::ChangeResourceRecordSetsResponse

    ChangeTagsForResourceRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: TagResourceType, required: true, location: "uri", location_name: "ResourceType"))
    ChangeTagsForResourceRequest.add_member(:resource_id, Shapes::ShapeRef.new(shape: TagResourceId, required: true, location: "uri", location_name: "ResourceId"))
    ChangeTagsForResourceRequest.add_member(:add_tags, Shapes::ShapeRef.new(shape: TagList, location_name: "AddTags"))
    ChangeTagsForResourceRequest.add_member(:remove_tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, location_name: "RemoveTagKeys"))
    ChangeTagsForResourceRequest.struct_class = Types::ChangeTagsForResourceRequest

    ChangeTagsForResourceResponse.struct_class = Types::ChangeTagsForResourceResponse

    Changes.member = Shapes::ShapeRef.new(shape: Change, location_name: "Change")

    CheckerIpRanges.member = Shapes::ShapeRef.new(shape: IPAddressCidr)

    ChildHealthCheckList.member = Shapes::ShapeRef.new(shape: HealthCheckId, location_name: "ChildHealthCheck")

    CidrBlockInUseException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    CidrBlockInUseException.struct_class = Types::CidrBlockInUseException

    CidrBlockSummaries.member = Shapes::ShapeRef.new(shape: CidrBlockSummary)

    CidrBlockSummary.add_member(:cidr_block, Shapes::ShapeRef.new(shape: Cidr, location_name: "CidrBlock"))
    CidrBlockSummary.add_member(:location_name, Shapes::ShapeRef.new(shape: CidrLocationNameDefaultNotAllowed, location_name: "LocationName"))
    CidrBlockSummary.struct_class = Types::CidrBlockSummary

    CidrCollection.add_member(:arn, Shapes::ShapeRef.new(shape: ARN, location_name: "Arn"))
    CidrCollection.add_member(:id, Shapes::ShapeRef.new(shape: UUID, location_name: "Id"))
    CidrCollection.add_member(:name, Shapes::ShapeRef.new(shape: CollectionName, location_name: "Name"))
    CidrCollection.add_member(:version, Shapes::ShapeRef.new(shape: CollectionVersion, location_name: "Version"))
    CidrCollection.struct_class = Types::CidrCollection

    CidrCollectionAlreadyExistsException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    CidrCollectionAlreadyExistsException.struct_class = Types::CidrCollectionAlreadyExistsException

    CidrCollectionChange.add_member(:location_name, Shapes::ShapeRef.new(shape: CidrLocationNameDefaultNotAllowed, required: true, location_name: "LocationName"))
    CidrCollectionChange.add_member(:action, Shapes::ShapeRef.new(shape: CidrCollectionChangeAction, required: true, location_name: "Action"))
    CidrCollectionChange.add_member(:cidr_list, Shapes::ShapeRef.new(shape: CidrList, required: true, location_name: "CidrList"))
    CidrCollectionChange.struct_class = Types::CidrCollectionChange

    CidrCollectionChanges.member = Shapes::ShapeRef.new(shape: CidrCollectionChange)

    CidrCollectionInUseException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    CidrCollectionInUseException.struct_class = Types::CidrCollectionInUseException

    CidrCollectionVersionMismatchException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    CidrCollectionVersionMismatchException.struct_class = Types::CidrCollectionVersionMismatchException

    CidrList.member = Shapes::ShapeRef.new(shape: Cidr, location_name: "Cidr")

    CidrRoutingConfig.add_member(:collection_id, Shapes::ShapeRef.new(shape: UUID, required: true, location_name: "CollectionId"))
    CidrRoutingConfig.add_member(:location_name, Shapes::ShapeRef.new(shape: CidrLocationNameDefaultAllowed, required: true, location_name: "LocationName"))
    CidrRoutingConfig.struct_class = Types::CidrRoutingConfig

    CloudWatchAlarmConfiguration.add_member(:evaluation_periods, Shapes::ShapeRef.new(shape: EvaluationPeriods, required: true, location_name: "EvaluationPeriods"))
    CloudWatchAlarmConfiguration.add_member(:threshold, Shapes::ShapeRef.new(shape: Threshold, required: true, location_name: "Threshold"))
    CloudWatchAlarmConfiguration.add_member(:comparison_operator, Shapes::ShapeRef.new(shape: ComparisonOperator, required: true, location_name: "ComparisonOperator"))
    CloudWatchAlarmConfiguration.add_member(:period, Shapes::ShapeRef.new(shape: Period, required: true, location_name: "Period"))
    CloudWatchAlarmConfiguration.add_member(:metric_name, Shapes::ShapeRef.new(shape: MetricName, required: true, location_name: "MetricName"))
    CloudWatchAlarmConfiguration.add_member(:namespace, Shapes::ShapeRef.new(shape: Namespace, required: true, location_name: "Namespace"))
    CloudWatchAlarmConfiguration.add_member(:statistic, Shapes::ShapeRef.new(shape: Statistic, required: true, location_name: "Statistic"))
    CloudWatchAlarmConfiguration.add_member(:dimensions, Shapes::ShapeRef.new(shape: DimensionList, location_name: "Dimensions"))
    CloudWatchAlarmConfiguration.struct_class = Types::CloudWatchAlarmConfiguration

    CollectionSummaries.member = Shapes::ShapeRef.new(shape: CollectionSummary)

    CollectionSummary.add_member(:arn, Shapes::ShapeRef.new(shape: ARN, location_name: "Arn"))
    CollectionSummary.add_member(:id, Shapes::ShapeRef.new(shape: UUID, location_name: "Id"))
    CollectionSummary.add_member(:name, Shapes::ShapeRef.new(shape: CollectionName, location_name: "Name"))
    CollectionSummary.add_member(:version, Shapes::ShapeRef.new(shape: CollectionVersion, location_name: "Version"))
    CollectionSummary.struct_class = Types::CollectionSummary

    ConcurrentModification.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    ConcurrentModification.struct_class = Types::ConcurrentModification

    ConflictingDomainExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    ConflictingDomainExists.struct_class = Types::ConflictingDomainExists

    ConflictingTypes.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    ConflictingTypes.struct_class = Types::ConflictingTypes

    Coordinates.add_member(:latitude, Shapes::ShapeRef.new(shape: Latitude, required: true, location_name: "Latitude"))
    Coordinates.add_member(:longitude, Shapes::ShapeRef.new(shape: Longitude, required: true, location_name: "Longitude"))
    Coordinates.struct_class = Types::Coordinates

    CreateCidrCollectionRequest.add_member(:name, Shapes::ShapeRef.new(shape: CollectionName, required: true, location_name: "Name"))
    CreateCidrCollectionRequest.add_member(:caller_reference, Shapes::ShapeRef.new(shape: CidrNonce, required: true, location_name: "CallerReference"))
    CreateCidrCollectionRequest.struct_class = Types::CreateCidrCollectionRequest

    CreateCidrCollectionResponse.add_member(:collection, Shapes::ShapeRef.new(shape: CidrCollection, location_name: "Collection"))
    CreateCidrCollectionResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, location: "header", location_name: "Location"))
    CreateCidrCollectionResponse.struct_class = Types::CreateCidrCollectionResponse

    CreateHealthCheckRequest.add_member(:caller_reference, Shapes::ShapeRef.new(shape: HealthCheckNonce, required: true, location_name: "CallerReference"))
    CreateHealthCheckRequest.add_member(:health_check_config, Shapes::ShapeRef.new(shape: HealthCheckConfig, required: true, location_name: "HealthCheckConfig"))
    CreateHealthCheckRequest.struct_class = Types::CreateHealthCheckRequest

    CreateHealthCheckResponse.add_member(:health_check, Shapes::ShapeRef.new(shape: HealthCheck, required: true, location_name: "HealthCheck"))
    CreateHealthCheckResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateHealthCheckResponse.struct_class = Types::CreateHealthCheckResponse

    CreateHealthCheckSourceRequest.add_member(:caller_reference, Shapes::ShapeRef.new(shape: HealthCheckNonce, location_name: "CallerReference", metadata: {"idempotencyToken" => true}))
    CreateHealthCheckSourceRequest.add_member(:health_check_source_config, Shapes::ShapeRef.new(shape: HealthCheckSourceConfig, required: true, location_name: "HealthCheckSourceConfig"))
    CreateHealthCheckSourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateHealthCheckSourceRequest.struct_class = Types::CreateHealthCheckSourceRequest

    CreateHealthCheckSourceResponse.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, required: true, location_name: "HealthCheckSourceId"))
    CreateHealthCheckSourceResponse.add_member(:health_check_source_status, Shapes::ShapeRef.new(shape: HealthCheckSourceStatus, required: true, location_name: "HealthCheckSourceStatus"))
    CreateHealthCheckSourceResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateHealthCheckSourceResponse.struct_class = Types::CreateHealthCheckSourceResponse

    CreateHostedZoneRequest.add_member(:name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "Name"))
    CreateHostedZoneRequest.add_member(:vpc, Shapes::ShapeRef.new(shape: VPC, location_name: "VPC"))
    CreateHostedZoneRequest.add_member(:caller_reference, Shapes::ShapeRef.new(shape: Nonce, required: true, location_name: "CallerReference"))
    CreateHostedZoneRequest.add_member(:hosted_zone_config, Shapes::ShapeRef.new(shape: HostedZoneConfig, location_name: "HostedZoneConfig"))
    CreateHostedZoneRequest.add_member(:delegation_set_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "DelegationSetId"))
    CreateHostedZoneRequest.add_member(:enable_public_dns_fallback, Shapes::ShapeRef.new(shape: PublicDNSFallbackEnabled, location_name: "EnablePublicDNSFallback"))
    CreateHostedZoneRequest.add_member(:change_guardrails, Shapes::ShapeRef.new(shape: ChangeGuardrails, location_name: "ChangeGuardrails"))
    CreateHostedZoneRequest.struct_class = Types::CreateHostedZoneRequest

    CreateHostedZoneResponse.add_member(:hosted_zone, Shapes::ShapeRef.new(shape: HostedZone, required: true, location_name: "HostedZone"))
    CreateHostedZoneResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    CreateHostedZoneResponse.add_member(:delegation_set, Shapes::ShapeRef.new(shape: DelegationSet, required: true, location_name: "DelegationSet"))
    CreateHostedZoneResponse.add_member(:vpc, Shapes::ShapeRef.new(shape: VPC, location_name: "VPC"))
    CreateHostedZoneResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateHostedZoneResponse.struct_class = Types::CreateHostedZoneResponse

    CreateKeySigningKeyRequest.add_member(:caller_reference, Shapes::ShapeRef.new(shape: Nonce, required: true, location_name: "CallerReference"))
    CreateKeySigningKeyRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    CreateKeySigningKeyRequest.add_member(:key_management_service_arn, Shapes::ShapeRef.new(shape: SigningKeyString, required: true, location_name: "KeyManagementServiceArn"))
    CreateKeySigningKeyRequest.add_member(:name, Shapes::ShapeRef.new(shape: SigningKeyName, required: true, location_name: "Name"))
    CreateKeySigningKeyRequest.add_member(:status, Shapes::ShapeRef.new(shape: SigningKeyStatus, required: true, location_name: "Status"))
    CreateKeySigningKeyRequest.struct_class = Types::CreateKeySigningKeyRequest

    CreateKeySigningKeyResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    CreateKeySigningKeyResponse.add_member(:key_signing_key, Shapes::ShapeRef.new(shape: KeySigningKey, required: true, location_name: "KeySigningKey"))
    CreateKeySigningKeyResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateKeySigningKeyResponse.struct_class = Types::CreateKeySigningKeyResponse

    CreateQueryLoggingConfigRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    CreateQueryLoggingConfigRequest.add_member(:cloud_watch_logs_log_group_arn, Shapes::ShapeRef.new(shape: CloudWatchLogsLogGroupArn, required: true, location_name: "CloudWatchLogsLogGroupArn"))
    CreateQueryLoggingConfigRequest.struct_class = Types::CreateQueryLoggingConfigRequest

    CreateQueryLoggingConfigResponse.add_member(:query_logging_config, Shapes::ShapeRef.new(shape: QueryLoggingConfig, required: true, location_name: "QueryLoggingConfig"))
    CreateQueryLoggingConfigResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateQueryLoggingConfigResponse.struct_class = Types::CreateQueryLoggingConfigResponse

    CreateResourceRecordSetProtectionsRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    CreateResourceRecordSetProtectionsRequest.add_member(:protections, Shapes::ShapeRef.new(shape: ResourceRecordSetProtectionConfigBatch, required: true, location_name: "Protections"))
    CreateResourceRecordSetProtectionsRequest.struct_class = Types::CreateResourceRecordSetProtectionsRequest

    CreateResourceRecordSetProtectionsResponse.struct_class = Types::CreateResourceRecordSetProtectionsResponse

    CreateReusableDelegationSetRequest.add_member(:caller_reference, Shapes::ShapeRef.new(shape: Nonce, required: true, location_name: "CallerReference"))
    CreateReusableDelegationSetRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "HostedZoneId"))
    CreateReusableDelegationSetRequest.struct_class = Types::CreateReusableDelegationSetRequest

    CreateReusableDelegationSetResponse.add_member(:delegation_set, Shapes::ShapeRef.new(shape: DelegationSet, required: true, location_name: "DelegationSet"))
    CreateReusableDelegationSetResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateReusableDelegationSetResponse.struct_class = Types::CreateReusableDelegationSetResponse

    CreateTrafficPolicyInstanceRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    CreateTrafficPolicyInstanceRequest.add_member(:name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "Name"))
    CreateTrafficPolicyInstanceRequest.add_member(:ttl, Shapes::ShapeRef.new(shape: TTL, required: true, location_name: "TTL"))
    CreateTrafficPolicyInstanceRequest.add_member(:traffic_policy_id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location_name: "TrafficPolicyId"))
    CreateTrafficPolicyInstanceRequest.add_member(:traffic_policy_version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location_name: "TrafficPolicyVersion"))
    CreateTrafficPolicyInstanceRequest.struct_class = Types::CreateTrafficPolicyInstanceRequest

    CreateTrafficPolicyInstanceResponse.add_member(:traffic_policy_instance, Shapes::ShapeRef.new(shape: TrafficPolicyInstance, required: true, location_name: "TrafficPolicyInstance"))
    CreateTrafficPolicyInstanceResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateTrafficPolicyInstanceResponse.struct_class = Types::CreateTrafficPolicyInstanceResponse

    CreateTrafficPolicyRequest.add_member(:name, Shapes::ShapeRef.new(shape: TrafficPolicyName, required: true, location_name: "Name"))
    CreateTrafficPolicyRequest.add_member(:document, Shapes::ShapeRef.new(shape: TrafficPolicyDocument, required: true, location_name: "Document"))
    CreateTrafficPolicyRequest.add_member(:comment, Shapes::ShapeRef.new(shape: TrafficPolicyComment, location_name: "Comment"))
    CreateTrafficPolicyRequest.struct_class = Types::CreateTrafficPolicyRequest

    CreateTrafficPolicyResponse.add_member(:traffic_policy, Shapes::ShapeRef.new(shape: TrafficPolicy, required: true, location_name: "TrafficPolicy"))
    CreateTrafficPolicyResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateTrafficPolicyResponse.struct_class = Types::CreateTrafficPolicyResponse

    CreateTrafficPolicyVersionRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location: "uri", location_name: "Id"))
    CreateTrafficPolicyVersionRequest.add_member(:document, Shapes::ShapeRef.new(shape: TrafficPolicyDocument, required: true, location_name: "Document"))
    CreateTrafficPolicyVersionRequest.add_member(:comment, Shapes::ShapeRef.new(shape: TrafficPolicyComment, location_name: "Comment"))
    CreateTrafficPolicyVersionRequest.struct_class = Types::CreateTrafficPolicyVersionRequest

    CreateTrafficPolicyVersionResponse.add_member(:traffic_policy, Shapes::ShapeRef.new(shape: TrafficPolicy, required: true, location_name: "TrafficPolicy"))
    CreateTrafficPolicyVersionResponse.add_member(:location, Shapes::ShapeRef.new(shape: ResourceURI, required: true, location: "header", location_name: "Location"))
    CreateTrafficPolicyVersionResponse.struct_class = Types::CreateTrafficPolicyVersionResponse

    CreateVPCAssociationAuthorizationRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    CreateVPCAssociationAuthorizationRequest.add_member(:vpc, Shapes::ShapeRef.new(shape: VPC, required: true, location_name: "VPC"))
    CreateVPCAssociationAuthorizationRequest.struct_class = Types::CreateVPCAssociationAuthorizationRequest

    CreateVPCAssociationAuthorizationResponse.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    CreateVPCAssociationAuthorizationResponse.add_member(:vpc, Shapes::ShapeRef.new(shape: VPC, required: true, location_name: "VPC"))
    CreateVPCAssociationAuthorizationResponse.struct_class = Types::CreateVPCAssociationAuthorizationResponse

    DNSSECNotFound.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    DNSSECNotFound.struct_class = Types::DNSSECNotFound

    DNSSECStatus.add_member(:serve_signature, Shapes::ShapeRef.new(shape: ServeSignature, location_name: "ServeSignature"))
    DNSSECStatus.add_member(:status_message, Shapes::ShapeRef.new(shape: SigningKeyStatusMessage, location_name: "StatusMessage"))
    DNSSECStatus.struct_class = Types::DNSSECStatus

    DeactivateKeySigningKeyRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "HostedZoneId"))
    DeactivateKeySigningKeyRequest.add_member(:name, Shapes::ShapeRef.new(shape: SigningKeyName, required: true, location: "uri", location_name: "Name"))
    DeactivateKeySigningKeyRequest.struct_class = Types::DeactivateKeySigningKeyRequest

    DeactivateKeySigningKeyResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    DeactivateKeySigningKeyResponse.struct_class = Types::DeactivateKeySigningKeyResponse

    DelegationSet.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "Id"))
    DelegationSet.add_member(:caller_reference, Shapes::ShapeRef.new(shape: Nonce, location_name: "CallerReference"))
    DelegationSet.add_member(:name_servers, Shapes::ShapeRef.new(shape: DelegationSetNameServers, required: true, location_name: "NameServers"))
    DelegationSet.struct_class = Types::DelegationSet

    DelegationSetAlreadyCreated.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    DelegationSetAlreadyCreated.struct_class = Types::DelegationSetAlreadyCreated

    DelegationSetAlreadyReusable.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    DelegationSetAlreadyReusable.struct_class = Types::DelegationSetAlreadyReusable

    DelegationSetInUse.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    DelegationSetInUse.struct_class = Types::DelegationSetInUse

    DelegationSetNameServers.member = Shapes::ShapeRef.new(shape: DNSName, location_name: "NameServer")

    DelegationSetNotAvailable.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    DelegationSetNotAvailable.struct_class = Types::DelegationSetNotAvailable

    DelegationSetNotReusable.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    DelegationSetNotReusable.struct_class = Types::DelegationSetNotReusable

    DelegationSets.member = Shapes::ShapeRef.new(shape: DelegationSet, location_name: "DelegationSet")

    DeleteCidrCollectionRequest.add_member(:id, Shapes::ShapeRef.new(shape: UUID, required: true, location: "uri", location_name: "CidrCollectionId"))
    DeleteCidrCollectionRequest.struct_class = Types::DeleteCidrCollectionRequest

    DeleteCidrCollectionResponse.struct_class = Types::DeleteCidrCollectionResponse

    DeleteHealthCheckRequest.add_member(:health_check_id, Shapes::ShapeRef.new(shape: HealthCheckId, required: true, location: "uri", location_name: "HealthCheckId"))
    DeleteHealthCheckRequest.struct_class = Types::DeleteHealthCheckRequest

    DeleteHealthCheckResponse.struct_class = Types::DeleteHealthCheckResponse

    DeleteHealthCheckSourceRequest.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, required: true, location: "uri", location_name: "HealthCheckSourceId"))
    DeleteHealthCheckSourceRequest.struct_class = Types::DeleteHealthCheckSourceRequest

    DeleteHealthCheckSourceResponse.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, required: true, location_name: "HealthCheckSourceId"))
    DeleteHealthCheckSourceResponse.add_member(:health_check_source_status, Shapes::ShapeRef.new(shape: HealthCheckSourceStatus, required: true, location_name: "HealthCheckSourceStatus"))
    DeleteHealthCheckSourceResponse.struct_class = Types::DeleteHealthCheckSourceResponse

    DeleteHostedZoneRequest.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    DeleteHostedZoneRequest.struct_class = Types::DeleteHostedZoneRequest

    DeleteHostedZoneResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    DeleteHostedZoneResponse.struct_class = Types::DeleteHostedZoneResponse

    DeleteKeySigningKeyRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "HostedZoneId"))
    DeleteKeySigningKeyRequest.add_member(:name, Shapes::ShapeRef.new(shape: SigningKeyName, required: true, location: "uri", location_name: "Name"))
    DeleteKeySigningKeyRequest.struct_class = Types::DeleteKeySigningKeyRequest

    DeleteKeySigningKeyResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    DeleteKeySigningKeyResponse.struct_class = Types::DeleteKeySigningKeyResponse

    DeleteQueryLoggingConfigRequest.add_member(:id, Shapes::ShapeRef.new(shape: QueryLoggingConfigId, required: true, location: "uri", location_name: "Id"))
    DeleteQueryLoggingConfigRequest.struct_class = Types::DeleteQueryLoggingConfigRequest

    DeleteQueryLoggingConfigResponse.struct_class = Types::DeleteQueryLoggingConfigResponse

    DeleteResourceRecordSetProtectionsRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    DeleteResourceRecordSetProtectionsRequest.add_member(:protections, Shapes::ShapeRef.new(shape: ResourceRecordSetProtectionKeyBatch, required: true, location_name: "Protections"))
    DeleteResourceRecordSetProtectionsRequest.struct_class = Types::DeleteResourceRecordSetProtectionsRequest

    DeleteResourceRecordSetProtectionsResponse.struct_class = Types::DeleteResourceRecordSetProtectionsResponse

    DeleteReusableDelegationSetRequest.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    DeleteReusableDelegationSetRequest.struct_class = Types::DeleteReusableDelegationSetRequest

    DeleteReusableDelegationSetResponse.struct_class = Types::DeleteReusableDelegationSetResponse

    DeleteTrafficPolicyInstanceRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyInstanceId, required: true, location: "uri", location_name: "Id"))
    DeleteTrafficPolicyInstanceRequest.struct_class = Types::DeleteTrafficPolicyInstanceRequest

    DeleteTrafficPolicyInstanceResponse.struct_class = Types::DeleteTrafficPolicyInstanceResponse

    DeleteTrafficPolicyRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location: "uri", location_name: "Id"))
    DeleteTrafficPolicyRequest.add_member(:version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location: "uri", location_name: "Version"))
    DeleteTrafficPolicyRequest.struct_class = Types::DeleteTrafficPolicyRequest

    DeleteTrafficPolicyResponse.struct_class = Types::DeleteTrafficPolicyResponse

    DeleteVPCAssociationAuthorizationRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    DeleteVPCAssociationAuthorizationRequest.add_member(:vpc, Shapes::ShapeRef.new(shape: VPC, required: true, location_name: "VPC"))
    DeleteVPCAssociationAuthorizationRequest.struct_class = Types::DeleteVPCAssociationAuthorizationRequest

    DeleteVPCAssociationAuthorizationResponse.struct_class = Types::DeleteVPCAssociationAuthorizationResponse

    Dimension.add_member(:name, Shapes::ShapeRef.new(shape: DimensionField, required: true, location_name: "Name"))
    Dimension.add_member(:value, Shapes::ShapeRef.new(shape: DimensionField, required: true, location_name: "Value"))
    Dimension.struct_class = Types::Dimension

    DimensionList.member = Shapes::ShapeRef.new(shape: Dimension, location_name: "Dimension")

    DisableHostedZoneDNSSECRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    DisableHostedZoneDNSSECRequest.struct_class = Types::DisableHostedZoneDNSSECRequest

    DisableHostedZoneDNSSECResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    DisableHostedZoneDNSSECResponse.struct_class = Types::DisableHostedZoneDNSSECResponse

    DisassociateVPCFromHostedZoneRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    DisassociateVPCFromHostedZoneRequest.add_member(:vpc, Shapes::ShapeRef.new(shape: VPC, required: true, location_name: "VPC"))
    DisassociateVPCFromHostedZoneRequest.add_member(:comment, Shapes::ShapeRef.new(shape: DisassociateVPCComment, location_name: "Comment"))
    DisassociateVPCFromHostedZoneRequest.struct_class = Types::DisassociateVPCFromHostedZoneRequest

    DisassociateVPCFromHostedZoneResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    DisassociateVPCFromHostedZoneResponse.struct_class = Types::DisassociateVPCFromHostedZoneResponse

    EnableHostedZoneDNSSECRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    EnableHostedZoneDNSSECRequest.struct_class = Types::EnableHostedZoneDNSSECRequest

    EnableHostedZoneDNSSECResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    EnableHostedZoneDNSSECResponse.struct_class = Types::EnableHostedZoneDNSSECResponse

    ErrorMessages.member = Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message")

    FeatureNotEnabled.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    FeatureNotEnabled.struct_class = Types::FeatureNotEnabled

    GeoLocation.add_member(:continent_code, Shapes::ShapeRef.new(shape: GeoLocationContinentCode, location_name: "ContinentCode"))
    GeoLocation.add_member(:country_code, Shapes::ShapeRef.new(shape: GeoLocationCountryCode, location_name: "CountryCode"))
    GeoLocation.add_member(:subdivision_code, Shapes::ShapeRef.new(shape: GeoLocationSubdivisionCode, location_name: "SubdivisionCode"))
    GeoLocation.struct_class = Types::GeoLocation

    GeoLocationDetails.add_member(:continent_code, Shapes::ShapeRef.new(shape: GeoLocationContinentCode, location_name: "ContinentCode"))
    GeoLocationDetails.add_member(:continent_name, Shapes::ShapeRef.new(shape: GeoLocationContinentName, location_name: "ContinentName"))
    GeoLocationDetails.add_member(:country_code, Shapes::ShapeRef.new(shape: GeoLocationCountryCode, location_name: "CountryCode"))
    GeoLocationDetails.add_member(:country_name, Shapes::ShapeRef.new(shape: GeoLocationCountryName, location_name: "CountryName"))
    GeoLocationDetails.add_member(:subdivision_code, Shapes::ShapeRef.new(shape: GeoLocationSubdivisionCode, location_name: "SubdivisionCode"))
    GeoLocationDetails.add_member(:subdivision_name, Shapes::ShapeRef.new(shape: GeoLocationSubdivisionName, location_name: "SubdivisionName"))
    GeoLocationDetails.struct_class = Types::GeoLocationDetails

    GeoLocationDetailsList.member = Shapes::ShapeRef.new(shape: GeoLocationDetails, location_name: "GeoLocationDetails")

    GeoProximityLocation.add_member(:aws_region, Shapes::ShapeRef.new(shape: AWSRegion, location_name: "AWSRegion"))
    GeoProximityLocation.add_member(:local_zone_group, Shapes::ShapeRef.new(shape: LocalZoneGroup, location_name: "LocalZoneGroup"))
    GeoProximityLocation.add_member(:coordinates, Shapes::ShapeRef.new(shape: Coordinates, location_name: "Coordinates"))
    GeoProximityLocation.add_member(:bias, Shapes::ShapeRef.new(shape: Bias, location_name: "Bias"))
    GeoProximityLocation.struct_class = Types::GeoProximityLocation

    GetAccountLimitRequest.add_member(:type, Shapes::ShapeRef.new(shape: AccountLimitType, required: true, location: "uri", location_name: "Type"))
    GetAccountLimitRequest.struct_class = Types::GetAccountLimitRequest

    GetAccountLimitResponse.add_member(:limit, Shapes::ShapeRef.new(shape: AccountLimit, required: true, location_name: "Limit"))
    GetAccountLimitResponse.add_member(:count, Shapes::ShapeRef.new(shape: UsageCount, required: true, location_name: "Count"))
    GetAccountLimitResponse.struct_class = Types::GetAccountLimitResponse

    GetChangeRequest.add_member(:id, Shapes::ShapeRef.new(shape: ChangeId, required: true, location: "uri", location_name: "Id"))
    GetChangeRequest.struct_class = Types::GetChangeRequest

    GetChangeResponse.add_member(:change_info, Shapes::ShapeRef.new(shape: ChangeInfo, required: true, location_name: "ChangeInfo"))
    GetChangeResponse.struct_class = Types::GetChangeResponse

    GetCheckerIpRangesRequest.struct_class = Types::GetCheckerIpRangesRequest

    GetCheckerIpRangesResponse.add_member(:checker_ip_ranges, Shapes::ShapeRef.new(shape: CheckerIpRanges, required: true, location_name: "CheckerIpRanges"))
    GetCheckerIpRangesResponse.struct_class = Types::GetCheckerIpRangesResponse

    GetDNSSECRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    GetDNSSECRequest.struct_class = Types::GetDNSSECRequest

    GetDNSSECResponse.add_member(:status, Shapes::ShapeRef.new(shape: DNSSECStatus, required: true, location_name: "Status"))
    GetDNSSECResponse.add_member(:key_signing_keys, Shapes::ShapeRef.new(shape: KeySigningKeys, required: true, location_name: "KeySigningKeys"))
    GetDNSSECResponse.struct_class = Types::GetDNSSECResponse

    GetGeoLocationRequest.add_member(:continent_code, Shapes::ShapeRef.new(shape: GeoLocationContinentCode, location: "querystring", location_name: "continentcode"))
    GetGeoLocationRequest.add_member(:country_code, Shapes::ShapeRef.new(shape: GeoLocationCountryCode, location: "querystring", location_name: "countrycode"))
    GetGeoLocationRequest.add_member(:subdivision_code, Shapes::ShapeRef.new(shape: GeoLocationSubdivisionCode, location: "querystring", location_name: "subdivisioncode"))
    GetGeoLocationRequest.struct_class = Types::GetGeoLocationRequest

    GetGeoLocationResponse.add_member(:geo_location_details, Shapes::ShapeRef.new(shape: GeoLocationDetails, required: true, location_name: "GeoLocationDetails"))
    GetGeoLocationResponse.struct_class = Types::GetGeoLocationResponse

    GetHealthCheckCountRequest.struct_class = Types::GetHealthCheckCountRequest

    GetHealthCheckCountResponse.add_member(:health_check_count, Shapes::ShapeRef.new(shape: HealthCheckCount, required: true, location_name: "HealthCheckCount"))
    GetHealthCheckCountResponse.struct_class = Types::GetHealthCheckCountResponse

    GetHealthCheckLastFailureReasonRequest.add_member(:health_check_id, Shapes::ShapeRef.new(shape: HealthCheckId, required: true, location: "uri", location_name: "HealthCheckId"))
    GetHealthCheckLastFailureReasonRequest.struct_class = Types::GetHealthCheckLastFailureReasonRequest

    GetHealthCheckLastFailureReasonResponse.add_member(:health_check_observations, Shapes::ShapeRef.new(shape: HealthCheckObservations, required: true, location_name: "HealthCheckObservations"))
    GetHealthCheckLastFailureReasonResponse.struct_class = Types::GetHealthCheckLastFailureReasonResponse

    GetHealthCheckRequest.add_member(:health_check_id, Shapes::ShapeRef.new(shape: HealthCheckId, required: true, location: "uri", location_name: "HealthCheckId"))
    GetHealthCheckRequest.struct_class = Types::GetHealthCheckRequest

    GetHealthCheckResponse.add_member(:health_check, Shapes::ShapeRef.new(shape: HealthCheck, required: true, location_name: "HealthCheck"))
    GetHealthCheckResponse.struct_class = Types::GetHealthCheckResponse

    GetHealthCheckSourceRequest.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, required: true, location: "uri", location_name: "HealthCheckSourceId"))
    GetHealthCheckSourceRequest.struct_class = Types::GetHealthCheckSourceRequest

    GetHealthCheckSourceResponse.add_member(:health_check_source, Shapes::ShapeRef.new(shape: HealthCheckSource, required: true, location_name: "HealthCheckSource"))
    GetHealthCheckSourceResponse.struct_class = Types::GetHealthCheckSourceResponse

    GetHealthCheckStatusRequest.add_member(:health_check_id, Shapes::ShapeRef.new(shape: HealthCheckId, required: true, location: "uri", location_name: "HealthCheckId"))
    GetHealthCheckStatusRequest.struct_class = Types::GetHealthCheckStatusRequest

    GetHealthCheckStatusResponse.add_member(:health_check_observations, Shapes::ShapeRef.new(shape: HealthCheckObservations, required: true, location_name: "HealthCheckObservations"))
    GetHealthCheckStatusResponse.struct_class = Types::GetHealthCheckStatusResponse

    GetHostedZoneChangeBatchRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    GetHostedZoneChangeBatchRequest.add_member(:change_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "ChangeId"))
    GetHostedZoneChangeBatchRequest.struct_class = Types::GetHostedZoneChangeBatchRequest

    GetHostedZoneChangeBatchResponse.add_member(:change_batch_summary, Shapes::ShapeRef.new(shape: ChangeBatchSummary, required: true, location_name: "ChangeBatchSummary"))
    GetHostedZoneChangeBatchResponse.add_member(:change_batch, Shapes::ShapeRef.new(shape: ChangeBatch, required: true, location_name: "ChangeBatch"))
    GetHostedZoneChangeBatchResponse.struct_class = Types::GetHostedZoneChangeBatchResponse

    GetHostedZoneCountRequest.struct_class = Types::GetHostedZoneCountRequest

    GetHostedZoneCountResponse.add_member(:hosted_zone_count, Shapes::ShapeRef.new(shape: HostedZoneCount, required: true, location_name: "HostedZoneCount"))
    GetHostedZoneCountResponse.struct_class = Types::GetHostedZoneCountResponse

    GetHostedZoneLimitRequest.add_member(:type, Shapes::ShapeRef.new(shape: HostedZoneLimitType, required: true, location: "uri", location_name: "Type"))
    GetHostedZoneLimitRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    GetHostedZoneLimitRequest.struct_class = Types::GetHostedZoneLimitRequest

    GetHostedZoneLimitResponse.add_member(:limit, Shapes::ShapeRef.new(shape: HostedZoneLimit, required: true, location_name: "Limit"))
    GetHostedZoneLimitResponse.add_member(:count, Shapes::ShapeRef.new(shape: UsageCount, required: true, location_name: "Count"))
    GetHostedZoneLimitResponse.struct_class = Types::GetHostedZoneLimitResponse

    GetHostedZoneRequest.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    GetHostedZoneRequest.struct_class = Types::GetHostedZoneRequest

    GetHostedZoneResponse.add_member(:hosted_zone, Shapes::ShapeRef.new(shape: HostedZone, required: true, location_name: "HostedZone"))
    GetHostedZoneResponse.add_member(:delegation_set, Shapes::ShapeRef.new(shape: DelegationSet, location_name: "DelegationSet"))
    GetHostedZoneResponse.add_member(:vp_cs, Shapes::ShapeRef.new(shape: VPCs, location_name: "VPCs"))
    GetHostedZoneResponse.struct_class = Types::GetHostedZoneResponse

    GetQueryLoggingConfigRequest.add_member(:id, Shapes::ShapeRef.new(shape: QueryLoggingConfigId, required: true, location: "uri", location_name: "Id"))
    GetQueryLoggingConfigRequest.struct_class = Types::GetQueryLoggingConfigRequest

    GetQueryLoggingConfigResponse.add_member(:query_logging_config, Shapes::ShapeRef.new(shape: QueryLoggingConfig, required: true, location_name: "QueryLoggingConfig"))
    GetQueryLoggingConfigResponse.struct_class = Types::GetQueryLoggingConfigResponse

    GetReusableDelegationSetLimitRequest.add_member(:type, Shapes::ShapeRef.new(shape: ReusableDelegationSetLimitType, required: true, location: "uri", location_name: "Type"))
    GetReusableDelegationSetLimitRequest.add_member(:delegation_set_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    GetReusableDelegationSetLimitRequest.struct_class = Types::GetReusableDelegationSetLimitRequest

    GetReusableDelegationSetLimitResponse.add_member(:limit, Shapes::ShapeRef.new(shape: ReusableDelegationSetLimit, required: true, location_name: "Limit"))
    GetReusableDelegationSetLimitResponse.add_member(:count, Shapes::ShapeRef.new(shape: UsageCount, required: true, location_name: "Count"))
    GetReusableDelegationSetLimitResponse.struct_class = Types::GetReusableDelegationSetLimitResponse

    GetReusableDelegationSetRequest.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    GetReusableDelegationSetRequest.struct_class = Types::GetReusableDelegationSetRequest

    GetReusableDelegationSetResponse.add_member(:delegation_set, Shapes::ShapeRef.new(shape: DelegationSet, required: true, location_name: "DelegationSet"))
    GetReusableDelegationSetResponse.struct_class = Types::GetReusableDelegationSetResponse

    GetTrafficPolicyInstanceCountRequest.struct_class = Types::GetTrafficPolicyInstanceCountRequest

    GetTrafficPolicyInstanceCountResponse.add_member(:traffic_policy_instance_count, Shapes::ShapeRef.new(shape: TrafficPolicyInstanceCount, required: true, location_name: "TrafficPolicyInstanceCount"))
    GetTrafficPolicyInstanceCountResponse.struct_class = Types::GetTrafficPolicyInstanceCountResponse

    GetTrafficPolicyInstanceRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyInstanceId, required: true, location: "uri", location_name: "Id"))
    GetTrafficPolicyInstanceRequest.struct_class = Types::GetTrafficPolicyInstanceRequest

    GetTrafficPolicyInstanceResponse.add_member(:traffic_policy_instance, Shapes::ShapeRef.new(shape: TrafficPolicyInstance, required: true, location_name: "TrafficPolicyInstance"))
    GetTrafficPolicyInstanceResponse.struct_class = Types::GetTrafficPolicyInstanceResponse

    GetTrafficPolicyRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location: "uri", location_name: "Id"))
    GetTrafficPolicyRequest.add_member(:version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location: "uri", location_name: "Version"))
    GetTrafficPolicyRequest.struct_class = Types::GetTrafficPolicyRequest

    GetTrafficPolicyResponse.add_member(:traffic_policy, Shapes::ShapeRef.new(shape: TrafficPolicy, required: true, location_name: "TrafficPolicy"))
    GetTrafficPolicyResponse.struct_class = Types::GetTrafficPolicyResponse

    HealthCheck.add_member(:id, Shapes::ShapeRef.new(shape: HealthCheckId, required: true, location_name: "Id"))
    HealthCheck.add_member(:caller_reference, Shapes::ShapeRef.new(shape: HealthCheckNonce, required: true, location_name: "CallerReference"))
    HealthCheck.add_member(:linked_service, Shapes::ShapeRef.new(shape: LinkedService, location_name: "LinkedService"))
    HealthCheck.add_member(:health_check_config, Shapes::ShapeRef.new(shape: HealthCheckConfig, required: true, location_name: "HealthCheckConfig"))
    HealthCheck.add_member(:health_check_version, Shapes::ShapeRef.new(shape: HealthCheckVersion, required: true, location_name: "HealthCheckVersion"))
    HealthCheck.add_member(:cloud_watch_alarm_configuration, Shapes::ShapeRef.new(shape: CloudWatchAlarmConfiguration, location_name: "CloudWatchAlarmConfiguration"))
    HealthCheck.struct_class = Types::HealthCheck

    HealthCheckAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HealthCheckAlreadyExists.struct_class = Types::HealthCheckAlreadyExists

    HealthCheckConfig.add_member(:ip_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "IPAddress"))
    HealthCheckConfig.add_member(:port, Shapes::ShapeRef.new(shape: Port, location_name: "Port"))
    HealthCheckConfig.add_member(:type, Shapes::ShapeRef.new(shape: HealthCheckType, required: true, location_name: "Type"))
    HealthCheckConfig.add_member(:resource_path, Shapes::ShapeRef.new(shape: ResourcePath, location_name: "ResourcePath"))
    HealthCheckConfig.add_member(:fully_qualified_domain_name, Shapes::ShapeRef.new(shape: FullyQualifiedDomainName, location_name: "FullyQualifiedDomainName"))
    HealthCheckConfig.add_member(:search_string, Shapes::ShapeRef.new(shape: SearchString, location_name: "SearchString"))
    HealthCheckConfig.add_member(:request_interval, Shapes::ShapeRef.new(shape: RequestInterval, location_name: "RequestInterval"))
    HealthCheckConfig.add_member(:failure_threshold, Shapes::ShapeRef.new(shape: FailureThreshold, location_name: "FailureThreshold"))
    HealthCheckConfig.add_member(:measure_latency, Shapes::ShapeRef.new(shape: MeasureLatency, location_name: "MeasureLatency"))
    HealthCheckConfig.add_member(:inverted, Shapes::ShapeRef.new(shape: Inverted, location_name: "Inverted"))
    HealthCheckConfig.add_member(:disabled, Shapes::ShapeRef.new(shape: Disabled, location_name: "Disabled"))
    HealthCheckConfig.add_member(:health_threshold, Shapes::ShapeRef.new(shape: HealthThreshold, location_name: "HealthThreshold"))
    HealthCheckConfig.add_member(:child_health_checks, Shapes::ShapeRef.new(shape: ChildHealthCheckList, location_name: "ChildHealthChecks"))
    HealthCheckConfig.add_member(:enable_sni, Shapes::ShapeRef.new(shape: EnableSNI, location_name: "EnableSNI"))
    HealthCheckConfig.add_member(:regions, Shapes::ShapeRef.new(shape: HealthCheckRegionList, location_name: "Regions"))
    HealthCheckConfig.add_member(:alarm_identifier, Shapes::ShapeRef.new(shape: AlarmIdentifier, location_name: "AlarmIdentifier"))
    HealthCheckConfig.add_member(:insufficient_data_health_status, Shapes::ShapeRef.new(shape: InsufficientDataHealthStatus, location_name: "InsufficientDataHealthStatus"))
    HealthCheckConfig.add_member(:routing_control_arn, Shapes::ShapeRef.new(shape: RoutingControlArn, location_name: "RoutingControlArn"))
    HealthCheckConfig.add_member(:endpoint_type, Shapes::ShapeRef.new(shape: EndpointType, location_name: "EndpointType"))
    HealthCheckConfig.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, location_name: "HealthCheckSourceId"))
    HealthCheckConfig.struct_class = Types::HealthCheckConfig

    HealthCheckInUse.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HealthCheckInUse.struct_class = Types::HealthCheckInUse

    HealthCheckObservation.add_member(:region, Shapes::ShapeRef.new(shape: HealthCheckRegion, location_name: "Region"))
    HealthCheckObservation.add_member(:ip_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "IPAddress"))
    HealthCheckObservation.add_member(:status_report, Shapes::ShapeRef.new(shape: StatusReport, location_name: "StatusReport"))
    HealthCheckObservation.struct_class = Types::HealthCheckObservation

    HealthCheckObservations.member = Shapes::ShapeRef.new(shape: HealthCheckObservation, location_name: "HealthCheckObservation")

    HealthCheckRegionList.member = Shapes::ShapeRef.new(shape: HealthCheckRegion, location_name: "Region")

    HealthCheckSource.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, required: true, location_name: "HealthCheckSourceId"))
    HealthCheckSource.add_member(:health_check_source_status, Shapes::ShapeRef.new(shape: HealthCheckSourceStatus, required: true, location_name: "HealthCheckSourceStatus"))
    HealthCheckSource.add_member(:health_check_source_config, Shapes::ShapeRef.new(shape: HealthCheckSourceConfig, required: true, location_name: "HealthCheckSourceConfig"))
    HealthCheckSource.add_member(:status_reason_code, Shapes::ShapeRef.new(shape: HealthCheckSourceStatusReasonCode, location_name: "StatusReasonCode"))
    HealthCheckSource.add_member(:status_reason, Shapes::ShapeRef.new(shape: HealthCheckSourceStatusReason, location_name: "StatusReason"))
    HealthCheckSource.struct_class = Types::HealthCheckSource

    HealthCheckSourceAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HealthCheckSourceAlreadyExists.struct_class = Types::HealthCheckSourceAlreadyExists

    HealthCheckSourceConfig.add_member(:vpc_id, Shapes::ShapeRef.new(shape: VPCId, required: true, location_name: "VpcId"))
    HealthCheckSourceConfig.add_member(:subnet_configuration_list, Shapes::ShapeRef.new(shape: SubnetConfigurationList, required: true, location_name: "SubnetConfigurationList"))
    HealthCheckSourceConfig.struct_class = Types::HealthCheckSourceConfig

    HealthCheckSources.member = Shapes::ShapeRef.new(shape: HealthCheckSource, location_name: "HealthCheckSource")

    HealthCheckVersionMismatch.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HealthCheckVersionMismatch.struct_class = Types::HealthCheckVersionMismatch

    HealthChecks.member = Shapes::ShapeRef.new(shape: HealthCheck, location_name: "HealthCheck")

    HostedZone.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "Id"))
    HostedZone.add_member(:name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "Name"))
    HostedZone.add_member(:caller_reference, Shapes::ShapeRef.new(shape: Nonce, required: true, location_name: "CallerReference"))
    HostedZone.add_member(:config, Shapes::ShapeRef.new(shape: HostedZoneConfig, location_name: "Config"))
    HostedZone.add_member(:resource_record_set_count, Shapes::ShapeRef.new(shape: HostedZoneRRSetCount, location_name: "ResourceRecordSetCount"))
    HostedZone.add_member(:linked_service, Shapes::ShapeRef.new(shape: LinkedService, location_name: "LinkedService"))
    HostedZone.add_member(:features, Shapes::ShapeRef.new(shape: HostedZoneFeatures, location_name: "Features"))
    HostedZone.struct_class = Types::HostedZone

    HostedZoneAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HostedZoneAlreadyExists.struct_class = Types::HostedZoneAlreadyExists

    HostedZoneConfig.add_member(:comment, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Comment"))
    HostedZoneConfig.add_member(:private_zone, Shapes::ShapeRef.new(shape: IsPrivateZone, location_name: "PrivateZone"))
    HostedZoneConfig.add_member(:hosted_zone_tier, Shapes::ShapeRef.new(shape: HostedZoneTier, location_name: "HostedZoneTier"))
    HostedZoneConfig.struct_class = Types::HostedZoneConfig

    HostedZoneFailureReasons.add_member(:accelerated_recovery, Shapes::ShapeRef.new(shape: FailureReason, location_name: "AcceleratedRecovery"))
    HostedZoneFailureReasons.struct_class = Types::HostedZoneFailureReasons

    HostedZoneFeatures.add_member(:accelerated_recovery_status, Shapes::ShapeRef.new(shape: AcceleratedRecoveryStatus, location_name: "AcceleratedRecoveryStatus"))
    HostedZoneFeatures.add_member(:public_dns_fallback_status, Shapes::ShapeRef.new(shape: FeatureStatus, location_name: "PublicDNSFallbackStatus"))
    HostedZoneFeatures.add_member(:change_history, Shapes::ShapeRef.new(shape: ChangeHistoryFeature, location_name: "ChangeHistory"))
    HostedZoneFeatures.add_member(:failure_reasons, Shapes::ShapeRef.new(shape: HostedZoneFailureReasons, location_name: "FailureReasons"))
    HostedZoneFeatures.add_member(:change_guardrails, Shapes::ShapeRef.new(shape: ChangeGuardrails, location_name: "ChangeGuardrails"))
    HostedZoneFeatures.struct_class = Types::HostedZoneFeatures

    HostedZoneLimit.add_member(:type, Shapes::ShapeRef.new(shape: HostedZoneLimitType, required: true, location_name: "Type"))
    HostedZoneLimit.add_member(:value, Shapes::ShapeRef.new(shape: LimitValue, required: true, location_name: "Value"))
    HostedZoneLimit.struct_class = Types::HostedZoneLimit

    HostedZoneNotEmpty.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HostedZoneNotEmpty.struct_class = Types::HostedZoneNotEmpty

    HostedZoneNotFound.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HostedZoneNotFound.struct_class = Types::HostedZoneNotFound

    HostedZoneNotPrivate.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HostedZoneNotPrivate.struct_class = Types::HostedZoneNotPrivate

    HostedZoneOwner.add_member(:owning_account, Shapes::ShapeRef.new(shape: AWSAccountID, location_name: "OwningAccount"))
    HostedZoneOwner.add_member(:owning_service, Shapes::ShapeRef.new(shape: HostedZoneOwningService, location_name: "OwningService"))
    HostedZoneOwner.struct_class = Types::HostedZoneOwner

    HostedZonePartiallyDelegated.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    HostedZonePartiallyDelegated.struct_class = Types::HostedZonePartiallyDelegated

    HostedZoneSummaries.member = Shapes::ShapeRef.new(shape: HostedZoneSummary, location_name: "HostedZoneSummary")

    HostedZoneSummary.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    HostedZoneSummary.add_member(:name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "Name"))
    HostedZoneSummary.add_member(:owner, Shapes::ShapeRef.new(shape: HostedZoneOwner, required: true, location_name: "Owner"))
    HostedZoneSummary.struct_class = Types::HostedZoneSummary

    HostedZones.member = Shapes::ShapeRef.new(shape: HostedZone, location_name: "HostedZone")

    IncompatibleVersion.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    IncompatibleVersion.struct_class = Types::IncompatibleVersion

    InsufficientCloudWatchLogsResourcePolicy.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InsufficientCloudWatchLogsResourcePolicy.struct_class = Types::InsufficientCloudWatchLogsResourcePolicy

    InvalidArgument.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidArgument.struct_class = Types::InvalidArgument

    InvalidChangeBatch.add_member(:messages, Shapes::ShapeRef.new(shape: ErrorMessages, location_name: "messages"))
    InvalidChangeBatch.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidChangeBatch.struct_class = Types::InvalidChangeBatch

    InvalidDomainName.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidDomainName.struct_class = Types::InvalidDomainName

    InvalidInput.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidInput.struct_class = Types::InvalidInput

    InvalidKMSArn.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidKMSArn.struct_class = Types::InvalidKMSArn

    InvalidKeySigningKeyName.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidKeySigningKeyName.struct_class = Types::InvalidKeySigningKeyName

    InvalidKeySigningKeyStatus.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidKeySigningKeyStatus.struct_class = Types::InvalidKeySigningKeyStatus

    InvalidPaginationToken.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidPaginationToken.struct_class = Types::InvalidPaginationToken

    InvalidResourceRecordSetProtectionBatch.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    InvalidResourceRecordSetProtectionBatch.add_member(:errors, Shapes::ShapeRef.new(shape: ProtectionErrors, required: true, location_name: "Errors"))
    InvalidResourceRecordSetProtectionBatch.struct_class = Types::InvalidResourceRecordSetProtectionBatch

    InvalidSigningStatus.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidSigningStatus.struct_class = Types::InvalidSigningStatus

    InvalidTrafficPolicyDocument.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidTrafficPolicyDocument.struct_class = Types::InvalidTrafficPolicyDocument

    InvalidVPCId.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    InvalidVPCId.struct_class = Types::InvalidVPCId

    KeySigningKey.add_member(:name, Shapes::ShapeRef.new(shape: SigningKeyName, location_name: "Name"))
    KeySigningKey.add_member(:kms_arn, Shapes::ShapeRef.new(shape: SigningKeyString, location_name: "KmsArn"))
    KeySigningKey.add_member(:flag, Shapes::ShapeRef.new(shape: SigningKeyInteger, location_name: "Flag"))
    KeySigningKey.add_member(:signing_algorithm_mnemonic, Shapes::ShapeRef.new(shape: SigningKeyString, location_name: "SigningAlgorithmMnemonic"))
    KeySigningKey.add_member(:signing_algorithm_type, Shapes::ShapeRef.new(shape: SigningKeyInteger, location_name: "SigningAlgorithmType"))
    KeySigningKey.add_member(:digest_algorithm_mnemonic, Shapes::ShapeRef.new(shape: SigningKeyString, location_name: "DigestAlgorithmMnemonic"))
    KeySigningKey.add_member(:digest_algorithm_type, Shapes::ShapeRef.new(shape: SigningKeyInteger, location_name: "DigestAlgorithmType"))
    KeySigningKey.add_member(:key_tag, Shapes::ShapeRef.new(shape: SigningKeyTag, location_name: "KeyTag"))
    KeySigningKey.add_member(:digest_value, Shapes::ShapeRef.new(shape: SigningKeyString, location_name: "DigestValue"))
    KeySigningKey.add_member(:public_key, Shapes::ShapeRef.new(shape: SigningKeyString, location_name: "PublicKey"))
    KeySigningKey.add_member(:ds_record, Shapes::ShapeRef.new(shape: SigningKeyString, location_name: "DSRecord"))
    KeySigningKey.add_member(:dnskey_record, Shapes::ShapeRef.new(shape: SigningKeyString, location_name: "DNSKEYRecord"))
    KeySigningKey.add_member(:status, Shapes::ShapeRef.new(shape: SigningKeyStatus, location_name: "Status"))
    KeySigningKey.add_member(:status_message, Shapes::ShapeRef.new(shape: SigningKeyStatusMessage, location_name: "StatusMessage"))
    KeySigningKey.add_member(:created_date, Shapes::ShapeRef.new(shape: TimeStamp, location_name: "CreatedDate"))
    KeySigningKey.add_member(:last_modified_date, Shapes::ShapeRef.new(shape: TimeStamp, location_name: "LastModifiedDate"))
    KeySigningKey.struct_class = Types::KeySigningKey

    KeySigningKeyAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    KeySigningKeyAlreadyExists.struct_class = Types::KeySigningKeyAlreadyExists

    KeySigningKeyInParentDSRecord.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    KeySigningKeyInParentDSRecord.struct_class = Types::KeySigningKeyInParentDSRecord

    KeySigningKeyInUse.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    KeySigningKeyInUse.struct_class = Types::KeySigningKeyInUse

    KeySigningKeyWithActiveStatusNotFound.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    KeySigningKeyWithActiveStatusNotFound.struct_class = Types::KeySigningKeyWithActiveStatusNotFound

    KeySigningKeys.member = Shapes::ShapeRef.new(shape: KeySigningKey)

    LastVPCAssociation.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    LastVPCAssociation.struct_class = Types::LastVPCAssociation

    LimitsExceeded.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    LimitsExceeded.struct_class = Types::LimitsExceeded

    LinkedService.add_member(:service_principal, Shapes::ShapeRef.new(shape: ServicePrincipal, location_name: "ServicePrincipal"))
    LinkedService.add_member(:description, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Description"))
    LinkedService.struct_class = Types::LinkedService

    ListCidrBlocksRequest.add_member(:collection_id, Shapes::ShapeRef.new(shape: UUID, required: true, location: "uri", location_name: "CidrCollectionId"))
    ListCidrBlocksRequest.add_member(:location_name, Shapes::ShapeRef.new(shape: CidrLocationNameDefaultNotAllowed, location: "querystring", location_name: "location"))
    ListCidrBlocksRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListCidrBlocksRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListCidrBlocksRequest.struct_class = Types::ListCidrBlocksRequest

    ListCidrBlocksResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListCidrBlocksResponse.add_member(:cidr_blocks, Shapes::ShapeRef.new(shape: CidrBlockSummaries, location_name: "CidrBlocks"))
    ListCidrBlocksResponse.struct_class = Types::ListCidrBlocksResponse

    ListCidrCollectionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListCidrCollectionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListCidrCollectionsRequest.struct_class = Types::ListCidrCollectionsRequest

    ListCidrCollectionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListCidrCollectionsResponse.add_member(:cidr_collections, Shapes::ShapeRef.new(shape: CollectionSummaries, location_name: "CidrCollections"))
    ListCidrCollectionsResponse.struct_class = Types::ListCidrCollectionsResponse

    ListCidrLocationsRequest.add_member(:collection_id, Shapes::ShapeRef.new(shape: UUID, required: true, location: "uri", location_name: "CidrCollectionId"))
    ListCidrLocationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListCidrLocationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListCidrLocationsRequest.struct_class = Types::ListCidrLocationsRequest

    ListCidrLocationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListCidrLocationsResponse.add_member(:cidr_locations, Shapes::ShapeRef.new(shape: LocationSummaries, location_name: "CidrLocations"))
    ListCidrLocationsResponse.struct_class = Types::ListCidrLocationsResponse

    ListGeoLocationsRequest.add_member(:start_continent_code, Shapes::ShapeRef.new(shape: GeoLocationContinentCode, location: "querystring", location_name: "startcontinentcode"))
    ListGeoLocationsRequest.add_member(:start_country_code, Shapes::ShapeRef.new(shape: GeoLocationCountryCode, location: "querystring", location_name: "startcountrycode"))
    ListGeoLocationsRequest.add_member(:start_subdivision_code, Shapes::ShapeRef.new(shape: GeoLocationSubdivisionCode, location: "querystring", location_name: "startsubdivisioncode"))
    ListGeoLocationsRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListGeoLocationsRequest.struct_class = Types::ListGeoLocationsRequest

    ListGeoLocationsResponse.add_member(:geo_location_details_list, Shapes::ShapeRef.new(shape: GeoLocationDetailsList, required: true, location_name: "GeoLocationDetailsList"))
    ListGeoLocationsResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListGeoLocationsResponse.add_member(:next_continent_code, Shapes::ShapeRef.new(shape: GeoLocationContinentCode, location_name: "NextContinentCode"))
    ListGeoLocationsResponse.add_member(:next_country_code, Shapes::ShapeRef.new(shape: GeoLocationCountryCode, location_name: "NextCountryCode"))
    ListGeoLocationsResponse.add_member(:next_subdivision_code, Shapes::ShapeRef.new(shape: GeoLocationSubdivisionCode, location_name: "NextSubdivisionCode"))
    ListGeoLocationsResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListGeoLocationsResponse.struct_class = Types::ListGeoLocationsResponse

    ListHealthCheckSourcesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PageMarker, location: "querystring", location_name: "nexttoken"))
    ListHealthCheckSourcesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListHealthCheckSourcesRequest.struct_class = Types::ListHealthCheckSourcesRequest

    ListHealthCheckSourcesResponse.add_member(:health_check_sources, Shapes::ShapeRef.new(shape: HealthCheckSources, required: true, location_name: "HealthCheckSources"))
    ListHealthCheckSourcesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PageMarker, location_name: "NextToken"))
    ListHealthCheckSourcesResponse.struct_class = Types::ListHealthCheckSourcesResponse

    ListHealthChecksBySourceRequest.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, required: true, location: "uri", location_name: "HealthCheckSourceId"))
    ListHealthChecksBySourceRequest.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, location: "querystring", location_name: "marker"))
    ListHealthChecksBySourceRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListHealthChecksBySourceRequest.struct_class = Types::ListHealthChecksBySourceRequest

    ListHealthChecksBySourceResponse.add_member(:health_checks, Shapes::ShapeRef.new(shape: HealthChecks, required: true, location_name: "HealthChecks"))
    ListHealthChecksBySourceResponse.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, location_name: "Marker"))
    ListHealthChecksBySourceResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListHealthChecksBySourceResponse.add_member(:next_marker, Shapes::ShapeRef.new(shape: PageMarker, location_name: "NextMarker"))
    ListHealthChecksBySourceResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListHealthChecksBySourceResponse.struct_class = Types::ListHealthChecksBySourceResponse

    ListHealthChecksRequest.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, location: "querystring", location_name: "marker"))
    ListHealthChecksRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListHealthChecksRequest.struct_class = Types::ListHealthChecksRequest

    ListHealthChecksResponse.add_member(:health_checks, Shapes::ShapeRef.new(shape: HealthChecks, required: true, location_name: "HealthChecks"))
    ListHealthChecksResponse.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, required: true, location_name: "Marker"))
    ListHealthChecksResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListHealthChecksResponse.add_member(:next_marker, Shapes::ShapeRef.new(shape: PageMarker, location_name: "NextMarker"))
    ListHealthChecksResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListHealthChecksResponse.struct_class = Types::ListHealthChecksResponse

    ListHostedZoneChangeBatchesRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    ListHostedZoneChangeBatchesRequest.add_member(:submitted_after, Shapes::ShapeRef.new(shape: ChangeHistoryTimeBound, location: "querystring", location_name: "submittedafter"))
    ListHostedZoneChangeBatchesRequest.add_member(:submitted_before, Shapes::ShapeRef.new(shape: ChangeHistoryTimeBound, location: "querystring", location_name: "submittedbefore"))
    ListHostedZoneChangeBatchesRequest.add_member(:start_after_change_id, Shapes::ShapeRef.new(shape: ResourceId, location: "querystring", location_name: "startafterchangeid"))
    ListHostedZoneChangeBatchesRequest.add_member(:sort_order, Shapes::ShapeRef.new(shape: ChangeHistorySortOrder, location: "querystring", location_name: "sortorder"))
    ListHostedZoneChangeBatchesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListHostedZoneChangeBatchesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListHostedZoneChangeBatchesRequest.struct_class = Types::ListHostedZoneChangeBatchesRequest

    ListHostedZoneChangeBatchesResponse.add_member(:change_batch_summaries, Shapes::ShapeRef.new(shape: ChangeBatchSummaries, required: true, location_name: "ChangeBatchSummaries"))
    ListHostedZoneChangeBatchesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListHostedZoneChangeBatchesResponse.struct_class = Types::ListHostedZoneChangeBatchesResponse

    ListHostedZonesByNameRequest.add_member(:dns_name, Shapes::ShapeRef.new(shape: DNSName, location: "querystring", location_name: "dnsname"))
    ListHostedZonesByNameRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, location: "querystring", location_name: "hostedzoneid"))
    ListHostedZonesByNameRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListHostedZonesByNameRequest.struct_class = Types::ListHostedZonesByNameRequest

    ListHostedZonesByNameResponse.add_member(:hosted_zones, Shapes::ShapeRef.new(shape: HostedZones, required: true, location_name: "HostedZones"))
    ListHostedZonesByNameResponse.add_member(:dns_name, Shapes::ShapeRef.new(shape: DNSName, location_name: "DNSName"))
    ListHostedZonesByNameResponse.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "HostedZoneId"))
    ListHostedZonesByNameResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListHostedZonesByNameResponse.add_member(:next_dns_name, Shapes::ShapeRef.new(shape: DNSName, location_name: "NextDNSName"))
    ListHostedZonesByNameResponse.add_member(:next_hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, location_name: "NextHostedZoneId"))
    ListHostedZonesByNameResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListHostedZonesByNameResponse.struct_class = Types::ListHostedZonesByNameResponse

    ListHostedZonesByVPCRequest.add_member(:vpc_id, Shapes::ShapeRef.new(shape: VPCId, required: true, location: "querystring", location_name: "vpcid"))
    ListHostedZonesByVPCRequest.add_member(:vpc_region, Shapes::ShapeRef.new(shape: VPCRegion, required: true, location: "querystring", location_name: "vpcregion"))
    ListHostedZonesByVPCRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListHostedZonesByVPCRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListHostedZonesByVPCRequest.struct_class = Types::ListHostedZonesByVPCRequest

    ListHostedZonesByVPCResponse.add_member(:hosted_zone_summaries, Shapes::ShapeRef.new(shape: HostedZoneSummaries, required: true, location_name: "HostedZoneSummaries"))
    ListHostedZonesByVPCResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListHostedZonesByVPCResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListHostedZonesByVPCResponse.struct_class = Types::ListHostedZonesByVPCResponse

    ListHostedZonesRequest.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, location: "querystring", location_name: "marker"))
    ListHostedZonesRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListHostedZonesRequest.add_member(:delegation_set_id, Shapes::ShapeRef.new(shape: ResourceId, location: "querystring", location_name: "delegationsetid"))
    ListHostedZonesRequest.add_member(:hosted_zone_type, Shapes::ShapeRef.new(shape: HostedZoneType, location: "querystring", location_name: "hostedzonetype"))
    ListHostedZonesRequest.struct_class = Types::ListHostedZonesRequest

    ListHostedZonesResponse.add_member(:hosted_zones, Shapes::ShapeRef.new(shape: HostedZones, required: true, location_name: "HostedZones"))
    ListHostedZonesResponse.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, required: true, location_name: "Marker"))
    ListHostedZonesResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListHostedZonesResponse.add_member(:next_marker, Shapes::ShapeRef.new(shape: PageMarker, location_name: "NextMarker"))
    ListHostedZonesResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListHostedZonesResponse.struct_class = Types::ListHostedZonesResponse

    ListQueryLoggingConfigsRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, location: "querystring", location_name: "hostedzoneid"))
    ListQueryLoggingConfigsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListQueryLoggingConfigsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListQueryLoggingConfigsRequest.struct_class = Types::ListQueryLoggingConfigsRequest

    ListQueryLoggingConfigsResponse.add_member(:query_logging_configs, Shapes::ShapeRef.new(shape: QueryLoggingConfigs, required: true, location_name: "QueryLoggingConfigs"))
    ListQueryLoggingConfigsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListQueryLoggingConfigsResponse.struct_class = Types::ListQueryLoggingConfigsResponse

    ListResourceRecordSetChangesRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    ListResourceRecordSetChangesRequest.add_member(:record_name, Shapes::ShapeRef.new(shape: DNSName, location: "querystring", location_name: "recordname"))
    ListResourceRecordSetChangesRequest.add_member(:record_type, Shapes::ShapeRef.new(shape: RRType, location: "querystring", location_name: "recordtype"))
    ListResourceRecordSetChangesRequest.add_member(:submitted_after, Shapes::ShapeRef.new(shape: ChangeHistoryTimeBound, location: "querystring", location_name: "submittedafter"))
    ListResourceRecordSetChangesRequest.add_member(:submitted_before, Shapes::ShapeRef.new(shape: ChangeHistoryTimeBound, location: "querystring", location_name: "submittedbefore"))
    ListResourceRecordSetChangesRequest.add_member(:sort_order, Shapes::ShapeRef.new(shape: ChangeHistorySortOrder, location: "querystring", location_name: "sortorder"))
    ListResourceRecordSetChangesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListResourceRecordSetChangesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListResourceRecordSetChangesRequest.struct_class = Types::ListResourceRecordSetChangesRequest

    ListResourceRecordSetChangesResponse.add_member(:resource_record_set_changes, Shapes::ShapeRef.new(shape: ResourceRecordSetChanges, required: true, location_name: "ResourceRecordSetChanges"))
    ListResourceRecordSetChangesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListResourceRecordSetChangesResponse.struct_class = Types::ListResourceRecordSetChangesResponse

    ListResourceRecordSetProtectionsRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    ListResourceRecordSetProtectionsRequest.add_member(:start_record_name, Shapes::ShapeRef.new(shape: DNSName, location: "querystring", location_name: "name"))
    ListResourceRecordSetProtectionsRequest.add_member(:start_record_type, Shapes::ShapeRef.new(shape: RRType, location: "querystring", location_name: "type"))
    ListResourceRecordSetProtectionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListResourceRecordSetProtectionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListResourceRecordSetProtectionsRequest.struct_class = Types::ListResourceRecordSetProtectionsRequest

    ListResourceRecordSetProtectionsResponse.add_member(:resource_record_set_protections, Shapes::ShapeRef.new(shape: ResourceRecordSetProtections, required: true, location_name: "ResourceRecordSetProtections"))
    ListResourceRecordSetProtectionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListResourceRecordSetProtectionsResponse.struct_class = Types::ListResourceRecordSetProtectionsResponse

    ListResourceRecordSetsRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    ListResourceRecordSetsRequest.add_member(:start_record_name, Shapes::ShapeRef.new(shape: DNSName, location: "querystring", location_name: "name"))
    ListResourceRecordSetsRequest.add_member(:start_record_type, Shapes::ShapeRef.new(shape: RRType, location: "querystring", location_name: "type"))
    ListResourceRecordSetsRequest.add_member(:start_record_identifier, Shapes::ShapeRef.new(shape: ResourceRecordSetIdentifier, location: "querystring", location_name: "identifier"))
    ListResourceRecordSetsRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListResourceRecordSetsRequest.struct_class = Types::ListResourceRecordSetsRequest

    ListResourceRecordSetsResponse.add_member(:resource_record_sets, Shapes::ShapeRef.new(shape: ResourceRecordSets, required: true, location_name: "ResourceRecordSets"))
    ListResourceRecordSetsResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListResourceRecordSetsResponse.add_member(:next_record_name, Shapes::ShapeRef.new(shape: DNSName, location_name: "NextRecordName"))
    ListResourceRecordSetsResponse.add_member(:next_record_type, Shapes::ShapeRef.new(shape: RRType, location_name: "NextRecordType"))
    ListResourceRecordSetsResponse.add_member(:next_record_identifier, Shapes::ShapeRef.new(shape: ResourceRecordSetIdentifier, location_name: "NextRecordIdentifier"))
    ListResourceRecordSetsResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListResourceRecordSetsResponse.struct_class = Types::ListResourceRecordSetsResponse

    ListReusableDelegationSetsRequest.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, location: "querystring", location_name: "marker"))
    ListReusableDelegationSetsRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListReusableDelegationSetsRequest.struct_class = Types::ListReusableDelegationSetsRequest

    ListReusableDelegationSetsResponse.add_member(:delegation_sets, Shapes::ShapeRef.new(shape: DelegationSets, required: true, location_name: "DelegationSets"))
    ListReusableDelegationSetsResponse.add_member(:marker, Shapes::ShapeRef.new(shape: PageMarker, required: true, location_name: "Marker"))
    ListReusableDelegationSetsResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListReusableDelegationSetsResponse.add_member(:next_marker, Shapes::ShapeRef.new(shape: PageMarker, location_name: "NextMarker"))
    ListReusableDelegationSetsResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListReusableDelegationSetsResponse.struct_class = Types::ListReusableDelegationSetsResponse

    ListTagsForResourceRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: TagResourceType, required: true, location: "uri", location_name: "ResourceType"))
    ListTagsForResourceRequest.add_member(:resource_id, Shapes::ShapeRef.new(shape: TagResourceId, required: true, location: "uri", location_name: "ResourceId"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:resource_tag_set, Shapes::ShapeRef.new(shape: ResourceTagSet, required: true, location_name: "ResourceTagSet"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    ListTagsForResourcesRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: TagResourceType, required: true, location: "uri", location_name: "ResourceType"))
    ListTagsForResourcesRequest.add_member(:resource_ids, Shapes::ShapeRef.new(shape: TagResourceIdList, required: true, location_name: "ResourceIds"))
    ListTagsForResourcesRequest.struct_class = Types::ListTagsForResourcesRequest

    ListTagsForResourcesResponse.add_member(:resource_tag_sets, Shapes::ShapeRef.new(shape: ResourceTagSetList, required: true, location_name: "ResourceTagSets"))
    ListTagsForResourcesResponse.struct_class = Types::ListTagsForResourcesResponse

    ListTrafficPoliciesRequest.add_member(:traffic_policy_id_marker, Shapes::ShapeRef.new(shape: TrafficPolicyId, location: "querystring", location_name: "trafficpolicyid"))
    ListTrafficPoliciesRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListTrafficPoliciesRequest.struct_class = Types::ListTrafficPoliciesRequest

    ListTrafficPoliciesResponse.add_member(:traffic_policy_summaries, Shapes::ShapeRef.new(shape: TrafficPolicySummaries, required: true, location_name: "TrafficPolicySummaries"))
    ListTrafficPoliciesResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListTrafficPoliciesResponse.add_member(:traffic_policy_id_marker, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location_name: "TrafficPolicyIdMarker"))
    ListTrafficPoliciesResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListTrafficPoliciesResponse.struct_class = Types::ListTrafficPoliciesResponse

    ListTrafficPolicyInstancesByHostedZoneRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "querystring", location_name: "id"))
    ListTrafficPolicyInstancesByHostedZoneRequest.add_member(:traffic_policy_instance_name_marker, Shapes::ShapeRef.new(shape: DNSName, location: "querystring", location_name: "trafficpolicyinstancename"))
    ListTrafficPolicyInstancesByHostedZoneRequest.add_member(:traffic_policy_instance_type_marker, Shapes::ShapeRef.new(shape: RRType, location: "querystring", location_name: "trafficpolicyinstancetype"))
    ListTrafficPolicyInstancesByHostedZoneRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListTrafficPolicyInstancesByHostedZoneRequest.struct_class = Types::ListTrafficPolicyInstancesByHostedZoneRequest

    ListTrafficPolicyInstancesByHostedZoneResponse.add_member(:traffic_policy_instances, Shapes::ShapeRef.new(shape: TrafficPolicyInstances, required: true, location_name: "TrafficPolicyInstances"))
    ListTrafficPolicyInstancesByHostedZoneResponse.add_member(:traffic_policy_instance_name_marker, Shapes::ShapeRef.new(shape: DNSName, location_name: "TrafficPolicyInstanceNameMarker"))
    ListTrafficPolicyInstancesByHostedZoneResponse.add_member(:traffic_policy_instance_type_marker, Shapes::ShapeRef.new(shape: RRType, location_name: "TrafficPolicyInstanceTypeMarker"))
    ListTrafficPolicyInstancesByHostedZoneResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListTrafficPolicyInstancesByHostedZoneResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListTrafficPolicyInstancesByHostedZoneResponse.struct_class = Types::ListTrafficPolicyInstancesByHostedZoneResponse

    ListTrafficPolicyInstancesByPolicyRequest.add_member(:traffic_policy_id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location: "querystring", location_name: "id"))
    ListTrafficPolicyInstancesByPolicyRequest.add_member(:traffic_policy_version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location: "querystring", location_name: "version"))
    ListTrafficPolicyInstancesByPolicyRequest.add_member(:hosted_zone_id_marker, Shapes::ShapeRef.new(shape: ResourceId, location: "querystring", location_name: "hostedzoneid"))
    ListTrafficPolicyInstancesByPolicyRequest.add_member(:traffic_policy_instance_name_marker, Shapes::ShapeRef.new(shape: DNSName, location: "querystring", location_name: "trafficpolicyinstancename"))
    ListTrafficPolicyInstancesByPolicyRequest.add_member(:traffic_policy_instance_type_marker, Shapes::ShapeRef.new(shape: RRType, location: "querystring", location_name: "trafficpolicyinstancetype"))
    ListTrafficPolicyInstancesByPolicyRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListTrafficPolicyInstancesByPolicyRequest.struct_class = Types::ListTrafficPolicyInstancesByPolicyRequest

    ListTrafficPolicyInstancesByPolicyResponse.add_member(:traffic_policy_instances, Shapes::ShapeRef.new(shape: TrafficPolicyInstances, required: true, location_name: "TrafficPolicyInstances"))
    ListTrafficPolicyInstancesByPolicyResponse.add_member(:hosted_zone_id_marker, Shapes::ShapeRef.new(shape: ResourceId, location_name: "HostedZoneIdMarker"))
    ListTrafficPolicyInstancesByPolicyResponse.add_member(:traffic_policy_instance_name_marker, Shapes::ShapeRef.new(shape: DNSName, location_name: "TrafficPolicyInstanceNameMarker"))
    ListTrafficPolicyInstancesByPolicyResponse.add_member(:traffic_policy_instance_type_marker, Shapes::ShapeRef.new(shape: RRType, location_name: "TrafficPolicyInstanceTypeMarker"))
    ListTrafficPolicyInstancesByPolicyResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListTrafficPolicyInstancesByPolicyResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListTrafficPolicyInstancesByPolicyResponse.struct_class = Types::ListTrafficPolicyInstancesByPolicyResponse

    ListTrafficPolicyInstancesRequest.add_member(:hosted_zone_id_marker, Shapes::ShapeRef.new(shape: ResourceId, location: "querystring", location_name: "hostedzoneid"))
    ListTrafficPolicyInstancesRequest.add_member(:traffic_policy_instance_name_marker, Shapes::ShapeRef.new(shape: DNSName, location: "querystring", location_name: "trafficpolicyinstancename"))
    ListTrafficPolicyInstancesRequest.add_member(:traffic_policy_instance_type_marker, Shapes::ShapeRef.new(shape: RRType, location: "querystring", location_name: "trafficpolicyinstancetype"))
    ListTrafficPolicyInstancesRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListTrafficPolicyInstancesRequest.struct_class = Types::ListTrafficPolicyInstancesRequest

    ListTrafficPolicyInstancesResponse.add_member(:traffic_policy_instances, Shapes::ShapeRef.new(shape: TrafficPolicyInstances, required: true, location_name: "TrafficPolicyInstances"))
    ListTrafficPolicyInstancesResponse.add_member(:hosted_zone_id_marker, Shapes::ShapeRef.new(shape: ResourceId, location_name: "HostedZoneIdMarker"))
    ListTrafficPolicyInstancesResponse.add_member(:traffic_policy_instance_name_marker, Shapes::ShapeRef.new(shape: DNSName, location_name: "TrafficPolicyInstanceNameMarker"))
    ListTrafficPolicyInstancesResponse.add_member(:traffic_policy_instance_type_marker, Shapes::ShapeRef.new(shape: RRType, location_name: "TrafficPolicyInstanceTypeMarker"))
    ListTrafficPolicyInstancesResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListTrafficPolicyInstancesResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListTrafficPolicyInstancesResponse.struct_class = Types::ListTrafficPolicyInstancesResponse

    ListTrafficPolicyVersionsRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location: "uri", location_name: "Id"))
    ListTrafficPolicyVersionsRequest.add_member(:traffic_policy_version_marker, Shapes::ShapeRef.new(shape: TrafficPolicyVersionMarker, location: "querystring", location_name: "trafficpolicyversion"))
    ListTrafficPolicyVersionsRequest.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, location: "querystring", location_name: "maxitems"))
    ListTrafficPolicyVersionsRequest.struct_class = Types::ListTrafficPolicyVersionsRequest

    ListTrafficPolicyVersionsResponse.add_member(:traffic_policies, Shapes::ShapeRef.new(shape: TrafficPolicies, required: true, location_name: "TrafficPolicies"))
    ListTrafficPolicyVersionsResponse.add_member(:is_truncated, Shapes::ShapeRef.new(shape: PageTruncated, required: true, location_name: "IsTruncated"))
    ListTrafficPolicyVersionsResponse.add_member(:traffic_policy_version_marker, Shapes::ShapeRef.new(shape: TrafficPolicyVersionMarker, required: true, location_name: "TrafficPolicyVersionMarker"))
    ListTrafficPolicyVersionsResponse.add_member(:max_items, Shapes::ShapeRef.new(shape: PageMaxItems, required: true, location_name: "MaxItems"))
    ListTrafficPolicyVersionsResponse.struct_class = Types::ListTrafficPolicyVersionsResponse

    ListVPCAssociationAuthorizationsRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    ListVPCAssociationAuthorizationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location: "querystring", location_name: "nexttoken"))
    ListVPCAssociationAuthorizationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxresults"))
    ListVPCAssociationAuthorizationsRequest.struct_class = Types::ListVPCAssociationAuthorizationsRequest

    ListVPCAssociationAuthorizationsResponse.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    ListVPCAssociationAuthorizationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "NextToken"))
    ListVPCAssociationAuthorizationsResponse.add_member(:vp_cs, Shapes::ShapeRef.new(shape: VPCs, required: true, location_name: "VPCs"))
    ListVPCAssociationAuthorizationsResponse.struct_class = Types::ListVPCAssociationAuthorizationsResponse

    LocationSummaries.member = Shapes::ShapeRef.new(shape: LocationSummary)

    LocationSummary.add_member(:location_name, Shapes::ShapeRef.new(shape: CidrLocationNameDefaultAllowed, location_name: "LocationName"))
    LocationSummary.struct_class = Types::LocationSummary

    NoSuchChange.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchChange.struct_class = Types::NoSuchChange

    NoSuchCidrCollectionException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    NoSuchCidrCollectionException.struct_class = Types::NoSuchCidrCollectionException

    NoSuchCidrLocationException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    NoSuchCidrLocationException.struct_class = Types::NoSuchCidrLocationException

    NoSuchCloudWatchLogsLogGroup.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchCloudWatchLogsLogGroup.struct_class = Types::NoSuchCloudWatchLogsLogGroup

    NoSuchDelegationSet.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchDelegationSet.struct_class = Types::NoSuchDelegationSet

    NoSuchGeoLocation.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchGeoLocation.struct_class = Types::NoSuchGeoLocation

    NoSuchHealthCheck.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchHealthCheck.struct_class = Types::NoSuchHealthCheck

    NoSuchHealthCheckSource.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchHealthCheckSource.struct_class = Types::NoSuchHealthCheckSource

    NoSuchHostedZone.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchHostedZone.struct_class = Types::NoSuchHostedZone

    NoSuchKeySigningKey.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchKeySigningKey.struct_class = Types::NoSuchKeySigningKey

    NoSuchQueryLoggingConfig.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchQueryLoggingConfig.struct_class = Types::NoSuchQueryLoggingConfig

    NoSuchTrafficPolicy.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchTrafficPolicy.struct_class = Types::NoSuchTrafficPolicy

    NoSuchTrafficPolicyInstance.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NoSuchTrafficPolicyInstance.struct_class = Types::NoSuchTrafficPolicyInstance

    NotAuthorizedException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    NotAuthorizedException.struct_class = Types::NotAuthorizedException

    PriorRequestNotComplete.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    PriorRequestNotComplete.struct_class = Types::PriorRequestNotComplete

    ProtectionAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "Message"))
    ProtectionAlreadyExists.add_member(:errors, Shapes::ShapeRef.new(shape: ProtectionErrors, required: true, location_name: "Errors"))
    ProtectionAlreadyExists.struct_class = Types::ProtectionAlreadyExists

    ProtectionError.add_member(:record_name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "RecordName"))
    ProtectionError.add_member(:record_type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "RecordType"))
    ProtectionError.add_member(:code, Shapes::ShapeRef.new(shape: ProtectionErrorCode, required: true, location_name: "Code"))
    ProtectionError.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, required: true, location_name: "Message"))
    ProtectionError.struct_class = Types::ProtectionError

    ProtectionErrors.member = Shapes::ShapeRef.new(shape: ProtectionError, location_name: "ProtectionError")

    PublicZoneVPCAssociation.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    PublicZoneVPCAssociation.struct_class = Types::PublicZoneVPCAssociation

    QueryLoggingConfig.add_member(:id, Shapes::ShapeRef.new(shape: QueryLoggingConfigId, required: true, location_name: "Id"))
    QueryLoggingConfig.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    QueryLoggingConfig.add_member(:cloud_watch_logs_log_group_arn, Shapes::ShapeRef.new(shape: CloudWatchLogsLogGroupArn, required: true, location_name: "CloudWatchLogsLogGroupArn"))
    QueryLoggingConfig.struct_class = Types::QueryLoggingConfig

    QueryLoggingConfigAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    QueryLoggingConfigAlreadyExists.struct_class = Types::QueryLoggingConfigAlreadyExists

    QueryLoggingConfigs.member = Shapes::ShapeRef.new(shape: QueryLoggingConfig, location_name: "QueryLoggingConfig")

    RecordData.member = Shapes::ShapeRef.new(shape: RecordDataEntry, location_name: "RecordDataEntry")

    ResettableElementNameList.member = Shapes::ShapeRef.new(shape: ResettableElementName, location_name: "ResettableElementName")

    ResourceRecord.add_member(:value, Shapes::ShapeRef.new(shape: RData, required: true, location_name: "Value"))
    ResourceRecord.struct_class = Types::ResourceRecord

    ResourceRecordSet.add_member(:name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "Name"))
    ResourceRecordSet.add_member(:type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "Type"))
    ResourceRecordSet.add_member(:set_identifier, Shapes::ShapeRef.new(shape: ResourceRecordSetIdentifier, location_name: "SetIdentifier"))
    ResourceRecordSet.add_member(:weight, Shapes::ShapeRef.new(shape: ResourceRecordSetWeight, location_name: "Weight"))
    ResourceRecordSet.add_member(:region, Shapes::ShapeRef.new(shape: ResourceRecordSetRegion, location_name: "Region"))
    ResourceRecordSet.add_member(:geo_location, Shapes::ShapeRef.new(shape: GeoLocation, location_name: "GeoLocation"))
    ResourceRecordSet.add_member(:failover, Shapes::ShapeRef.new(shape: ResourceRecordSetFailover, location_name: "Failover"))
    ResourceRecordSet.add_member(:multi_value_answer, Shapes::ShapeRef.new(shape: ResourceRecordSetMultiValueAnswer, location_name: "MultiValueAnswer"))
    ResourceRecordSet.add_member(:ttl, Shapes::ShapeRef.new(shape: TTL, location_name: "TTL"))
    ResourceRecordSet.add_member(:resource_records, Shapes::ShapeRef.new(shape: ResourceRecords, location_name: "ResourceRecords"))
    ResourceRecordSet.add_member(:alias_target, Shapes::ShapeRef.new(shape: AliasTarget, location_name: "AliasTarget"))
    ResourceRecordSet.add_member(:health_check_id, Shapes::ShapeRef.new(shape: HealthCheckId, location_name: "HealthCheckId"))
    ResourceRecordSet.add_member(:traffic_policy_instance_id, Shapes::ShapeRef.new(shape: TrafficPolicyInstanceId, location_name: "TrafficPolicyInstanceId"))
    ResourceRecordSet.add_member(:cidr_routing_config, Shapes::ShapeRef.new(shape: CidrRoutingConfig, location_name: "CidrRoutingConfig"))
    ResourceRecordSet.add_member(:geo_proximity_location, Shapes::ShapeRef.new(shape: GeoProximityLocation, location_name: "GeoProximityLocation"))
    ResourceRecordSet.add_member(:az_affinity, Shapes::ShapeRef.new(shape: AZAffinity, location_name: "AZAffinity"))
    ResourceRecordSet.struct_class = Types::ResourceRecordSet

    ResourceRecordSetChange.add_member(:change_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "ChangeId"))
    ResourceRecordSetChange.add_member(:operation, Shapes::ShapeRef.new(shape: ChangeHistoryOperation, required: true, location_name: "Operation"))
    ResourceRecordSetChange.add_member(:submitted_at, Shapes::ShapeRef.new(shape: TimeStamp, required: true, location_name: "SubmittedAt"))
    ResourceRecordSetChange.add_member(:submitted_by, Shapes::ShapeRef.new(shape: ChangeSubmitter, location_name: "SubmittedBy"))
    ResourceRecordSetChange.add_member(:request_id, Shapes::ShapeRef.new(shape: ChangeRequestId, location_name: "RequestId"))
    ResourceRecordSetChange.add_member(:action, Shapes::ShapeRef.new(shape: ChangeAction, required: true, location_name: "Action"))
    ResourceRecordSetChange.add_member(:resource_record_set, Shapes::ShapeRef.new(shape: ResourceRecordSet, required: true, location_name: "ResourceRecordSet"))
    ResourceRecordSetChange.struct_class = Types::ResourceRecordSetChange

    ResourceRecordSetChanges.member = Shapes::ShapeRef.new(shape: ResourceRecordSetChange, location_name: "ResourceRecordSetChange")

    ResourceRecordSetProtection.add_member(:record_name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "RecordName"))
    ResourceRecordSetProtection.add_member(:record_type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "RecordType"))
    ResourceRecordSetProtection.add_member(:comment, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Comment"))
    ResourceRecordSetProtection.struct_class = Types::ResourceRecordSetProtection

    ResourceRecordSetProtectionConfig.add_member(:record_name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "RecordName"))
    ResourceRecordSetProtectionConfig.add_member(:record_type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "RecordType"))
    ResourceRecordSetProtectionConfig.add_member(:comment, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Comment"))
    ResourceRecordSetProtectionConfig.struct_class = Types::ResourceRecordSetProtectionConfig

    ResourceRecordSetProtectionConfigBatch.member = Shapes::ShapeRef.new(shape: ResourceRecordSetProtectionConfig, location_name: "ResourceRecordSetProtectionConfig")

    ResourceRecordSetProtectionKey.add_member(:record_name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "RecordName"))
    ResourceRecordSetProtectionKey.add_member(:record_type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "RecordType"))
    ResourceRecordSetProtectionKey.struct_class = Types::ResourceRecordSetProtectionKey

    ResourceRecordSetProtectionKeyBatch.member = Shapes::ShapeRef.new(shape: ResourceRecordSetProtectionKey, location_name: "ResourceRecordSetProtectionKey")

    ResourceRecordSetProtections.member = Shapes::ShapeRef.new(shape: ResourceRecordSetProtection, location_name: "ResourceRecordSetProtection")

    ResourceRecordSets.member = Shapes::ShapeRef.new(shape: ResourceRecordSet, location_name: "ResourceRecordSet")

    ResourceRecords.member = Shapes::ShapeRef.new(shape: ResourceRecord, location_name: "ResourceRecord")

    ResourceTagSet.add_member(:resource_type, Shapes::ShapeRef.new(shape: TagResourceType, location_name: "ResourceType"))
    ResourceTagSet.add_member(:resource_id, Shapes::ShapeRef.new(shape: TagResourceId, location_name: "ResourceId"))
    ResourceTagSet.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    ResourceTagSet.struct_class = Types::ResourceTagSet

    ResourceTagSetList.member = Shapes::ShapeRef.new(shape: ResourceTagSet, location_name: "ResourceTagSet")

    ReusableDelegationSetLimit.add_member(:type, Shapes::ShapeRef.new(shape: ReusableDelegationSetLimitType, required: true, location_name: "Type"))
    ReusableDelegationSetLimit.add_member(:value, Shapes::ShapeRef.new(shape: LimitValue, required: true, location_name: "Value"))
    ReusableDelegationSetLimit.struct_class = Types::ReusableDelegationSetLimit

    SecurityGroupIdList.member = Shapes::ShapeRef.new(shape: SecurityGroupId, location_name: "SecurityGroupId")

    StatusReport.add_member(:status, Shapes::ShapeRef.new(shape: Status, location_name: "Status"))
    StatusReport.add_member(:checked_time, Shapes::ShapeRef.new(shape: TimeStamp, location_name: "CheckedTime"))
    StatusReport.struct_class = Types::StatusReport

    SubnetConfiguration.add_member(:subnet_id, Shapes::ShapeRef.new(shape: SubnetId, required: true, location_name: "SubnetId"))
    SubnetConfiguration.add_member(:availability_zone_id, Shapes::ShapeRef.new(shape: AvailabilityZoneId, required: true, location_name: "AvailabilityZoneId"))
    SubnetConfiguration.add_member(:security_group_id_list, Shapes::ShapeRef.new(shape: SecurityGroupIdList, required: true, location_name: "SecurityGroupIdList"))
    SubnetConfiguration.struct_class = Types::SubnetConfiguration

    SubnetConfigurationList.member = Shapes::ShapeRef.new(shape: SubnetConfiguration, location_name: "SubnetConfiguration")

    Tag.add_member(:key, Shapes::ShapeRef.new(shape: TagKey, location_name: "Key"))
    Tag.add_member(:value, Shapes::ShapeRef.new(shape: TagValue, location_name: "Value"))
    Tag.struct_class = Types::Tag

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey, location_name: "Key")

    TagList.member = Shapes::ShapeRef.new(shape: Tag, location_name: "Tag")

    TagResourceIdList.member = Shapes::ShapeRef.new(shape: TagResourceId, location_name: "ResourceId")

    TestDNSAnswerRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "querystring", location_name: "hostedzoneid"))
    TestDNSAnswerRequest.add_member(:record_name, Shapes::ShapeRef.new(shape: DNSName, required: true, location: "querystring", location_name: "recordname"))
    TestDNSAnswerRequest.add_member(:record_type, Shapes::ShapeRef.new(shape: RRType, required: true, location: "querystring", location_name: "recordtype"))
    TestDNSAnswerRequest.add_member(:resolver_ip, Shapes::ShapeRef.new(shape: IPAddress, location: "querystring", location_name: "resolverip"))
    TestDNSAnswerRequest.add_member(:edns0_client_subnet_ip, Shapes::ShapeRef.new(shape: IPAddress, location: "querystring", location_name: "edns0clientsubnetip"))
    TestDNSAnswerRequest.add_member(:edns0_client_subnet_mask, Shapes::ShapeRef.new(shape: SubnetMask, location: "querystring", location_name: "edns0clientsubnetmask"))
    TestDNSAnswerRequest.struct_class = Types::TestDNSAnswerRequest

    TestDNSAnswerResponse.add_member(:nameserver, Shapes::ShapeRef.new(shape: Nameserver, required: true, location_name: "Nameserver"))
    TestDNSAnswerResponse.add_member(:record_name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "RecordName"))
    TestDNSAnswerResponse.add_member(:record_type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "RecordType"))
    TestDNSAnswerResponse.add_member(:record_data, Shapes::ShapeRef.new(shape: RecordData, required: true, location_name: "RecordData"))
    TestDNSAnswerResponse.add_member(:response_code, Shapes::ShapeRef.new(shape: DNSRCode, required: true, location_name: "ResponseCode"))
    TestDNSAnswerResponse.add_member(:protocol, Shapes::ShapeRef.new(shape: TransportProtocol, required: true, location_name: "Protocol"))
    TestDNSAnswerResponse.struct_class = Types::TestDNSAnswerResponse

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TooManyHealthCheckSources.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyHealthCheckSources.struct_class = Types::TooManyHealthCheckSources

    TooManyHealthChecks.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyHealthChecks.struct_class = Types::TooManyHealthChecks

    TooManyHostedZones.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyHostedZones.struct_class = Types::TooManyHostedZones

    TooManyKeySigningKeys.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyKeySigningKeys.struct_class = Types::TooManyKeySigningKeys

    TooManyTrafficPolicies.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyTrafficPolicies.struct_class = Types::TooManyTrafficPolicies

    TooManyTrafficPolicyInstances.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyTrafficPolicyInstances.struct_class = Types::TooManyTrafficPolicyInstances

    TooManyTrafficPolicyVersionsForCurrentPolicy.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyTrafficPolicyVersionsForCurrentPolicy.struct_class = Types::TooManyTrafficPolicyVersionsForCurrentPolicy

    TooManyVPCAssociationAuthorizations.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TooManyVPCAssociationAuthorizations.struct_class = Types::TooManyVPCAssociationAuthorizations

    TrafficPolicies.member = Shapes::ShapeRef.new(shape: TrafficPolicy, location_name: "TrafficPolicy")

    TrafficPolicy.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location_name: "Id"))
    TrafficPolicy.add_member(:version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location_name: "Version"))
    TrafficPolicy.add_member(:name, Shapes::ShapeRef.new(shape: TrafficPolicyName, required: true, location_name: "Name"))
    TrafficPolicy.add_member(:type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "Type"))
    TrafficPolicy.add_member(:document, Shapes::ShapeRef.new(shape: TrafficPolicyDocument, required: true, location_name: "Document"))
    TrafficPolicy.add_member(:comment, Shapes::ShapeRef.new(shape: TrafficPolicyComment, location_name: "Comment"))
    TrafficPolicy.struct_class = Types::TrafficPolicy

    TrafficPolicyAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TrafficPolicyAlreadyExists.struct_class = Types::TrafficPolicyAlreadyExists

    TrafficPolicyInUse.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TrafficPolicyInUse.struct_class = Types::TrafficPolicyInUse

    TrafficPolicyInstance.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyInstanceId, required: true, location_name: "Id"))
    TrafficPolicyInstance.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location_name: "HostedZoneId"))
    TrafficPolicyInstance.add_member(:name, Shapes::ShapeRef.new(shape: DNSName, required: true, location_name: "Name"))
    TrafficPolicyInstance.add_member(:ttl, Shapes::ShapeRef.new(shape: TTL, required: true, location_name: "TTL"))
    TrafficPolicyInstance.add_member(:state, Shapes::ShapeRef.new(shape: TrafficPolicyInstanceState, required: true, location_name: "State"))
    TrafficPolicyInstance.add_member(:message, Shapes::ShapeRef.new(shape: Message, required: true, location_name: "Message"))
    TrafficPolicyInstance.add_member(:traffic_policy_id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location_name: "TrafficPolicyId"))
    TrafficPolicyInstance.add_member(:traffic_policy_version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location_name: "TrafficPolicyVersion"))
    TrafficPolicyInstance.add_member(:traffic_policy_type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "TrafficPolicyType"))
    TrafficPolicyInstance.struct_class = Types::TrafficPolicyInstance

    TrafficPolicyInstanceAlreadyExists.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    TrafficPolicyInstanceAlreadyExists.struct_class = Types::TrafficPolicyInstanceAlreadyExists

    TrafficPolicyInstances.member = Shapes::ShapeRef.new(shape: TrafficPolicyInstance, location_name: "TrafficPolicyInstance")

    TrafficPolicySummaries.member = Shapes::ShapeRef.new(shape: TrafficPolicySummary, location_name: "TrafficPolicySummary")

    TrafficPolicySummary.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location_name: "Id"))
    TrafficPolicySummary.add_member(:name, Shapes::ShapeRef.new(shape: TrafficPolicyName, required: true, location_name: "Name"))
    TrafficPolicySummary.add_member(:type, Shapes::ShapeRef.new(shape: RRType, required: true, location_name: "Type"))
    TrafficPolicySummary.add_member(:latest_version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location_name: "LatestVersion"))
    TrafficPolicySummary.add_member(:traffic_policy_count, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location_name: "TrafficPolicyCount"))
    TrafficPolicySummary.struct_class = Types::TrafficPolicySummary

    UpdateHealthCheckRequest.add_member(:health_check_id, Shapes::ShapeRef.new(shape: HealthCheckId, required: true, location: "uri", location_name: "HealthCheckId"))
    UpdateHealthCheckRequest.add_member(:health_check_version, Shapes::ShapeRef.new(shape: HealthCheckVersion, location_name: "HealthCheckVersion"))
    UpdateHealthCheckRequest.add_member(:ip_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "IPAddress"))
    UpdateHealthCheckRequest.add_member(:port, Shapes::ShapeRef.new(shape: Port, location_name: "Port"))
    UpdateHealthCheckRequest.add_member(:resource_path, Shapes::ShapeRef.new(shape: ResourcePath, location_name: "ResourcePath"))
    UpdateHealthCheckRequest.add_member(:fully_qualified_domain_name, Shapes::ShapeRef.new(shape: FullyQualifiedDomainName, location_name: "FullyQualifiedDomainName"))
    UpdateHealthCheckRequest.add_member(:search_string, Shapes::ShapeRef.new(shape: SearchString, location_name: "SearchString"))
    UpdateHealthCheckRequest.add_member(:failure_threshold, Shapes::ShapeRef.new(shape: FailureThreshold, location_name: "FailureThreshold"))
    UpdateHealthCheckRequest.add_member(:inverted, Shapes::ShapeRef.new(shape: Inverted, location_name: "Inverted"))
    UpdateHealthCheckRequest.add_member(:disabled, Shapes::ShapeRef.new(shape: Disabled, location_name: "Disabled"))
    UpdateHealthCheckRequest.add_member(:health_threshold, Shapes::ShapeRef.new(shape: HealthThreshold, location_name: "HealthThreshold"))
    UpdateHealthCheckRequest.add_member(:child_health_checks, Shapes::ShapeRef.new(shape: ChildHealthCheckList, location_name: "ChildHealthChecks"))
    UpdateHealthCheckRequest.add_member(:enable_sni, Shapes::ShapeRef.new(shape: EnableSNI, location_name: "EnableSNI"))
    UpdateHealthCheckRequest.add_member(:regions, Shapes::ShapeRef.new(shape: HealthCheckRegionList, location_name: "Regions"))
    UpdateHealthCheckRequest.add_member(:alarm_identifier, Shapes::ShapeRef.new(shape: AlarmIdentifier, location_name: "AlarmIdentifier"))
    UpdateHealthCheckRequest.add_member(:insufficient_data_health_status, Shapes::ShapeRef.new(shape: InsufficientDataHealthStatus, location_name: "InsufficientDataHealthStatus"))
    UpdateHealthCheckRequest.add_member(:reset_elements, Shapes::ShapeRef.new(shape: ResettableElementNameList, location_name: "ResetElements"))
    UpdateHealthCheckRequest.add_member(:health_check_source_id, Shapes::ShapeRef.new(shape: HealthCheckSourceId, location_name: "HealthCheckSourceId"))
    UpdateHealthCheckRequest.struct_class = Types::UpdateHealthCheckRequest

    UpdateHealthCheckResponse.add_member(:health_check, Shapes::ShapeRef.new(shape: HealthCheck, required: true, location_name: "HealthCheck"))
    UpdateHealthCheckResponse.struct_class = Types::UpdateHealthCheckResponse

    UpdateHostedZoneCommentRequest.add_member(:id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    UpdateHostedZoneCommentRequest.add_member(:comment, Shapes::ShapeRef.new(shape: ResourceDescription, location_name: "Comment"))
    UpdateHostedZoneCommentRequest.struct_class = Types::UpdateHostedZoneCommentRequest

    UpdateHostedZoneCommentResponse.add_member(:hosted_zone, Shapes::ShapeRef.new(shape: HostedZone, required: true, location_name: "HostedZone"))
    UpdateHostedZoneCommentResponse.struct_class = Types::UpdateHostedZoneCommentResponse

    UpdateHostedZoneFeaturesRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    UpdateHostedZoneFeaturesRequest.add_member(:enable_accelerated_recovery, Shapes::ShapeRef.new(shape: AcceleratedRecoveryEnabled, location_name: "EnableAcceleratedRecovery"))
    UpdateHostedZoneFeaturesRequest.add_member(:enable_public_dns_fallback, Shapes::ShapeRef.new(shape: PublicDNSFallbackEnabled, location_name: "EnablePublicDNSFallback"))
    UpdateHostedZoneFeaturesRequest.add_member(:change_guardrails, Shapes::ShapeRef.new(shape: ChangeGuardrails, location_name: "ChangeGuardrails"))
    UpdateHostedZoneFeaturesRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: DryRun, location_name: "DryRun"))
    UpdateHostedZoneFeaturesRequest.struct_class = Types::UpdateHostedZoneFeaturesRequest

    UpdateHostedZoneFeaturesResponse.struct_class = Types::UpdateHostedZoneFeaturesResponse

    UpdateHostedZoneTierRequest.add_member(:hosted_zone_id, Shapes::ShapeRef.new(shape: ResourceId, required: true, location: "uri", location_name: "Id"))
    UpdateHostedZoneTierRequest.add_member(:hosted_zone_tier, Shapes::ShapeRef.new(shape: HostedZoneTier, required: true, location_name: "HostedZoneTier"))
    UpdateHostedZoneTierRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: DryRun, location_name: "DryRun"))
    UpdateHostedZoneTierRequest.struct_class = Types::UpdateHostedZoneTierRequest

    UpdateHostedZoneTierResponse.struct_class = Types::UpdateHostedZoneTierResponse

    UpdateTrafficPolicyCommentRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location: "uri", location_name: "Id"))
    UpdateTrafficPolicyCommentRequest.add_member(:version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location: "uri", location_name: "Version"))
    UpdateTrafficPolicyCommentRequest.add_member(:comment, Shapes::ShapeRef.new(shape: TrafficPolicyComment, required: true, location_name: "Comment"))
    UpdateTrafficPolicyCommentRequest.struct_class = Types::UpdateTrafficPolicyCommentRequest

    UpdateTrafficPolicyCommentResponse.add_member(:traffic_policy, Shapes::ShapeRef.new(shape: TrafficPolicy, required: true, location_name: "TrafficPolicy"))
    UpdateTrafficPolicyCommentResponse.struct_class = Types::UpdateTrafficPolicyCommentResponse

    UpdateTrafficPolicyInstanceRequest.add_member(:id, Shapes::ShapeRef.new(shape: TrafficPolicyInstanceId, required: true, location: "uri", location_name: "Id"))
    UpdateTrafficPolicyInstanceRequest.add_member(:ttl, Shapes::ShapeRef.new(shape: TTL, required: true, location_name: "TTL"))
    UpdateTrafficPolicyInstanceRequest.add_member(:traffic_policy_id, Shapes::ShapeRef.new(shape: TrafficPolicyId, required: true, location_name: "TrafficPolicyId"))
    UpdateTrafficPolicyInstanceRequest.add_member(:traffic_policy_version, Shapes::ShapeRef.new(shape: TrafficPolicyVersion, required: true, location_name: "TrafficPolicyVersion"))
    UpdateTrafficPolicyInstanceRequest.struct_class = Types::UpdateTrafficPolicyInstanceRequest

    UpdateTrafficPolicyInstanceResponse.add_member(:traffic_policy_instance, Shapes::ShapeRef.new(shape: TrafficPolicyInstance, required: true, location_name: "TrafficPolicyInstance"))
    UpdateTrafficPolicyInstanceResponse.struct_class = Types::UpdateTrafficPolicyInstanceResponse

    VPC.add_member(:vpc_region, Shapes::ShapeRef.new(shape: VPCRegion, location_name: "VPCRegion"))
    VPC.add_member(:vpc_id, Shapes::ShapeRef.new(shape: VPCId, location_name: "VPCId"))
    VPC.struct_class = Types::VPC

    VPCAssociationAuthorizationNotFound.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    VPCAssociationAuthorizationNotFound.struct_class = Types::VPCAssociationAuthorizationNotFound

    VPCAssociationNotFound.add_member(:message, Shapes::ShapeRef.new(shape: ErrorMessage, location_name: "message"))
    VPCAssociationNotFound.struct_class = Types::VPCAssociationNotFound

    VPCs.member = Shapes::ShapeRef.new(shape: VPC, location_name: "VPC")


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2013-04-01"

      api.metadata = {
        "apiVersion" => "2013-04-01",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "route53",
        "globalEndpoint" => "route53.amazonaws.com",
        "protocol" => "rest-xml",
        "protocols" => ["rest-xml"],
        "serviceAbbreviation" => "Route 53",
        "serviceFullName" => "Amazon Route 53",
        "serviceId" => "Route 53",
        "signatureVersion" => "v4",
        "uid" => "route53-2013-04-01",
      }

      api.add_operation(:activate_key_signing_key, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ActivateKeySigningKey"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/keysigningkey/{HostedZoneId}/{Name}/activate"
        o.input = Shapes::ShapeRef.new(shape: ActivateKeySigningKeyRequest)
        o.output = Shapes::ShapeRef.new(shape: ActivateKeySigningKeyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchKeySigningKey)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKeySigningKeyStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidSigningStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKMSArn)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:associate_vpc_with_hosted_zone, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateVPCWithHostedZone"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/associatevpc"
        o.input = Shapes::ShapeRef.new(shape: AssociateVPCWithHostedZoneRequest,
          location_name: "AssociateVPCWithHostedZoneRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: AssociateVPCWithHostedZoneResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: NotAuthorizedException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidVPCId)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: PublicZoneVPCAssociation)
        o.errors << Shapes::ShapeRef.new(shape: ConflictingDomainExists)
        o.errors << Shapes::ShapeRef.new(shape: LimitsExceeded)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:change_cidr_collection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ChangeCidrCollection"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/cidrcollection/{CidrCollectionId}"
        o.input = Shapes::ShapeRef.new(shape: ChangeCidrCollectionRequest,
          location_name: "ChangeCidrCollectionRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: ChangeCidrCollectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchCidrCollectionException)
        o.errors << Shapes::ShapeRef.new(shape: CidrCollectionVersionMismatchException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: CidrBlockInUseException)
        o.errors << Shapes::ShapeRef.new(shape: LimitsExceeded)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
      end)

      api.add_operation(:change_resource_record_sets, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ChangeResourceRecordSets"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/rrset/"
        o.input = Shapes::ShapeRef.new(shape: ChangeResourceRecordSetsRequest,
          location_name: "ChangeResourceRecordSetsRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: ChangeResourceRecordSetsResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: InvalidChangeBatch)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:change_tags_for_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ChangeTagsForResource"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/tags/{ResourceType}/{ResourceId}"
        o.input = Shapes::ShapeRef.new(shape: ChangeTagsForResourceRequest,
          location_name: "ChangeTagsForResourceRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: ChangeTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheckSource)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_cidr_collection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCidrCollection"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/cidrcollection"
        o.input = Shapes::ShapeRef.new(shape: CreateCidrCollectionRequest,
          location_name: "CreateCidrCollectionRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateCidrCollectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: LimitsExceeded)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: CidrCollectionAlreadyExistsException)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
      end)

      api.add_operation(:create_health_check, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateHealthCheck"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/healthcheck"
        o.input = Shapes::ShapeRef.new(shape: CreateHealthCheckRequest,
          location_name: "CreateHealthCheckRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateHealthCheckResponse)
        o.errors << Shapes::ShapeRef.new(shape: TooManyHealthChecks)
        o.errors << Shapes::ShapeRef.new(shape: HealthCheckAlreadyExists)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:create_health_check_source, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateHealthCheckSource"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/healthchecksource"
        o.input = Shapes::ShapeRef.new(shape: CreateHealthCheckSourceRequest,
          location_name: "CreateHealthCheckSourceRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateHealthCheckSourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: HealthCheckSourceAlreadyExists)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidVPCId)
        o.errors << Shapes::ShapeRef.new(shape: TooManyHealthCheckSources)
      end)

      api.add_operation(:create_hosted_zone, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateHostedZone"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone"
        o.input = Shapes::ShapeRef.new(shape: CreateHostedZoneRequest,
          location_name: "CreateHostedZoneRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateHostedZoneResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidDomainName)
        o.errors << Shapes::ShapeRef.new(shape: HostedZoneAlreadyExists)
        o.errors << Shapes::ShapeRef.new(shape: TooManyHostedZones)
        o.errors << Shapes::ShapeRef.new(shape: InvalidVPCId)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetNotAvailable)
        o.errors << Shapes::ShapeRef.new(shape: ConflictingDomainExists)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchDelegationSet)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetNotReusable)
      end)

      api.add_operation(:create_key_signing_key, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateKeySigningKey"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/keysigningkey"
        o.input = Shapes::ShapeRef.new(shape: CreateKeySigningKeyRequest,
          location_name: "CreateKeySigningKeyRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateKeySigningKeyResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidArgument)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKMSArn)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKeySigningKeyStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidSigningStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKeySigningKeyName)
        o.errors << Shapes::ShapeRef.new(shape: KeySigningKeyAlreadyExists)
        o.errors << Shapes::ShapeRef.new(shape: TooManyKeySigningKeys)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
      end)

      api.add_operation(:create_query_logging_config, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateQueryLoggingConfig"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/queryloggingconfig"
        o.input = Shapes::ShapeRef.new(shape: CreateQueryLoggingConfigRequest,
          location_name: "CreateQueryLoggingConfigRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateQueryLoggingConfigResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchCloudWatchLogsLogGroup)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: QueryLoggingConfigAlreadyExists)
        o.errors << Shapes::ShapeRef.new(shape: InsufficientCloudWatchLogsResourcePolicy)
      end)

      api.add_operation(:create_resource_record_set_protections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateResourceRecordSetProtections"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/rrsetprotection"
        o.input = Shapes::ShapeRef.new(shape: CreateResourceRecordSetProtectionsRequest,
          location_name: "CreateResourceRecordSetProtectionsRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateResourceRecordSetProtectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidResourceRecordSetProtectionBatch)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: ProtectionAlreadyExists)
        o.errors << Shapes::ShapeRef.new(shape: LimitsExceeded)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:create_reusable_delegation_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateReusableDelegationSet"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/delegationset"
        o.input = Shapes::ShapeRef.new(shape: CreateReusableDelegationSetRequest,
          location_name: "CreateReusableDelegationSetRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateReusableDelegationSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetAlreadyCreated)
        o.errors << Shapes::ShapeRef.new(shape: LimitsExceeded)
        o.errors << Shapes::ShapeRef.new(shape: HostedZoneNotFound)
        o.errors << Shapes::ShapeRef.new(shape: InvalidArgument)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetNotAvailable)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetAlreadyReusable)
      end)

      api.add_operation(:create_traffic_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateTrafficPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/trafficpolicy"
        o.input = Shapes::ShapeRef.new(shape: CreateTrafficPolicyRequest,
          location_name: "CreateTrafficPolicyRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateTrafficPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyTrafficPolicies)
        o.errors << Shapes::ShapeRef.new(shape: TrafficPolicyAlreadyExists)
        o.errors << Shapes::ShapeRef.new(shape: InvalidTrafficPolicyDocument)
      end)

      api.add_operation(:create_traffic_policy_instance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateTrafficPolicyInstance"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstance"
        o.input = Shapes::ShapeRef.new(shape: CreateTrafficPolicyInstanceRequest,
          location_name: "CreateTrafficPolicyInstanceRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateTrafficPolicyInstanceResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyTrafficPolicyInstances)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
        o.errors << Shapes::ShapeRef.new(shape: TrafficPolicyInstanceAlreadyExists)
      end)

      api.add_operation(:create_traffic_policy_version, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateTrafficPolicyVersion"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/trafficpolicy/{Id}"
        o.input = Shapes::ShapeRef.new(shape: CreateTrafficPolicyVersionRequest,
          location_name: "CreateTrafficPolicyVersionRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateTrafficPolicyVersionResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyTrafficPolicyVersionsForCurrentPolicy)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: InvalidTrafficPolicyDocument)
      end)

      api.add_operation(:create_vpc_association_authorization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateVPCAssociationAuthorization"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/authorizevpcassociation"
        o.input = Shapes::ShapeRef.new(shape: CreateVPCAssociationAuthorizationRequest,
          location_name: "CreateVPCAssociationAuthorizationRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: CreateVPCAssociationAuthorizationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: TooManyVPCAssociationAuthorizations)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidVPCId)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:deactivate_key_signing_key, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeactivateKeySigningKey"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/keysigningkey/{HostedZoneId}/{Name}/deactivate"
        o.input = Shapes::ShapeRef.new(shape: DeactivateKeySigningKeyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeactivateKeySigningKeyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchKeySigningKey)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKeySigningKeyStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidSigningStatus)
        o.errors << Shapes::ShapeRef.new(shape: KeySigningKeyInUse)
        o.errors << Shapes::ShapeRef.new(shape: KeySigningKeyInParentDSRecord)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:delete_cidr_collection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCidrCollection"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/cidrcollection/{CidrCollectionId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteCidrCollectionRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCidrCollectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchCidrCollectionException)
        o.errors << Shapes::ShapeRef.new(shape: CidrCollectionInUseException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
      end)

      api.add_operation(:delete_health_check, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteHealthCheck"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/healthcheck/{HealthCheckId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteHealthCheckRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteHealthCheckResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: HealthCheckInUse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:delete_health_check_source, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteHealthCheckSource"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/healthchecksource/{HealthCheckSourceId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteHealthCheckSourceRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteHealthCheckSourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheckSource)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:delete_hosted_zone, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteHostedZone"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}"
        o.input = Shapes::ShapeRef.new(shape: DeleteHostedZoneRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteHostedZoneResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: HostedZoneNotEmpty)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidDomainName)
      end)

      api.add_operation(:delete_key_signing_key, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteKeySigningKey"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/keysigningkey/{HostedZoneId}/{Name}"
        o.input = Shapes::ShapeRef.new(shape: DeleteKeySigningKeyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteKeySigningKeyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchKeySigningKey)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKeySigningKeyStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidSigningStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKMSArn)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:delete_query_logging_config, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteQueryLoggingConfig"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/queryloggingconfig/{Id}"
        o.input = Shapes::ShapeRef.new(shape: DeleteQueryLoggingConfigRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteQueryLoggingConfigResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchQueryLoggingConfig)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:delete_resource_record_set_protections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteResourceRecordSetProtections"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/rrsetprotection/delete"
        o.input = Shapes::ShapeRef.new(shape: DeleteResourceRecordSetProtectionsRequest,
          location_name: "DeleteResourceRecordSetProtectionsRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: DeleteResourceRecordSetProtectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidResourceRecordSetProtectionBatch)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:delete_reusable_delegation_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteReusableDelegationSet"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/delegationset/{Id}"
        o.input = Shapes::ShapeRef.new(shape: DeleteReusableDelegationSetRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteReusableDelegationSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchDelegationSet)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetInUse)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetNotReusable)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:delete_traffic_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteTrafficPolicy"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/trafficpolicy/{Id}/{Version}"
        o.input = Shapes::ShapeRef.new(shape: DeleteTrafficPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteTrafficPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: TrafficPolicyInUse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
      end)

      api.add_operation(:delete_traffic_policy_instance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteTrafficPolicyInstance"
        o.http_method = "DELETE"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstance/{Id}"
        o.input = Shapes::ShapeRef.new(shape: DeleteTrafficPolicyInstanceRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteTrafficPolicyInstanceResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicyInstance)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:delete_vpc_association_authorization, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteVPCAssociationAuthorization"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/deauthorizevpcassociation"
        o.input = Shapes::ShapeRef.new(shape: DeleteVPCAssociationAuthorizationRequest,
          location_name: "DeleteVPCAssociationAuthorizationRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: DeleteVPCAssociationAuthorizationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: VPCAssociationAuthorizationNotFound)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidVPCId)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:disable_hosted_zone_dnssec, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisableHostedZoneDNSSEC"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/disable-dnssec"
        o.input = Shapes::ShapeRef.new(shape: DisableHostedZoneDNSSECRequest)
        o.output = Shapes::ShapeRef.new(shape: DisableHostedZoneDNSSECResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidArgument)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: KeySigningKeyInParentDSRecord)
        o.errors << Shapes::ShapeRef.new(shape: DNSSECNotFound)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKeySigningKeyStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKMSArn)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:disassociate_vpc_from_hosted_zone, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateVPCFromHostedZone"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/disassociatevpc"
        o.input = Shapes::ShapeRef.new(shape: DisassociateVPCFromHostedZoneRequest,
          location_name: "DisassociateVPCFromHostedZoneRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: DisassociateVPCFromHostedZoneResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidVPCId)
        o.errors << Shapes::ShapeRef.new(shape: VPCAssociationNotFound)
        o.errors << Shapes::ShapeRef.new(shape: LastVPCAssociation)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:enable_hosted_zone_dnssec, Seahorse::Model::Operation.new.tap do |o|
        o.name = "EnableHostedZoneDNSSEC"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/enable-dnssec"
        o.input = Shapes::ShapeRef.new(shape: EnableHostedZoneDNSSECRequest)
        o.output = Shapes::ShapeRef.new(shape: EnableHostedZoneDNSSECResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidArgument)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
        o.errors << Shapes::ShapeRef.new(shape: KeySigningKeyWithActiveStatusNotFound)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKMSArn)
        o.errors << Shapes::ShapeRef.new(shape: HostedZonePartiallyDelegated)
        o.errors << Shapes::ShapeRef.new(shape: DNSSECNotFound)
        o.errors << Shapes::ShapeRef.new(shape: InvalidKeySigningKeyStatus)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_account_limit, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAccountLimit"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/accountlimit/{Type}"
        o.input = Shapes::ShapeRef.new(shape: GetAccountLimitRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAccountLimitResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_change, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetChange"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/change/{Id}"
        o.input = Shapes::ShapeRef.new(shape: GetChangeRequest)
        o.output = Shapes::ShapeRef.new(shape: GetChangeResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchChange)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_checker_ip_ranges, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCheckerIpRanges"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/checkeripranges"
        o.input = Shapes::ShapeRef.new(shape: GetCheckerIpRangesRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCheckerIpRangesResponse)
      end)

      api.add_operation(:get_dnssec, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDNSSEC"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/dnssec"
        o.input = Shapes::ShapeRef.new(shape: GetDNSSECRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDNSSECResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidArgument)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_geo_location, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetGeoLocation"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/geolocation"
        o.input = Shapes::ShapeRef.new(shape: GetGeoLocationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetGeoLocationResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchGeoLocation)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_health_check, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHealthCheck"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthcheck/{HealthCheckId}"
        o.input = Shapes::ShapeRef.new(shape: GetHealthCheckRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHealthCheckResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: IncompatibleVersion)
      end)

      api.add_operation(:get_health_check_count, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHealthCheckCount"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthcheckcount"
        o.input = Shapes::ShapeRef.new(shape: GetHealthCheckCountRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHealthCheckCountResponse)
      end)

      api.add_operation(:get_health_check_last_failure_reason, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHealthCheckLastFailureReason"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthcheck/{HealthCheckId}/lastfailurereason"
        o.input = Shapes::ShapeRef.new(shape: GetHealthCheckLastFailureReasonRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHealthCheckLastFailureReasonResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_health_check_source, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHealthCheckSource"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthchecksource/{HealthCheckSourceId}"
        o.input = Shapes::ShapeRef.new(shape: GetHealthCheckSourceRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHealthCheckSourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheckSource)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_health_check_status, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHealthCheckStatus"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthcheck/{HealthCheckId}/status"
        o.input = Shapes::ShapeRef.new(shape: GetHealthCheckStatusRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHealthCheckStatusResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_hosted_zone, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHostedZone"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}"
        o.input = Shapes::ShapeRef.new(shape: GetHostedZoneRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHostedZoneResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_hosted_zone_change_batch, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHostedZoneChangeBatch"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/changebatches/{ChangeId}"
        o.input = Shapes::ShapeRef.new(shape: GetHostedZoneChangeBatchRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHostedZoneChangeBatchResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchChange)
        o.errors << Shapes::ShapeRef.new(shape: FeatureNotEnabled)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_hosted_zone_count, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHostedZoneCount"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzonecount"
        o.input = Shapes::ShapeRef.new(shape: GetHostedZoneCountRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHostedZoneCountResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_hosted_zone_limit, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetHostedZoneLimit"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzonelimit/{Id}/{Type}"
        o.input = Shapes::ShapeRef.new(shape: GetHostedZoneLimitRequest)
        o.output = Shapes::ShapeRef.new(shape: GetHostedZoneLimitResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: HostedZoneNotPrivate)
      end)

      api.add_operation(:get_query_logging_config, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetQueryLoggingConfig"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/queryloggingconfig/{Id}"
        o.input = Shapes::ShapeRef.new(shape: GetQueryLoggingConfigRequest)
        o.output = Shapes::ShapeRef.new(shape: GetQueryLoggingConfigResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchQueryLoggingConfig)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_reusable_delegation_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetReusableDelegationSet"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/delegationset/{Id}"
        o.input = Shapes::ShapeRef.new(shape: GetReusableDelegationSetRequest)
        o.output = Shapes::ShapeRef.new(shape: GetReusableDelegationSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchDelegationSet)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetNotReusable)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_reusable_delegation_set_limit, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetReusableDelegationSetLimit"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/reusabledelegationsetlimit/{Id}/{Type}"
        o.input = Shapes::ShapeRef.new(shape: GetReusableDelegationSetLimitRequest)
        o.output = Shapes::ShapeRef.new(shape: GetReusableDelegationSetLimitResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchDelegationSet)
      end)

      api.add_operation(:get_traffic_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTrafficPolicy"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicy/{Id}/{Version}"
        o.input = Shapes::ShapeRef.new(shape: GetTrafficPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTrafficPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_traffic_policy_instance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTrafficPolicyInstance"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstance/{Id}"
        o.input = Shapes::ShapeRef.new(shape: GetTrafficPolicyInstanceRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTrafficPolicyInstanceResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicyInstance)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:get_traffic_policy_instance_count, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTrafficPolicyInstanceCount"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstancecount"
        o.input = Shapes::ShapeRef.new(shape: GetTrafficPolicyInstanceCountRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTrafficPolicyInstanceCountResponse)
      end)

      api.add_operation(:list_cidr_blocks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCidrBlocks"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/cidrcollection/{CidrCollectionId}/cidrblocks"
        o.input = Shapes::ShapeRef.new(shape: ListCidrBlocksRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCidrBlocksResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchCidrCollectionException)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchCidrLocationException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_cidr_collections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCidrCollections"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/cidrcollection"
        o.input = Shapes::ShapeRef.new(shape: ListCidrCollectionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCidrCollectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_cidr_locations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCidrLocations"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/cidrcollection/{CidrCollectionId}"
        o.input = Shapes::ShapeRef.new(shape: ListCidrLocationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCidrLocationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchCidrCollectionException)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_geo_locations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListGeoLocations"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/geolocations"
        o.input = Shapes::ShapeRef.new(shape: ListGeoLocationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListGeoLocationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:list_health_check_sources, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListHealthCheckSources"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthchecksource"
        o.input = Shapes::ShapeRef.new(shape: ListHealthCheckSourcesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListHealthCheckSourcesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_health_checks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListHealthChecks"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthcheck"
        o.input = Shapes::ShapeRef.new(shape: ListHealthChecksRequest)
        o.output = Shapes::ShapeRef.new(shape: ListHealthChecksResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: IncompatibleVersion)
        o[:pager] = Aws::Pager.new(
          more_results: "is_truncated",
          limit_key: "max_items",
          tokens: {
            "next_marker" => "marker"
          }
        )
      end)

      api.add_operation(:list_health_checks_by_source, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListHealthChecksBySource"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/healthchecks/source/{HealthCheckSourceId}"
        o.input = Shapes::ShapeRef.new(shape: ListHealthChecksBySourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListHealthChecksBySourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheckSource)
        o[:pager] = Aws::Pager.new(
          more_results: "is_truncated",
          limit_key: "max_items",
          tokens: {
            "next_marker" => "marker"
          }
        )
      end)

      api.add_operation(:list_hosted_zone_change_batches, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListHostedZoneChangeBatches"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/changebatches"
        o.input = Shapes::ShapeRef.new(shape: ListHostedZoneChangeBatchesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListHostedZoneChangeBatchesResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: FeatureNotEnabled)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidPaginationToken)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_hosted_zones, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListHostedZones"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone"
        o.input = Shapes::ShapeRef.new(shape: ListHostedZonesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListHostedZonesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchDelegationSet)
        o.errors << Shapes::ShapeRef.new(shape: DelegationSetNotReusable)
        o[:pager] = Aws::Pager.new(
          more_results: "is_truncated",
          limit_key: "max_items",
          tokens: {
            "next_marker" => "marker"
          }
        )
      end)

      api.add_operation(:list_hosted_zones_by_name, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListHostedZonesByName"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzonesbyname"
        o.input = Shapes::ShapeRef.new(shape: ListHostedZonesByNameRequest)
        o.output = Shapes::ShapeRef.new(shape: ListHostedZonesByNameResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidDomainName)
      end)

      api.add_operation(:list_hosted_zones_by_vpc, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListHostedZonesByVPC"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzonesbyvpc"
        o.input = Shapes::ShapeRef.new(shape: ListHostedZonesByVPCRequest)
        o.output = Shapes::ShapeRef.new(shape: ListHostedZonesByVPCResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidPaginationToken)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_items",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_query_logging_configs, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListQueryLoggingConfigs"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/queryloggingconfig"
        o.input = Shapes::ShapeRef.new(shape: ListQueryLoggingConfigsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListQueryLoggingConfigsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidPaginationToken)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_resource_record_set_changes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListResourceRecordSetChanges"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/rrsetchanges"
        o.input = Shapes::ShapeRef.new(shape: ListResourceRecordSetChangesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListResourceRecordSetChangesResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: FeatureNotEnabled)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidPaginationToken)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_resource_record_set_protections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListResourceRecordSetProtections"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/rrsetprotection"
        o.input = Shapes::ShapeRef.new(shape: ListResourceRecordSetProtectionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListResourceRecordSetProtectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidPaginationToken)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_resource_record_sets, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListResourceRecordSets"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/rrset"
        o.input = Shapes::ShapeRef.new(shape: ListResourceRecordSetsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListResourceRecordSetsResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o[:pager] = Aws::Pager.new(
          more_results: "is_truncated",
          limit_key: "max_items",
          tokens: {
            "next_record_name" => "start_record_name",
            "next_record_type" => "start_record_type",
            "next_record_identifier" => "start_record_identifier"
          }
        )
      end)

      api.add_operation(:list_reusable_delegation_sets, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListReusableDelegationSets"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/delegationset"
        o.input = Shapes::ShapeRef.new(shape: ListReusableDelegationSetsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListReusableDelegationSetsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:list_tags_for_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTagsForResource"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/tags/{ResourceType}/{ResourceId}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheckSource)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:list_tags_for_resources, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTagsForResources"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/tags/{ResourceType}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourcesRequest,
          location_name: "ListTagsForResourcesRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourcesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheckSource)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:list_traffic_policies, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTrafficPolicies"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicies"
        o.input = Shapes::ShapeRef.new(shape: ListTrafficPoliciesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTrafficPoliciesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:list_traffic_policy_instances, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTrafficPolicyInstances"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstances"
        o.input = Shapes::ShapeRef.new(shape: ListTrafficPolicyInstancesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTrafficPolicyInstancesResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicyInstance)
      end)

      api.add_operation(:list_traffic_policy_instances_by_hosted_zone, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTrafficPolicyInstancesByHostedZone"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstances/hostedzone"
        o.input = Shapes::ShapeRef.new(shape: ListTrafficPolicyInstancesByHostedZoneRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTrafficPolicyInstancesByHostedZoneResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicyInstance)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
      end)

      api.add_operation(:list_traffic_policy_instances_by_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTrafficPolicyInstancesByPolicy"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstances/trafficpolicy"
        o.input = Shapes::ShapeRef.new(shape: ListTrafficPolicyInstancesByPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTrafficPolicyInstancesByPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicyInstance)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
      end)

      api.add_operation(:list_traffic_policy_versions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTrafficPolicyVersions"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/trafficpolicies/{Id}/versions"
        o.input = Shapes::ShapeRef.new(shape: ListTrafficPolicyVersionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTrafficPolicyVersionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
      end)

      api.add_operation(:list_vpc_association_authorizations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListVPCAssociationAuthorizations"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/authorizevpcassociation"
        o.input = Shapes::ShapeRef.new(shape: ListVPCAssociationAuthorizationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListVPCAssociationAuthorizationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: InvalidPaginationToken)
      end)

      api.add_operation(:test_dns_answer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TestDNSAnswer"
        o.http_method = "GET"
        o.http_request_uri = "/2013-04-01/testdnsanswer"
        o.input = Shapes::ShapeRef.new(shape: TestDNSAnswerRequest)
        o.output = Shapes::ShapeRef.new(shape: TestDNSAnswerResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
      end)

      api.add_operation(:update_health_check, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateHealthCheck"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/healthcheck/{HealthCheckId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateHealthCheckRequest,
          location_name: "UpdateHealthCheckRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: UpdateHealthCheckResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHealthCheck)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: HealthCheckVersionMismatch)
      end)

      api.add_operation(:update_hosted_zone_comment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateHostedZoneComment"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}"
        o.input = Shapes::ShapeRef.new(shape: UpdateHostedZoneCommentRequest,
          location_name: "UpdateHostedZoneCommentRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: UpdateHostedZoneCommentResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:update_hosted_zone_features, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateHostedZoneFeatures"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/features"
        o.input = Shapes::ShapeRef.new(shape: UpdateHostedZoneFeaturesRequest,
          location_name: "UpdateHostedZoneFeaturesRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: UpdateHostedZoneFeaturesResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
        o.errors << Shapes::ShapeRef.new(shape: LimitsExceeded)
      end)

      api.add_operation(:update_hosted_zone_tier, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateHostedZoneTier"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/hostedzone/{Id}/tier"
        o.input = Shapes::ShapeRef.new(shape: UpdateHostedZoneTierRequest,
          location_name: "UpdateHostedZoneTierRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: UpdateHostedZoneTierResponse)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchHostedZone)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
      end)

      api.add_operation(:update_traffic_policy_comment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateTrafficPolicyComment"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/trafficpolicy/{Id}/{Version}"
        o.input = Shapes::ShapeRef.new(shape: UpdateTrafficPolicyCommentRequest,
          location_name: "UpdateTrafficPolicyCommentRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: UpdateTrafficPolicyCommentResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
        o.errors << Shapes::ShapeRef.new(shape: ConcurrentModification)
      end)

      api.add_operation(:update_traffic_policy_instance, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateTrafficPolicyInstance"
        o.http_method = "POST"
        o.http_request_uri = "/2013-04-01/trafficpolicyinstance/{Id}"
        o.input = Shapes::ShapeRef.new(shape: UpdateTrafficPolicyInstanceRequest,
          location_name: "UpdateTrafficPolicyInstanceRequest",
          metadata: {
            "xmlNamespace" => {"uri" => "https://route53.amazonaws.com/doc/2013-04-01/"}
          }
        )
        o.output = Shapes::ShapeRef.new(shape: UpdateTrafficPolicyInstanceResponse)
        o.errors << Shapes::ShapeRef.new(shape: InvalidInput)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicy)
        o.errors << Shapes::ShapeRef.new(shape: NoSuchTrafficPolicyInstance)
        o.errors << Shapes::ShapeRef.new(shape: PriorRequestNotComplete)
        o.errors << Shapes::ShapeRef.new(shape: ConflictingTypes)
      end)
    end

  end
end
