# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::CODAAccess
  module Types

    # You don't have permission to perform this action.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The values that you present to the STS AssumeRole operation to assume
    # a capability grant's role, with the role that they are bound to and
    # their expiration time.
    #
    # @!attribute [rw] role_arn
    #   The ARN of the role to assume. The grant context is valid only for
    #   this role.
    #   @return [String]
    #
    # @!attribute [rw] provided_context
    #   The entry to pass in `ProvidedContexts` on AssumeRole.
    #   @return [Types::ProvidedContext]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the grant context expires. Present the grant
    #   context to AssumeRole before this time.
    #   @return [Time]
    #
    # @!attribute [rw] request_id
    #   The request ID of the IssueGrantContext call, which is also the
    #   `x-amzn-RequestId` response header and the `requestID` of the
    #   call's CloudTrail event. Use this value to correlate the AssumeRole
    #   call with that event.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/GrantContext AWS API Documentation
    #
    class GrantContext < Struct.new(
      :role_arn,
      :provided_context,
      :expires_at,
      :request_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request failed because of an unexpected server-side error.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_group_arn
    #   The ARN of the access group to issue the grant context for.
    #   @return [String]
    #
    # @!attribute [rw] capability_grant_arn
    #   The ARN of the capability grant to issue the grant context for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/IssueGrantContextInput AWS API Documentation
    #
    class IssueGrantContextInput < Struct.new(
      :access_group_arn,
      :capability_grant_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] grant_context
    #   The issued grant context.
    #   @return [Types::GrantContext]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/IssueGrantContextOutput AWS API Documentation
    #
    class IssueGrantContextOutput < Struct.new(
      :grant_context)
      SENSITIVE = []
      include Aws::Structure
    end

    # A context assertion and the context provider that issued it. Pass the
    # two values together as an entry of `ProvidedContexts` on AssumeRole,
    # under the same member names.
    #
    # @!attribute [rw] provider_arn
    #   The ARN of the IAM CODA context provider for STS.
    #   @return [String]
    #
    # @!attribute [rw] context_assertion
    #   The signed, opaque assertion. Pass it through unaltered; any change
    #   invalidates it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/ProvidedContext AWS API Documentation
    #
    class ProvidedContext < Struct.new(
      :provider_arn,
      :context_assertion)
      SENSITIVE = [:context_assertion]
      include Aws::Structure
    end

    # The request was rejected because of throttling.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was rejected because the input is not valid.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-access-2026-10-07/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

