# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::Account
  # @api private
  module ClientApi

    include Seahorse::Model

    AcceptPrimaryEmailUpdateRequest = Shapes::StructureShape.new(name: 'AcceptPrimaryEmailUpdateRequest')
    AcceptPrimaryEmailUpdateResponse = Shapes::StructureShape.new(name: 'AcceptPrimaryEmailUpdateResponse')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccountCreatedDate = Shapes::TimestampShape.new(name: 'AccountCreatedDate', timestampFormat: "iso8601")
    AccountId = Shapes::StringShape.new(name: 'AccountId')
    AccountName = Shapes::StringShape.new(name: 'AccountName')
    AccountState = Shapes::StringShape.new(name: 'AccountState')
    AddressLine = Shapes::StringShape.new(name: 'AddressLine')
    AlternateContact = Shapes::StructureShape.new(name: 'AlternateContact')
    AlternateContactType = Shapes::StringShape.new(name: 'AlternateContactType')
    AwsAccountState = Shapes::StringShape.new(name: 'AwsAccountState')
    City = Shapes::StringShape.new(name: 'City')
    CompanyName = Shapes::StringShape.new(name: 'CompanyName')
    ConfigurationRequestDetails = Shapes::StructureShape.new(name: 'ConfigurationRequestDetails')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ContactInformation = Shapes::StructureShape.new(name: 'ContactInformation')
    ContactInformationPhoneNumber = Shapes::StringShape.new(name: 'ContactInformationPhoneNumber')
    CountryCode = Shapes::StringShape.new(name: 'CountryCode')
    DeleteAlternateContactRequest = Shapes::StructureShape.new(name: 'DeleteAlternateContactRequest')
    DeleteMpaConfigurationRequest = Shapes::StructureShape.new(name: 'DeleteMpaConfigurationRequest')
    DeleteMpaConfigurationResponse = Shapes::StructureShape.new(name: 'DeleteMpaConfigurationResponse')
    DisableRegionRequest = Shapes::StructureShape.new(name: 'DisableRegionRequest')
    DistrictOrCounty = Shapes::StringShape.new(name: 'DistrictOrCounty')
    EmailAddress = Shapes::StringShape.new(name: 'EmailAddress')
    EnableRegionRequest = Shapes::StructureShape.new(name: 'EnableRegionRequest')
    FullName = Shapes::StringShape.new(name: 'FullName')
    GetAccountInformationRequest = Shapes::StructureShape.new(name: 'GetAccountInformationRequest')
    GetAccountInformationResponse = Shapes::StructureShape.new(name: 'GetAccountInformationResponse')
    GetAlternateContactRequest = Shapes::StructureShape.new(name: 'GetAlternateContactRequest')
    GetAlternateContactResponse = Shapes::StructureShape.new(name: 'GetAlternateContactResponse')
    GetContactInformationRequest = Shapes::StructureShape.new(name: 'GetContactInformationRequest')
    GetContactInformationResponse = Shapes::StructureShape.new(name: 'GetContactInformationResponse')
    GetGovCloudAccountInformationRequest = Shapes::StructureShape.new(name: 'GetGovCloudAccountInformationRequest')
    GetGovCloudAccountInformationResponse = Shapes::StructureShape.new(name: 'GetGovCloudAccountInformationResponse')
    GetMpaConfigurationRequest = Shapes::StructureShape.new(name: 'GetMpaConfigurationRequest')
    GetMpaConfigurationResponse = Shapes::StructureShape.new(name: 'GetMpaConfigurationResponse')
    GetPrimaryEmailRequest = Shapes::StructureShape.new(name: 'GetPrimaryEmailRequest')
    GetPrimaryEmailResponse = Shapes::StructureShape.new(name: 'GetPrimaryEmailResponse')
    GetPrimaryEmailUpdateStatusRequest = Shapes::StructureShape.new(name: 'GetPrimaryEmailUpdateStatusRequest')
    GetPrimaryEmailUpdateStatusResponse = Shapes::StructureShape.new(name: 'GetPrimaryEmailUpdateStatusResponse')
    GetRegionOptStatusRequest = Shapes::StructureShape.new(name: 'GetRegionOptStatusRequest')
    GetRegionOptStatusResponse = Shapes::StructureShape.new(name: 'GetRegionOptStatusResponse')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    IsoTimestamp = Shapes::TimestampShape.new(name: 'IsoTimestamp', timestampFormat: "iso8601")
    ListRegionsRequest = Shapes::StructureShape.new(name: 'ListRegionsRequest')
    ListRegionsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListRegionsRequestMaxResultsInteger')
    ListRegionsRequestNextTokenString = Shapes::StringShape.new(name: 'ListRegionsRequestNextTokenString')
    ListRegionsResponse = Shapes::StructureShape.new(name: 'ListRegionsResponse')
    MpaApprovalTeamArn = Shapes::StringShape.new(name: 'MpaApprovalTeamArn')
    MpaSessionArn = Shapes::StringShape.new(name: 'MpaSessionArn')
    Name = Shapes::StringShape.new(name: 'Name')
    Operation = Shapes::StringShape.new(name: 'Operation')
    Otp = Shapes::StringShape.new(name: 'Otp')
    PhoneNumber = Shapes::StringShape.new(name: 'PhoneNumber')
    PhoneNumberVerificationStatus = Shapes::StringShape.new(name: 'PhoneNumberVerificationStatus')
    PostalCode = Shapes::StringShape.new(name: 'PostalCode')
    PrimaryEmailAddress = Shapes::StringShape.new(name: 'PrimaryEmailAddress')
    PrimaryEmailMpaSessionStatus = Shapes::StringShape.new(name: 'PrimaryEmailMpaSessionStatus')
    PrimaryEmailMpaStatus = Shapes::StructureShape.new(name: 'PrimaryEmailMpaStatus')
    PrimaryEmailUpdateStatus = Shapes::StringShape.new(name: 'PrimaryEmailUpdateStatus')
    ProtectedActionsVersion = Shapes::StringShape.new(name: 'ProtectedActionsVersion')
    PutAccountNameRequest = Shapes::StructureShape.new(name: 'PutAccountNameRequest')
    PutAlternateContactRequest = Shapes::StructureShape.new(name: 'PutAlternateContactRequest')
    PutContactInformationRequest = Shapes::StructureShape.new(name: 'PutContactInformationRequest')
    PutMpaConfigurationRequest = Shapes::StructureShape.new(name: 'PutMpaConfigurationRequest')
    PutMpaConfigurationResponse = Shapes::StructureShape.new(name: 'PutMpaConfigurationResponse')
    Region = Shapes::StructureShape.new(name: 'Region')
    RegionName = Shapes::StringShape.new(name: 'RegionName')
    RegionOptList = Shapes::ListShape.new(name: 'RegionOptList')
    RegionOptStatus = Shapes::StringShape.new(name: 'RegionOptStatus')
    RegionOptStatusList = Shapes::ListShape.new(name: 'RegionOptStatusList')
    RequestStatus = Shapes::StringShape.new(name: 'RequestStatus')
    RequesterComment = Shapes::StringShape.new(name: 'RequesterComment')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceUnavailableException = Shapes::StructureShape.new(name: 'ResourceUnavailableException')
    SendPhoneNumberVerificationRequest = Shapes::StructureShape.new(name: 'SendPhoneNumberVerificationRequest')
    SendPhoneNumberVerificationResponse = Shapes::StructureShape.new(name: 'SendPhoneNumberVerificationResponse')
    SensitiveString = Shapes::StringShape.new(name: 'SensitiveString')
    StartPrimaryEmailUpdateRequest = Shapes::StructureShape.new(name: 'StartPrimaryEmailUpdateRequest')
    StartPrimaryEmailUpdateResponse = Shapes::StructureShape.new(name: 'StartPrimaryEmailUpdateResponse')
    StateOrRegion = Shapes::StringShape.new(name: 'StateOrRegion')
    String = Shapes::StringShape.new(name: 'String')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    Title = Shapes::StringShape.new(name: 'Title')
    TooManyRequestsException = Shapes::StructureShape.new(name: 'TooManyRequestsException')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionField = Shapes::StructureShape.new(name: 'ValidationExceptionField')
    ValidationExceptionFieldList = Shapes::ListShape.new(name: 'ValidationExceptionFieldList')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    VerifyPhoneNumberRequest = Shapes::StructureShape.new(name: 'VerifyPhoneNumberRequest')
    VerifyPhoneNumberResponse = Shapes::StructureShape.new(name: 'VerifyPhoneNumberResponse')
    WebsiteUrl = Shapes::StringShape.new(name: 'WebsiteUrl')

    AcceptPrimaryEmailUpdateRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    AcceptPrimaryEmailUpdateRequest.add_member(:primary_email, Shapes::ShapeRef.new(shape: PrimaryEmailAddress, required: true, location_name: "PrimaryEmail"))
    AcceptPrimaryEmailUpdateRequest.add_member(:otp, Shapes::ShapeRef.new(shape: Otp, required: true, location_name: "Otp"))
    AcceptPrimaryEmailUpdateRequest.add_member(:requester_comment, Shapes::ShapeRef.new(shape: RequesterComment, location_name: "RequesterComment"))
    AcceptPrimaryEmailUpdateRequest.struct_class = Types::AcceptPrimaryEmailUpdateRequest

    AcceptPrimaryEmailUpdateResponse.add_member(:status, Shapes::ShapeRef.new(shape: PrimaryEmailUpdateStatus, location_name: "Status"))
    AcceptPrimaryEmailUpdateResponse.add_member(:mpa_session_arn, Shapes::ShapeRef.new(shape: MpaSessionArn, location_name: "MpaSessionArn"))
    AcceptPrimaryEmailUpdateResponse.struct_class = Types::AcceptPrimaryEmailUpdateResponse

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.add_member(:error_type, Shapes::ShapeRef.new(shape: String, location: "header", location_name: "x-amzn-ErrorType"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AlternateContact.add_member(:name, Shapes::ShapeRef.new(shape: Name, location_name: "Name"))
    AlternateContact.add_member(:title, Shapes::ShapeRef.new(shape: Title, location_name: "Title"))
    AlternateContact.add_member(:email_address, Shapes::ShapeRef.new(shape: EmailAddress, location_name: "EmailAddress"))
    AlternateContact.add_member(:phone_number, Shapes::ShapeRef.new(shape: PhoneNumber, location_name: "PhoneNumber"))
    AlternateContact.add_member(:alternate_contact_type, Shapes::ShapeRef.new(shape: AlternateContactType, location_name: "AlternateContactType"))
    AlternateContact.struct_class = Types::AlternateContact

    ConfigurationRequestDetails.add_member(:current_team_session_arn, Shapes::ShapeRef.new(shape: MpaSessionArn, location_name: "CurrentTeamSessionArn"))
    ConfigurationRequestDetails.add_member(:new_team_session_arn, Shapes::ShapeRef.new(shape: MpaSessionArn, location_name: "NewTeamSessionArn"))
    ConfigurationRequestDetails.add_member(:operation, Shapes::ShapeRef.new(shape: Operation, location_name: "Operation"))
    ConfigurationRequestDetails.add_member(:status, Shapes::ShapeRef.new(shape: RequestStatus, location_name: "Status"))
    ConfigurationRequestDetails.add_member(:requested_team_arn, Shapes::ShapeRef.new(shape: MpaApprovalTeamArn, location_name: "RequestedTeamArn"))
    ConfigurationRequestDetails.add_member(:requested_protected_actions_version, Shapes::ShapeRef.new(shape: ProtectedActionsVersion, location_name: "RequestedProtectedActionsVersion"))
    ConfigurationRequestDetails.add_member(:started_at, Shapes::ShapeRef.new(shape: IsoTimestamp, location_name: "StartedAt"))
    ConfigurationRequestDetails.add_member(:completed_at, Shapes::ShapeRef.new(shape: IsoTimestamp, location_name: "CompletedAt"))
    ConfigurationRequestDetails.struct_class = Types::ConfigurationRequestDetails

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.add_member(:error_type, Shapes::ShapeRef.new(shape: String, location: "header", location_name: "x-amzn-ErrorType"))
    ConflictException.struct_class = Types::ConflictException

    ContactInformation.add_member(:full_name, Shapes::ShapeRef.new(shape: FullName, required: true, location_name: "FullName"))
    ContactInformation.add_member(:address_line_1, Shapes::ShapeRef.new(shape: AddressLine, required: true, location_name: "AddressLine1"))
    ContactInformation.add_member(:address_line_2, Shapes::ShapeRef.new(shape: AddressLine, location_name: "AddressLine2"))
    ContactInformation.add_member(:address_line_3, Shapes::ShapeRef.new(shape: AddressLine, location_name: "AddressLine3"))
    ContactInformation.add_member(:city, Shapes::ShapeRef.new(shape: City, required: true, location_name: "City"))
    ContactInformation.add_member(:state_or_region, Shapes::ShapeRef.new(shape: StateOrRegion, location_name: "StateOrRegion"))
    ContactInformation.add_member(:district_or_county, Shapes::ShapeRef.new(shape: DistrictOrCounty, location_name: "DistrictOrCounty"))
    ContactInformation.add_member(:postal_code, Shapes::ShapeRef.new(shape: PostalCode, required: true, location_name: "PostalCode"))
    ContactInformation.add_member(:country_code, Shapes::ShapeRef.new(shape: CountryCode, required: true, location_name: "CountryCode"))
    ContactInformation.add_member(:phone_number, Shapes::ShapeRef.new(shape: ContactInformationPhoneNumber, required: true, location_name: "PhoneNumber"))
    ContactInformation.add_member(:company_name, Shapes::ShapeRef.new(shape: CompanyName, location_name: "CompanyName"))
    ContactInformation.add_member(:website_url, Shapes::ShapeRef.new(shape: WebsiteUrl, location_name: "WebsiteUrl"))
    ContactInformation.struct_class = Types::ContactInformation

    DeleteAlternateContactRequest.add_member(:alternate_contact_type, Shapes::ShapeRef.new(shape: AlternateContactType, required: true, location_name: "AlternateContactType"))
    DeleteAlternateContactRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    DeleteAlternateContactRequest.struct_class = Types::DeleteAlternateContactRequest

    DeleteMpaConfigurationRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: String, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    DeleteMpaConfigurationRequest.add_member(:requester_comment, Shapes::ShapeRef.new(shape: RequesterComment, location_name: "RequesterComment"))
    DeleteMpaConfigurationRequest.struct_class = Types::DeleteMpaConfigurationRequest

    DeleteMpaConfigurationResponse.add_member(:mpa_session_arn, Shapes::ShapeRef.new(shape: MpaSessionArn, location_name: "MpaSessionArn"))
    DeleteMpaConfigurationResponse.struct_class = Types::DeleteMpaConfigurationResponse

    DisableRegionRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    DisableRegionRequest.add_member(:region_name, Shapes::ShapeRef.new(shape: RegionName, required: true, location_name: "RegionName"))
    DisableRegionRequest.struct_class = Types::DisableRegionRequest

    EnableRegionRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    EnableRegionRequest.add_member(:region_name, Shapes::ShapeRef.new(shape: RegionName, required: true, location_name: "RegionName"))
    EnableRegionRequest.struct_class = Types::EnableRegionRequest

    GetAccountInformationRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    GetAccountInformationRequest.struct_class = Types::GetAccountInformationRequest

    GetAccountInformationResponse.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    GetAccountInformationResponse.add_member(:account_name, Shapes::ShapeRef.new(shape: AccountName, location_name: "AccountName"))
    GetAccountInformationResponse.add_member(:account_created_date, Shapes::ShapeRef.new(shape: AccountCreatedDate, location_name: "AccountCreatedDate"))
    GetAccountInformationResponse.add_member(:account_state, Shapes::ShapeRef.new(shape: AccountState, location_name: "AccountState"))
    GetAccountInformationResponse.struct_class = Types::GetAccountInformationResponse

    GetAlternateContactRequest.add_member(:alternate_contact_type, Shapes::ShapeRef.new(shape: AlternateContactType, required: true, location_name: "AlternateContactType"))
    GetAlternateContactRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    GetAlternateContactRequest.struct_class = Types::GetAlternateContactRequest

    GetAlternateContactResponse.add_member(:alternate_contact, Shapes::ShapeRef.new(shape: AlternateContact, location_name: "AlternateContact"))
    GetAlternateContactResponse.struct_class = Types::GetAlternateContactResponse

    GetContactInformationRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    GetContactInformationRequest.struct_class = Types::GetContactInformationRequest

    GetContactInformationResponse.add_member(:contact_information, Shapes::ShapeRef.new(shape: ContactInformation, location_name: "ContactInformation"))
    GetContactInformationResponse.add_member(:verification_status, Shapes::ShapeRef.new(shape: PhoneNumberVerificationStatus, location_name: "VerificationStatus"))
    GetContactInformationResponse.struct_class = Types::GetContactInformationResponse

    GetGovCloudAccountInformationRequest.add_member(:standard_account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "StandardAccountId"))
    GetGovCloudAccountInformationRequest.struct_class = Types::GetGovCloudAccountInformationRequest

    GetGovCloudAccountInformationResponse.add_member(:gov_cloud_account_id, Shapes::ShapeRef.new(shape: AccountId, required: true, location_name: "GovCloudAccountId"))
    GetGovCloudAccountInformationResponse.add_member(:account_state, Shapes::ShapeRef.new(shape: AwsAccountState, required: true, location_name: "AccountState"))
    GetGovCloudAccountInformationResponse.struct_class = Types::GetGovCloudAccountInformationResponse

    GetMpaConfigurationRequest.struct_class = Types::GetMpaConfigurationRequest

    GetMpaConfigurationResponse.add_member(:mpa_approval_team_arn, Shapes::ShapeRef.new(shape: MpaApprovalTeamArn, location_name: "MpaApprovalTeamArn"))
    GetMpaConfigurationResponse.add_member(:protected_actions_version, Shapes::ShapeRef.new(shape: ProtectedActionsVersion, location_name: "ProtectedActionsVersion"))
    GetMpaConfigurationResponse.add_member(:configuration_request, Shapes::ShapeRef.new(shape: ConfigurationRequestDetails, location_name: "ConfigurationRequest"))
    GetMpaConfigurationResponse.struct_class = Types::GetMpaConfigurationResponse

    GetPrimaryEmailRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    GetPrimaryEmailRequest.struct_class = Types::GetPrimaryEmailRequest

    GetPrimaryEmailResponse.add_member(:primary_email, Shapes::ShapeRef.new(shape: PrimaryEmailAddress, location_name: "PrimaryEmail"))
    GetPrimaryEmailResponse.struct_class = Types::GetPrimaryEmailResponse

    GetPrimaryEmailUpdateStatusRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    GetPrimaryEmailUpdateStatusRequest.struct_class = Types::GetPrimaryEmailUpdateStatusRequest

    GetPrimaryEmailUpdateStatusResponse.add_member(:status, Shapes::ShapeRef.new(shape: PrimaryEmailUpdateStatus, required: true, location_name: "Status"))
    GetPrimaryEmailUpdateStatusResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "UpdatedAt"))
    GetPrimaryEmailUpdateStatusResponse.add_member(:mpa_status, Shapes::ShapeRef.new(shape: PrimaryEmailMpaStatus, location_name: "MpaStatus"))
    GetPrimaryEmailUpdateStatusResponse.struct_class = Types::GetPrimaryEmailUpdateStatusResponse

    GetRegionOptStatusRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    GetRegionOptStatusRequest.add_member(:region_name, Shapes::ShapeRef.new(shape: RegionName, required: true, location_name: "RegionName"))
    GetRegionOptStatusRequest.struct_class = Types::GetRegionOptStatusRequest

    GetRegionOptStatusResponse.add_member(:region_name, Shapes::ShapeRef.new(shape: RegionName, location_name: "RegionName"))
    GetRegionOptStatusResponse.add_member(:region_opt_status, Shapes::ShapeRef.new(shape: RegionOptStatus, location_name: "RegionOptStatus"))
    GetRegionOptStatusResponse.struct_class = Types::GetRegionOptStatusResponse

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:error_type, Shapes::ShapeRef.new(shape: String, location: "header", location_name: "x-amzn-ErrorType"))
    InternalServerException.struct_class = Types::InternalServerException

    ListRegionsRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    ListRegionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListRegionsRequestMaxResultsInteger, location_name: "MaxResults"))
    ListRegionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: ListRegionsRequestNextTokenString, location_name: "NextToken"))
    ListRegionsRequest.add_member(:region_opt_status_contains, Shapes::ShapeRef.new(shape: RegionOptStatusList, location_name: "RegionOptStatusContains"))
    ListRegionsRequest.struct_class = Types::ListRegionsRequest

    ListRegionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: String, location_name: "NextToken"))
    ListRegionsResponse.add_member(:regions, Shapes::ShapeRef.new(shape: RegionOptList, location_name: "Regions"))
    ListRegionsResponse.struct_class = Types::ListRegionsResponse

    PrimaryEmailMpaStatus.add_member(:session_arn, Shapes::ShapeRef.new(shape: MpaSessionArn, location_name: "SessionArn"))
    PrimaryEmailMpaStatus.add_member(:status, Shapes::ShapeRef.new(shape: PrimaryEmailMpaSessionStatus, location_name: "Status"))
    PrimaryEmailMpaStatus.struct_class = Types::PrimaryEmailMpaStatus

    PutAccountNameRequest.add_member(:account_name, Shapes::ShapeRef.new(shape: AccountName, required: true, location_name: "AccountName"))
    PutAccountNameRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    PutAccountNameRequest.struct_class = Types::PutAccountNameRequest

    PutAlternateContactRequest.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "Name"))
    PutAlternateContactRequest.add_member(:title, Shapes::ShapeRef.new(shape: Title, required: true, location_name: "Title"))
    PutAlternateContactRequest.add_member(:email_address, Shapes::ShapeRef.new(shape: EmailAddress, required: true, location_name: "EmailAddress"))
    PutAlternateContactRequest.add_member(:phone_number, Shapes::ShapeRef.new(shape: PhoneNumber, required: true, location_name: "PhoneNumber"))
    PutAlternateContactRequest.add_member(:alternate_contact_type, Shapes::ShapeRef.new(shape: AlternateContactType, required: true, location_name: "AlternateContactType"))
    PutAlternateContactRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    PutAlternateContactRequest.struct_class = Types::PutAlternateContactRequest

    PutContactInformationRequest.add_member(:contact_information, Shapes::ShapeRef.new(shape: ContactInformation, required: true, location_name: "ContactInformation"))
    PutContactInformationRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    PutContactInformationRequest.struct_class = Types::PutContactInformationRequest

    PutMpaConfigurationRequest.add_member(:mpa_approval_team_arn, Shapes::ShapeRef.new(shape: MpaApprovalTeamArn, required: true, location_name: "MpaApprovalTeamArn"))
    PutMpaConfigurationRequest.add_member(:protected_actions_version, Shapes::ShapeRef.new(shape: ProtectedActionsVersion, required: true, location_name: "ProtectedActionsVersion"))
    PutMpaConfigurationRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: String, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    PutMpaConfigurationRequest.add_member(:requester_comment, Shapes::ShapeRef.new(shape: RequesterComment, location_name: "RequesterComment"))
    PutMpaConfigurationRequest.struct_class = Types::PutMpaConfigurationRequest

    PutMpaConfigurationResponse.add_member(:current_team_session_arn, Shapes::ShapeRef.new(shape: MpaSessionArn, location_name: "CurrentTeamSessionArn"))
    PutMpaConfigurationResponse.add_member(:new_team_session_arn, Shapes::ShapeRef.new(shape: MpaSessionArn, location_name: "NewTeamSessionArn"))
    PutMpaConfigurationResponse.struct_class = Types::PutMpaConfigurationResponse

    Region.add_member(:region_name, Shapes::ShapeRef.new(shape: RegionName, location_name: "RegionName"))
    Region.add_member(:region_opt_status, Shapes::ShapeRef.new(shape: RegionOptStatus, location_name: "RegionOptStatus"))
    Region.struct_class = Types::Region

    RegionOptList.member = Shapes::ShapeRef.new(shape: Region)

    RegionOptStatusList.member = Shapes::ShapeRef.new(shape: RegionOptStatus)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:error_type, Shapes::ShapeRef.new(shape: String, location: "header", location_name: "x-amzn-ErrorType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ResourceUnavailableException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceUnavailableException.add_member(:error_type, Shapes::ShapeRef.new(shape: String, location: "header", location_name: "x-amzn-ErrorType"))
    ResourceUnavailableException.struct_class = Types::ResourceUnavailableException

    SendPhoneNumberVerificationRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    SendPhoneNumberVerificationRequest.struct_class = Types::SendPhoneNumberVerificationRequest

    SendPhoneNumberVerificationResponse.add_member(:status, Shapes::ShapeRef.new(shape: PhoneNumberVerificationStatus, location_name: "Status"))
    SendPhoneNumberVerificationResponse.struct_class = Types::SendPhoneNumberVerificationResponse

    StartPrimaryEmailUpdateRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    StartPrimaryEmailUpdateRequest.add_member(:primary_email, Shapes::ShapeRef.new(shape: PrimaryEmailAddress, required: true, location_name: "PrimaryEmail"))
    StartPrimaryEmailUpdateRequest.struct_class = Types::StartPrimaryEmailUpdateRequest

    StartPrimaryEmailUpdateResponse.add_member(:status, Shapes::ShapeRef.new(shape: PrimaryEmailUpdateStatus, location_name: "Status"))
    StartPrimaryEmailUpdateResponse.struct_class = Types::StartPrimaryEmailUpdateResponse

    TooManyRequestsException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    TooManyRequestsException.add_member(:error_type, Shapes::ShapeRef.new(shape: String, location: "header", location_name: "x-amzn-ErrorType"))
    TooManyRequestsException.struct_class = Types::TooManyRequestsException

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, location_name: "reason"))
    ValidationException.add_member(:field_list, Shapes::ShapeRef.new(shape: ValidationExceptionFieldList, location_name: "fieldList"))
    ValidationException.struct_class = Types::ValidationException

    ValidationExceptionField.add_member(:name, Shapes::ShapeRef.new(shape: String, required: true, location_name: "name"))
    ValidationExceptionField.add_member(:message, Shapes::ShapeRef.new(shape: SensitiveString, required: true, location_name: "message"))
    ValidationExceptionField.struct_class = Types::ValidationExceptionField

    ValidationExceptionFieldList.member = Shapes::ShapeRef.new(shape: ValidationExceptionField)

    VerifyPhoneNumberRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    VerifyPhoneNumberRequest.add_member(:otp, Shapes::ShapeRef.new(shape: Otp, required: true, location_name: "Otp"))
    VerifyPhoneNumberRequest.struct_class = Types::VerifyPhoneNumberRequest

    VerifyPhoneNumberResponse.add_member(:status, Shapes::ShapeRef.new(shape: PhoneNumberVerificationStatus, location_name: "Status"))
    VerifyPhoneNumberResponse.struct_class = Types::VerifyPhoneNumberResponse


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2021-02-01"

      api.metadata = {
        "apiVersion" => "2021-02-01",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "account",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS Account",
        "serviceId" => "Account",
        "signatureVersion" => "v4",
        "signingName" => "account",
        "uid" => "account-2021-02-01",
      }

      api.add_operation(:accept_primary_email_update, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AcceptPrimaryEmailUpdate"
        o.http_method = "POST"
        o.http_request_uri = "/acceptPrimaryEmailUpdate"
        o.input = Shapes::ShapeRef.new(shape: AcceptPrimaryEmailUpdateRequest)
        o.output = Shapes::ShapeRef.new(shape: AcceptPrimaryEmailUpdateResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_alternate_contact, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAlternateContact"
        o.http_method = "POST"
        o.http_request_uri = "/deleteAlternateContact"
        o.input = Shapes::ShapeRef.new(shape: DeleteAlternateContactRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_mpa_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteMpaConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/deleteMpaConfiguration"
        o.input = Shapes::ShapeRef.new(shape: DeleteMpaConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteMpaConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disable_region, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisableRegion"
        o.http_method = "POST"
        o.http_request_uri = "/disableRegion"
        o.input = Shapes::ShapeRef.new(shape: DisableRegionRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:enable_region, Seahorse::Model::Operation.new.tap do |o|
        o.name = "EnableRegion"
        o.http_method = "POST"
        o.http_request_uri = "/enableRegion"
        o.input = Shapes::ShapeRef.new(shape: EnableRegionRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_account_information, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAccountInformation"
        o.http_method = "POST"
        o.http_request_uri = "/getAccountInformation"
        o.input = Shapes::ShapeRef.new(shape: GetAccountInformationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAccountInformationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_alternate_contact, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetAlternateContact"
        o.http_method = "POST"
        o.http_request_uri = "/getAlternateContact"
        o.input = Shapes::ShapeRef.new(shape: GetAlternateContactRequest)
        o.output = Shapes::ShapeRef.new(shape: GetAlternateContactResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_contact_information, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetContactInformation"
        o.http_method = "POST"
        o.http_request_uri = "/getContactInformation"
        o.input = Shapes::ShapeRef.new(shape: GetContactInformationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetContactInformationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_gov_cloud_account_information, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetGovCloudAccountInformation"
        o.http_method = "POST"
        o.http_request_uri = "/getGovCloudAccountInformation"
        o.input = Shapes::ShapeRef.new(shape: GetGovCloudAccountInformationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetGovCloudAccountInformationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_mpa_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetMpaConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/getMpaConfiguration"
        o.input = Shapes::ShapeRef.new(shape: GetMpaConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetMpaConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_primary_email, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPrimaryEmail"
        o.http_method = "POST"
        o.http_request_uri = "/getPrimaryEmail"
        o.input = Shapes::ShapeRef.new(shape: GetPrimaryEmailRequest)
        o.output = Shapes::ShapeRef.new(shape: GetPrimaryEmailResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_primary_email_update_status, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetPrimaryEmailUpdateStatus"
        o.http_method = "POST"
        o.http_request_uri = "/getPrimaryEmailUpdateStatus"
        o.input = Shapes::ShapeRef.new(shape: GetPrimaryEmailUpdateStatusRequest)
        o.output = Shapes::ShapeRef.new(shape: GetPrimaryEmailUpdateStatusResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_region_opt_status, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetRegionOptStatus"
        o.http_method = "POST"
        o.http_request_uri = "/getRegionOptStatus"
        o.input = Shapes::ShapeRef.new(shape: GetRegionOptStatusRequest)
        o.output = Shapes::ShapeRef.new(shape: GetRegionOptStatusResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:list_regions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListRegions"
        o.http_method = "POST"
        o.http_request_uri = "/listRegions"
        o.input = Shapes::ShapeRef.new(shape: ListRegionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListRegionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:put_account_name, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutAccountName"
        o.http_method = "POST"
        o.http_request_uri = "/putAccountName"
        o.input = Shapes::ShapeRef.new(shape: PutAccountNameRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_alternate_contact, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutAlternateContact"
        o.http_method = "POST"
        o.http_request_uri = "/putAlternateContact"
        o.input = Shapes::ShapeRef.new(shape: PutAlternateContactRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_contact_information, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutContactInformation"
        o.http_method = "POST"
        o.http_request_uri = "/putContactInformation"
        o.input = Shapes::ShapeRef.new(shape: PutContactInformationRequest)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_mpa_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutMpaConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/putMpaConfiguration"
        o.input = Shapes::ShapeRef.new(shape: PutMpaConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: PutMpaConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:send_phone_number_verification, Seahorse::Model::Operation.new.tap do |o|
        o.name = "SendPhoneNumberVerification"
        o.http_method = "POST"
        o.http_request_uri = "/sendPhoneNumberVerification"
        o.input = Shapes::ShapeRef.new(shape: SendPhoneNumberVerificationRequest)
        o.output = Shapes::ShapeRef.new(shape: SendPhoneNumberVerificationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_primary_email_update, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartPrimaryEmailUpdate"
        o.http_method = "POST"
        o.http_request_uri = "/startPrimaryEmailUpdate"
        o.input = Shapes::ShapeRef.new(shape: StartPrimaryEmailUpdateRequest)
        o.output = Shapes::ShapeRef.new(shape: StartPrimaryEmailUpdateResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:verify_phone_number, Seahorse::Model::Operation.new.tap do |o|
        o.name = "VerifyPhoneNumber"
        o.http_method = "POST"
        o.http_request_uri = "/verifyPhoneNumber"
        o.input = Shapes::ShapeRef.new(shape: VerifyPhoneNumberRequest)
        o.output = Shapes::ShapeRef.new(shape: VerifyPhoneNumberResponse)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)
    end

  end
end
