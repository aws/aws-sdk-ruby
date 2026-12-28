# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::KiroAdmin
  module Types

    # You don't have sufficient access to perform this action.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A user or group assigned to a Kiro subscription tier or to the credit
    # pool.
    #
    # @!attribute [rw] principal_id
    #   The ID of the user or group.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Whether `principalId` is a user or a group.
    #   @return [String]
    #
    # @!attribute [rw] subscription_type
    #   The subscription tier the user or group is assigned to, or
    #   `CREDIT_POOL`.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the assignment was created. Absent for credit
    #   pool assignments and for subscriptions that have no recorded
    #   creation time.
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the subscription ends. Present only for a
    #   cancelled subscription, which is removed after this time. Absent for
    #   active subscriptions and for credit pool assignments.
    #   @return [Time]
    #
    # @!attribute [rw] scheduled_subscription_type
    #   The subscription tier the user or group is scheduled to change to,
    #   at `scheduledChangeAt`. Absent when no change is scheduled, when the
    #   new tier is not a Kiro subscription tier, and for credit pool
    #   assignments.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_change_at
    #   The date and time when the scheduled tier change takes effect.
    #   Present only together with `scheduledSubscriptionType`, so absent
    #   for credit pool assignments.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/AssignmentSummary AWS API Documentation
    #
    class AssignmentSummary < Struct.new(
      :principal_id,
      :principal_type,
      :subscription_type,
      :created_at,
      :expires_at,
      :scheduled_subscription_type,
      :scheduled_change_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A requested group ID that wasn't described.
    #
    # @!attribute [rw] group_id
    #   The requested group ID.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   Why the group wasn't described. `NOT_FOUND` means the external
    #   identity provider has no group with this ID. `INTERNAL_FAILURE`
    #   means the group couldn't be described this time; retry the request
    #   for this ID.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A description of why the group wasn't described.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeGroupsError AWS API Documentation
    #
    class BatchDescribeGroupsError < Struct.new(
      :group_id,
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile.
    #   @return [String]
    #
    # @!attribute [rw] group_ids
    #   The IDs of the groups to describe, up to 50.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeGroupsRequest AWS API Documentation
    #
    class BatchDescribeGroupsRequest < Struct.new(
      :profile_arn,
      :group_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] groups
    #   The groups that were found.
    #   @return [Array<Types::Group>]
    #
    # @!attribute [rw] errors
    #   The requested group IDs that weren't described, one entry for each
    #   ID with the reason. Each requested ID is in either `groups` or
    #   `errors`. Empty when every group was described.
    #   @return [Array<Types::BatchDescribeGroupsError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeGroupsResponse AWS API Documentation
    #
    class BatchDescribeGroupsResponse < Struct.new(
      :groups,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # A requested user ID that wasn't described.
    #
    # @!attribute [rw] user_id
    #   The requested user ID.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   Why the user wasn't described. `NOT_FOUND` means the external
    #   identity provider has no user with this ID. `INTERNAL_FAILURE` means
    #   the user couldn't be described this time; retry the request for
    #   this ID.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A description of why the user wasn't described.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeUsersError AWS API Documentation
    #
    class BatchDescribeUsersError < Struct.new(
      :user_id,
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile.
    #   @return [String]
    #
    # @!attribute [rw] user_ids
    #   The IDs of the users to describe, up to 50.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeUsersRequest AWS API Documentation
    #
    class BatchDescribeUsersRequest < Struct.new(
      :profile_arn,
      :user_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] users
    #   The users that were found.
    #   @return [Array<Types::User>]
    #
    # @!attribute [rw] errors
    #   The requested user IDs that weren't described, one entry for each
    #   ID with the reason. Each requested ID is in either `users` or
    #   `errors`. Empty when every user was described.
    #   @return [Array<Types::BatchDescribeUsersError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/BatchDescribeUsersResponse AWS API Documentation
    #
    class BatchDescribeUsersResponse < Struct.new(
      :users,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request conflicts with the current state of the resource.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] principal_id
    #   The ID of the user or group. Required unless `assignmentType` is
    #   `CREATE_POOL`.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Whether `principalId` is a user or a group. Required unless
    #   `assignmentType` is `CREATE_POOL`.
    #   @return [String]
    #
    # @!attribute [rw] subscription_type
    #   The Kiro subscription tier to assign, or `CREDIT_POOL` to add the
    #   user or group to the credit pool.
    #   @return [String]
    #
    # @!attribute [rw] assignment_type
    #   The type of request. The default is `ASSIGN_PRINCIPAL`.
    #
    #   * `ASSIGN_PRINCIPAL` - Subscribes a user or group, or adds them to
    #     the credit pool.
    #   * `CREATE_POOL` - Creates the credit pool. Use with
    #     `subscriptionType` set to `CREDIT_POOL`, and don't specify a user
    #     or group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreateAssignmentRequest AWS API Documentation
    #
    class CreateAssignmentRequest < Struct.new(
      :principal_id,
      :principal_type,
      :subscription_type,
      :assignment_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreateAssignmentResponse AWS API Documentation
    #
    class CreateAssignmentResponse < Aws::EmptyStructure; end

    # @!attribute [rw] identity_source
    #   The identity source whose users and groups can use Kiro through this
    #   profile.
    #   @return [Types::IdentitySource]
    #
    # @!attribute [rw] profile_name
    #   The name of the profile.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the profile.
    #   @return [String]
    #
    # @!attribute [rw] reference_tracker_configuration
    #   The configuration for code suggestions that match publicly available
    #   code.
    #   @return [Types::ReferenceTrackerConfiguration]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry a request with the same
    #   client token within 8 hours, Kiro returns the profile that the first
    #   request created. If you reuse the token with a different identity
    #   source, profile name, or reference tracker configuration, the
    #   request fails with a `ConflictException`. If you don't specify a
    #   client token, the AWS SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of a customer managed AWS KMS key
    #   that Kiro uses to encrypt the profile's data. Specify a key ARN,
    #   not a key ID, alias name, or alias ARN. If you don't specify a key,
    #   Kiro uses an AWS owned key.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to attach to the profile. Each tag is a key-value pair.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreateProfileRequest AWS API Documentation
    #
    class CreateProfileRequest < Struct.new(
      :identity_source,
      :profile_name,
      :description,
      :reference_tracker_configuration,
      :client_token,
      :kms_key_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of the profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreateProfileResponse AWS API Documentation
    #
    class CreateProfileResponse < Struct.new(
      :profile_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The credit pool that belongs to a Kiro profile.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the credit pool.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreditPool AWS API Documentation
    #
    class CreditPool < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A credit purchase for the credit pool.
    #
    # @!attribute [rw] entitlement_id
    #   The ID of the credit purchase.
    #   @return [String]
    #
    # @!attribute [rw] quantity
    #   The number of credits bought.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   The status of the purchase.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   How the purchase was made.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the credits were bought.
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The date and time when unused credits from this purchase expire.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/CreditPurchase AWS API Documentation
    #
    class CreditPurchase < Struct.new(
      :entitlement_id,
      :quantity,
      :status,
      :source,
      :created_at,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] principal_id
    #   The ID of the user or group. Required unless `deletionScope` is
    #   `RECONCILE_STALE`.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Whether `principalId` is a user or a group. Required unless
    #   `deletionScope` is `RECONCILE_STALE`.
    #   @return [String]
    #
    # @!attribute [rw] deletion_mode
    #   When access ends.
    #
    #   * `IMMEDIATE` - Access ends now. Billing continues to the end of the
    #     billing period.
    #   * `END_OF_PERIOD` - Access and billing both end at the end of the
    #     billing period.
    #   @return [String]
    #
    # @!attribute [rw] subscription_type
    #   The subscription type of the assignment to delete. Use `CREDIT_POOL`
    #   to remove the user or group from the credit pool.
    #   @return [String]
    #
    # @!attribute [rw] deletion_scope
    #   The scope of the request. The default is `PRINCIPAL`.
    #
    #   * `PRINCIPAL` - Deletes the assignment for `principalId`.
    #   * `RECONCILE_STALE` - Removes the IAM Identity Center application
    #     assignments of users and groups in the profile that no longer have
    #     a Kiro subscription. Don't specify `principalId` or
    #     `principalType`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/DeleteAssignmentRequest AWS API Documentation
    #
    class DeleteAssignmentRequest < Struct.new(
      :principal_id,
      :principal_type,
      :deletion_mode,
      :subscription_type,
      :deletion_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/DeleteAssignmentResponse AWS API Documentation
    #
    class DeleteAssignmentResponse < Aws::EmptyStructure; end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of the profile to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/DeleteProfileRequest AWS API Documentation
    #
    class DeleteProfileRequest < Struct.new(
      :profile_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/DeleteProfileResponse AWS API Documentation
    #
    class DeleteProfileResponse < Aws::EmptyStructure; end

    # The external identity provider a profile uses.
    #
    # @!attribute [rw] issuer_url
    #   The issuer URL of the external identity provider.
    #   @return [String]
    #
    # @!attribute [rw] client_id
    #   The client ID of the application registered for Kiro in the identity
    #   provider.
    #   @return [String]
    #
    # @!attribute [rw] scim_endpoint
    #   The SCIM endpoint your identity provider uses to provision users and
    #   groups to Kiro.
    #   @return [String]
    #
    # @!attribute [rw] subscription_start_type
    #   How users get a Kiro subscription. If this value is absent, the
    #   profile behaves as `ADMIN`.
    #   @return [String]
    #
    # @!attribute [rw] jit_subscription_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that Kiro assumes to
    #   subscribe users when they first sign in.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ExternalIdentityDetails AWS API Documentation
    #
    class ExternalIdentityDetails < Struct.new(
      :issuer_url,
      :client_id,
      :scim_endpoint,
      :subscription_start_type,
      :jit_subscription_role_arn)
      SENSITIVE = [:issuer_url, :client_id]
      include Aws::Structure
    end

    # An external OpenID Connect (OIDC) identity provider to use as a
    # profile's identity source.
    #
    # @!attribute [rw] issuer_url
    #   The issuer URL of the identity provider. For Microsoft Entra ID and
    #   Okta, Kiro reads the user claims without extra configuration. For
    #   other providers, specify `oidcClaimKeys` and set
    #   `subscriptionStartType` to `JUST_IN_TIME`.
    #   @return [String]
    #
    # @!attribute [rw] client_id
    #   The client ID of the application you registered for Kiro in the
    #   identity provider.
    #   @return [String]
    #
    # @!attribute [rw] subscription_start_type
    #   How users get a Kiro subscription. The default is `ADMIN`.
    #
    #   * `ADMIN` - You subscribe users and groups with CreateAssignment.
    #   * `JUST_IN_TIME` - Users are subscribed the first time they sign in.
    #     Requires `jitSubscriptionRoleArn`.
    #   @return [String]
    #
    # @!attribute [rw] jit_subscription_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that Kiro assumes to
    #   subscribe users when they first sign in. Required when
    #   `subscriptionStartType` is `JUST_IN_TIME`, and not allowed
    #   otherwise. You need `iam:PassRole` permission for this role.
    #   @return [String]
    #
    # @!attribute [rw] oidc_claim_keys
    #   The names of the token claims Kiro reads to identify users. Required
    #   for identity providers other than Microsoft Entra ID and Okta.
    #   @return [Types::OIDCClaimKeys]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ExternalIdentitySource AWS API Documentation
    #
    class ExternalIdentitySource < Struct.new(
      :issuer_url,
      :client_id,
      :subscription_start_type,
      :jit_subscription_role_arn,
      :oidc_claim_keys)
      SENSITIVE = [:issuer_url, :client_id]
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/GetPaymentModelEligibilityRequest AWS API Documentation
    #
    class GetPaymentModelEligibilityRequest < Aws::EmptyStructure; end

    # @!attribute [rw] payment_model
    #   How your account pays, or would pay, for its credit pool.
    #   @return [String]
    #
    # @!attribute [rw] is_member_account
    #   Indicates whether another account pays for this account. `true` for
    #   a member account in consolidated billing, or an account whose
    #   billing was transferred to another account. `false` for an account
    #   that pays for itself. Always returned on a successful response.
    #   @return [Boolean]
    #
    # @!attribute [rw] is_sor_supported
    #   Indicates whether credit pooling is available for your account's
    #   seller of record, the AWS entity that bills you.
    #   @return [Boolean]
    #
    # @!attribute [rw] is_individual_subscription_allowed
    #   Indicates whether your account can add individual Kiro
    #   subscriptions, outside the credit pool, with CreateAssignment.
    #   CreateAssignment applies the same rule. When `false`, give users
    #   access through the credit pool. If the field is absent, treat
    #   individual subscriptions as not allowed.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/GetPaymentModelEligibilityResponse AWS API Documentation
    #
    class GetPaymentModelEligibilityResponse < Struct.new(
      :payment_model,
      :is_member_account,
      :is_sor_supported,
      :is_individual_subscription_allowed)
      SENSITIVE = []
      include Aws::Structure
    end

    # A group in your external identity provider.
    #
    # @!attribute [rw] group_id
    #   The group's ID in your external identity provider.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The group's display name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/Group AWS API Documentation
    #
    class Group < Struct.new(
      :group_id,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The identity source of a profile: IAM Identity Center or an external
    # identity provider.
    #
    # @note IdentityDetails is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IdentityDetails corresponding to the set member.
    #
    # @!attribute [rw] sso_identity_details
    #   Set when the profile uses IAM Identity Center.
    #   @return [Types::SSOIdentityDetails]
    #
    # @!attribute [rw] external_identity_details
    #   Set when the profile uses an external identity provider.
    #   @return [Types::ExternalIdentityDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/IdentityDetails AWS API Documentation
    #
    class IdentityDetails < Struct.new(
      :sso_identity_details,
      :external_identity_details,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class SsoIdentityDetails < IdentityDetails; end
      class ExternalIdentityDetails < IdentityDetails; end
      class Unknown < IdentityDetails; end
    end

    # The identity source of a profile. Specify exactly one of the members.
    #
    # @note IdentitySource is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] sso_identity_source
    #   Use an IAM Identity Center instance.
    #   @return [Types::SSOIdentitySource]
    #
    # @!attribute [rw] external_identity_source
    #   Use an external OpenID Connect (OIDC) identity provider.
    #   @return [Types::ExternalIdentitySource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/IdentitySource AWS API Documentation
    #
    class IdentitySource < Struct.new(
      :sso_identity_source,
      :external_identity_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class SsoIdentitySource < IdentitySource; end
      class ExternalIdentitySource < IdentitySource; end
      class Unknown < IdentitySource; end
    end

    # An unexpected error occurred while processing the request.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] assignment_category
    #   Which assignments to list: subscriptions to a Kiro tier, or credit
    #   pool assignments.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one response. The
    #   response can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response. Use the same filter values as the request that
    #   returned the token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListAssignmentsRequest AWS API Documentation
    #
    class ListAssignmentsRequest < Struct.new(
      :assignment_category,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] assignments
    #   The users and groups assigned to a Kiro subscription tier or to the
    #   credit pool, according to `assignmentCategory`.
    #   @return [Array<Types::AssignmentSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use in a later request to get the next page of results.
    #   Absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListAssignmentsResponse AWS API Documentation
    #
    class ListAssignmentsResponse < Struct.new(
      :assignments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   Return only purchases with this status.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one response. The
    #   response can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response. Use the same filter values as the request that
    #   returned the token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListCreditPurchasesRequest AWS API Documentation
    #
    class ListCreditPurchasesRequest < Struct.new(
      :status,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credit_purchases
    #   The credit purchases for the credit pool that match `status`, if you
    #   specified one.
    #   @return [Array<Types::CreditPurchase>]
    #
    # @!attribute [rw] next_token
    #   The token to use in a later request to get the next page of results.
    #   Absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListCreditPurchasesResponse AWS API Documentation
    #
    class ListCreditPurchasesResponse < Struct.new(
      :credit_purchases,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile, or of its
    #   credit pool.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one response. The
    #   response can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListGroupsRequest AWS API Documentation
    #
    class ListGroupsRequest < Struct.new(
      :profile_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] groups
    #   The groups in the external identity provider that is connected to
    #   the specified Kiro profile, or in the specified credit pool.
    #   @return [Array<Types::Group>]
    #
    # @!attribute [rw] next_token
    #   The token to use in a later request to get the next page of results.
    #   Absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListGroupsResponse AWS API Documentation
    #
    class ListGroupsResponse < Struct.new(
      :groups,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in one response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from the previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListProfilesRequest AWS API Documentation
    #
    class ListProfilesRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] profiles
    #   The Kiro profiles in your AWS account.
    #   @return [Array<Types::Profile>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. Absent when there are no
    #   more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListProfilesResponse AWS API Documentation
    #
    class ListProfilesResponse < Struct.new(
      :profiles,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scope
    #   Return only limits set at this scope. If you don't specify a scope,
    #   the response includes limits at every scope.
    #   @return [String]
    #
    # @!attribute [rw] scope_id
    #   Return only the limit for this ID: your AWS account ID for `POOL`,
    #   the group ID for `GROUP`, or the user ID for `USER`. Use with
    #   `scope`.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Return only limits on this resource. If you don't specify a
    #   resource type, the response includes limits on every resource.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one response. The
    #   response can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response. Use the same filter values as the request that
    #   returned the token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListUsageLimitsRequest AWS API Documentation
    #
    class ListUsageLimitsRequest < Struct.new(
      :scope,
      :scope_id,
      :resource_type,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limits
    #   The credit usage limits that match the request filters.
    #   @return [Array<Types::UsageLimitSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use in a later request to get the next page of results.
    #   Absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListUsageLimitsResponse AWS API Documentation
    #
    class ListUsageLimitsResponse < Struct.new(
      :usage_limits,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of your Kiro profile.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one response. The
    #   response can contain fewer results even when more are available; use
    #   `nextToken` to get them.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from the `nextToken` of a
    #   previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListUsersRequest AWS API Documentation
    #
    class ListUsersRequest < Struct.new(
      :profile_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] users
    #   The users in the external identity provider that is connected to the
    #   specified Kiro profile.
    #   @return [Array<Types::User>]
    #
    # @!attribute [rw] next_token
    #   The token to use in a later request to get the next page of results.
    #   Absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ListUsersResponse AWS API Documentation
    #
    class ListUsersResponse < Struct.new(
      :users,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The user's full name.
    #
    # @!attribute [rw] family_name
    #   The user's family name.
    #   @return [String]
    #
    # @!attribute [rw] given_name
    #   The user's given name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/Name AWS API Documentation
    #
    class Name < Struct.new(
      :family_name,
      :given_name)
      SENSITIVE = [:family_name, :given_name]
      include Aws::Structure
    end

    # The names of the claims in an identity provider's tokens that Kiro
    # reads to identify users.
    #
    # @!attribute [rw] token_id_claim_key
    #   The name of the claim that holds the token's unique ID.
    #   @return [String]
    #
    # @!attribute [rw] user_id_claim_key
    #   The name of the claim that holds the user's ID, such as `sub`.
    #   @return [String]
    #
    # @!attribute [rw] app_claim_key
    #   The name of the claim that holds the application's client ID. Must
    #   be `aud`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/OIDCClaimKeys AWS API Documentation
    #
    class OIDCClaimKeys < Struct.new(
      :token_id_claim_key,
      :user_id_claim_key,
      :app_claim_key)
      SENSITIVE = [:token_id_claim_key, :user_id_claim_key, :app_claim_key]
      include Aws::Structure
    end

    # A Kiro profile, with its identity source and credit pools.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile.
    #   @return [String]
    #
    # @!attribute [rw] identity_details
    #   The identity source that the profile's users and groups come from.
    #   @return [Types::IdentityDetails]
    #
    # @!attribute [rw] profile_name
    #   The name of the profile.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the profile.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the profile.
    #   @return [String]
    #
    # @!attribute [rw] credit_pools
    #   The profile's credit pool. Absent until the credit pool is created.
    #   @return [Array<Types::CreditPool>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/Profile AWS API Documentation
    #
    class Profile < Struct.new(
      :arn,
      :identity_details,
      :profile_name,
      :description,
      :status,
      :credit_pools)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for code suggestions that match publicly available
    # code.
    #
    # @!attribute [rw] recommendations_with_references
    #   Whether Kiro returns code suggestions that match public code and
    #   include a reference to it.
    #
    #   * `ALLOW` - Return these suggestions, with their references.
    #   * `BLOCK` - Don't return these suggestions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ReferenceTrackerConfiguration AWS API Documentation
    #
    class ReferenceTrackerConfiguration < Struct.new(
      :recommendations_with_references)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource doesn't exist.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The IAM Identity Center instance a profile uses.
    #
    # @!attribute [rw] instance_arn
    #   The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] sso_region
    #   The AWS Region of the IAM Identity Center instance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/SSOIdentityDetails AWS API Documentation
    #
    class SSOIdentityDetails < Struct.new(
      :instance_arn,
      :sso_region)
      SENSITIVE = []
      include Aws::Structure
    end

    # An IAM Identity Center instance to use as a profile's identity
    # source.
    #
    # @!attribute [rw] instance_arn
    #   The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] sso_region
    #   The AWS Region of the IAM Identity Center instance. Required when
    #   you create a profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/SSOIdentitySource AWS API Documentation
    #
    class SSOIdentitySource < Struct.new(
      :instance_arn,
      :sso_region)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scope
    #   What the limit applies to.
    #   @return [String]
    #
    # @!attribute [rw] scope_id
    #   The ID of what the limit applies to: your AWS account ID for `POOL`,
    #   the group ID for `GROUP`, or the user ID for `USER`.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource to limit. Use `CREDIT`.
    #   @return [String]
    #
    # @!attribute [rw] usage_limit
    #   The limit, in credits. If you don't specify a limit, Kiro removes
    #   the existing limit for this scope.
    #   @return [Float]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you don't specify one, the AWS SDK
    #   generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/SetUsageLimitRequest AWS API Documentation
    #
    class SetUsageLimitRequest < Struct.new(
      :scope,
      :scope_id,
      :resource_type,
      :usage_limit,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scope
    #   What the limit applies to.
    #   @return [String]
    #
    # @!attribute [rw] scope_id
    #   The ID of what the limit applies to.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource that is limited.
    #   @return [String]
    #
    # @!attribute [rw] usage_limit
    #   The limit that was set. Absent if the limit was removed.
    #   @return [Float]
    #
    # @!attribute [rw] effective_from
    #   The date and time when the change takes effect.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/SetUsageLimitResponse AWS API Documentation
    #
    class SetUsageLimitResponse < Struct.new(
      :scope,
      :scope_id,
      :resource_type,
      :usage_limit,
      :effective_from)
      SENSITIVE = []
      include Aws::Structure
    end

    # A key-value pair that you attach to a resource.
    #
    # @!attribute [rw] key
    #   The key of the tag.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the tag.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied because of request throttling.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] principal_id
    #   The ID of the user or group.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Whether `principalId` is a user or a group.
    #   @return [String]
    #
    # @!attribute [rw] subscription_type
    #   The new Kiro subscription tier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/UpdateAssignmentRequest AWS API Documentation
    #
    class UpdateAssignmentRequest < Struct.new(
      :principal_id,
      :principal_type,
      :subscription_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/UpdateAssignmentResponse AWS API Documentation
    #
    class UpdateAssignmentResponse < Aws::EmptyStructure; end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of the profile to update.
    #   @return [String]
    #
    # @!attribute [rw] profile_name
    #   The new name of the profile. If you don't specify a name, the
    #   profile keeps its current name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description of the profile. If you don't specify a
    #   description, the profile keeps its current description.
    #   @return [String]
    #
    # @!attribute [rw] reference_tracker_configuration
    #   The new configuration for code suggestions that match publicly
    #   available code. If you don't specify it, the profile keeps its
    #   current configuration.
    #   @return [Types::ReferenceTrackerConfiguration]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of a customer managed AWS KMS key
    #   that Kiro uses to encrypt the profile's data. Specify a key ARN,
    #   not a key ID, alias name, or alias ARN. If you don't specify a key,
    #   Kiro uses an AWS owned key, even if the profile currently uses a
    #   customer managed key. To keep using a customer managed key, specify
    #   its ARN in every UpdateProfile request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/UpdateProfileRequest AWS API Documentation
    #
    class UpdateProfileRequest < Struct.new(
      :profile_arn,
      :profile_name,
      :description,
      :reference_tracker_configuration,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] profile_arn
    #   The Amazon Resource Name (ARN) of the profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/UpdateProfileResponse AWS API Documentation
    #
    class UpdateProfileResponse < Struct.new(
      :profile_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A credit usage limit in effect for the credit pool, a group, or a
    # user.
    #
    # @!attribute [rw] scope
    #   What the limit applies to.
    #   @return [String]
    #
    # @!attribute [rw] scope_id
    #   The ID of what the limit applies to: your AWS account ID for `POOL`,
    #   the group ID for `GROUP`, or the user ID for `USER`.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource that is limited.
    #   @return [String]
    #
    # @!attribute [rw] usage_limit
    #   The limit, in credits. Absent when the scope has no limit.
    #   @return [Float]
    #
    # @!attribute [rw] effective_from
    #   The date and time when the limit took effect.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/UsageLimitSummary AWS API Documentation
    #
    class UsageLimitSummary < Struct.new(
      :scope,
      :scope_id,
      :resource_type,
      :usage_limit,
      :effective_from)
      SENSITIVE = []
      include Aws::Structure
    end

    # A user in your external identity provider.
    #
    # @!attribute [rw] user_id
    #   The user's ID in your external identity provider.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The user name that identifies the user in the external identity
    #   provider.
    #   @return [String]
    #
    # @!attribute [rw] full_name
    #   The user's full name.
    #   @return [Types::Name]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/User AWS API Documentation
    #
    class User < Struct.new(
      :user_id,
      :name,
      :full_name)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # The input fails to satisfy the constraints specified by the service.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why the request failed validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/kiro-admin-2025-01-12/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

