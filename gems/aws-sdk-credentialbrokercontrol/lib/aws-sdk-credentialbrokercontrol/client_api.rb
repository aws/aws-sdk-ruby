# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::CredentialBrokerControl
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessDeniedReason = Shapes::StringShape.new(name: 'AccessDeniedReason')
    ActorTokenContent = Shapes::StringShape.new(name: 'ActorTokenContent')
    AllowedGrantTypes = Shapes::ListShape.new(name: 'AllowedGrantTypes')
    AllowedSessionBindingUrls = Shapes::ListShape.new(name: 'AllowedSessionBindingUrls')
    ApiKey = Shapes::StringShape.new(name: 'ApiKey')
    ApiKeyCredentialProviderConfigurationInput = Shapes::StructureShape.new(name: 'ApiKeyCredentialProviderConfigurationInput')
    ApiKeyCredentialProviderConfigurationOutput = Shapes::StructureShape.new(name: 'ApiKeyCredentialProviderConfigurationOutput')
    ApiKeySecretInput = Shapes::UnionShape.new(name: 'ApiKeySecretInput')
    ApiKeySecretOutput = Shapes::StructureShape.new(name: 'ApiKeySecretOutput')
    AtlassianOAuthConfigurationInput = Shapes::StructureShape.new(name: 'AtlassianOAuthConfigurationInput')
    AtlassianOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'AtlassianOAuthConfigurationOutput')
    AuthorizationServerMetadata = Shapes::StructureShape.new(name: 'AuthorizationServerMetadata')
    AuthorizationServerUrl = Shapes::StringShape.new(name: 'AuthorizationServerUrl')
    CallbackUrl = Shapes::StringShape.new(name: 'CallbackUrl')
    CallbackUrls = Shapes::ListShape.new(name: 'CallbackUrls')
    ClientAuthenticationConfigurationInput = Shapes::StructureShape.new(name: 'ClientAuthenticationConfigurationInput')
    ClientAuthenticationConfigurationOutput = Shapes::StructureShape.new(name: 'ClientAuthenticationConfigurationOutput')
    ClientAuthenticationMethod = Shapes::StringShape.new(name: 'ClientAuthenticationMethod')
    ClientId = Shapes::StringShape.new(name: 'ClientId')
    ClientSecret = Shapes::StringShape.new(name: 'ClientSecret')
    ClientSecretInput = Shapes::UnionShape.new(name: 'ClientSecretInput')
    ClientSecretSource = Shapes::StringShape.new(name: 'ClientSecretSource')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    CognitoOAuthConfigurationInput = Shapes::StructureShape.new(name: 'CognitoOAuthConfigurationInput')
    CognitoOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'CognitoOAuthConfigurationOutput')
    CognitoRegion = Shapes::StringShape.new(name: 'CognitoRegion')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConflictExceptionReason = Shapes::StringShape.new(name: 'ConflictExceptionReason')
    CreateCredentialProviderPoolRequest = Shapes::StructureShape.new(name: 'CreateCredentialProviderPoolRequest')
    CreateCredentialProviderPoolResponse = Shapes::StructureShape.new(name: 'CreateCredentialProviderPoolResponse')
    CreateCredentialProviderRequest = Shapes::StructureShape.new(name: 'CreateCredentialProviderRequest')
    CreateCredentialProviderResponse = Shapes::StructureShape.new(name: 'CreateCredentialProviderResponse')
    CredentialBrokerSelfSubjectTokenSource = Shapes::StructureShape.new(name: 'CredentialBrokerSelfSubjectTokenSource')
    CredentialProviderArn = Shapes::StringShape.new(name: 'CredentialProviderArn')
    CredentialProviderConfigurationInput = Shapes::UnionShape.new(name: 'CredentialProviderConfigurationInput')
    CredentialProviderConfigurationOutput = Shapes::UnionShape.new(name: 'CredentialProviderConfigurationOutput')
    CredentialProviderId = Shapes::StringShape.new(name: 'CredentialProviderId')
    CredentialProviderIdentifier = Shapes::StringShape.new(name: 'CredentialProviderIdentifier')
    CredentialProviderPoolArn = Shapes::StringShape.new(name: 'CredentialProviderPoolArn')
    CredentialProviderPoolId = Shapes::StringShape.new(name: 'CredentialProviderPoolId')
    CredentialProviderPoolIdentifier = Shapes::StringShape.new(name: 'CredentialProviderPoolIdentifier')
    CredentialProviderPoolSummaries = Shapes::ListShape.new(name: 'CredentialProviderPoolSummaries')
    CredentialProviderPoolSummary = Shapes::StructureShape.new(name: 'CredentialProviderPoolSummary')
    CredentialProviderSummaries = Shapes::ListShape.new(name: 'CredentialProviderSummaries')
    CredentialProviderSummary = Shapes::StructureShape.new(name: 'CredentialProviderSummary')
    CustomOAuthConfigurationInput = Shapes::StructureShape.new(name: 'CustomOAuthConfigurationInput')
    CustomOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'CustomOAuthConfigurationOutput')
    CustomerManagedEncryption = Shapes::StructureShape.new(name: 'CustomerManagedEncryption')
    DeleteCredentialProviderPoolRequest = Shapes::StructureShape.new(name: 'DeleteCredentialProviderPoolRequest')
    DeleteCredentialProviderPoolResponse = Shapes::StructureShape.new(name: 'DeleteCredentialProviderPoolResponse')
    DeleteCredentialProviderRequest = Shapes::StructureShape.new(name: 'DeleteCredentialProviderRequest')
    DeleteCredentialProviderResponse = Shapes::StructureShape.new(name: 'DeleteCredentialProviderResponse')
    DiscoveryUrl = Shapes::StringShape.new(name: 'DiscoveryUrl')
    EncryptionConfiguration = Shapes::UnionShape.new(name: 'EncryptionConfiguration')
    EncryptionSource = Shapes::StringShape.new(name: 'EncryptionSource')
    GetCredentialProviderPoolRequest = Shapes::StructureShape.new(name: 'GetCredentialProviderPoolRequest')
    GetCredentialProviderPoolResponse = Shapes::StructureShape.new(name: 'GetCredentialProviderPoolResponse')
    GetCredentialProviderRequest = Shapes::StructureShape.new(name: 'GetCredentialProviderRequest')
    GetCredentialProviderResponse = Shapes::StructureShape.new(name: 'GetCredentialProviderResponse')
    GithubOAuthConfigurationInput = Shapes::StructureShape.new(name: 'GithubOAuthConfigurationInput')
    GithubOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'GithubOAuthConfigurationOutput')
    GoogleOAuthConfigurationInput = Shapes::StructureShape.new(name: 'GoogleOAuthConfigurationInput')
    GoogleOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'GoogleOAuthConfigurationOutput')
    GrantType = Shapes::StringShape.new(name: 'GrantType')
    IdcInstanceArn = Shapes::StringShape.new(name: 'IdcInstanceArn')
    IdentityCenterApplicationArn = Shapes::StringShape.new(name: 'IdentityCenterApplicationArn')
    IdentityCenterConfiguration = Shapes::StructureShape.new(name: 'IdentityCenterConfiguration')
    IdentityCenterUpdate = Shapes::UnionShape.new(name: 'IdentityCenterUpdate')
    InstanceUrl = Shapes::StringShape.new(name: 'InstanceUrl')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    KmsKeyIdentifier = Shapes::StringShape.new(name: 'KmsKeyIdentifier')
    LinkedinOAuthConfigurationInput = Shapes::StructureShape.new(name: 'LinkedinOAuthConfigurationInput')
    LinkedinOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'LinkedinOAuthConfigurationOutput')
    ListCredentialProviderPoolsRequest = Shapes::StructureShape.new(name: 'ListCredentialProviderPoolsRequest')
    ListCredentialProviderPoolsRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListCredentialProviderPoolsRequestMaxResultsInteger')
    ListCredentialProviderPoolsResponse = Shapes::StructureShape.new(name: 'ListCredentialProviderPoolsResponse')
    ListCredentialProvidersRequest = Shapes::StructureShape.new(name: 'ListCredentialProvidersRequest')
    ListCredentialProvidersRequestMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListCredentialProvidersRequestMaxResultsInteger')
    ListCredentialProvidersResponse = Shapes::StructureShape.new(name: 'ListCredentialProvidersResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    MicrosoftOAuthConfigurationInput = Shapes::StructureShape.new(name: 'MicrosoftOAuthConfigurationInput')
    MicrosoftOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'MicrosoftOAuthConfigurationOutput')
    NameFilter = Shapes::StringShape.new(name: 'NameFilter')
    OAuthCredentialProviderConfigurationInput = Shapes::StructureShape.new(name: 'OAuthCredentialProviderConfigurationInput')
    OAuthCredentialProviderConfigurationOutput = Shapes::StructureShape.new(name: 'OAuthCredentialProviderConfigurationOutput')
    OAuthDiscovery = Shapes::UnionShape.new(name: 'OAuthDiscovery')
    OAuthVendorConfigurationInput = Shapes::UnionShape.new(name: 'OAuthVendorConfigurationInput')
    OAuthVendorConfigurationOutput = Shapes::UnionShape.new(name: 'OAuthVendorConfigurationOutput')
    OktaDomain = Shapes::StringShape.new(name: 'OktaDomain')
    OktaOAuthConfigurationInput = Shapes::StructureShape.new(name: 'OktaOAuthConfigurationInput')
    OktaOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'OktaOAuthConfigurationOutput')
    OnBehalfOfTokenExchangeConfigurationInput = Shapes::StructureShape.new(name: 'OnBehalfOfTokenExchangeConfigurationInput')
    OnBehalfOfTokenExchangeConfigurationOutput = Shapes::StructureShape.new(name: 'OnBehalfOfTokenExchangeConfigurationOutput')
    PaginationToken = Shapes::StringShape.new(name: 'PaginationToken')
    PoolName = Shapes::StringShape.new(name: 'PoolName')
    ProviderEncryptionConfiguration = Shapes::UnionShape.new(name: 'ProviderEncryptionConfiguration')
    ProviderName = Shapes::StringShape.new(name: 'ProviderName')
    ProviderStatus = Shapes::StringShape.new(name: 'ProviderStatus')
    ProviderType = Shapes::StringShape.new(name: 'ProviderType')
    ProviderTypeFilter = Shapes::ListShape.new(name: 'ProviderTypeFilter')
    ResourceArn = Shapes::StringShape.new(name: 'ResourceArn')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    SalesforceOAuthConfigurationInput = Shapes::StructureShape.new(name: 'SalesforceOAuthConfigurationInput')
    SalesforceOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'SalesforceOAuthConfigurationOutput')
    ScopeList = Shapes::ListShape.new(name: 'ScopeList')
    ScopeType = Shapes::StringShape.new(name: 'ScopeType')
    SecretArn = Shapes::StringShape.new(name: 'SecretArn')
    SecretId = Shapes::StringShape.new(name: 'SecretId')
    SecretJsonKey = Shapes::StringShape.new(name: 'SecretJsonKey')
    SecretReference = Shapes::StructureShape.new(name: 'SecretReference')
    SecretSource = Shapes::StringShape.new(name: 'SecretSource')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    SessionBindingUrl = Shapes::StringShape.new(name: 'SessionBindingUrl')
    SlackOAuthConfigurationInput = Shapes::StructureShape.new(name: 'SlackOAuthConfigurationInput')
    SlackOAuthConfigurationOutput = Shapes::StructureShape.new(name: 'SlackOAuthConfigurationOutput')
    Status = Shapes::StringShape.new(name: 'Status')
    StatusReason = Shapes::StringShape.new(name: 'StatusReason')
    String = Shapes::StringShape.new(name: 'String')
    SubjectTokenSourceConfiguration = Shapes::UnionShape.new(name: 'SubjectTokenSourceConfiguration')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagResourceRequestTagsMap = Shapes::MapShape.new(name: 'TagResourceRequestTagsMap')
    TagResourceResponse = Shapes::StructureShape.new(name: 'TagResourceResponse')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    TenantId = Shapes::StringShape.new(name: 'TenantId')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    TokenExchangeActorConfigurationInput = Shapes::StructureShape.new(name: 'TokenExchangeActorConfigurationInput')
    TokenExchangeActorConfigurationOutput = Shapes::StructureShape.new(name: 'TokenExchangeActorConfigurationOutput')
    TokenExchangeRequesterConfigurationInput = Shapes::UnionShape.new(name: 'TokenExchangeRequesterConfigurationInput')
    TokenExchangeRequesterConfigurationOutput = Shapes::UnionShape.new(name: 'TokenExchangeRequesterConfigurationOutput')
    Unit = Shapes::StructureShape.new(name: 'Unit')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UntagResourceResponse = Shapes::StructureShape.new(name: 'UntagResourceResponse')
    UpdateCredentialProviderPoolRequest = Shapes::StructureShape.new(name: 'UpdateCredentialProviderPoolRequest')
    UpdateCredentialProviderPoolResponse = Shapes::StructureShape.new(name: 'UpdateCredentialProviderPoolResponse')
    UpdateCredentialProviderRequest = Shapes::StructureShape.new(name: 'UpdateCredentialProviderRequest')
    UpdateCredentialProviderResponse = Shapes::StructureShape.new(name: 'UpdateCredentialProviderResponse')
    UserPoolId = Shapes::StringShape.new(name: 'UserPoolId')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.add_member(:reason, Shapes::ShapeRef.new(shape: AccessDeniedReason, location_name: "reason"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AllowedGrantTypes.member = Shapes::ShapeRef.new(shape: GrantType)

    AllowedSessionBindingUrls.member = Shapes::ShapeRef.new(shape: SessionBindingUrl)

    ApiKeyCredentialProviderConfigurationInput.add_member(:api_key_secret_input, Shapes::ShapeRef.new(shape: ApiKeySecretInput, location_name: "apiKeySecretInput"))
    ApiKeyCredentialProviderConfigurationInput.struct_class = Types::ApiKeyCredentialProviderConfigurationInput

    ApiKeyCredentialProviderConfigurationOutput.add_member(:api_key_secret_output, Shapes::ShapeRef.new(shape: ApiKeySecretOutput, location_name: "apiKeySecretOutput"))
    ApiKeyCredentialProviderConfigurationOutput.struct_class = Types::ApiKeyCredentialProviderConfigurationOutput

    ApiKeySecretInput.add_member(:api_key, Shapes::ShapeRef.new(shape: ApiKey, location_name: "apiKey"))
    ApiKeySecretInput.add_member(:api_key_secret_reference, Shapes::ShapeRef.new(shape: SecretReference, location_name: "apiKeySecretReference"))
    ApiKeySecretInput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ApiKeySecretInput.add_member_subclass(:api_key, Types::ApiKeySecretInput::ApiKey)
    ApiKeySecretInput.add_member_subclass(:api_key_secret_reference, Types::ApiKeySecretInput::ApiKeySecretReference)
    ApiKeySecretInput.add_member_subclass(:unknown, Types::ApiKeySecretInput::Unknown)
    ApiKeySecretInput.struct_class = Types::ApiKeySecretInput

    ApiKeySecretOutput.add_member(:api_key_secret_arn, Shapes::ShapeRef.new(shape: SecretArn, required: true, location_name: "apiKeySecretArn"))
    ApiKeySecretOutput.add_member(:api_key_secret_source, Shapes::ShapeRef.new(shape: SecretSource, required: true, location_name: "apiKeySecretSource"))
    ApiKeySecretOutput.add_member(:api_key_secret_json_key, Shapes::ShapeRef.new(shape: SecretJsonKey, location_name: "apiKeySecretJsonKey"))
    ApiKeySecretOutput.struct_class = Types::ApiKeySecretOutput

    AtlassianOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    AtlassianOAuthConfigurationInput.struct_class = Types::AtlassianOAuthConfigurationInput

    AtlassianOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    AtlassianOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    AtlassianOAuthConfigurationOutput.struct_class = Types::AtlassianOAuthConfigurationOutput

    AuthorizationServerMetadata.add_member(:issuer, Shapes::ShapeRef.new(shape: AuthorizationServerUrl, required: true, location_name: "issuer"))
    AuthorizationServerMetadata.add_member(:token_endpoint, Shapes::ShapeRef.new(shape: AuthorizationServerUrl, required: true, location_name: "tokenEndpoint"))
    AuthorizationServerMetadata.add_member(:authorization_endpoint, Shapes::ShapeRef.new(shape: AuthorizationServerUrl, location_name: "authorizationEndpoint"))
    AuthorizationServerMetadata.struct_class = Types::AuthorizationServerMetadata

    CallbackUrls.member = Shapes::ShapeRef.new(shape: CallbackUrl)

    ClientAuthenticationConfigurationInput.add_member(:client_authentication_method, Shapes::ShapeRef.new(shape: ClientAuthenticationMethod, location_name: "clientAuthenticationMethod"))
    ClientAuthenticationConfigurationInput.add_member(:client_id, Shapes::ShapeRef.new(shape: ClientId, required: true, location_name: "clientId"))
    ClientAuthenticationConfigurationInput.add_member(:client_secret, Shapes::ShapeRef.new(shape: ClientSecretInput, location_name: "clientSecret"))
    ClientAuthenticationConfigurationInput.struct_class = Types::ClientAuthenticationConfigurationInput

    ClientAuthenticationConfigurationOutput.add_member(:client_authentication_method, Shapes::ShapeRef.new(shape: ClientAuthenticationMethod, location_name: "clientAuthenticationMethod"))
    ClientAuthenticationConfigurationOutput.add_member(:client_id, Shapes::ShapeRef.new(shape: ClientId, location_name: "clientId"))
    ClientAuthenticationConfigurationOutput.add_member(:client_secret_arn, Shapes::ShapeRef.new(shape: SecretArn, location_name: "clientSecretArn"))
    ClientAuthenticationConfigurationOutput.add_member(:client_secret_json_key, Shapes::ShapeRef.new(shape: SecretJsonKey, location_name: "clientSecretJsonKey"))
    ClientAuthenticationConfigurationOutput.add_member(:client_secret_source, Shapes::ShapeRef.new(shape: ClientSecretSource, location_name: "clientSecretSource"))
    ClientAuthenticationConfigurationOutput.struct_class = Types::ClientAuthenticationConfigurationOutput

    ClientSecretInput.add_member(:client_secret, Shapes::ShapeRef.new(shape: ClientSecret, location_name: "clientSecret"))
    ClientSecretInput.add_member(:client_secret_reference, Shapes::ShapeRef.new(shape: SecretReference, location_name: "clientSecretReference"))
    ClientSecretInput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ClientSecretInput.add_member_subclass(:client_secret, Types::ClientSecretInput::ClientSecret)
    ClientSecretInput.add_member_subclass(:client_secret_reference, Types::ClientSecretInput::ClientSecretReference)
    ClientSecretInput.add_member_subclass(:unknown, Types::ClientSecretInput::Unknown)
    ClientSecretInput.struct_class = Types::ClientSecretInput

    CognitoOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    CognitoOAuthConfigurationInput.add_member(:user_pool_id, Shapes::ShapeRef.new(shape: UserPoolId, required: true, location_name: "userPoolId"))
    CognitoOAuthConfigurationInput.add_member(:cognito_region, Shapes::ShapeRef.new(shape: CognitoRegion, location_name: "cognitoRegion"))
    CognitoOAuthConfigurationInput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationInput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    CognitoOAuthConfigurationInput.struct_class = Types::CognitoOAuthConfigurationInput

    CognitoOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    CognitoOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    CognitoOAuthConfigurationOutput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationOutput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    CognitoOAuthConfigurationOutput.struct_class = Types::CognitoOAuthConfigurationOutput

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ConflictException.add_member(:reason, Shapes::ShapeRef.new(shape: ConflictExceptionReason, required: true, location_name: "reason"))
    ConflictException.struct_class = Types::ConflictException

    CreateCredentialProviderPoolRequest.add_member(:name, Shapes::ShapeRef.new(shape: PoolName, required: true, location_name: "name"))
    CreateCredentialProviderPoolRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateCredentialProviderPoolRequest.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    CreateCredentialProviderPoolRequest.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: IdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    CreateCredentialProviderPoolRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateCredentialProviderPoolRequest.struct_class = Types::CreateCredentialProviderPoolRequest

    CreateCredentialProviderPoolResponse.add_member(:credential_provider_pool_arn, Shapes::ShapeRef.new(shape: CredentialProviderPoolArn, required: true, location_name: "credentialProviderPoolArn"))
    CreateCredentialProviderPoolResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    CreateCredentialProviderPoolResponse.add_member(:name, Shapes::ShapeRef.new(shape: PoolName, required: true, location_name: "name"))
    CreateCredentialProviderPoolResponse.add_member(:status, Shapes::ShapeRef.new(shape: Status, required: true, location_name: "status"))
    CreateCredentialProviderPoolResponse.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    CreateCredentialProviderPoolResponse.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: IdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    CreateCredentialProviderPoolResponse.add_member(:identity_center_application_arn, Shapes::ShapeRef.new(shape: IdentityCenterApplicationArn, location_name: "identityCenterApplicationArn"))
    CreateCredentialProviderPoolResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    CreateCredentialProviderPoolResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    CreateCredentialProviderPoolResponse.struct_class = Types::CreateCredentialProviderPoolResponse

    CreateCredentialProviderRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    CreateCredentialProviderRequest.add_member(:name, Shapes::ShapeRef.new(shape: ProviderName, required: true, location_name: "name"))
    CreateCredentialProviderRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateCredentialProviderRequest.add_member(:provider_configuration_input, Shapes::ShapeRef.new(shape: CredentialProviderConfigurationInput, required: true, location_name: "providerConfigurationInput"))
    CreateCredentialProviderRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateCredentialProviderRequest.struct_class = Types::CreateCredentialProviderRequest

    CreateCredentialProviderResponse.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    CreateCredentialProviderResponse.add_member(:credential_provider_id, Shapes::ShapeRef.new(shape: CredentialProviderId, required: true, location_name: "credentialProviderId"))
    CreateCredentialProviderResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    CreateCredentialProviderResponse.add_member(:name, Shapes::ShapeRef.new(shape: ProviderName, required: true, location_name: "name"))
    CreateCredentialProviderResponse.add_member(:provider_type, Shapes::ShapeRef.new(shape: ProviderType, required: true, location_name: "providerType"))
    CreateCredentialProviderResponse.add_member(:status, Shapes::ShapeRef.new(shape: ProviderStatus, required: true, location_name: "status"))
    CreateCredentialProviderResponse.add_member(:provider_configuration, Shapes::ShapeRef.new(shape: CredentialProviderConfigurationOutput, location_name: "providerConfiguration"))
    CreateCredentialProviderResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    CreateCredentialProviderResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    CreateCredentialProviderResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    CreateCredentialProviderResponse.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateCredentialProviderResponse.struct_class = Types::CreateCredentialProviderResponse

    CredentialBrokerSelfSubjectTokenSource.struct_class = Types::CredentialBrokerSelfSubjectTokenSource

    CredentialProviderConfigurationInput.add_member(:oauth_configuration, Shapes::ShapeRef.new(shape: OAuthCredentialProviderConfigurationInput, location_name: "oauthConfiguration"))
    CredentialProviderConfigurationInput.add_member(:api_key_configuration, Shapes::ShapeRef.new(shape: ApiKeyCredentialProviderConfigurationInput, location_name: "apiKeyConfiguration"))
    CredentialProviderConfigurationInput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CredentialProviderConfigurationInput.add_member_subclass(:oauth_configuration, Types::CredentialProviderConfigurationInput::OauthConfiguration)
    CredentialProviderConfigurationInput.add_member_subclass(:api_key_configuration, Types::CredentialProviderConfigurationInput::ApiKeyConfiguration)
    CredentialProviderConfigurationInput.add_member_subclass(:unknown, Types::CredentialProviderConfigurationInput::Unknown)
    CredentialProviderConfigurationInput.struct_class = Types::CredentialProviderConfigurationInput

    CredentialProviderConfigurationOutput.add_member(:oauth_configuration, Shapes::ShapeRef.new(shape: OAuthCredentialProviderConfigurationOutput, location_name: "oauthConfiguration"))
    CredentialProviderConfigurationOutput.add_member(:api_key_configuration, Shapes::ShapeRef.new(shape: ApiKeyCredentialProviderConfigurationOutput, location_name: "apiKeyConfiguration"))
    CredentialProviderConfigurationOutput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CredentialProviderConfigurationOutput.add_member_subclass(:oauth_configuration, Types::CredentialProviderConfigurationOutput::OauthConfiguration)
    CredentialProviderConfigurationOutput.add_member_subclass(:api_key_configuration, Types::CredentialProviderConfigurationOutput::ApiKeyConfiguration)
    CredentialProviderConfigurationOutput.add_member_subclass(:unknown, Types::CredentialProviderConfigurationOutput::Unknown)
    CredentialProviderConfigurationOutput.struct_class = Types::CredentialProviderConfigurationOutput

    CredentialProviderPoolSummaries.member = Shapes::ShapeRef.new(shape: CredentialProviderPoolSummary)

    CredentialProviderPoolSummary.add_member(:credential_provider_pool_arn, Shapes::ShapeRef.new(shape: CredentialProviderPoolArn, required: true, location_name: "credentialProviderPoolArn"))
    CredentialProviderPoolSummary.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    CredentialProviderPoolSummary.add_member(:name, Shapes::ShapeRef.new(shape: PoolName, required: true, location_name: "name"))
    CredentialProviderPoolSummary.add_member(:status, Shapes::ShapeRef.new(shape: Status, required: true, location_name: "status"))
    CredentialProviderPoolSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    CredentialProviderPoolSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    CredentialProviderPoolSummary.struct_class = Types::CredentialProviderPoolSummary

    CredentialProviderSummaries.member = Shapes::ShapeRef.new(shape: CredentialProviderSummary)

    CredentialProviderSummary.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    CredentialProviderSummary.add_member(:credential_provider_id, Shapes::ShapeRef.new(shape: CredentialProviderId, required: true, location_name: "credentialProviderId"))
    CredentialProviderSummary.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    CredentialProviderSummary.add_member(:name, Shapes::ShapeRef.new(shape: ProviderName, required: true, location_name: "name"))
    CredentialProviderSummary.add_member(:provider_type, Shapes::ShapeRef.new(shape: ProviderType, required: true, location_name: "providerType"))
    CredentialProviderSummary.add_member(:status, Shapes::ShapeRef.new(shape: ProviderStatus, required: true, location_name: "status"))
    CredentialProviderSummary.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    CredentialProviderSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    CredentialProviderSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    CredentialProviderSummary.struct_class = Types::CredentialProviderSummary

    CustomOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    CustomOAuthConfigurationInput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, required: true, location_name: "oauthDiscovery"))
    CustomOAuthConfigurationInput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationInput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    CustomOAuthConfigurationInput.struct_class = Types::CustomOAuthConfigurationInput

    CustomOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    CustomOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    CustomOAuthConfigurationOutput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationOutput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    CustomOAuthConfigurationOutput.struct_class = Types::CustomOAuthConfigurationOutput

    CustomerManagedEncryption.add_member(:kms_key_identifier, Shapes::ShapeRef.new(shape: KmsKeyIdentifier, required: true, location_name: "kmsKeyIdentifier"))
    CustomerManagedEncryption.struct_class = Types::CustomerManagedEncryption

    DeleteCredentialProviderPoolRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    DeleteCredentialProviderPoolRequest.struct_class = Types::DeleteCredentialProviderPoolRequest

    DeleteCredentialProviderPoolResponse.add_member(:credential_provider_pool_arn, Shapes::ShapeRef.new(shape: CredentialProviderPoolArn, required: true, location_name: "credentialProviderPoolArn"))
    DeleteCredentialProviderPoolResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    DeleteCredentialProviderPoolResponse.add_member(:status, Shapes::ShapeRef.new(shape: Status, required: true, location_name: "status"))
    DeleteCredentialProviderPoolResponse.struct_class = Types::DeleteCredentialProviderPoolResponse

    DeleteCredentialProviderRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    DeleteCredentialProviderRequest.add_member(:credential_provider_identifier, Shapes::ShapeRef.new(shape: CredentialProviderIdentifier, required: true, location_name: "credentialProviderIdentifier"))
    DeleteCredentialProviderRequest.struct_class = Types::DeleteCredentialProviderRequest

    DeleteCredentialProviderResponse.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    DeleteCredentialProviderResponse.add_member(:credential_provider_id, Shapes::ShapeRef.new(shape: CredentialProviderId, required: true, location_name: "credentialProviderId"))
    DeleteCredentialProviderResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    DeleteCredentialProviderResponse.add_member(:provider_type, Shapes::ShapeRef.new(shape: ProviderType, required: true, location_name: "providerType"))
    DeleteCredentialProviderResponse.add_member(:status, Shapes::ShapeRef.new(shape: ProviderStatus, required: true, location_name: "status"))
    DeleteCredentialProviderResponse.struct_class = Types::DeleteCredentialProviderResponse

    EncryptionConfiguration.add_member(:customer_managed, Shapes::ShapeRef.new(shape: CustomerManagedEncryption, location_name: "customerManaged"))
    EncryptionConfiguration.add_member(:service_managed, Shapes::ShapeRef.new(shape: Unit, location_name: "serviceManaged"))
    EncryptionConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    EncryptionConfiguration.add_member_subclass(:customer_managed, Types::EncryptionConfiguration::CustomerManaged)
    EncryptionConfiguration.add_member_subclass(:service_managed, Types::EncryptionConfiguration::ServiceManaged)
    EncryptionConfiguration.add_member_subclass(:unknown, Types::EncryptionConfiguration::Unknown)
    EncryptionConfiguration.struct_class = Types::EncryptionConfiguration

    GetCredentialProviderPoolRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    GetCredentialProviderPoolRequest.struct_class = Types::GetCredentialProviderPoolRequest

    GetCredentialProviderPoolResponse.add_member(:credential_provider_pool_arn, Shapes::ShapeRef.new(shape: CredentialProviderPoolArn, required: true, location_name: "credentialProviderPoolArn"))
    GetCredentialProviderPoolResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    GetCredentialProviderPoolResponse.add_member(:name, Shapes::ShapeRef.new(shape: PoolName, required: true, location_name: "name"))
    GetCredentialProviderPoolResponse.add_member(:status, Shapes::ShapeRef.new(shape: Status, required: true, location_name: "status"))
    GetCredentialProviderPoolResponse.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    GetCredentialProviderPoolResponse.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: IdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    GetCredentialProviderPoolResponse.add_member(:identity_center_application_arn, Shapes::ShapeRef.new(shape: IdentityCenterApplicationArn, location_name: "identityCenterApplicationArn"))
    GetCredentialProviderPoolResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    GetCredentialProviderPoolResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    GetCredentialProviderPoolResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    GetCredentialProviderPoolResponse.struct_class = Types::GetCredentialProviderPoolResponse

    GetCredentialProviderRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    GetCredentialProviderRequest.add_member(:credential_provider_identifier, Shapes::ShapeRef.new(shape: CredentialProviderIdentifier, required: true, location_name: "credentialProviderIdentifier"))
    GetCredentialProviderRequest.struct_class = Types::GetCredentialProviderRequest

    GetCredentialProviderResponse.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    GetCredentialProviderResponse.add_member(:credential_provider_id, Shapes::ShapeRef.new(shape: CredentialProviderId, required: true, location_name: "credentialProviderId"))
    GetCredentialProviderResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    GetCredentialProviderResponse.add_member(:name, Shapes::ShapeRef.new(shape: ProviderName, required: true, location_name: "name"))
    GetCredentialProviderResponse.add_member(:provider_type, Shapes::ShapeRef.new(shape: ProviderType, required: true, location_name: "providerType"))
    GetCredentialProviderResponse.add_member(:status, Shapes::ShapeRef.new(shape: ProviderStatus, required: true, location_name: "status"))
    GetCredentialProviderResponse.add_member(:provider_configuration, Shapes::ShapeRef.new(shape: CredentialProviderConfigurationOutput, location_name: "providerConfiguration"))
    GetCredentialProviderResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    GetCredentialProviderResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    GetCredentialProviderResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    GetCredentialProviderResponse.struct_class = Types::GetCredentialProviderResponse

    GithubOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    GithubOAuthConfigurationInput.struct_class = Types::GithubOAuthConfigurationInput

    GithubOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    GithubOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    GithubOAuthConfigurationOutput.struct_class = Types::GithubOAuthConfigurationOutput

    GoogleOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    GoogleOAuthConfigurationInput.struct_class = Types::GoogleOAuthConfigurationInput

    GoogleOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    GoogleOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    GoogleOAuthConfigurationOutput.struct_class = Types::GoogleOAuthConfigurationOutput

    IdentityCenterConfiguration.add_member(:idc_instance_arn, Shapes::ShapeRef.new(shape: IdcInstanceArn, required: true, location_name: "idcInstanceArn"))
    IdentityCenterConfiguration.struct_class = Types::IdentityCenterConfiguration

    IdentityCenterUpdate.add_member(:associate, Shapes::ShapeRef.new(shape: IdentityCenterConfiguration, location_name: "associate"))
    IdentityCenterUpdate.add_member(:disassociate, Shapes::ShapeRef.new(shape: Unit, location_name: "disassociate"))
    IdentityCenterUpdate.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    IdentityCenterUpdate.add_member_subclass(:associate, Types::IdentityCenterUpdate::Associate)
    IdentityCenterUpdate.add_member_subclass(:disassociate, Types::IdentityCenterUpdate::Disassociate)
    IdentityCenterUpdate.add_member_subclass(:unknown, Types::IdentityCenterUpdate::Unknown)
    IdentityCenterUpdate.struct_class = Types::IdentityCenterUpdate

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    LinkedinOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    LinkedinOAuthConfigurationInput.struct_class = Types::LinkedinOAuthConfigurationInput

    LinkedinOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    LinkedinOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    LinkedinOAuthConfigurationOutput.struct_class = Types::LinkedinOAuthConfigurationOutput

    ListCredentialProviderPoolsRequest.add_member(:name_contains, Shapes::ShapeRef.new(shape: NameFilter, location_name: "nameContains"))
    ListCredentialProviderPoolsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCredentialProviderPoolsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListCredentialProviderPoolsRequestMaxResultsInteger, location_name: "maxResults"))
    ListCredentialProviderPoolsRequest.struct_class = Types::ListCredentialProviderPoolsRequest

    ListCredentialProviderPoolsResponse.add_member(:items, Shapes::ShapeRef.new(shape: CredentialProviderPoolSummaries, required: true, location_name: "items"))
    ListCredentialProviderPoolsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCredentialProviderPoolsResponse.struct_class = Types::ListCredentialProviderPoolsResponse

    ListCredentialProvidersRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    ListCredentialProvidersRequest.add_member(:name_contains, Shapes::ShapeRef.new(shape: NameFilter, location_name: "nameContains"))
    ListCredentialProvidersRequest.add_member(:provider_types, Shapes::ShapeRef.new(shape: ProviderTypeFilter, location_name: "providerTypes"))
    ListCredentialProvidersRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: ListCredentialProvidersRequestMaxResultsInteger, location_name: "maxResults"))
    ListCredentialProvidersRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCredentialProvidersRequest.struct_class = Types::ListCredentialProvidersRequest

    ListCredentialProvidersResponse.add_member(:items, Shapes::ShapeRef.new(shape: CredentialProviderSummaries, required: true, location_name: "items"))
    ListCredentialProvidersResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: PaginationToken, location_name: "nextToken"))
    ListCredentialProvidersResponse.struct_class = Types::ListCredentialProvidersResponse

    ListTagsForResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    MicrosoftOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    MicrosoftOAuthConfigurationInput.add_member(:tenant_id, Shapes::ShapeRef.new(shape: TenantId, location_name: "tenantId"))
    MicrosoftOAuthConfigurationInput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationInput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    MicrosoftOAuthConfigurationInput.struct_class = Types::MicrosoftOAuthConfigurationInput

    MicrosoftOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    MicrosoftOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    MicrosoftOAuthConfigurationOutput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationOutput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    MicrosoftOAuthConfigurationOutput.struct_class = Types::MicrosoftOAuthConfigurationOutput

    OAuthCredentialProviderConfigurationInput.add_member(:allowed_grant_types, Shapes::ShapeRef.new(shape: AllowedGrantTypes, location_name: "allowedGrantTypes"))
    OAuthCredentialProviderConfigurationInput.add_member(:vendor_configuration_input, Shapes::ShapeRef.new(shape: OAuthVendorConfigurationInput, location_name: "vendorConfigurationInput"))
    OAuthCredentialProviderConfigurationInput.add_member(:allowed_session_binding_urls, Shapes::ShapeRef.new(shape: AllowedSessionBindingUrls, location_name: "allowedSessionBindingUrls"))
    OAuthCredentialProviderConfigurationInput.add_member(:provider_encryption_configuration, Shapes::ShapeRef.new(shape: ProviderEncryptionConfiguration, location_name: "providerEncryptionConfiguration"))
    OAuthCredentialProviderConfigurationInput.struct_class = Types::OAuthCredentialProviderConfigurationInput

    OAuthCredentialProviderConfigurationOutput.add_member(:allowed_grant_types, Shapes::ShapeRef.new(shape: AllowedGrantTypes, required: true, location_name: "allowedGrantTypes"))
    OAuthCredentialProviderConfigurationOutput.add_member(:vendor_configuration_output, Shapes::ShapeRef.new(shape: OAuthVendorConfigurationOutput, location_name: "vendorConfigurationOutput"))
    OAuthCredentialProviderConfigurationOutput.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    OAuthCredentialProviderConfigurationOutput.add_member(:encryption_source, Shapes::ShapeRef.new(shape: EncryptionSource, location_name: "encryptionSource"))
    OAuthCredentialProviderConfigurationOutput.add_member(:identity_center_application_arn, Shapes::ShapeRef.new(shape: IdentityCenterApplicationArn, location_name: "identityCenterApplicationArn"))
    OAuthCredentialProviderConfigurationOutput.add_member(:idc_instance_arn, Shapes::ShapeRef.new(shape: IdcInstanceArn, location_name: "idcInstanceArn"))
    OAuthCredentialProviderConfigurationOutput.add_member(:allowed_session_binding_urls, Shapes::ShapeRef.new(shape: AllowedSessionBindingUrls, location_name: "allowedSessionBindingUrls"))
    OAuthCredentialProviderConfigurationOutput.add_member(:callback_urls, Shapes::ShapeRef.new(shape: CallbackUrls, location_name: "callbackUrls"))
    OAuthCredentialProviderConfigurationOutput.struct_class = Types::OAuthCredentialProviderConfigurationOutput

    OAuthDiscovery.add_member(:discovery_url, Shapes::ShapeRef.new(shape: DiscoveryUrl, location_name: "discoveryUrl"))
    OAuthDiscovery.add_member(:authorization_server_metadata, Shapes::ShapeRef.new(shape: AuthorizationServerMetadata, location_name: "authorizationServerMetadata"))
    OAuthDiscovery.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OAuthDiscovery.add_member_subclass(:discovery_url, Types::OAuthDiscovery::DiscoveryUrl)
    OAuthDiscovery.add_member_subclass(:authorization_server_metadata, Types::OAuthDiscovery::AuthorizationServerMetadata)
    OAuthDiscovery.add_member_subclass(:unknown, Types::OAuthDiscovery::Unknown)
    OAuthDiscovery.struct_class = Types::OAuthDiscovery

    OAuthVendorConfigurationInput.add_member(:github_configuration, Shapes::ShapeRef.new(shape: GithubOAuthConfigurationInput, location_name: "githubConfiguration"))
    OAuthVendorConfigurationInput.add_member(:google_configuration, Shapes::ShapeRef.new(shape: GoogleOAuthConfigurationInput, location_name: "googleConfiguration"))
    OAuthVendorConfigurationInput.add_member(:cognito_configuration, Shapes::ShapeRef.new(shape: CognitoOAuthConfigurationInput, location_name: "cognitoConfiguration"))
    OAuthVendorConfigurationInput.add_member(:microsoft_configuration, Shapes::ShapeRef.new(shape: MicrosoftOAuthConfigurationInput, location_name: "microsoftConfiguration"))
    OAuthVendorConfigurationInput.add_member(:atlassian_configuration, Shapes::ShapeRef.new(shape: AtlassianOAuthConfigurationInput, location_name: "atlassianConfiguration"))
    OAuthVendorConfigurationInput.add_member(:okta_configuration, Shapes::ShapeRef.new(shape: OktaOAuthConfigurationInput, location_name: "oktaConfiguration"))
    OAuthVendorConfigurationInput.add_member(:slack_configuration, Shapes::ShapeRef.new(shape: SlackOAuthConfigurationInput, location_name: "slackConfiguration"))
    OAuthVendorConfigurationInput.add_member(:salesforce_configuration, Shapes::ShapeRef.new(shape: SalesforceOAuthConfigurationInput, location_name: "salesforceConfiguration"))
    OAuthVendorConfigurationInput.add_member(:linkedin_configuration, Shapes::ShapeRef.new(shape: LinkedinOAuthConfigurationInput, location_name: "linkedinConfiguration"))
    OAuthVendorConfigurationInput.add_member(:custom_configuration, Shapes::ShapeRef.new(shape: CustomOAuthConfigurationInput, location_name: "customConfiguration"))
    OAuthVendorConfigurationInput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OAuthVendorConfigurationInput.add_member_subclass(:github_configuration, Types::OAuthVendorConfigurationInput::GithubConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:google_configuration, Types::OAuthVendorConfigurationInput::GoogleConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:cognito_configuration, Types::OAuthVendorConfigurationInput::CognitoConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:microsoft_configuration, Types::OAuthVendorConfigurationInput::MicrosoftConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:atlassian_configuration, Types::OAuthVendorConfigurationInput::AtlassianConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:okta_configuration, Types::OAuthVendorConfigurationInput::OktaConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:slack_configuration, Types::OAuthVendorConfigurationInput::SlackConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:salesforce_configuration, Types::OAuthVendorConfigurationInput::SalesforceConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:linkedin_configuration, Types::OAuthVendorConfigurationInput::LinkedinConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:custom_configuration, Types::OAuthVendorConfigurationInput::CustomConfiguration)
    OAuthVendorConfigurationInput.add_member_subclass(:unknown, Types::OAuthVendorConfigurationInput::Unknown)
    OAuthVendorConfigurationInput.struct_class = Types::OAuthVendorConfigurationInput

    OAuthVendorConfigurationOutput.add_member(:github_configuration, Shapes::ShapeRef.new(shape: GithubOAuthConfigurationOutput, location_name: "githubConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:google_configuration, Shapes::ShapeRef.new(shape: GoogleOAuthConfigurationOutput, location_name: "googleConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:cognito_configuration, Shapes::ShapeRef.new(shape: CognitoOAuthConfigurationOutput, location_name: "cognitoConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:microsoft_configuration, Shapes::ShapeRef.new(shape: MicrosoftOAuthConfigurationOutput, location_name: "microsoftConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:atlassian_configuration, Shapes::ShapeRef.new(shape: AtlassianOAuthConfigurationOutput, location_name: "atlassianConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:okta_configuration, Shapes::ShapeRef.new(shape: OktaOAuthConfigurationOutput, location_name: "oktaConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:slack_configuration, Shapes::ShapeRef.new(shape: SlackOAuthConfigurationOutput, location_name: "slackConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:salesforce_configuration, Shapes::ShapeRef.new(shape: SalesforceOAuthConfigurationOutput, location_name: "salesforceConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:linkedin_configuration, Shapes::ShapeRef.new(shape: LinkedinOAuthConfigurationOutput, location_name: "linkedinConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:custom_configuration, Shapes::ShapeRef.new(shape: CustomOAuthConfigurationOutput, location_name: "customConfiguration"))
    OAuthVendorConfigurationOutput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    OAuthVendorConfigurationOutput.add_member_subclass(:github_configuration, Types::OAuthVendorConfigurationOutput::GithubConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:google_configuration, Types::OAuthVendorConfigurationOutput::GoogleConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:cognito_configuration, Types::OAuthVendorConfigurationOutput::CognitoConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:microsoft_configuration, Types::OAuthVendorConfigurationOutput::MicrosoftConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:atlassian_configuration, Types::OAuthVendorConfigurationOutput::AtlassianConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:okta_configuration, Types::OAuthVendorConfigurationOutput::OktaConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:slack_configuration, Types::OAuthVendorConfigurationOutput::SlackConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:salesforce_configuration, Types::OAuthVendorConfigurationOutput::SalesforceConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:linkedin_configuration, Types::OAuthVendorConfigurationOutput::LinkedinConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:custom_configuration, Types::OAuthVendorConfigurationOutput::CustomConfiguration)
    OAuthVendorConfigurationOutput.add_member_subclass(:unknown, Types::OAuthVendorConfigurationOutput::Unknown)
    OAuthVendorConfigurationOutput.struct_class = Types::OAuthVendorConfigurationOutput

    OktaOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    OktaOAuthConfigurationInput.add_member(:okta_domain, Shapes::ShapeRef.new(shape: OktaDomain, required: true, location_name: "oktaDomain"))
    OktaOAuthConfigurationInput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationInput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    OktaOAuthConfigurationInput.struct_class = Types::OktaOAuthConfigurationInput

    OktaOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    OktaOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    OktaOAuthConfigurationOutput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationOutput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    OktaOAuthConfigurationOutput.struct_class = Types::OktaOAuthConfigurationOutput

    OnBehalfOfTokenExchangeConfigurationInput.add_member(:subject_token_source, Shapes::ShapeRef.new(shape: SubjectTokenSourceConfiguration, required: true, location_name: "subjectTokenSource"))
    OnBehalfOfTokenExchangeConfigurationInput.add_member(:token_exchange_actor_configuration, Shapes::ShapeRef.new(shape: TokenExchangeActorConfigurationInput, location_name: "tokenExchangeActorConfiguration"))
    OnBehalfOfTokenExchangeConfigurationInput.add_member(:token_exchange_requester_configuration, Shapes::ShapeRef.new(shape: TokenExchangeRequesterConfigurationInput, location_name: "tokenExchangeRequesterConfiguration"))
    OnBehalfOfTokenExchangeConfigurationInput.struct_class = Types::OnBehalfOfTokenExchangeConfigurationInput

    OnBehalfOfTokenExchangeConfigurationOutput.add_member(:subject_token_source, Shapes::ShapeRef.new(shape: SubjectTokenSourceConfiguration, required: true, location_name: "subjectTokenSource"))
    OnBehalfOfTokenExchangeConfigurationOutput.add_member(:token_exchange_actor_configuration, Shapes::ShapeRef.new(shape: TokenExchangeActorConfigurationOutput, location_name: "tokenExchangeActorConfiguration"))
    OnBehalfOfTokenExchangeConfigurationOutput.add_member(:token_exchange_requester_configuration, Shapes::ShapeRef.new(shape: TokenExchangeRequesterConfigurationOutput, location_name: "tokenExchangeRequesterConfiguration"))
    OnBehalfOfTokenExchangeConfigurationOutput.struct_class = Types::OnBehalfOfTokenExchangeConfigurationOutput

    ProviderEncryptionConfiguration.add_member(:customer_managed, Shapes::ShapeRef.new(shape: CustomerManagedEncryption, location_name: "customerManaged"))
    ProviderEncryptionConfiguration.add_member(:inherit_from_pool, Shapes::ShapeRef.new(shape: Unit, location_name: "inheritFromPool"))
    ProviderEncryptionConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ProviderEncryptionConfiguration.add_member_subclass(:customer_managed, Types::ProviderEncryptionConfiguration::CustomerManaged)
    ProviderEncryptionConfiguration.add_member_subclass(:inherit_from_pool, Types::ProviderEncryptionConfiguration::InheritFromPool)
    ProviderEncryptionConfiguration.add_member_subclass(:unknown, Types::ProviderEncryptionConfiguration::Unknown)
    ProviderEncryptionConfiguration.struct_class = Types::ProviderEncryptionConfiguration

    ProviderTypeFilter.member = Shapes::ShapeRef.new(shape: ProviderType)

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    SalesforceOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    SalesforceOAuthConfigurationInput.add_member(:instance_url, Shapes::ShapeRef.new(shape: InstanceUrl, required: true, location_name: "instanceUrl"))
    SalesforceOAuthConfigurationInput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationInput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    SalesforceOAuthConfigurationInput.struct_class = Types::SalesforceOAuthConfigurationInput

    SalesforceOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    SalesforceOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    SalesforceOAuthConfigurationOutput.add_member(:on_behalf_of_token_exchange_configuration, Shapes::ShapeRef.new(shape: OnBehalfOfTokenExchangeConfigurationOutput, location_name: "onBehalfOfTokenExchangeConfiguration"))
    SalesforceOAuthConfigurationOutput.struct_class = Types::SalesforceOAuthConfigurationOutput

    ScopeList.member = Shapes::ShapeRef.new(shape: ScopeType)

    SecretReference.add_member(:secret_id, Shapes::ShapeRef.new(shape: SecretId, required: true, location_name: "secretId"))
    SecretReference.add_member(:json_key, Shapes::ShapeRef.new(shape: SecretJsonKey, required: true, location_name: "jsonKey"))
    SecretReference.struct_class = Types::SecretReference

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    SlackOAuthConfigurationInput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "clientAuthenticationConfiguration"))
    SlackOAuthConfigurationInput.struct_class = Types::SlackOAuthConfigurationInput

    SlackOAuthConfigurationOutput.add_member(:oauth_discovery, Shapes::ShapeRef.new(shape: OAuthDiscovery, location_name: "oauthDiscovery"))
    SlackOAuthConfigurationOutput.add_member(:client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "clientAuthenticationConfiguration"))
    SlackOAuthConfigurationOutput.struct_class = Types::SlackOAuthConfigurationOutput

    SubjectTokenSourceConfiguration.add_member(:iam_identity_center, Shapes::ShapeRef.new(shape: Unit, location_name: "iamIdentityCenter"))
    SubjectTokenSourceConfiguration.add_member(:credential_provider, Shapes::ShapeRef.new(shape: CredentialProviderArn, location_name: "credentialProvider"))
    SubjectTokenSourceConfiguration.add_member(:credential_provider_self, Shapes::ShapeRef.new(shape: CredentialBrokerSelfSubjectTokenSource, location_name: "credentialProviderSelf"))
    SubjectTokenSourceConfiguration.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SubjectTokenSourceConfiguration.add_member_subclass(:iam_identity_center, Types::SubjectTokenSourceConfiguration::IamIdentityCenter)
    SubjectTokenSourceConfiguration.add_member_subclass(:credential_provider, Types::SubjectTokenSourceConfiguration::CredentialProvider)
    SubjectTokenSourceConfiguration.add_member_subclass(:credential_provider_self, Types::SubjectTokenSourceConfiguration::CredentialProviderSelf)
    SubjectTokenSourceConfiguration.add_member_subclass(:unknown, Types::SubjectTokenSourceConfiguration::Unknown)
    SubjectTokenSourceConfiguration.struct_class = Types::SubjectTokenSourceConfiguration

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    TagResourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagResourceRequestTagsMap, required: true, location_name: "tags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagResourceRequestTagsMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagResourceRequestTagsMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceResponse.struct_class = Types::TagResourceResponse

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TokenExchangeActorConfigurationInput.add_member(:actor_token_content, Shapes::ShapeRef.new(shape: ActorTokenContent, required: true, location_name: "actorTokenContent"))
    TokenExchangeActorConfigurationInput.add_member(:actor_token_scopes, Shapes::ShapeRef.new(shape: ScopeList, location_name: "actorTokenScopes"))
    TokenExchangeActorConfigurationInput.struct_class = Types::TokenExchangeActorConfigurationInput

    TokenExchangeActorConfigurationOutput.add_member(:actor_token_content, Shapes::ShapeRef.new(shape: ActorTokenContent, required: true, location_name: "actorTokenContent"))
    TokenExchangeActorConfigurationOutput.add_member(:actor_token_scopes, Shapes::ShapeRef.new(shape: ScopeList, location_name: "actorTokenScopes"))
    TokenExchangeActorConfigurationOutput.struct_class = Types::TokenExchangeActorConfigurationOutput

    TokenExchangeRequesterConfigurationInput.add_member(:requester_client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationInput, location_name: "requesterClientAuthenticationConfiguration"))
    TokenExchangeRequesterConfigurationInput.add_member(:no_client, Shapes::ShapeRef.new(shape: Unit, location_name: "noClient"))
    TokenExchangeRequesterConfigurationInput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TokenExchangeRequesterConfigurationInput.add_member_subclass(:requester_client_authentication_configuration, Types::TokenExchangeRequesterConfigurationInput::RequesterClientAuthenticationConfiguration)
    TokenExchangeRequesterConfigurationInput.add_member_subclass(:no_client, Types::TokenExchangeRequesterConfigurationInput::NoClient)
    TokenExchangeRequesterConfigurationInput.add_member_subclass(:unknown, Types::TokenExchangeRequesterConfigurationInput::Unknown)
    TokenExchangeRequesterConfigurationInput.struct_class = Types::TokenExchangeRequesterConfigurationInput

    TokenExchangeRequesterConfigurationOutput.add_member(:requester_client_authentication_configuration, Shapes::ShapeRef.new(shape: ClientAuthenticationConfigurationOutput, location_name: "requesterClientAuthenticationConfiguration"))
    TokenExchangeRequesterConfigurationOutput.add_member(:no_client, Shapes::ShapeRef.new(shape: Unit, location_name: "noClient"))
    TokenExchangeRequesterConfigurationOutput.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    TokenExchangeRequesterConfigurationOutput.add_member_subclass(:requester_client_authentication_configuration, Types::TokenExchangeRequesterConfigurationOutput::RequesterClientAuthenticationConfiguration)
    TokenExchangeRequesterConfigurationOutput.add_member_subclass(:no_client, Types::TokenExchangeRequesterConfigurationOutput::NoClient)
    TokenExchangeRequesterConfigurationOutput.add_member_subclass(:unknown, Types::TokenExchangeRequesterConfigurationOutput::Unknown)
    TokenExchangeRequesterConfigurationOutput.struct_class = Types::TokenExchangeRequesterConfigurationOutput

    Unit.struct_class = Types::Unit

    UntagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location_name: "resourceArn"))
    UntagResourceRequest.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location_name: "tagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UntagResourceResponse.struct_class = Types::UntagResourceResponse

    UpdateCredentialProviderPoolRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    UpdateCredentialProviderPoolRequest.add_member(:name, Shapes::ShapeRef.new(shape: PoolName, location_name: "name"))
    UpdateCredentialProviderPoolRequest.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    UpdateCredentialProviderPoolRequest.add_member(:identity_center_update, Shapes::ShapeRef.new(shape: IdentityCenterUpdate, location_name: "identityCenterUpdate"))
    UpdateCredentialProviderPoolRequest.struct_class = Types::UpdateCredentialProviderPoolRequest

    UpdateCredentialProviderPoolResponse.add_member(:credential_provider_pool_arn, Shapes::ShapeRef.new(shape: CredentialProviderPoolArn, required: true, location_name: "credentialProviderPoolArn"))
    UpdateCredentialProviderPoolResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    UpdateCredentialProviderPoolResponse.add_member(:name, Shapes::ShapeRef.new(shape: PoolName, required: true, location_name: "name"))
    UpdateCredentialProviderPoolResponse.add_member(:status, Shapes::ShapeRef.new(shape: Status, required: true, location_name: "status"))
    UpdateCredentialProviderPoolResponse.add_member(:encryption_configuration, Shapes::ShapeRef.new(shape: EncryptionConfiguration, location_name: "encryptionConfiguration"))
    UpdateCredentialProviderPoolResponse.add_member(:identity_center_configuration, Shapes::ShapeRef.new(shape: IdentityCenterConfiguration, location_name: "identityCenterConfiguration"))
    UpdateCredentialProviderPoolResponse.add_member(:identity_center_application_arn, Shapes::ShapeRef.new(shape: IdentityCenterApplicationArn, location_name: "identityCenterApplicationArn"))
    UpdateCredentialProviderPoolResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    UpdateCredentialProviderPoolResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    UpdateCredentialProviderPoolResponse.struct_class = Types::UpdateCredentialProviderPoolResponse

    UpdateCredentialProviderRequest.add_member(:credential_provider_pool_identifier, Shapes::ShapeRef.new(shape: CredentialProviderPoolIdentifier, required: true, location_name: "credentialProviderPoolIdentifier"))
    UpdateCredentialProviderRequest.add_member(:credential_provider_identifier, Shapes::ShapeRef.new(shape: CredentialProviderIdentifier, required: true, location_name: "credentialProviderIdentifier"))
    UpdateCredentialProviderRequest.add_member(:name, Shapes::ShapeRef.new(shape: ProviderName, location_name: "name"))
    UpdateCredentialProviderRequest.add_member(:provider_configuration_input, Shapes::ShapeRef.new(shape: CredentialProviderConfigurationInput, location_name: "providerConfigurationInput"))
    UpdateCredentialProviderRequest.struct_class = Types::UpdateCredentialProviderRequest

    UpdateCredentialProviderResponse.add_member(:credential_provider_arn, Shapes::ShapeRef.new(shape: CredentialProviderArn, required: true, location_name: "credentialProviderArn"))
    UpdateCredentialProviderResponse.add_member(:credential_provider_id, Shapes::ShapeRef.new(shape: CredentialProviderId, required: true, location_name: "credentialProviderId"))
    UpdateCredentialProviderResponse.add_member(:credential_provider_pool_id, Shapes::ShapeRef.new(shape: CredentialProviderPoolId, required: true, location_name: "credentialProviderPoolId"))
    UpdateCredentialProviderResponse.add_member(:name, Shapes::ShapeRef.new(shape: ProviderName, required: true, location_name: "name"))
    UpdateCredentialProviderResponse.add_member(:provider_type, Shapes::ShapeRef.new(shape: ProviderType, required: true, location_name: "providerType"))
    UpdateCredentialProviderResponse.add_member(:status, Shapes::ShapeRef.new(shape: ProviderStatus, required: true, location_name: "status"))
    UpdateCredentialProviderResponse.add_member(:provider_configuration, Shapes::ShapeRef.new(shape: CredentialProviderConfigurationOutput, location_name: "providerConfiguration"))
    UpdateCredentialProviderResponse.add_member(:status_reason, Shapes::ShapeRef.new(shape: StatusReason, location_name: "statusReason"))
    UpdateCredentialProviderResponse.add_member(:created_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "createdAt"))
    UpdateCredentialProviderResponse.add_member(:updated_at, Shapes::ShapeRef.new(shape: Timestamp, location_name: "updatedAt"))
    UpdateCredentialProviderResponse.struct_class = Types::UpdateCredentialProviderResponse

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, required: true, location_name: "reason"))
    ValidationException.struct_class = Types::ValidationException


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-09-30"

      api.metadata = {
        "apiVersion" => "2026-09-30",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "credentialbroker-control",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS IAM CredentialBroker Control",
        "serviceId" => "CredentialBroker Control",
        "signatureVersion" => "v4",
        "signingName" => "credentialbroker",
        "uid" => "credentialbroker-control-2026-09-30",
      }

      api.add_operation(:create_credential_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCredentialProvider"
        o.http_method = "POST"
        o.http_request_uri = "/CreateCredentialProvider"
        o.input = Shapes::ShapeRef.new(shape: CreateCredentialProviderRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCredentialProviderResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:create_credential_provider_pool, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCredentialProviderPool"
        o.http_method = "POST"
        o.http_request_uri = "/CreateCredentialProviderPool"
        o.input = Shapes::ShapeRef.new(shape: CreateCredentialProviderPoolRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCredentialProviderPoolResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:delete_credential_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCredentialProvider"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteCredentialProvider"
        o.input = Shapes::ShapeRef.new(shape: DeleteCredentialProviderRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCredentialProviderResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:delete_credential_provider_pool, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCredentialProviderPool"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteCredentialProviderPool"
        o.input = Shapes::ShapeRef.new(shape: DeleteCredentialProviderPoolRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCredentialProviderPoolResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_credential_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCredentialProvider"
        o.http_method = "POST"
        o.http_request_uri = "/GetCredentialProvider"
        o.input = Shapes::ShapeRef.new(shape: GetCredentialProviderRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCredentialProviderResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:get_credential_provider_pool, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCredentialProviderPool"
        o.http_method = "POST"
        o.http_request_uri = "/GetCredentialProviderPool"
        o.input = Shapes::ShapeRef.new(shape: GetCredentialProviderPoolRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCredentialProviderPoolResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:list_credential_provider_pools, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCredentialProviderPools"
        o.http_method = "POST"
        o.http_request_uri = "/ListCredentialProviderPools"
        o.input = Shapes::ShapeRef.new(shape: ListCredentialProviderPoolsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCredentialProviderPoolsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_credential_providers, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCredentialProviders"
        o.http_method = "POST"
        o.http_request_uri = "/ListCredentialProviders"
        o.input = Shapes::ShapeRef.new(shape: ListCredentialProvidersRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCredentialProvidersResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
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
        o.http_request_uri = "/ListTagsForResource"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/TagResource"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: TagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/UntagResource"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:update_credential_provider, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateCredentialProvider"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateCredentialProvider"
        o.input = Shapes::ShapeRef.new(shape: UpdateCredentialProviderRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateCredentialProviderResponse)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)

      api.add_operation(:update_credential_provider_pool, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateCredentialProviderPool"
        o.http_method = "POST"
        o.http_request_uri = "/UpdateCredentialProviderPool"
        o.input = Shapes::ShapeRef.new(shape: UpdateCredentialProviderPoolRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateCredentialProviderPoolResponse)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)
    end

  end
end
