# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::CredentialBrokerControl
  module Types

    # The caller is not authorized to perform the request, or a resource the
    # request depends on refused access. `reason` distinguishes a denial by
    # this service from a denial reported by a dependency the caller
    # configured, such as a customer-owned secret, KMS key, or external
    # identity provider, which usually points at a permission or
    # configuration fix outside this API.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Identifies what denied the request. New values may be added over
    #   time, so treat an unrecognized value as a generic authorization
    #   failure and rely on `message` for detail.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # API key credential provider input configuration. On create,
    # apiKeySecretInput is required (enforced by the service); on update it
    # is optional and omitting it leaves the stored secret unchanged.
    #
    # @!attribute [rw] api_key_secret_input
    #   API key material: a raw managed key or an external secret reference.
    #   @return [Types::ApiKeySecretInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ApiKeyCredentialProviderConfigurationInput AWS API Documentation
    #
    class ApiKeyCredentialProviderConfigurationInput < Struct.new(
      :api_key_secret_input)
      SENSITIVE = []
      include Aws::Structure
    end

    # Redacted API key configuration.
    #
    # @!attribute [rw] api_key_secret_output
    #   Secret pointer and source; never the API key value.
    #   @return [Types::ApiKeySecretOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ApiKeyCredentialProviderConfigurationOutput AWS API Documentation
    #
    class ApiKeyCredentialProviderConfigurationOutput < Struct.new(
      :api_key_secret_output)
      SENSITIVE = []
      include Aws::Structure
    end

    # How the provider's API key is supplied. Set exactly one member: give
    # the key value and let the service store it in a secret it owns, or
    # point at an AWS Secrets Manager secret you already own. Either way,
    # reads return only the ARN of the secret, never the key.
    #
    # @note ApiKeySecretInput is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] api_key
    #   The API key value. The service stores it in an AWS Secrets Manager
    #   secret that the service owns. Write-only: reads return only the ARN
    #   of the secret holding it.
    #   @return [String]
    #
    # @!attribute [rw] api_key_secret_reference
    #   An AWS Secrets Manager secret you own that holds the API key. The
    #   service reads the key from your secret rather than storing a copy of
    #   its own.
    #   @return [Types::SecretReference]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ApiKeySecretInput AWS API Documentation
    #
    class ApiKeySecretInput < Struct.new(
      :api_key,
      :api_key_secret_reference,
      :unknown)
      SENSITIVE = [:api_key]
      include Aws::Structure
      include Aws::Structure::Union

      class ApiKey < ApiKeySecretInput; end
      class ApiKeySecretReference < ApiKeySecretInput; end
      class Unknown < ApiKeySecretInput; end
    end

    # Where the provider's API key is stored. Reports the ARN of the AWS
    # Secrets Manager secret holding it and whether that secret is
    # service-owned or yours, never the key itself.
    #
    # @!attribute [rw] api_key_secret_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    #   holding the API key. Returned instead of the key itself, so reads
    #   never expose the value.
    #   @return [String]
    #
    # @!attribute [rw] api_key_secret_source
    #   Whether the secret holding the API key is one the service created
    #   and owns (MANAGED), or one you own in AWS Secrets Manager that the
    #   service reads (EXTERNAL).
    #   @return [String]
    #
    # @!attribute [rw] api_key_secret_json_key
    #   The key read from the secret's JSON payload to obtain the API key.
    #   Present only when the secret is one you own and holds a JSON object.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ApiKeySecretOutput AWS API Documentation
    #
    class ApiKeySecretOutput < Struct.new(
      :api_key_secret_arn,
      :api_key_secret_source,
      :api_key_secret_json_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from Atlassian.
    # Atlassian's OAuth endpoints are known to the service, so only client
    # credentials are required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/AtlassianOAuthConfigurationInput AWS API Documentation
    #
    class AtlassianOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # An Atlassian provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/AtlassianOAuthConfigurationOutput AWS API Documentation
    #
    class AtlassianOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # An authorization server's OAuth endpoints, stated explicitly rather
    # than discovered. Use this when the authorization server publishes no
    # discovery document, or when you want to pin the endpoints instead of
    # resolving them.
    #
    # @!attribute [rw] issuer
    #   Identifier the authorization server uses for itself, as it appears
    #   in the tokens it issues.
    #   @return [String]
    #
    # @!attribute [rw] token_endpoint
    #   An HTTPS URL identifying or exposed by an authorization server, its
    #   issuer identifier, its authorization endpoint, or its token
    #   endpoint.
    #   @return [String]
    #
    # @!attribute [rw] authorization_endpoint
    #   Where the end user is sent to grant consent. Required in practice
    #   for a provider using AUTHORIZATION\_CODE, which has no other source
    #   for it; a provider that resolves its endpoints from discoveryUrl
    #   instead takes it from the discovery document. Optional so the grants
    #   that never redirect a browser need not supply one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/AuthorizationServerMetadata AWS API Documentation
    #
    class AuthorizationServerMetadata < Struct.new(
      :issuer,
      :token_endpoint,
      :authorization_endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # The OAuth client credentials a provider uses to authenticate to its
    # authorization server. Supply this when creating a provider; on update,
    # omit it to leave the existing client unchanged. Any client secret
    # given here is write-only and is never returned on reads.
    #
    # @!attribute [rw] client_authentication_method
    #   How the client authenticates to its authorization server. Optional:
    #   when omitted, the service defaults to CLIENT\_SECRET\_BASIC.
    #   CLIENT\_SECRET\_BASIC and CLIENT\_SECRET\_POST both require a
    #   clientSecret; NONE is a public client that sends no secret.
    #   @return [String]
    #
    # @!attribute [rw] client_id
    #   OAuth client identifier registered with the authorization server.
    #   @return [String]
    #
    # @!attribute [rw] client_secret
    #   The client secret, supplied either as a value for the service to
    #   store or as a reference to a secret you own. Required when
    #   clientAuthenticationMethod is CLIENT\_SECRET\_BASIC or
    #   CLIENT\_SECRET\_POST, and must be omitted when it is NONE.
    #   @return [Types::ClientSecretInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ClientAuthenticationConfigurationInput AWS API Documentation
    #
    class ClientAuthenticationConfigurationInput < Struct.new(
      :client_authentication_method,
      :client_id,
      :client_secret)
      SENSITIVE = []
      include Aws::Structure
    end

    # The client credentials this provider uses to authenticate to its
    # authorization server. The client secret is reported as an AWS Secrets
    # Manager ARN, never as a value.
    #
    # @!attribute [rw] client_authentication_method
    #   How a credential provider authenticates itself to its authorization
    #   server on token requests. The authorization server decides which
    #   methods it accepts, so choose the one it is configured for.
    #   @return [String]
    #
    # @!attribute [rw] client_id
    #   OAuth client identifier registered with the authorization server.
    #   @return [String]
    #
    # @!attribute [rw] client_secret_arn
    #   The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    #   holding the client secret. Present when clientAuthenticationMethod
    #   is CLIENT\_SECRET\_BASIC or CLIENT\_SECRET\_POST; absent for a
    #   public client authenticating with NONE.
    #   @return [String]
    #
    # @!attribute [rw] client_secret_json_key
    #   Key to read from the secret's JSON payload. The secret value must
    #   be a JSON object, and this key must be present in it; the value
    #   stored under the key is used as the credential.
    #   @return [String]
    #
    # @!attribute [rw] client_secret_source
    #   Whether the client secret is held in a secret the service owns or in
    #   one you own.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ClientAuthenticationConfigurationOutput AWS API Documentation
    #
    class ClientAuthenticationConfigurationOutput < Struct.new(
      :client_authentication_method,
      :client_id,
      :client_secret_arn,
      :client_secret_json_key,
      :client_secret_source)
      SENSITIVE = []
      include Aws::Structure
    end

    # How the provider's OAuth client secret is supplied. Set exactly one
    # member: give the secret value and let the service store it, or point
    # at a Secrets Manager secret you already own. Either way, reads return
    # only the ARN of the secret, never the value.
    #
    # @note ClientSecretInput is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] client_secret
    #   The client secret value. The service stores it in a Secrets Manager
    #   secret that it owns.
    #   @return [String]
    #
    # @!attribute [rw] client_secret_reference
    #   A Secrets Manager secret you own that holds the client secret.
    #   @return [Types::SecretReference]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ClientSecretInput AWS API Documentation
    #
    class ClientSecretInput < Struct.new(
      :client_secret,
      :client_secret_reference,
      :unknown)
      SENSITIVE = [:client_secret]
      include Aws::Structure
      include Aws::Structure::Union

      class ClientSecret < ClientSecretInput; end
      class ClientSecretReference < ClientSecretInput; end
      class Unknown < ClientSecretInput; end
    end

    # Settings for a provider that obtains credentials from an Amazon
    # Cognito user pool. The user pool determines the endpoints, so
    # `userPoolId` is required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @!attribute [rw] user_pool_id
    #   Identifier of the Amazon Cognito user pool that issues the
    #   credentials.
    #   @return [String]
    #
    # @!attribute [rw] cognito_region
    #   Defaults to the call region when omitted.
    #   @return [String]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   Configures on-behalf-of token exchange (RFC 8693) for a credential
    #   provider, so the provider can trade a token identifying a user for a
    #   token scoped to another audience while preserving that user's
    #   identity. Supply this to enable the `TOKEN_EXCHANGE` grant; omit it
    #   on update to leave the existing exchange configuration unchanged.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CognitoOAuthConfigurationInput AWS API Documentation
    #
    class CognitoOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration,
      :user_pool_id,
      :cognito_region,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # An Amazon Cognito provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   The provider's on-behalf-of token exchange configuration as stored,
    #   with client secrets reported as Secrets Manager ARNs rather than
    #   values. Present only when the provider is configured for token
    #   exchange.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CognitoOAuthConfigurationOutput AWS API Documentation
    #
    class CognitoOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request conflicts with the current state of the resource. Nothing
    # was changed. Depending on `reason`, the request may succeed if retried
    # once the resource reaches a settled state, or it may require different
    # input (for example a name that is not already taken).
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource the request conflicted with, when the
    #   service attributes the conflict to a single resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource named by `resourceId`, when present.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Identifies the kind of state conflict that caused the request to be
    #   rejected. New values may be added over time, so treat an
    #   unrecognized value as a generic conflict and rely on `message`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name for the credential provider pool. Must be unique among the
    #   pools that currently exist in your account. You can change it later
    #   with UpdateCredentialProviderPool.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   SDK auto-populates; enables safe retries.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   How cached tokens are encrypted at rest for the providers in this
    #   pool. Omit to encrypt with a service-owned key. Each provider in the
    #   pool uses this configuration unless it overrides it with a customer
    #   managed key of its own.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] identity_center_configuration
    #   Links a credential provider pool to an IAM Identity Center instance,
    #   so that providers in the pool can issue credentials for the identity
    #   in the caller's Identity Center session. A pool can be associated
    #   with at most one instance. Associating an instance creates an
    #   Identity Center application that the pool owns; every provider in
    #   the pool reports that same application.
    #   @return [Types::IdentityCenterConfiguration]
    #
    # @!attribute [rw] tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CreateCredentialProviderPoolRequest AWS API Documentation
    #
    class CreateCredentialProviderPoolRequest < Struct.new(
      :name,
      :client_token,
      :encryption_configuration,
      :identity_center_configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_arn
    #   Amazon Resource Name of a credential provider pool.
    #   Service-generated and stable for the life of the pool. Use it in IAM
    #   policies and anywhere an operation accepts a pool identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider pool. Must be unique among the
    #   pools that currently exist in your account, and can be changed after
    #   creation with UpdateCredentialProviderPool. A deleted pool's name
    #   becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a resource. Create, update, and delete are
    #   asynchronous: the operation returns immediately with a transitional
    #   status, and the resource reaches `READY` or `FAILED` on its own.
    #   Poll with the matching `Get` operation to observe the transition.
    #   New values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   How cached tokens are encrypted at rest for the providers in this
    #   pool. Omit to encrypt with a service-owned key. Each provider in the
    #   pool uses this configuration unless it overrides it with a customer
    #   managed key of its own.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] identity_center_configuration
    #   Links a credential provider pool to an IAM Identity Center instance,
    #   so that providers in the pool can issue credentials for the identity
    #   in the caller's Identity Center session. A pool can be associated
    #   with at most one instance. Associating an instance creates an
    #   Identity Center application that the pool owns; every provider in
    #   the pool reports that same application.
    #   @return [Types::IdentityCenterConfiguration]
    #
    # @!attribute [rw] identity_center_application_arn
    #   Amazon Resource Name of the IAM Identity Center application created
    #   for a pool. Service-generated and read-only. It is created when an
    #   Identity Center instance is associated with the pool and deleted
    #   when the association is removed. Because the application belongs to
    #   the pool, every credential provider in that pool reports the same
    #   value.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the pool was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the pool was last modified. Equal to `createdAt` until the
    #   first successful update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CreateCredentialProviderPoolResponse AWS API Documentation
    #
    class CreateCredentialProviderPoolResponse < Struct.new(
      :credential_provider_pool_arn,
      :credential_provider_pool_id,
      :name,
      :status,
      :encryption_configuration,
      :identity_center_configuration,
      :identity_center_application_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's
    #   ARN or its service-generated ID; both refer to the same pool.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name for the credential provider. Must be unique among the
    #   providers that currently exist in the same pool. You can change it
    #   later with UpdateCredentialProvider.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   SDK-populated idempotency token for safe retries.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration_input
    #   Type-specific input configuration. Exactly one member must be set.
    #   @return [Types::CredentialProviderConfigurationInput]
    #
    # @!attribute [rw] tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CreateCredentialProviderRequest AWS API Documentation
    #
    class CreateCredentialProviderRequest < Struct.new(
      :credential_provider_pool_identifier,
      :name,
      :client_token,
      :provider_configuration_input,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of a credential provider. Service-generated and
    #   stable for the life of the provider. The ARN embeds the parent pool,
    #   so it identifies the provider on its own without a separate pool
    #   identifier. Use it in IAM policies and anywhere an operation accepts
    #   a credential provider identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_id
    #   Service-generated identifier of a credential provider. Opaque and
    #   stable for the life of the provider, and unique within its parent
    #   pool. Accepted anywhere an operation takes a provider identifier, in
    #   place of the provider's ARN.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider. Must be unique among the
    #   providers that currently exist in the same pool, and can be changed
    #   after creation with UpdateCredentialProvider. A deleted provider's
    #   name becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The kind of credential a provider obtains and the configuration it
    #   requires. Fixed when the provider is created and cannot be changed
    #   by a later update. New values may be added over time.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a credential provider. Create, update, and
    #   delete are asynchronous: the operation returns immediately with a
    #   transitional status, and the provider reaches `READY` or `FAILED` on
    #   its own. Poll `GetCredentialProvider` to observe the transition. New
    #   values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   Type-specific resolved configuration with redacted secrets.
    #   @return [Types::CredentialProviderConfigurationOutput]
    #
    # @!attribute [rw] status_reason
    #   Explains why a resource is in a non-terminal status (e.g., FAILED,
    #   DELETING).
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the credential provider was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the credential provider was last modified. Equal to `createdAt`
    #   until the first successful update.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CreateCredentialProviderResponse AWS API Documentation
    #
    class CreateCredentialProviderResponse < Struct.new(
      :credential_provider_arn,
      :credential_provider_id,
      :credential_provider_pool_id,
      :name,
      :provider_type,
      :status,
      :provider_configuration,
      :status_reason,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Selects this provider's own stored end-user token as the exchange
    # subject. Takes no parameters.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CredentialBrokerSelfSubjectTokenSource AWS API Documentation
    #
    class CredentialBrokerSelfSubjectTokenSource < Aws::EmptyStructure; end

    # Credential provider input configuration. Exactly one member is set
    # based on the provider type. The same shape is used for create and
    # update: on create the service requires the type-specific fields
    # (enforced in the business layer); on update every field is optional
    # and an omitted field is left unchanged (partial update).
    #
    # @note CredentialProviderConfigurationInput is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] oauth_configuration
    #   OAuth / OIDC configuration.
    #   @return [Types::OAuthCredentialProviderConfigurationInput]
    #
    # @!attribute [rw] api_key_configuration
    #   API key configuration.
    #   @return [Types::ApiKeyCredentialProviderConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CredentialProviderConfigurationInput AWS API Documentation
    #
    class CredentialProviderConfigurationInput < Struct.new(
      :oauth_configuration,
      :api_key_configuration,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class OauthConfiguration < CredentialProviderConfigurationInput; end
      class ApiKeyConfiguration < CredentialProviderConfigurationInput; end
      class Unknown < CredentialProviderConfigurationInput; end
    end

    # Type-specific output configuration. The member that is set matches the
    # provider type.
    #
    # @note CredentialProviderConfigurationOutput is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CredentialProviderConfigurationOutput corresponding to the set member.
    #
    # @!attribute [rw] oauth_configuration
    #   Configuration of an OAuth credential provider.
    #   @return [Types::OAuthCredentialProviderConfigurationOutput]
    #
    # @!attribute [rw] api_key_configuration
    #   Configuration of an API key credential provider, with the key
    #   reported as a Secrets Manager ARN rather than a value.
    #   @return [Types::ApiKeyCredentialProviderConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CredentialProviderConfigurationOutput AWS API Documentation
    #
    class CredentialProviderConfigurationOutput < Struct.new(
      :oauth_configuration,
      :api_key_configuration,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class OauthConfiguration < CredentialProviderConfigurationOutput; end
      class ApiKeyConfiguration < CredentialProviderConfigurationOutput; end
      class Unknown < CredentialProviderConfigurationOutput; end
    end

    # Summary of a credential provider pool as returned by
    # ListCredentialProviderPools. Omits the pool's encryption and IAM
    # Identity Center configuration; call GetCredentialProviderPool for a
    # single pool's full detail.
    #
    # @!attribute [rw] credential_provider_pool_arn
    #   Amazon Resource Name of a credential provider pool.
    #   Service-generated and stable for the life of the pool. Use it in IAM
    #   policies and anywhere an operation accepts a pool identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider pool. Must be unique among the
    #   pools that currently exist in your account, and can be changed after
    #   creation with UpdateCredentialProviderPool. A deleted pool's name
    #   becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a resource. Create, update, and delete are
    #   asynchronous: the operation returns immediately with a transitional
    #   status, and the resource reaches `READY` or `FAILED` on its own.
    #   Poll with the matching `Get` operation to observe the transition.
    #   New values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the pool was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the pool was last modified. Equal to `createdAt` until the
    #   first successful update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CredentialProviderPoolSummary AWS API Documentation
    #
    class CredentialProviderPoolSummary < Struct.new(
      :credential_provider_pool_arn,
      :credential_provider_pool_id,
      :name,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a credential provider as returned by
    # ListCredentialProviders. Omits the provider's type-specific
    # configuration; call GetCredentialProvider for a single provider's
    # full detail.
    #
    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of a credential provider. Service-generated and
    #   stable for the life of the provider. The ARN embeds the parent pool,
    #   so it identifies the provider on its own without a separate pool
    #   identifier. Use it in IAM policies and anywhere an operation accepts
    #   a credential provider identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_id
    #   Service-generated identifier of a credential provider. Opaque and
    #   stable for the life of the provider, and unique within its parent
    #   pool. Accepted anywhere an operation takes a provider identifier, in
    #   place of the provider's ARN.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider. Must be unique among the
    #   providers that currently exist in the same pool, and can be changed
    #   after creation with UpdateCredentialProvider. A deleted provider's
    #   name becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The kind of credential a provider obtains and the configuration it
    #   requires. Fixed when the provider is created and cannot be changed
    #   by a later update. New values may be added over time.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a credential provider. Create, update, and
    #   delete are asynchronous: the operation returns immediately with a
    #   transitional status, and the provider reaches `READY` or `FAILED` on
    #   its own. Poll `GetCredentialProvider` to observe the transition. New
    #   values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Explains why a resource is in a non-terminal status (e.g., FAILED,
    #   DELETING).
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the credential provider was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the credential provider was last modified. Equal to `createdAt`
    #   until the first successful update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CredentialProviderSummary AWS API Documentation
    #
    class CredentialProviderSummary < Struct.new(
      :credential_provider_arn,
      :credential_provider_id,
      :credential_provider_pool_id,
      :name,
      :provider_type,
      :status,
      :status_reason,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from an OAuth
    # authorization server the service has no built-in knowledge of. Because
    # nothing can be inferred about the server, `oauthDiscovery` is required
    # so its endpoints are either discovered or stated.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   Configures on-behalf-of token exchange (RFC 8693) for a credential
    #   provider, so the provider can trade a token identifying a user for a
    #   token scoped to another audience while preserving that user's
    #   identity. Supply this to enable the `TOKEN_EXCHANGE` grant; omit it
    #   on update to leave the existing exchange configuration unchanged.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CustomOAuthConfigurationInput AWS API Documentation
    #
    class CustomOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration,
      :oauth_discovery,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The stored configuration of a provider for any other OAuth
    # authorization server.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   The provider's on-behalf-of token exchange configuration as stored,
    #   with client secrets reported as Secrets Manager ARNs rather than
    #   values. Present only when the provider is configured for token
    #   exchange.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CustomOAuthConfigurationOutput AWS API Documentation
    #
    class CustomOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Encryption with a KMS key that you own and manage, rather than one
    # owned by the service.
    #
    # @!attribute [rw] kms_key_identifier
    #   Identifier of the customer-managed KMS key used to encrypt cached
    #   tokens. Accepts a key ARN (`...:key/<id>`), an alias ARN
    #   (`...:alias/<name>`), or a bare alias name (`alias/<name>`). Any
    #   alias is dereferenced to its underlying key ARN via
    #   `kms:DescribeKey` at create/update time, and only the resolved key
    #   ARN is persisted and returned, a KMS alias is a mutable pointer, so
    #   pinning the key ARN keeps the configuration stable. A bare alias
    #   name resolves in the caller's own account and Region; to reference
    #   a key in a different account (cross-account), supply a full key ARN
    #   or alias ARN so the account is explicit.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/CustomerManagedEncryption AWS API Documentation
    #
    class CustomerManagedEncryption < Struct.new(
      :kms_key_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's
    #   ARN or its service-generated ID; both refer to the same pool.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/DeleteCredentialProviderPoolRequest AWS API Documentation
    #
    class DeleteCredentialProviderPoolRequest < Struct.new(
      :credential_provider_pool_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_arn
    #   Amazon Resource Name of a credential provider pool.
    #   Service-generated and stable for the life of the pool. Use it in IAM
    #   policies and anywhere an operation accepts a pool identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Delete is asynchronous; the pool transitions to DELETING.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/DeleteCredentialProviderPoolResponse AWS API Documentation
    #
    class DeleteCredentialProviderPoolResponse < Struct.new(
      :credential_provider_pool_arn,
      :credential_provider_pool_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's
    #   ARN or its service-generated ID; both refer to the same pool.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_identifier
    #   Identifies a credential provider. Accepts either the provider's ARN
    #   or its service-generated ID; both refer to the same provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/DeleteCredentialProviderRequest AWS API Documentation
    #
    class DeleteCredentialProviderRequest < Struct.new(
      :credential_provider_pool_identifier,
      :credential_provider_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of a credential provider. Service-generated and
    #   stable for the life of the provider. The ARN embeds the parent pool,
    #   so it identifies the provider on its own without a separate pool
    #   identifier. Use it in IAM policies and anywhere an operation accepts
    #   a credential provider identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_id
    #   Service-generated identifier of a credential provider. Opaque and
    #   stable for the life of the provider, and unique within its parent
    #   pool. Accepted anywhere an operation takes a provider identifier, in
    #   place of the provider's ARN.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The kind of credential a provider obtains and the configuration it
    #   requires. Fixed when the provider is created and cannot be changed
    #   by a later update. New values may be added over time.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The provider transitions to DELETING while asynchronous cleanup
    #   completes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/DeleteCredentialProviderResponse AWS API Documentation
    #
    class DeleteCredentialProviderResponse < Struct.new(
      :credential_provider_arn,
      :credential_provider_id,
      :credential_provider_pool_id,
      :provider_type,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # How cached tokens are encrypted at rest. Set exactly one member: a
    # customer-managed configuration must name a KMS key, and a
    # service-managed configuration takes no parameters.
    #
    # @note EncryptionConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note EncryptionConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of EncryptionConfiguration corresponding to the set member.
    #
    # @!attribute [rw] customer_managed
    #   Encrypt with a customer managed KMS key that you own.
    #   @return [Types::CustomerManagedEncryption]
    #
    # @!attribute [rw] service_managed
    #   Encrypt with a service-owned, AWS-managed key. Carries no
    #   parameters.
    #   @return [Types::Unit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/EncryptionConfiguration AWS API Documentation
    #
    class EncryptionConfiguration < Struct.new(
      :customer_managed,
      :service_managed,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CustomerManaged < EncryptionConfiguration; end
      class ServiceManaged < EncryptionConfiguration; end
      class Unknown < EncryptionConfiguration; end
    end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's
    #   ARN or its service-generated ID; both refer to the same pool.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GetCredentialProviderPoolRequest AWS API Documentation
    #
    class GetCredentialProviderPoolRequest < Struct.new(
      :credential_provider_pool_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_arn
    #   Amazon Resource Name of a credential provider pool.
    #   Service-generated and stable for the life of the pool. Use it in IAM
    #   policies and anywhere an operation accepts a pool identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider pool. Must be unique among the
    #   pools that currently exist in your account, and can be changed after
    #   creation with UpdateCredentialProviderPool. A deleted pool's name
    #   becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a resource. Create, update, and delete are
    #   asynchronous: the operation returns immediately with a transitional
    #   status, and the resource reaches `READY` or `FAILED` on its own.
    #   Poll with the matching `Get` operation to observe the transition.
    #   New values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   How cached tokens are encrypted at rest for the providers in this
    #   pool. Omit to encrypt with a service-owned key. Each provider in the
    #   pool uses this configuration unless it overrides it with a customer
    #   managed key of its own.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] identity_center_configuration
    #   Links a credential provider pool to an IAM Identity Center instance,
    #   so that providers in the pool can issue credentials for the identity
    #   in the caller's Identity Center session. A pool can be associated
    #   with at most one instance. Associating an instance creates an
    #   Identity Center application that the pool owns; every provider in
    #   the pool reports that same application.
    #   @return [Types::IdentityCenterConfiguration]
    #
    # @!attribute [rw] identity_center_application_arn
    #   Amazon Resource Name of the IAM Identity Center application created
    #   for a pool. Service-generated and read-only. It is created when an
    #   Identity Center instance is associated with the pool and deleted
    #   when the association is removed. Because the application belongs to
    #   the pool, every credential provider in that pool reports the same
    #   value.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Present when status = FAILED.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the pool was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the pool was last modified. Equal to `createdAt` until the
    #   first successful update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GetCredentialProviderPoolResponse AWS API Documentation
    #
    class GetCredentialProviderPoolResponse < Struct.new(
      :credential_provider_pool_arn,
      :credential_provider_pool_id,
      :name,
      :status,
      :encryption_configuration,
      :identity_center_configuration,
      :identity_center_application_arn,
      :status_reason,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's
    #   ARN or its service-generated ID; both refer to the same pool.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_identifier
    #   Identifies a credential provider. Accepts either the provider's ARN
    #   or its service-generated ID; both refer to the same provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GetCredentialProviderRequest AWS API Documentation
    #
    class GetCredentialProviderRequest < Struct.new(
      :credential_provider_pool_identifier,
      :credential_provider_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of a credential provider. Service-generated and
    #   stable for the life of the provider. The ARN embeds the parent pool,
    #   so it identifies the provider on its own without a separate pool
    #   identifier. Use it in IAM policies and anywhere an operation accepts
    #   a credential provider identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_id
    #   Service-generated identifier of a credential provider. Opaque and
    #   stable for the life of the provider, and unique within its parent
    #   pool. Accepted anywhere an operation takes a provider identifier, in
    #   place of the provider's ARN.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider. Must be unique among the
    #   providers that currently exist in the same pool, and can be changed
    #   after creation with UpdateCredentialProvider. A deleted provider's
    #   name becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The kind of credential a provider obtains and the configuration it
    #   requires. Fixed when the provider is created and cannot be changed
    #   by a later update. New values may be added over time.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a credential provider. Create, update, and
    #   delete are asynchronous: the operation returns immediately with a
    #   transitional status, and the provider reaches `READY` or `FAILED` on
    #   its own. Poll `GetCredentialProvider` to observe the transition. New
    #   values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   Type-specific configuration. The member that is set matches
    #   providerType.
    #   @return [Types::CredentialProviderConfigurationOutput]
    #
    # @!attribute [rw] status_reason
    #   Explains why a resource is in a non-terminal status (e.g., FAILED,
    #   DELETING).
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the credential provider was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the credential provider was last modified. Equal to `createdAt`
    #   until the first successful update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GetCredentialProviderResponse AWS API Documentation
    #
    class GetCredentialProviderResponse < Struct.new(
      :credential_provider_arn,
      :credential_provider_id,
      :credential_provider_pool_id,
      :name,
      :provider_type,
      :status,
      :provider_configuration,
      :status_reason,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from GitHub.
    # GitHub's OAuth endpoints are known to the service, so only client
    # credentials are required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GithubOAuthConfigurationInput AWS API Documentation
    #
    class GithubOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A GitHub provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GithubOAuthConfigurationOutput AWS API Documentation
    #
    class GithubOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from Google.
    # Google's OAuth endpoints are known to the service, so only client
    # credentials are required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GoogleOAuthConfigurationInput AWS API Documentation
    #
    class GoogleOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A Google provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/GoogleOAuthConfigurationOutput AWS API Documentation
    #
    class GoogleOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Links a credential provider pool to an IAM Identity Center instance,
    # so that providers in the pool can issue credentials for the identity
    # in the caller's Identity Center session. A pool can be associated
    # with at most one instance. Associating an instance creates an Identity
    # Center application that the pool owns; every provider in the pool
    # reports that same application.
    #
    # @!attribute [rw] idc_instance_arn
    #   Amazon Resource Name of the IAM Identity Center instance to
    #   associate with a pool. The instance must already exist and be in the
    #   same Region as the pool.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/IdentityCenterConfiguration AWS API Documentation
    #
    class IdentityCenterConfiguration < Struct.new(
      :idc_instance_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Union describing the Identity Center action to take during
    # UpdateCredentialProviderPool. Omit the field entirely to preserve the
    # existing binding (no-op).
    #
    # @note IdentityCenterUpdate is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] associate
    #   Associate Identity Center with the pool using the provided
    #   configuration.
    #   @return [Types::IdentityCenterConfiguration]
    #
    # @!attribute [rw] disassociate
    #   Disassociate Identity Center from the pool. The existing application
    #   is deleted.
    #   @return [Types::Unit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/IdentityCenterUpdate AWS API Documentation
    #
    class IdentityCenterUpdate < Struct.new(
      :associate,
      :disassociate,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Associate < IdentityCenterUpdate; end
      class Disassociate < IdentityCenterUpdate; end
      class Unknown < IdentityCenterUpdate; end
    end

    # The request failed because of an unexpected error in the service.
    # Whether the request took effect is undefined, so for a create or
    # update, read the resource back before retrying. Retryable: the same
    # request may succeed later.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before retrying. If this field is
    #   absent, retry with exponential backoff.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from LinkedIn.
    # LinkedIn's OAuth endpoints are known to the service, so only client
    # credentials are required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/LinkedinOAuthConfigurationInput AWS API Documentation
    #
    class LinkedinOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A LinkedIn provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/LinkedinOAuthConfigurationOutput AWS API Documentation
    #
    class LinkedinOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name_contains
    #   Return only pools whose name contains this substring. Matching is
    #   case-sensitive. Omit to return pools of any name.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Continues a previous `ListCredentialProviderPools` call. Set it to
    #   the `nextToken` the previous response returned, passed back
    #   unchanged. Valid only when you received a `nextToken`; there is no
    #   dedicated error for a token that is invalid or no longer current, so
    #   one is rejected as `ValidationException`.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of pools to return in one page. The service might
    #   return fewer than the number you request even when more results are
    #   available, so check `nextToken` on every response rather than
    #   inferring from the number of items returned.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListCredentialProviderPoolsRequest AWS API Documentation
    #
    class ListCredentialProviderPoolsRequest < Struct.new(
      :name_contains,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A page of credential provider pools, each a summary that omits the
    #   pool's encryption and IAM Identity Center configuration. Empty when
    #   the account has no pools, or none that match the requested filter.
    #   @return [Array<Types::CredentialProviderPoolSummary>]
    #
    # @!attribute [rw] next_token
    #   Present when more results are available than this response contains;
    #   absent on the last page. Call `ListCredentialProviderPools` again
    #   with this value to get the next page, and repeat until a response
    #   comes back without a `nextToken`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListCredentialProviderPoolsResponse AWS API Documentation
    #
    class ListCredentialProviderPoolsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Parent pool identifier. Accepts an ARN or service-generated ID.
    #   @return [String]
    #
    # @!attribute [rw] name_contains
    #   Return only providers whose name contains this substring. Matching
    #   is case-sensitive. Omit to return providers of any name.
    #   @return [String]
    #
    # @!attribute [rw] provider_types
    #   Provider types to include. When omitted, all provider types are
    #   returned.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of providers to return in one page. The service
    #   might return fewer than the number you request even when more
    #   results are available, so check `nextToken` on every response rather
    #   than inferring from the number of items returned.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Continues a previous `ListCredentialProviders` call. Set it to the
    #   `nextToken` the previous response returned, passed back unchanged.
    #   Valid only when you received a `nextToken`; there is no dedicated
    #   error for a token that is invalid or no longer current, so one is
    #   rejected as `ValidationException`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListCredentialProvidersRequest AWS API Documentation
    #
    class ListCredentialProvidersRequest < Struct.new(
      :credential_provider_pool_identifier,
      :name_contains,
      :provider_types,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   A page of credential providers, each a summary that omits the
    #   provider's type-specific configuration. Empty when the pool
    #   contains no providers, or none that match the requested filters.
    #   @return [Array<Types::CredentialProviderSummary>]
    #
    # @!attribute [rw] next_token
    #   Present when more results are available than this response contains;
    #   absent on the last page. Call `ListCredentialProviders` again with
    #   this value to get the next page, and repeat until a response comes
    #   back without a `nextToken`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListCredentialProvidersResponse AWS API Documentation
    #
    class ListCredentialProvidersResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   Amazon Resource Name of a taggable resource, either a credential
    #   provider pool or a credential provider within a pool.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from Microsoft Entra
    # ID. Supply `tenantId` to target a specific tenant's endpoints.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @!attribute [rw] tenant_id
    #   Entra tenant. Resolves into tenant-specific discovery endpoints.
    #   @return [String]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   Configures on-behalf-of token exchange (RFC 8693) for a credential
    #   provider, so the provider can trade a token identifying a user for a
    #   token scoped to another audience while preserving that user's
    #   identity. Supply this to enable the `TOKEN_EXCHANGE` grant; omit it
    #   on update to leave the existing exchange configuration unchanged.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/MicrosoftOAuthConfigurationInput AWS API Documentation
    #
    class MicrosoftOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration,
      :tenant_id,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A Microsoft Entra ID provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   The provider's on-behalf-of token exchange configuration as stored,
    #   with client secrets reported as Secrets Manager ARNs rather than
    #   values. Present only when the provider is configured for token
    #   exchange.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/MicrosoftOAuthConfigurationOutput AWS API Documentation
    #
    class MicrosoftOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # OAuth credential provider input configuration. On create,
    # allowedGrantTypes and vendorConfigurationInput are required (enforced
    # by the service). On update every field is optional; omit a field to
    # leave it unchanged, and the supplied vendor member must match the
    # provider's existing vendor type.
    #
    # @!attribute [rw] allowed_grant_types
    #   The grant types this provider is allowed to use. Required on create;
    #   omit on update to leave unchanged.
    #   @return [Array<String>]
    #
    # @!attribute [rw] vendor_configuration_input
    #   Vendor-specific OAuth configuration (GitHub, Google, custom, and
    #   others). Required on create; omit on update to leave unchanged.
    #   @return [Types::OAuthVendorConfigurationInput]
    #
    # @!attribute [rw] allowed_session_binding_urls
    #   Return URLs this provider accepts at the end of a user consent flow.
    #   Required when allowedGrantTypes includes AUTHORIZATION\_CODE.
    #   @return [Array<String>]
    #
    # @!attribute [rw] provider_encryption_configuration
    #   Overrides the pool-level customer-managed KMS key. Omit to leave the
    #   current encryption configuration unchanged.
    #   @return [Types::ProviderEncryptionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OAuthCredentialProviderConfigurationInput AWS API Documentation
    #
    class OAuthCredentialProviderConfigurationInput < Struct.new(
      :allowed_grant_types,
      :vendor_configuration_input,
      :allowed_session_binding_urls,
      :provider_encryption_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Resolved OAuth configuration with redacted client authentication
    # details.
    #
    # @!attribute [rw] allowed_grant_types
    #   The grant types this credential provider is allowed to use. A token
    #   request naming a grant that is not in this list is rejected.
    #   @return [Array<String>]
    #
    # @!attribute [rw] vendor_configuration_output
    #   Resolved discovery and redacted client authentication details.
    #   @return [Types::OAuthVendorConfigurationOutput]
    #
    # @!attribute [rw] encryption_configuration
    #   How cached tokens are encrypted at rest. Set exactly one member: a
    #   customer-managed configuration must name a KMS key, and a
    #   service-managed configuration takes no parameters.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] encryption_source
    #   Whether encryptionConfiguration comes from the pool or the provider
    #   override.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_application_arn
    #   Amazon Resource Name of the IAM Identity Center application created
    #   for a pool. Service-generated and read-only. It is created when an
    #   Identity Center instance is associated with the pool and deleted
    #   when the association is removed. Because the application belongs to
    #   the pool, every credential provider in that pool reports the same
    #   value.
    #   @return [String]
    #
    # @!attribute [rw] idc_instance_arn
    #   Amazon Resource Name of the IAM Identity Center instance to
    #   associate with a pool. The instance must already exist and be in the
    #   same Region as the pool.
    #   @return [String]
    #
    # @!attribute [rw] allowed_session_binding_urls
    #   The return URLs this provider accepts at the end of a user consent
    #   flow, as configured at creation. Present only when the provider
    #   allows the AUTHORIZATION\_CODE grant.
    #   @return [Array<String>]
    #
    # @!attribute [rw] callback_urls
    #   Redirect URIs to register with the authorization server as allowed
    #   callbacks for this provider. These are the URLs the authorization
    #   server redirects a user to after they complete the authorization
    #   flow. Present only when the provider allows the AUTHORIZATION\_CODE
    #   grant.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OAuthCredentialProviderConfigurationOutput AWS API Documentation
    #
    class OAuthCredentialProviderConfigurationOutput < Struct.new(
      :allowed_grant_types,
      :vendor_configuration_output,
      :encryption_configuration,
      :encryption_source,
      :identity_center_application_arn,
      :idc_instance_arn,
      :allowed_session_binding_urls,
      :callback_urls)
      SENSITIVE = []
      include Aws::Structure
    end

    # How the authorization server's OAuth endpoints are determined. Set
    # exactly one member: give a discovery URL and let the service fetch the
    # endpoints, or state the endpoints yourself. On reads, this reports the
    # endpoints the service resolved and is using.
    #
    # @note OAuthDiscovery is a union - when making an API calls you must set exactly one of the members.
    #
    # @note OAuthDiscovery is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of OAuthDiscovery corresponding to the set member.
    #
    # @!attribute [rw] discovery_url
    #   URL of the authorization server's discovery document. The service
    #   fetches it and resolves the endpoints from it.
    #   @return [String]
    #
    # @!attribute [rw] authorization_server_metadata
    #   The authorization server's endpoints, supplied explicitly instead
    #   of discovered.
    #   @return [Types::AuthorizationServerMetadata]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OAuthDiscovery AWS API Documentation
    #
    class OAuthDiscovery < Struct.new(
      :discovery_url,
      :authorization_server_metadata,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DiscoveryUrl < OAuthDiscovery; end
      class AuthorizationServerMetadata < OAuthDiscovery; end
      class Unknown < OAuthDiscovery; end
    end

    # Identifies the authorization server a credential provider talks to,
    # and carries the settings that server needs. Set exactly one member;
    # the member you choose fixes the provider's vendor, which cannot be
    # changed afterwards. Well-known vendors resolve their own OAuth
    # endpoints, so you supply only client credentials and any
    # tenant-specific detail. Use `customConfiguration` for any other OAuth
    # authorization server.
    #
    # @note OAuthVendorConfigurationInput is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] github_configuration
    #   Configuration for GitHub.
    #   @return [Types::GithubOAuthConfigurationInput]
    #
    # @!attribute [rw] google_configuration
    #   Configuration for Google.
    #   @return [Types::GoogleOAuthConfigurationInput]
    #
    # @!attribute [rw] cognito_configuration
    #   Configuration for an Amazon Cognito user pool.
    #   @return [Types::CognitoOAuthConfigurationInput]
    #
    # @!attribute [rw] microsoft_configuration
    #   Configuration for Microsoft Entra ID.
    #   @return [Types::MicrosoftOAuthConfigurationInput]
    #
    # @!attribute [rw] atlassian_configuration
    #   Configuration for Atlassian.
    #   @return [Types::AtlassianOAuthConfigurationInput]
    #
    # @!attribute [rw] okta_configuration
    #   Configuration for Okta.
    #   @return [Types::OktaOAuthConfigurationInput]
    #
    # @!attribute [rw] slack_configuration
    #   Configuration for Slack.
    #   @return [Types::SlackOAuthConfigurationInput]
    #
    # @!attribute [rw] salesforce_configuration
    #   Configuration for Salesforce.
    #   @return [Types::SalesforceOAuthConfigurationInput]
    #
    # @!attribute [rw] linkedin_configuration
    #   Configuration for LinkedIn.
    #   @return [Types::LinkedinOAuthConfigurationInput]
    #
    # @!attribute [rw] custom_configuration
    #   Configuration for any other OAuth authorization server, whose
    #   endpoints you supply.
    #   @return [Types::CustomOAuthConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OAuthVendorConfigurationInput AWS API Documentation
    #
    class OAuthVendorConfigurationInput < Struct.new(
      :github_configuration,
      :google_configuration,
      :cognito_configuration,
      :microsoft_configuration,
      :atlassian_configuration,
      :okta_configuration,
      :slack_configuration,
      :salesforce_configuration,
      :linkedin_configuration,
      :custom_configuration,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GithubConfiguration < OAuthVendorConfigurationInput; end
      class GoogleConfiguration < OAuthVendorConfigurationInput; end
      class CognitoConfiguration < OAuthVendorConfigurationInput; end
      class MicrosoftConfiguration < OAuthVendorConfigurationInput; end
      class AtlassianConfiguration < OAuthVendorConfigurationInput; end
      class OktaConfiguration < OAuthVendorConfigurationInput; end
      class SlackConfiguration < OAuthVendorConfigurationInput; end
      class SalesforceConfiguration < OAuthVendorConfigurationInput; end
      class LinkedinConfiguration < OAuthVendorConfigurationInput; end
      class CustomConfiguration < OAuthVendorConfigurationInput; end
      class Unknown < OAuthVendorConfigurationInput; end
    end

    # A provider's vendor configuration as stored. The member that is set
    # matches the provider's vendor, which is fixed at creation. Each
    # member reports the OAuth endpoints the service resolved, and reports
    # client secrets as Secrets Manager ARNs rather than values.
    #
    # @note OAuthVendorConfigurationOutput is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of OAuthVendorConfigurationOutput corresponding to the set member.
    #
    # @!attribute [rw] github_configuration
    #   Configuration of a GitHub provider.
    #   @return [Types::GithubOAuthConfigurationOutput]
    #
    # @!attribute [rw] google_configuration
    #   Configuration of a Google provider.
    #   @return [Types::GoogleOAuthConfigurationOutput]
    #
    # @!attribute [rw] cognito_configuration
    #   Configuration of an Amazon Cognito provider.
    #   @return [Types::CognitoOAuthConfigurationOutput]
    #
    # @!attribute [rw] microsoft_configuration
    #   Configuration of a Microsoft Entra ID provider.
    #   @return [Types::MicrosoftOAuthConfigurationOutput]
    #
    # @!attribute [rw] atlassian_configuration
    #   Configuration of an Atlassian provider.
    #   @return [Types::AtlassianOAuthConfigurationOutput]
    #
    # @!attribute [rw] okta_configuration
    #   Configuration of an Okta provider.
    #   @return [Types::OktaOAuthConfigurationOutput]
    #
    # @!attribute [rw] slack_configuration
    #   Configuration of a Slack provider.
    #   @return [Types::SlackOAuthConfigurationOutput]
    #
    # @!attribute [rw] salesforce_configuration
    #   Configuration of a Salesforce provider.
    #   @return [Types::SalesforceOAuthConfigurationOutput]
    #
    # @!attribute [rw] linkedin_configuration
    #   Configuration of a LinkedIn provider.
    #   @return [Types::LinkedinOAuthConfigurationOutput]
    #
    # @!attribute [rw] custom_configuration
    #   Configuration of a provider for any other OAuth authorization
    #   server.
    #   @return [Types::CustomOAuthConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OAuthVendorConfigurationOutput AWS API Documentation
    #
    class OAuthVendorConfigurationOutput < Struct.new(
      :github_configuration,
      :google_configuration,
      :cognito_configuration,
      :microsoft_configuration,
      :atlassian_configuration,
      :okta_configuration,
      :slack_configuration,
      :salesforce_configuration,
      :linkedin_configuration,
      :custom_configuration,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GithubConfiguration < OAuthVendorConfigurationOutput; end
      class GoogleConfiguration < OAuthVendorConfigurationOutput; end
      class CognitoConfiguration < OAuthVendorConfigurationOutput; end
      class MicrosoftConfiguration < OAuthVendorConfigurationOutput; end
      class AtlassianConfiguration < OAuthVendorConfigurationOutput; end
      class OktaConfiguration < OAuthVendorConfigurationOutput; end
      class SlackConfiguration < OAuthVendorConfigurationOutput; end
      class SalesforceConfiguration < OAuthVendorConfigurationOutput; end
      class LinkedinConfiguration < OAuthVendorConfigurationOutput; end
      class CustomConfiguration < OAuthVendorConfigurationOutput; end
      class Unknown < OAuthVendorConfigurationOutput; end
    end

    # Settings for a provider that obtains credentials from Okta. The Okta
    # organization's domain determines its endpoints, so `oktaDomain` is
    # required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @!attribute [rw] okta_domain
    #   Okta org domain (e.g. "mycompany.okta.com"). Resolves per-tenant
    #   endpoints.
    #   @return [String]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   Configures on-behalf-of token exchange (RFC 8693) for a credential
    #   provider, so the provider can trade a token identifying a user for a
    #   token scoped to another audience while preserving that user's
    #   identity. Supply this to enable the `TOKEN_EXCHANGE` grant; omit it
    #   on update to leave the existing exchange configuration unchanged.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OktaOAuthConfigurationInput AWS API Documentation
    #
    class OktaOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration,
      :okta_domain,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # An Okta provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   The provider's on-behalf-of token exchange configuration as stored,
    #   with client secrets reported as Secrets Manager ARNs rather than
    #   values. Present only when the provider is configured for token
    #   exchange.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OktaOAuthConfigurationOutput AWS API Documentation
    #
    class OktaOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configures on-behalf-of token exchange (RFC 8693) for a credential
    # provider, so the provider can trade a token identifying a user for a
    # token scoped to another audience while preserving that user's
    # identity. Supply this to enable the `TOKEN_EXCHANGE` grant; omit it on
    # update to leave the existing exchange configuration unchanged.
    #
    # @!attribute [rw] subject_token_source
    #   Where an on-behalf-of token exchange gets the subject token. The
    #   token identifying the user the exchanged token will represent. Set
    #   exactly one member.
    #   @return [Types::SubjectTokenSourceConfiguration]
    #
    # @!attribute [rw] token_exchange_actor_configuration
    #   The actor presented alongside the subject in a token exchange, the
    #   party acting on the user's behalf. Omit to send no actor token.
    #   @return [Types::TokenExchangeActorConfigurationInput]
    #
    # @!attribute [rw] token_exchange_requester_configuration
    #   How the provider authenticates to the authorization server when
    #   making the token exchange request. Set exactly one member. This is
    #   separate from the provider's main client, so an exchange can
    #   present a different client than the one used to obtain the subject
    #   token.
    #   @return [Types::TokenExchangeRequesterConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OnBehalfOfTokenExchangeConfigurationInput AWS API Documentation
    #
    class OnBehalfOfTokenExchangeConfigurationInput < Struct.new(
      :subject_token_source,
      :token_exchange_actor_configuration,
      :token_exchange_requester_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The provider's on-behalf-of token exchange configuration as stored,
    # with client secrets reported as Secrets Manager ARNs rather than
    # values. Present only when the provider is configured for token
    # exchange.
    #
    # @!attribute [rw] subject_token_source
    #   Where an on-behalf-of token exchange gets the subject token. The
    #   token identifying the user the exchanged token will represent. Set
    #   exactly one member.
    #   @return [Types::SubjectTokenSourceConfiguration]
    #
    # @!attribute [rw] token_exchange_actor_configuration
    #   The actor presented alongside the subject in a token exchange, the
    #   party acting on the user's behalf. Omit to send no actor token.
    #   @return [Types::TokenExchangeActorConfigurationOutput]
    #
    # @!attribute [rw] token_exchange_requester_configuration
    #   How the provider authenticates to the authorization server when
    #   making the token exchange request. Set exactly one member. This is
    #   separate from the provider's main client, so an exchange can
    #   present a different client than the one used to obtain the subject
    #   token.
    #   @return [Types::TokenExchangeRequesterConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/OnBehalfOfTokenExchangeConfigurationOutput AWS API Documentation
    #
    class OnBehalfOfTokenExchangeConfigurationOutput < Struct.new(
      :subject_token_source,
      :token_exchange_actor_configuration,
      :token_exchange_requester_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # How a single credential provider's cached tokens are encrypted at
    # rest. Set exactly one member. A provider either uses its own
    # customer-managed KMS key or inherits whatever the parent pool uses; it
    # cannot independently choose service-managed encryption.
    #
    # @note ProviderEncryptionConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] customer_managed
    #   Encrypt this provider's cached tokens with a customer managed key
    #   of its own, instead of the key the parent pool uses. Supply it again
    #   with a different key to rotate.
    #   @return [Types::CustomerManagedEncryption]
    #
    # @!attribute [rw] inherit_from_pool
    #   Inherit the parent pool's encryption configuration.
    #   @return [Types::Unit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ProviderEncryptionConfiguration AWS API Documentation
    #
    class ProviderEncryptionConfiguration < Struct.new(
      :customer_managed,
      :inherit_from_pool,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CustomerManaged < ProviderEncryptionConfiguration; end
      class InheritFromPool < ProviderEncryptionConfiguration; end
      class Unknown < ProviderEncryptionConfiguration; end
    end

    # The requested resource does not exist, or the caller is not permitted
    # to know that it exists. A resource that was deleted, or that is still
    # being created, can also be reported this way.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource that could not be found, echoed from
    #   the request.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource named by `resourceId`, when present.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from Salesforce. The
    # organization's My Domain host determines its endpoints, so
    # `instanceUrl` is required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @!attribute [rw] instance_url
    #   Salesforce My Domain host (e.g. "mycompany.my.salesforce.com").
    #   @return [String]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   Configures on-behalf-of token exchange (RFC 8693) for a credential
    #   provider, so the provider can trade a token identifying a user for a
    #   token scoped to another audience while preserving that user's
    #   identity. Supply this to enable the `TOKEN_EXCHANGE` grant; omit it
    #   on update to leave the existing exchange configuration unchanged.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/SalesforceOAuthConfigurationInput AWS API Documentation
    #
    class SalesforceOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration,
      :instance_url,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A Salesforce provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @!attribute [rw] on_behalf_of_token_exchange_configuration
    #   The provider's on-behalf-of token exchange configuration as stored,
    #   with client secrets reported as Secrets Manager ARNs rather than
    #   values. Present only when the provider is configured for token
    #   exchange.
    #   @return [Types::OnBehalfOfTokenExchangeConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/SalesforceOAuthConfigurationOutput AWS API Documentation
    #
    class SalesforceOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration,
      :on_behalf_of_token_exchange_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A reference to a credential held in a Secrets Manager secret that you
    # own and manage. Use this instead of supplying the credential directly,
    # so the value stays in your own secret.
    #
    # @!attribute [rw] secret_id
    #   Name or Amazon Resource Name of a secret in AWS Secrets Manager that
    #   you own. The secret must be in the same Region as the resource that
    #   references it, and its resource policy must allow this service to
    #   read it.
    #   @return [String]
    #
    # @!attribute [rw] json_key
    #   Key to read from the secret's JSON payload. The secret value must
    #   be a JSON object, and this key must be present in it; the value
    #   stored under the key is used as the credential.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/SecretReference AWS API Documentation
    #
    class SecretReference < Struct.new(
      :secret_id,
      :json_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request would exceed a service quota, so it was rejected and
    # nothing was created or changed. Delete resources that are no longer
    # needed, or request a quota increase in Service Quotas using
    # `serviceCode` and `quotaCode`, then retry.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource whose quota was exceeded, when the
    #   quota applies to a specific resource rather than the account.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource named by `resourceId`, when present.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The Service Quotas requirement that identifies the originating
    #   service.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The Service Quotas requirement that identifies the originating
    #   quota.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :service_code,
      :quota_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for a provider that obtains credentials from Slack. Slack's
    # OAuth endpoints are known to the service, so only client credentials
    # are required.
    #
    # @!attribute [rw] client_authentication_configuration
    #   The OAuth client credentials a provider uses to authenticate to its
    #   authorization server. Supply this when creating a provider; on
    #   update, omit it to leave the existing client unchanged. Any client
    #   secret given here is write-only and is never returned on reads.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/SlackOAuthConfigurationInput AWS API Documentation
    #
    class SlackOAuthConfigurationInput < Struct.new(
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A Slack provider's stored configuration.
    #
    # @!attribute [rw] oauth_discovery
    #   How the authorization server's OAuth endpoints are determined. Set
    #   exactly one member: give a discovery URL and let the service fetch
    #   the endpoints, or state the endpoints yourself. On reads, this
    #   reports the endpoints the service resolved and is using.
    #   @return [Types::OAuthDiscovery]
    #
    # @!attribute [rw] client_authentication_configuration
    #   The client credentials this provider uses to authenticate to its
    #   authorization server. The client secret is reported as an AWS
    #   Secrets Manager ARN, never as a value.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/SlackOAuthConfigurationOutput AWS API Documentation
    #
    class SlackOAuthConfigurationOutput < Struct.new(
      :oauth_discovery,
      :client_authentication_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Where an on-behalf-of token exchange gets the subject token. The token
    # identifying the user the exchanged token will represent. Set exactly
    # one member.
    #
    # @note SubjectTokenSourceConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note SubjectTokenSourceConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SubjectTokenSourceConfiguration corresponding to the set member.
    #
    # @!attribute [rw] iam_identity_center
    #   Use the identity in the caller's IAM Identity Center session as the
    #   subject.
    #   @return [Types::Unit]
    #
    # @!attribute [rw] credential_provider
    #   Use an end-user token stored by the credential provider named here
    #   as the subject.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_self
    #   Use this provider's own stored end-user token as the subject, so
    #   that the same provider both obtains the user's token and exchanges
    #   it. Requires the provider to allow the `AUTHORIZATION_CODE` grant.
    #   @return [Types::CredentialBrokerSelfSubjectTokenSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/SubjectTokenSourceConfiguration AWS API Documentation
    #
    class SubjectTokenSourceConfiguration < Struct.new(
      :iam_identity_center,
      :credential_provider,
      :credential_provider_self,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class IamIdentityCenter < SubjectTokenSourceConfiguration; end
      class CredentialProvider < SubjectTokenSourceConfiguration; end
      class CredentialProviderSelf < SubjectTokenSourceConfiguration; end
      class Unknown < SubjectTokenSourceConfiguration; end
    end

    # @!attribute [rw] resource_arn
    #   Amazon Resource Name of a taggable resource, either a credential
    #   provider pool or a credential provider within a pool.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags attached to a resource, as key-value pairs. Keys are unique
    #   within a resource and are case-sensitive. Use tags to categorize
    #   resources and to control access with tag-based IAM policies.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The request was denied because the caller exceeded a request rate
    # limit. Nothing was changed. Retry with exponential backoff, honoring
    # `retryAfterSeconds` when it is present.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before retrying. If this field is
    #   absent, retry with exponential backoff.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # The actor presented alongside the subject in a token exchange, the
    # party acting on the user's behalf. Omit to send no actor token.
    #
    # @!attribute [rw] actor_token_content
    #   What the actor token in an on-behalf-of exchange asserts. The actor
    #   token identifies the party performing the exchange, as distinct from
    #   the user it acts for.
    #   @return [String]
    #
    # @!attribute [rw] actor_token_scopes
    #   OAuth scopes to request. The authorization server decides which of
    #   them it grants, so the issued token may carry fewer.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/TokenExchangeActorConfigurationInput AWS API Documentation
    #
    class TokenExchangeActorConfigurationInput < Struct.new(
      :actor_token_content,
      :actor_token_scopes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The actor configuration as stored.
    #
    # @!attribute [rw] actor_token_content
    #   What the actor token in an on-behalf-of exchange asserts. The actor
    #   token identifies the party performing the exchange, as distinct from
    #   the user it acts for.
    #   @return [String]
    #
    # @!attribute [rw] actor_token_scopes
    #   OAuth scopes to request. The authorization server decides which of
    #   them it grants, so the issued token may carry fewer.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/TokenExchangeActorConfigurationOutput AWS API Documentation
    #
    class TokenExchangeActorConfigurationOutput < Struct.new(
      :actor_token_content,
      :actor_token_scopes)
      SENSITIVE = []
      include Aws::Structure
    end

    # How the provider authenticates to the authorization server when making
    # the token exchange request. Set exactly one member. This is separate
    # from the provider's main client, so an exchange can present a
    # different client than the one used to obtain the subject token.
    #
    # @note TokenExchangeRequesterConfigurationInput is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] requester_client_authentication_configuration
    #   Authenticate the exchange request with these client credentials.
    #   @return [Types::ClientAuthenticationConfigurationInput]
    #
    # @!attribute [rw] no_client
    #   Send no client credentials on the exchange request. Takes no
    #   parameters.
    #   @return [Types::Unit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/TokenExchangeRequesterConfigurationInput AWS API Documentation
    #
    class TokenExchangeRequesterConfigurationInput < Struct.new(
      :requester_client_authentication_configuration,
      :no_client,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class RequesterClientAuthenticationConfiguration < TokenExchangeRequesterConfigurationInput; end
      class NoClient < TokenExchangeRequesterConfigurationInput; end
      class Unknown < TokenExchangeRequesterConfigurationInput; end
    end

    # The exchange request's client authentication as stored, with any
    # client secret reported as a Secrets Manager ARN rather than a value.
    #
    # @note TokenExchangeRequesterConfigurationOutput is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TokenExchangeRequesterConfigurationOutput corresponding to the set member.
    #
    # @!attribute [rw] requester_client_authentication_configuration
    #   The client credentials used to authenticate the exchange request.
    #   @return [Types::ClientAuthenticationConfigurationOutput]
    #
    # @!attribute [rw] no_client
    #   No client credentials are sent on the exchange request. Takes no
    #   parameters.
    #   @return [Types::Unit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/TokenExchangeRequesterConfigurationOutput AWS API Documentation
    #
    class TokenExchangeRequesterConfigurationOutput < Struct.new(
      :requester_client_authentication_configuration,
      :no_client,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class RequesterClientAuthenticationConfiguration < TokenExchangeRequesterConfigurationOutput; end
      class NoClient < TokenExchangeRequesterConfigurationOutput; end
      class Unknown < TokenExchangeRequesterConfigurationOutput; end
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/Unit AWS API Documentation
    #
    class Unit < Aws::EmptyStructure; end

    # @!attribute [rw] resource_arn
    #   Amazon Resource Name of a taggable resource, either a credential
    #   provider pool or a credential provider within a pool.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   A list of tag keys. Keys that are not present on the resource are
    #   ignored.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's
    #   ARN or its service-generated ID; both refer to the same pool.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Rename the pool. If provided, MUST be unique within the account;
    #   omitting leaves the name unchanged.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   Changes how cached tokens are encrypted at rest for the providers in
    #   this pool. Use it to move between a customer managed key and a
    #   service-owned key, or to point at a different customer managed key.
    #   Omit to leave the current configuration unchanged. Providers that
    #   override the pool with a key of their own are unaffected.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] identity_center_update
    #   Identity Center update action. Omit to preserve existing binding.
    #   @return [Types::IdentityCenterUpdate]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UpdateCredentialProviderPoolRequest AWS API Documentation
    #
    class UpdateCredentialProviderPoolRequest < Struct.new(
      :credential_provider_pool_identifier,
      :name,
      :encryption_configuration,
      :identity_center_update)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_arn
    #   Amazon Resource Name of a credential provider pool.
    #   Service-generated and stable for the life of the pool. Use it in IAM
    #   policies and anywhere an operation accepts a pool identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider pool. Must be unique among the
    #   pools that currently exist in your account, and can be changed after
    #   creation with UpdateCredentialProviderPool. A deleted pool's name
    #   becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a resource. Create, update, and delete are
    #   asynchronous: the operation returns immediately with a transitional
    #   status, and the resource reaches `READY` or `FAILED` on its own.
    #   Poll with the matching `Get` operation to observe the transition.
    #   New values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   How cached tokens are encrypted at rest. Set exactly one member: a
    #   customer-managed configuration must name a KMS key, and a
    #   service-managed configuration takes no parameters.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] identity_center_configuration
    #   Links a credential provider pool to an IAM Identity Center instance,
    #   so that providers in the pool can issue credentials for the identity
    #   in the caller's Identity Center session. A pool can be associated
    #   with at most one instance. Associating an instance creates an
    #   Identity Center application that the pool owns; every provider in
    #   the pool reports that same application.
    #   @return [Types::IdentityCenterConfiguration]
    #
    # @!attribute [rw] identity_center_application_arn
    #   Amazon Resource Name of the IAM Identity Center application created
    #   for a pool. Service-generated and read-only. It is created when an
    #   Identity Center instance is associated with the pool and deleted
    #   when the association is removed. Because the application belongs to
    #   the pool, every credential provider in that pool reports the same
    #   value.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the pool was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the pool was last modified. Equal to `createdAt` until the
    #   first successful update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UpdateCredentialProviderPoolResponse AWS API Documentation
    #
    class UpdateCredentialProviderPoolResponse < Struct.new(
      :credential_provider_pool_arn,
      :credential_provider_pool_id,
      :name,
      :status,
      :encryption_configuration,
      :identity_center_configuration,
      :identity_center_application_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_pool_identifier
    #   Identifies a credential provider pool. Accepts either the pool's
    #   ARN or its service-generated ID; both refer to the same pool.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_identifier
    #   Identifies a credential provider. Accepts either the provider's ARN
    #   or its service-generated ID; both refer to the same provider.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Rename the provider. If provided, MUST be unique within the pool;
    #   omitting leaves the name unchanged.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration_input
    #   Type-specific fields to update. Omit to change only the name; within
    #   that member, omit any field to leave it unchanged. The member must
    #   match the provider's existing type.
    #   @return [Types::CredentialProviderConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UpdateCredentialProviderRequest AWS API Documentation
    #
    class UpdateCredentialProviderRequest < Struct.new(
      :credential_provider_pool_identifier,
      :credential_provider_identifier,
      :name,
      :provider_configuration_input)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of a credential provider. Service-generated and
    #   stable for the life of the provider. The ARN embeds the parent pool,
    #   so it identifies the provider on its own without a separate pool
    #   identifier. Use it in IAM policies and anywhere an operation accepts
    #   a credential provider identifier.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_id
    #   Service-generated identifier of a credential provider. Opaque and
    #   stable for the life of the provider, and unique within its parent
    #   pool. Accepted anywhere an operation takes a provider identifier, in
    #   place of the provider's ARN.
    #   @return [String]
    #
    # @!attribute [rw] credential_provider_pool_id
    #   Service-generated identifier of a credential provider pool. Opaque
    #   and stable for the life of the pool. Accepted anywhere an operation
    #   takes a pool identifier, in place of the pool's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of a credential provider. Must be unique among the
    #   providers that currently exist in the same pool, and can be changed
    #   after creation with UpdateCredentialProvider. A deleted provider's
    #   name becomes available for reuse.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The kind of credential a provider obtains and the configuration it
    #   requires. Fixed when the provider is created and cannot be changed
    #   by a later update. New values may be added over time.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lifecycle status of a credential provider. Create, update, and
    #   delete are asynchronous: the operation returns immediately with a
    #   transitional status, and the provider reaches `READY` or `FAILED` on
    #   its own. Poll `GetCredentialProvider` to observe the transition. New
    #   values may be added over time, so treat an unrecognized value as
    #   "still settling" rather than an error.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   Type-specific output configuration. The member that is set matches
    #   the provider type.
    #   @return [Types::CredentialProviderConfigurationOutput]
    #
    # @!attribute [rw] status_reason
    #   Explains why a resource is in a non-terminal status (e.g., FAILED,
    #   DELETING).
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the credential provider was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the credential provider was last modified. Equal to `createdAt`
    #   until the first successful update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/UpdateCredentialProviderResponse AWS API Documentation
    #
    class UpdateCredentialProviderResponse < Struct.new(
      :credential_provider_arn,
      :credential_provider_id,
      :credential_provider_pool_id,
      :name,
      :provider_type,
      :status,
      :provider_configuration,
      :status_reason,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request is not valid. The request was rejected before any change
    # was made, so it is safe to correct the input and retry. Use `reason`
    # to branch in code and `message` for the human-readable detail of which
    # field or combination of fields was at fault.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Identifies which validation check a request failed. New values may
    #   be added over time, so treat an unrecognized value as a generic
    #   validation failure and rely on `message` for detail.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-control-2026-09-30/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

