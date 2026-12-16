# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::CODA
  module Types

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation to accept.
    #   @return [String]
    #
    # @!attribute [rw] acknowledgments
    #   The acknowledgments that you make when accepting the delegation. The
    #   list must contain `POLICY_AND_SCOPE_REVIEWED`; otherwise, the
    #   request fails. By providing this value, you confirm that you have
    #   reviewed the request description and the underlying policies, and
    #   that you understand the scope of access being granted. You
    #   understand that you are responsible for all actions taken by the
    #   delegated party using credentials issued under this delegation.
    #   @return [Array<String>]
    #
    # @!attribute [rw] capability_parameters
    #   Per-capability inputs, keyed by capability ARN. You can set only
    #   `RoleName`, which replaces the role name set on CreateDelegation.
    #   `RoleName` is required for a capability that provisions an IAM role
    #   and has no role name set, and is not allowed for a capability that
    #   provisions no IAM role. If an entry sets `Parameters` or sets
    #   neither member, the request fails.
    #   @return [Array<Types::DelegationCapabilityParameter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AcceptDelegationInput AWS API Documentation
    #
    class AcceptDelegationInput < Struct.new(
      :client_token,
      :delegation_arn,
      :acknowledgments,
      :capability_parameters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The updated delegation.
    #   @return [Types::DelegationTransition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AcceptDelegationOutput AWS API Documentation
    #
    class AcceptDelegationOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation whose pending renewal to accept.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AcceptDelegationRenewalInput AWS API Documentation
    #
    class AcceptDelegationRenewalInput < Struct.new(
      :client_token,
      :delegation_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The updated delegation.
    #   @return [Types::DelegationTransition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AcceptDelegationRenewalOutput AWS API Documentation
    #
    class AcceptDelegationRenewalOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # You don't have permission to perform this action.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An access group. The resource policy of an access group controls which
    # principals can call the IssueGrantContext operation of IAM CODA Access
    # for the capability grants associated with it. To get the resource
    # policy, call GetAccessGroupPolicy.
    #
    # @!attribute [rw] access_group_arn
    #   The ARN of the access group.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the access group.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the access group was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the access group was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] description
    #   A description of the access group.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags attached to the access group.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AccessGroupDetail AWS API Documentation
    #
    class AccessGroupDetail < Struct.new(
      :access_group_arn,
      :name,
      :created_at,
      :updated_at,
      :description,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # An access group as returned by ListAccessGroups. For full detail, call
    # GetAccessGroup.
    #
    # @!attribute [rw] access_group_arn
    #   The ARN of the access group.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the access group.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the access group was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the access group was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AccessGroupSummary AWS API Documentation
    #
    class AccessGroupSummary < Struct.new(
      :access_group_arn,
      :name,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] access_group_arn
    #   The ARN of the access group to associate the capability grant with.
    #   @return [String]
    #
    # @!attribute [rw] capability_grant_arn
    #   The ARN of the capability grant to associate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AssociateCapabilityGrantInput AWS API Documentation
    #
    class AssociateCapabilityGrantInput < Struct.new(
      :client_token,
      :access_group_arn,
      :capability_grant_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/AssociateCapabilityGrantOutput AWS API Documentation
    #
    class AssociateCapabilityGrantOutput < Aws::EmptyStructure; end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation to cancel.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CancelDelegationInput AWS API Documentation
    #
    class CancelDelegationInput < Struct.new(
      :client_token,
      :delegation_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The updated delegation.
    #   @return [Types::DelegationDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CancelDelegationOutput AWS API Documentation
    #
    class CancelDelegationOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # A permission template that a service provider can delegate to a
    # customer's accounts. A `DELEGATION_AND_ACCESS` capability provisions
    # an IAM role; a `DELEGATION_ONLY` capability does not. A capability
    # cannot be changed after creation.
    #
    # @!attribute [rw] capability_arn
    #   The ARN of the capability.
    #   @return [String]
    #
    # @!attribute [rw] owner_type
    #   The type of owner of the capability.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the capability.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the capability.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the capability.
    #   @return [String]
    #
    # @!attribute [rw] default_role_name
    #   The default name for the IAM role provisioned in linked accounts.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the capability was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the capability was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] managed_policy_arns
    #   The ARNs of the Amazon Web Services managed policies attached to the
    #   role.
    #   @return [Array<String>]
    #
    # @!attribute [rw] policy_document
    #   The inline IAM policy template of a `DELEGATION_AND_ACCESS`
    #   capability. String values can use `{{AccountId}}`, which resolves to
    #   the account that each role is created in, and `{{params.<name>}}`,
    #   where `<name>` is a parameter declared in `ParameterDefinitions`.
    #   @return [String]
    #
    # @!attribute [rw] parameter_definitions
    #   The parameters that the capability accepts.
    #   @return [Array<Types::CapabilityParameterDefinition>]
    #
    # @!attribute [rw] tags
    #   The tags attached to the capability.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CapabilityDetail AWS API Documentation
    #
    class CapabilityDetail < Struct.new(
      :capability_arn,
      :owner_type,
      :name,
      :description,
      :type,
      :default_role_name,
      :created_at,
      :updated_at,
      :managed_policy_arns,
      :policy_document,
      :parameter_definitions,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A capability grant for one capability of an accepted delegation in one
    # linked account. A `DELEGATION_AND_ACCESS` grant has an IAM role in the
    # linked account; a `DELEGATION_ONLY` grant is an entitlement with no
    # role.
    #
    # @!attribute [rw] capability_grant_arn
    #   The ARN of the grant.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation that the grant belongs to.
    #   @return [String]
    #
    # @!attribute [rw] capability_arn
    #   The ARN of the capability that the grant was issued against.
    #   @return [String]
    #
    # @!attribute [rw] linked_account_arn
    #   The ARN of the linked account that the grant is for. For a
    #   `DELEGATION_AND_ACCESS` grant, the grant's IAM role is in this
    #   account.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the grant.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the grant.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The delegation's expiration date and time when the grant was
    #   created. A renewal does not update this value; for the current
    #   expiration, see the delegation's `ExpiresAt`.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the grant was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the grant was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] role_arn
    #   The ARN of the IAM role provisioned for the grant. This member is
    #   present only for `DELEGATION_AND_ACCESS` grants.
    #   @return [String]
    #
    # @!attribute [rw] parameters
    #   The parameter values of the grant, as supplied on its delegation.
    #   @return [Array<Types::ParameterValue>]
    #
    # @!attribute [rw] tags
    #   The tags attached to the grant.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CapabilityGrantDetail AWS API Documentation
    #
    class CapabilityGrantDetail < Struct.new(
      :capability_grant_arn,
      :delegation_arn,
      :capability_arn,
      :linked_account_arn,
      :type,
      :status,
      :expires_at,
      :created_at,
      :updated_at,
      :role_arn,
      :parameters,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A capability grant as returned by ListCapabilityGrants. For full
    # detail, call GetCapabilityGrant.
    #
    # @!attribute [rw] capability_grant_arn
    #   The ARN of the grant.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation that the grant belongs to.
    #   @return [String]
    #
    # @!attribute [rw] capability_arn
    #   The ARN of the capability that the grant was issued against.
    #   @return [String]
    #
    # @!attribute [rw] linked_account_arn
    #   The ARN of the linked account that the grant is for. For a
    #   `DELEGATION_AND_ACCESS` grant, the grant's IAM role is in this
    #   account.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the grant.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the grant.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The delegation's expiration date and time when the grant was
    #   created. A renewal does not update this value; for the current
    #   expiration, see the delegation's `ExpiresAt`.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the grant was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the grant was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CapabilityGrantSummary AWS API Documentation
    #
    class CapabilityGrantSummary < Struct.new(
      :capability_grant_arn,
      :delegation_arn,
      :capability_arn,
      :linked_account_arn,
      :type,
      :status,
      :expires_at,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A parameter that a capability accepts when it is delegated.
    #
    # @!attribute [rw] name
    #   The name of the parameter.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The data type of the parameter's value.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the parameter.
    #   @return [String]
    #
    # @!attribute [rw] is_required
    #   Specifies whether a value for the parameter is required.
    #   @return [Boolean]
    #
    # @!attribute [rw] source
    #   The source of the parameter's value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CapabilityParameterDefinition AWS API Documentation
    #
    class CapabilityParameterDefinition < Struct.new(
      :name,
      :type,
      :description,
      :is_required,
      :source)
      SENSITIVE = []
      include Aws::Structure
    end

    # A capability as returned by ListCapabilities. For full detail, call
    # GetCapability.
    #
    # @!attribute [rw] capability_arn
    #   The ARN of the capability.
    #   @return [String]
    #
    # @!attribute [rw] owner_type
    #   The type of owner of the capability.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the capability.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the capability.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the capability.
    #   @return [String]
    #
    # @!attribute [rw] default_role_name
    #   The default name for the IAM role provisioned in linked accounts.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the capability was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the capability was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CapabilitySummary AWS API Documentation
    #
    class CapabilitySummary < Struct.new(
      :capability_arn,
      :owner_type,
      :name,
      :description,
      :type,
      :default_role_name,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list filter condition on the type of a capability.
    #
    # @!attribute [rw] comparison
    #   The comparison applied to `Value`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The type to compare with. If the condition has no value, the request
    #   fails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CapabilityTypeFilter AWS API Documentation
    #
    class CapabilityTypeFilter < Struct.new(
      :comparison,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was rejected because it conflicts with the current state
    # of the resource.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ARN of the resource that is in conflict. This member is present
    #   only when the error identifies a resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that is in conflict. This member is present
    #   only when the error identifies a resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the access group. Names do not have to be unique.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the access group.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to attach to the access group.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateAccessGroupInput AWS API Documentation
    #
    class CreateAccessGroupInput < Struct.new(
      :client_token,
      :name,
      :description,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_group
    #   The created access group.
    #   @return [Types::AccessGroupDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateAccessGroupOutput AWS API Documentation
    #
    class CreateAccessGroupOutput < Struct.new(
      :access_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the capability. Names do not have to be unique.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the capability. A `DELEGATION_AND_ACCESS` capability
    #   must specify `ManagedPolicyArns`, `PolicyDocument`, or both. A
    #   `DELEGATION_ONLY` capability cannot specify `DefaultRoleName`,
    #   `ManagedPolicyArns`, or `PolicyDocument`.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the capability, shown to the customer in each
    #   delegation that includes the capability.
    #   @return [String]
    #
    # @!attribute [rw] default_role_name
    #   The default name for the IAM role provisioned in linked accounts.
    #   @return [String]
    #
    # @!attribute [rw] managed_policy_arns
    #   The ARNs of the Amazon Web Services managed policies to attach to
    #   the role. Each ARN must identify an existing Amazon Web Services
    #   managed policy.
    #   @return [Array<String>]
    #
    # @!attribute [rw] policy_document
    #   The inline IAM policy template of the capability. String values can
    #   use `{{AccountId}}`, which resolves to the account that each role is
    #   created in, and `{{params.<name>}}`, where `<name>` is a parameter
    #   declared in `ParameterDefinitions`. If the template contains any
    #   other `{{...}}` text, the request fails. With its variables
    #   resolved, the document must be a valid IAM identity-based policy of
    #   at most 10,240 characters, not counting white space.
    #   @return [String]
    #
    # @!attribute [rw] parameter_definitions
    #   The parameters that the capability accepts.
    #   @return [Array<Types::CapabilityParameterDefinition>]
    #
    # @!attribute [rw] tags
    #   The tags to attach to the capability.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateCapabilityInput AWS API Documentation
    #
    class CreateCapabilityInput < Struct.new(
      :client_token,
      :name,
      :type,
      :description,
      :default_role_name,
      :managed_policy_arns,
      :policy_document,
      :parameter_definitions,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] capability
    #   The created capability.
    #   @return [Types::CapabilityDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateCapabilityOutput AWS API Documentation
    #
    class CreateCapabilityOutput < Struct.new(
      :capability)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] package_arn
    #   The ARN of the package to delegate. You must own the package.
    #   @return [String]
    #
    # @!attribute [rw] default_access_group_arn
    #   The ARN of the access group that capability grants are associated
    #   with when the delegation is accepted. You must own the access group.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The customer target: a single account, an entire organization, or
    #   specific organizational units (OUs). The target account, or the
    #   management account of the target organization, cannot be your
    #   account.
    #   @return [Types::DelegationTarget]
    #
    # @!attribute [rw] target_name
    #   A label that you assign to the delegation's target, such as the
    #   customer's name. It cannot be changed after creation.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the delegation and its grants expire. The
    #   value must be at least 8 days after the request and no later than
    #   23:59:59 UTC on the date 3 calendar years after the UTC date of the
    #   request (February 28 for a request on February 29). Both bounds are
    #   inclusive.
    #   @return [Time]
    #
    # @!attribute [rw] message
    #   A message delivered to the customer with the offer.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the delegation, shown to the customer.
    #   @return [String]
    #
    # @!attribute [rw] capability_parameters
    #   Per-capability inputs for the package's capabilities, one entry per
    #   capability, keyed by capability ARN. An entry can set parameter
    #   values and a `RoleName` to use for the capability in place of its
    #   `DefaultRoleName`. An entry that sets neither has no effect.
    #   @return [Array<Types::DelegationCapabilityParameter>]
    #
    # @!attribute [rw] role_tags
    #   The tags to apply to the IAM roles provisioned in linked accounts.
    #   Tag keys cannot begin with `aws:` or `coda:`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] tags
    #   The tags to attach to the delegation.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateDelegationInput AWS API Documentation
    #
    class CreateDelegationInput < Struct.new(
      :client_token,
      :package_arn,
      :default_access_group_arn,
      :target,
      :target_name,
      :expires_at,
      :message,
      :description,
      :capability_parameters,
      :role_tags,
      :tags)
      SENSITIVE = [:target_name, :message]
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The created delegation.
    #   @return [Types::DelegationDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateDelegationOutput AWS API Documentation
    #
    class CreateDelegationOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation to renew.
    #   @return [String]
    #
    # @!attribute [rw] proposed_expires_at
    #   The proposed expiration date and time. The value must be in the
    #   future, after the delegation's current `ExpiresAt`, and no later
    #   than 23:59:59 UTC (inclusive) on the date 3 calendar years after the
    #   UTC date of the request (February 28 for a request on February 29).
    #   @return [Time]
    #
    # @!attribute [rw] message
    #   A message delivered to the customer with the renewal proposal.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateDelegationRenewalInput AWS API Documentation
    #
    class CreateDelegationRenewalInput < Struct.new(
      :client_token,
      :delegation_arn,
      :proposed_expires_at,
      :message)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The updated delegation.
    #   @return [Types::DelegationDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreateDelegationRenewalOutput AWS API Documentation
    #
    class CreateDelegationRenewalOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the package. Names do not have to be unique.
    #   @return [String]
    #
    # @!attribute [rw] capability_arns
    #   The ARNs of the capabilities to bundle.
    #   @return [Array<String>]
    #
    # @!attribute [rw] description
    #   A description of the package.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to attach to the package.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreatePackageInput AWS API Documentation
    #
    class CreatePackageInput < Struct.new(
      :client_token,
      :name,
      :capability_arns,
      :description,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] package
    #   The created package.
    #   @return [Types::PackageDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/CreatePackageOutput AWS API Documentation
    #
    class CreatePackageOutput < Struct.new(
      :package)
      SENSITIVE = []
      include Aws::Structure
    end

    # The permissions that a delegation provisions for one capability, shown
    # to the customer before acceptance.
    #
    # @!attribute [rw] capability_arn
    #   The ARN of the capability.
    #   @return [String]
    #
    # @!attribute [rw] capability_name
    #   The name of the capability as it was when the delegation was
    #   created.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the capability, shown to the customer before
    #   acceptance.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   The type of capability grant that the capability provisions.
    #   @return [String]
    #
    # @!attribute [rw] role_name
    #   The name of the IAM role provisioned in each linked account for the
    #   capability. This member is present only when the capability
    #   provisions an IAM role and a role name is set.
    #   @return [String]
    #
    # @!attribute [rw] parameters
    #   The parameter values supplied for the capability on the delegation.
    #   @return [Array<Types::ParameterValue>]
    #
    # @!attribute [rw] managed_policy_arns
    #   The ARNs of the Amazon Web Services managed policies attached to the
    #   role.
    #   @return [Array<String>]
    #
    # @!attribute [rw] policy_document
    #   The inline IAM policy template of the capability as it was when the
    #   delegation was created. Variables are not substituted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DelegationCapability AWS API Documentation
    #
    class DelegationCapability < Struct.new(
      :capability_arn,
      :capability_name,
      :description,
      :grant_type,
      :role_name,
      :parameters,
      :managed_policy_arns,
      :policy_document)
      SENSITIVE = []
      include Aws::Structure
    end

    # Per-capability inputs for one capability in a delegation: parameter
    # values and an IAM role name. On AcceptDelegation, an entry must set a
    # member other than `CapabilityArn`. On CreateDelegation, an entry that
    # sets no other member has no effect.
    #
    # @!attribute [rw] capability_arn
    #   The ARN of the capability that the entry applies to.
    #   @return [String]
    #
    # @!attribute [rw] parameters
    #   Values for the capability's parameters, each naming one of its
    #   parameter definitions. You can set this member only on
    #   CreateDelegation, and the values cannot be changed after creation.
    #   @return [Array<Types::ParameterValue>]
    #
    # @!attribute [rw] role_name
    #   The name of the IAM role to provision in linked accounts for the
    #   capability. On CreateDelegation, the name replaces the capability's
    #   `DefaultRoleName`. On AcceptDelegation, it replaces the name set on
    #   CreateDelegation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DelegationCapabilityParameter AWS API Documentation
    #
    class DelegationCapabilityParameter < Struct.new(
      :capability_arn,
      :parameters,
      :role_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # A service provider's offer to provision one or more capabilities in a
    # customer account, or in an organization or organizational units (OUs)
    # in Organizations.
    #
    # A delegation in `REJECTED`, `CANCELLED`, `REQUEST_EXPIRED`, `EXPIRED`,
    # or `REVOKED` status continues to appear in ListDelegations results.
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation.
    #   @return [String]
    #
    # @!attribute [rw] package_arn
    #   The ARN of the delegated package.
    #   @return [String]
    #
    # @!attribute [rw] target_account_id
    #   The account that the delegation is offered to and that accepts it:
    #   the target account, or the organization's management account for an
    #   organization or organizational unit (OU) target. An OU target does
    #   not cover this account. For the full scope, see the delegation's
    #   `Target`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the delegation.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason most recently given when the delegation was rejected or
    #   revoked, or when a renewal was rejected.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the delegation, set by the service provider and
    #   shown to the customer. It cannot be changed after creation.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the delegation and its grants expire.
    #   @return [Time]
    #
    # @!attribute [rw] accepted_at
    #   The date and time when the delegation was accepted.
    #   @return [Time]
    #
    # @!attribute [rw] revoked_at
    #   The date and time when the delegation was revoked.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the delegation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the delegation was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] renewal_status
    #   The status of the delegation's most recent renewal. `Status`
    #   remains `ACCEPTED` throughout a renewal.
    #   @return [String]
    #
    # @!attribute [rw] proposed_expires_at
    #   The expiration date and time that the service provider most recently
    #   proposed in a renewal. The proposal is pending only while
    #   `RenewalStatus` is `PENDING_RENEWAL`. After a rejection, this member
    #   keeps the rejected value. After an acceptance, this member is
    #   removed and `ExpiresAt` has the accepted value.
    #   @return [Time]
    #
    # @!attribute [rw] default_access_group_arn
    #   The ARN of the access group that capability grants are associated
    #   with when the delegation is accepted. This member is returned only
    #   to the service provider that created the delegation.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The target as the delegation was created: a single account, an
    #   entire organization, or specific organizational units (OUs).
    #   @return [Types::DelegationTarget]
    #
    # @!attribute [rw] target_name
    #   A label that the service provider assigns to the delegation's
    #   target, such as the customer's name. It is returned only to the
    #   service provider that created the delegation and cannot be changed
    #   after creation.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The message most recently delivered to the customer: from the
    #   original offer, or the latest renewal proposal.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags attached to the delegation. This member is returned only to
    #   the service provider that created the delegation.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] role_tags
    #   The tags applied to the IAM roles provisioned in linked accounts.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] acceptance_acknowledgments
    #   The acknowledgments that the customer made when accepting the
    #   delegation.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DelegationDetail AWS API Documentation
    #
    class DelegationDetail < Struct.new(
      :delegation_arn,
      :package_arn,
      :target_account_id,
      :status,
      :status_reason,
      :description,
      :expires_at,
      :accepted_at,
      :revoked_at,
      :created_at,
      :updated_at,
      :renewal_status,
      :proposed_expires_at,
      :default_access_group_arn,
      :target,
      :target_name,
      :message,
      :tags,
      :role_tags,
      :acceptance_acknowledgments)
      SENSITIVE = [:status_reason, :target_name, :message]
      include Aws::Structure
    end

    # A list filter condition on the status of a delegation.
    #
    # @!attribute [rw] comparison
    #   The comparison applied to `Value`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The status to compare with. If the condition has no value, the
    #   request fails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DelegationStatusFilter AWS API Documentation
    #
    class DelegationStatusFilter < Struct.new(
      :comparison,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # A delegation as returned by ListDelegations. For full detail, call
    # GetDelegation.
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation.
    #   @return [String]
    #
    # @!attribute [rw] package_arn
    #   The ARN of the delegated package.
    #   @return [String]
    #
    # @!attribute [rw] target_account_id
    #   The account that the delegation is offered to and that accepts it:
    #   the target account, or the organization's management account for an
    #   organization or organizational unit (OU) target. An OU target does
    #   not cover this account. For the full scope, see the delegation's
    #   `Target`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the delegation.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason most recently given when the delegation was rejected or
    #   revoked, or when a renewal was rejected.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the delegation, set by the service provider and
    #   shown to the customer. It cannot be changed after creation.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the delegation and its grants expire.
    #   @return [Time]
    #
    # @!attribute [rw] accepted_at
    #   The date and time when the delegation was accepted.
    #   @return [Time]
    #
    # @!attribute [rw] revoked_at
    #   The date and time when the delegation was revoked.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the delegation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the delegation was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] renewal_status
    #   The status of the delegation's most recent renewal. `Status`
    #   remains `ACCEPTED` throughout a renewal.
    #   @return [String]
    #
    # @!attribute [rw] target_name
    #   A label that the service provider assigns to the delegation's
    #   target, such as the customer's name. It is returned only to the
    #   service provider that created the delegation and cannot be changed
    #   after creation.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags attached to the delegation. This member is returned only to
    #   the service provider that created the delegation.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DelegationSummary AWS API Documentation
    #
    class DelegationSummary < Struct.new(
      :delegation_arn,
      :package_arn,
      :target_account_id,
      :status,
      :status_reason,
      :description,
      :expires_at,
      :accepted_at,
      :revoked_at,
      :created_at,
      :updated_at,
      :renewal_status,
      :target_name,
      :tags)
      SENSITIVE = [:status_reason, :target_name]
      include Aws::Structure
    end

    # The customer target of a delegation: a single account, an entire
    # organization in Organizations, or specific organizational units (OUs)
    # within an organization.
    #
    # @note DelegationTarget is a union - when making an API calls you must set exactly one of the members.
    #
    # @note DelegationTarget is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of DelegationTarget corresponding to the set member.
    #
    # @!attribute [rw] account
    #   A single customer account.
    #   @return [String]
    #
    # @!attribute [rw] organization
    #   An entire customer organization.
    #   @return [Types::OrganizationTarget]
    #
    # @!attribute [rw] organizational_units
    #   Specific organizational units (OUs) within a customer organization.
    #   @return [Types::OrganizationalUnitsTarget]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DelegationTarget AWS API Documentation
    #
    class DelegationTarget < Struct.new(
      :account,
      :organization,
      :organizational_units,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Account < DelegationTarget; end
      class Organization < DelegationTarget; end
      class OrganizationalUnits < DelegationTarget; end
      class Unknown < DelegationTarget; end
    end

    # A delegation as returned by the operations that accept, reject, or
    # revoke it, and by the operations that accept or reject its renewal.
    # For full detail, call GetDelegation.
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation.
    #   @return [String]
    #
    # @!attribute [rw] package_arn
    #   The ARN of the delegated package.
    #   @return [String]
    #
    # @!attribute [rw] target_account_id
    #   The account that the delegation is offered to and that accepts it:
    #   the target account, or the organization's management account for an
    #   organization or organizational unit (OU) target. An OU target does
    #   not cover this account. For the full scope, see the delegation's
    #   `Target`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the delegation.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason most recently given when the delegation was rejected or
    #   revoked, or when a renewal was rejected.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the delegation, set by the service provider and
    #   shown to the customer. It cannot be changed after creation.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the delegation and its grants expire.
    #   @return [Time]
    #
    # @!attribute [rw] accepted_at
    #   The date and time when the delegation was accepted.
    #   @return [Time]
    #
    # @!attribute [rw] revoked_at
    #   The date and time when the delegation was revoked.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the delegation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the delegation was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] renewal_status
    #   The status of the delegation's most recent renewal. `Status`
    #   remains `ACCEPTED` throughout a renewal.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The target as the delegation was created: a single account, an
    #   entire organization, or specific organizational units (OUs).
    #   @return [Types::DelegationTarget]
    #
    # @!attribute [rw] acceptance_acknowledgments
    #   The acknowledgments that the customer made when accepting the
    #   delegation.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DelegationTransition AWS API Documentation
    #
    class DelegationTransition < Struct.new(
      :delegation_arn,
      :package_arn,
      :target_account_id,
      :status,
      :status_reason,
      :description,
      :expires_at,
      :accepted_at,
      :revoked_at,
      :created_at,
      :updated_at,
      :renewal_status,
      :target,
      :acceptance_acknowledgments)
      SENSITIVE = [:status_reason]
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] access_group_arn
    #   The ARN of the access group to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeleteAccessGroupInput AWS API Documentation
    #
    class DeleteAccessGroupInput < Struct.new(
      :client_token,
      :access_group_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeleteAccessGroupOutput AWS API Documentation
    #
    class DeleteAccessGroupOutput < Aws::EmptyStructure; end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] capability_arn
    #   The ARN of the capability to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeleteCapabilityInput AWS API Documentation
    #
    class DeleteCapabilityInput < Struct.new(
      :client_token,
      :capability_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeleteCapabilityOutput AWS API Documentation
    #
    class DeleteCapabilityOutput < Aws::EmptyStructure; end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] package_arn
    #   The ARN of the package to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeletePackageInput AWS API Documentation
    #
    class DeletePackageInput < Struct.new(
      :client_token,
      :package_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DeletePackageOutput AWS API Documentation
    #
    class DeletePackageOutput < Aws::EmptyStructure; end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] access_group_arn
    #   The ARN of the access group to disassociate the capability grant
    #   from.
    #   @return [String]
    #
    # @!attribute [rw] capability_grant_arn
    #   The ARN of the capability grant to disassociate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DisassociateCapabilityGrantInput AWS API Documentation
    #
    class DisassociateCapabilityGrantInput < Struct.new(
      :client_token,
      :access_group_arn,
      :capability_grant_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/DisassociateCapabilityGrantOutput AWS API Documentation
    #
    class DisassociateCapabilityGrantOutput < Aws::EmptyStructure; end

    # @!attribute [rw] access_group_arn
    #   The ARN of the access group to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetAccessGroupInput AWS API Documentation
    #
    class GetAccessGroupInput < Struct.new(
      :access_group_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_group
    #   The access group.
    #   @return [Types::AccessGroupDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetAccessGroupOutput AWS API Documentation
    #
    class GetAccessGroupOutput < Struct.new(
      :access_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_group_arn
    #   The ARN of the access group whose resource policy to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetAccessGroupPolicyInput AWS API Documentation
    #
    class GetAccessGroupPolicyInput < Struct.new(
      :access_group_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] policy_document
    #   The resource policy of the access group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetAccessGroupPolicyOutput AWS API Documentation
    #
    class GetAccessGroupPolicyOutput < Struct.new(
      :policy_document)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] capability_grant_arn
    #   The ARN of the capability grant to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetCapabilityGrantInput AWS API Documentation
    #
    class GetCapabilityGrantInput < Struct.new(
      :capability_grant_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] capability_grant
    #   The capability grant.
    #   @return [Types::CapabilityGrantDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetCapabilityGrantOutput AWS API Documentation
    #
    class GetCapabilityGrantOutput < Struct.new(
      :capability_grant)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] capability_arn
    #   The ARN of the capability to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetCapabilityInput AWS API Documentation
    #
    class GetCapabilityInput < Struct.new(
      :capability_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] capability
    #   The capability.
    #   @return [Types::CapabilityDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetCapabilityOutput AWS API Documentation
    #
    class GetCapabilityOutput < Struct.new(
      :capability)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetDelegationInput AWS API Documentation
    #
    class GetDelegationInput < Struct.new(
      :delegation_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The delegation.
    #   @return [Types::DelegationDetail]
    #
    # @!attribute [rw] capabilities
    #   The permissions that each capability of the delegation provisions,
    #   shown to the customer before acceptance.
    #   @return [Array<Types::DelegationCapability>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetDelegationOutput AWS API Documentation
    #
    class GetDelegationOutput < Struct.new(
      :delegation,
      :capabilities)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] linked_account_arn
    #   The ARN of the linked account to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetLinkedAccountInput AWS API Documentation
    #
    class GetLinkedAccountInput < Struct.new(
      :linked_account_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] linked_account
    #   The linked account.
    #   @return [Types::LinkedAccountDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetLinkedAccountOutput AWS API Documentation
    #
    class GetLinkedAccountOutput < Struct.new(
      :linked_account)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] package_arn
    #   The ARN of the package to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetPackageInput AWS API Documentation
    #
    class GetPackageInput < Struct.new(
      :package_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] package
    #   The package.
    #   @return [Types::PackageDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetPackageOutput AWS API Documentation
    #
    class GetPackageOutput < Struct.new(
      :package)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetSettingsInput AWS API Documentation
    #
    class GetSettingsInput < Aws::EmptyStructure; end

    # @!attribute [rw] settings
    #   The settings of the account. This member is present only when the
    #   account has settings.
    #   @return [Types::SettingsDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GetSettingsOutput AWS API Documentation
    #
    class GetSettingsOutput < Struct.new(
      :settings)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list filter condition on the status of a capability grant.
    #
    # @!attribute [rw] comparison
    #   The comparison applied to `Value`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The status to compare with. If the condition has no value, the
    #   request fails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GrantStatusFilter AWS API Documentation
    #
    class GrantStatusFilter < Struct.new(
      :comparison,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list filter condition on the type of a capability grant.
    #
    # @!attribute [rw] comparison
    #   The comparison applied to `Value`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The type to compare with. If the condition has no value, the request
    #   fails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/GrantTypeFilter AWS API Documentation
    #
    class GrantTypeFilter < Struct.new(
      :comparison,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request failed because of an unexpected server-side error.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A customer Amazon Web Services account for which the service provider
    # has at least one capability grant. IAM CODA creates the linked account
    # when it first creates a grant for the account and deletes it when the
    # service provider's last grant for the account ends. The display name
    # and tags are set by the service provider; a linked account that is
    # created again later starts without them.
    #
    # @!attribute [rw] linked_account_arn
    #   The ARN of the linked account.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name that the service provider set for the linked
    #   account.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the linked account was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the linked account was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags attached to the linked account.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/LinkedAccountDetail AWS API Documentation
    #
    class LinkedAccountDetail < Struct.new(
      :linked_account_arn,
      :display_name,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A linked account as returned by ListLinkedAccounts. For full detail,
    # call GetLinkedAccount.
    #
    # @!attribute [rw] linked_account_arn
    #   The ARN of the linked account.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name that the service provider set for the linked
    #   account.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the linked account was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the linked account was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/LinkedAccountSummary AWS API Documentation
    #
    class LinkedAccountSummary < Struct.new(
      :linked_account_arn,
      :display_name,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A filter that returns only access groups whose name contains the
    #   specified value (case-sensitive). The value can have up to 256
    #   characters. This filter accepts the `CONTAINS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @!attribute [rw] capability_grant_arn
    #   A filter that returns only access groups that the specified
    #   capability grant is associated with. This filter accepts the
    #   `EQUALS` comparison. To list the grants associated with an access
    #   group, call ListCapabilityGrants with `AccessGroupArn`.
    #   @return [Array<Types::StringFilter>]
    #
    # @!attribute [rw] linked_account_arn
    #   A filter that returns only access groups that have associated grants
    #   for the specified linked account. This filter accepts the `EQUALS`
    #   comparison. To list the grants associated with an access group, call
    #   ListCapabilityGrants with `AccessGroupArn`.
    #   @return [Array<Types::StringFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListAccessGroupsInput AWS API Documentation
    #
    class ListAccessGroupsInput < Struct.new(
      :max_results,
      :next_token,
      :name,
      :capability_grant_arn,
      :linked_account_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The pagination token to pass to the next request. This member is
    #   present only when more results are available.
    #   @return [String]
    #
    # @!attribute [rw] access_groups
    #   A list of access groups.
    #   @return [Array<Types::AccessGroupSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListAccessGroupsOutput AWS API Documentation
    #
    class ListAccessGroupsOutput < Struct.new(
      :next_token,
      :access_groups)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #   @return [String]
    #
    # @!attribute [rw] owner_type
    #   The ownership scope to list. `SERVICE_PROVIDER` lists your
    #   capabilities, and `AWS_MANAGED` lists Amazon Web Services managed
    #   capabilities.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A filter that returns only capabilities whose name contains the
    #   specified value (case-sensitive). The value can have up to 128
    #   characters. This filter accepts the `CONTAINS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @!attribute [rw] type
    #   A filter that returns only capabilities of the specified type. This
    #   filter accepts the `EQUALS` comparison.
    #   @return [Array<Types::CapabilityTypeFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListCapabilitiesInput AWS API Documentation
    #
    class ListCapabilitiesInput < Struct.new(
      :max_results,
      :next_token,
      :owner_type,
      :name,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The pagination token to pass to the next request. This member is
    #   present only when more results are available.
    #   @return [String]
    #
    # @!attribute [rw] capabilities
    #   A list of capabilities.
    #   @return [Array<Types::CapabilitySummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListCapabilitiesOutput AWS API Documentation
    #
    class ListCapabilitiesOutput < Struct.new(
      :next_token,
      :capabilities)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #   @return [String]
    #
    # @!attribute [rw] access_group_arn
    #   A filter that returns only grants associated with the specified
    #   access group. This filter accepts the `EQUALS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @!attribute [rw] capability_arn
    #   A filter on the capability of the grants. If you own the grants,
    #   only grants for the specified capability are returned. If you are
    #   the delegation's target account, you must specify this filter with
    #   `DelegationArn`, the capability must be in the delegation, and the
    #   grants of all of the delegation's capabilities are returned. This
    #   filter accepts the `EQUALS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @!attribute [rw] delegation_arn
    #   A filter that returns only grants produced by the specified
    #   delegation. This filter accepts the `EQUALS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @!attribute [rw] linked_account_arn
    #   A filter that returns only grants for the specified linked account.
    #   This filter accepts the `EQUALS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @!attribute [rw] status
    #   A filter that returns only grants with the specified status. This
    #   filter accepts the `EQUALS` comparison.
    #   @return [Array<Types::GrantStatusFilter>]
    #
    # @!attribute [rw] type
    #   A filter that returns only grants of the specified type. This filter
    #   accepts the `EQUALS` comparison.
    #   @return [Array<Types::GrantTypeFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListCapabilityGrantsInput AWS API Documentation
    #
    class ListCapabilityGrantsInput < Struct.new(
      :max_results,
      :next_token,
      :access_group_arn,
      :capability_arn,
      :delegation_arn,
      :linked_account_arn,
      :status,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The pagination token to pass to the next request. This member is
    #   present only when more results are available.
    #   @return [String]
    #
    # @!attribute [rw] capability_grants
    #   A list of capability grants.
    #   @return [Array<Types::CapabilityGrantSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListCapabilityGrantsOutput AWS API Documentation
    #
    class ListCapabilityGrantsOutput < Struct.new(
      :next_token,
      :capability_grants)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #   @return [String]
    #
    # @!attribute [rw] direction
    #   The direction of the listing. `OUTGOING` lists delegations that you
    #   offered. `INCOMING` lists delegations whose `TargetAccountId` is
    #   your account; member accounts of a targeted organization do not see
    #   the delegation. If you do not specify this parameter, the default is
    #   `OUTGOING`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   A filter that returns only delegations with the specified status.
    #   This filter accepts the `EQUALS` comparison.
    #   @return [Array<Types::DelegationStatusFilter>]
    #
    # @!attribute [rw] renewal_status
    #   A filter that returns only delegations with the specified renewal
    #   status. You can combine this filter with `Status`, which remains
    #   `ACCEPTED` throughout a renewal. This filter accepts the `EQUALS`
    #   comparison.
    #   @return [Array<Types::RenewalStatusFilter>]
    #
    # @!attribute [rw] target_account_id
    #   A filter that returns only delegations that target the specified
    #   Amazon Web Services account. For a delegation that targets an
    #   organization or organizational units (OUs), this is the
    #   organization's management account, not a member account. If
    #   `Direction` is `INCOMING`, the request fails. This filter accepts
    #   the `EQUALS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListDelegationsInput AWS API Documentation
    #
    class ListDelegationsInput < Struct.new(
      :max_results,
      :next_token,
      :direction,
      :status,
      :renewal_status,
      :target_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The pagination token to pass to the next request. This member is
    #   present only when more results are available.
    #   @return [String]
    #
    # @!attribute [rw] delegations
    #   A list of delegations.
    #   @return [Array<Types::DelegationSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListDelegationsOutput AWS API Documentation
    #
    class ListDelegationsOutput < Struct.new(
      :next_token,
      :delegations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   A filter that returns only linked accounts whose display name
    #   contains the specified value (case-sensitive). The value can have up
    #   to 256 characters. This filter accepts the `CONTAINS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListLinkedAccountsInput AWS API Documentation
    #
    class ListLinkedAccountsInput < Struct.new(
      :max_results,
      :next_token,
      :display_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The pagination token to pass to the next request. This member is
    #   present only when more results are available.
    #   @return [String]
    #
    # @!attribute [rw] linked_accounts
    #   A list of linked accounts.
    #   @return [Array<Types::LinkedAccountSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListLinkedAccountsOutput AWS API Documentation
    #
    class ListLinkedAccountsOutput < Struct.new(
      :next_token,
      :linked_accounts)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return per page. If you do not
    #   specify this parameter, the default is 50. A page can contain fewer
    #   results, or none, when more are available.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it with the
    #   same request parameters. If the token is expired or not valid, the
    #   request fails.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A filter that returns only packages whose name contains the
    #   specified value (case-sensitive). The value can have up to 256
    #   characters. This filter accepts the `CONTAINS` comparison.
    #   @return [Array<Types::StringFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListPackagesInput AWS API Documentation
    #
    class ListPackagesInput < Struct.new(
      :max_results,
      :next_token,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The pagination token to pass to the next request. This member is
    #   present only when more results are available.
    #   @return [String]
    #
    # @!attribute [rw] packages
    #   A list of packages.
    #   @return [Array<Types::PackageSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListPackagesOutput AWS API Documentation
    #
    class ListPackagesOutput < Struct.new(
      :next_token,
      :packages)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource whose tags to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags attached to the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # An entire customer organization in Organizations, identified by its
    # management account. The delegation covers every account in the
    # organization, including the organization's management account.
    # Accounts that join the organization later are covered, and accounts
    # that leave it are no longer covered. IAM CODA does not create
    # capability grants for accounts that are suspended or closed.
    #
    # @!attribute [rw] management_account_id
    #   The account ID of the organization's management account. The
    #   delegation can be accepted only from this account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/OrganizationTarget AWS API Documentation
    #
    class OrganizationTarget < Struct.new(
      :management_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specific organizational units (OUs) within a customer organization in
    # Organizations. The delegation covers every account in the specified
    # OUs and in any OUs nested beneath them. The organization's management
    # account is not covered, even if it belongs to one of those OUs.
    # Accounts that later move into or out of those OUs gain or lose
    # coverage. IAM CODA does not create capability grants for accounts that
    # are suspended or closed.
    #
    # @!attribute [rw] management_account_id
    #   The account ID of the organization's management account. The
    #   delegation can be accepted only from this account.
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_ids
    #   The IDs of the organizational units (OUs) that the delegation
    #   targets. Specify at least one, each only once. Every OU must belong
    #   to the organization whose management account is
    #   `ManagementAccountId`; otherwise, the delegation cannot be accepted.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/OrganizationalUnitsTarget AWS API Documentation
    #
    class OrganizationalUnitsTarget < Struct.new(
      :management_account_id,
      :organizational_unit_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # A reusable bundle of capabilities that can be delegated together. A
    # package cannot be changed after creation.
    #
    # @!attribute [rw] package_arn
    #   The ARN of the package.
    #   @return [String]
    #
    # @!attribute [rw] owner_type
    #   The type of owner of the package.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the package.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the package.
    #   @return [String]
    #
    # @!attribute [rw] capability_arns
    #   The ARNs of the capabilities bundled in the package.
    #   @return [Array<String>]
    #
    # @!attribute [rw] created_at
    #   The date and time when the package was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the package was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags attached to the package.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/PackageDetail AWS API Documentation
    #
    class PackageDetail < Struct.new(
      :package_arn,
      :owner_type,
      :name,
      :description,
      :capability_arns,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A package as returned by ListPackages. For full detail, call
    # GetPackage.
    #
    # @!attribute [rw] package_arn
    #   The ARN of the package.
    #   @return [String]
    #
    # @!attribute [rw] owner_type
    #   The type of owner of the package.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the package.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the package.
    #   @return [String]
    #
    # @!attribute [rw] capability_arns
    #   The ARNs of the capabilities bundled in the package.
    #   @return [Array<String>]
    #
    # @!attribute [rw] created_at
    #   The date and time when the package was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the package was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/PackageSummary AWS API Documentation
    #
    class PackageSummary < Struct.new(
      :package_arn,
      :owner_type,
      :name,
      :description,
      :capability_arns,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A value supplied for a capability parameter.
    #
    # @!attribute [rw] name
    #   The name of the parameter, which must match one of the capability's
    #   parameter definitions.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the parameter, which must match the parameter's
    #   declared type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ParameterValue AWS API Documentation
    #
    class ParameterValue < Struct.new(
      :name,
      :value)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] access_group_arn
    #   The ARN of the access group whose resource policy to set.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The resource policy to set, in JSON format. Every principal that the
    #   policy names must exist. Specify an empty string to reset the access
    #   group to its default policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/PutAccessGroupPolicyInput AWS API Documentation
    #
    class PutAccessGroupPolicyInput < Struct.new(
      :client_token,
      :access_group_arn,
      :policy_document)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/PutAccessGroupPolicyOutput AWS API Documentation
    #
    class PutAccessGroupPolicyOutput < Aws::EmptyStructure; end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation to reject.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for rejecting the delegation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RejectDelegationInput AWS API Documentation
    #
    class RejectDelegationInput < Struct.new(
      :client_token,
      :delegation_arn,
      :status_reason)
      SENSITIVE = [:status_reason]
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The updated delegation.
    #   @return [Types::DelegationTransition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RejectDelegationOutput AWS API Documentation
    #
    class RejectDelegationOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation whose pending renewal to reject.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for rejecting the renewal.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RejectDelegationRenewalInput AWS API Documentation
    #
    class RejectDelegationRenewalInput < Struct.new(
      :client_token,
      :delegation_arn,
      :status_reason)
      SENSITIVE = [:status_reason]
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The updated delegation.
    #   @return [Types::DelegationTransition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RejectDelegationRenewalOutput AWS API Documentation
    #
    class RejectDelegationRenewalOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list filter condition on the renewal status of a delegation.
    #
    # @!attribute [rw] comparison
    #   The comparison applied to `Value`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The renewal status to compare with. If the condition has no value,
    #   the request fails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RenewalStatusFilter AWS API Documentation
    #
    class RenewalStatusFilter < Struct.new(
      :comparison,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was rejected because it referenced a resource that does
    # not exist.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ARN of the resource that was not found. This member is present
    #   only when the error identifies a resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that was not found.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] delegation_arn
    #   The ARN of the delegation to revoke.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for revoking the delegation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RevokeDelegationInput AWS API Documentation
    #
    class RevokeDelegationInput < Struct.new(
      :client_token,
      :delegation_arn,
      :status_reason)
      SENSITIVE = [:status_reason]
      include Aws::Structure
    end

    # @!attribute [rw] delegation
    #   The updated delegation.
    #   @return [Types::DelegationTransition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/RevokeDelegationOutput AWS API Documentation
    #
    class RevokeDelegationOutput < Struct.new(
      :delegation)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was rejected because it would exceed a service quota.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The Service Quotas quota code of the quota that was exceeded.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The service code of the quota.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that the quota limits.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :quota_code,
      :service_code,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Maps operator attributes to value expressions. IAM CODA uses the
    # mapping to set the operator context keys of each grant context that
    # the IssueGrantContext operation of IAM CODA Access returns:
    # `aws:CodaOperator`, `aws:CodaOperatorEntity`,
    # `aws:CodaOperatorDepartment`, and `aws:CodaOperatorTeam`. You can use
    # these keys in IAM policy conditions. They are not session tags, and
    # they are not present in sessions that a capability provider obtains
    # through IAM CODA Capability. If `Operator` or `OperatorEntity` cannot
    # be resolved, that operation fails with `ValidationException`. If a
    # resolved value is longer than 256 characters or contains characters
    # that are not allowed, it fails with `AccessDeniedException`.
    #
    # @!attribute [rw] operator_entity
    #   The value expression for the operator entity, which sets
    #   `aws:CodaOperatorEntity`.
    #   @return [String]
    #
    # @!attribute [rw] operator_department
    #   The value expression for the operator department, which sets
    #   `aws:CodaOperatorDepartment`.
    #   @return [String]
    #
    # @!attribute [rw] operator_team
    #   The value expression for the operator team, which sets
    #   `aws:CodaOperatorTeam`.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The value expression for the operator, which sets
    #   `aws:CodaOperator`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/SessionContextMapping AWS API Documentation
    #
    class SessionContextMapping < Struct.new(
      :operator_entity,
      :operator_department,
      :operator_team,
      :operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # The settings of a service provider account.
    #
    # @!attribute [rw] session_context_mapping
    #   The session context mapping of the account.
    #   @return [Types::SessionContextMapping]
    #
    # @!attribute [rw] created_at
    #   The date and time when the settings were created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the settings were last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/SettingsDetail AWS API Documentation
    #
    class SettingsDetail < Struct.new(
      :session_context_mapping,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list filter condition on a text attribute, such as a name, an ARN,
    # or an account ID.
    #
    # @!attribute [rw] comparison
    #   The comparison applied to `Value`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value to compare with the attribute. If the condition has no
    #   value, the request fails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/StringFilter AWS API Documentation
    #
    class StringFilter < Struct.new(
      :comparison,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add. A resource can have up to 50 tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :client_token,
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # The request was rejected because of throttling.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource to untag.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to remove from the resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :client_token,
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] access_group_arn
    #   The ARN of the access group to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The new name of the access group. If you do not specify this
    #   parameter, the name does not change.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description of the access group. If you do not specify this
    #   parameter, the description does not change. Specify an empty string
    #   to remove the description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateAccessGroupInput AWS API Documentation
    #
    class UpdateAccessGroupInput < Struct.new(
      :client_token,
      :access_group_arn,
      :name,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_group
    #   The updated access group.
    #   @return [Types::AccessGroupDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateAccessGroupOutput AWS API Documentation
    #
    class UpdateAccessGroupOutput < Struct.new(
      :access_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] linked_account_arn
    #   The ARN of the linked account to update.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The new display name of the linked account. If you do not specify
    #   this parameter, the display name does not change. Specify an empty
    #   string to remove the display name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateLinkedAccountInput AWS API Documentation
    #
    class UpdateLinkedAccountInput < Struct.new(
      :client_token,
      :linked_account_arn,
      :display_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] linked_account
    #   The updated linked account.
    #   @return [Types::LinkedAccountDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateLinkedAccountOutput AWS API Documentation
    #
    class UpdateLinkedAccountOutput < Struct.new(
      :linked_account)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] session_context_mapping
    #   The new session context mapping.
    #   @return [Types::SessionContextMapping]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateSettingsInput AWS API Documentation
    #
    class UpdateSettingsInput < Struct.new(
      :client_token,
      :session_context_mapping)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] settings
    #   The updated settings.
    #   @return [Types::SettingsDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/UpdateSettingsOutput AWS API Documentation
    #
    class UpdateSettingsOutput < Struct.new(
      :settings)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was rejected because the input is not valid.
    #
    # @!attribute [rw] message
    #   The error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/coda-2026-10-07/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

