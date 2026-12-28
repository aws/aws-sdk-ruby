# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::KiroAdmin
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AssignmentCategory = Shapes::StringShape.new(name: 'AssignmentCategory')
    AssignmentSummary = Shapes::StructureShape.new(name: 'AssignmentSummary')
    AssignmentSummaryList = Shapes::ListShape.new(name: 'AssignmentSummaryList')
    AssignmentType = Shapes::StringShape.new(name: 'AssignmentType')
    Base64EncodedPaginationToken = Shapes::StringShape.new(name: 'Base64EncodedPaginationToken')
    BatchDescribeErrorCode = Shapes::StringShape.new(name: 'BatchDescribeErrorCode')
    BatchDescribeErrorMessage = Shapes::StringShape.new(name: 'BatchDescribeErrorMessage')
    BatchDescribeGroupsError = Shapes::StructureShape.new(name: 'BatchDescribeGroupsError')
    BatchDescribeGroupsErrors = Shapes::ListShape.new(name: 'BatchDescribeGroupsErrors')
    BatchDescribeGroupsRequest = Shapes::StructureShape.new(name: 'BatchDescribeGroupsRequest')
    BatchDescribeGroupsRequestGroupIdsList = Shapes::ListShape.new(name: 'BatchDescribeGroupsRequestGroupIdsList')
    BatchDescribeGroupsResponse = Shapes::StructureShape.new(name: 'BatchDescribeGroupsResponse')
    BatchDescribeUsersError = Shapes::StructureShape.new(name: 'BatchDescribeUsersError')
    BatchDescribeUsersErrors = Shapes::ListShape.new(name: 'BatchDescribeUsersErrors')
    BatchDescribeUsersRequest = Shapes::StructureShape.new(name: 'BatchDescribeUsersRequest')
    BatchDescribeUsersRequestUserIdsList = Shapes::ListShape.new(name: 'BatchDescribeUsersRequestUserIdsList')
    BatchDescribeUsersResponse = Shapes::StructureShape.new(name: 'BatchDescribeUsersResponse')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    ClaimKey = Shapes::StringShape.new(name: 'ClaimKey')
    ClientId = Shapes::StringShape.new(name: 'ClientId')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    CreateAssignmentRequest = Shapes::StructureShape.new(name: 'CreateAssignmentRequest')
    CreateAssignmentResponse = Shapes::StructureShape.new(name: 'CreateAssignmentResponse')
    CreateProfileRequest = Shapes::StructureShape.new(name: 'CreateProfileRequest')
    CreateProfileResponse = Shapes::StructureShape.new(name: 'CreateProfileResponse')
    CreditPool = Shapes::StructureShape.new(name: 'CreditPool')
    CreditPoolList = Shapes::ListShape.new(name: 'CreditPoolList')
    CreditPurchase = Shapes::StructureShape.new(name: 'CreditPurchase')
    CreditPurchaseList = Shapes::ListShape.new(name: 'CreditPurchaseList')
    CreditPurchaseSource = Shapes::StringShape.new(name: 'CreditPurchaseSource')
    CreditPurchaseStatus = Shapes::StringShape.new(name: 'CreditPurchaseStatus')
    CreditQuantity = Shapes::IntegerShape.new(name: 'CreditQuantity')
    DeleteAssignmentRequest = Shapes::StructureShape.new(name: 'DeleteAssignmentRequest')
    DeleteAssignmentResponse = Shapes::StructureShape.new(name: 'DeleteAssignmentResponse')
    DeleteProfileRequest = Shapes::StructureShape.new(name: 'DeleteProfileRequest')
    DeleteProfileResponse = Shapes::StructureShape.new(name: 'DeleteProfileResponse')
    DeletionMode = Shapes::StringShape.new(name: 'DeletionMode')
    DeletionScope = Shapes::StringShape.new(name: 'DeletionScope')
    Double = Shapes::FloatShape.new(name: 'Double')
    EntitlementId = Shapes::StringShape.new(name: 'EntitlementId')
    ExternalId = Shapes::StringShape.new(name: 'ExternalId')
    ExternalIdentityDetails = Shapes::StructureShape.new(name: 'ExternalIdentityDetails')
    ExternalIdentitySource = Shapes::StructureShape.new(name: 'ExternalIdentitySource')
    FamilyName = Shapes::StringShape.new(name: 'FamilyName')
    GetPaymentModelEligibilityRequest = Shapes::StructureShape.new(name: 'GetPaymentModelEligibilityRequest')
    GetPaymentModelEligibilityResponse = Shapes::StructureShape.new(name: 'GetPaymentModelEligibilityResponse')
    GivenName = Shapes::StringShape.new(name: 'GivenName')
    Group = Shapes::StructureShape.new(name: 'Group')
    GroupDisplayName = Shapes::StringShape.new(name: 'GroupDisplayName')
    Groups = Shapes::ListShape.new(name: 'Groups')
    IdempotencyToken = Shapes::StringShape.new(name: 'IdempotencyToken')
    IdentityDetails = Shapes::UnionShape.new(name: 'IdentityDetails')
    IdentitySource = Shapes::UnionShape.new(name: 'IdentitySource')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    IssuerUrl = Shapes::StringShape.new(name: 'IssuerUrl')
    ListAssignmentsRequest = Shapes::StructureShape.new(name: 'ListAssignmentsRequest')
    ListAssignmentsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListAssignmentsRequestMaxResultsInteger')
    ListAssignmentsResponse = Shapes::StructureShape.new(name: 'ListAssignmentsResponse')
    ListCreditPurchasesRequest = Shapes::StructureShape.new(name: 'ListCreditPurchasesRequest')
    ListCreditPurchasesRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListCreditPurchasesRequestMaxResultsInteger')
    ListCreditPurchasesResponse = Shapes::StructureShape.new(name: 'ListCreditPurchasesResponse')
    ListGroupsRequest = Shapes::StructureShape.new(name: 'ListGroupsRequest')
    ListGroupsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListGroupsRequestMaxResultsInteger')
    ListGroupsResponse = Shapes::StructureShape.new(name: 'ListGroupsResponse')
    ListProfilesRequest = Shapes::StructureShape.new(name: 'ListProfilesRequest')
    ListProfilesRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListProfilesRequestMaxResultsInteger')
    ListProfilesResponse = Shapes::StructureShape.new(name: 'ListProfilesResponse')
    ListUsageLimitsRequest = Shapes::StructureShape.new(name: 'ListUsageLimitsRequest')
    ListUsageLimitsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListUsageLimitsRequestMaxResultsInteger')
    ListUsageLimitsRequestScopeIdString = Shapes::StringShape.new(name: 'ListUsageLimitsRequestScopeIdString')
    ListUsageLimitsResponse = Shapes::StructureShape.new(name: 'ListUsageLimitsResponse')
    ListUsersRequest = Shapes::StructureShape.new(name: 'ListUsersRequest')
    ListUsersRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListUsersRequestMaxResultsInteger')
    ListUsersResponse = Shapes::StructureShape.new(name: 'ListUsersResponse')
    Name = Shapes::StructureShape.new(name: 'Name')
    OIDCClaimKeys = Shapes::StructureShape.new(name: 'OIDCClaimKeys')
    PaymentModel = Shapes::StringShape.new(name: 'PaymentModel')
    PrincipalId = Shapes::StringShape.new(name: 'PrincipalId')
    PrincipalType = Shapes::StringShape.new(name: 'PrincipalType')
    Profile = Shapes::StructureShape.new(name: 'Profile')
    ProfileArn = Shapes::StringShape.new(name: 'ProfileArn')
    ProfileDescription = Shapes::StringShape.new(name: 'ProfileDescription')
    ProfileList = Shapes::ListShape.new(name: 'ProfileList')
    ProfileName = Shapes::StringShape.new(name: 'ProfileName')
    ProfileOrCreditPoolArn = Shapes::StringShape.new(name: 'ProfileOrCreditPoolArn')
    ProfileStatus = Shapes::StringShape.new(name: 'ProfileStatus')
    RecommendationsWithReferencesPreference = Shapes::StringShape.new(name: 'RecommendationsWithReferencesPreference')
    ReferenceTrackerConfiguration = Shapes::StructureShape.new(name: 'ReferenceTrackerConfiguration')
    ResourceArn = Shapes::StringShape.new(name: 'ResourceArn')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceType = Shapes::StringShape.new(name: 'ResourceType')
    RoleArn = Shapes::StringShape.new(name: 'RoleArn')
    SSOIdentityDetails = Shapes::StructureShape.new(name: 'SSOIdentityDetails')
    SSOIdentitySource = Shapes::StructureShape.new(name: 'SSOIdentitySource')
    SSOInstanceArn = Shapes::StringShape.new(name: 'SSOInstanceArn')
    SSORegion = Shapes::StringShape.new(name: 'SSORegion')
    SetUsageLimitRequest = Shapes::StructureShape.new(name: 'SetUsageLimitRequest')
    SetUsageLimitRequestScopeIdString = Shapes::StringShape.new(name: 'SetUsageLimitRequestScopeIdString')
    SetUsageLimitResponse = Shapes::StructureShape.new(name: 'SetUsageLimitResponse')
    String = Shapes::StringShape.new(name: 'String')
    SubscriptionStartType = Shapes::StringShape.new(name: 'SubscriptionStartType')
    SubscriptionType = Shapes::StringShape.new(name: 'SubscriptionType')
    Tag = Shapes::StructureShape.new(name: 'Tag')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagList = Shapes::ListShape.new(name: 'TagList')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    UpdateAssignmentRequest = Shapes::StructureShape.new(name: 'UpdateAssignmentRequest')
    UpdateAssignmentResponse = Shapes::StructureShape.new(name: 'UpdateAssignmentResponse')
    UpdateProfileRequest = Shapes::StructureShape.new(name: 'UpdateProfileRequest')
    UpdateProfileResponse = Shapes::StructureShape.new(name: 'UpdateProfileResponse')
    UsageLimitList = Shapes::ListShape.new(name: 'UsageLimitList')
    UsageLimitScope = Shapes::StringShape.new(name: 'UsageLimitScope')
    UsageLimitSummary = Shapes::StructureShape.new(name: 'UsageLimitSummary')
    User = Shapes::StructureShape.new(name: 'User')
    UserName = Shapes::StringShape.new(name: 'UserName')
    Users = Shapes::ListShape.new(name: 'Users')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AssignmentSummary.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, required: true, location_name: "principalId"))
    AssignmentSummary.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, required: true, location_name: "principalType"))
    AssignmentSummary.add_member(:subscription_type, Shapes::ShapeRef.new(shape: SubscriptionType, required: true, location_name: "subscriptionType"))
    AssignmentSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    AssignmentSummary.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    AssignmentSummary.add_member(:scheduled_subscription_type, Shapes::ShapeRef.new(shape: SubscriptionType, location_name: "scheduledSubscriptionType"))
    AssignmentSummary.add_member(:scheduled_change_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "scheduledChangeAt"))
    AssignmentSummary.struct_class = Types::AssignmentSummary

    AssignmentSummaryList.member = Shapes::ShapeRef.new(shape: AssignmentSummary)

    BatchDescribeGroupsError.add_member(:group_id, Shapes::ShapeRef.new(shape: ExternalId, required: true, location_name: "groupId"))
    BatchDescribeGroupsError.add_member(:code, Shapes::ShapeRef.new(shape: BatchDescribeErrorCode, required: true, location_name: "code"))
    BatchDescribeGroupsError.add_member(:message, Shapes::ShapeRef.new(shape: BatchDescribeErrorMessage, required: true, location_name: "message"))
    BatchDescribeGroupsError.struct_class = Types::BatchDescribeGroupsError

    BatchDescribeGroupsErrors.member = Shapes::ShapeRef.new(shape: BatchDescribeGroupsError)

    BatchDescribeGroupsRequest.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "profileArn"))
    BatchDescribeGroupsRequest.add_member(:group_ids, Shapes::ShapeRef.new(shape: BatchDescribeGroupsRequestGroupIdsList, required: true, location_name: "groupIds"))
    BatchDescribeGroupsRequest.struct_class = Types::BatchDescribeGroupsRequest

    BatchDescribeGroupsRequestGroupIdsList.member = Shapes::ShapeRef.new(shape: ExternalId)

    BatchDescribeGroupsResponse.add_member(:groups, Shapes::ShapeRef.new(shape: Groups, required: true, location_name: "groups"))
    BatchDescribeGroupsResponse.add_member(:errors, Shapes::ShapeRef.new(shape: BatchDescribeGroupsErrors, location_name: "errors"))
    BatchDescribeGroupsResponse.struct_class = Types::BatchDescribeGroupsResponse

    BatchDescribeUsersError.add_member(:user_id, Shapes::ShapeRef.new(shape: ExternalId, required: true, location_name: "userId"))
    BatchDescribeUsersError.add_member(:code, Shapes::ShapeRef.new(shape: BatchDescribeErrorCode, required: true, location_name: "code"))
    BatchDescribeUsersError.add_member(:message, Shapes::ShapeRef.new(shape: BatchDescribeErrorMessage, required: true, location_name: "message"))
    BatchDescribeUsersError.struct_class = Types::BatchDescribeUsersError

    BatchDescribeUsersErrors.member = Shapes::ShapeRef.new(shape: BatchDescribeUsersError)

    BatchDescribeUsersRequest.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "profileArn"))
    BatchDescribeUsersRequest.add_member(:user_ids, Shapes::ShapeRef.new(shape: BatchDescribeUsersRequestUserIdsList, required: true, location_name: "userIds"))
    BatchDescribeUsersRequest.struct_class = Types::BatchDescribeUsersRequest

    BatchDescribeUsersRequestUserIdsList.member = Shapes::ShapeRef.new(shape: ExternalId)

    BatchDescribeUsersResponse.add_member(:users, Shapes::ShapeRef.new(shape: Users, required: true, location_name: "users"))
    BatchDescribeUsersResponse.add_member(:errors, Shapes::ShapeRef.new(shape: BatchDescribeUsersErrors, location_name: "errors"))
    BatchDescribeUsersResponse.struct_class = Types::BatchDescribeUsersResponse

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.struct_class = Types::ConflictException

    CreateAssignmentRequest.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, location_name: "principalId"))
    CreateAssignmentRequest.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, location_name: "principalType"))
    CreateAssignmentRequest.add_member(:subscription_type, Shapes::ShapeRef.new(shape: SubscriptionType, location_name: "subscriptionType"))
    CreateAssignmentRequest.add_member(:assignment_type, Shapes::ShapeRef.new(shape: AssignmentType, location_name: "assignmentType"))
    CreateAssignmentRequest.struct_class = Types::CreateAssignmentRequest

    CreateAssignmentResponse.struct_class = Types::CreateAssignmentResponse

    CreateProfileRequest.add_member(:identity_source, Shapes::ShapeRef.new(shape: IdentitySource, required: true, location_name: "identitySource"))
    CreateProfileRequest.add_member(:profile_name, Shapes::ShapeRef.new(shape: ProfileName, required: true, location_name: "profileName"))
    CreateProfileRequest.add_member(:description, Shapes::ShapeRef.new(shape: ProfileDescription, location_name: "description"))
    CreateProfileRequest.add_member(:reference_tracker_configuration, Shapes::ShapeRef.new(shape: ReferenceTrackerConfiguration, required: true, location_name: "referenceTrackerConfiguration"))
    CreateProfileRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: IdempotencyToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateProfileRequest.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "kmsKeyArn"))
    CreateProfileRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "tags"))
    CreateProfileRequest.struct_class = Types::CreateProfileRequest

    CreateProfileResponse.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "profileArn"))
    CreateProfileResponse.struct_class = Types::CreateProfileResponse

    CreditPool.add_member(:arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "arn"))
    CreditPool.struct_class = Types::CreditPool

    CreditPoolList.member = Shapes::ShapeRef.new(shape: CreditPool)

    CreditPurchase.add_member(:entitlement_id, Shapes::ShapeRef.new(shape: EntitlementId, required: true, location_name: "entitlementId"))
    CreditPurchase.add_member(:quantity, Shapes::ShapeRef.new(shape: CreditQuantity, required: true, location_name: "quantity"))
    CreditPurchase.add_member(:status, Shapes::ShapeRef.new(shape: CreditPurchaseStatus, required: true, location_name: "status"))
    CreditPurchase.add_member(:source, Shapes::ShapeRef.new(shape: CreditPurchaseSource, location_name: "source"))
    CreditPurchase.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    CreditPurchase.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    CreditPurchase.struct_class = Types::CreditPurchase

    CreditPurchaseList.member = Shapes::ShapeRef.new(shape: CreditPurchase)

    DeleteAssignmentRequest.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, location_name: "principalId"))
    DeleteAssignmentRequest.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, location_name: "principalType"))
    DeleteAssignmentRequest.add_member(:deletion_mode, Shapes::ShapeRef.new(shape: DeletionMode, location_name: "deletionMode"))
    DeleteAssignmentRequest.add_member(:subscription_type, Shapes::ShapeRef.new(shape: SubscriptionType, location_name: "subscriptionType"))
    DeleteAssignmentRequest.add_member(:deletion_scope, Shapes::ShapeRef.new(shape: DeletionScope, location_name: "deletionScope"))
    DeleteAssignmentRequest.struct_class = Types::DeleteAssignmentRequest

    DeleteAssignmentResponse.struct_class = Types::DeleteAssignmentResponse

    DeleteProfileRequest.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "profileArn"))
    DeleteProfileRequest.struct_class = Types::DeleteProfileRequest

    DeleteProfileResponse.struct_class = Types::DeleteProfileResponse

    ExternalIdentityDetails.add_member(:issuer_url, Shapes::ShapeRef.new(shape: IssuerUrl, location_name: "issuerUrl"))
    ExternalIdentityDetails.add_member(:client_id, Shapes::ShapeRef.new(shape: ClientId, location_name: "clientId"))
    ExternalIdentityDetails.add_member(:scim_endpoint, Shapes::ShapeRef.new(shape: String, location_name: "scimEndpoint"))
    ExternalIdentityDetails.add_member(:subscription_start_type, Shapes::ShapeRef.new(shape: SubscriptionStartType, location_name: "subscriptionStartType"))
    ExternalIdentityDetails.add_member(:jit_subscription_role_arn, Shapes::ShapeRef.new(shape: RoleArn, location_name: "jitSubscriptionRoleArn"))
    ExternalIdentityDetails.struct_class = Types::ExternalIdentityDetails

    ExternalIdentitySource.add_member(:issuer_url, Shapes::ShapeRef.new(shape: IssuerUrl, required: true, location_name: "issuerUrl"))
    ExternalIdentitySource.add_member(:client_id, Shapes::ShapeRef.new(shape: ClientId, required: true, location_name: "clientId"))
    ExternalIdentitySource.add_member(:subscription_start_type, Shapes::ShapeRef.new(shape: SubscriptionStartType, location_name: "subscriptionStartType"))
    ExternalIdentitySource.add_member(:jit_subscription_role_arn, Shapes::ShapeRef.new(shape: RoleArn, location_name: "jitSubscriptionRoleArn"))
    ExternalIdentitySource.add_member(:oidc_claim_keys, Shapes::ShapeRef.new(shape: OIDCClaimKeys, location_name: "oidcClaimKeys"))
    ExternalIdentitySource.struct_class = Types::ExternalIdentitySource

    GetPaymentModelEligibilityRequest.struct_class = Types::GetPaymentModelEligibilityRequest

    GetPaymentModelEligibilityResponse.add_member(:payment_model, Shapes::ShapeRef.new(shape: PaymentModel, required: true, location_name: "paymentModel"))
    GetPaymentModelEligibilityResponse.add_member(:is_member_account, Shapes::ShapeRef.new(shape: Boolean, location_name: "isMemberAccount"))
    GetPaymentModelEligibilityResponse.add_member(:is_sor_supported, Shapes::ShapeRef.new(shape: Boolean, location_name: "isSorSupported"))
    GetPaymentModelEligibilityResponse.add_member(:is_individual_subscription_allowed, Shapes::ShapeRef.new(shape: Boolean, location_name: "isIndividualSubscriptionAllowed"))
    GetPaymentModelEligibilityResponse.struct_class = Types::GetPaymentModelEligibilityResponse

    Group.add_member(:group_id, Shapes::ShapeRef.new(shape: ExternalId, required: true, location_name: "groupId"))
    Group.add_member(:name, Shapes::ShapeRef.new(shape: GroupDisplayName, location_name: "name"))
    Group.struct_class = Types::Group

    Groups.member = Shapes::ShapeRef.new(shape: Group)

    IdentityDetails.add_member(:sso_identity_details, Shapes::ShapeRef.new(shape: SSOIdentityDetails, location_name: "ssoIdentityDetails"))
    IdentityDetails.add_member(:external_identity_details, Shapes::ShapeRef.new(shape: ExternalIdentityDetails, location_name: "externalIdentityDetails"))
    IdentityDetails.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IdentityDetails.add_member_subclass(:sso_identity_details, Types::IdentityDetails::SsoIdentityDetails)
    IdentityDetails.add_member_subclass(:external_identity_details, Types::IdentityDetails::ExternalIdentityDetails)
    IdentityDetails.add_member_subclass(:unknown, Types::IdentityDetails::Unknown)
    IdentityDetails.struct_class = Types::IdentityDetails

    IdentitySource.add_member(:sso_identity_source, Shapes::ShapeRef.new(shape: SSOIdentitySource, location_name: "ssoIdentitySource"))
    IdentitySource.add_member(:external_identity_source, Shapes::ShapeRef.new(shape: ExternalIdentitySource, location_name: "externalIdentitySource"))
    IdentitySource.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IdentitySource.add_member_subclass(:sso_identity_source, Types::IdentitySource::SsoIdentitySource)
    IdentitySource.add_member_subclass(:external_identity_source, Types::IdentitySource::ExternalIdentitySource)
    IdentitySource.add_member_subclass(:unknown, Types::IdentitySource::Unknown)
    IdentitySource.struct_class = Types::IdentitySource

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    ListAssignmentsRequest.add_member(:assignment_category, Shapes::ShapeRef.new(shape: AssignmentCategory, required: true, location_name: "assignmentCategory"))
    ListAssignmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListAssignmentsRequestMaxResultsInteger, location_name: "maxResults"))
    ListAssignmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListAssignmentsRequest.struct_class = Types::ListAssignmentsRequest

    ListAssignmentsResponse.add_member(:assignments, Shapes::ShapeRef.new(shape: AssignmentSummaryList, required: true, location_name: "assignments"))
    ListAssignmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListAssignmentsResponse.struct_class = Types::ListAssignmentsResponse

    ListCreditPurchasesRequest.add_member(:status, Shapes::ShapeRef.new(shape: CreditPurchaseStatus, location_name: "status"))
    ListCreditPurchasesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListCreditPurchasesRequestMaxResultsInteger, location_name: "maxResults"))
    ListCreditPurchasesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListCreditPurchasesRequest.struct_class = Types::ListCreditPurchasesRequest

    ListCreditPurchasesResponse.add_member(:credit_purchases, Shapes::ShapeRef.new(shape: CreditPurchaseList, required: true, location_name: "creditPurchases"))
    ListCreditPurchasesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListCreditPurchasesResponse.struct_class = Types::ListCreditPurchasesResponse

    ListGroupsRequest.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileOrCreditPoolArn, required: true, location_name: "profileArn"))
    ListGroupsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListGroupsRequestMaxResultsInteger, location_name: "maxResults"))
    ListGroupsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListGroupsRequest.struct_class = Types::ListGroupsRequest

    ListGroupsResponse.add_member(:groups, Shapes::ShapeRef.new(shape: Groups, required: true, location_name: "groups"))
    ListGroupsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListGroupsResponse.struct_class = Types::ListGroupsResponse

    ListProfilesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListProfilesRequestMaxResultsInteger, location_name: "maxResults"))
    ListProfilesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListProfilesRequest.struct_class = Types::ListProfilesRequest

    ListProfilesResponse.add_member(:profiles, Shapes::ShapeRef.new(shape: ProfileList, required: true, location_name: "profiles"))
    ListProfilesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListProfilesResponse.struct_class = Types::ListProfilesResponse

    ListUsageLimitsRequest.add_member(:scope, Shapes::ShapeRef.new(shape: UsageLimitScope, location_name: "scope"))
    ListUsageLimitsRequest.add_member(:scope_id, Shapes::ShapeRef.new(shape: ListUsageLimitsRequestScopeIdString, location_name: "scopeId"))
    ListUsageLimitsRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, location_name: "resourceType"))
    ListUsageLimitsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListUsageLimitsRequestMaxResultsInteger, location_name: "maxResults"))
    ListUsageLimitsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListUsageLimitsRequest.struct_class = Types::ListUsageLimitsRequest

    ListUsageLimitsResponse.add_member(:usage_limits, Shapes::ShapeRef.new(shape: UsageLimitList, required: true, location_name: "usageLimits"))
    ListUsageLimitsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListUsageLimitsResponse.struct_class = Types::ListUsageLimitsResponse

    ListUsersRequest.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "profileArn"))
    ListUsersRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListUsersRequestMaxResultsInteger, location_name: "maxResults"))
    ListUsersRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListUsersRequest.struct_class = Types::ListUsersRequest

    ListUsersResponse.add_member(:users, Shapes::ShapeRef.new(shape: Users, required: true, location_name: "users"))
    ListUsersResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: Base64EncodedPaginationToken, location_name: "nextToken"))
    ListUsersResponse.struct_class = Types::ListUsersResponse

    Name.add_member(:family_name, Shapes::ShapeRef.new(shape: FamilyName, location_name: "familyName"))
    Name.add_member(:given_name, Shapes::ShapeRef.new(shape: GivenName, location_name: "givenName"))
    Name.struct_class = Types::Name

    OIDCClaimKeys.add_member(:token_id_claim_key, Shapes::ShapeRef.new(shape: ClaimKey, required: true, location_name: "tokenIdClaimKey"))
    OIDCClaimKeys.add_member(:user_id_claim_key, Shapes::ShapeRef.new(shape: ClaimKey, required: true, location_name: "userIdClaimKey"))
    OIDCClaimKeys.add_member(:app_claim_key, Shapes::ShapeRef.new(shape: ClaimKey, required: true, location_name: "appClaimKey"))
    OIDCClaimKeys.struct_class = Types::OIDCClaimKeys

    Profile.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "arn"))
    Profile.add_member(:identity_details, Shapes::ShapeRef.new(shape: IdentityDetails, location_name: "identityDetails"))
    Profile.add_member(:profile_name, Shapes::ShapeRef.new(shape: ProfileName, required: true, location_name: "profileName"))
    Profile.add_member(:description, Shapes::ShapeRef.new(shape: ProfileDescription, location_name: "description"))
    Profile.add_member(:status, Shapes::ShapeRef.new(shape: ProfileStatus, location_name: "status"))
    Profile.add_member(:credit_pools, Shapes::ShapeRef.new(shape: CreditPoolList, location_name: "creditPools"))
    Profile.struct_class = Types::Profile

    ProfileList.member = Shapes::ShapeRef.new(shape: Profile)

    ReferenceTrackerConfiguration.add_member(:recommendations_with_references, Shapes::ShapeRef.new(shape: RecommendationsWithReferencesPreference, required: true, location_name: "recommendationsWithReferences"))
    ReferenceTrackerConfiguration.struct_class = Types::ReferenceTrackerConfiguration

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    SSOIdentityDetails.add_member(:instance_arn, Shapes::ShapeRef.new(shape: SSOInstanceArn, required: true, location_name: "instanceArn"))
    SSOIdentityDetails.add_member(:sso_region, Shapes::ShapeRef.new(shape: SSORegion, location_name: "ssoRegion"))
    SSOIdentityDetails.struct_class = Types::SSOIdentityDetails

    SSOIdentitySource.add_member(:instance_arn, Shapes::ShapeRef.new(shape: SSOInstanceArn, required: true, location_name: "instanceArn"))
    SSOIdentitySource.add_member(:sso_region, Shapes::ShapeRef.new(shape: SSORegion, location_name: "ssoRegion"))
    SSOIdentitySource.struct_class = Types::SSOIdentitySource

    SetUsageLimitRequest.add_member(:scope, Shapes::ShapeRef.new(shape: UsageLimitScope, required: true, location_name: "scope"))
    SetUsageLimitRequest.add_member(:scope_id, Shapes::ShapeRef.new(shape: SetUsageLimitRequestScopeIdString, required: true, location_name: "scopeId"))
    SetUsageLimitRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "resourceType"))
    SetUsageLimitRequest.add_member(:usage_limit, Shapes::ShapeRef.new(shape: Double, location_name: "usageLimit"))
    SetUsageLimitRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: IdempotencyToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    SetUsageLimitRequest.struct_class = Types::SetUsageLimitRequest

    SetUsageLimitResponse.add_member(:scope, Shapes::ShapeRef.new(shape: UsageLimitScope, required: true, location_name: "scope"))
    SetUsageLimitResponse.add_member(:scope_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "scopeId"))
    SetUsageLimitResponse.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "resourceType"))
    SetUsageLimitResponse.add_member(:usage_limit, Shapes::ShapeRef.new(shape: Double, location_name: "usageLimit"))
    SetUsageLimitResponse.add_member(:effective_from, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "effectiveFrom"))
    SetUsageLimitResponse.struct_class = Types::SetUsageLimitResponse

    Tag.add_member(:key, Shapes::ShapeRef.new(shape: TagKey, required: true, location_name: "key"))
    Tag.add_member(:value, Shapes::ShapeRef.new(shape: TagValue, required: true, location_name: "value"))
    Tag.struct_class = Types::Tag

    TagList.member = Shapes::ShapeRef.new(shape: Tag)

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UpdateAssignmentRequest.add_member(:principal_id, Shapes::ShapeRef.new(shape: PrincipalId, required: true, location_name: "principalId"))
    UpdateAssignmentRequest.add_member(:principal_type, Shapes::ShapeRef.new(shape: PrincipalType, required: true, location_name: "principalType"))
    UpdateAssignmentRequest.add_member(:subscription_type, Shapes::ShapeRef.new(shape: SubscriptionType, location_name: "subscriptionType"))
    UpdateAssignmentRequest.struct_class = Types::UpdateAssignmentRequest

    UpdateAssignmentResponse.struct_class = Types::UpdateAssignmentResponse

    UpdateProfileRequest.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "profileArn"))
    UpdateProfileRequest.add_member(:profile_name, Shapes::ShapeRef.new(shape: ProfileName, location_name: "profileName"))
    UpdateProfileRequest.add_member(:description, Shapes::ShapeRef.new(shape: ProfileDescription, location_name: "description"))
    UpdateProfileRequest.add_member(:reference_tracker_configuration, Shapes::ShapeRef.new(shape: ReferenceTrackerConfiguration, location_name: "referenceTrackerConfiguration"))
    UpdateProfileRequest.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "kmsKeyArn"))
    UpdateProfileRequest.struct_class = Types::UpdateProfileRequest

    UpdateProfileResponse.add_member(:profile_arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "profileArn"))
    UpdateProfileResponse.struct_class = Types::UpdateProfileResponse

    UsageLimitList.member = Shapes::ShapeRef.new(shape: UsageLimitSummary)

    UsageLimitSummary.add_member(:scope, Shapes::ShapeRef.new(shape: UsageLimitScope, required: true, location_name: "scope"))
    UsageLimitSummary.add_member(:scope_id, Shapes::ShapeRef.new(shape: String, required: true, location_name: "scopeId"))
    UsageLimitSummary.add_member(:resource_type, Shapes::ShapeRef.new(shape: ResourceType, required: true, location_name: "resourceType"))
    UsageLimitSummary.add_member(:usage_limit, Shapes::ShapeRef.new(shape: Double, location_name: "usageLimit"))
    UsageLimitSummary.add_member(:effective_from, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "effectiveFrom"))
    UsageLimitSummary.struct_class = Types::UsageLimitSummary

    User.add_member(:user_id, Shapes::ShapeRef.new(shape: ExternalId, required: true, location_name: "userId"))
    User.add_member(:name, Shapes::ShapeRef.new(shape: UserName, location_name: "name"))
    User.add_member(:full_name, Shapes::ShapeRef.new(shape: Name, location_name: "fullName"))
    User.struct_class = Types::User

    Users.member = Shapes::ShapeRef.new(shape: User)

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, required: true, location_name: "reason"))
    ValidationException.struct_class = Types::ValidationException


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2025-01-12"

      api.metadata = {
        "apiVersion" => "2025-01-12",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "q",
        "jsonVersion" => "1.0",
        "protocol" => "smithy-rpc-v2-cbor",
        "protocols" => ["smithy-rpc-v2-cbor", "json"],
        "serviceFullName" => "Kiro Admin",
        "serviceId" => "Kiro Admin",
        "signatureVersion" => "v4",
        "signingName" => "q",
        "targetPrefix" => "KiroControlPlaneQDeveloperService",
        "uid" => "kiro-admin-2025-01-12",
      }

      api.add_operation(:batch_describe_groups, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchDescribeGroups"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: BatchDescribeGroupsRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchDescribeGroupsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:batch_describe_users, Seahorse::Model::Operation.new.tap do |o|
        o.name = "BatchDescribeUsers"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: BatchDescribeUsersRequest)
        o.output = Shapes::ShapeRef.new(shape: BatchDescribeUsersResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_assignment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateAssignment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateAssignmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateAssignmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:create_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateProfile"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: CreateProfileRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateProfileResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_assignment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAssignment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteAssignmentRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteAssignmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:delete_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteProfile"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: DeleteProfileRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteProfileResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:get_payment_model_eligibility, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPaymentModelEligibility"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetPaymentModelEligibilityRequest)
        o.output = Shapes::ShapeRef.new(shape: GetPaymentModelEligibilityResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:list_assignments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAssignments"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListAssignmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAssignmentsResponse)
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

      api.add_operation(:list_credit_purchases, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCreditPurchases"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListCreditPurchasesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCreditPurchasesResponse)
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

      api.add_operation(:list_groups, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListGroups"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListGroupsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListGroupsResponse)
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

      api.add_operation(:list_profiles, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListProfiles"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListProfilesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListProfilesResponse)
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

      api.add_operation(:list_usage_limits, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListUsageLimits"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListUsageLimitsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListUsageLimitsResponse)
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

      api.add_operation(:list_users, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListUsers"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: ListUsersRequest)
        o.output = Shapes::ShapeRef.new(shape: ListUsersResponse)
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

      api.add_operation(:set_usage_limit, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SetUsageLimit"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: SetUsageLimitRequest)
        o.output = Shapes::ShapeRef.new(shape: SetUsageLimitResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_assignment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAssignment"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateAssignmentRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAssignmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)

      api.add_operation(:update_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateProfile"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: UpdateProfileRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateProfileResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
      end)
    end

  end
end
