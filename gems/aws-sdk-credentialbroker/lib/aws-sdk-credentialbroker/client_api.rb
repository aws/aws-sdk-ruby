# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::CredentialBroker
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessDeniedReason = Shapes::StringShape.new(name: 'AccessDeniedReason')
    AccessToken = Shapes::StringShape.new(name: 'AccessToken')
    ApiKey = Shapes::StringShape.new(name: 'ApiKey')
    AudienceValue = Shapes::StringShape.new(name: 'AudienceValue')
    Audiences = Shapes::ListShape.new(name: 'Audiences')
    AuthorizationUrl = Shapes::StringShape.new(name: 'AuthorizationUrl')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    CompleteOAuthSessionBindingRequest = Shapes::StructureShape.new(name: 'CompleteOAuthSessionBindingRequest')
    CompleteOAuthSessionBindingResponse = Shapes::StructureShape.new(name: 'CompleteOAuthSessionBindingResponse')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConflictExceptionReason = Shapes::StringShape.new(name: 'ConflictExceptionReason')
    CredentialProviderArn = Shapes::StringShape.new(name: 'CredentialProviderArn')
    CustomParameterKey = Shapes::StringShape.new(name: 'CustomParameterKey')
    CustomParameterValue = Shapes::StringShape.new(name: 'CustomParameterValue')
    CustomParameters = Shapes::MapShape.new(name: 'CustomParameters')
    CustomState = Shapes::StringShape.new(name: 'CustomState')
    GetApiKeyRequest = Shapes::StructureShape.new(name: 'GetApiKeyRequest')
    GetApiKeyResponse = Shapes::StructureShape.new(name: 'GetApiKeyResponse')
    GetOAuthTokenRequest = Shapes::StructureShape.new(name: 'GetOAuthTokenRequest')
    GetOAuthTokenResponse = Shapes::StructureShape.new(name: 'GetOAuthTokenResponse')
    GrantType = Shapes::StringShape.new(name: 'GrantType')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceValue = Shapes::StringShape.new(name: 'ResourceValue')
    Resources = Shapes::ListShape.new(name: 'Resources')
    ScopeValue = Shapes::StringShape.new(name: 'ScopeValue')
    Scopes = Shapes::ListShape.new(name: 'Scopes')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    ServiceUnavailableException = Shapes::StructureShape.new(name: 'ServiceUnavailableException')
    SessionBindingUrl = Shapes::StringShape.new(name: 'SessionBindingUrl')
    SessionStatus = Shapes::StringShape.new(name: 'SessionStatus')
    SessionUri = Shapes::StringShape.new(name: 'SessionUri')
    StartOAuthSessionRequest = Shapes::StructureShape.new(name: 'StartOAuthSessionRequest')
    StartOAuthSessionResponse = Shapes::StructureShape.new(name: 'StartOAuthSessionResponse')
    String = Shapes::StringShape.new(name: 'String')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.add_member(:reason, Shapes::ShapeRef.new(shape: AccessDeniedReason, location_name: "reason"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    Audiences.member = Shapes::ShapeRef.new(shape: AudienceValue)

    CompleteOAuthSessionBindingRequest.add_member(:session_uri, Shapes::ShapeRef.new(shape: SessionUri, required: true, location_name: "sessionUri"))
    CompleteOAuthSessionBindingRequest.struct_class = Types::CompleteOAuthSessionBindingRequest

    CompleteOAuthSessionBindingResponse.add_member(:session_uri, Shapes::ShapeRef.new(shape: SessionUri, required: true, location_name: "sessionUri"))
    CompleteOAuthSessionBindingResponse.struct_class = Types::CompleteOAuthSessionBindingResponse

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ConflictException.add_member(:reason, Shapes::ShapeRef.new(shape: ConflictExceptionReason, required: true, location_name: "reason"))
    ConflictException.struct_class = Types::ConflictException

    CustomParameters.key = Shapes::ShapeRef.new(shape: CustomParameterKey)
    CustomParameters.value = Shapes::ShapeRef.new(shape: CustomParameterValue)

    GetApiKeyRequest.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    GetApiKeyRequest.struct_class = Types::GetApiKeyRequest

    GetApiKeyResponse.add_member(:api_key, Shapes::ShapeRef.new(shape: ApiKey, required: true, location_name: "apiKey"))
    GetApiKeyResponse.struct_class = Types::GetApiKeyResponse

    GetOAuthTokenRequest.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    GetOAuthTokenRequest.add_member(:grant_type, Shapes::ShapeRef.new(shape: GrantType, required: true, location_name: "grantType"))
    GetOAuthTokenRequest.add_member(:scopes, Shapes::ShapeRef.new(shape: Scopes, location_name: "scopes"))
    GetOAuthTokenRequest.add_member(:resources, Shapes::ShapeRef.new(shape: Resources, location_name: "resources"))
    GetOAuthTokenRequest.add_member(:audiences, Shapes::ShapeRef.new(shape: Audiences, location_name: "audiences"))
    GetOAuthTokenRequest.add_member(:custom_parameters, Shapes::ShapeRef.new(shape: CustomParameters, location_name: "customParameters"))
    GetOAuthTokenRequest.add_member(:force_authentication, Shapes::ShapeRef.new(shape: Boolean, location_name: "forceAuthentication"))
    GetOAuthTokenRequest.add_member(:session_uri, Shapes::ShapeRef.new(shape: SessionUri, location_name: "sessionUri"))
    GetOAuthTokenRequest.struct_class = Types::GetOAuthTokenRequest

    GetOAuthTokenResponse.add_member(:access_token, Shapes::ShapeRef.new(shape: AccessToken, location_name: "accessToken"))
    GetOAuthTokenResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    GetOAuthTokenResponse.add_member(:session_status, Shapes::ShapeRef.new(shape: SessionStatus, location_name: "sessionStatus"))
    GetOAuthTokenResponse.struct_class = Types::GetOAuthTokenResponse

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    Resources.member = Shapes::ShapeRef.new(shape: ResourceValue)

    Scopes.member = Shapes::ShapeRef.new(shape: ScopeValue)

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    ServiceUnavailableException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceUnavailableException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ServiceUnavailableException.struct_class = Types::ServiceUnavailableException

    StartOAuthSessionRequest.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    StartOAuthSessionRequest.add_member(:scopes, Shapes::ShapeRef.new(shape: Scopes, location_name: "scopes"))
    StartOAuthSessionRequest.add_member(:session_binding_url, Shapes::ShapeRef.new(shape: SessionBindingUrl, required: true, location_name: "sessionBindingUrl"))
    StartOAuthSessionRequest.add_member(:resources, Shapes::ShapeRef.new(shape: Resources, location_name: "resources"))
    StartOAuthSessionRequest.add_member(:audiences, Shapes::ShapeRef.new(shape: Audiences, location_name: "audiences"))
    StartOAuthSessionRequest.add_member(:custom_parameters, Shapes::ShapeRef.new(shape: CustomParameters, location_name: "customParameters"))
    StartOAuthSessionRequest.add_member(:custom_state, Shapes::ShapeRef.new(shape: CustomState, location_name: "customState"))
    StartOAuthSessionRequest.struct_class = Types::StartOAuthSessionRequest

    StartOAuthSessionResponse.add_member(:authorization_url, Shapes::ShapeRef.new(shape: AuthorizationUrl, location_name: "authorizationUrl"))
    StartOAuthSessionResponse.add_member(:session_uri, Shapes::ShapeRef.new(shape: SessionUri, location_name: "sessionUri"))
    StartOAuthSessionResponse.add_member(:session_status, Shapes::ShapeRef.new(shape: SessionStatus, location_name: "sessionStatus"))
    StartOAuthSessionResponse.add_member(:access_token, Shapes::ShapeRef.new(shape: AccessToken, location_name: "accessToken"))
    StartOAuthSessionResponse.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "expiresAt"))
    StartOAuthSessionResponse.struct_class = Types::StartOAuthSessionResponse

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ThrottlingException.struct_class = Types::ThrottlingException

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, required: true, location_name: "reason"))
    ValidationException.struct_class = Types::ValidationException


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-07-01"

      api.metadata = {
        "apiVersion" => "2026-07-01",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "credentialbroker",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS IAM CredentialBroker",
        "serviceId" => "CredentialBroker",
        "signatureVersion" => "v4",
        "signingName" => "credentialbroker",
        "uid" => "credentialbroker-2026-07-01",
      }

      api.add_operation(:complete_o_auth_session_binding, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CompleteOAuthSessionBinding"
        o.http_method = "POST"
        o.http_request_uri = "/CompleteOAuthSessionBinding"
        o.input = Shapes::ShapeRef.new(shape: CompleteOAuthSessionBindingRequest)
        o.output = Shapes::ShapeRef.new(shape: CompleteOAuthSessionBindingResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_api_key, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetApiKey"
        o.http_method = "POST"
        o.http_request_uri = "/GetApiKey"
        o.input = Shapes::ShapeRef.new(shape: GetApiKeyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetApiKeyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_o_auth_token, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetOAuthToken"
        o.http_method = "POST"
        o.http_request_uri = "/oauth2/token"
        o.input = Shapes::ShapeRef.new(shape: GetOAuthTokenRequest)
        o.output = Shapes::ShapeRef.new(shape: GetOAuthTokenResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:start_o_auth_session, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartOAuthSession"
        o.http_method = "POST"
        o.http_request_uri = "/StartOAuthSession"
        o.input = Shapes::ShapeRef.new(shape: StartOAuthSessionRequest)
        o.output = Shapes::ShapeRef.new(shape: StartOAuthSessionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)
    end

  end
end
