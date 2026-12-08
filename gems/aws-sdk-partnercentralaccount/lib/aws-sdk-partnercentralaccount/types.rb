# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::PartnerCentralAccount
  module Types

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation exists.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the connection invitation to accept.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AcceptConnectionInvitationRequest AWS API Documentation
    #
    class AcceptConnectionInvitationRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   The details of the accepted connection between the two partners.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AcceptConnectionInvitationResponse AWS API Documentation
    #
    class AcceptConnectionInvitationResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied due to insufficient permissions. The caller
    # does not have the required permissions to perform this operation.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The specific reason for the access denial.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about an AWS account.
    #
    # @!attribute [rw] name
    #   The name associated with the AWS account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AccountSummary AWS API Documentation
    #
    class AccountSummary < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains contact information for the primary alliance lead responsible
    # for partnership activities.
    #
    # @!attribute [rw] first_name
    #   The first name of the alliance lead contact person.
    #   @return [String]
    #
    # @!attribute [rw] last_name
    #   The last name of the alliance lead contact person.
    #   @return [String]
    #
    # @!attribute [rw] email
    #   The email address of the alliance lead contact person.
    #   @return [String]
    #
    # @!attribute [rw] business_title
    #   The business title or role of the alliance lead contact person.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AllianceLeadContact AWS API Documentation
    #
    class AllianceLeadContact < Struct.new(
      :first_name,
      :last_name,
      :email,
      :business_title)
      SENSITIVE = [:first_name, :last_name, :business_title]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] email
    #   The email address used to verify domain ownership for AWS training
    #   and certification association.
    #   @return [String]
    #
    # @!attribute [rw] email_verification_code
    #   The verification code sent to the email address to confirm domain
    #   ownership.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AssociateAwsTrainingCertificationEmailDomainRequest AWS API Documentation
    #
    class AssociateAwsTrainingCertificationEmailDomainRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token,
      :email,
      :email_verification_code)
      SENSITIVE = [:email_verification_code]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AssociateAwsTrainingCertificationEmailDomainResponse AWS API Documentation
    #
    class AssociateAwsTrainingCertificationEmailDomainResponse < Aws::EmptyStructure; end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item to link.
    #   @return [String]
    #
    # @!attribute [rw] association_resource_identifier
    #   The Amazon Resource Name (ARN) of the opportunity or campaign to
    #   link to the item. Its catalog must match `Catalog`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AssociateBusinessPlanRequest AWS API Documentation
    #
    class AssociateBusinessPlanRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :plan_item_id,
      :association_resource_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AssociateBusinessPlanResponse AWS API Documentation
    #
    class AssociateBusinessPlanResponse < Aws::EmptyStructure; end

    # Contains information about an association between a business plan item
    # and an opportunity or a campaign.
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The ID of the business plan that contains the item.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item that the association links.
    #   @return [String]
    #
    # @!attribute [rw] association_resource_arn
    #   The Amazon Resource Name (ARN) of the associated opportunity or
    #   campaign.
    #   @return [String]
    #
    # @!attribute [rw] associated_at
    #   The date and time of the first association between the item and the
    #   resource, in ISO 8601 format (UTC). Associating them again doesn't
    #   change this value.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AssociationSummary AWS API Documentation
    #
    class AssociationSummary < Struct.new(
      :catalog,
      :plan_id,
      :plan_item_id,
      :association_resource_arn,
      :associated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about an attachment in a business plan.
    #
    # @!attribute [rw] file_name
    #   The file name of the attachment, which identifies it in the plan.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   Indicates who added the attachment: you (`PARTNER`) or AWS (`AWS`).
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item that the attachment relates to. The
    #   response doesn't include this field if the attachment relates to
    #   the whole plan.
    #   @return [String]
    #
    # @!attribute [rw] size_bytes
    #   The size of the file, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] content_type
    #   The media type of the file, detected when the file was scanned.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the attachment was added or last replaced, in
    #   ISO 8601 format (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AttachmentDetail AWS API Documentation
    #
    class AttachmentDetail < Struct.new(
      :file_name,
      :source,
      :plan_item_id,
      :size_bytes,
      :content_type,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about an attachment in a business plan.
    # When you list attachments, each summary includes the ID, ARN, and
    # catalog of the business plan. When you delete an attachment, the
    # summary omits them.
    #
    # @!attribute [rw] plan_id
    #   The ID of the business plan that contains the attachment.
    #   @return [String]
    #
    # @!attribute [rw] plan_arn
    #   The Amazon Resource Name (ARN) of the business plan that contains
    #   the attachment.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] file_name
    #   The file name of the attachment, which identifies it in the plan.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   Indicates who added the attachment: you (`PARTNER`) or AWS (`AWS`).
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item that the attachment relates to. The
    #   response doesn't include this field if the attachment relates to
    #   the whole plan.
    #   @return [String]
    #
    # @!attribute [rw] size_bytes
    #   The size of the file, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] content_type
    #   The media type of the file, detected when the file was scanned.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the attachment was added or last replaced, in
    #   ISO 8601 format (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/AttachmentSummary AWS API Documentation
    #
    class AttachmentSummary < Struct.new(
      :plan_id,
      :plan_arn,
      :catalog,
      :file_name,
      :source,
      :plan_item_id,
      :size_bytes,
      :content_type,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about an attachment import task.
    #
    # @!attribute [rw] id
    #   The ID of the business plan to attach the file to. The task's own
    #   ID is `TaskId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan. Tasks don't
    #   have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the attachment import task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the attachment import task. An import task has one of
    #   the following statuses:
    #
    #   * `IN_PROGRESS` - The file isn't attached yet.
    #
    #   * `SUCCEEDED` - The file passed the malware and file type checks and
    #     is attached.
    #
    #   * `FAILED` - AWS Partner Central rejected the file, couldn't read
    #     it, or couldn't finish checking it in time. `ErrorDetailList`
    #     gives each reason. To try again, start a new attachment import
    #     task.
    #
    #   * `CANCELED` - Attachment import tasks don't use this status.
    #   @return [String]
    #
    # @!attribute [rw] file_name
    #   The file name of the attachment, taken from the last segment of the
    #   `FileUrl` path.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item that the attachment relates to. The
    #   response includes this field only if you provided one when you
    #   started the task.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the task started, in ISO 8601 format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The date and time when the task finished, in ISO 8601 format (UTC).
    #   The response doesn't include this field while the task is
    #   `IN_PROGRESS`.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   The reasons that the task failed. The response includes this field
    #   only when `Status` is `FAILED`.
    #   @return [Array<Types::BusinessPlanErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessPlanAttachmentImportTask AWS API Documentation
    #
    class BusinessPlanAttachmentImportTask < Struct.new(
      :id,
      :arn,
      :catalog,
      :task_id,
      :status,
      :file_name,
      :plan_item_id,
      :started_at,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about why a task failed.
    #
    # @!attribute [rw] reason
    #   The reason code for the failure.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the request field that caused the failure, such as
    #   `FileUrl`. The response doesn't include this field if the failure
    #   isn't about one field.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A description of the failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessPlanErrorDetail AWS API Documentation
    #
    class BusinessPlanErrorDetail < Struct.new(
      :reason,
      :name,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a change to one attribute, recorded in the
    # change history of a business plan.
    #
    # @!attribute [rw] attribute_name
    #   The name of the attribute that changed. Fields in an item's
    #   `Detail` start with `Detail.`, for example `Detail.Priority`.
    #   @return [String]
    #
    # @!attribute [rw] old_value
    #   The value before the change. The response doesn't include this
    #   field if the entry records a creation, or if the attribute had no
    #   value.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] new_value
    #   The value after the change. The response doesn't include this field
    #   if the change removed the value.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessPlanHistoryAttributeChange AWS API Documentation
    #
    class BusinessPlanHistoryAttributeChange < Struct.new(
      :attribute_name,
      :old_value,
      :new_value)
      SENSITIVE = [:old_value, :new_value]
      include Aws::Structure
    end

    # Contains information about one change to a business plan or to one of
    # its items. The entry lists the attributes that the change modified.
    #
    # @!attribute [rw] id
    #   The ID of the history entry.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Indicates whether the entry records a change to the plan (`PLAN`) or
    #   to one of its items (`ITEM`).
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The kind of change: `CREATE`, `UPDATE`, or `DELETE`.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] plan_arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item that changed. The response includes this field
    #   only when `Scope` is `ITEM`.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the item that changed. The response includes this field
    #   only when `Scope` is `ITEM`.
    #   @return [String]
    #
    # @!attribute [rw] changed_by
    #   Indicates who made the change: you (`PARTNER`) or AWS (`AWS`).
    #   @return [String]
    #
    # @!attribute [rw] changed_at
    #   The date and time when the change was made, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] changes
    #   The attributes that the change modified. An `UPDATE` entry lists
    #   only the attributes whose values changed.
    #   @return [Array<Types::BusinessPlanHistoryAttributeChange>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessPlanHistoryEntry AWS API Documentation
    #
    class BusinessPlanHistoryEntry < Struct.new(
      :id,
      :scope,
      :action,
      :plan_id,
      :plan_arn,
      :plan_item_id,
      :catalog,
      :type,
      :changed_by,
      :changed_at,
      :changes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about a business plan item.
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The ID of the business plan that contains the item.
    #   @return [String]
    #
    # @!attribute [rw] plan_arn
    #   The Amazon Resource Name (ARN) of the business plan that contains
    #   the item.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the item. An item has one of the following types:
    #
    #   * `GOAL` - A revenue objective for the plan year, with a target.
    #
    #   * `KPI` - A key performance indicator (KPI) that measures one of the
    #     predefined business plan metrics.
    #
    #   * `INITIATIVE` - A program that you run during the plan year.
    #
    #   * `ACTIVITY` - A task in an initiative.
    #
    #   * `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #     AWS migrated to AWS Partner Central. You can't create items of
    #     this type.
    #
    #   * `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #     migrated to AWS Partner Central. You can't create items of this
    #     type.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name that you give a business plan item.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The name of the item, taken from its `Detail`: the metric name of a
    #   goal or key performance indicator (KPI), or the name of an
    #   initiative or activity. The response doesn't include this field if
    #   the `Detail` doesn't include one.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The person in your organization who owns the item. The response
    #   doesn't include this field if the item has no owner.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The progress status of the item. An item has one of the following
    #   statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to
    #     `GOAL`, `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #
    #   You set `Status`. For goals and key performance indicators (KPIs),
    #   AWS Partner Central also reports whether the item met its target in
    #   `CompletionStatus`.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The location of the item. The response doesn't include this field
    #   if the item has the plan's location.
    #   @return [String]
    #
    # @!attribute [rw] parent_item_id
    #   For an activity, the ID of the initiative that contains it. The
    #   response doesn't include this field for other item types.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the item was last updated, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessPlanItemSummary AWS API Documentation
    #
    class BusinessPlanItemSummary < Struct.new(
      :plan_item_id,
      :plan_id,
      :plan_arn,
      :catalog,
      :type,
      :name,
      :display_name,
      :owner,
      :status,
      :stage,
      :location,
      :parent_item_id,
      :updated_at)
      SENSITIVE = [:owner]
      include Aws::Structure
    end

    # Contains information about a submission task.
    #
    # @!attribute [rw] id
    #   The ID of the business plan that the task submitted. The task's own
    #   ID is `TaskId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan. Tasks don't
    #   have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the submission task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the submission task, which is separate from the
    #   plan's status. A submission task has one of the following statuses:
    #
    #   * `IN_PROGRESS` - AWS is reviewing the plan.
    #
    #   * `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    #
    #   * `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #     process the submission. The plan is back in `DRAFT` status.
    #
    #   * `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #     `CancelBusinessPlan` canceled the submission.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the plan was submitted, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The date and time when the task finished, in ISO 8601 format (UTC).
    #   The response doesn't include this field while the task is
    #   `IN_PROGRESS`.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   The reason that the task failed. The response includes this field
    #   only when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`,
    #   AWS asked for changes: update the plan and submit it again. If the
    #   reason is `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't
    #   process the submission: submit the plan again.
    #   @return [Array<Types::BusinessPlanErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessPlanSubmissionTask AWS API Documentation
    #
    class BusinessPlanSubmissionTask < Struct.new(
      :id,
      :arn,
      :catalog,
      :task_id,
      :status,
      :started_at,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about a business plan.
    #
    # @!attribute [rw] id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The location that the business plan covers.
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The end date of the business plan. Its UTC calendar year is the plan
    #   year.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the business plan was created, in ISO 8601
    #   format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the business plan was last updated, in ISO
    #   8601 format (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessPlanSummary AWS API Documentation
    #
    class BusinessPlanSummary < Struct.new(
      :id,
      :arn,
      :catalog,
      :name,
      :status,
      :location,
      :ended_at,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a business rule validation error that
    # occurred during an operation.
    #
    # @!attribute [rw] message
    #   A description of the business validation error.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   A code identifying the specific business validation error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessValidationError AWS API Documentation
    #
    class BusinessValidationError < Struct.new(
      :message,
      :code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the business information required for verifying a company's
    # legal status and registration details within AWS Partner Central.
    #
    # @!attribute [rw] legal_name
    #   The official legal name of the business as registered with the
    #   appropriate government authorities.
    #   @return [String]
    #
    # @!attribute [rw] registration_id
    #   The unique business registration identifier assigned by the
    #   government or regulatory authority, such as a company registration
    #   number or tax identification number.
    #   @return [String]
    #
    # @!attribute [rw] country_code
    #   The ISO 3166-1 alpha-2 country code where the business is legally
    #   registered and operates.
    #   @return [String]
    #
    # @!attribute [rw] jurisdiction_of_incorporation
    #   The specific legal jurisdiction or state where the business was
    #   incorporated or registered, providing additional location context
    #   beyond the country code.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessVerificationDetails AWS API Documentation
    #
    class BusinessVerificationDetails < Struct.new(
      :legal_name,
      :registration_id,
      :country_code,
      :jurisdiction_of_incorporation)
      SENSITIVE = [:legal_name, :registration_id]
      include Aws::Structure
    end

    # Contains the response information and results from a business
    # verification process, including any verification-specific data
    # returned by the verification service.
    #
    # @!attribute [rw] business_verification_details
    #   The business verification details that were processed and verified,
    #   potentially including additional information discovered during the
    #   verification process.
    #   @return [Types::BusinessVerificationDetails]
    #
    # @!attribute [rw] completion_url
    #   A secure URL where the registrant can complete additional
    #   verification steps, such as document upload or identity confirmation
    #   through a third-party verification service.
    #   @return [String]
    #
    # @!attribute [rw] completion_url_expires_at
    #   The timestamp when the completion URL expires and is no longer valid
    #   for accessing the verification workflow.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/BusinessVerificationResponse AWS API Documentation
    #
    class BusinessVerificationResponse < Struct.new(
      :business_verification_details,
      :completion_url,
      :completion_url_expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelBusinessPlanRequest AWS API Documentation
    #
    class CancelBusinessPlanRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The end date of the business plan. Its UTC calendar year is the plan
    #   year.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location that the business plan covers. Locations have four
    #   levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    #   sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    #   3166-1 alpha-2 code such as `CA`. Each level contains the levels
    #   below it.
    #   @return [String]
    #
    # @!attribute [rw] analysis_document
    #   The narrative of the business plan, as Markdown text.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the business plan. A plan has one of the following
    #   statuses:
    #
    #   * `DRAFT` - A new plan, or a plan that AWS asked you to change.
    #
    #   * `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    #
    #   * `ACTIVE` - AWS approved the plan.
    #
    #   * `CANCELED` - You or AWS canceled the plan. This status is final.
    #
    #   * `COMPLETED` - The plan's end date passed while the plan was
    #     `ACTIVE`. This status is final.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the business plan was created, in ISO 8601
    #   format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the business plan was last updated, in ISO
    #   8601 format (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelBusinessPlanResponse AWS API Documentation
    #
    class CancelBusinessPlanResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :name,
      :ended_at,
      :location,
      :analysis_document,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = [:analysis_document]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the submission task to cancel. It must be the plan's most
    #   recent submission task, and its status must be `IN_PROGRESS`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelBusinessPlanSubmissionTaskRequest AWS API Documentation
    #
    class CancelBusinessPlanSubmissionTaskRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :client_token,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan that the task submitted. The task's own
    #   ID is `TaskId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan. Tasks don't
    #   have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the submission task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the submission task, which is separate from the
    #   plan's status. A submission task has one of the following statuses:
    #
    #   * `IN_PROGRESS` - AWS is reviewing the plan.
    #
    #   * `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    #
    #   * `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #     process the submission. The plan is back in `DRAFT` status.
    #
    #   * `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #     `CancelBusinessPlan` canceled the submission.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the plan was submitted, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The date and time when the task finished, in ISO 8601 format (UTC).
    #   The response doesn't include this field while the task is
    #   `IN_PROGRESS`.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   The reason that the task failed. The response includes this field
    #   only when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`,
    #   AWS asked for changes: update the plan and submit it again. If the
    #   reason is `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't
    #   process the submission: submit the plan again.
    #   @return [Array<Types::BusinessPlanErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelBusinessPlanSubmissionTaskResponse AWS API Documentation
    #
    class CancelBusinessPlanSubmissionTaskResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :task_id,
      :status,
      :started_at,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation exists.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the connection invitation to cancel.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelConnectionInvitationRequest AWS API Documentation
    #
    class CancelConnectionInvitationRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation was canceled.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the canceled connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the canceled connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The identifier of the connection associated with the canceled
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The type of connection that was being invited for.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the connection invitation was originally created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection invitation was last updated
    #   (canceled).
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The timestamp when the connection invitation would have expired if
    #   not canceled.
    #   @return [Time]
    #
    # @!attribute [rw] other_participant_identifier
    #   The identifier of the other participant who was invited to connect.
    #   @return [String]
    #
    # @!attribute [rw] participant_type
    #   The type of participant (inviter or invitee) in the connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the connection invitation (canceled).
    #   @return [String]
    #
    # @!attribute [rw] invitation_message
    #   The message that was included with the original connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_email
    #   The email address of the person who sent the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_name
    #   The name of the person who sent the connection invitation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelConnectionInvitationResponse AWS API Documentation
    #
    class CancelConnectionInvitationResponse < Struct.new(
      :catalog,
      :id,
      :arn,
      :connection_id,
      :connection_type,
      :created_at,
      :updated_at,
      :expires_at,
      :other_participant_identifier,
      :participant_type,
      :status,
      :invitation_message,
      :inviter_email,
      :inviter_name)
      SENSITIVE = [:inviter_name]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection exists.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the connection to cancel.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The type of connection to cancel (e.g., reseller, distributor,
    #   technology partner).
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason for canceling the connection, providing context for the
    #   termination.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelConnectionRequest AWS API Documentation
    #
    class CancelConnectionRequest < Struct.new(
      :catalog,
      :identifier,
      :connection_type,
      :reason,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection was canceled.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the canceled connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the canceled connection.
    #   @return [String]
    #
    # @!attribute [rw] other_participant_account_id
    #   The AWS account ID of the other participant in the canceled
    #   connection.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection was last updated (canceled).
    #   @return [Time]
    #
    # @!attribute [rw] connection_types
    #   The list of connection types that were active before cancellation.
    #   @return [Hash<String,Types::ConnectionTypeDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelConnectionResponse AWS API Documentation
    #
    class CancelConnectionResponse < Struct.new(
      :catalog,
      :id,
      :arn,
      :other_participant_account_id,
      :updated_at,
      :connection_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the profile update task to cancel.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelProfileUpdateTaskRequest AWS API Documentation
    #
    class CancelProfileUpdateTaskRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the canceled profile update task.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the canceled profile update task.
    #   @return [String]
    #
    # @!attribute [rw] task_details
    #   The details of the profile update task that was canceled.
    #   @return [Types::TaskDetails]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the profile update task was started.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the profile update task (canceled).
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the profile update task was ended (canceled).
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   A list of error details if any errors occurred during the profile
    #   update task.
    #   @return [Array<Types::ErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CancelProfileUpdateTaskResponse AWS API Documentation
    #
    class CancelProfileUpdateTaskResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :task_id,
      :task_details,
      :started_at,
      :status,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request could not be completed due to a conflict with the current
    # state of the resource. This typically occurs when trying to create a
    # resource that already exists or modify a resource that has been
    # changed by another process.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The specific reason for the conflict.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Base structure containing common connection properties.
    #
    # @!attribute [rw] catalog
    #   The catalog identifier that the connection belongs to.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The AWS Resource Name (ARN) of the connection.
    #   @return [String]
    #
    # @!attribute [rw] other_participant_account_id
    #   The AWS account ID of the other participant in the connection.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] connection_types
    #   The type of connection.
    #   @return [Hash<String,Types::ConnectionTypeDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/Connection AWS API Documentation
    #
    class Connection < Struct.new(
      :catalog,
      :id,
      :arn,
      :other_participant_account_id,
      :updated_at,
      :connection_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of a connection invitation containing key information
    # without full details.
    #
    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation exists.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The identifier of the connection associated with this invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The type of connection being requested in the invitation.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the connection invitation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection invitation was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The timestamp when the connection invitation will expire.
    #   @return [Time]
    #
    # @!attribute [rw] other_participant_identifier
    #   The identifier of the other participant in the connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] participant_type
    #   The type of participant (inviter or invitee) in the connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the connection invitation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ConnectionInvitationSummary AWS API Documentation
    #
    class ConnectionInvitationSummary < Struct.new(
      :catalog,
      :id,
      :arn,
      :connection_id,
      :connection_type,
      :created_at,
      :updated_at,
      :expires_at,
      :other_participant_identifier,
      :participant_type,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of an active connection between partners containing key
    # information.
    #
    # @!attribute [rw] catalog
    #   The catalog identifier where the connection exists.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the connection.
    #   @return [String]
    #
    # @!attribute [rw] other_participant_account_id
    #   The AWS account ID of the other participant in the connection.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] connection_types
    #   A map of connection types and their summary information for this
    #   connection.
    #   @return [Hash<String,Types::ConnectionTypeSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ConnectionSummary AWS API Documentation
    #
    class ConnectionSummary < Struct.new(
      :catalog,
      :id,
      :arn,
      :other_participant_account_id,
      :updated_at,
      :connection_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # Detailed information about a specific connection type within a
    # connection.
    #
    # @!attribute [rw] created_at
    #   The timestamp when this connection type was created.
    #   @return [Time]
    #
    # @!attribute [rw] inviter_email
    #   The email address of the person who initiated this connection type.
    #   @return [String]
    #
    # @!attribute [rw] inviter_name
    #   The name of the person who initiated this connection type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of this connection type.
    #   @return [String]
    #
    # @!attribute [rw] canceled_at
    #   The timestamp when this connection type was cancelled, if
    #   applicable.
    #   @return [Time]
    #
    # @!attribute [rw] canceled_by
    #   The AWS account ID of the participant who cancelled this connection
    #   type.
    #   @return [String]
    #
    # @!attribute [rw] other_participant
    #   Information about the other participant in this connection type.
    #   @return [Types::Participant]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ConnectionTypeDetail AWS API Documentation
    #
    class ConnectionTypeDetail < Struct.new(
      :created_at,
      :inviter_email,
      :inviter_name,
      :status,
      :canceled_at,
      :canceled_by,
      :other_participant)
      SENSITIVE = [:inviter_name]
      include Aws::Structure
    end

    # Summary information about a specific connection type between partners.
    #
    # @!attribute [rw] status
    #   The current status of this connection type (active, canceled, etc.).
    #   @return [String]
    #
    # @!attribute [rw] other_participant
    #   Information about the other participant in this connection type.
    #   @return [Types::Participant]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ConnectionTypeSummary AWS API Documentation
    #
    class ConnectionTypeSummary < Struct.new(
      :status,
      :other_participant)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the item. You can create items of the following types:
    #
    #   * `GOAL` - A revenue objective for the plan year, with a target.
    #
    #   * `KPI` - A key performance indicator (KPI) that measures one of the
    #     predefined business plan metrics.
    #
    #   * `INITIATIVE` - A program that you run during the plan year.
    #
    #   * `ACTIVITY` - A task in an initiative.
    #
    #   You can't create `PARTNERSHIP_GOAL` or `STRATEGIC_GOAL` items.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name that you give the item. Required when you create or update
    #   an item of any type. When you update an item, the name that you
    #   provide replaces the current name.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The progress status of the item. If you don't provide a status when
    #   you create an item, the status is `NOT_STARTED`. You can use the
    #   following statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to
    #     `GOAL`, `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The person in your organization who owns the item. If you don't
    #   provide an owner when you create an item, the item has no owner.
    #   When you update an item, the owner doesn't change if you don't
    #   provide one.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The location of the item. Locations have four levels: `GLOBAL`, a
    #   geographic region such as `NORTH_AMERICA`, a sub-region such as
    #   `CANADA_SUB_REGION`, and a country, as an ISO 3166-1 alpha-2 code
    #   such as `CA`. Each level contains the levels below it. The item's
    #   location must be the same as, or within, the location of the plan
    #   and of the item's parent initiative. For example, in a plan whose
    #   location is `NORTH_AMERICA`, an item can use `NORTH_AMERICA`,
    #   `CANADA_SUB_REGION`, or `CA`, but not `GLOBAL` or `EUROPE_NORTH`. If
    #   you don't provide a location when you create an item, the item has
    #   the plan's location.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`. If an activity's stage is `MARKET`, its `Detail` must
    #   follow the `MARKETING_ACTIVITY` entry of the plan's item schema.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The date and time when the item is due, in ISO 8601 format (UTC).
    #   Applies only to initiatives and activities. After you set a due
    #   date, you can change it but not remove it.
    #   @return [Time]
    #
    # @!attribute [rw] parent_item_id
    #   The ID of the initiative that contains the activity. The initiative
    #   must be in the same plan. Required for activities and not allowed
    #   for other item types.
    #   @return [String]
    #
    # @!attribute [rw] contributes_to_item_ids
    #   The IDs of the goals and key performance indicators (KPIs) in the
    #   same plan that the item contributes to. Applies only to initiatives
    #   and activities. You can list up to 10 goals and 10 KPIs.
    #
    #   When you update an item, the list that you provide replaces the
    #   current list, and an empty list removes all contribution links. If
    #   you send two updates to the same item at the same time, the update
    #   that AWS Partner Central processes last takes effect.
    #   @return [Array<String>]
    #
    # @!attribute [rw] keywords
    #   Keywords for the item, up to 20. When you update an item, the list
    #   that you provide replaces the current list, and an empty list
    #   removes all keywords.
    #   @return [Array<String>]
    #
    # @!attribute [rw] detail
    #   The content of the item, as a JSON document that follows the plan's
    #   item schema. Its structure depends on the item's `Type` and, for an
    #   activity, its `Stage`. To get the schema, call
    #   `GetBusinessPlanItemSchema`.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateBusinessPlanItemRequest AWS API Documentation
    #
    class CreateBusinessPlanItemRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :type,
      :name,
      :status,
      :owner,
      :location,
      :stage,
      :due_at,
      :parent_item_id,
      :contributes_to_item_ids,
      :keywords,
      :detail,
      :client_token)
      SENSITIVE = [:owner, :detail]
      include Aws::Structure
    end

    # @!attribute [rw] plan_id
    #   The ID of the business plan that contains the item.
    #   @return [String]
    #
    # @!attribute [rw] plan_arn
    #   The Amazon Resource Name (ARN) of the business plan that contains
    #   the item. Items don't have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the item. An item has one of the following types:
    #
    #   * `GOAL` - A revenue objective for the plan year, with a target.
    #
    #   * `KPI` - A key performance indicator (KPI) that measures one of the
    #     predefined business plan metrics.
    #
    #   * `INITIATIVE` - A program that you run during the plan year.
    #
    #   * `ACTIVITY` - A task in an initiative.
    #
    #   * `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #     AWS migrated to AWS Partner Central. You can't create items of
    #     this type.
    #
    #   * `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #     migrated to AWS Partner Central. You can't create items of this
    #     type.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name that you give a business plan item.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The person in your organization who owns the item. The response
    #   doesn't include this field if the item has no owner.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The progress status of the item. An item has one of the following
    #   statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to
    #     `GOAL`, `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #
    #   You set `Status`. For goals and key performance indicators (KPIs),
    #   AWS Partner Central also reports whether the item met its target in
    #   `CompletionStatus`.
    #   @return [String]
    #
    # @!attribute [rw] completion_status
    #   Indicates whether a goal or key performance indicator (KPI) met its
    #   target: `COMPLETED` or `DID_NOT_MEET`. AWS Partner Central sets this
    #   value from the item's results, and you can't change it. The
    #   response doesn't include this field for other item types, or until
    #   the outcome is known.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The date and time when the initiative or activity is due, in ISO
    #   8601 format (UTC). The response doesn't include this field for
    #   other item types, or if no due date is set.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location of the item. If the response doesn't include this
    #   field, the item has the plan's location.
    #   @return [String]
    #
    # @!attribute [rw] parent_item_id
    #   For an activity, the ID of the initiative that contains it. The
    #   response doesn't include this field for other item types.
    #   @return [String]
    #
    # @!attribute [rw] contributes_to_item_ids
    #   For an initiative or activity, the IDs of the goals and key
    #   performance indicators (KPIs) that it contributes to. The response
    #   doesn't include this field for other item types, or if the item has
    #   no contribution links.
    #
    #   To get the types and names of these items, call
    #   `ListBusinessPlanItems` with `ContributionByItemId` set to this
    #   item's ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] keywords
    #   The keywords of the item.
    #   @return [Array<String>]
    #
    # @!attribute [rw] detail
    #   The content of the item, as a JSON document that follows the plan's
    #   item schema. Its structure depends on the item's `Type` and, for an
    #   activity, its `Stage`.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] created_at
    #   The date and time when the item was created, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the item was last updated, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateBusinessPlanItemResponse AWS API Documentation
    #
    class CreateBusinessPlanItemResponse < Struct.new(
      :plan_id,
      :plan_arn,
      :plan_item_id,
      :catalog,
      :type,
      :name,
      :owner,
      :status,
      :completion_status,
      :stage,
      :due_at,
      :location,
      :parent_item_id,
      :contributes_to_item_ids,
      :keywords,
      :detail,
      :created_at,
      :updated_at)
      SENSITIVE = [:owner, :detail]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog to create the business plan in. Use one of the following
    #   values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the business plan. It must be unique among your business
    #   plans in the catalog, including canceled and completed plans.
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The end date of the business plan. You must provide this value. Its
    #   UTC calendar year is the plan year, which must be the current year
    #   or the next year.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location that the business plan covers. Locations have four
    #   levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    #   sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    #   3166-1 alpha-2 code such as `CA`. Each level contains the levels
    #   below it.
    #   @return [String]
    #
    # @!attribute [rw] analysis_document
    #   The narrative of the business plan, as Markdown text. If you don't
    #   provide it, the plan starts with a narrative template.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add to the business plan. Business plan responses don't
    #   include tags. To get a plan's tags, call `ListTagsForResource`.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateBusinessPlanRequest AWS API Documentation
    #
    class CreateBusinessPlanRequest < Struct.new(
      :catalog,
      :client_token,
      :name,
      :ended_at,
      :location,
      :analysis_document,
      :tags)
      SENSITIVE = [:analysis_document]
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The end date of the business plan. Its UTC calendar year is the plan
    #   year.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location that the business plan covers. Locations have four
    #   levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    #   sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    #   3166-1 alpha-2 code such as `CA`. Each level contains the levels
    #   below it.
    #   @return [String]
    #
    # @!attribute [rw] analysis_document
    #   The narrative of the business plan, as Markdown text.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the business plan. A plan has one of the following
    #   statuses:
    #
    #   * `DRAFT` - A new plan, or a plan that AWS asked you to change.
    #
    #   * `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    #
    #   * `ACTIVE` - AWS approved the plan.
    #
    #   * `CANCELED` - You or AWS canceled the plan. This status is final.
    #
    #   * `COMPLETED` - The plan's end date passed while the plan was
    #     `ACTIVE`. This status is final.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the business plan was created, in ISO 8601
    #   format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the business plan was last updated, in ISO
    #   8601 format (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateBusinessPlanResponse AWS API Documentation
    #
    class CreateBusinessPlanResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :name,
      :ended_at,
      :location,
      :analysis_document,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = [:analysis_document]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation will be
    #   created.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The type of connection being requested (e.g., reseller, distributor,
    #   technology partner).
    #   @return [String]
    #
    # @!attribute [rw] email
    #   The email address of the person to send the connection invitation
    #   to.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A custom message to include with the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the person sending the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] receiver_identifier
    #   The identifier of the organization or partner to invite for
    #   connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateConnectionInvitationRequest AWS API Documentation
    #
    class CreateConnectionInvitationRequest < Struct.new(
      :catalog,
      :client_token,
      :connection_type,
      :email,
      :message,
      :name,
      :receiver_identifier)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation was created.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the created connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the created connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The identifier of the connection associated with this invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The type of connection being requested in the invitation.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the connection invitation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection invitation was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The timestamp when the connection invitation will expire if not
    #   responded to.
    #   @return [Time]
    #
    # @!attribute [rw] other_participant_identifier
    #   The identifier of the organization or partner being invited.
    #   @return [String]
    #
    # @!attribute [rw] participant_type
    #   The type of participant (inviter or invitee) in the connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the connection invitation (pending, accepted,
    #   rejected, etc.).
    #   @return [String]
    #
    # @!attribute [rw] invitation_message
    #   The custom message included with the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_email
    #   The email address of the person who sent the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_name
    #   The name of the person who sent the connection invitation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreateConnectionInvitationResponse AWS API Documentation
    #
    class CreateConnectionInvitationResponse < Struct.new(
      :catalog,
      :id,
      :arn,
      :connection_id,
      :connection_type,
      :created_at,
      :updated_at,
      :expires_at,
      :other_participant_identifier,
      :participant_type,
      :status,
      :invitation_message,
      :inviter_email,
      :inviter_name)
      SENSITIVE = [:inviter_name]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the partner account will be created.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] legal_name
    #   The legal name of the organization becoming a partner.
    #   @return [String]
    #
    # @!attribute [rw] primary_solution_type
    #   The primary type of solution or service the partner provides (e.g.,
    #   consulting, software, managed services).
    #   @return [String]
    #
    # @!attribute [rw] alliance_lead_contact
    #   The primary contact person for alliance and partnership matters.
    #   @return [Types::AllianceLeadContact]
    #
    # @!attribute [rw] email_verification_code
    #   The verification code sent to the alliance lead contact's email to
    #   confirm account creation.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A list of tags to associate with the partner account for
    #   organization and billing purposes.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreatePartnerRequest AWS API Documentation
    #
    class CreatePartnerRequest < Struct.new(
      :catalog,
      :client_token,
      :legal_name,
      :primary_solution_type,
      :alliance_lead_contact,
      :email_verification_code,
      :tags)
      SENSITIVE = [:legal_name, :email_verification_code]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the partner account was created.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the created partner account.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the created partner account.
    #   @return [String]
    #
    # @!attribute [rw] legal_name
    #   The legal name of the partner organization.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the partner account was created.
    #   @return [Time]
    #
    # @!attribute [rw] profile
    #   The partner profile information including display name, description,
    #   and other public details.
    #   @return [Types::PartnerProfile]
    #
    # @!attribute [rw] aws_training_certification_email_domains
    #   The list of verified email domains associated with AWS training and
    #   certification credentials for the partner organization.
    #   @return [Array<Types::PartnerDomain>]
    #
    # @!attribute [rw] alliance_lead_contact
    #   The alliance lead contact information for the partner account.
    #   @return [Types::AllianceLeadContact]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/CreatePartnerResponse AWS API Documentation
    #
    class CreatePartnerResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :legal_name,
      :created_at,
      :profile,
      :aws_training_certification_email_domains,
      :alliance_lead_contact)
      SENSITIVE = [:legal_name]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] file_name
    #   The file name of the attachment to delete. To find it, call
    #   `ListBusinessPlanAttachments` or
    #   `GetBusinessPlanAttachmentImportTask`.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DeleteBusinessPlanAttachmentRequest AWS API Documentation
    #
    class DeleteBusinessPlanAttachmentRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :file_name,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] attachment
    #   The details of the deleted attachment.
    #   @return [Types::AttachmentSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DeleteBusinessPlanAttachmentResponse AWS API Documentation
    #
    class DeleteBusinessPlanAttachmentResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DeleteBusinessPlanItemRequest AWS API Documentation
    #
    class DeleteBusinessPlanItemRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :plan_item_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DeleteBusinessPlanItemResponse AWS API Documentation
    #
    class DeleteBusinessPlanItemResponse < Aws::EmptyStructure; end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The domain name to disassociate from AWS training and certification.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DisassociateAwsTrainingCertificationEmailDomainRequest AWS API Documentation
    #
    class DisassociateAwsTrainingCertificationEmailDomainRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token,
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DisassociateAwsTrainingCertificationEmailDomainResponse AWS API Documentation
    #
    class DisassociateAwsTrainingCertificationEmailDomainResponse < Aws::EmptyStructure; end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item to unlink.
    #   @return [String]
    #
    # @!attribute [rw] association_resource_identifier
    #   The Amazon Resource Name (ARN) of the opportunity or campaign to
    #   unlink from the item.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DisassociateBusinessPlanRequest AWS API Documentation
    #
    class DisassociateBusinessPlanRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :plan_item_id,
      :association_resource_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/DisassociateBusinessPlanResponse AWS API Documentation
    #
    class DisassociateBusinessPlanResponse < Aws::EmptyStructure; end

    # Contains detailed information about an error that occurred during an
    # operation.
    #
    # @!attribute [rw] locale
    #   The locale or language code for the error message.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   A machine-readable code or reason for the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ErrorDetail AWS API Documentation
    #
    class ErrorDetail < Struct.new(
      :locale,
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a field-level validation error that
    # occurred during an operation.
    #
    # @!attribute [rw] name
    #   The name of the field that failed validation.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A description of the field validation error.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   A code identifying the specific field validation error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/FieldValidationError AWS API Documentation
    #
    class FieldValidationError < Struct.new(
      :name,
      :message,
      :code)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetAllianceLeadContactRequest AWS API Documentation
    #
    class GetAllianceLeadContactRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] alliance_lead_contact
    #   The alliance lead contact information including name, email, and
    #   business title.
    #   @return [Types::AllianceLeadContact]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetAllianceLeadContactResponse AWS API Documentation
    #
    class GetAllianceLeadContactResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :alliance_lead_contact)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the attachment import task. The task must belong to the
    #   plan in `PlanIdentifier`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanAttachmentImportTaskRequest AWS API Documentation
    #
    class GetBusinessPlanAttachmentImportTaskRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan to attach the file to. The task's own
    #   ID is `TaskId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan. Tasks don't
    #   have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the attachment import task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the attachment import task. An import task has one of
    #   the following statuses:
    #
    #   * `IN_PROGRESS` - The file isn't attached yet.
    #
    #   * `SUCCEEDED` - The file passed the malware and file type checks and
    #     is attached.
    #
    #   * `FAILED` - AWS Partner Central rejected the file, couldn't read
    #     it, or couldn't finish checking it in time. `ErrorDetailList`
    #     gives each reason. To try again, start a new attachment import
    #     task.
    #
    #   * `CANCELED` - Attachment import tasks don't use this status.
    #   @return [String]
    #
    # @!attribute [rw] file_name
    #   The file name of the attachment, taken from the last segment of the
    #   `FileUrl` path.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item that the attachment relates to. The
    #   response includes this field only if you provided one when you
    #   started the task.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the task started, in ISO 8601 format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The date and time when the task finished, in ISO 8601 format (UTC).
    #   The response doesn't include this field while the task is
    #   `IN_PROGRESS`.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   The reasons that the task failed. The response includes this field
    #   only when `Status` is `FAILED`.
    #   @return [Array<Types::BusinessPlanErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanAttachmentImportTaskResponse AWS API Documentation
    #
    class GetBusinessPlanAttachmentImportTaskResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :task_id,
      :status,
      :file_name,
      :plan_item_id,
      :started_at,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] file_name
    #   The file name of the attachment. To find it, call
    #   `ListBusinessPlanAttachments` or
    #   `GetBusinessPlanAttachmentImportTask`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanAttachmentRequest AWS API Documentation
    #
    class GetBusinessPlanAttachmentRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :file_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] attachment
    #   The details of the attachment.
    #   @return [Types::AttachmentDetail]
    #
    # @!attribute [rw] download_url
    #   A presigned URL that you can use to download the file. The URL
    #   expires after 15 minutes. To get a new URL, call
    #   `GetBusinessPlanAttachment` again.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanAttachmentResponse AWS API Documentation
    #
    class GetBusinessPlanAttachmentResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :attachment,
      :download_url)
      SENSITIVE = [:download_url]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanItemRequest AWS API Documentation
    #
    class GetBusinessPlanItemRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :plan_item_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] plan_id
    #   The ID of the business plan that contains the item.
    #   @return [String]
    #
    # @!attribute [rw] plan_arn
    #   The Amazon Resource Name (ARN) of the business plan that contains
    #   the item. Items don't have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the item. An item has one of the following types:
    #
    #   * `GOAL` - A revenue objective for the plan year, with a target.
    #
    #   * `KPI` - A key performance indicator (KPI) that measures one of the
    #     predefined business plan metrics.
    #
    #   * `INITIATIVE` - A program that you run during the plan year.
    #
    #   * `ACTIVITY` - A task in an initiative.
    #
    #   * `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #     AWS migrated to AWS Partner Central. You can't create items of
    #     this type.
    #
    #   * `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #     migrated to AWS Partner Central. You can't create items of this
    #     type.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name that you give a business plan item.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The person in your organization who owns the item. The response
    #   doesn't include this field if the item has no owner.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The progress status of the item. An item has one of the following
    #   statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to
    #     `GOAL`, `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #
    #   You set `Status`. For goals and key performance indicators (KPIs),
    #   AWS Partner Central also reports whether the item met its target in
    #   `CompletionStatus`.
    #   @return [String]
    #
    # @!attribute [rw] completion_status
    #   Indicates whether a goal or key performance indicator (KPI) met its
    #   target: `COMPLETED` or `DID_NOT_MEET`. AWS Partner Central sets this
    #   value from the item's results, and you can't change it. The
    #   response doesn't include this field for other item types, or until
    #   the outcome is known.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The date and time when the initiative or activity is due, in ISO
    #   8601 format (UTC). The response doesn't include this field for
    #   other item types, or if no due date is set.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location of the item. If the response doesn't include this
    #   field, the item has the plan's location.
    #   @return [String]
    #
    # @!attribute [rw] parent_item_id
    #   For an activity, the ID of the initiative that contains it. The
    #   response doesn't include this field for other item types.
    #   @return [String]
    #
    # @!attribute [rw] contributes_to_item_ids
    #   For an initiative or activity, the IDs of the goals and key
    #   performance indicators (KPIs) that it contributes to. The response
    #   doesn't include this field for other item types, or if the item has
    #   no contribution links.
    #
    #   To get the types and names of these items, call
    #   `ListBusinessPlanItems` with `ContributionByItemId` set to this
    #   item's ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] keywords
    #   The keywords of the item.
    #   @return [Array<String>]
    #
    # @!attribute [rw] detail
    #   The content of the item, as a JSON document that follows the plan's
    #   item schema. Its structure depends on the item's `Type` and, for an
    #   activity, its `Stage`.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] created_at
    #   The date and time when the item was created, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the item was last updated, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanItemResponse AWS API Documentation
    #
    class GetBusinessPlanItemResponse < Struct.new(
      :plan_id,
      :plan_arn,
      :plan_item_id,
      :catalog,
      :type,
      :name,
      :owner,
      :status,
      :completion_status,
      :stage,
      :due_at,
      :location,
      :parent_item_id,
      :contributes_to_item_ids,
      :keywords,
      :detail,
      :created_at,
      :updated_at)
      SENSITIVE = [:owner, :detail]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanItemSchemaRequest AWS API Documentation
    #
    class GetBusinessPlanItemSchemaRequest < Struct.new(
      :catalog,
      :plan_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] plan_id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] plan_arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] schema
    #   The JSON Schema (draft-07) document that describes the `Detail` of
    #   each item type in the plan.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanItemSchemaResponse AWS API Documentation
    #
    class GetBusinessPlanItemSchemaResponse < Struct.new(
      :plan_id,
      :plan_arn,
      :catalog,
      :schema)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanRequest AWS API Documentation
    #
    class GetBusinessPlanRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The end date of the business plan. Its UTC calendar year is the plan
    #   year.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location that the business plan covers. Locations have four
    #   levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    #   sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    #   3166-1 alpha-2 code such as `CA`. Each level contains the levels
    #   below it.
    #   @return [String]
    #
    # @!attribute [rw] analysis_document
    #   The narrative of the business plan, as Markdown text.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the business plan. A plan has one of the following
    #   statuses:
    #
    #   * `DRAFT` - A new plan, or a plan that AWS asked you to change.
    #
    #   * `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    #
    #   * `ACTIVE` - AWS approved the plan.
    #
    #   * `CANCELED` - You or AWS canceled the plan. This status is final.
    #
    #   * `COMPLETED` - The plan's end date passed while the plan was
    #     `ACTIVE`. This status is final.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the business plan was created, in ISO 8601
    #   format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the business plan was last updated, in ISO
    #   8601 format (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanResponse AWS API Documentation
    #
    class GetBusinessPlanResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :name,
      :ended_at,
      :location,
      :analysis_document,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = [:analysis_document]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog to get the settings for. Use one of the following
    #   values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanSettingsRequest AWS API Documentation
    #
    class GetBusinessPlanSettingsRequest < Struct.new(
      :catalog)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] allow_aws_engagement
    #   Indicates whether you allow AWS to make changes to your business
    #   plans in the catalog. The value is `DISABLED` if you have never
    #   turned on AWS engagement in the catalog.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the setting last changed, in ISO 8601 format
    #   (UTC). The response doesn't include this field if you have never
    #   turned on AWS engagement in the catalog.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanSettingsResponse AWS API Documentation
    #
    class GetBusinessPlanSettingsResponse < Struct.new(
      :allow_aws_engagement,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the submission task. The task must belong to the plan in
    #   `PlanIdentifier`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanSubmissionTaskRequest AWS API Documentation
    #
    class GetBusinessPlanSubmissionTaskRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan that the task submitted. The task's own
    #   ID is `TaskId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan. Tasks don't
    #   have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the submission task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the submission task, which is separate from the
    #   plan's status. A submission task has one of the following statuses:
    #
    #   * `IN_PROGRESS` - AWS is reviewing the plan.
    #
    #   * `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    #
    #   * `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #     process the submission. The plan is back in `DRAFT` status.
    #
    #   * `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #     `CancelBusinessPlan` canceled the submission.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the plan was submitted, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The date and time when the task finished, in ISO 8601 format (UTC).
    #   The response doesn't include this field while the task is
    #   `IN_PROGRESS`.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   The reason that the task failed. The response includes this field
    #   only when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`,
    #   AWS asked for changes: update the plan and submit it again. If the
    #   reason is `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't
    #   process the submission: submit the plan again.
    #   @return [Array<Types::BusinessPlanErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetBusinessPlanSubmissionTaskResponse AWS API Documentation
    #
    class GetBusinessPlanSubmissionTaskResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :task_id,
      :status,
      :started_at,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation exists.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the connection invitation to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionInvitationRequest AWS API Documentation
    #
    class GetConnectionInvitationRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation exists.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The identifier of the connection associated with this invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The type of connection being requested in the invitation.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the connection invitation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection invitation was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The timestamp when the connection invitation will expire.
    #   @return [Time]
    #
    # @!attribute [rw] other_participant_identifier
    #   The identifier of the other participant in the connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] participant_type
    #   The type of participant (inviter or invitee) in the connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] invitation_message
    #   The custom message included with the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_email
    #   The email address of the person who sent the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_name
    #   The name of the person who sent the connection invitation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionInvitationResponse AWS API Documentation
    #
    class GetConnectionInvitationResponse < Struct.new(
      :catalog,
      :id,
      :arn,
      :connection_id,
      :connection_type,
      :created_at,
      :updated_at,
      :expires_at,
      :other_participant_identifier,
      :participant_type,
      :status,
      :invitation_message,
      :inviter_email,
      :inviter_name)
      SENSITIVE = [:inviter_name]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionPreferencesRequest AWS API Documentation
    #
    class GetConnectionPreferencesRequest < Struct.new(
      :catalog)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the connection preferences.
    #   @return [String]
    #
    # @!attribute [rw] access_type
    #   The access type setting for connections (e.g., open, restricted,
    #   invitation-only).
    #   @return [String]
    #
    # @!attribute [rw] excluded_participant_ids
    #   A list of participant IDs that are excluded from connection requests
    #   or interactions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection preferences were last updated.
    #   @return [Time]
    #
    # @!attribute [rw] revision
    #   The revision number of the connection preferences for optimistic
    #   locking.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionPreferencesResponse AWS API Documentation
    #
    class GetConnectionPreferencesResponse < Struct.new(
      :catalog,
      :arn,
      :access_type,
      :excluded_participant_ids,
      :updated_at,
      :revision)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection exists.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the connection to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionRequest AWS API Documentation
    #
    class GetConnectionRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection exists.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the connection.
    #   @return [String]
    #
    # @!attribute [rw] other_participant_account_id
    #   The AWS account ID of the other participant in the connection.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] connection_types
    #   The list of connection types active between the partners.
    #   @return [Hash<String,Types::ConnectionTypeDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetConnectionResponse AWS API Documentation
    #
    class GetConnectionResponse < Struct.new(
      :catalog,
      :id,
      :arn,
      :other_participant_account_id,
      :updated_at,
      :connection_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetPartnerRequest AWS API Documentation
    #
    class GetPartnerRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] legal_name
    #   The legal name of the partner organization.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the partner account was created.
    #   @return [Time]
    #
    # @!attribute [rw] profile
    #   The partner profile information including display name, description,
    #   and other public details.
    #   @return [Types::PartnerProfile]
    #
    # @!attribute [rw] aws_training_certification_email_domains
    #   The list of verified email domains associated with AWS training and
    #   certification credentials for the partner organization.
    #   @return [Array<Types::PartnerDomain>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetPartnerResponse AWS API Documentation
    #
    class GetPartnerResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :legal_name,
      :created_at,
      :profile,
      :aws_training_certification_email_domains)
      SENSITIVE = [:legal_name]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetProfileUpdateTaskRequest AWS API Documentation
    #
    class GetProfileUpdateTaskRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile update task.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the profile update task.
    #   @return [String]
    #
    # @!attribute [rw] task_details
    #   The details of the profile update task including what changes are
    #   being made.
    #   @return [Types::TaskDetails]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the profile update task was started.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the profile update task (in progress,
    #   completed, failed, etc.).
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the profile update task was completed or failed.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   A list of error details if any errors occurred during the profile
    #   update task.
    #   @return [Array<Types::ErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetProfileUpdateTaskResponse AWS API Documentation
    #
    class GetProfileUpdateTaskResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :task_id,
      :task_details,
      :started_at,
      :status,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetProfileVisibilityRequest AWS API Documentation
    #
    class GetProfileVisibilityRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] visibility
    #   The visibility setting for the partner profile (public, private,
    #   restricted, etc.).
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The unique identifier of the partner profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetProfileVisibilityResponse AWS API Documentation
    #
    class GetProfileVisibilityResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :visibility,
      :profile_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog in which to look up the qualifications association.
    #   Valid values: `AWS`, `Sandbox`.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsAssociationDetailsRequest AWS API Documentation
    #
    class GetQualificationsAssociationDetailsRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier echoed from the request.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) that uniquely identifies your partner
    #   resource.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   Your unique partner identifier in the AWS Partner Network.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current qualifications association status. Valid values:
    #   `ASSOCIATED` (the partner is associated with a primary),
    #   `NOT_ASSOCIATED` (the partner has no active association).
    #   @return [String]
    #
    # @!attribute [rw] primary_partner
    #   The primary partner's profile and account identifiers. This field
    #   is null when the status is `NOT_ASSOCIATED`.
    #   @return [Types::QualificationsAssociationPartner]
    #
    # @!attribute [rw] associated_partners
    #   The list of all partner profile and account identifiers currently
    #   associated under the primary partner. This field is null when the
    #   status is `NOT_ASSOCIATED`.
    #   @return [Array<Types::QualificationsAssociationPartner>]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the qualifications association was last updated,
    #   in ISO 8601 format. This field is null when the status is
    #   `NOT_ASSOCIATED`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsAssociationDetailsResponse AWS API Documentation
    #
    class GetQualificationsAssociationDetailsResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :status,
      :primary_partner,
      :associated_partners,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog in which to look up the qualifications association task.
    #   Valid values: `AWS`, `Sandbox`.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsAssociationTaskRequest AWS API Documentation
    #
    class GetQualificationsAssociationTaskRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier echoed from the request.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) that uniquely identifies your partner
    #   resource.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   Your unique partner identifier in the AWS Partner Network.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the qualifications association task, in the
    #   format `pqatask-[a-z2-7]{13}`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the qualifications association task. Valid
    #   values: `IN_PROGRESS`, `SUCCEEDED`.
    #   @return [String]
    #
    # @!attribute [rw] primary_partner
    #   The primary partner's profile and account identifiers that the task
    #   is associating qualifications with.
    #   @return [Types::QualificationsAssociationPartner]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the qualifications association task started, in
    #   ISO 8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the qualifications association task ended, in ISO
    #   8601 format. This field is present only when the status is
    #   `SUCCEEDED`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsAssociationTaskResponse AWS API Documentation
    #
    class GetQualificationsAssociationTaskResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :task_id,
      :status,
      :primary_partner,
      :started_at,
      :ended_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog in which to look up the qualifications disassociation
    #   task. Valid values: `AWS`, `Sandbox`.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsDisassociationTaskRequest AWS API Documentation
    #
    class GetQualificationsDisassociationTaskRequest < Struct.new(
      :catalog,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier echoed from the request.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) that uniquely identifies your partner
    #   resource.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   Your unique partner identifier in the AWS Partner Network.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the qualifications disassociation task, in
    #   the format `pqdtask-[a-z2-7]{13}`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the qualifications disassociation task. Valid
    #   values: `IN_PROGRESS`, `SUCCEEDED`.
    #   @return [String]
    #
    # @!attribute [rw] associated_partner
    #   The primary partner's profile and account identifiers that the task
    #   is disassociating qualifications from.
    #   @return [Types::QualificationsAssociationPartner]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the qualifications disassociation task started,
    #   in ISO 8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the qualifications disassociation task ended, in
    #   ISO 8601 format. This field is present only when the status is
    #   `SUCCEEDED`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetQualificationsDisassociationTaskResponse AWS API Documentation
    #
    class GetQualificationsDisassociationTaskResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :task_id,
      :status,
      :associated_partner,
      :started_at,
      :ended_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] verification_type
    #   The type of verification to retrieve information for. Valid values
    #   include business verification for company registration details and
    #   registrant verification for individual identity confirmation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetVerificationRequest AWS API Documentation
    #
    class GetVerificationRequest < Struct.new(
      :verification_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] verification_type
    #   The type of verification that was requested and processed.
    #   @return [String]
    #
    # @!attribute [rw] verification_status
    #   The current status of the verification process. Possible values
    #   include pending, in-progress, completed, failed, or expired.
    #   @return [String]
    #
    # @!attribute [rw] verification_status_reason
    #   Additional information explaining the current verification status,
    #   particularly useful when the status indicates a failure or requires
    #   additional action.
    #   @return [String]
    #
    # @!attribute [rw] verification_response_details
    #   Detailed response information specific to the type of verification
    #   performed, including any verification-specific data or results.
    #   @return [Types::VerificationResponseDetails]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the verification process was initiated.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The timestamp when the verification process was completed. This
    #   field is null if the verification is still in progress.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/GetVerificationResponse AWS API Documentation
    #
    class GetVerificationResponse < Struct.new(
      :verification_type,
      :verification_status,
      :verification_status_reason,
      :verification_response_details,
      :started_at,
      :completed_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the partner's headquarters location using International
    # Organization for Standardization (ISO) 3166 country and subdivision
    # codes.
    #
    # @!attribute [rw] country_code
    #   The ISO 3166-1 alpha-2 country code of the partner's headquarters.
    #   For example, `US`, `BR`, or `DE`.
    #   @return [String]
    #
    # @!attribute [rw] subdivision_code
    #   The subdivision portion of the ISO 3166-2 code for the partner's
    #   headquarters (for example, `SP` from `BR-SP`, `NSW` from `AU-NSW`,
    #   or `13` from `JP-13`).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/Headquarters AWS API Documentation
    #
    class Headquarters < Struct.new(
      :country_code,
      :subdivision_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # An internal server error occurred while processing the request. This
    # is typically a temporary condition and the request may be retried.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog to list associations in. Use one of the following
    #   values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan, to list only that plan's associations. Specify
    #   one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] association_resource_identifier
    #   The Amazon Resource Name (ARN) of an opportunity or campaign, to
    #   list only its associations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAssociationsRequest AWS API Documentation
    #
    class ListBusinessPlanAssociationsRequest < Struct.new(
      :catalog,
      :max_results,
      :next_token,
      :plan_identifier,
      :association_resource_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] associations
    #   The associations on this page. A page can be empty while more
    #   results remain.
    #   @return [Array<Types::AssociationSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. A page can contain fewer
    #   results than `MaxResults`, or none, while more results remain. The
    #   response doesn't include this field when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAssociationsResponse AWS API Documentation
    #
    class ListBusinessPlanAssociationsResponse < Struct.new(
      :associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAttachmentImportTasksRequest AWS API Documentation
    #
    class ListBusinessPlanAttachmentImportTasksRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tasks
    #   The attachment import tasks of the plan, newest first. The list is
    #   empty if the plan has no import tasks.
    #   @return [Array<Types::BusinessPlanAttachmentImportTask>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. The response doesn't
    #   include this field when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAttachmentImportTasksResponse AWS API Documentation
    #
    class ListBusinessPlanAttachmentImportTasksResponse < Struct.new(
      :tasks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of a business plan item, to list only the attachments that
    #   relate to it.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one page. The default is
    #   25. If you specify a value greater than 50, a page contains at most
    #   50 attachments.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAttachmentsRequest AWS API Documentation
    #
    class ListBusinessPlanAttachmentsRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :plan_item_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_summary_list
    #   The attachments on this page, in file name order. A page can contain
    #   fewer results than `MaxResults`, or none, while more results remain.
    #   @return [Array<Types::AttachmentSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. A page can contain fewer
    #   results than `MaxResults`, or none, while more results remain. The
    #   response doesn't include this field when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanAttachmentsResponse AWS API Documentation
    #
    class ListBusinessPlanAttachmentsResponse < Struct.new(
      :attachment_summary_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Lists only changes to the plan (`PLAN`) or only changes to its items
    #   (`ITEM`). You can't use `PLAN` with `PlanItemId` or `Type`.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of an item, to list only the changes to that item. The
    #   history of a deleted item remains available.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   An item type, to list only the changes to items of that type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanHistoryRequest AWS API Documentation
    #
    class ListBusinessPlanHistoryRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :max_results,
      :next_token,
      :scope,
      :plan_item_id,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] entries
    #   The history entries on this page, newest first. The list is empty if
    #   no entry matches the request.
    #   @return [Array<Types::BusinessPlanHistoryEntry>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. The response doesn't
    #   include this field when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanHistoryResponse AWS API Documentation
    #
    class ListBusinessPlanHistoryResponse < Struct.new(
      :entries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog to list items in. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan, to list only that plan's items. If you don't
    #   provide it, the operation lists the items of all your plans in the
    #   catalog. Required when you use `ContributionByItemId` or
    #   `ContributionToItemId`. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Lists only items of this type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lists only items with this status.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   Lists only items with exactly this location. A geographic region
    #   such as `NORTH_AMERICA` doesn't match items whose location is a
    #   sub-region or country in that region.
    #   @return [String]
    #
    # @!attribute [rw] parent_item_id
    #   The ID of an initiative, to list its activities.
    #   @return [String]
    #
    # @!attribute [rw] contribution_by_item_id
    #   The ID of an initiative or activity, to list the goals and key
    #   performance indicators (KPIs) that it contributes to. The results
    #   list the most recent contribution link first. Requires
    #   `PlanIdentifier`. You can't use it with `ContributionToItemId`.
    #   @return [String]
    #
    # @!attribute [rw] contribution_to_item_id
    #   The ID of a goal or key performance indicator (KPI), to list the
    #   initiatives and activities that contribute to it. The results list
    #   the most recent contribution link first. Requires `PlanIdentifier`.
    #   You can't use it with `ContributionByItemId`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanItemsRequest AWS API Documentation
    #
    class ListBusinessPlanItemsRequest < Struct.new(
      :catalog,
      :max_results,
      :next_token,
      :plan_identifier,
      :type,
      :status,
      :location,
      :parent_item_id,
      :contribution_by_item_id,
      :contribution_to_item_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] business_plan_item_summary_list
    #   The items on this page.
    #   @return [Array<Types::BusinessPlanItemSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. A page can contain fewer
    #   results than `MaxResults`, or none, while more results remain. The
    #   response doesn't include this field when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanItemsResponse AWS API Documentation
    #
    class ListBusinessPlanItemsResponse < Struct.new(
      :business_plan_item_summary_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanSubmissionTasksRequest AWS API Documentation
    #
    class ListBusinessPlanSubmissionTasksRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tasks
    #   The submission tasks of the plan, newest first. The list is empty if
    #   the plan has never been submitted.
    #   @return [Array<Types::BusinessPlanSubmissionTask>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. The response doesn't
    #   include this field when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlanSubmissionTasksResponse AWS API Documentation
    #
    class ListBusinessPlanSubmissionTasksResponse < Struct.new(
      :tasks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog to list business plans in. Use one of the following
    #   values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one page. The default is
    #   25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Lists only plans with this status.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Lists only plans whose name contains this text. The match isn't
    #   case sensitive.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   Lists only plans with exactly this location. A geographic region
    #   such as `NORTH_AMERICA` doesn't match plans whose location is a
    #   sub-region or country in that region.
    #   @return [String]
    #
    # @!attribute [rw] ended_after
    #   Lists only plans whose end date is on or after this date and time.
    #   @return [Time]
    #
    # @!attribute [rw] ended_before
    #   Lists only plans whose end date is before this date and time.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlansRequest AWS API Documentation
    #
    class ListBusinessPlansRequest < Struct.new(
      :catalog,
      :max_results,
      :next_token,
      :status,
      :name,
      :location,
      :ended_after,
      :ended_before)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] business_plan_summary_list
    #   The business plans on this page, most recently updated first.
    #   @return [Array<Types::BusinessPlanSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. A page can contain fewer
    #   results than `MaxResults`, or none, while more results remain. The
    #   response doesn't include this field when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListBusinessPlansResponse AWS API Documentation
    #
    class ListBusinessPlansResponse < Struct.new(
      :business_plan_summary_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token for retrieving the next page of results in paginated
    #   responses.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   Filter results by connection type (e.g., reseller, distributor,
    #   technology partner).
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of connection invitations to return in a single
    #   response.
    #   @return [Integer]
    #
    # @!attribute [rw] other_participant_identifiers
    #   Filter results by specific participant identifiers.
    #   @return [Array<String>]
    #
    # @!attribute [rw] participant_type
    #   Filter results by participant type (inviter or invitee).
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Filter results by invitation status (pending, accepted, rejected,
    #   canceled, expired).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListConnectionInvitationsRequest AWS API Documentation
    #
    class ListConnectionInvitationsRequest < Struct.new(
      :catalog,
      :next_token,
      :connection_type,
      :max_results,
      :other_participant_identifiers,
      :participant_type,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection_invitation_summaries
    #   A list of connection invitation summaries matching the specified
    #   criteria.
    #   @return [Array<Types::ConnectionInvitationSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for retrieving the next page of results if more results
    #   are available.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListConnectionInvitationsResponse AWS API Documentation
    #
    class ListConnectionInvitationsResponse < Struct.new(
      :connection_invitation_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token for retrieving the next page of results in paginated
    #   responses.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   Filter results by connection type (e.g., reseller, distributor,
    #   technology partner).
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of connections to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] other_participant_identifiers
    #   Filter results by specific participant identifiers.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListConnectionsRequest AWS API Documentation
    #
    class ListConnectionsRequest < Struct.new(
      :catalog,
      :next_token,
      :connection_type,
      :max_results,
      :other_participant_identifiers)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection_summaries
    #   A list of connection summaries matching the specified criteria.
    #   @return [Array<Types::ConnectionSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for retrieving the next page of results if more results
    #   are available.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListConnectionsResponse AWS API Documentation
    #
    class ListConnectionsResponse < Struct.new(
      :connection_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier to list partners from.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token for retrieving the next page of results in paginated
    #   responses.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListPartnersRequest AWS API Documentation
    #
    class ListPartnersRequest < Struct.new(
      :catalog,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] partner_summary_list
    #   A list of partner summaries including basic information about each
    #   partner account.
    #   @return [Array<Types::PartnerSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for retrieving the next page of results if more results
    #   are available.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListPartnersResponse AWS API Documentation
    #
    class ListPartnersResponse < Struct.new(
      :partner_summary_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to list tags for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource that the tags are
    #   associated with.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A list of tags associated with the specified resource.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains localized content for a partner profile in a specific
    # language or locale.
    #
    # @!attribute [rw] display_name
    #   The localized display name for the partner.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The localized description of the partner's business and services.
    #   @return [String]
    #
    # @!attribute [rw] website_url
    #   The localized website URL for the partner.
    #   @return [String]
    #
    # @!attribute [rw] logo_url
    #   The URL to the partner's logo image for this locale.
    #   @return [String]
    #
    # @!attribute [rw] locale
    #   The locale or language code for the localized content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/LocalizedContent AWS API Documentation
    #
    class LocalizedContent < Struct.new(
      :display_name,
      :description,
      :website_url,
      :logo_url,
      :locale)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a participant in a partner connection, containing their
    # profile and account information.
    #
    # @note Participant is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Participant corresponding to the set member.
    #
    # @!attribute [rw] partner_profile
    #   The partner profile information for the participant.
    #   @return [Types::PartnerProfileSummary]
    #
    # @!attribute [rw] seller_profile
    #   The seller profile information for the participant.
    #   @return [Types::SellerProfileSummary]
    #
    # @!attribute [rw] account
    #   The AWS account information for the participant.
    #   @return [Types::AccountSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/Participant AWS API Documentation
    #
    class Participant < Struct.new(
      :partner_profile,
      :seller_profile,
      :account,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PartnerProfile < Participant; end
      class SellerProfile < Participant; end
      class Account < Participant; end
      class Unknown < Participant; end
    end

    # Represents a verified domain associated with a partner account.
    #
    # @!attribute [rw] domain_name
    #   The domain name that has been verified for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] registered_at
    #   The timestamp when the domain was registered and verified for the
    #   partner account.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PartnerDomain AWS API Documentation
    #
    class PartnerDomain < Struct.new(
      :domain_name,
      :registered_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains comprehensive profile information for a partner including
    # public-facing details.
    #
    # @!attribute [rw] display_name
    #   The public display name for the partner organization.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the partner's business, services, and
    #   capabilities.
    #   @return [String]
    #
    # @!attribute [rw] website_url
    #   The partner's primary website URL.
    #   @return [String]
    #
    # @!attribute [rw] logo_url
    #   The URL to the partner's logo image.
    #   @return [String]
    #
    # @!attribute [rw] primary_solution_type
    #   The primary type of solution or service the partner provides.
    #   @return [String]
    #
    # @!attribute [rw] industry_segments
    #   The industry segments or verticals that the partner serves.
    #   @return [Array<String>]
    #
    # @!attribute [rw] translation_source_locale
    #   The source locale used for automatic translation of profile content.
    #   @return [String]
    #
    # @!attribute [rw] localized_contents
    #   A list of localized content versions for different languages and
    #   regions.
    #   @return [Array<Types::LocalizedContent>]
    #
    # @!attribute [rw] headquarters
    #   The ISO 3166 country and subdivision codes for the partner's
    #   headquarters location. If no headquarters location is set, this
    #   field is not included in the response.
    #   @return [Types::Headquarters]
    #
    # @!attribute [rw] profile_id
    #   The unique identifier of the partner profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PartnerProfile AWS API Documentation
    #
    class PartnerProfile < Struct.new(
      :display_name,
      :description,
      :website_url,
      :logo_url,
      :primary_solution_type,
      :industry_segments,
      :translation_source_locale,
      :localized_contents,
      :headquarters,
      :profile_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of a partner profile containing basic identifying
    # information.
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The display name of the partner.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PartnerProfileSummary AWS API Documentation
    #
    class PartnerProfileSummary < Struct.new(
      :id,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of a partner account containing basic information for
    # listing purposes.
    #
    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] legal_name
    #   The legal name of the partner organization.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the partner account was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PartnerSummary AWS API Documentation
    #
    class PartnerSummary < Struct.new(
      :catalog,
      :arn,
      :id,
      :legal_name,
      :created_at)
      SENSITIVE = [:legal_name]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] alliance_lead_contact
    #   The alliance lead contact information to set for the partner
    #   account.
    #   @return [Types::AllianceLeadContact]
    #
    # @!attribute [rw] email_verification_code
    #   The verification code sent to the alliance lead contact's email to
    #   confirm the update.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutAllianceLeadContactRequest AWS API Documentation
    #
    class PutAllianceLeadContactRequest < Struct.new(
      :catalog,
      :identifier,
      :alliance_lead_contact,
      :email_verification_code)
      SENSITIVE = [:email_verification_code]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] alliance_lead_contact
    #   The updated alliance lead contact information.
    #   @return [Types::AllianceLeadContact]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutAllianceLeadContactResponse AWS API Documentation
    #
    class PutAllianceLeadContactResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :alliance_lead_contact)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog to update the settings for. The setting applies only to
    #   this catalog. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] allow_aws_engagement
    #   Specifies whether you allow AWS to make changes to your business
    #   plans in the catalog. If you don't provide a value, the current
    #   value doesn't change.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutBusinessPlanSettingsRequest AWS API Documentation
    #
    class PutBusinessPlanSettingsRequest < Struct.new(
      :catalog,
      :allow_aws_engagement,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] allow_aws_engagement
    #   Indicates whether you allow AWS to make changes to your business
    #   plans in the catalog.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the setting last changed, in ISO 8601 format
    #   (UTC). If the request didn't change the setting, this is the time
    #   of the earlier change. The response doesn't include this field if
    #   the setting has never been set in the catalog.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutBusinessPlanSettingsResponse AWS API Documentation
    #
    class PutBusinessPlanSettingsResponse < Struct.new(
      :allow_aws_engagement,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] visibility
    #   The visibility setting to apply to the partner profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutProfileVisibilityRequest AWS API Documentation
    #
    class PutProfileVisibilityRequest < Struct.new(
      :catalog,
      :identifier,
      :visibility)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] visibility
    #   The updated visibility setting for the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The unique identifier of the partner profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/PutProfileVisibilityResponse AWS API Documentation
    #
    class PutProfileVisibilityResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :visibility,
      :profile_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a partner in a qualifications association group. Contains
    # the partner's profile identifier and AWS account identifier. In
    # requests, provide at least one of `ProfileId` or `AccountId`. In
    # responses, both fields are populated.
    #
    # @!attribute [rw] profile_id
    #   The unique identifier for the partner profile, in the format
    #   `pprofile-*`. Required in requests if `AccountId` is not provided.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The 12-digit AWS account ID linked to the partner profile. Required
    #   in requests if `ProfileId` is not provided.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/QualificationsAssociationPartner AWS API Documentation
    #
    class QualificationsAssociationPartner < Struct.new(
      :profile_id,
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the personal information required for verifying an
    # individual's identity as part of the partner registration process in
    # AWS Partner Central.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/RegistrantVerificationDetails AWS API Documentation
    #
    class RegistrantVerificationDetails < Aws::EmptyStructure; end

    # Contains the response information from a registrant verification
    # process, including any verification-specific data and next steps for
    # the individual verification workflow.
    #
    # @!attribute [rw] completion_url
    #   A secure URL where the registrant can complete additional
    #   verification steps, such as document upload or identity confirmation
    #   through a third-party verification service.
    #   @return [String]
    #
    # @!attribute [rw] completion_url_expires_at
    #   The timestamp when the completion URL expires and is no longer valid
    #   for accessing the verification workflow.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/RegistrantVerificationResponse AWS API Documentation
    #
    class RegistrantVerificationResponse < Struct.new(
      :completion_url,
      :completion_url_expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation exists.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the connection invitation to reject.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason for rejecting the connection invitation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/RejectConnectionInvitationRequest AWS API Documentation
    #
    class RejectConnectionInvitationRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier where the connection invitation was rejected.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the rejected connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the rejected connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The identifier of the connection associated with the rejected
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The type of connection that was being invited for.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the connection invitation was originally created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection invitation was last updated
    #   (rejected).
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The timestamp when the connection invitation would have expired.
    #   @return [Time]
    #
    # @!attribute [rw] other_participant_identifier
    #   The identifier of the other participant who sent the invitation.
    #   @return [String]
    #
    # @!attribute [rw] participant_type
    #   The type of participant (inviter or invitee) in the connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the connection invitation (rejected).
    #   @return [String]
    #
    # @!attribute [rw] invitation_message
    #   The message that was included with the original connection
    #   invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_email
    #   The email address of the person who sent the connection invitation.
    #   @return [String]
    #
    # @!attribute [rw] inviter_name
    #   The name of the person who sent the connection invitation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/RejectConnectionInvitationResponse AWS API Documentation
    #
    class RejectConnectionInvitationResponse < Struct.new(
      :catalog,
      :id,
      :arn,
      :connection_id,
      :connection_type,
      :created_at,
      :updated_at,
      :expires_at,
      :other_participant_identifier,
      :participant_type,
      :status,
      :invitation_message,
      :inviter_email,
      :inviter_name)
      SENSITIVE = [:inviter_name]
      include Aws::Structure
    end

    # The specified resource could not be found. This may occur when
    # referencing a resource that does not exist or has been deleted.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The specific reason why the resource was not found.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of a seller profile containing basic identifying
    # information.
    #
    # @!attribute [rw] id
    #   The unique identifier of the seller profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The display name of the seller.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/SellerProfileSummary AWS API Documentation
    #
    class SellerProfileSummary < Struct.new(
      :id,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] email
    #   The email address to send the verification code to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/SendEmailVerificationCodeRequest AWS API Documentation
    #
    class SendEmailVerificationCodeRequest < Struct.new(
      :catalog,
      :email)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/SendEmailVerificationCodeResponse AWS API Documentation
    #
    class SendEmailVerificationCodeResponse < Aws::EmptyStructure; end

    # The request was rejected because it would exceed a service quota or
    # limit. This may occur when trying to create more resources than
    # allowed by the service limits.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The specific reason for the service quota being exceeded.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] file_url
    #   The HTTPS URL of the file to attach. AWS Partner Central must be
    #   able to download the file from this URL without credentials, for
    #   example from a presigned Amazon S3 URL. Responses don't include
    #   this value.
    #
    #   The file must be a PDF, Word (.docx), Excel (.xlsx), PowerPoint
    #   (.pptx), PNG, JPEG, or CSV file, and it can be up to 25 MB. The
    #   file's content, not its extension, determines its type. The file
    #   name of the attachment is the last segment of the URL path.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item that the attachment relates to. If
    #   you don't provide it, the attachment relates to the whole plan.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartBusinessPlanAttachmentImportTaskRequest AWS API Documentation
    #
    class StartBusinessPlanAttachmentImportTaskRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :file_url,
      :plan_item_id,
      :client_token)
      SENSITIVE = [:file_url]
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan to attach the file to. The task's own
    #   ID is `TaskId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan. Tasks don't
    #   have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the attachment import task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the attachment import task. An import task has one of
    #   the following statuses:
    #
    #   * `IN_PROGRESS` - The file isn't attached yet.
    #
    #   * `SUCCEEDED` - The file passed the malware and file type checks and
    #     is attached.
    #
    #   * `FAILED` - AWS Partner Central rejected the file, couldn't read
    #     it, or couldn't finish checking it in time. `ErrorDetailList`
    #     gives each reason. To try again, start a new attachment import
    #     task.
    #
    #   * `CANCELED` - Attachment import tasks don't use this status.
    #   @return [String]
    #
    # @!attribute [rw] file_name
    #   The file name of the attachment, taken from the last segment of the
    #   `FileUrl` path.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the business plan item that the attachment relates to. The
    #   response includes this field only if you provided one when you
    #   started the task.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the task started, in ISO 8601 format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The date and time when the task finished, in ISO 8601 format (UTC).
    #   The response doesn't include this field while the task is
    #   `IN_PROGRESS`.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   The reasons that the task failed. The response includes this field
    #   only when `Status` is `FAILED`.
    #   @return [Array<Types::BusinessPlanErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartBusinessPlanAttachmentImportTaskResponse AWS API Documentation
    #
    class StartBusinessPlanAttachmentImportTaskResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :task_id,
      :status,
      :file_name,
      :plan_item_id,
      :started_at,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same token and the same parameters, the operation
    #   doesn't make the change again and returns the result of the first
    #   request. If you use the same token with different parameters, the
    #   operation returns a `ConflictException`. If you use an AWS SDK and
    #   don't provide a token, the SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartBusinessPlanSubmissionTaskRequest AWS API Documentation
    #
    class StartBusinessPlanSubmissionTaskRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan that the task submitted. The task's own
    #   ID is `TaskId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan. Tasks don't
    #   have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the submission task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the submission task, which is separate from the
    #   plan's status. A submission task has one of the following statuses:
    #
    #   * `IN_PROGRESS` - AWS is reviewing the plan.
    #
    #   * `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    #
    #   * `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #     process the submission. The plan is back in `DRAFT` status.
    #
    #   * `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #     `CancelBusinessPlan` canceled the submission.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The date and time when the plan was submitted, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The date and time when the task finished, in ISO 8601 format (UTC).
    #   The response doesn't include this field while the task is
    #   `IN_PROGRESS`.
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   The reason that the task failed. The response includes this field
    #   only when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`,
    #   AWS asked for changes: update the plan and submit it again. If the
    #   reason is `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't
    #   process the submission: submit the plan again.
    #   @return [Array<Types::BusinessPlanErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartBusinessPlanSubmissionTaskResponse AWS API Documentation
    #
    class StartBusinessPlanSubmissionTaskResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :task_id,
      :status,
      :started_at,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] task_details
    #   The details of the profile updates to be performed.
    #   @return [Types::TaskDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartProfileUpdateTaskRequest AWS API Documentation
    #
    class StartProfileUpdateTaskRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token,
      :task_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the started profile update task.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The unique identifier of the partner account.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the started profile update task.
    #   @return [String]
    #
    # @!attribute [rw] task_details
    #   The details of the profile update task that was started.
    #   @return [Types::TaskDetails]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the profile update task was started.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the profile update task (in progress).
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The timestamp when the profile update task ended (null for
    #   in-progress tasks).
    #   @return [Time]
    #
    # @!attribute [rw] error_detail_list
    #   A list of error details if any errors occurred during the profile
    #   update task.
    #   @return [Array<Types::ErrorDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartProfileUpdateTaskResponse AWS API Documentation
    #
    class StartProfileUpdateTaskResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :task_id,
      :task_details,
      :started_at,
      :status,
      :ended_at,
      :error_detail_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog in which to perform the qualifications association.
    #   Valid values: `AWS`, `Sandbox`.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] primary_partner
    #   The primary (acquiring) partner's profile and account identifier to
    #   associate qualifications with. You must provide at least one of
    #   `ProfileId` or `AccountId`. You cannot specify yourself as the
    #   primary partner.
    #   @return [Types::QualificationsAssociationPartner]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartQualificationsAssociationTaskRequest AWS API Documentation
    #
    class StartQualificationsAssociationTaskRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token,
      :primary_partner)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier echoed from the request.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) that uniquely identifies your partner
    #   resource.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   Your unique partner identifier in the AWS Partner Network.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the started qualifications association
    #   task, in the format `pqatask-[a-z2-7]{13}`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the qualifications association task. The
    #   initial value is `IN_PROGRESS`.
    #   @return [String]
    #
    # @!attribute [rw] primary_partner
    #   The resolved primary partner's profile and account identifiers,
    #   including both `ProfileId` and `AccountId`.
    #   @return [Types::QualificationsAssociationPartner]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the qualifications association task started, in
    #   ISO 8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartQualificationsAssociationTaskResponse AWS API Documentation
    #
    class StartQualificationsAssociationTaskResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :task_id,
      :status,
      :primary_partner,
      :started_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog in which to perform the qualifications disassociation.
    #   Valid values: `AWS`, `Sandbox`.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   Your partner identifier. You can provide either a partner ID (for
    #   example, `partner-abc123`) or a partner ARN. You must own this
    #   identifier.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] associated_partner
    #   The primary partner's profile and account identifier that you are
    #   currently associated with and will disassociate from. You must
    #   provide at least one of `ProfileId` or `AccountId`. The specified
    #   partner must match your current primary association.
    #   @return [Types::QualificationsAssociationPartner]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartQualificationsDisassociationTaskRequest AWS API Documentation
    #
    class StartQualificationsDisassociationTaskRequest < Struct.new(
      :catalog,
      :identifier,
      :client_token,
      :associated_partner)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier echoed from the request.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) that uniquely identifies your partner
    #   resource.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   Your unique partner identifier in the AWS Partner Network.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The unique identifier of the started qualifications disassociation
    #   task, in the format `pqdtask-[a-z2-7]{13}`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the qualifications disassociation task. The
    #   initial value is `IN_PROGRESS`.
    #   @return [String]
    #
    # @!attribute [rw] associated_partner
    #   The resolved primary partner's profile and account identifiers that
    #   the task is disassociating qualifications from.
    #   @return [Types::QualificationsAssociationPartner]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the qualifications disassociation task started,
    #   in ISO 8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartQualificationsDisassociationTaskResponse AWS API Documentation
    #
    class StartQualificationsDisassociationTaskResponse < Struct.new(
      :catalog,
      :arn,
      :id,
      :task_id,
      :status,
      :associated_partner,
      :started_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. This prevents duplicate verification
    #   processes from being started accidentally.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] verification_details
    #   The specific details required for the verification process,
    #   including business information for business verification or personal
    #   information for registrant verification.
    #   @return [Types::VerificationDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartVerificationRequest AWS API Documentation
    #
    class StartVerificationRequest < Struct.new(
      :client_token,
      :verification_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] verification_type
    #   The type of verification that was started based on the provided
    #   verification details.
    #   @return [String]
    #
    # @!attribute [rw] verification_status
    #   The initial status of the verification process after it has been
    #   started. Typically this will be pending or in-progress.
    #   @return [String]
    #
    # @!attribute [rw] verification_status_reason
    #   Additional information about the initial verification status,
    #   including any immediate feedback about the submitted verification
    #   details.
    #   @return [String]
    #
    # @!attribute [rw] verification_response_details
    #   Initial response details specific to the type of verification
    #   started, which may include next steps or additional requirements.
    #   @return [Types::VerificationResponseDetails]
    #
    # @!attribute [rw] started_at
    #   The timestamp when the verification process was successfully
    #   initiated.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The timestamp when the verification process was completed. This
    #   field is typically null for newly started verifications unless they
    #   complete immediately.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/StartVerificationResponse AWS API Documentation
    #
    class StartVerificationResponse < Struct.new(
      :verification_type,
      :verification_status,
      :verification_status_reason,
      :verification_response_details,
      :started_at,
      :completed_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A key-value pair used to associate metadata with AWS Partner Central
    # Account resources.
    #
    # @!attribute [rw] key
    #   The key name of the tag. Tag keys are case-sensitive.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value associated with the tag key. Tag values are
    #   case-sensitive.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A list of tags to add or update for the specified resource.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # Contains detailed information about a profile update task including
    # the changes to be made.
    #
    # @!attribute [rw] display_name
    #   The updated display name for the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The updated description for the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] website_url
    #   The updated website URL for the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] logo_url
    #   The updated logo URL for the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] primary_solution_type
    #   The updated primary solution type for the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] industry_segments
    #   The updated industry segments for the partner profile.
    #   @return [Array<String>]
    #
    # @!attribute [rw] translation_source_locale
    #   The updated translation source locale for the partner profile.
    #   @return [String]
    #
    # @!attribute [rw] localized_contents
    #   The updated localized content for the partner profile.
    #   @return [Array<Types::LocalizedContent>]
    #
    # @!attribute [rw] headquarters
    #   The ISO 3166 country and subdivision codes for the partner's
    #   headquarters location. If you omit this field, the service retains
    #   the existing headquarters value.
    #   @return [Types::Headquarters]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/TaskDetails AWS API Documentation
    #
    class TaskDetails < Struct.new(
      :display_name,
      :description,
      :website_url,
      :logo_url,
      :primary_solution_type,
      :industry_segments,
      :translation_source_locale,
      :localized_contents,
      :headquarters)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was throttled due to too many requests being sent in a
    # short period of time. The client should implement exponential backoff
    # and retry the request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The service code associated with the throttling error.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The quota code associated with the throttling error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :service_code,
      :quota_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to remove tags from.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   A list of tag keys to remove from the specified resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] plan_identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the item. You can create items of type `GOAL`, `KPI`,
    #   `INITIATIVE`, and `ACTIVITY`. `PARTNERSHIP_GOAL` and
    #   `STRATEGIC_GOAL` items come from business plans that AWS migrated to
    #   AWS Partner Central. You can't create items of these types.
    #   Required when you create an item. When you update an item, the value
    #   must match the item's current type.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name that you give the item. Required when you create or update
    #   an item of any type. When you update an item, the name that you
    #   provide replaces the current name.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The progress status of the item. If you don't provide a status when
    #   you create an item, the status is `NOT_STARTED`. You can use the
    #   following statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to
    #     `GOAL`, `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The person in your organization who owns the item. If you don't
    #   provide an owner when you create an item, the item has no owner.
    #   When you update an item, the owner doesn't change if you don't
    #   provide one.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The location of the item. Locations have four levels: `GLOBAL`, a
    #   geographic region such as `NORTH_AMERICA`, a sub-region such as
    #   `CANADA_SUB_REGION`, and a country, as an ISO 3166-1 alpha-2 code
    #   such as `CA`. Each level contains the levels below it. The item's
    #   location must be the same as, or within, the location of the plan
    #   and of the item's parent initiative. For example, in a plan whose
    #   location is `NORTH_AMERICA`, an item can use `NORTH_AMERICA`,
    #   `CANADA_SUB_REGION`, or `CA`, but not `GLOBAL` or `EUROPE_NORTH`. If
    #   you don't provide a location when you create an item, the item has
    #   the plan's location.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`. If an activity's stage is `MARKET`, its `Detail` must
    #   follow the `MARKETING_ACTIVITY` entry of the plan's item schema.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The date and time when the item is due, in ISO 8601 format (UTC).
    #   Applies only to initiatives and activities. After you set a due
    #   date, you can change it but not remove it.
    #   @return [Time]
    #
    # @!attribute [rw] parent_item_id
    #   The ID of the initiative that contains the activity. The initiative
    #   must be in the same plan. Required for activities and not allowed
    #   for other item types.
    #   @return [String]
    #
    # @!attribute [rw] contributes_to_item_ids
    #   The IDs of the goals and key performance indicators (KPIs) in the
    #   same plan that the item contributes to. Applies only to initiatives
    #   and activities. You can list up to 10 goals and 10 KPIs.
    #
    #   When you update an item, the list that you provide replaces the
    #   current list, and an empty list removes all contribution links. If
    #   you send two updates to the same item at the same time, the update
    #   that AWS Partner Central processes last takes effect.
    #   @return [Array<String>]
    #
    # @!attribute [rw] keywords
    #   Keywords for the item, up to 20. When you update an item, the list
    #   that you provide replaces the current list, and an empty list
    #   removes all keywords.
    #   @return [Array<String>]
    #
    # @!attribute [rw] detail
    #   The content of the item, as a JSON document that follows the plan's
    #   item schema. Its structure depends on the item's `Type` and, for an
    #   activity, its `Stage`. To get the schema, call
    #   `GetBusinessPlanItemSchema`. Required when you create an item.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item to update.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateBusinessPlanItemRequest AWS API Documentation
    #
    class UpdateBusinessPlanItemRequest < Struct.new(
      :catalog,
      :plan_identifier,
      :type,
      :name,
      :status,
      :owner,
      :location,
      :stage,
      :due_at,
      :parent_item_id,
      :contributes_to_item_ids,
      :keywords,
      :detail,
      :plan_item_id)
      SENSITIVE = [:owner, :detail]
      include Aws::Structure
    end

    # @!attribute [rw] plan_id
    #   The ID of the business plan that contains the item.
    #   @return [String]
    #
    # @!attribute [rw] plan_arn
    #   The Amazon Resource Name (ARN) of the business plan that contains
    #   the item. Items don't have ARNs.
    #   @return [String]
    #
    # @!attribute [rw] plan_item_id
    #   The ID of the item.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the item. An item has one of the following types:
    #
    #   * `GOAL` - A revenue objective for the plan year, with a target.
    #
    #   * `KPI` - A key performance indicator (KPI) that measures one of the
    #     predefined business plan metrics.
    #
    #   * `INITIATIVE` - A program that you run during the plan year.
    #
    #   * `ACTIVITY` - A task in an initiative.
    #
    #   * `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #     AWS migrated to AWS Partner Central. You can't create items of
    #     this type.
    #
    #   * `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #     migrated to AWS Partner Central. You can't create items of this
    #     type.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name that you give a business plan item.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The person in your organization who owns the item. The response
    #   doesn't include this field if the item has no owner.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The progress status of the item. An item has one of the following
    #   statuses:
    #
    #   * `NOT_STARTED` - Work on the item hasn't started.
    #
    #   * `ON_TRACK` - The item is on track.
    #
    #   * `AT_RISK` - The item is at risk.
    #
    #   * `DROPPED` - You stopped working on the item. You can change the
    #     status again later.
    #
    #   * `COMPLETED` - The item is complete.
    #
    #   * `MISSED` - The item didn't meet its target. Applies only to
    #     `GOAL`, `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    #
    #   * `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #     `INITIATIVE` and `ACTIVITY` items.
    #
    #   You set `Status`. For goals and key performance indicators (KPIs),
    #   AWS Partner Central also reports whether the item met its target in
    #   `CompletionStatus`.
    #   @return [String]
    #
    # @!attribute [rw] completion_status
    #   Indicates whether a goal or key performance indicator (KPI) met its
    #   target: `COMPLETED` or `DID_NOT_MEET`. AWS Partner Central sets this
    #   value from the item's results, and you can't change it. The
    #   response doesn't include this field for other item types, or until
    #   the outcome is known.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    #   `ONBOARD`.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The date and time when the initiative or activity is due, in ISO
    #   8601 format (UTC). The response doesn't include this field for
    #   other item types, or if no due date is set.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location of the item. If the response doesn't include this
    #   field, the item has the plan's location.
    #   @return [String]
    #
    # @!attribute [rw] parent_item_id
    #   For an activity, the ID of the initiative that contains it. The
    #   response doesn't include this field for other item types.
    #   @return [String]
    #
    # @!attribute [rw] contributes_to_item_ids
    #   For an initiative or activity, the IDs of the goals and key
    #   performance indicators (KPIs) that it contributes to. The response
    #   doesn't include this field for other item types, or if the item has
    #   no contribution links.
    #
    #   To get the types and names of these items, call
    #   `ListBusinessPlanItems` with `ContributionByItemId` set to this
    #   item's ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] keywords
    #   The keywords of the item.
    #   @return [Array<String>]
    #
    # @!attribute [rw] detail
    #   The content of the item, as a JSON document that follows the plan's
    #   item schema. Its structure depends on the item's `Type` and, for an
    #   activity, its `Stage`.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] created_at
    #   The date and time when the item was created, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the item was last updated, in ISO 8601 format
    #   (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateBusinessPlanItemResponse AWS API Documentation
    #
    class UpdateBusinessPlanItemResponse < Struct.new(
      :plan_id,
      :plan_arn,
      :plan_item_id,
      :catalog,
      :type,
      :name,
      :owner,
      :status,
      :completion_status,
      :stage,
      :due_at,
      :location,
      :parent_item_id,
      :contributes_to_item_ids,
      :keywords,
      :detail,
      :created_at,
      :updated_at)
      SENSITIVE = [:owner, :detail]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog of the business plan. Use one of the following values:
    #
    #   * `AWS` - For production.
    #
    #   * `Sandbox` - For testing.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The business plan. Specify one of the following:
    #
    #   * The plan ID, for example `bp-a1b2c3d4e5f6g`.
    #
    #   * The plan's Amazon Resource Name (ARN). Its catalog must match
    #     `Catalog`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The new name of the business plan. It must be unique among your
    #   business plans in the catalog.
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The new end date of the business plan. It must be in the same UTC
    #   calendar year as the current end date.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The new location of the business plan. It must be the same as, or
    #   contain, the location of every item in the plan. For example, if an
    #   item's location is `CANADA_SUB_REGION`, the plan's location must
    #   be `CANADA_SUB_REGION`, `NORTH_AMERICA`, or `GLOBAL`.
    #   @return [String]
    #
    # @!attribute [rw] analysis_document
    #   The new narrative of the business plan, as Markdown text. It
    #   replaces the current narrative.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateBusinessPlanRequest AWS API Documentation
    #
    class UpdateBusinessPlanRequest < Struct.new(
      :catalog,
      :identifier,
      :name,
      :ended_at,
      :location,
      :analysis_document)
      SENSITIVE = [:analysis_document]
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog of the business plan: `AWS` for production or `Sandbox`
    #   for testing.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the business plan.
    #   @return [String]
    #
    # @!attribute [rw] ended_at
    #   The end date of the business plan. Its UTC calendar year is the plan
    #   year.
    #   @return [Time]
    #
    # @!attribute [rw] location
    #   The location that the business plan covers. Locations have four
    #   levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    #   sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    #   3166-1 alpha-2 code such as `CA`. Each level contains the levels
    #   below it.
    #   @return [String]
    #
    # @!attribute [rw] analysis_document
    #   The narrative of the business plan, as Markdown text.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the business plan. A plan has one of the following
    #   statuses:
    #
    #   * `DRAFT` - A new plan, or a plan that AWS asked you to change.
    #
    #   * `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    #
    #   * `ACTIVE` - AWS approved the plan.
    #
    #   * `CANCELED` - You or AWS canceled the plan. This status is final.
    #
    #   * `COMPLETED` - The plan's end date passed while the plan was
    #     `ACTIVE`. This status is final.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the business plan was created, in ISO 8601
    #   format (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the business plan was last updated, in ISO
    #   8601 format (UTC).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateBusinessPlanResponse AWS API Documentation
    #
    class UpdateBusinessPlanResponse < Struct.new(
      :id,
      :arn,
      :catalog,
      :name,
      :ended_at,
      :location,
      :analysis_document,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = [:analysis_document]
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] revision
    #   The revision number of the connection preferences for optimistic
    #   locking.
    #   @return [Integer]
    #
    # @!attribute [rw] access_type
    #   The access type setting for connections (e.g., open, restricted,
    #   invitation-only).
    #   @return [String]
    #
    # @!attribute [rw] excluded_participant_identifiers
    #   The updated list of participant identifiers to exclude from
    #   connections.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateConnectionPreferencesRequest AWS API Documentation
    #
    class UpdateConnectionPreferencesRequest < Struct.new(
      :catalog,
      :revision,
      :access_type,
      :excluded_participant_identifiers)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog identifier for the partner account.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the updated connection
    #   preferences.
    #   @return [String]
    #
    # @!attribute [rw] access_type
    #   The updated access type setting for connections.
    #   @return [String]
    #
    # @!attribute [rw] excluded_participant_ids
    #   A list of participant IDs that are excluded from connection requests
    #   or interactions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the connection preferences were last updated.
    #   @return [Time]
    #
    # @!attribute [rw] revision
    #   The updated revision number of the connection preferences.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/UpdateConnectionPreferencesResponse AWS API Documentation
    #
    class UpdateConnectionPreferencesResponse < Struct.new(
      :catalog,
      :arn,
      :access_type,
      :excluded_participant_ids,
      :updated_at,
      :revision)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a validation error, which can be either a
    # field-level or business rule validation error.
    #
    # @!attribute [rw] field_validation_error
    #   Details about a field-level validation error, if applicable.
    #   @return [Types::FieldValidationError]
    #
    # @!attribute [rw] business_validation_error
    #   Details about a business rule validation error, if applicable.
    #   @return [Types::BusinessValidationError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ValidationError AWS API Documentation
    #
    class ValidationError < Struct.new(
      :field_validation_error,
      :business_validation_error,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class FieldValidationError < ValidationError; end
      class BusinessValidationError < ValidationError; end
      class Unknown < ValidationError; end
    end

    # The request failed validation. One or more input parameters are
    # invalid, missing, or do not meet the required format or constraints.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason for the validation failure.
    #   @return [String]
    #
    # @!attribute [rw] error_details
    #   A list of detailed validation errors that occurred during request
    #   processing.
    #   @return [Array<Types::ValidationError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :error_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # A union structure containing the specific details required for
    # different types of verification processes supported by AWS Partner
    # Central.
    #
    # @note VerificationDetails is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] business_verification_details
    #   The business verification details to be used when starting a
    #   business verification process.
    #   @return [Types::BusinessVerificationDetails]
    #
    # @!attribute [rw] registrant_verification_details
    #   The registrant verification details to be used when starting an
    #   individual identity verification process.
    #   @return [Types::RegistrantVerificationDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/VerificationDetails AWS API Documentation
    #
    class VerificationDetails < Struct.new(
      :business_verification_details,
      :registrant_verification_details,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class BusinessVerificationDetails < VerificationDetails; end
      class RegistrantVerificationDetails < VerificationDetails; end
      class Unknown < VerificationDetails; end
    end

    # A union structure containing the response details specific to
    # different types of verification processes, providing type-specific
    # information and results.
    #
    # @note VerificationResponseDetails is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of VerificationResponseDetails corresponding to the set member.
    #
    # @!attribute [rw] business_verification_response
    #   The response details from a business verification process, including
    #   verification results and any additional business information
    #   discovered.
    #   @return [Types::BusinessVerificationResponse]
    #
    # @!attribute [rw] registrant_verification_response
    #   The response details from a registrant verification process,
    #   including verification results and any additional steps required for
    #   identity confirmation.
    #   @return [Types::RegistrantVerificationResponse]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-account-2025-04-04/VerificationResponseDetails AWS API Documentation
    #
    class VerificationResponseDetails < Struct.new(
      :business_verification_response,
      :registrant_verification_response,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class BusinessVerificationResponse < VerificationResponseDetails; end
      class RegistrantVerificationResponse < VerificationResponseDetails; end
      class Unknown < VerificationResponseDetails; end
    end

  end
end

