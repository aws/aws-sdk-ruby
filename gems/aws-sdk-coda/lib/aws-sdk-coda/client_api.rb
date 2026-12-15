# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::CODA
  # @api private
  module ClientApi

    include Seahorse::Model

    AcceptDelegationInput = Shapes::StructureShape.new(name: 'AcceptDelegationInput')
    AcceptDelegationOutput = Shapes::StructureShape.new(name: 'AcceptDelegationOutput')
    AcceptDelegationRenewalInput = Shapes::StructureShape.new(name: 'AcceptDelegationRenewalInput')
    AcceptDelegationRenewalOutput = Shapes::StructureShape.new(name: 'AcceptDelegationRenewalOutput')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessGroupArn = Shapes::StringShape.new(name: 'AccessGroupArn')
    AccessGroupDetail = Shapes::StructureShape.new(name: 'AccessGroupDetail')
    AccessGroupName = Shapes::StringShape.new(name: 'AccessGroupName')
    AccessGroupSummary = Shapes::StructureShape.new(name: 'AccessGroupSummary')
    AccessGroupSummaryList = Shapes::ListShape.new(name: 'AccessGroupSummaryList')
    AccountId = Shapes::StringShape.new(name: 'AccountId')
    Arn = Shapes::StringShape.new(name: 'Arn')
    AssociateCapabilityGrantInput = Shapes::StructureShape.new(name: 'AssociateCapabilityGrantInput')
    AssociateCapabilityGrantOutput = Shapes::StructureShape.new(name: 'AssociateCapabilityGrantOutput')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    CancelDelegationInput = Shapes::StructureShape.new(name: 'CancelDelegationInput')
    CancelDelegationOutput = Shapes::StructureShape.new(name: 'CancelDelegationOutput')
    CapabilityArn = Shapes::StringShape.new(name: 'CapabilityArn')
    CapabilityArnList = Shapes::ListShape.new(name: 'CapabilityArnList')
    CapabilityDetail = Shapes::StructureShape.new(name: 'CapabilityDetail')
    CapabilityGrantArn = Shapes::StringShape.new(name: 'CapabilityGrantArn')
    CapabilityGrantDetail = Shapes::StructureShape.new(name: 'CapabilityGrantDetail')
    CapabilityGrantSummary = Shapes::StructureShape.new(name: 'CapabilityGrantSummary')
    CapabilityGrantSummaryList = Shapes::ListShape.new(name: 'CapabilityGrantSummaryList')
    CapabilityName = Shapes::StringShape.new(name: 'CapabilityName')
    CapabilityParameterDefinition = Shapes::StructureShape.new(name: 'CapabilityParameterDefinition')
    CapabilityParameterDefinitionList = Shapes::ListShape.new(name: 'CapabilityParameterDefinitionList')
    CapabilityParameterValue = Shapes::StringShape.new(name: 'CapabilityParameterValue')
    CapabilitySummary = Shapes::StructureShape.new(name: 'CapabilitySummary')
    CapabilitySummaryList = Shapes::ListShape.new(name: 'CapabilitySummaryList')
    CapabilityType = Shapes::StringShape.new(name: 'CapabilityType')
    CapabilityTypeFilter = Shapes::StructureShape.new(name: 'CapabilityTypeFilter')
    CapabilityTypeFilterList = Shapes::ListShape.new(name: 'CapabilityTypeFilterList')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    CreateAccessGroupInput = Shapes::StructureShape.new(name: 'CreateAccessGroupInput')
    CreateAccessGroupOutput = Shapes::StructureShape.new(name: 'CreateAccessGroupOutput')
    CreateCapabilityInput = Shapes::StructureShape.new(name: 'CreateCapabilityInput')
    CreateCapabilityOutput = Shapes::StructureShape.new(name: 'CreateCapabilityOutput')
    CreateDelegationInput = Shapes::StructureShape.new(name: 'CreateDelegationInput')
    CreateDelegationOutput = Shapes::StructureShape.new(name: 'CreateDelegationOutput')
    CreateDelegationRenewalInput = Shapes::StructureShape.new(name: 'CreateDelegationRenewalInput')
    CreateDelegationRenewalOutput = Shapes::StructureShape.new(name: 'CreateDelegationRenewalOutput')
    CreatePackageInput = Shapes::StructureShape.new(name: 'CreatePackageInput')
    CreatePackageOutput = Shapes::StructureShape.new(name: 'CreatePackageOutput')
    DelegationAcknowledgment = Shapes::StringShape.new(name: 'DelegationAcknowledgment')
    DelegationAcknowledgmentList = Shapes::ListShape.new(name: 'DelegationAcknowledgmentList')
    DelegationArn = Shapes::StringShape.new(name: 'DelegationArn')
    DelegationCapability = Shapes::StructureShape.new(name: 'DelegationCapability')
    DelegationCapabilityList = Shapes::ListShape.new(name: 'DelegationCapabilityList')
    DelegationCapabilityParameter = Shapes::StructureShape.new(name: 'DelegationCapabilityParameter')
    DelegationCapabilityParameterList = Shapes::ListShape.new(name: 'DelegationCapabilityParameterList')
    DelegationDetail = Shapes::StructureShape.new(name: 'DelegationDetail')
    DelegationDirection = Shapes::StringShape.new(name: 'DelegationDirection')
    DelegationMessage = Shapes::StringShape.new(name: 'DelegationMessage')
    DelegationStatus = Shapes::StringShape.new(name: 'DelegationStatus')
    DelegationStatusFilter = Shapes::StructureShape.new(name: 'DelegationStatusFilter')
    DelegationStatusFilterList = Shapes::ListShape.new(name: 'DelegationStatusFilterList')
    DelegationStatusReason = Shapes::StringShape.new(name: 'DelegationStatusReason')
    DelegationSummary = Shapes::StructureShape.new(name: 'DelegationSummary')
    DelegationSummaryList = Shapes::ListShape.new(name: 'DelegationSummaryList')
    DelegationTarget = Shapes::UnionShape.new(name: 'DelegationTarget')
    DelegationTransition = Shapes::StructureShape.new(name: 'DelegationTransition')
    DeleteAccessGroupInput = Shapes::StructureShape.new(name: 'DeleteAccessGroupInput')
    DeleteAccessGroupOutput = Shapes::StructureShape.new(name: 'DeleteAccessGroupOutput')
    DeleteCapabilityInput = Shapes::StructureShape.new(name: 'DeleteCapabilityInput')
    DeleteCapabilityOutput = Shapes::StructureShape.new(name: 'DeleteCapabilityOutput')
    DeletePackageInput = Shapes::StructureShape.new(name: 'DeletePackageInput')
    DeletePackageOutput = Shapes::StructureShape.new(name: 'DeletePackageOutput')
    Description = Shapes::StringShape.new(name: 'Description')
    DisassociateCapabilityGrantInput = Shapes::StructureShape.new(name: 'DisassociateCapabilityGrantInput')
    DisassociateCapabilityGrantOutput = Shapes::StructureShape.new(name: 'DisassociateCapabilityGrantOutput')
    DisplayName = Shapes::StringShape.new(name: 'DisplayName')
    FilterComparison = Shapes::StringShape.new(name: 'FilterComparison')
    FilterValue = Shapes::StringShape.new(name: 'FilterValue')
    GetAccessGroupInput = Shapes::StructureShape.new(name: 'GetAccessGroupInput')
    GetAccessGroupOutput = Shapes::StructureShape.new(name: 'GetAccessGroupOutput')
    GetAccessGroupPolicyInput = Shapes::StructureShape.new(name: 'GetAccessGroupPolicyInput')
    GetAccessGroupPolicyOutput = Shapes::StructureShape.new(name: 'GetAccessGroupPolicyOutput')
    GetCapabilityGrantInput = Shapes::StructureShape.new(name: 'GetCapabilityGrantInput')
    GetCapabilityGrantOutput = Shapes::StructureShape.new(name: 'GetCapabilityGrantOutput')
    GetCapabilityInput = Shapes::StructureShape.new(name: 'GetCapabilityInput')
    GetCapabilityOutput = Shapes::StructureShape.new(name: 'GetCapabilityOutput')
    GetDelegationInput = Shapes::StructureShape.new(name: 'GetDelegationInput')
    GetDelegationOutput = Shapes::StructureShape.new(name: 'GetDelegationOutput')
    GetLinkedAccountInput = Shapes::StructureShape.new(name: 'GetLinkedAccountInput')
    GetLinkedAccountOutput = Shapes::StructureShape.new(name: 'GetLinkedAccountOutput')
    GetPackageInput = Shapes::StructureShape.new(name: 'GetPackageInput')
    GetPackageOutput = Shapes::StructureShape.new(name: 'GetPackageOutput')
    GetSettingsInput = Shapes::StructureShape.new(name: 'GetSettingsInput')
    GetSettingsOutput = Shapes::StructureShape.new(name: 'GetSettingsOutput')
    GrantStatus = Shapes::StringShape.new(name: 'GrantStatus')
    GrantStatusFilter = Shapes::StructureShape.new(name: 'GrantStatusFilter')
    GrantStatusFilterList = Shapes::ListShape.new(name: 'GrantStatusFilterList')
    GrantType = Shapes::StringShape.new(name: 'GrantType')
    GrantTypeFilter = Shapes::StructureShape.new(name: 'GrantTypeFilter')
    GrantTypeFilterList = Shapes::ListShape.new(name: 'GrantTypeFilterList')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    LinkedAccountArn = Shapes::StringShape.new(name: 'LinkedAccountArn')
    LinkedAccountDetail = Shapes::StructureShape.new(name: 'LinkedAccountDetail')
    LinkedAccountSummary = Shapes::StructureShape.new(name: 'LinkedAccountSummary')
    LinkedAccountSummaryList = Shapes::ListShape.new(name: 'LinkedAccountSummaryList')
    ListAccessGroupsInput = Shapes::StructureShape.new(name: 'ListAccessGroupsInput')
    ListAccessGroupsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListAccessGroupsInputMaxResultsInteger')
    ListAccessGroupsOutput = Shapes::StructureShape.new(name: 'ListAccessGroupsOutput')
    ListCapabilitiesInput = Shapes::StructureShape.new(name: 'ListCapabilitiesInput')
    ListCapabilitiesInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListCapabilitiesInputMaxResultsInteger')
    ListCapabilitiesOutput = Shapes::StructureShape.new(name: 'ListCapabilitiesOutput')
    ListCapabilityGrantsInput = Shapes::StructureShape.new(name: 'ListCapabilityGrantsInput')
    ListCapabilityGrantsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListCapabilityGrantsInputMaxResultsInteger')
    ListCapabilityGrantsOutput = Shapes::StructureShape.new(name: 'ListCapabilityGrantsOutput')
    ListDelegationsInput = Shapes::StructureShape.new(name: 'ListDelegationsInput')
    ListDelegationsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListDelegationsInputMaxResultsInteger')
    ListDelegationsOutput = Shapes::StructureShape.new(name: 'ListDelegationsOutput')
    ListLinkedAccountsInput = Shapes::StructureShape.new(name: 'ListLinkedAccountsInput')
    ListLinkedAccountsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListLinkedAccountsInputMaxResultsInteger')
    ListLinkedAccountsOutput = Shapes::StructureShape.new(name: 'ListLinkedAccountsOutput')
    ListPackagesInput = Shapes::StructureShape.new(name: 'ListPackagesInput')
    ListPackagesInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListPackagesInputMaxResultsInteger')
    ListPackagesOutput = Shapes::StructureShape.new(name: 'ListPackagesOutput')
    ListTagsForResourceInput = Shapes::StructureShape.new(name: 'ListTagsForResourceInput')
    ListTagsForResourceOutput = Shapes::StructureShape.new(name: 'ListTagsForResourceOutput')
    ManagedPolicyArn = Shapes::StringShape.new(name: 'ManagedPolicyArn')
    ManagedPolicyArnList = Shapes::ListShape.new(name: 'ManagedPolicyArnList')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    OrganizationTarget = Shapes::StructureShape.new(name: 'OrganizationTarget')
    OrganizationalUnitId = Shapes::StringShape.new(name: 'OrganizationalUnitId')
    OrganizationalUnitIdList = Shapes::ListShape.new(name: 'OrganizationalUnitIdList')
    OrganizationalUnitsTarget = Shapes::StructureShape.new(name: 'OrganizationalUnitsTarget')
    OwnerType = Shapes::StringShape.new(name: 'OwnerType')
    PackageArn = Shapes::StringShape.new(name: 'PackageArn')
    PackageDetail = Shapes::StructureShape.new(name: 'PackageDetail')
    PackageName = Shapes::StringShape.new(name: 'PackageName')
    PackageSummary = Shapes::StructureShape.new(name: 'PackageSummary')
    PackageSummaryList = Shapes::ListShape.new(name: 'PackageSummaryList')
    ParameterName = Shapes::StringShape.new(name: 'ParameterName')
    ParameterSource = Shapes::StringShape.new(name: 'ParameterSource')
    ParameterType = Shapes::StringShape.new(name: 'ParameterType')
    ParameterValue = Shapes::StructureShape.new(name: 'ParameterValue')
    ParameterValueList = Shapes::ListShape.new(name: 'ParameterValueList')
    PolicyDocument = Shapes::StringShape.new(name: 'PolicyDocument')
    PutAccessGroupPolicyInput = Shapes::StructureShape.new(name: 'PutAccessGroupPolicyInput')
    PutAccessGroupPolicyOutput = Shapes::StructureShape.new(name: 'PutAccessGroupPolicyOutput')
    RejectDelegationInput = Shapes::StructureShape.new(name: 'RejectDelegationInput')
    RejectDelegationOutput = Shapes::StructureShape.new(name: 'RejectDelegationOutput')
    RejectDelegationRenewalInput = Shapes::StructureShape.new(name: 'RejectDelegationRenewalInput')
    RejectDelegationRenewalOutput = Shapes::StructureShape.new(name: 'RejectDelegationRenewalOutput')
    RenewalStatus = Shapes::StringShape.new(name: 'RenewalStatus')
    RenewalStatusFilter = Shapes::StructureShape.new(name: 'RenewalStatusFilter')
    RenewalStatusFilterList = Shapes::ListShape.new(name: 'RenewalStatusFilterList')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceType = Shapes::StringShape.new(name: 'ResourceType')
    RevokeDelegationInput = Shapes::StructureShape.new(name: 'RevokeDelegationInput')
    RevokeDelegationOutput = Shapes::StructureShape.new(name: 'RevokeDelegationOutput')
    RoleArn = Shapes::StringShape.new(name: 'RoleArn')
    RoleName = Shapes::StringShape.new(name: 'RoleName')
    RoleTagMap = Shapes::MapShape.new(name: 'RoleTagMap')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SessionContextMapping = Shapes::StructureShape.new(name: 'SessionContextMapping')
    SessionContextValueExpression = Shapes::StringShape.new(name: 'SessionContextValueExpression')
    SettingsDetail = Shapes::StructureShape.new(name: 'SettingsDetail')
    String = Shapes::StringShape.new(name: 'String')
    StringFilter = Shapes::StructureShape.new(name: 'StringFilter')
    StringFilterList = Shapes::ListShape.new(name: 'StringFilterList')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceInput = Shapes::StructureShape.new(name: 'TagResourceInput')
    TagResourceOutput = Shapes::StructureShape.new(name: 'TagResourceOutput')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TargetName = Shapes::StringShape.new(name: 'TargetName')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    UntagResourceInput = Shapes::StructureShape.new(name: 'UntagResourceInput')
    UntagResourceOutput = Shapes::StructureShape.new(name: 'UntagResourceOutput')
    UpdateAccessGroupInput = Shapes::StructureShape.new(name: 'UpdateAccessGroupInput')
    UpdateAccessGroupOutput = Shapes::StructureShape.new(name: 'UpdateAccessGroupOutput')
    UpdateLinkedAccountInput = Shapes::StructureShape.new(name: 'UpdateLinkedAccountInput')
    UpdateLinkedAccountOutput = Shapes::StructureShape.new(name: 'UpdateLinkedAccountOutput')
    UpdateSettingsInput = Shapes::StructureShape.new(name: 'UpdateSettingsInput')
    UpdateSettingsOutput = Shapes::StructureShape.new(name: 'UpdateSettingsOutput')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    errorMessage = Shapes::StringShape.new(name: 'errorMessage')

    AcceptDelegationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    AcceptDelegationInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    AcceptDelegationInput.add_member(:acknowledgments, Shapes::ShapeRef.new(shape: DelegationAcknowledgmentList, required: true, location_name: "Acknowledgments"))
    AcceptDelegationInput.add_member(:capability_parameters, Shapes::ShapeRef.new(shape: DelegationCapabilityParameterList, location_name: "CapabilityParameters"))
    AcceptDelegationInput.struct_class = Types::AcceptDelegationInput

    AcceptDelegationOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationTransition, required: true, location_name: "Delegation"))
    AcceptDelegationOutput.struct_class = Types::AcceptDelegationOutput

    AcceptDelegationRenewalInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    AcceptDelegationRenewalInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    AcceptDelegationRenewalInput.struct_class = Types::AcceptDelegationRenewalInput

    AcceptDelegationRenewalOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationTransition, required: true, location_name: "Delegation"))
    AcceptDelegationRenewalOutput.struct_class = Types::AcceptDelegationRenewalOutput

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AccessGroupDetail.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    AccessGroupDetail.add_member(:name, Shapes::ShapeRef.new(shape: AccessGroupName, required: true, location_name: "Name"))
    AccessGroupDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    AccessGroupDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    AccessGroupDetail.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    AccessGroupDetail.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    AccessGroupDetail.struct_class = Types::AccessGroupDetail

    AccessGroupSummary.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    AccessGroupSummary.add_member(:name, Shapes::ShapeRef.new(shape: AccessGroupName, required: true, location_name: "Name"))
    AccessGroupSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    AccessGroupSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    AccessGroupSummary.struct_class = Types::AccessGroupSummary

    AccessGroupSummaryList.member = Shapes::ShapeRef.new(shape: AccessGroupSummary)

    AssociateCapabilityGrantInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    AssociateCapabilityGrantInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    AssociateCapabilityGrantInput.add_member(:capability_grant_arn, Shapes::ShapeRef.new(shape: CapabilityGrantArn, required: true, location_name: "CapabilityGrantArn"))
    AssociateCapabilityGrantInput.struct_class = Types::AssociateCapabilityGrantInput

    AssociateCapabilityGrantOutput.struct_class = Types::AssociateCapabilityGrantOutput

    CancelDelegationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CancelDelegationInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    CancelDelegationInput.struct_class = Types::CancelDelegationInput

    CancelDelegationOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationDetail, required: true, location_name: "Delegation"))
    CancelDelegationOutput.struct_class = Types::CancelDelegationOutput

    CapabilityArnList.member = Shapes::ShapeRef.new(shape: CapabilityArn)

    CapabilityDetail.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    CapabilityDetail.add_member(:owner_type, Shapes::ShapeRef.new(shape: OwnerType, required: true, location_name: "OwnerType"))
    CapabilityDetail.add_member(:name, Shapes::ShapeRef.new(shape: CapabilityName, required: true, location_name: "Name"))
    CapabilityDetail.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    CapabilityDetail.add_member(:type, Shapes::ShapeRef.new(shape: CapabilityType, required: true, location_name: "Type"))
    CapabilityDetail.add_member(:default_role_name, Shapes::ShapeRef.new(shape: RoleName, location_name: "DefaultRoleName"))
    CapabilityDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    CapabilityDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    CapabilityDetail.add_member(:managed_policy_arns, Shapes::ShapeRef.new(shape: ManagedPolicyArnList, location_name: "ManagedPolicyArns"))
    CapabilityDetail.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyDocument, location_name: "PolicyDocument"))
    CapabilityDetail.add_member(:parameter_definitions, Shapes::ShapeRef.new(shape: CapabilityParameterDefinitionList, location_name: "ParameterDefinitions"))
    CapabilityDetail.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CapabilityDetail.struct_class = Types::CapabilityDetail

    CapabilityGrantDetail.add_member(:capability_grant_arn, Shapes::ShapeRef.new(shape: CapabilityGrantArn, required: true, location_name: "CapabilityGrantArn"))
    CapabilityGrantDetail.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    CapabilityGrantDetail.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    CapabilityGrantDetail.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: LinkedAccountArn, required: true, location_name: "LinkedAccountArn"))
    CapabilityGrantDetail.add_member(:type, Shapes::ShapeRef.new(shape: GrantType, required: true, location_name: "Type"))
    CapabilityGrantDetail.add_member(:status, Shapes::ShapeRef.new(shape: GrantStatus, required: true, location_name: "Status"))
    CapabilityGrantDetail.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ExpiresAt"))
    CapabilityGrantDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    CapabilityGrantDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    CapabilityGrantDetail.add_member(:role_arn, Shapes::ShapeRef.new(shape: RoleArn, location_name: "RoleArn"))
    CapabilityGrantDetail.add_member(:parameters, Shapes::ShapeRef.new(shape: ParameterValueList, location_name: "Parameters"))
    CapabilityGrantDetail.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CapabilityGrantDetail.struct_class = Types::CapabilityGrantDetail

    CapabilityGrantSummary.add_member(:capability_grant_arn, Shapes::ShapeRef.new(shape: CapabilityGrantArn, required: true, location_name: "CapabilityGrantArn"))
    CapabilityGrantSummary.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    CapabilityGrantSummary.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    CapabilityGrantSummary.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: LinkedAccountArn, required: true, location_name: "LinkedAccountArn"))
    CapabilityGrantSummary.add_member(:type, Shapes::ShapeRef.new(shape: GrantType, required: true, location_name: "Type"))
    CapabilityGrantSummary.add_member(:status, Shapes::ShapeRef.new(shape: GrantStatus, required: true, location_name: "Status"))
    CapabilityGrantSummary.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ExpiresAt"))
    CapabilityGrantSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    CapabilityGrantSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    CapabilityGrantSummary.struct_class = Types::CapabilityGrantSummary

    CapabilityGrantSummaryList.member = Shapes::ShapeRef.new(shape: CapabilityGrantSummary)

    CapabilityParameterDefinition.add_member(:name, Shapes::ShapeRef.new(shape: ParameterName, required: true, location_name: "Name"))
    CapabilityParameterDefinition.add_member(:type, Shapes::ShapeRef.new(shape: ParameterType, required: true, location_name: "Type"))
    CapabilityParameterDefinition.add_member(:description, Shapes::ShapeRef.new(shape: Description, required: true, location_name: "Description"))
    CapabilityParameterDefinition.add_member(:is_required, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "IsRequired"))
    CapabilityParameterDefinition.add_member(:source, Shapes::ShapeRef.new(shape: ParameterSource, required: true, location_name: "Source"))
    CapabilityParameterDefinition.struct_class = Types::CapabilityParameterDefinition

    CapabilityParameterDefinitionList.member = Shapes::ShapeRef.new(shape: CapabilityParameterDefinition)

    CapabilitySummary.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    CapabilitySummary.add_member(:owner_type, Shapes::ShapeRef.new(shape: OwnerType, required: true, location_name: "OwnerType"))
    CapabilitySummary.add_member(:name, Shapes::ShapeRef.new(shape: CapabilityName, required: true, location_name: "Name"))
    CapabilitySummary.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    CapabilitySummary.add_member(:type, Shapes::ShapeRef.new(shape: CapabilityType, required: true, location_name: "Type"))
    CapabilitySummary.add_member(:default_role_name, Shapes::ShapeRef.new(shape: RoleName, location_name: "DefaultRoleName"))
    CapabilitySummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    CapabilitySummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    CapabilitySummary.struct_class = Types::CapabilitySummary

    CapabilitySummaryList.member = Shapes::ShapeRef.new(shape: CapabilitySummary)

    CapabilityTypeFilter.add_member(:comparison, Shapes::ShapeRef.new(shape: FilterComparison, required: true, location_name: "Comparison"))
    CapabilityTypeFilter.add_member(:value, Shapes::ShapeRef.new(shape: CapabilityType, location_name: "Value"))
    CapabilityTypeFilter.struct_class = Types::CapabilityTypeFilter

    CapabilityTypeFilterList.member = Shapes::ShapeRef.new(shape: CapabilityTypeFilter)

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "ResourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, location_name: "ResourceType"))
    ConflictException.struct_class = Types::ConflictException

    CreateAccessGroupInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateAccessGroupInput.add_member(:name, Shapes::ShapeRef.new(shape: AccessGroupName, required: true, location_name: "Name"))
    CreateAccessGroupInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    CreateAccessGroupInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateAccessGroupInput.struct_class = Types::CreateAccessGroupInput

    CreateAccessGroupOutput.add_member(:access_group, Shapes::ShapeRef.new(shape: AccessGroupDetail, required: true, location_name: "AccessGroup"))
    CreateAccessGroupOutput.struct_class = Types::CreateAccessGroupOutput

    CreateCapabilityInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateCapabilityInput.add_member(:name, Shapes::ShapeRef.new(shape: CapabilityName, required: true, location_name: "Name"))
    CreateCapabilityInput.add_member(:type, Shapes::ShapeRef.new(shape: CapabilityType, required: true, location_name: "Type"))
    CreateCapabilityInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    CreateCapabilityInput.add_member(:default_role_name, Shapes::ShapeRef.new(shape: RoleName, location_name: "DefaultRoleName"))
    CreateCapabilityInput.add_member(:managed_policy_arns, Shapes::ShapeRef.new(shape: ManagedPolicyArnList, location_name: "ManagedPolicyArns"))
    CreateCapabilityInput.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyDocument, location_name: "PolicyDocument"))
    CreateCapabilityInput.add_member(:parameter_definitions, Shapes::ShapeRef.new(shape: CapabilityParameterDefinitionList, location_name: "ParameterDefinitions"))
    CreateCapabilityInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateCapabilityInput.struct_class = Types::CreateCapabilityInput

    CreateCapabilityOutput.add_member(:capability, Shapes::ShapeRef.new(shape: CapabilityDetail, required: true, location_name: "Capability"))
    CreateCapabilityOutput.struct_class = Types::CreateCapabilityOutput

    CreateDelegationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateDelegationInput.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    CreateDelegationInput.add_member(:default_access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "DefaultAccessGroupArn"))
    CreateDelegationInput.add_member(:target, Shapes::ShapeRef.new(shape: DelegationTarget, required: true, location_name: "Target"))
    CreateDelegationInput.add_member(:target_name, Shapes::ShapeRef.new(shape: TargetName, location_name: "TargetName"))
    CreateDelegationInput.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ExpiresAt"))
    CreateDelegationInput.add_member(:message, Shapes::ShapeRef.new(shape: DelegationMessage, location_name: "Message"))
    CreateDelegationInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    CreateDelegationInput.add_member(:capability_parameters, Shapes::ShapeRef.new(shape: DelegationCapabilityParameterList, location_name: "CapabilityParameters"))
    CreateDelegationInput.add_member(:role_tags, Shapes::ShapeRef.new(shape: RoleTagMap, location_name: "RoleTags"))
    CreateDelegationInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreateDelegationInput.struct_class = Types::CreateDelegationInput

    CreateDelegationOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationDetail, required: true, location_name: "Delegation"))
    CreateDelegationOutput.struct_class = Types::CreateDelegationOutput

    CreateDelegationRenewalInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateDelegationRenewalInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    CreateDelegationRenewalInput.add_member(:proposed_expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ProposedExpiresAt"))
    CreateDelegationRenewalInput.add_member(:message, Shapes::ShapeRef.new(shape: DelegationMessage, location_name: "Message"))
    CreateDelegationRenewalInput.struct_class = Types::CreateDelegationRenewalInput

    CreateDelegationRenewalOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationDetail, required: true, location_name: "Delegation"))
    CreateDelegationRenewalOutput.struct_class = Types::CreateDelegationRenewalOutput

    CreatePackageInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreatePackageInput.add_member(:name, Shapes::ShapeRef.new(shape: PackageName, required: true, location_name: "Name"))
    CreatePackageInput.add_member(:capability_arns, Shapes::ShapeRef.new(shape: CapabilityArnList, required: true, location_name: "CapabilityArns"))
    CreatePackageInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    CreatePackageInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    CreatePackageInput.struct_class = Types::CreatePackageInput

    CreatePackageOutput.add_member(:package, Shapes::ShapeRef.new(shape: PackageDetail, required: true, location_name: "Package"))
    CreatePackageOutput.struct_class = Types::CreatePackageOutput

    DelegationAcknowledgmentList.member = Shapes::ShapeRef.new(shape: DelegationAcknowledgment)

    DelegationCapability.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    DelegationCapability.add_member(:capability_name, Shapes::ShapeRef.new(shape: CapabilityName, location_name: "CapabilityName"))
    DelegationCapability.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    DelegationCapability.add_member(:grant_type, Shapes::ShapeRef.new(shape: GrantType, location_name: "GrantType"))
    DelegationCapability.add_member(:role_name, Shapes::ShapeRef.new(shape: RoleName, location_name: "RoleName"))
    DelegationCapability.add_member(:parameters, Shapes::ShapeRef.new(shape: ParameterValueList, location_name: "Parameters"))
    DelegationCapability.add_member(:managed_policy_arns, Shapes::ShapeRef.new(shape: ManagedPolicyArnList, location_name: "ManagedPolicyArns"))
    DelegationCapability.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyDocument, location_name: "PolicyDocument"))
    DelegationCapability.struct_class = Types::DelegationCapability

    DelegationCapabilityList.member = Shapes::ShapeRef.new(shape: DelegationCapability)

    DelegationCapabilityParameter.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    DelegationCapabilityParameter.add_member(:parameters, Shapes::ShapeRef.new(shape: ParameterValueList, location_name: "Parameters"))
    DelegationCapabilityParameter.add_member(:role_name, Shapes::ShapeRef.new(shape: RoleName, location_name: "RoleName"))
    DelegationCapabilityParameter.struct_class = Types::DelegationCapabilityParameter

    DelegationCapabilityParameterList.member = Shapes::ShapeRef.new(shape: DelegationCapabilityParameter)

    DelegationDetail.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    DelegationDetail.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    DelegationDetail.add_member(:target_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "TargetAccountId"))
    DelegationDetail.add_member(:status, Shapes::ShapeRef.new(shape: DelegationStatus, required: true, location_name: "Status"))
    DelegationDetail.add_member(:status_reason, Shapes::ShapeRef.new(shape: DelegationStatusReason, location_name: "StatusReason"))
    DelegationDetail.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    DelegationDetail.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ExpiresAt"))
    DelegationDetail.add_member(:accepted_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "AcceptedAt"))
    DelegationDetail.add_member(:revoked_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "RevokedAt"))
    DelegationDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    DelegationDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    DelegationDetail.add_member(:renewal_status, Shapes::ShapeRef.new(shape: RenewalStatus, location_name: "RenewalStatus"))
    DelegationDetail.add_member(:proposed_expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "ProposedExpiresAt"))
    DelegationDetail.add_member(:default_access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, location_name: "DefaultAccessGroupArn"))
    DelegationDetail.add_member(:target, Shapes::ShapeRef.new(shape: DelegationTarget, required: true, location_name: "Target"))
    DelegationDetail.add_member(:target_name, Shapes::ShapeRef.new(shape: TargetName, location_name: "TargetName"))
    DelegationDetail.add_member(:message, Shapes::ShapeRef.new(shape: DelegationMessage, location_name: "Message"))
    DelegationDetail.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    DelegationDetail.add_member(:role_tags, Shapes::ShapeRef.new(shape: RoleTagMap, location_name: "RoleTags"))
    DelegationDetail.add_member(:acceptance_acknowledgments, Shapes::ShapeRef.new(shape: DelegationAcknowledgmentList, location_name: "AcceptanceAcknowledgments"))
    DelegationDetail.struct_class = Types::DelegationDetail

    DelegationStatusFilter.add_member(:comparison, Shapes::ShapeRef.new(shape: FilterComparison, required: true, location_name: "Comparison"))
    DelegationStatusFilter.add_member(:value, Shapes::ShapeRef.new(shape: DelegationStatus, location_name: "Value"))
    DelegationStatusFilter.struct_class = Types::DelegationStatusFilter

    DelegationStatusFilterList.member = Shapes::ShapeRef.new(shape: DelegationStatusFilter)

    DelegationSummary.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    DelegationSummary.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    DelegationSummary.add_member(:target_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "TargetAccountId"))
    DelegationSummary.add_member(:status, Shapes::ShapeRef.new(shape: DelegationStatus, required: true, location_name: "Status"))
    DelegationSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: DelegationStatusReason, location_name: "StatusReason"))
    DelegationSummary.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    DelegationSummary.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ExpiresAt"))
    DelegationSummary.add_member(:accepted_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "AcceptedAt"))
    DelegationSummary.add_member(:revoked_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "RevokedAt"))
    DelegationSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    DelegationSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    DelegationSummary.add_member(:renewal_status, Shapes::ShapeRef.new(shape: RenewalStatus, location_name: "RenewalStatus"))
    DelegationSummary.add_member(:target_name, Shapes::ShapeRef.new(shape: TargetName, location_name: "TargetName"))
    DelegationSummary.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    DelegationSummary.struct_class = Types::DelegationSummary

    DelegationSummaryList.member = Shapes::ShapeRef.new(shape: DelegationSummary)

    DelegationTarget.add_member(:account, Shapes::ShapeRef.new(shape: AccountId, location_name: "Account"))
    DelegationTarget.add_member(:organization, Shapes::ShapeRef.new(shape: OrganizationTarget, location_name: "Organization"))
    DelegationTarget.add_member(:organizational_units, Shapes::ShapeRef.new(shape: OrganizationalUnitsTarget, location_name: "OrganizationalUnits"))
    DelegationTarget.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    DelegationTarget.add_member_subclass(:account, Types::DelegationTarget::Account)
    DelegationTarget.add_member_subclass(:organization, Types::DelegationTarget::Organization)
    DelegationTarget.add_member_subclass(:organizational_units, Types::DelegationTarget::OrganizationalUnits)
    DelegationTarget.add_member_subclass(:unknown, Types::DelegationTarget::Unknown)
    DelegationTarget.struct_class = Types::DelegationTarget

    DelegationTransition.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    DelegationTransition.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    DelegationTransition.add_member(:target_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "TargetAccountId"))
    DelegationTransition.add_member(:status, Shapes::ShapeRef.new(shape: DelegationStatus, required: true, location_name: "Status"))
    DelegationTransition.add_member(:status_reason, Shapes::ShapeRef.new(shape: DelegationStatusReason, location_name: "StatusReason"))
    DelegationTransition.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    DelegationTransition.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ExpiresAt"))
    DelegationTransition.add_member(:accepted_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "AcceptedAt"))
    DelegationTransition.add_member(:revoked_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "RevokedAt"))
    DelegationTransition.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    DelegationTransition.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    DelegationTransition.add_member(:renewal_status, Shapes::ShapeRef.new(shape: RenewalStatus, location_name: "RenewalStatus"))
    DelegationTransition.add_member(:target, Shapes::ShapeRef.new(shape: DelegationTarget, required: true, location_name: "Target"))
    DelegationTransition.add_member(:acceptance_acknowledgments, Shapes::ShapeRef.new(shape: DelegationAcknowledgmentList, location_name: "AcceptanceAcknowledgments"))
    DelegationTransition.struct_class = Types::DelegationTransition

    DeleteAccessGroupInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    DeleteAccessGroupInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    DeleteAccessGroupInput.struct_class = Types::DeleteAccessGroupInput

    DeleteAccessGroupOutput.struct_class = Types::DeleteAccessGroupOutput

    DeleteCapabilityInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    DeleteCapabilityInput.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    DeleteCapabilityInput.struct_class = Types::DeleteCapabilityInput

    DeleteCapabilityOutput.struct_class = Types::DeleteCapabilityOutput

    DeletePackageInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    DeletePackageInput.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    DeletePackageInput.struct_class = Types::DeletePackageInput

    DeletePackageOutput.struct_class = Types::DeletePackageOutput

    DisassociateCapabilityGrantInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    DisassociateCapabilityGrantInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    DisassociateCapabilityGrantInput.add_member(:capability_grant_arn, Shapes::ShapeRef.new(shape: CapabilityGrantArn, required: true, location_name: "CapabilityGrantArn"))
    DisassociateCapabilityGrantInput.struct_class = Types::DisassociateCapabilityGrantInput

    DisassociateCapabilityGrantOutput.struct_class = Types::DisassociateCapabilityGrantOutput

    GetAccessGroupInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    GetAccessGroupInput.struct_class = Types::GetAccessGroupInput

    GetAccessGroupOutput.add_member(:access_group, Shapes::ShapeRef.new(shape: AccessGroupDetail, required: true, location_name: "AccessGroup"))
    GetAccessGroupOutput.struct_class = Types::GetAccessGroupOutput

    GetAccessGroupPolicyInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    GetAccessGroupPolicyInput.struct_class = Types::GetAccessGroupPolicyInput

    GetAccessGroupPolicyOutput.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyDocument, required: true, location_name: "PolicyDocument"))
    GetAccessGroupPolicyOutput.struct_class = Types::GetAccessGroupPolicyOutput

    GetCapabilityGrantInput.add_member(:capability_grant_arn, Shapes::ShapeRef.new(shape: CapabilityGrantArn, required: true, location_name: "CapabilityGrantArn"))
    GetCapabilityGrantInput.struct_class = Types::GetCapabilityGrantInput

    GetCapabilityGrantOutput.add_member(:capability_grant, Shapes::ShapeRef.new(shape: CapabilityGrantDetail, required: true, location_name: "CapabilityGrant"))
    GetCapabilityGrantOutput.struct_class = Types::GetCapabilityGrantOutput

    GetCapabilityInput.add_member(:capability_arn, Shapes::ShapeRef.new(shape: CapabilityArn, required: true, location_name: "CapabilityArn"))
    GetCapabilityInput.struct_class = Types::GetCapabilityInput

    GetCapabilityOutput.add_member(:capability, Shapes::ShapeRef.new(shape: CapabilityDetail, required: true, location_name: "Capability"))
    GetCapabilityOutput.struct_class = Types::GetCapabilityOutput

    GetDelegationInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    GetDelegationInput.struct_class = Types::GetDelegationInput

    GetDelegationOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationDetail, required: true, location_name: "Delegation"))
    GetDelegationOutput.add_member(:capabilities, Shapes::ShapeRef.new(shape: DelegationCapabilityList, location_name: "Capabilities"))
    GetDelegationOutput.struct_class = Types::GetDelegationOutput

    GetLinkedAccountInput.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: LinkedAccountArn, required: true, location_name: "LinkedAccountArn"))
    GetLinkedAccountInput.struct_class = Types::GetLinkedAccountInput

    GetLinkedAccountOutput.add_member(:linked_account, Shapes::ShapeRef.new(shape: LinkedAccountDetail, required: true, location_name: "LinkedAccount"))
    GetLinkedAccountOutput.struct_class = Types::GetLinkedAccountOutput

    GetPackageInput.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    GetPackageInput.struct_class = Types::GetPackageInput

    GetPackageOutput.add_member(:package, Shapes::ShapeRef.new(shape: PackageDetail, required: true, location_name: "Package"))
    GetPackageOutput.struct_class = Types::GetPackageOutput

    GetSettingsInput.struct_class = Types::GetSettingsInput

    GetSettingsOutput.add_member(:settings, Shapes::ShapeRef.new(shape: SettingsDetail, location_name: "Settings"))
    GetSettingsOutput.struct_class = Types::GetSettingsOutput

    GrantStatusFilter.add_member(:comparison, Shapes::ShapeRef.new(shape: FilterComparison, required: true, location_name: "Comparison"))
    GrantStatusFilter.add_member(:value, Shapes::ShapeRef.new(shape: GrantStatus, location_name: "Value"))
    GrantStatusFilter.struct_class = Types::GrantStatusFilter

    GrantStatusFilterList.member = Shapes::ShapeRef.new(shape: GrantStatusFilter)

    GrantTypeFilter.add_member(:comparison, Shapes::ShapeRef.new(shape: FilterComparison, required: true, location_name: "Comparison"))
    GrantTypeFilter.add_member(:value, Shapes::ShapeRef.new(shape: GrantType, location_name: "Value"))
    GrantTypeFilter.struct_class = Types::GrantTypeFilter

    GrantTypeFilterList.member = Shapes::ShapeRef.new(shape: GrantTypeFilter)

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    InternalServerException.struct_class = Types::InternalServerException

    LinkedAccountDetail.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: LinkedAccountArn, required: true, location_name: "LinkedAccountArn"))
    LinkedAccountDetail.add_member(:display_name, Shapes::ShapeRef.new(shape: DisplayName, location_name: "DisplayName"))
    LinkedAccountDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    LinkedAccountDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    LinkedAccountDetail.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    LinkedAccountDetail.struct_class = Types::LinkedAccountDetail

    LinkedAccountSummary.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: LinkedAccountArn, required: true, location_name: "LinkedAccountArn"))
    LinkedAccountSummary.add_member(:display_name, Shapes::ShapeRef.new(shape: DisplayName, location_name: "DisplayName"))
    LinkedAccountSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    LinkedAccountSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    LinkedAccountSummary.struct_class = Types::LinkedAccountSummary

    LinkedAccountSummaryList.member = Shapes::ShapeRef.new(shape: LinkedAccountSummary)

    ListAccessGroupsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAccessGroupsInputMaxResultsInteger, location_name: "MaxResults"))
    ListAccessGroupsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAccessGroupsInput.add_member(:name, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "Name"))
    ListAccessGroupsInput.add_member(:capability_grant_arn, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "CapabilityGrantArn"))
    ListAccessGroupsInput.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "LinkedAccountArn"))
    ListAccessGroupsInput.struct_class = Types::ListAccessGroupsInput

    ListAccessGroupsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAccessGroupsOutput.add_member(:access_groups, Shapes::ShapeRef.new(shape: AccessGroupSummaryList, required: true, location_name: "AccessGroups"))
    ListAccessGroupsOutput.struct_class = Types::ListAccessGroupsOutput

    ListCapabilitiesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListCapabilitiesInputMaxResultsInteger, location_name: "MaxResults"))
    ListCapabilitiesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCapabilitiesInput.add_member(:owner_type, Shapes::ShapeRef.new(shape: OwnerType, required: true, location_name: "OwnerType"))
    ListCapabilitiesInput.add_member(:name, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "Name"))
    ListCapabilitiesInput.add_member(:type, Shapes::ShapeRef.new(shape: CapabilityTypeFilterList, location_name: "Type"))
    ListCapabilitiesInput.struct_class = Types::ListCapabilitiesInput

    ListCapabilitiesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCapabilitiesOutput.add_member(:capabilities, Shapes::ShapeRef.new(shape: CapabilitySummaryList, required: true, location_name: "Capabilities"))
    ListCapabilitiesOutput.struct_class = Types::ListCapabilitiesOutput

    ListCapabilityGrantsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListCapabilityGrantsInputMaxResultsInteger, location_name: "MaxResults"))
    ListCapabilityGrantsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCapabilityGrantsInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "AccessGroupArn"))
    ListCapabilityGrantsInput.add_member(:capability_arn, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "CapabilityArn"))
    ListCapabilityGrantsInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "DelegationArn"))
    ListCapabilityGrantsInput.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "LinkedAccountArn"))
    ListCapabilityGrantsInput.add_member(:status, Shapes::ShapeRef.new(shape: GrantStatusFilterList, location_name: "Status"))
    ListCapabilityGrantsInput.add_member(:type, Shapes::ShapeRef.new(shape: GrantTypeFilterList, location_name: "Type"))
    ListCapabilityGrantsInput.struct_class = Types::ListCapabilityGrantsInput

    ListCapabilityGrantsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCapabilityGrantsOutput.add_member(:capability_grants, Shapes::ShapeRef.new(shape: CapabilityGrantSummaryList, required: true, location_name: "CapabilityGrants"))
    ListCapabilityGrantsOutput.struct_class = Types::ListCapabilityGrantsOutput

    ListDelegationsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListDelegationsInputMaxResultsInteger, location_name: "MaxResults"))
    ListDelegationsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListDelegationsInput.add_member(:direction, Shapes::ShapeRef.new(shape: DelegationDirection, location_name: "Direction"))
    ListDelegationsInput.add_member(:status, Shapes::ShapeRef.new(shape: DelegationStatusFilterList, location_name: "Status"))
    ListDelegationsInput.add_member(:renewal_status, Shapes::ShapeRef.new(shape: RenewalStatusFilterList, location_name: "RenewalStatus"))
    ListDelegationsInput.add_member(:target_account_id, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "TargetAccountId"))
    ListDelegationsInput.struct_class = Types::ListDelegationsInput

    ListDelegationsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListDelegationsOutput.add_member(:delegations, Shapes::ShapeRef.new(shape: DelegationSummaryList, required: true, location_name: "Delegations"))
    ListDelegationsOutput.struct_class = Types::ListDelegationsOutput

    ListLinkedAccountsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListLinkedAccountsInputMaxResultsInteger, location_name: "MaxResults"))
    ListLinkedAccountsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListLinkedAccountsInput.add_member(:display_name, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "DisplayName"))
    ListLinkedAccountsInput.struct_class = Types::ListLinkedAccountsInput

    ListLinkedAccountsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListLinkedAccountsOutput.add_member(:linked_accounts, Shapes::ShapeRef.new(shape: LinkedAccountSummaryList, required: true, location_name: "LinkedAccounts"))
    ListLinkedAccountsOutput.struct_class = Types::ListLinkedAccountsOutput

    ListPackagesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListPackagesInputMaxResultsInteger, location_name: "MaxResults"))
    ListPackagesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListPackagesInput.add_member(:name, Shapes::ShapeRef.new(shape: StringFilterList, location_name: "Name"))
    ListPackagesInput.struct_class = Types::ListPackagesInput

    ListPackagesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListPackagesOutput.add_member(:packages, Shapes::ShapeRef.new(shape: PackageSummaryList, required: true, location_name: "Packages"))
    ListPackagesOutput.struct_class = Types::ListPackagesOutput

    ListTagsForResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "ResourceArn"))
    ListTagsForResourceInput.struct_class = Types::ListTagsForResourceInput

    ListTagsForResourceOutput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    ListTagsForResourceOutput.struct_class = Types::ListTagsForResourceOutput

    ManagedPolicyArnList.member = Shapes::ShapeRef.new(shape: ManagedPolicyArn)

    OrganizationTarget.add_member(:management_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "ManagementAccountId"))
    OrganizationTarget.struct_class = Types::OrganizationTarget

    OrganizationalUnitIdList.member = Shapes::ShapeRef.new(shape: OrganizationalUnitId)

    OrganizationalUnitsTarget.add_member(:management_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "ManagementAccountId"))
    OrganizationalUnitsTarget.add_member(:organizational_unit_ids, Shapes::ShapeRef.new(shape: OrganizationalUnitIdList, required: true, location_name: "OrganizationalUnitIds"))
    OrganizationalUnitsTarget.struct_class = Types::OrganizationalUnitsTarget

    PackageDetail.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    PackageDetail.add_member(:owner_type, Shapes::ShapeRef.new(shape: OwnerType, required: true, location_name: "OwnerType"))
    PackageDetail.add_member(:name, Shapes::ShapeRef.new(shape: PackageName, required: true, location_name: "Name"))
    PackageDetail.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    PackageDetail.add_member(:capability_arns, Shapes::ShapeRef.new(shape: CapabilityArnList, required: true, location_name: "CapabilityArns"))
    PackageDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    PackageDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    PackageDetail.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "Tags"))
    PackageDetail.struct_class = Types::PackageDetail

    PackageSummary.add_member(:package_arn, Shapes::ShapeRef.new(shape: PackageArn, required: true, location_name: "PackageArn"))
    PackageSummary.add_member(:owner_type, Shapes::ShapeRef.new(shape: OwnerType, required: true, location_name: "OwnerType"))
    PackageSummary.add_member(:name, Shapes::ShapeRef.new(shape: PackageName, required: true, location_name: "Name"))
    PackageSummary.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    PackageSummary.add_member(:capability_arns, Shapes::ShapeRef.new(shape: CapabilityArnList, required: true, location_name: "CapabilityArns"))
    PackageSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    PackageSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    PackageSummary.struct_class = Types::PackageSummary

    PackageSummaryList.member = Shapes::ShapeRef.new(shape: PackageSummary)

    ParameterValue.add_member(:name, Shapes::ShapeRef.new(shape: ParameterName, required: true, location_name: "Name"))
    ParameterValue.add_member(:value, Shapes::ShapeRef.new(shape: CapabilityParameterValue, required: true, location_name: "Value"))
    ParameterValue.struct_class = Types::ParameterValue

    ParameterValueList.member = Shapes::ShapeRef.new(shape: ParameterValue)

    PutAccessGroupPolicyInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    PutAccessGroupPolicyInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    PutAccessGroupPolicyInput.add_member(:policy_document, Shapes::ShapeRef.new(shape: PolicyDocument, required: true, location_name: "PolicyDocument"))
    PutAccessGroupPolicyInput.struct_class = Types::PutAccessGroupPolicyInput

    PutAccessGroupPolicyOutput.struct_class = Types::PutAccessGroupPolicyOutput

    RejectDelegationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    RejectDelegationInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    RejectDelegationInput.add_member(:status_reason, Shapes::ShapeRef.new(shape: DelegationStatusReason, location_name: "StatusReason"))
    RejectDelegationInput.struct_class = Types::RejectDelegationInput

    RejectDelegationOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationTransition, required: true, location_name: "Delegation"))
    RejectDelegationOutput.struct_class = Types::RejectDelegationOutput

    RejectDelegationRenewalInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    RejectDelegationRenewalInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    RejectDelegationRenewalInput.add_member(:status_reason, Shapes::ShapeRef.new(shape: DelegationStatusReason, location_name: "StatusReason"))
    RejectDelegationRenewalInput.struct_class = Types::RejectDelegationRenewalInput

    RejectDelegationRenewalOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationTransition, required: true, location_name: "Delegation"))
    RejectDelegationRenewalOutput.struct_class = Types::RejectDelegationRenewalOutput

    RenewalStatusFilter.add_member(:comparison, Shapes::ShapeRef.new(shape: FilterComparison, required: true, location_name: "Comparison"))
    RenewalStatusFilter.add_member(:value, Shapes::ShapeRef.new(shape: RenewalStatus, location_name: "Value"))
    RenewalStatusFilter.struct_class = Types::RenewalStatusFilter

    RenewalStatusFilterList.member = Shapes::ShapeRef.new(shape: RenewalStatusFilter)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "ResourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, location_name: "ResourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    RevokeDelegationInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    RevokeDelegationInput.add_member(:delegation_arn, Shapes::ShapeRef.new(shape: DelegationArn, required: true, location_name: "DelegationArn"))
    RevokeDelegationInput.add_member(:status_reason, Shapes::ShapeRef.new(shape: DelegationStatusReason, location_name: "StatusReason"))
    RevokeDelegationInput.struct_class = Types::RevokeDelegationInput

    RevokeDelegationOutput.add_member(:delegation, Shapes::ShapeRef.new(shape: DelegationTransition, required: true, location_name: "Delegation"))
    RevokeDelegationOutput.struct_class = Types::RevokeDelegationOutput

    RoleTagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    RoleTagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "QuotaCode"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "ServiceCode"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, location_name: "ResourceType"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SessionContextMapping.add_member(:operator_entity, Shapes::ShapeRef.new(shape: SessionContextValueExpression, required: true, location_name: "OperatorEntity"))
    SessionContextMapping.add_member(:operator_department, Shapes::ShapeRef.new(shape: SessionContextValueExpression, location_name: "OperatorDepartment"))
    SessionContextMapping.add_member(:operator_team, Shapes::ShapeRef.new(shape: SessionContextValueExpression, location_name: "OperatorTeam"))
    SessionContextMapping.add_member(:operator, Shapes::ShapeRef.new(shape: SessionContextValueExpression, required: true, location_name: "Operator"))
    SessionContextMapping.struct_class = Types::SessionContextMapping

    SettingsDetail.add_member(:session_context_mapping, Shapes::ShapeRef.new(shape: SessionContextMapping, required: true, location_name: "SessionContextMapping"))
    SettingsDetail.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "CreatedAt"))
    SettingsDetail.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "UpdatedAt"))
    SettingsDetail.struct_class = Types::SettingsDetail

    StringFilter.add_member(:comparison, Shapes::ShapeRef.new(shape: FilterComparison, required: true, location_name: "Comparison"))
    StringFilter.add_member(:value, Shapes::ShapeRef.new(shape: FilterValue, location_name: "Value"))
    StringFilter.struct_class = Types::StringFilter

    StringFilterList.member = Shapes::ShapeRef.new(shape: StringFilter)

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    TagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "ResourceArn"))
    TagResourceInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "Tags"))
    TagResourceInput.struct_class = Types::TagResourceInput

    TagResourceOutput.struct_class = Types::TagResourceOutput

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UntagResourceInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    UntagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "ResourceArn"))
    UntagResourceInput.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location_name: "TagKeys"))
    UntagResourceInput.struct_class = Types::UntagResourceInput

    UntagResourceOutput.struct_class = Types::UntagResourceOutput

    UpdateAccessGroupInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    UpdateAccessGroupInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    UpdateAccessGroupInput.add_member(:name, Shapes::ShapeRef.new(shape: AccessGroupName, location_name: "Name"))
    UpdateAccessGroupInput.add_member(:description, Shapes::ShapeRef.new(shape: Description, location_name: "Description"))
    UpdateAccessGroupInput.struct_class = Types::UpdateAccessGroupInput

    UpdateAccessGroupOutput.add_member(:access_group, Shapes::ShapeRef.new(shape: AccessGroupDetail, required: true, location_name: "AccessGroup"))
    UpdateAccessGroupOutput.struct_class = Types::UpdateAccessGroupOutput

    UpdateLinkedAccountInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    UpdateLinkedAccountInput.add_member(:linked_account_arn, Shapes::ShapeRef.new(shape: LinkedAccountArn, required: true, location_name: "LinkedAccountArn"))
    UpdateLinkedAccountInput.add_member(:display_name, Shapes::ShapeRef.new(shape: DisplayName, location_name: "DisplayName"))
    UpdateLinkedAccountInput.struct_class = Types::UpdateLinkedAccountInput

    UpdateLinkedAccountOutput.add_member(:linked_account, Shapes::ShapeRef.new(shape: LinkedAccountDetail, required: true, location_name: "LinkedAccount"))
    UpdateLinkedAccountOutput.struct_class = Types::UpdateLinkedAccountOutput

    UpdateSettingsInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    UpdateSettingsInput.add_member(:session_context_mapping, Shapes::ShapeRef.new(shape: SessionContextMapping, required: true, location_name: "SessionContextMapping"))
    UpdateSettingsInput.struct_class = Types::UpdateSettingsInput

    UpdateSettingsOutput.add_member(:settings, Shapes::ShapeRef.new(shape: SettingsDetail, required: true, location_name: "Settings"))
    UpdateSettingsOutput.struct_class = Types::UpdateSettingsOutput

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    ValidationException.struct_class = Types::ValidationException


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-10-07"

      api.metadata = {
        "apiVersion" => "2026-10-07",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "coda",
        "jsonVersion" => "1.0",
        "protocol" => "json",
        "protocols" => ["json"],
        "serviceFullName" => "AWS IAM CODA",
        "serviceId" => "CODA",
        "signatureVersion" => "v4",
        "signingName" => "coda",
        "targetPrefix" => "CODA_20261007",
        "uid" => "coda-2026-10-07",
      }

      api.add_operation(:accept_delegation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AcceptDelegation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AcceptDelegationInput)
        o.output = Shapes::ShapeRef.new(shape: AcceptDelegationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:accept_delegation_renewal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AcceptDelegationRenewal"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AcceptDelegationRenewalInput)
        o.output = Shapes::ShapeRef.new(shape: AcceptDelegationRenewalOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:associate_capability_grant, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateCapabilityGrant"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: AssociateCapabilityGrantInput)
        o.output = Shapes::ShapeRef.new(shape: AssociateCapabilityGrantOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:cancel_delegation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CancelDelegation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CancelDelegationInput)
        o.output = Shapes::ShapeRef.new(shape: CancelDelegationOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_access_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAccessGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateAccessGroupInput)
        o.output = Shapes::ShapeRef.new(shape: CreateAccessGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_capability, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCapability"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateCapabilityInput)
        o.output = Shapes::ShapeRef.new(shape: CreateCapabilityOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_delegation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDelegation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateDelegationInput)
        o.output = Shapes::ShapeRef.new(shape: CreateDelegationOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_delegation_renewal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDelegationRenewal"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateDelegationRenewalInput)
        o.output = Shapes::ShapeRef.new(shape: CreateDelegationRenewalOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:create_package, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreatePackage"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreatePackageInput)
        o.output = Shapes::ShapeRef.new(shape: CreatePackageOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_access_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAccessGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteAccessGroupInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteAccessGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_capability, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCapability"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteCapabilityInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteCapabilityOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_package, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeletePackage"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeletePackageInput)
        o.output = Shapes::ShapeRef.new(shape: DeletePackageOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:disassociate_capability_grant, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateCapabilityGrant"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DisassociateCapabilityGrantInput)
        o.output = Shapes::ShapeRef.new(shape: DisassociateCapabilityGrantOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:get_access_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAccessGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAccessGroupInput)
        o.output = Shapes::ShapeRef.new(shape: GetAccessGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_access_group_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAccessGroupPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetAccessGroupPolicyInput)
        o.output = Shapes::ShapeRef.new(shape: GetAccessGroupPolicyOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_capability, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCapability"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetCapabilityInput)
        o.output = Shapes::ShapeRef.new(shape: GetCapabilityOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_capability_grant, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCapabilityGrant"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetCapabilityGrantInput)
        o.output = Shapes::ShapeRef.new(shape: GetCapabilityGrantOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_delegation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDelegation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetDelegationInput)
        o.output = Shapes::ShapeRef.new(shape: GetDelegationOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_linked_account, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLinkedAccount"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetLinkedAccountInput)
        o.output = Shapes::ShapeRef.new(shape: GetLinkedAccountOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_package, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPackage"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetPackageInput)
        o.output = Shapes::ShapeRef.new(shape: GetPackageOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_settings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSettings"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetSettingsInput)
        o.output = Shapes::ShapeRef.new(shape: GetSettingsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:list_access_groups, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAccessGroups"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAccessGroupsInput)
        o.output = Shapes::ShapeRef.new(shape: ListAccessGroupsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_capabilities, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCapabilities"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListCapabilitiesInput)
        o.output = Shapes::ShapeRef.new(shape: ListCapabilitiesOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_capability_grants, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCapabilityGrants"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListCapabilityGrantsInput)
        o.output = Shapes::ShapeRef.new(shape: ListCapabilityGrantsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_delegations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDelegations"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListDelegationsInput)
        o.output = Shapes::ShapeRef.new(shape: ListDelegationsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_linked_accounts, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListLinkedAccounts"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListLinkedAccountsInput)
        o.output = Shapes::ShapeRef.new(shape: ListLinkedAccountsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_packages, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPackages"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListPackagesInput)
        o.output = Shapes::ShapeRef.new(shape: ListPackagesOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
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
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:put_access_group_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutAccessGroupPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: PutAccessGroupPolicyInput)
        o.output = Shapes::ShapeRef.new(shape: PutAccessGroupPolicyOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:reject_delegation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RejectDelegation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RejectDelegationInput)
        o.output = Shapes::ShapeRef.new(shape: RejectDelegationOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:reject_delegation_renewal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RejectDelegationRenewal"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RejectDelegationRenewalInput)
        o.output = Shapes::ShapeRef.new(shape: RejectDelegationRenewalOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:revoke_delegation, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RevokeDelegation"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: RevokeDelegationInput)
        o.output = Shapes::ShapeRef.new(shape: RevokeDelegationOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: TagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: TagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_access_group, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAccessGroup"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateAccessGroupInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateAccessGroupOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_linked_account, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateLinkedAccount"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateLinkedAccountInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateLinkedAccountOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:update_settings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateSettings"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateSettingsInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateSettingsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)
    end

  end
end
