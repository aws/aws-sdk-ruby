# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::CredentialBroker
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] session_uri
    #   The session handle from StartOAuthSession.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/CompleteOAuthSessionBindingRequest AWS API Documentation
    #
    class CompleteOAuthSessionBindingRequest < Struct.new(
      :session_uri)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] session_uri
    #   Echoes the bound session handle.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/CompleteOAuthSessionBindingResponse AWS API Documentation
    #
    class CompleteOAuthSessionBindingResponse < Struct.new(
      :session_uri)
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of the credential provider to obtain the key
    #   from. The provider must be an API key provider and must be READY.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/GetApiKeyRequest AWS API Documentation
    #
    class GetApiKeyRequest < Struct.new(
      :credential_provider_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] api_key
    #   The API key. Present it to the third-party API however that API
    #   expects, commonly a header or query parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/GetApiKeyResponse AWS API Documentation
    #
    class GetApiKeyResponse < Struct.new(
      :api_key)
      SENSITIVE = [:api_key]
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of the credential provider to obtain the token
    #   from. The provider must be an OAuth provider and must be READY.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   How the token is obtained. Must be one of the grant types the
    #   provider allows; a grant the provider does not allow is rejected.
    #   @return [String]
    #
    # @!attribute [rw] scopes
    #   The OAuth scopes to request from the authorization server.
    #   @return [Array<String>]
    #
    # @!attribute [rw] resources
    #   Resource indicators (RFC 8707) naming the APIs this token is for.
    #   Omit unless the authorization server requires them.
    #   @return [Array<String>]
    #
    # @!attribute [rw] audiences
    #   Audience values (RFC 8693) naming the intended recipients of this
    #   token. Omit unless the authorization server requires them.
    #   @return [Array<String>]
    #
    # @!attribute [rw] custom_parameters
    #   Extra parameters to include in the request to the authorization
    #   server, for vendor extensions. Added to the standard OAuth
    #   parameters; they never override them.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] force_authentication
    #   Request a new token from the authorization server even when the
    #   broker already holds a valid one for this provider. Defaults to
    #   false, which returns the held token when one is available.
    #   @return [Boolean]
    #
    # @!attribute [rw] session_uri
    #   Return the token obtained for a consent session that a user has
    #   already completed. Supply the handle returned when the session was
    #   started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/GetOAuthTokenRequest AWS API Documentation
    #
    class GetOAuthTokenRequest < Struct.new(
      :credential_provider_arn,
      :grant_type,
      :scopes,
      :resources,
      :audiences,
      :custom_parameters,
      :force_authentication,
      :session_uri)
      SENSITIVE = [:custom_parameters]
      include Aws::Structure
    end

    # @!attribute [rw] access_token
    #   The access token. Present it to the third-party API as a bearer
    #   credential.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   When the access token expires. Absent when the authorization server
    #   does not report an expiry, in which case the token's lifetime is
    #   whatever that server applies.
    #   @return [Time]
    #
    # @!attribute [rw] session_status
    #   Status of the consent session named in the request, so a repeated
    #   call can tell whether the user has finished granting consent.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/GetOAuthTokenResponse AWS API Documentation
    #
    class GetOAuthTokenResponse < Struct.new(
      :access_token,
      :expires_at,
      :session_status)
      SENSITIVE = [:access_token]
      include Aws::Structure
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/ServiceQuotaExceededException AWS API Documentation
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

    # A downstream dependency the broker relies on is temporarily
    # unavailable, notably the customer's external IdP token/discovery
    # endpoint (upstream 5xx, `server_error`, or `temporarily_unavailable`).
    # Retryable: the same request may succeed later.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before retrying. If this field is
    #   absent, retry with exponential backoff.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/ServiceUnavailableException AWS API Documentation
    #
    class ServiceUnavailableException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credential_provider_arn
    #   Amazon Resource Name of the credential provider the user is granting
    #   consent for.
    #   @return [String]
    #
    # @!attribute [rw] scopes
    #   The OAuth scopes to request from the authorization server.
    #   @return [Array<String>]
    #
    # @!attribute [rw] session_binding_url
    #   The URL the end user's browser is returned to once they have
    #   responded to the consent prompt. Must match one of the
    #   session-binding URLs allowed on the provider.
    #   @return [String]
    #
    # @!attribute [rw] resources
    #   Resource indicators (RFC 8707) naming the APIs this token is for.
    #   Omit unless the authorization server requires them.
    #   @return [Array<String>]
    #
    # @!attribute [rw] audiences
    #   Audience values (RFC 8693) naming the intended recipients of this
    #   token. Omit unless the authorization server requires them.
    #   @return [Array<String>]
    #
    # @!attribute [rw] custom_parameters
    #   Extra parameters to include in the request to the authorization
    #   server, for vendor extensions. Added to the standard OAuth
    #   parameters; they never override them.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] custom_state
    #   An opaque string of your own that is sent back to your
    #   session-binding URL unchanged. Use it to tie the response to the
    #   request you issued, so your handler can reject a response it did not
    #   initiate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/StartOAuthSessionRequest AWS API Documentation
    #
    class StartOAuthSessionRequest < Struct.new(
      :credential_provider_arn,
      :scopes,
      :session_binding_url,
      :resources,
      :audiences,
      :custom_parameters,
      :custom_state)
      SENSITIVE = [:custom_parameters, :custom_state]
      include Aws::Structure
    end

    # @!attribute [rw] authorization_url
    #   The URL to send the end user's browser to so they can grant
    #   consent. Present only when consent is required; absent when a token
    #   was available and is returned instead.
    #   @return [String]
    #
    # @!attribute [rw] session_uri
    #   Opaque handle to the pending consent session. Present only when
    #   interactive consent is required (absent when accessToken is
    #   returned).
    #   @return [String]
    #
    # @!attribute [rw] session_status
    #   Status of the session (IN\_PROGRESS when consent is required).
    #   @return [String]
    #
    # @!attribute [rw] access_token
    #   Present only when a valid token already existed (no consent needed).
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   Expiry of accessToken when returned.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/StartOAuthSessionResponse AWS API Documentation
    #
    class StartOAuthSessionResponse < Struct.new(
      :authorization_url,
      :session_uri,
      :session_status,
      :access_token,
      :expires_at)
      SENSITIVE = [:access_token]
      include Aws::Structure
    end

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
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :retry_after_seconds)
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/credentialbroker-2026-07-01/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

