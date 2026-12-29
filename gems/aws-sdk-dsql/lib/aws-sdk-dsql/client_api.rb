# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::DSQL
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    Arn = Shapes::StringShape.new(name: 'Arn')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    BypassPolicyLockoutSafetyCheck = Shapes::BooleanShape.new(name: 'BypassPolicyLockoutSafetyCheck')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ClusterArn = Shapes::StringShape.new(name: 'ClusterArn')
    ClusterArnList = Shapes::ListShape.new(name: 'ClusterArnList')
    ClusterCreationTime = Shapes::TimestampShape.new(name: 'ClusterCreationTime')
    ClusterDeletionTime = Shapes::TimestampShape.new(name: 'ClusterDeletionTime')
    ClusterId = Shapes::StringShape.new(name: 'ClusterId')
    ClusterIdentifier = Shapes::StringShape.new(name: 'ClusterIdentifier')
    ClusterList = Shapes::ListShape.new(name: 'ClusterList')
    ClusterSource = Shapes::UnionShape.new(name: 'ClusterSource')
    ClusterSourceDetails = Shapes::UnionShape.new(name: 'ClusterSourceDetails')
    ClusterStatus = Shapes::StringShape.new(name: 'ClusterStatus')
    ClusterStatusReason = Shapes::StructureShape.new(name: 'ClusterStatusReason')
    ClusterStatusReasonCode = Shapes::StringShape.new(name: 'ClusterStatusReasonCode')
    ClusterSummary = Shapes::StructureShape.new(name: 'ClusterSummary')
    ClusterVpcEndpoint = Shapes::StringShape.new(name: 'ClusterVpcEndpoint')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    CreateClusterInput = Shapes::StructureShape.new(name: 'CreateClusterInput')
    CreateClusterOutput = Shapes::StructureShape.new(name: 'CreateClusterOutput')
    CreateClusterVersionEntry = Shapes::StructureShape.new(name: 'CreateClusterVersionEntry')
    CreateStreamInput = Shapes::StructureShape.new(name: 'CreateStreamInput')
    CreateStreamOutput = Shapes::StructureShape.new(name: 'CreateStreamOutput')
    CreationProgressPercent = Shapes::IntegerShape.new(name: 'CreationProgressPercent')
    DeleteClusterInput = Shapes::StructureShape.new(name: 'DeleteClusterInput')
    DeleteClusterOutput = Shapes::StructureShape.new(name: 'DeleteClusterOutput')
    DeleteClusterPolicyInput = Shapes::StructureShape.new(name: 'DeleteClusterPolicyInput')
    DeleteClusterPolicyOutput = Shapes::StructureShape.new(name: 'DeleteClusterPolicyOutput')
    DeleteStreamInput = Shapes::StructureShape.new(name: 'DeleteStreamInput')
    DeleteStreamOutput = Shapes::StructureShape.new(name: 'DeleteStreamOutput')
    DeletionProtectionEnabled = Shapes::BooleanShape.new(name: 'DeletionProtectionEnabled')
    EarlyAccessFeature = Shapes::StringShape.new(name: 'EarlyAccessFeature')
    EarlyAccessFeatureList = Shapes::ListShape.new(name: 'EarlyAccessFeatureList')
    EncryptionDetails = Shapes::StructureShape.new(name: 'EncryptionDetails')
    EncryptionStatus = Shapes::StringShape.new(name: 'EncryptionStatus')
    EncryptionType = Shapes::StringShape.new(name: 'EncryptionType')
    Endpoint = Shapes::StringShape.new(name: 'Endpoint')
    EphemeralDetails = Shapes::StructureShape.new(name: 'EphemeralDetails')
    EphemeralDuration = Shapes::StringShape.new(name: 'EphemeralDuration')
    GetClusterInput = Shapes::StructureShape.new(name: 'GetClusterInput')
    GetClusterOutput = Shapes::StructureShape.new(name: 'GetClusterOutput')
    GetClusterPolicyInput = Shapes::StructureShape.new(name: 'GetClusterPolicyInput')
    GetClusterPolicyOutput = Shapes::StructureShape.new(name: 'GetClusterPolicyOutput')
    GetStreamInput = Shapes::StructureShape.new(name: 'GetStreamInput')
    GetStreamOutput = Shapes::StructureShape.new(name: 'GetStreamOutput')
    GetVpcEndpointServiceNameInput = Shapes::StructureShape.new(name: 'GetVpcEndpointServiceNameInput')
    GetVpcEndpointServiceNameOutput = Shapes::StructureShape.new(name: 'GetVpcEndpointServiceNameOutput')
    IncludeDeleted = Shapes::BooleanShape.new(name: 'IncludeDeleted')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    KinesisStreamArn = Shapes::StringShape.new(name: 'KinesisStreamArn')
    KinesisTargetDefinition = Shapes::StructureShape.new(name: 'KinesisTargetDefinition')
    KmsEncryptionKey = Shapes::StringShape.new(name: 'KmsEncryptionKey')
    KmsKeyArn = Shapes::StringShape.new(name: 'KmsKeyArn')
    ListClustersInput = Shapes::StructureShape.new(name: 'ListClustersInput')
    ListClustersOutput = Shapes::StructureShape.new(name: 'ListClustersOutput')
    ListStreamsInput = Shapes::StructureShape.new(name: 'ListStreamsInput')
    ListStreamsOutput = Shapes::StructureShape.new(name: 'ListStreamsOutput')
    ListTagsForResourceInput = Shapes::StructureShape.new(name: 'ListTagsForResourceInput')
    ListTagsForResourceOutput = Shapes::StructureShape.new(name: 'ListTagsForResourceOutput')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    MetricGroup = Shapes::StringShape.new(name: 'MetricGroup')
    MetricGroupRequest = Shapes::StructureShape.new(name: 'MetricGroupRequest')
    MetricGroupRequestList = Shapes::ListShape.new(name: 'MetricGroupRequestList')
    MetricGroupResponse = Shapes::StructureShape.new(name: 'MetricGroupResponse')
    MetricGroupResponseList = Shapes::ListShape.new(name: 'MetricGroupResponseList')
    MultiRegionProperties = Shapes::StructureShape.new(name: 'MultiRegionProperties')
    MvrVersion = Shapes::StringShape.new(name: 'MvrVersion')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    PointInTimeSource = Shapes::StructureShape.new(name: 'PointInTimeSource')
    PointInTimeSourceDetails = Shapes::StructureShape.new(name: 'PointInTimeSourceDetails')
    PointInTimeTarget = Shapes::UnionShape.new(name: 'PointInTimeTarget')
    PolicyDocument = Shapes::StringShape.new(name: 'PolicyDocument')
    PolicyVersion = Shapes::StringShape.new(name: 'PolicyVersion')
    PutClusterPolicyInput = Shapes::StructureShape.new(name: 'PutClusterPolicyInput')
    PutClusterPolicyOutput = Shapes::StructureShape.new(name: 'PutClusterPolicyOutput')
    RecoveryDetails = Shapes::StructureShape.new(name: 'RecoveryDetails')
    RecoveryPeriodInDays = Shapes::IntegerShape.new(name: 'RecoveryPeriodInDays')
    Region = Shapes::StringShape.new(name: 'Region')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    RoleArn = Shapes::StringShape.new(name: 'RoleArn')
    ServiceName = Shapes::StringShape.new(name: 'ServiceName')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    StatusReason = Shapes::StructureShape.new(name: 'StatusReason')
    StreamArn = Shapes::StringShape.new(name: 'StreamArn')
    StreamCreationTime = Shapes::TimestampShape.new(name: 'StreamCreationTime')
    StreamFailureErrorCode = Shapes::StringShape.new(name: 'StreamFailureErrorCode')
    StreamFormat = Shapes::StringShape.new(name: 'StreamFormat')
    StreamId = Shapes::StringShape.new(name: 'StreamId')
    StreamList = Shapes::ListShape.new(name: 'StreamList')
    StreamOrdering = Shapes::StringShape.new(name: 'StreamOrdering')
    StreamStatus = Shapes::StringShape.new(name: 'StreamStatus')
    StreamSummary = Shapes::StructureShape.new(name: 'StreamSummary')
    String = Shapes::StringShape.new(name: 'String')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceInput = Shapes::StructureShape.new(name: 'TagResourceInput')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TargetDefinition = Shapes::UnionShape.new(name: 'TargetDefinition')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timespec = Shapes::StructureShape.new(name: 'Timespec')
    TimespecNanosecondsInteger = Shapes::IntegerShape.new(name: 'TimespecNanosecondsInteger')
    TimespecSecondsLong = Shapes::IntegerShape.new(name: 'TimespecSecondsLong')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    UntagResourceInput = Shapes::StructureShape.new(name: 'UntagResourceInput')
    UpdateClusterInput = Shapes::StructureShape.new(name: 'UpdateClusterInput')
    UpdateClusterOutput = Shapes::StructureShape.new(name: 'UpdateClusterOutput')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionField = Shapes::StructureShape.new(name: 'ValidationExceptionField')
    ValidationExceptionFieldList = Shapes::ListShape.new(name: 'ValidationExceptionFieldList')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    VersionAction = Shapes::StringShape.new(name: 'VersionAction')
    VersionEntryRequest = Shapes::StructureShape.new(name: 'VersionEntryRequest')
    VersionEntryRequestList = Shapes::ListShape.new(name: 'VersionEntryRequestList')
    VersionEntryResponse = Shapes::StructureShape.new(name: 'VersionEntryResponse')
    VersionEntryResponseList = Shapes::ListShape.new(name: 'VersionEntryResponseList')
    VersionEntryResponseStatusReasonString = Shapes::StringShape.new(name: 'VersionEntryResponseStatusReasonString')
    VersionList = Shapes::ListShape.new(name: 'VersionList')
    VersionStatus = Shapes::StringShape.new(name: 'VersionStatus')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    ClusterArnList.member = Shapes::ShapeRef.new(shape: ClusterArn)

    ClusterList.member = Shapes::ShapeRef.new(shape: ClusterSummary)

    ClusterSource.add_member(:point_in_time, Shapes::ShapeRef.new(shape: PointInTimeSource, location_name: "pointInTime"))
    ClusterSource.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ClusterSource.add_member_subclass(:point_in_time, Types::ClusterSource::PointInTime)
    ClusterSource.add_member_subclass(:unknown, Types::ClusterSource::Unknown)
    ClusterSource.struct_class = Types::ClusterSource

    ClusterSourceDetails.add_member(:point_in_time, Shapes::ShapeRef.new(shape: PointInTimeSourceDetails, location_name: "pointInTime"))
    ClusterSourceDetails.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ClusterSourceDetails.add_member_subclass(:point_in_time, Types::ClusterSourceDetails::PointInTime)
    ClusterSourceDetails.add_member_subclass(:unknown, Types::ClusterSourceDetails::Unknown)
    ClusterSourceDetails.struct_class = Types::ClusterSourceDetails

    ClusterStatusReason.add_member(:error, Shapes::ShapeRef.new(shape: ClusterStatusReasonCode, required: true, location_name: "error"))
    ClusterStatusReason.struct_class = Types::ClusterStatusReason

    ClusterSummary.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "identifier"))
    ClusterSummary.add_member(:arn, Shapes::ShapeRef.new(shape: ClusterArn, required: true, location_name: "arn"))
    ClusterSummary.struct_class = Types::ClusterSummary

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ConflictException.struct_class = Types::ConflictException

    CreateClusterInput.add_member(:deletion_protection_enabled, Shapes::ShapeRef.new(shape: DeletionProtectionEnabled, location_name: "deletionProtectionEnabled"))
    CreateClusterInput.add_member(:kms_encryption_key, Shapes::ShapeRef.new(shape: KmsEncryptionKey, location_name: "kmsEncryptionKey"))
    CreateClusterInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateClusterInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateClusterInput.add_member(:multi_region_properties, Shapes::ShapeRef.new(shape: MultiRegionProperties, location_name: "multiRegionProperties"))
    CreateClusterInput.add_member(:policy, Shapes::ShapeRef.new(shape: PolicyDocument, location_name: "policy"))
    CreateClusterInput.add_member(:recovery_period_in_days, Shapes::ShapeRef.new(shape: RecoveryPeriodInDays, location_name: "recoveryPeriodInDays"))
    CreateClusterInput.add_member(:source, Shapes::ShapeRef.new(shape: ClusterSource, location_name: "source"))
    CreateClusterInput.add_member(:metric_groups, Shapes::ShapeRef.new(shape: MetricGroupRequestList, location_name: "metricGroups"))
    CreateClusterInput.add_member(:bypass_policy_lockout_safety_check, Shapes::ShapeRef.new(shape: BypassPolicyLockoutSafetyCheck, location_name: "bypassPolicyLockoutSafetyCheck"))
    CreateClusterInput.add_member(:ephemeral, Shapes::ShapeRef.new(shape: EphemeralDuration, location_name: "ephemeral"))
    CreateClusterInput.add_member(:early_access, Shapes::ShapeRef.new(shape: EarlyAccessFeatureList, location_name: "earlyAccess"))
    CreateClusterInput.add_member(:versions, Shapes::ShapeRef.new(shape: VersionList, location_name: "versions"))
    CreateClusterInput.struct_class = Types::CreateClusterInput

    CreateClusterOutput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "identifier"))
    CreateClusterOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ClusterArn, required: true, location_name: "arn"))
    CreateClusterOutput.add_member(:status, Shapes::ShapeRef.new(shape: ClusterStatus, required: true, location_name: "status"))
    CreateClusterOutput.add_member(:creation_time, Shapes::ShapeRef.new(shape: ClusterCreationTime, required: true, location_name: "creationTime"))
    CreateClusterOutput.add_member(:multi_region_properties, Shapes::ShapeRef.new(shape: MultiRegionProperties, location_name: "multiRegionProperties"))
    CreateClusterOutput.add_member(:encryption_details, Shapes::ShapeRef.new(shape: EncryptionDetails, location_name: "encryptionDetails"))
    CreateClusterOutput.add_member(:deletion_protection_enabled, Shapes::ShapeRef.new(shape: DeletionProtectionEnabled, required: true, location_name: "deletionProtectionEnabled"))
    CreateClusterOutput.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, location_name: "endpoint"))
    CreateClusterOutput.add_member(:recovery_details, Shapes::ShapeRef.new(shape: RecoveryDetails, location_name: "recoveryDetails"))
    CreateClusterOutput.add_member(:source, Shapes::ShapeRef.new(shape: ClusterSourceDetails, location_name: "source"))
    CreateClusterOutput.add_member(:metric_groups, Shapes::ShapeRef.new(shape: MetricGroupResponseList, location_name: "metricGroups"))
    CreateClusterOutput.add_member(:versions, Shapes::ShapeRef.new(shape: VersionEntryResponseList, location_name: "versions"))
    CreateClusterOutput.add_member(:ephemeral, Shapes::ShapeRef.new(shape: EphemeralDetails, location_name: "ephemeral"))
    CreateClusterOutput.add_member(:early_access, Shapes::ShapeRef.new(shape: EarlyAccessFeatureList, location_name: "earlyAccess"))
    CreateClusterOutput.struct_class = Types::CreateClusterOutput

    CreateClusterVersionEntry.add_member(:version, Shapes::ShapeRef.new(shape: MvrVersion, required: true, location_name: "version"))
    CreateClusterVersionEntry.struct_class = Types::CreateClusterVersionEntry

    CreateStreamInput.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "clusterIdentifier"))
    CreateStreamInput.add_member(:target_definition, Shapes::ShapeRef.new(shape: TargetDefinition, required: true, location_name: "targetDefinition"))
    CreateStreamInput.add_member(:ordering, Shapes::ShapeRef.new(shape: StreamOrdering, required: true, location_name: "ordering"))
    CreateStreamInput.add_member(:format, Shapes::ShapeRef.new(shape: StreamFormat, required: true, location_name: "format"))
    CreateStreamInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateStreamInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateStreamInput.struct_class = Types::CreateStreamInput

    CreateStreamOutput.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "clusterIdentifier"))
    CreateStreamOutput.add_member(:stream_identifier, Shapes::ShapeRef.new(shape: StreamId, required: true, location_name: "streamIdentifier"))
    CreateStreamOutput.add_member(:arn, Shapes::ShapeRef.new(shape: StreamArn, required: true, location_name: "arn"))
    CreateStreamOutput.add_member(:status, Shapes::ShapeRef.new(shape: StreamStatus, required: true, location_name: "status"))
    CreateStreamOutput.add_member(:creation_time, Shapes::ShapeRef.new(shape: StreamCreationTime, required: true, location_name: "creationTime"))
    CreateStreamOutput.add_member(:ordering, Shapes::ShapeRef.new(shape: StreamOrdering, required: true, location_name: "ordering"))
    CreateStreamOutput.add_member(:format, Shapes::ShapeRef.new(shape: StreamFormat, required: true, location_name: "format"))
    CreateStreamOutput.struct_class = Types::CreateStreamOutput

    DeleteClusterInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "identifier"))
    DeleteClusterInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location: "querystring", location_name: "client-token", metadata: {"idempotencyToken" => true}))
    DeleteClusterInput.struct_class = Types::DeleteClusterInput

    DeleteClusterOutput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "identifier"))
    DeleteClusterOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ClusterArn, required: true, location_name: "arn"))
    DeleteClusterOutput.add_member(:status, Shapes::ShapeRef.new(shape: ClusterStatus, required: true, location_name: "status"))
    DeleteClusterOutput.add_member(:creation_time, Shapes::ShapeRef.new(shape: ClusterCreationTime, required: true, location_name: "creationTime"))
    DeleteClusterOutput.struct_class = Types::DeleteClusterOutput

    DeleteClusterPolicyInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "identifier"))
    DeleteClusterPolicyInput.add_member(:expected_policy_version, Shapes::ShapeRef.new(shape: PolicyVersion, location: "querystring", location_name: "expected-policy-version"))
    DeleteClusterPolicyInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location: "querystring", location_name: "client-token", metadata: {"idempotencyToken" => true}))
    DeleteClusterPolicyInput.struct_class = Types::DeleteClusterPolicyInput

    DeleteClusterPolicyOutput.add_member(:policy_version, Shapes::ShapeRef.new(shape: PolicyVersion, required: true, location_name: "policyVersion"))
    DeleteClusterPolicyOutput.struct_class = Types::DeleteClusterPolicyOutput

    DeleteStreamInput.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "clusterIdentifier"))
    DeleteStreamInput.add_member(:stream_identifier, Shapes::ShapeRef.new(shape: StreamId, required: true, location: "uri", location_name: "streamIdentifier"))
    DeleteStreamInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location: "querystring", location_name: "client-token", metadata: {"idempotencyToken" => true}))
    DeleteStreamInput.struct_class = Types::DeleteStreamInput

    DeleteStreamOutput.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "clusterIdentifier"))
    DeleteStreamOutput.add_member(:stream_identifier, Shapes::ShapeRef.new(shape: StreamId, required: true, location_name: "streamIdentifier"))
    DeleteStreamOutput.add_member(:arn, Shapes::ShapeRef.new(shape: StreamArn, required: true, location_name: "arn"))
    DeleteStreamOutput.add_member(:status, Shapes::ShapeRef.new(shape: StreamStatus, required: true, location_name: "status"))
    DeleteStreamOutput.add_member(:creation_time, Shapes::ShapeRef.new(shape: StreamCreationTime, required: true, location_name: "creationTime"))
    DeleteStreamOutput.struct_class = Types::DeleteStreamOutput

    EarlyAccessFeatureList.member = Shapes::ShapeRef.new(shape: EarlyAccessFeature)

    EncryptionDetails.add_member(:encryption_type, Shapes::ShapeRef.new(shape: EncryptionType, required: true, location_name: "encryptionType"))
    EncryptionDetails.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, location_name: "kmsKeyArn"))
    EncryptionDetails.add_member(:encryption_status, Shapes::ShapeRef.new(shape: EncryptionStatus, required: true, location_name: "encryptionStatus"))
    EncryptionDetails.struct_class = Types::EncryptionDetails

    EphemeralDetails.add_member(:cluster_will_be_deleted_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "clusterWillBeDeletedAt"))
    EphemeralDetails.struct_class = Types::EphemeralDetails

    GetClusterInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "identifier"))
    GetClusterInput.add_member(:include_deleted, Shapes::ShapeRef.new(shape: IncludeDeleted, location: "querystring", location_name: "include-deleted"))
    GetClusterInput.struct_class = Types::GetClusterInput

    GetClusterOutput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "identifier"))
    GetClusterOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ClusterArn, required: true, location_name: "arn"))
    GetClusterOutput.add_member(:status, Shapes::ShapeRef.new(shape: ClusterStatus, required: true, location_name: "status"))
    GetClusterOutput.add_member(:creation_time, Shapes::ShapeRef.new(shape: ClusterCreationTime, required: true, location_name: "creationTime"))
    GetClusterOutput.add_member(:deletion_protection_enabled, Shapes::ShapeRef.new(shape: DeletionProtectionEnabled, required: true, location_name: "deletionProtectionEnabled"))
    GetClusterOutput.add_member(:deletion_time, Shapes::ShapeRef.new(shape: ClusterDeletionTime, location_name: "deletionTime"))
    GetClusterOutput.add_member(:multi_region_properties, Shapes::ShapeRef.new(shape: MultiRegionProperties, location_name: "multiRegionProperties"))
    GetClusterOutput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    GetClusterOutput.add_member(:encryption_details, Shapes::ShapeRef.new(shape: EncryptionDetails, location_name: "encryptionDetails"))
    GetClusterOutput.add_member(:endpoint, Shapes::ShapeRef.new(shape: Endpoint, location_name: "endpoint"))
    GetClusterOutput.add_member(:recovery_details, Shapes::ShapeRef.new(shape: RecoveryDetails, location_name: "recoveryDetails"))
    GetClusterOutput.add_member(:source, Shapes::ShapeRef.new(shape: ClusterSourceDetails, location_name: "source"))
    GetClusterOutput.add_member(:creation_progress_percent, Shapes::ShapeRef.new(shape: CreationProgressPercent, location_name: "creationProgressPercent"))
    GetClusterOutput.add_member(:status_reason, Shapes::ShapeRef.new(shape: ClusterStatusReason, location_name: "statusReason"))
    GetClusterOutput.add_member(:metric_groups, Shapes::ShapeRef.new(shape: MetricGroupResponseList, location_name: "metricGroups"))
    GetClusterOutput.add_member(:versions, Shapes::ShapeRef.new(shape: VersionEntryResponseList, location_name: "versions"))
    GetClusterOutput.add_member(:ephemeral, Shapes::ShapeRef.new(shape: EphemeralDetails, location_name: "ephemeral"))
    GetClusterOutput.add_member(:early_access, Shapes::ShapeRef.new(shape: EarlyAccessFeatureList, location_name: "earlyAccess"))
    GetClusterOutput.struct_class = Types::GetClusterOutput

    GetClusterPolicyInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "identifier"))
    GetClusterPolicyInput.struct_class = Types::GetClusterPolicyInput

    GetClusterPolicyOutput.add_member(:policy, Shapes::ShapeRef.new(shape: PolicyDocument, required: true, location_name: "policy"))
    GetClusterPolicyOutput.add_member(:policy_version, Shapes::ShapeRef.new(shape: PolicyVersion, required: true, location_name: "policyVersion"))
    GetClusterPolicyOutput.struct_class = Types::GetClusterPolicyOutput

    GetStreamInput.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "clusterIdentifier"))
    GetStreamInput.add_member(:stream_identifier, Shapes::ShapeRef.new(shape: StreamId, required: true, location: "uri", location_name: "streamIdentifier"))
    GetStreamInput.struct_class = Types::GetStreamInput

    GetStreamOutput.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "clusterIdentifier"))
    GetStreamOutput.add_member(:stream_identifier, Shapes::ShapeRef.new(shape: StreamId, required: true, location_name: "streamIdentifier"))
    GetStreamOutput.add_member(:arn, Shapes::ShapeRef.new(shape: StreamArn, required: true, location_name: "arn"))
    GetStreamOutput.add_member(:status, Shapes::ShapeRef.new(shape: StreamStatus, required: true, location_name: "status"))
    GetStreamOutput.add_member(:creation_time, Shapes::ShapeRef.new(shape: StreamCreationTime, required: true, location_name: "creationTime"))
    GetStreamOutput.add_member(:ordering, Shapes::ShapeRef.new(shape: StreamOrdering, required: true, location_name: "ordering"))
    GetStreamOutput.add_member(:format, Shapes::ShapeRef.new(shape: StreamFormat, required: true, location_name: "format"))
    GetStreamOutput.add_member(:target_definition, Shapes::ShapeRef.new(shape: TargetDefinition, location_name: "targetDefinition"))
    GetStreamOutput.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    GetStreamOutput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    GetStreamOutput.struct_class = Types::GetStreamOutput

    GetVpcEndpointServiceNameInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "identifier"))
    GetVpcEndpointServiceNameInput.struct_class = Types::GetVpcEndpointServiceNameInput

    GetVpcEndpointServiceNameOutput.add_member(:service_name, Shapes::ShapeRef.new(shape: ServiceName, required: true, location_name: "serviceName"))
    GetVpcEndpointServiceNameOutput.add_member(:cluster_vpc_endpoint, Shapes::ShapeRef.new(shape: ClusterVpcEndpoint, location_name: "clusterVpcEndpoint"))
    GetVpcEndpointServiceNameOutput.struct_class = Types::GetVpcEndpointServiceNameOutput

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    KinesisTargetDefinition.add_member(:stream_arn, Shapes::ShapeRef.new(shape: KinesisStreamArn, required: true, location_name: "streamArn"))
    KinesisTargetDefinition.add_member(:role_arn, Shapes::ShapeRef.new(shape: RoleArn, required: true, location_name: "roleArn"))
    KinesisTargetDefinition.struct_class = Types::KinesisTargetDefinition

    ListClustersInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "max-results"))
    ListClustersInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "next-token"))
    ListClustersInput.add_member(:include_deleted, Shapes::ShapeRef.new(shape: IncludeDeleted, location: "querystring", location_name: "include-deleted"))
    ListClustersInput.struct_class = Types::ListClustersInput

    ListClustersOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListClustersOutput.add_member(:clusters, Shapes::ShapeRef.new(shape: ClusterList, required: true, location_name: "clusters"))
    ListClustersOutput.struct_class = Types::ListClustersOutput

    ListStreamsInput.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "clusterIdentifier"))
    ListStreamsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "max-results"))
    ListStreamsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "next-token"))
    ListStreamsInput.struct_class = Types::ListStreamsInput

    ListStreamsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListStreamsOutput.add_member(:streams, Shapes::ShapeRef.new(shape: StreamList, required: true, location_name: "streams"))
    ListStreamsOutput.struct_class = Types::ListStreamsOutput

    ListTagsForResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "resourceArn"))
    ListTagsForResourceInput.struct_class = Types::ListTagsForResourceInput

    ListTagsForResourceOutput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    ListTagsForResourceOutput.struct_class = Types::ListTagsForResourceOutput

    MetricGroupRequest.add_member(:metric_group, Shapes::ShapeRef.new(shape: MetricGroup, required: true, location_name: "metricGroup"))
    MetricGroupRequest.struct_class = Types::MetricGroupRequest

    MetricGroupRequestList.member = Shapes::ShapeRef.new(shape: MetricGroupRequest)

    MetricGroupResponse.add_member(:metric_group, Shapes::ShapeRef.new(shape: MetricGroup, required: true, location_name: "metricGroup"))
    MetricGroupResponse.struct_class = Types::MetricGroupResponse

    MetricGroupResponseList.member = Shapes::ShapeRef.new(shape: MetricGroupResponse)

    MultiRegionProperties.add_member(:witness_region, Shapes::ShapeRef.new(shape: Region, location_name: "witnessRegion"))
    MultiRegionProperties.add_member(:clusters, Shapes::ShapeRef.new(shape: ClusterArnList, location_name: "clusters"))
    MultiRegionProperties.add_member(:multi_region_enabled, Shapes::ShapeRef.new(shape: Boolean, location_name: "multiRegionEnabled"))
    MultiRegionProperties.struct_class = Types::MultiRegionProperties

    PointInTimeSource.add_member(:source_cluster_identifier, Shapes::ShapeRef.new(shape: ClusterIdentifier, required: true, location_name: "sourceClusterIdentifier"))
    PointInTimeSource.add_member(:target, Shapes::ShapeRef.new(shape: PointInTimeTarget, required: true, location_name: "target"))
    PointInTimeSource.struct_class = Types::PointInTimeSource

    PointInTimeSourceDetails.add_member(:source_cluster_arn, Shapes::ShapeRef.new(shape: ClusterArn, required: true, location_name: "sourceClusterArn"))
    PointInTimeSourceDetails.struct_class = Types::PointInTimeSourceDetails

    PointInTimeTarget.add_member(:timestamp, Shapes::ShapeRef.new(shape: Timestamp, location_name: "timestamp"))
    PointInTimeTarget.add_member(:timespec, Shapes::ShapeRef.new(shape: Timespec, location_name: "timespec"))
    PointInTimeTarget.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    PointInTimeTarget.add_member_subclass(:timestamp, Types::PointInTimeTarget::Timestamp)
    PointInTimeTarget.add_member_subclass(:timespec, Types::PointInTimeTarget::Timespec)
    PointInTimeTarget.add_member_subclass(:unknown, Types::PointInTimeTarget::Unknown)
    PointInTimeTarget.struct_class = Types::PointInTimeTarget

    PutClusterPolicyInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "identifier"))
    PutClusterPolicyInput.add_member(:policy, Shapes::ShapeRef.new(shape: PolicyDocument, required: true, location_name: "policy"))
    PutClusterPolicyInput.add_member(:bypass_policy_lockout_safety_check, Shapes::ShapeRef.new(shape: BypassPolicyLockoutSafetyCheck, location_name: "bypassPolicyLockoutSafetyCheck"))
    PutClusterPolicyInput.add_member(:expected_policy_version, Shapes::ShapeRef.new(shape: PolicyVersion, location_name: "expectedPolicyVersion"))
    PutClusterPolicyInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    PutClusterPolicyInput.struct_class = Types::PutClusterPolicyInput

    PutClusterPolicyOutput.add_member(:policy_version, Shapes::ShapeRef.new(shape: PolicyVersion, required: true, location_name: "policyVersion"))
    PutClusterPolicyOutput.struct_class = Types::PutClusterPolicyOutput

    RecoveryDetails.add_member(:earliest_recoverable_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "earliestRecoverableTime"))
    RecoveryDetails.add_member(:recovery_period_in_days, Shapes::ShapeRef.new(shape: RecoveryPeriodInDays, required: true, location_name: "recoveryPeriodInDays"))
    RecoveryDetails.add_member(:recoverable_until, Shapes::ShapeRef.new(shape: Timestamp, location_name: "recoverableUntil"))
    RecoveryDetails.struct_class = Types::RecoveryDetails

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceId"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "resourceType"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "serviceCode"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, required: true, location_name: "quotaCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    StatusReason.add_member(:error, Shapes::ShapeRef.new(shape: StreamFailureErrorCode, required: true, location_name: "error"))
    StatusReason.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "updatedAt"))
    StatusReason.struct_class = Types::StatusReason

    StreamList.member = Shapes::ShapeRef.new(shape: StreamSummary)

    StreamSummary.add_member(:cluster_identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "clusterIdentifier"))
    StreamSummary.add_member(:stream_identifier, Shapes::ShapeRef.new(shape: StreamId, required: true, location_name: "streamIdentifier"))
    StreamSummary.add_member(:arn, Shapes::ShapeRef.new(shape: StreamArn, required: true, location_name: "arn"))
    StreamSummary.add_member(:creation_time, Shapes::ShapeRef.new(shape: StreamCreationTime, required: true, location_name: "creationTime"))
    StreamSummary.add_member(:status, Shapes::ShapeRef.new(shape: StreamStatus, required: true, location_name: "status"))
    StreamSummary.struct_class = Types::StreamSummary

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "resourceArn"))
    TagResourceInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    TagResourceInput.struct_class = Types::TagResourceInput

    TargetDefinition.add_member(:kinesis, Shapes::ShapeRef.new(shape: KinesisTargetDefinition, location_name: "kinesis"))
    TargetDefinition.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TargetDefinition.add_member_subclass(:kinesis, Types::TargetDefinition::Kinesis)
    TargetDefinition.add_member_subclass(:unknown, Types::TargetDefinition::Unknown)
    TargetDefinition.struct_class = Types::TargetDefinition

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ThrottlingException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ThrottlingException.struct_class = Types::ThrottlingException

    Timespec.add_member(:seconds, Shapes::ShapeRef.new(shape: TimespecSecondsLong, required: true, location_name: "seconds"))
    Timespec.add_member(:nanoseconds, Shapes::ShapeRef.new(shape: TimespecNanosecondsInteger, location_name: "nanoseconds"))
    Timespec.struct_class = Types::Timespec

    UntagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "resourceArn"))
    UntagResourceInput.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location: "querystring", location_name: "tagKeys"))
    UntagResourceInput.struct_class = Types::UntagResourceInput

    UpdateClusterInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location: "uri", location_name: "identifier"))
    UpdateClusterInput.add_member(:deletion_protection_enabled, Shapes::ShapeRef.new(shape: DeletionProtectionEnabled, location_name: "deletionProtectionEnabled"))
    UpdateClusterInput.add_member(:kms_encryption_key, Shapes::ShapeRef.new(shape: KmsEncryptionKey, location_name: "kmsEncryptionKey"))
    UpdateClusterInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    UpdateClusterInput.add_member(:multi_region_properties, Shapes::ShapeRef.new(shape: MultiRegionProperties, location_name: "multiRegionProperties"))
    UpdateClusterInput.add_member(:recovery_period_in_days, Shapes::ShapeRef.new(shape: RecoveryPeriodInDays, location_name: "recoveryPeriodInDays"))
    UpdateClusterInput.add_member(:metric_groups, Shapes::ShapeRef.new(shape: MetricGroupRequestList, location_name: "metricGroups"))
    UpdateClusterInput.add_member(:versions, Shapes::ShapeRef.new(shape: VersionEntryRequestList, location_name: "versions"))
    UpdateClusterInput.struct_class = Types::UpdateClusterInput

    UpdateClusterOutput.add_member(:identifier, Shapes::ShapeRef.new(shape: ClusterId, required: true, location_name: "identifier"))
    UpdateClusterOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ClusterArn, required: true, location_name: "arn"))
    UpdateClusterOutput.add_member(:status, Shapes::ShapeRef.new(shape: ClusterStatus, required: true, location_name: "status"))
    UpdateClusterOutput.add_member(:creation_time, Shapes::ShapeRef.new(shape: ClusterCreationTime, required: true, location_name: "creationTime"))
    UpdateClusterOutput.struct_class = Types::UpdateClusterOutput

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, required: true, location_name: "reason"))
    ValidationException.add_member(:field_list, Shapes::ShapeRef.new(shape: ValidationExceptionFieldList, location_name: "fieldList"))
    ValidationException.struct_class = Types::ValidationException

    ValidationExceptionField.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    ValidationExceptionField.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationExceptionField.struct_class = Types::ValidationExceptionField

    ValidationExceptionFieldList.member = Shapes::ShapeRef.new(shape: ValidationExceptionField)

    VersionEntryRequest.add_member(:version, Shapes::ShapeRef.new(shape: MvrVersion, required: true, location_name: "version"))
    VersionEntryRequest.add_member(:action, Shapes::ShapeRef.new(shape: VersionAction, required: true, location_name: "action"))
    VersionEntryRequest.struct_class = Types::VersionEntryRequest

    VersionEntryRequestList.member = Shapes::ShapeRef.new(shape: VersionEntryRequest)

    VersionEntryResponse.add_member(:version, Shapes::ShapeRef.new(shape: MvrVersion, required: true, location_name: "version"))
    VersionEntryResponse.add_member(:action, Shapes::ShapeRef.new(shape: VersionAction, required: true, location_name: "action"))
    VersionEntryResponse.add_member(:status, Shapes::ShapeRef.new(shape: VersionStatus, required: true, location_name: "status"))
    VersionEntryResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: VersionEntryResponseStatusReasonString, location_name: "statusReason"))
    VersionEntryResponse.struct_class = Types::VersionEntryResponse

    VersionEntryResponseList.member = Shapes::ShapeRef.new(shape: VersionEntryResponse)

    VersionList.member = Shapes::ShapeRef.new(shape: CreateClusterVersionEntry)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2018-05-10"

      api.metadata = {
        "apiVersion" => "2018-05-10",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "dsql",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "Amazon Aurora DSQL",
        "serviceId" => "DSQL",
        "signatureVersion" => "v4",
        "signingName" => "dsql",
        "uid" => "dsql-2018-05-10",
      }

      api.add_operation(:create_cluster, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCluster"
        o.http_method = "POST"
        o.http_request_uri = "/cluster"
        o.input = Shapes::ShapeRef.new(shape: CreateClusterInput)
        o.output = Shapes::ShapeRef.new(shape: CreateClusterOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_stream, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateStream"
        o.http_method = "POST"
        o.http_request_uri = "/stream/{clusterIdentifier}"
        o.input = Shapes::ShapeRef.new(shape: CreateStreamInput)
        o.output = Shapes::ShapeRef.new(shape: CreateStreamOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_cluster, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCluster"
        o.http_method = "DELETE"
        o.http_request_uri = "/cluster/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: DeleteClusterInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteClusterOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_cluster_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteClusterPolicy"
        o.http_method = "DELETE"
        o.http_request_uri = "/cluster/{identifier}/policy"
        o.input = Shapes::ShapeRef.new(shape: DeleteClusterPolicyInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteClusterPolicyOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_stream, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteStream"
        o.http_method = "DELETE"
        o.http_request_uri = "/stream/{clusterIdentifier}/{streamIdentifier}"
        o.input = Shapes::ShapeRef.new(shape: DeleteStreamInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteStreamOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:get_cluster, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCluster"
        o.http_method = "GET"
        o.http_request_uri = "/cluster/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: GetClusterInput)
        o.output = Shapes::ShapeRef.new(shape: GetClusterOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_cluster_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetClusterPolicy"
        o.http_method = "GET"
        o.http_request_uri = "/cluster/{identifier}/policy"
        o.input = Shapes::ShapeRef.new(shape: GetClusterPolicyInput)
        o.output = Shapes::ShapeRef.new(shape: GetClusterPolicyOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_stream, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetStream"
        o.http_method = "GET"
        o.http_request_uri = "/stream/{clusterIdentifier}/{streamIdentifier}"
        o.input = Shapes::ShapeRef.new(shape: GetStreamInput)
        o.output = Shapes::ShapeRef.new(shape: GetStreamOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_vpc_endpoint_service_name, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetVpcEndpointServiceName"
        o.http_method = "GET"
        o.http_request_uri = "/clusters/{identifier}/vpc-endpoint-service-name"
        o.input = Shapes::ShapeRef.new(shape: GetVpcEndpointServiceNameInput)
        o.output = Shapes::ShapeRef.new(shape: GetVpcEndpointServiceNameOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:list_clusters, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListClusters"
        o.http_method = "GET"
        o.http_request_uri = "/cluster"
        o.input = Shapes::ShapeRef.new(shape: ListClustersInput)
        o.output = Shapes::ShapeRef.new(shape: ListClustersOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_streams, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListStreams"
        o.http_method = "GET"
        o.http_request_uri = "/stream/{clusterIdentifier}"
        o.input = Shapes::ShapeRef.new(shape: ListStreamsInput)
        o.output = Shapes::ShapeRef.new(shape: ListStreamsOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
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
        o.http_method = "GET"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceInput)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:put_cluster_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutClusterPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/cluster/{identifier}/policy"
        o.input = Shapes::ShapeRef.new(shape: PutClusterPolicyInput)
        o.output = Shapes::ShapeRef.new(shape: PutClusterPolicyOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: TagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "DELETE"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:update_cluster, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateCluster"
        o.http_method = "POST"
        o.http_request_uri = "/cluster/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: UpdateClusterInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateClusterOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)
    end

  end
end
