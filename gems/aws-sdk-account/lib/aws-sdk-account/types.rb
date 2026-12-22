# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::Account
  module Types

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To
    #   use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation applies
    #   to the calling account. Omitting `AccountId` is supported when the
    #   caller is the management account of an organization that has
    #   multi-party approval enabled.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] primary_email
    #   The new primary email address for use with the specified account.
    #   This must match the `PrimaryEmail` from the
    #   `StartPrimaryEmailUpdate` API call.
    #   @return [String]
    #
    # @!attribute [rw] otp
    #   The OTP code sent to the `PrimaryEmail` specified on the
    #   `StartPrimaryEmailUpdate` API call.
    #   @return [String]
    #
    # @!attribute [rw] requester_comment
    #   An optional comment, up to 200 characters. When multi-party approval
    #   protects the account, accepting the update starts an approval
    #   session for the associated team, and the approvers see this comment
    #   with the approval request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/AcceptPrimaryEmailUpdateRequest AWS API Documentation
    #
    class AcceptPrimaryEmailUpdateRequest < Struct.new(
      :account_id,
      :primary_email,
      :otp,
      :requester_comment)
      SENSITIVE = [:primary_email, :otp, :requester_comment]
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   Retrieves the status of the accepted primary email update request.
    #   When the account is protected by multi-party approval, accepting the
    #   update starts an approval session and the status is
    #   `PENDING_APPROVAL`, which means the update is waiting for approval
    #   from the account's multi-party approval team. The primary email
    #   address changes only after the approval session is approved.
    #   @return [String]
    #
    # @!attribute [rw] mpa_session_arn
    #   The Amazon Resource Name (ARN) of the approval session started for
    #   the associated team. This member is present only when the update
    #   requires approval. When the update requires approval, the `Status`
    #   is `PENDING_APPROVAL` and the primary email address changes only
    #   after the session is approved.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/AcceptPrimaryEmailUpdateResponse AWS API Documentation
    #
    class AcceptPrimaryEmailUpdateResponse < Struct.new(
      :status,
      :mpa_session_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation failed because the calling identity doesn't have the
    # minimum required permissions.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_type
    #   The value populated to the `x-amzn-ErrorType` response header by API
    #   Gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A structure that contains the details of an alternate contact
    # associated with an Amazon Web Services account
    #
    # @!attribute [rw] name
    #   The name associated with this alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title associated with this alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] email_address
    #   The email address associated with this alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] phone_number
    #   The phone number associated with this alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] alternate_contact_type
    #   The type of alternate contact.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/AlternateContact AWS API Documentation
    #
    class AlternateContact < Struct.new(
      :name,
      :title,
      :email_address,
      :phone_number,
      :alternate_contact_type)
      SENSITIVE = [:name, :title, :email_address, :phone_number]
      include Aws::Structure
    end

    # Describes a request to change the multi-party approval configuration
    # of an account.
    #
    # @!attribute [rw] current_team_session_arn
    #   The Amazon Resource Name (ARN) of the approval session for the team
    #   that was associated with the account when the request started. This
    #   member is omitted when the request enables multi-party approval.
    #   @return [String]
    #
    # @!attribute [rw] new_team_session_arn
    #   The Amazon Resource Name (ARN) of the approval session for the
    #   requested team. This member is omitted for `DeleteMpaConfiguration`.
    #   @return [String]
    #
    # @!attribute [rw] operation
    #   The operation that created the request, either `PutMpaConfiguration`
    #   or `DeleteMpaConfiguration`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the configuration request. Valid values:
    #
    #   * `PENDING`: The request is waiting for one or more approvals.
    #
    #   * `APPROVED`: The request received every required approval, and the
    #     change took effect.
    #
    #   * `FAILED` or `CANCELLED`: The request ended without the change
    #     taking effect.
    #   @return [String]
    #
    # @!attribute [rw] requested_team_arn
    #   For `PutMpaConfiguration`, the Amazon Resource Name (ARN) of the
    #   team that the request associates with the account. This member is
    #   omitted for `DeleteMpaConfiguration`.
    #   @return [String]
    #
    # @!attribute [rw] requested_protected_actions_version
    #   For `PutMpaConfiguration`, the version of protected actions that the
    #   request applies.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the request started, in ISO 8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The date and time when the request ended, in ISO 8601 format. This
    #   member is omitted while the request is pending.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ConfigurationRequestDetails AWS API Documentation
    #
    class ConfigurationRequestDetails < Struct.new(
      :current_team_session_arn,
      :new_team_session_arn,
      :operation,
      :status,
      :requested_team_arn,
      :requested_protected_actions_version,
      :started_at,
      :completed_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request could not be processed because of a conflict in the
    # current status of the resource. This happens in cases such as the
    # following:
    #
    # * You try to enable a Region that is currently being disabled (in a
    #   status of DISABLING).
    #
    # * You try to change an account’s root user email to an email address
    #   that is already in use.
    #
    # * The primary contact phone number changes after you call
    #   `SendPhoneNumberVerification` and before you call
    #   `VerifyPhoneNumber`.
    #
    # * You call `PutMpaConfiguration` or `DeleteMpaConfiguration` while the
    #   account has a pending multi-party approval configuration request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_type
    #   The value populated to the `x-amzn-ErrorType` response header by API
    #   Gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the details of the primary contact information associated
    # with an Amazon Web Services account.
    #
    # @!attribute [rw] full_name
    #   The full name of the primary contact address.
    #   @return [String]
    #
    # @!attribute [rw] address_line_1
    #   The first line of the primary contact address.
    #   @return [String]
    #
    # @!attribute [rw] address_line_2
    #   The second line of the primary contact address, if any.
    #   @return [String]
    #
    # @!attribute [rw] address_line_3
    #   The third line of the primary contact address, if any.
    #   @return [String]
    #
    # @!attribute [rw] city
    #   The city of the primary contact address.
    #   @return [String]
    #
    # @!attribute [rw] state_or_region
    #   The state or region of the primary contact address. If the mailing
    #   address is within the United States (US), the value in this field
    #   can be either a two character state code (for example, `NJ`) or the
    #   full state name (for example, `New Jersey`). This field is required
    #   in the following countries: `US`, `CA`, `GB`, `DE`, `JP`, `IN`, and
    #   `BR`.
    #   @return [String]
    #
    # @!attribute [rw] district_or_county
    #   The district or county of the primary contact address, if any.
    #   @return [String]
    #
    # @!attribute [rw] postal_code
    #   The postal code of the primary contact address.
    #   @return [String]
    #
    # @!attribute [rw] country_code
    #   The ISO-3166 two-letter country code for the primary contact
    #   address.
    #   @return [String]
    #
    # @!attribute [rw] phone_number
    #   The phone number of the primary contact information. The number will
    #   be validated and, in some countries, checked for activation.
    #   @return [String]
    #
    # @!attribute [rw] company_name
    #   The name of the company associated with the primary contact
    #   information, if any.
    #   @return [String]
    #
    # @!attribute [rw] website_url
    #   The URL of the website associated with the primary contact
    #   information, if any.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ContactInformation AWS API Documentation
    #
    class ContactInformation < Struct.new(
      :full_name,
      :address_line_1,
      :address_line_2,
      :address_line_3,
      :city,
      :state_or_region,
      :district_or_county,
      :postal_code,
      :country_code,
      :phone_number,
      :company_name,
      :website_url)
      SENSITIVE = [:full_name, :address_line_1, :address_line_2, :address_line_3, :city, :state_or_region, :district_or_county, :postal_code, :country_code, :phone_number, :company_name, :website_url]
      include Aws::Structure
    end

    # @!attribute [rw] alternate_contact_type
    #   Specifies which of the alternate contacts to delete.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/DeleteAlternateContactRequest AWS API Documentation
    #
    class DeleteAlternateContactRequest < Struct.new(
      :alternate_contact_type,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry a request with the same
    #   client token and the same parameters, the operation returns the
    #   result of the original request without an error and doesn't start a
    #   new approval session. If you use the same client token with
    #   different parameters, the operation returns a `ConflictException`.
    #   Amazon Web Services SDKs generate a client token for you if you
    #   don't specify one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] requester_comment
    #   An optional comment, up to 200 characters, that the approvers see
    #   with the approval request. Use it to explain why you're removing
    #   multi-party approval.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/DeleteMpaConfigurationRequest AWS API Documentation
    #
    class DeleteMpaConfigurationRequest < Struct.new(
      :client_token,
      :requester_comment)
      SENSITIVE = [:requester_comment]
      include Aws::Structure
    end

    # @!attribute [rw] mpa_session_arn
    #   The Amazon Resource Name (ARN) of the approval session for the
    #   currently associated team.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/DeleteMpaConfigurationResponse AWS API Documentation
    #
    class DeleteMpaConfigurationResponse < Struct.new(
      :mpa_session_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If
    #   you don't specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation. To use
    #   this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] region_name
    #   Specifies the Region-code for a given Region name (for example,
    #   `af-south-1`). When you disable a Region, Amazon Web Services
    #   performs actions to deactivate that Region in your account, such as
    #   destroying IAM resources in the Region. This process takes a few
    #   minutes for most accounts, but this can take several hours. You
    #   cannot enable the Region until the disabling process is fully
    #   completed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/DisableRegionRequest AWS API Documentation
    #
    class DisableRegionRequest < Struct.new(
      :account_id,
      :region_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If
    #   you don't specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation. To use
    #   this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] region_name
    #   Specifies the Region-code for a given Region name (for example,
    #   `af-south-1`). When you enable a Region, Amazon Web Services
    #   performs actions to prepare your account in that Region, such as
    #   distributing your IAM resources to the Region. This process takes a
    #   few minutes for most accounts, but it can take several hours. You
    #   cannot use the Region until this process is complete. Furthermore,
    #   you cannot disable the Region until the enabling process is fully
    #   completed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/EnableRegionRequest AWS API Documentation
    #
    class EnableRegionRequest < Struct.new(
      :account_id,
      :region_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetAccountInformationRequest AWS API Documentation
    #
    class GetAccountInformationRequest < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To
    #   use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] account_name
    #   The name of the account.
    #   @return [String]
    #
    # @!attribute [rw] account_created_date
    #   The date and time the account was created.
    #   @return [Time]
    #
    # @!attribute [rw] account_state
    #   The state of the account. Each account state represents a specific
    #   phase in the account lifecycle. Use this information to manage
    #   account access, automate workflows, or trigger actions based on
    #   account state changes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetAccountInformationResponse AWS API Documentation
    #
    class GetAccountInformationResponse < Struct.new(
      :account_id,
      :account_name,
      :account_created_date,
      :account_state)
      SENSITIVE = [:account_name]
      include Aws::Structure
    end

    # @!attribute [rw] alternate_contact_type
    #   Specifies which alternate contact you want to retrieve.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetAlternateContactRequest AWS API Documentation
    #
    class GetAlternateContactRequest < Struct.new(
      :alternate_contact_type,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] alternate_contact
    #   A structure that contains the details for the specified alternate
    #   contact.
    #   @return [Types::AlternateContact]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetAlternateContactResponse AWS API Documentation
    #
    class GetAlternateContactResponse < Struct.new(
      :alternate_contact)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If
    #   you don't specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation. To use
    #   this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetContactInformationRequest AWS API Documentation
    #
    class GetContactInformationRequest < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contact_information
    #   Contains the details of the primary contact information associated
    #   with an Amazon Web Services account.
    #   @return [Types::ContactInformation]
    #
    # @!attribute [rw] verification_status
    #   The verification status of the primary contact phone number that is
    #   currently associated with the account. Valid values:
    #
    #   * `VERIFIED`: The phone number currently on file is verified.
    #
    #   * `UNVERIFIED`: The phone number currently on file isn't verified.
    #     If you change the phone number, the status describes the new
    #     number.
    #
    #   * `NOT_SUPPORTED`: Phone number verification isn't available for
    #     this account.
    #
    #   This operation doesn't return `PENDING`. After you call
    #   SendPhoneNumberVerification, the status remains `UNVERIFIED` until
    #   VerifyPhoneNumber succeeds. In partitions where phone number
    #   verification isn't offered, the response doesn't include this
    #   field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetContactInformationResponse AWS API Documentation
    #
    class GetContactInformationResponse < Struct.new(
      :contact_information,
      :verification_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] standard_account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetGovCloudAccountInformationRequest AWS API Documentation
    #
    class GetGovCloudAccountInformationRequest < Struct.new(
      :standard_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] gov_cloud_account_id
    #   The 12-digit account ID number of the linked GovCloud account.
    #   @return [String]
    #
    # @!attribute [rw] account_state
    #   The account state of the linked GovCloud account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetGovCloudAccountInformationResponse AWS API Documentation
    #
    class GetGovCloudAccountInformationResponse < Struct.new(
      :gov_cloud_account_id,
      :account_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetMpaConfigurationRequest AWS API Documentation
    #
    class GetMpaConfigurationRequest < Aws::EmptyStructure; end

    # @!attribute [rw] mpa_approval_team_arn
    #   The Amazon Resource Name (ARN) of the multi-party approval team
    #   associated with the account. This member is omitted when multi-party
    #   approval isn't enabled.
    #   @return [String]
    #
    # @!attribute [rw] protected_actions_version
    #   The version of protected actions in effect for the account. This
    #   member is omitted when multi-party approval isn't enabled.
    #   @return [String]
    #
    # @!attribute [rw] configuration_request
    #   The pending configuration request, if one exists. Otherwise, the
    #   most recent completed configuration request. This member is omitted
    #   if the account has never made a configuration request.
    #   @return [Types::ConfigurationRequestDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetMpaConfigurationResponse AWS API Documentation
    #
    class GetMpaConfigurationResponse < Struct.new(
      :mpa_approval_team_arn,
      :protected_actions_version,
      :configuration_request)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To
    #   use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation returns
    #   the primary email address of the calling account. Omitting
    #   `AccountId` is supported when the caller is the management account
    #   of an organization that has multi-party approval enabled.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetPrimaryEmailRequest AWS API Documentation
    #
    class GetPrimaryEmailRequest < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] primary_email
    #   Retrieves the primary email address associated with the specified
    #   account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetPrimaryEmailResponse AWS API Documentation
    #
    class GetPrimaryEmailResponse < Struct.new(
      :primary_email)
      SENSITIVE = [:primary_email]
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To
    #   use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation returns
    #   the status of the most recent primary email update request for the
    #   calling account.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetPrimaryEmailUpdateStatusRequest AWS API Documentation
    #
    class GetPrimaryEmailUpdateStatusRequest < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the most recent primary email update request. A status
    #   of `PENDING_APPROVAL` means the update is waiting for approval from
    #   the account's multi-party approval team.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time that the most recent primary email update status
    #   was last changed.
    #   @return [Time]
    #
    # @!attribute [rw] mpa_status
    #   The approval session for the primary email update, with its Amazon
    #   Resource Name (ARN) and status. This member is present only when the
    #   update required multi-party approval.
    #   @return [Types::PrimaryEmailMpaStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetPrimaryEmailUpdateStatusResponse AWS API Documentation
    #
    class GetPrimaryEmailUpdateStatusResponse < Struct.new(
      :status,
      :updated_at,
      :mpa_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If
    #   you don't specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation. To use
    #   this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] region_name
    #   Specifies the Region-code for a given Region name (for example,
    #   `af-south-1`). This function will return the status of whatever
    #   Region you pass into this parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetRegionOptStatusRequest AWS API Documentation
    #
    class GetRegionOptStatusRequest < Struct.new(
      :account_id,
      :region_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] region_name
    #   The Region code that was passed in.
    #   @return [String]
    #
    # @!attribute [rw] region_opt_status
    #   One of the potential statuses a Region can undergo (Enabled,
    #   Enabling, Disabled, Disabling, Enabled\_By\_Default).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/GetRegionOptStatusResponse AWS API Documentation
    #
    class GetRegionOptStatusResponse < Struct.new(
      :region_name,
      :region_opt_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation failed because of an error internal to Amazon Web
    # Services. Try your operation again later.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_type
    #   The value populated to the `x-amzn-ErrorType` response header by API
    #   Gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If
    #   you don't specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation. To use
    #   this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The total number of items to return in the command’s output. If the
    #   total number of items available is more than the value specified, a
    #   `NextToken` is provided in the command’s output. To resume
    #   pagination, provide the `NextToken` value in the `starting-token`
    #   argument of a subsequent command. Do not use the `NextToken`
    #   response element directly outside of the Amazon Web Services CLI.
    #   For usage examples, see [Pagination][1] in the *Amazon Web Services
    #   Command Line Interface User Guide*.
    #
    #
    #
    #   [1]: http://docs.aws.amazon.com/cli/latest/userguide/pagination.html
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token used to specify where to start paginating. This is the
    #   `NextToken` from a previously truncated response. For usage
    #   examples, see [Pagination][1] in the *Amazon Web Services Command
    #   Line Interface User Guide*.
    #
    #
    #
    #   [1]: http://docs.aws.amazon.com/cli/latest/userguide/pagination.html
    #   @return [String]
    #
    # @!attribute [rw] region_opt_status_contains
    #   A list of Region statuses (Enabling, Enabled, Disabling, Disabled,
    #   Enabled\_by\_default) to use to filter the list of Regions for a
    #   given account. For example, passing in a value of ENABLING will only
    #   return a list of Regions with a Region status of ENABLING.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ListRegionsRequest AWS API Documentation
    #
    class ListRegionsRequest < Struct.new(
      :account_id,
      :max_results,
      :next_token,
      :region_opt_status_contains)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If there is more data to be returned, this will be populated. It
    #   should be passed into the `next-token` request parameter of
    #   `list-regions`.
    #   @return [String]
    #
    # @!attribute [rw] regions
    #   This is a list of Regions for a given account, or if the filtered
    #   parameter was used, a list of Regions that match the filter criteria
    #   set in the `filter` parameter.
    #   @return [Array<Types::Region>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ListRegionsResponse AWS API Documentation
    #
    class ListRegionsResponse < Struct.new(
      :next_token,
      :regions)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the multi-party approval status of a primary email update.
    # This structure is present only when the update required multi-party
    # approval.
    #
    # @!attribute [rw] session_arn
    #   The Amazon Resource Name (ARN) of the approval session.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the approval session. Valid values:
    #
    #   * `PENDING_APPROVAL`: The approval session is waiting for a decision
    #     from the account's multi-party approval team.
    #
    #   * `APPROVED`: The approval session ended with the team's approval.
    #
    #   * `CANCELLED`: The approval session was canceled.
    #
    #   * `FAILED`: The approval session failed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PrimaryEmailMpaStatus AWS API Documentation
    #
    class PrimaryEmailMpaStatus < Struct.new(
      :session_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_name
    #   The name of the account.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutAccountNameRequest AWS API Documentation
    #
    class PutAccountNameRequest < Struct.new(
      :account_name,
      :account_id)
      SENSITIVE = [:account_name]
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   Specifies a name for the alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Specifies a title for the alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] email_address
    #   Specifies an email address for the alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] phone_number
    #   Specifies a phone number for the alternate contact.
    #   @return [String]
    #
    # @!attribute [rw] alternate_contact_type
    #   Specifies which alternate contact you want to create or update.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutAlternateContactRequest AWS API Documentation
    #
    class PutAlternateContactRequest < Struct.new(
      :name,
      :title,
      :email_address,
      :phone_number,
      :alternate_contact_type,
      :account_id)
      SENSITIVE = [:name, :title, :email_address, :phone_number]
      include Aws::Structure
    end

    # @!attribute [rw] contact_information
    #   Contains the details of the primary contact information associated
    #   with an Amazon Web Services account.
    #   @return [Types::ContactInformation]
    #
    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. If
    #   you don't specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation. To use
    #   this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`. It must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, don't specify this parameter. Instead, call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutContactInformationRequest AWS API Documentation
    #
    class PutContactInformationRequest < Struct.new(
      :contact_information,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] mpa_approval_team_arn
    #   The Amazon Resource Name (ARN) of the multi-party approval team to
    #   associate with the account. The team must be an
    #   `AWS::MPA::ApprovalTeam` in the calling account, must be active, and
    #   must not be pending deletion. It must be different from the team
    #   that is currently associated with the account.
    #   @return [String]
    #
    # @!attribute [rw] protected_actions_version
    #   The version of protected actions to apply to the account. When you
    #   enable multi-party approval, including when you re-enable it after
    #   removing it, you must specify the newest version (`V1`). When you
    #   change an existing configuration, you can keep the current version
    #   or move to a newer version. You can't move to an older version.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry a request with the same
    #   client token and the same parameters, the operation returns the
    #   result of the original request without an error and doesn't start
    #   new approval sessions. If you use the same client token with
    #   different parameters, the operation returns a `ConflictException`.
    #   Amazon Web Services SDKs generate a client token for you if you
    #   don't specify one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] requester_comment
    #   An optional comment, up to 200 characters, that the approvers see
    #   with the approval request. Use it to explain why you're making the
    #   change.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutMpaConfigurationRequest AWS API Documentation
    #
    class PutMpaConfigurationRequest < Struct.new(
      :mpa_approval_team_arn,
      :protected_actions_version,
      :client_token,
      :requester_comment)
      SENSITIVE = [:requester_comment]
      include Aws::Structure
    end

    # @!attribute [rw] current_team_session_arn
    #   The Amazon Resource Name (ARN) of the approval session for the
    #   currently associated team. This member is present only when you
    #   change an existing team.
    #   @return [String]
    #
    # @!attribute [rw] new_team_session_arn
    #   The Amazon Resource Name (ARN) of the approval session for the new
    #   team.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/PutMpaConfigurationResponse AWS API Documentation
    #
    class PutMpaConfigurationResponse < Struct.new(
      :current_team_session_arn,
      :new_team_session_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # This is a structure that expresses the Region for a given account,
    # consisting of a name and opt-in status.
    #
    # @!attribute [rw] region_name
    #   The Region code of a given Region (for example, `us-east-1`).
    #   @return [String]
    #
    # @!attribute [rw] region_opt_status
    #   One of potential statuses a Region can undergo (Enabled, Enabling,
    #   Disabled, Disabling, Enabled\_By\_Default).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/Region AWS API Documentation
    #
    class Region < Struct.new(
      :region_name,
      :region_opt_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation failed because it specified a resource that can't be
    # found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_type
    #   The value populated to the `x-amzn-ErrorType` response header by API
    #   Gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation failed because it specified a resource that is not
    # currently available.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_type
    #   The value populated to the `x-amzn-ErrorType` response header by API
    #   Gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ResourceUnavailableException AWS API Documentation
    #
    class ResourceUnavailableException < Struct.new(
      :message,
      :error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/SendPhoneNumberVerificationRequest AWS API Documentation
    #
    class SendPhoneNumberVerificationRequest < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The verification status of the phone number. On a successful call,
    #   the value is `PENDING`: a verification code has been sent to the
    #   account's primary contact phone number and is awaiting entry
    #   through VerifyPhoneNumber.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/SendPhoneNumberVerificationResponse AWS API Documentation
    #
    class SendPhoneNumberVerificationResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12-digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation. To
    #   use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account. The specified account ID must be a member account in the
    #   same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated admin][4] account assigned.
    #
    #   This operation can only be called from the management account or the
    #   delegated administrator account of an organization for a member
    #   account.
    #
    #   The `AccountId` is optional. If you omit it, the operation applies
    #   to the calling account. Omitting `AccountId` is supported when the
    #   caller is the management account of an organization that has
    #   multi-party approval enabled.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] primary_email
    #   The new primary email address (also known as the root user email
    #   address) to use in the specified account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/StartPrimaryEmailUpdateRequest AWS API Documentation
    #
    class StartPrimaryEmailUpdateRequest < Struct.new(
      :account_id,
      :primary_email)
      SENSITIVE = [:primary_email]
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the primary email update request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/StartPrimaryEmailUpdateResponse AWS API Documentation
    #
    class StartPrimaryEmailUpdateResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation failed because it was called too frequently and exceeded
    # a throttle limit.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_type
    #   The value populated to the `x-amzn-ErrorType` response header by API
    #   Gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/TooManyRequestsException AWS API Documentation
    #
    class TooManyRequestsException < Struct.new(
      :message,
      :error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation failed because one of the input parameters was invalid.
    #
    # @!attribute [rw] message
    #   The message that informs you about what was invalid about the
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason that validation failed.
    #   @return [String]
    #
    # @!attribute [rw] field_list
    #   The field where the invalid entry was detected.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :field_list)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # The input failed to meet the constraints specified by the Amazon Web
    # Services service in a specified field.
    #
    # @!attribute [rw] name
    #   The field name where the invalid entry was detected.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message about the validation exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :name,
      :message)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   Specifies the 12 digit account ID number of the Amazon Web Services
    #   account that you want to access or modify with this operation.
    #
    #   If you do not specify this parameter, it defaults to the Amazon Web
    #   Services account of the identity used to call the operation.
    #
    #   To use this parameter, the caller must be an identity in the
    #   [organization's management account][1] or a delegated administrator
    #   account, and the specified account ID must be a member account in
    #   the same organization. The organization must have [all features
    #   enabled][2], and the organization must have [trusted access][3]
    #   enabled for the Account Management service, and optionally a
    #   [delegated administrator][4] account assigned.
    #
    #   <note markdown="1"> The management account can't specify its own `AccountId`; it must
    #   call the operation in standalone context by not including the
    #   `AccountId` parameter.
    #
    #    </note>
    #
    #   To call this operation on an account that is not a member of an
    #   organization, then don't specify this parameter, and call the
    #   operation using an identity belonging to the account whose contacts
    #   you wish to retrieve or modify.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account
    #   [2]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html
    #   [3]: https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html
    #   [4]: https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin
    #   @return [String]
    #
    # @!attribute [rw] otp
    #   The one-time passcode (OTP) that was sent by SMS to the account's
    #   primary contact phone number by a call to
    #   SendPhoneNumberVerification. The code expires 5 minutes after it is
    #   sent. If you call SendPhoneNumberVerification again, codes that were
    #   sent earlier no longer work.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/VerifyPhoneNumberRequest AWS API Documentation
    #
    class VerifyPhoneNumberRequest < Struct.new(
      :account_id,
      :otp)
      SENSITIVE = [:otp]
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The verification status of the phone number. On a successful call,
    #   the value is `VERIFIED`: the passcode matched and the account's
    #   primary contact phone number is now verified.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/account-2021-02-01/VerifyPhoneNumberResponse AWS API Documentation
    #
    class VerifyPhoneNumberResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

