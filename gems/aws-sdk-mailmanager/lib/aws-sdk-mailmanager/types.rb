# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::MailManager
  module Types

    # Occurs when a user is denied access to a specific resource or action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action to add a header to a message. When executed, this action
    # will add the given header to the message.
    #
    # @!attribute [rw] header_name
    #   The name of the header to add to an email. The header must be
    #   prefixed with "X-". Headers are added regardless of whether the
    #   header name pre-existed in the email.
    #   @return [String]
    #
    # @!attribute [rw] header_value
    #   The value of the header to add to the email.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AddHeaderAction AWS API Documentation
    #
    class AddHeaderAction < Struct.new(
      :header_name,
      :header_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # An Add On instance represents a specific configuration of an Add On.
    #
    # @!attribute [rw] addon_instance_id
    #   The unique ID of the Add On instance.
    #   @return [String]
    #
    # @!attribute [rw] addon_subscription_id
    #   The subscription ID for the instance.
    #   @return [String]
    #
    # @!attribute [rw] addon_name
    #   The name of the Add On for the instance.
    #   @return [String]
    #
    # @!attribute [rw] addon_instance_arn
    #   The Amazon Resource Name (ARN) of the Add On instance.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the Add On instance was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AddonInstance AWS API Documentation
    #
    class AddonInstance < Struct.new(
      :addon_instance_id,
      :addon_subscription_id,
      :addon_name,
      :addon_instance_arn,
      :created_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # A subscription for an Add On representing the acceptance of its terms
    # of use and additional pricing.
    #
    # @!attribute [rw] addon_subscription_id
    #   The unique ID of the Add On subscription.
    #   @return [String]
    #
    # @!attribute [rw] addon_name
    #   The name of the Add On.
    #   @return [String]
    #
    # @!attribute [rw] addon_subscription_arn
    #   The Amazon Resource Name (ARN) of the Add On subscription.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the Add On subscription was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AddonSubscription AWS API Documentation
    #
    class AddonSubscription < Struct.new(
      :addon_subscription_id,
      :addon_name,
      :addon_subscription_arn,
      :created_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filtering options for ListMembersOfAddressList operation.
    #
    # @!attribute [rw] address_prefix
    #   Filter to limit the results to addresses having the provided prefix.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AddressFilter AWS API Documentation
    #
    class AddressFilter < Struct.new(
      :address_prefix)
      SENSITIVE = [:address_prefix]
      include Aws::Structure
    end

    # An address list contains a list of emails and domains that are used in
    # MailManager Ingress endpoints and Rules for email management.
    #
    # @!attribute [rw] address_list_id
    #   The identifier of the address list.
    #   @return [String]
    #
    # @!attribute [rw] address_list_arn
    #   The Amazon Resource Name (ARN) of the address list.
    #   @return [String]
    #
    # @!attribute [rw] address_list_name
    #   The user-friendly name of the address list.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the address list was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The timestamp of when the address list was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AddressList AWS API Documentation
    #
    class AddressList < Struct.new(
      :address_list_id,
      :address_list_arn,
      :address_list_name,
      :created_timestamp,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon Bedrock AgentCore harness that generates the reply.
    #
    # @!attribute [rw] agent_harness_arn
    #   The Amazon Resource Name (ARN) of the AgentCore harness that
    #   generates the reply.
    #   @return [String]
    #
    # @!attribute [rw] harness_qualifier
    #   The name of the AgentCore harness endpoint. AgentCore uses `DEFAULT`
    #   when you omit this value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AgentCoreHarnessReplyEngine AWS API Documentation
    #
    class AgentCoreHarnessReplyEngine < Struct.new(
      :agent_harness_arn,
      :harness_qualifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon Bedrock AgentCore Runtime that generates the reply.
    #
    # @!attribute [rw] agent_runtime_arn
    #   The Amazon Resource Name (ARN) of the AgentCore Runtime that
    #   generates the reply.
    #   @return [String]
    #
    # @!attribute [rw] runtime_qualifier
    #   The name of the AgentCore Runtime endpoint. AgentCore uses `DEFAULT`
    #   when you omit this value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/AgentCoreRuntimeReplyEngine AWS API Documentation
    #
    class AgentCoreRuntimeReplyEngine < Struct.new(
      :agent_runtime_arn,
      :runtime_qualifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of an analysis can be used in conditions to trigger
    # actions. Analyses can inspect the email content and report a certain
    # aspect of the email.
    #
    # @!attribute [rw] analyzer
    #   The Amazon Resource Name (ARN) of an Add On.
    #   @return [String]
    #
    # @!attribute [rw] result_field
    #   The returned value from an Add On.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Analysis AWS API Documentation
    #
    class Analysis < Struct.new(
      :analyzer,
      :result_field)
      SENSITIVE = []
      include Aws::Structure
    end

    # An archive resource for storing and retaining emails.
    #
    # @!attribute [rw] archive_id
    #   The unique identifier of the archive.
    #   @return [String]
    #
    # @!attribute [rw] archive_name
    #   The unique name assigned to the archive.
    #   @return [String]
    #
    # @!attribute [rw] archive_state
    #   The current state of the archive:
    #
    #   * `ACTIVE` – The archive is ready and available for use.
    #
    #   * `PENDING_DELETION` – The archive has been marked for deletion and
    #     will be permanently deleted in 30 days. No further modifications
    #     can be made in this state.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The timestamp of when the archive was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Archive AWS API Documentation
    #
    class Archive < Struct.new(
      :archive_id,
      :archive_name,
      :archive_state,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action to archive the email by delivering the email to an Amazon
    # SES archive.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the
    #   specified archive has been deleted.
    #   @return [String]
    #
    # @!attribute [rw] target_archive
    #   The identifier of the archive to send the email to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveAction AWS API Documentation
    #
    class ArchiveAction < Struct.new(
      :action_failure_policy,
      :target_archive)
      SENSITIVE = []
      include Aws::Structure
    end

    # A boolean expression to evaluate email attribute values.
    #
    # @!attribute [rw] evaluate
    #   The email attribute value to evaluate.
    #   @return [Types::ArchiveBooleanToEvaluate]
    #
    # @!attribute [rw] operator
    #   The boolean operator to use for evaluation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveBooleanExpression AWS API Documentation
    #
    class ArchiveBooleanExpression < Struct.new(
      :evaluate,
      :operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attribute to evaluate in a boolean expression.
    #
    # @note ArchiveBooleanToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ArchiveBooleanToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ArchiveBooleanToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The name of the email attribute to evaluate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveBooleanToEvaluate AWS API Documentation
    #
    class ArchiveBooleanToEvaluate < Struct.new(
      :attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < ArchiveBooleanToEvaluate; end
      class Unknown < ArchiveBooleanToEvaluate; end
    end

    # A filter condition used to include or exclude emails when exporting
    # from or searching an archive.
    #
    # @note ArchiveFilterCondition is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ArchiveFilterCondition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ArchiveFilterCondition corresponding to the set member.
    #
    # @!attribute [rw] string_expression
    #   A string expression to evaluate against email attributes.
    #   @return [Types::ArchiveStringExpression]
    #
    # @!attribute [rw] boolean_expression
    #   A boolean expression to evaluate against email attributes.
    #   @return [Types::ArchiveBooleanExpression]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveFilterCondition AWS API Documentation
    #
    class ArchiveFilterCondition < Struct.new(
      :string_expression,
      :boolean_expression,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringExpression < ArchiveFilterCondition; end
      class BooleanExpression < ArchiveFilterCondition; end
      class Unknown < ArchiveFilterCondition; end
    end

    # A set of filter conditions to include and/or exclude emails.
    #
    # @!attribute [rw] include
    #   The filter conditions for emails to include.
    #   @return [Array<Types::ArchiveFilterCondition>]
    #
    # @!attribute [rw] unless
    #   The filter conditions for emails to exclude.
    #   @return [Array<Types::ArchiveFilterCondition>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveFilters AWS API Documentation
    #
    class ArchiveFilters < Struct.new(
      :include,
      :unless)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the archived messages that belong to one conversation in one
    # archive, along with status information about completeness.
    #
    # @!attribute [rw] status
    #   Specifies whether `Messages` holds every archived message of the
    #   conversation. Valid values:
    #
    #   * `COMPLETE` – `Messages` holds every archived message of the
    #     conversation.
    #
    #   * `TRUNCATED` – The conversation has more archived messages than
    #     `Messages` holds.
    #   @return [String]
    #
    # @!attribute [rw] messages
    #   The entries of the thread, ordered by `ReceivedTimestamp` and then
    #   by `ArchivedMessageId`. When `Status` is `TRUNCATED`, this list
    #   holds at most 100 consecutive entries around the requested message.
    #   @return [Array<Types::ArchiveThreadMessage>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveMessageThread AWS API Documentation
    #
    class ArchiveMessageThread < Struct.new(
      :status,
      :messages)
      SENSITIVE = []
      include Aws::Structure
    end

    # The retention policy for an email archive that specifies how long
    # emails are kept before being automatically deleted.
    #
    # @note ArchiveRetention is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ArchiveRetention is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ArchiveRetention corresponding to the set member.
    #
    # @!attribute [rw] retention_period
    #   The enum value sets the period for retaining emails in an archive.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveRetention AWS API Documentation
    #
    class ArchiveRetention < Struct.new(
      :retention_period,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class RetentionPeriod < ArchiveRetention; end
      class Unknown < ArchiveRetention; end
    end

    # A string expression to evaluate an email attribute value against one
    # or more string values.
    #
    # @!attribute [rw] evaluate
    #   The attribute of the email to evaluate.
    #   @return [Types::ArchiveStringToEvaluate]
    #
    # @!attribute [rw] operator
    #   The operator to use when evaluating the string values.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The list of string values to evaluate the email attribute against.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveStringExpression AWS API Documentation
    #
    class ArchiveStringExpression < Struct.new(
      :evaluate,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the email attribute to evaluate in a string expression.
    #
    # @note ArchiveStringToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ArchiveStringToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ArchiveStringToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The name of the email attribute to evaluate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveStringToEvaluate AWS API Documentation
    #
    class ArchiveStringToEvaluate < Struct.new(
      :attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < ArchiveStringToEvaluate; end
      class Unknown < ArchiveStringToEvaluate; end
    end

    # Contains information about one archived message in a thread, including
    # its identifier, timestamp, and link state.
    #
    # @!attribute [rw] archived_message_id
    #   The archived message ID of the entry. You can use this ID with
    #   `GetArchiveMessage` and `GetArchiveMessageContent`.
    #   @return [String]
    #
    # @!attribute [rw] parent_archived_message_id
    #   The archived message ID of the parent entry. This member is present
    #   only when `LinkState` is `LINKED`. When the thread `Status` is
    #   `TRUNCATED`, the parent can be outside `Messages`.
    #   @return [String]
    #
    # @!attribute [rw] received_timestamp
    #   The time that orders the entry in the thread.
    #   @return [Time]
    #
    # @!attribute [rw] link_state
    #   How the entry relates to its parent entry in the thread. This is a
    #   logical parent-child relationship, not a hyperlink. Valid values:
    #
    #   * `ROOT` – The entry has no parent.
    #
    #   * `LINKED` – Exactly one entry of the thread is the parent.
    #
    #   * `UNLINKED` – The entry has a parent, but no entry of the thread is
    #     that parent.
    #
    #   * `CONFLICT` – The entry has a parent, and more than one entry of
    #     the thread matches it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ArchiveThreadMessage AWS API Documentation
    #
    class ArchiveThreadMessage < Struct.new(
      :archived_message_id,
      :parent_archived_message_id,
      :received_timestamp,
      :link_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action to send a bounce response for the email. When executed,
    # this action generates a non-delivery report (bounce) back to the
    # sender.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the caller
    #   does not have the permissions to call the SendBounce API.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to use to send the
    #   bounce message.
    #   @return [String]
    #
    # @!attribute [rw] sender
    #   The sender email address of the bounce message.
    #   @return [String]
    #
    # @!attribute [rw] status_code
    #   The enhanced status code for the bounce, in the format of x.y.z
    #   (e.g. 5.1.1).
    #   @return [String]
    #
    # @!attribute [rw] smtp_reply_code
    #   The SMTP reply code for the bounce, as defined by RFC 5321.
    #   @return [String]
    #
    # @!attribute [rw] diagnostic_message
    #   The diagnostic message included in the Diagnostic-Code header of the
    #   bounce.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The human-readable text to include in the bounce message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/BounceAction AWS API Documentation
    #
    class BounceAction < Struct.new(
      :action_failure_policy,
      :role_arn,
      :sender,
      :status_code,
      :smtp_reply_code,
      :diagnostic_message,
      :message)
      SENSITIVE = [:sender, :diagnostic_message, :message]
      include Aws::Structure
    end

    # The request configuration has conflicts. For details, see the
    # accompanying error message.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] addon_subscription_id
    #   The unique ID of a previously created subscription that an Add On
    #   instance is created for. You can only have one instance per
    #   subscription.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddonInstanceRequest AWS API Documentation
    #
    class CreateAddonInstanceRequest < Struct.new(
      :client_token,
      :addon_subscription_id,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_instance_id
    #   The unique ID of the Add On instance created by this API.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddonInstanceResponse AWS API Documentation
    #
    class CreateAddonInstanceResponse < Struct.new(
      :addon_instance_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] addon_name
    #   The name of the Add On to subscribe to. You can only have one
    #   subscription for each Add On name.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddonSubscriptionRequest AWS API Documentation
    #
    class CreateAddonSubscriptionRequest < Struct.new(
      :client_token,
      :addon_name,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_subscription_id
    #   The unique ID of the Add On subscription created by this API.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddonSubscriptionResponse AWS API Documentation
    #
    class CreateAddonSubscriptionResponse < Struct.new(
      :addon_subscription_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list for importing addresses
    #   to.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A user-friendly name for the import job.
    #   @return [String]
    #
    # @!attribute [rw] import_data_format
    #   The format of the input for an import job.
    #   @return [Types::ImportDataFormat]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddressListImportJobRequest AWS API Documentation
    #
    class CreateAddressListImportJobRequest < Struct.new(
      :client_token,
      :address_list_id,
      :name,
      :import_data_format)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The identifier of the created import job.
    #   @return [String]
    #
    # @!attribute [rw] pre_signed_url
    #   The pre-signed URL target for uploading the input file.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddressListImportJobResponse AWS API Documentation
    #
    class CreateAddressListImportJobResponse < Struct.new(
      :job_id,
      :pre_signed_url)
      SENSITIVE = [:pre_signed_url]
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] address_list_name
    #   A user-friendly name for the address list.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddressListRequest AWS API Documentation
    #
    class CreateAddressListRequest < Struct.new(
      :client_token,
      :address_list_name,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The identifier of the created address list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateAddressListResponse AWS API Documentation
    #
    class CreateAddressListResponse < Struct.new(
      :address_list_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to create a new email archive.
    #
    # @!attribute [rw] client_token
    #   A unique token Amazon SES uses to recognize retries of this request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] archive_name
    #   A unique name for the new archive.
    #   @return [String]
    #
    # @!attribute [rw] retention
    #   The period for retaining emails in the archive before automatic
    #   deletion.
    #   @return [Types::ArchiveRetention]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the KMS key for encrypting emails
    #   in the archive.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateArchiveRequest AWS API Documentation
    #
    class CreateArchiveRequest < Struct.new(
      :client_token,
      :archive_name,
      :retention,
      :kms_key_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response from creating a new email archive.
    #
    # @!attribute [rw] archive_id
    #   The unique identifier for the newly created archive.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateArchiveResponse AWS API Documentation
    #
    class CreateArchiveResponse < Struct.new(
      :archive_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_name
    #   A user friendly name for an ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the ingress endpoint to create.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_id
    #   The identifier of an existing rule set that you attach to an ingress
    #   endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_id
    #   The identifier of an existing traffic policy that you attach to an
    #   ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_configuration
    #   If you choose an Authenticated ingress endpoint, you must configure
    #   either an SMTP password or a secret ARN.
    #   @return [Types::IngressPointConfiguration]
    #
    # @!attribute [rw] network_configuration
    #   Specifies the network configuration for the ingress point. This
    #   allows you to create an IPv4-only, Dual-Stack, or PrivateLink type
    #   of ingress point. If not specified, the default network type is
    #   IPv4-only.
    #   @return [Types::NetworkConfiguration]
    #
    # @!attribute [rw] tls_policy
    #   The Transport Layer Security (TLS) policy for the ingress point. The
    #   FIPS value is only valid in US and Canada regions.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateIngressPointRequest AWS API Documentation
    #
    class CreateIngressPointRequest < Struct.new(
      :client_token,
      :ingress_point_name,
      :type,
      :rule_set_id,
      :traffic_policy_id,
      :ingress_point_configuration,
      :network_configuration,
      :tls_policy,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingress_point_id
    #   The unique identifier for a previously created ingress endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateIngressPointResponse AWS API Documentation
    #
    class CreateIngressPointResponse < Struct.new(
      :ingress_point_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] relay_name
    #   The unique name of the relay resource.
    #   @return [String]
    #
    # @!attribute [rw] server_name
    #   The destination relay server address.
    #   @return [String]
    #
    # @!attribute [rw] server_port
    #   The destination relay server port.
    #   @return [Integer]
    #
    # @!attribute [rw] authentication
    #   Authentication for the relay destination server—specify the
    #   secretARN where the SMTP credentials are stored.
    #   @return [Types::RelayAuthentication]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateRelayRequest AWS API Documentation
    #
    class CreateRelayRequest < Struct.new(
      :client_token,
      :relay_name,
      :server_name,
      :server_port,
      :authentication,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] relay_id
    #   A unique identifier of the created relay resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateRelayResponse AWS API Documentation
    #
    class CreateRelayResponse < Struct.new(
      :relay_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_name
    #   A user-friendly name for the rule set.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   Conditional rules that are evaluated for determining actions on
    #   email.
    #   @return [Array<Types::Rule>]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateRuleSetRequest AWS API Documentation
    #
    class CreateRuleSetRequest < Struct.new(
      :client_token,
      :rule_set_name,
      :rules,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_set_id
    #   The identifier of the created rule set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateRuleSetResponse AWS API Documentation
    #
    class CreateRuleSetResponse < Struct.new(
      :rule_set_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique token that Amazon SES uses to recognize subsequent retries
    #   of the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_name
    #   A user-friendly name for the traffic policy resource.
    #   @return [String]
    #
    # @!attribute [rw] policy_statements
    #   Conditional statements for filtering email traffic.
    #   @return [Array<Types::PolicyStatement>]
    #
    # @!attribute [rw] default_action
    #   Default action instructs the traﬃc policy to either Allow or Deny
    #   (block) messages that fall outside of (or not addressed by) the
    #   conditions of your policy statements
    #   @return [String]
    #
    # @!attribute [rw] max_message_size_bytes
    #   The maximum message size in bytes of email which is allowed in by
    #   this traffic policy—anything larger will be blocked.
    #   @return [Integer]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateTrafficPolicyRequest AWS API Documentation
    #
    class CreateTrafficPolicyRequest < Struct.new(
      :client_token,
      :traffic_policy_name,
      :policy_statements,
      :default_action,
      :max_message_size_bytes,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/CreateTrafficPolicyResponse AWS API Documentation
    #
    class CreateTrafficPolicyResponse < Struct.new(
      :traffic_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_instance_id
    #   The Add On instance ID to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteAddonInstanceRequest AWS API Documentation
    #
    class DeleteAddonInstanceRequest < Struct.new(
      :addon_instance_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteAddonInstanceResponse AWS API Documentation
    #
    class DeleteAddonInstanceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] addon_subscription_id
    #   The Add On subscription ID to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteAddonSubscriptionRequest AWS API Documentation
    #
    class DeleteAddonSubscriptionRequest < Struct.new(
      :addon_subscription_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteAddonSubscriptionResponse AWS API Documentation
    #
    class DeleteAddonSubscriptionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] address_list_id
    #   The identifier of an existing address list resource to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteAddressListRequest AWS API Documentation
    #
    class DeleteAddressListRequest < Struct.new(
      :address_list_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteAddressListResponse AWS API Documentation
    #
    class DeleteAddressListResponse < Aws::EmptyStructure; end

    # The request to initiate deletion of an email archive.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteArchiveRequest AWS API Documentation
    #
    class DeleteArchiveRequest < Struct.new(
      :archive_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response indicating if the archive deletion was successfully
    # initiated.
    #
    # On success, returns an HTTP 200 status code. On failure, returns an
    # error message.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteArchiveResponse AWS API Documentation
    #
    class DeleteArchiveResponse < Aws::EmptyStructure; end

    # @!attribute [rw] ingress_point_id
    #   The identifier of the ingress endpoint resource that you want to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteIngressPointRequest AWS API Documentation
    #
    class DeleteIngressPointRequest < Struct.new(
      :ingress_point_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteIngressPointResponse AWS API Documentation
    #
    class DeleteIngressPointResponse < Aws::EmptyStructure; end

    # @!attribute [rw] relay_id
    #   The unique relay identifier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteRelayRequest AWS API Documentation
    #
    class DeleteRelayRequest < Struct.new(
      :relay_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteRelayResponse AWS API Documentation
    #
    class DeleteRelayResponse < Aws::EmptyStructure; end

    # @!attribute [rw] rule_set_id
    #   The identifier of an existing rule set resource to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteRuleSetRequest AWS API Documentation
    #
    class DeleteRuleSetRequest < Struct.new(
      :rule_set_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteRuleSetResponse AWS API Documentation
    #
    class DeleteRuleSetResponse < Aws::EmptyStructure; end

    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy that you want to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteTrafficPolicyRequest AWS API Documentation
    #
    class DeleteTrafficPolicyRequest < Struct.new(
      :traffic_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeleteTrafficPolicyResponse AWS API Documentation
    #
    class DeleteTrafficPolicyResponse < Aws::EmptyStructure; end

    # This action to delivers an email to a mailbox.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the
    #   mailbox ARN is no longer valid.
    #   @return [String]
    #
    # @!attribute [rw] mailbox_arn
    #   The Amazon Resource Name (ARN) of a WorkMail organization to deliver
    #   the email to.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of an IAM role to use to execute this
    #   action. The role must have access to the workmail:DeliverToMailbox
    #   API.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeliverToMailboxAction AWS API Documentation
    #
    class DeliverToMailboxAction < Struct.new(
      :action_failure_policy,
      :mailbox_arn,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action to deliver incoming emails to an Amazon Q Business
    # application for indexing.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the
    #   specified application has been deleted or the role lacks necessary
    #   permissions to call the `qbusiness:BatchPutDocument` API.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   The unique identifier of the Amazon Q Business application instance
    #   where the email content will be delivered.
    #   @return [String]
    #
    # @!attribute [rw] index_id
    #   The identifier of the knowledge base index within the Amazon Q
    #   Business application where the email content will be stored and
    #   indexed.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM Role to use while
    #   delivering to Amazon Q Business. This role must have access to the
    #   `qbusiness:BatchPutDocument` API for the given application and
    #   index.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeliverToQBusinessAction AWS API Documentation
    #
    class DeliverToQBusinessAction < Struct.new(
      :action_failure_policy,
      :application_id,
      :index_id,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list to remove the address
    #   from.
    #   @return [String]
    #
    # @!attribute [rw] address
    #   The address to be removed from the address list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeregisterMemberFromAddressListRequest AWS API Documentation
    #
    class DeregisterMemberFromAddressListRequest < Struct.new(
      :address_list_id,
      :address)
      SENSITIVE = [:address]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DeregisterMemberFromAddressListResponse AWS API Documentation
    #
    class DeregisterMemberFromAddressListResponse < Aws::EmptyStructure; end

    # This action causes processing to stop and the email to be dropped. If
    # the action applies only to certain recipients, only those recipients
    # are dropped, and processing continues for other recipients.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/DropAction AWS API Documentation
    #
    class DropAction < Aws::EmptyStructure; end

    # The SMTP envelope information of the email.
    #
    # @!attribute [rw] helo
    #   The HELO used by the host from which the email was received.
    #   @return [String]
    #
    # @!attribute [rw] from
    #   The RCPT FROM given by the host from which the email was received.
    #   @return [String]
    #
    # @!attribute [rw] to
    #   All SMTP TO entries given by the host from which the email was
    #   received.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Envelope AWS API Documentation
    #
    class Envelope < Struct.new(
      :helo,
      :from,
      :to)
      SENSITIVE = []
      include Aws::Structure
    end

    # The destination configuration for delivering exported email data.
    #
    # @note ExportDestinationConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ExportDestinationConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ExportDestinationConfiguration corresponding to the set member.
    #
    # @!attribute [rw] s3
    #   Configuration for delivering to an Amazon S3 bucket.
    #   @return [Types::S3ExportDestinationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ExportDestinationConfiguration AWS API Documentation
    #
    class ExportDestinationConfiguration < Struct.new(
      :s3,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class S3 < ExportDestinationConfiguration; end
      class Unknown < ExportDestinationConfiguration; end
    end

    # The current status of an archive export job.
    #
    # @!attribute [rw] submission_timestamp
    #   The timestamp of when the export job was submitted.
    #   @return [Time]
    #
    # @!attribute [rw] completion_timestamp
    #   The timestamp of when the export job completed (if finished).
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The current state of the export job.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   An error message if the export job failed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ExportStatus AWS API Documentation
    #
    class ExportStatus < Struct.new(
      :submission_timestamp,
      :completion_timestamp,
      :state,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary statuses of an archive export job.
    #
    # @!attribute [rw] export_id
    #   The unique identifier of the export job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the export job.
    #   @return [Types::ExportStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ExportSummary AWS API Documentation
    #
    class ExportSummary < Struct.new(
      :export_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_instance_id
    #   The Add On instance ID to retrieve information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddonInstanceRequest AWS API Documentation
    #
    class GetAddonInstanceRequest < Struct.new(
      :addon_instance_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_subscription_id
    #   The subscription ID associated to the instance.
    #   @return [String]
    #
    # @!attribute [rw] addon_name
    #   The name of the Add On provider associated to the subscription of
    #   the instance.
    #   @return [String]
    #
    # @!attribute [rw] addon_instance_arn
    #   The Amazon Resource Name (ARN) of the Add On instance.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the Add On instance was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddonInstanceResponse AWS API Documentation
    #
    class GetAddonInstanceResponse < Struct.new(
      :addon_subscription_id,
      :addon_name,
      :addon_instance_arn,
      :created_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_subscription_id
    #   The Add On subscription ID to retrieve information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddonSubscriptionRequest AWS API Documentation
    #
    class GetAddonSubscriptionRequest < Struct.new(
      :addon_subscription_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_name
    #   The name of the Add On for the subscription.
    #   @return [String]
    #
    # @!attribute [rw] addon_subscription_arn
    #   Amazon Resource Name (ARN) for the subscription.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the Add On subscription was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddonSubscriptionResponse AWS API Documentation
    #
    class GetAddonSubscriptionResponse < Struct.new(
      :addon_name,
      :addon_subscription_arn,
      :created_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The identifier of the import job that needs to be retrieved.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddressListImportJobRequest AWS API Documentation
    #
    class GetAddressListImportJobRequest < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The identifier of the import job.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A user-friendly name for the import job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the import job.
    #   @return [String]
    #
    # @!attribute [rw] pre_signed_url
    #   The pre-signed URL target for uploading the input file.
    #   @return [String]
    #
    # @!attribute [rw] imported_items_count
    #   The number of input addresses successfully imported into the address
    #   list.
    #   @return [Integer]
    #
    # @!attribute [rw] failed_items_count
    #   The number of input addresses that failed to be imported into the
    #   address list.
    #   @return [Integer]
    #
    # @!attribute [rw] import_data_format
    #   The format of the input for an import job.
    #   @return [Types::ImportDataFormat]
    #
    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list the import job was created
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the import job was created.
    #   @return [Time]
    #
    # @!attribute [rw] start_timestamp
    #   The timestamp of when the import job was started.
    #   @return [Time]
    #
    # @!attribute [rw] completed_timestamp
    #   The timestamp of when the import job was completed.
    #   @return [Time]
    #
    # @!attribute [rw] error
    #   The reason for failure of an import job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddressListImportJobResponse AWS API Documentation
    #
    class GetAddressListImportJobResponse < Struct.new(
      :job_id,
      :name,
      :status,
      :pre_signed_url,
      :imported_items_count,
      :failed_items_count,
      :import_data_format,
      :address_list_id,
      :created_timestamp,
      :start_timestamp,
      :completed_timestamp,
      :error)
      SENSITIVE = [:pre_signed_url]
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The identifier of an existing address list resource to be retrieved.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddressListRequest AWS API Documentation
    #
    class GetAddressListRequest < Struct.new(
      :address_list_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The identifier of the address list resource.
    #   @return [String]
    #
    # @!attribute [rw] address_list_arn
    #   The Amazon Resource Name (ARN) of the address list resource.
    #   @return [String]
    #
    # @!attribute [rw] address_list_name
    #   A user-friendly name for the address list resource.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The date of when then address list was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The date of when the address list was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetAddressListResponse AWS API Documentation
    #
    class GetAddressListResponse < Struct.new(
      :address_list_id,
      :address_list_arn,
      :address_list_name,
      :created_timestamp,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to retrieve details of a specific archive export job.
    #
    # @!attribute [rw] export_id
    #   The identifier of the export job to get details for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveExportRequest AWS API Documentation
    #
    class GetArchiveExportRequest < Struct.new(
      :export_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing details of the specified archive export job.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive the email export was performed from.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The criteria used to filter emails included in the export.
    #   @return [Types::ArchiveFilters]
    #
    # @!attribute [rw] from_timestamp
    #   The start of the timestamp range the exported emails cover.
    #   @return [Time]
    #
    # @!attribute [rw] to_timestamp
    #   The end of the date range the exported emails cover.
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of email items included in the export.
    #   @return [Integer]
    #
    # @!attribute [rw] export_destination_configuration
    #   Where the exported emails are being delivered.
    #   @return [Types::ExportDestinationConfiguration]
    #
    # @!attribute [rw] status
    #   The current status of the export job.
    #   @return [Types::ExportStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveExportResponse AWS API Documentation
    #
    class GetArchiveExportResponse < Struct.new(
      :archive_id,
      :filters,
      :from_timestamp,
      :to_timestamp,
      :max_results,
      :export_destination_configuration,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to get the textual content of a specific email message
    # stored in an archive.
    #
    # @!attribute [rw] archived_message_id
    #   The unique identifier of the archived email message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveMessageContentRequest AWS API Documentation
    #
    class GetArchiveMessageContentRequest < Struct.new(
      :archived_message_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing the textual content of the requested archived
    # email message.
    #
    # @!attribute [rw] body
    #   The textual body content of the email message.
    #   @return [Types::MessageBody]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveMessageContentResponse AWS API Documentation
    #
    class GetArchiveMessageContentResponse < Struct.new(
      :body)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to get details of a specific email message stored in an
    # archive.
    #
    # @!attribute [rw] archived_message_id
    #   The unique identifier of the archived email message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveMessageRequest AWS API Documentation
    #
    class GetArchiveMessageRequest < Struct.new(
      :archived_message_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing details about the requested archived email
    # message.
    #
    # @!attribute [rw] message_download_link
    #   A pre-signed URL to temporarily download the full message content.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   The metadata about the email.
    #   @return [Types::Metadata]
    #
    # @!attribute [rw] envelope
    #   The SMTP envelope information of the email.
    #   @return [Types::Envelope]
    #
    # @!attribute [rw] thread
    #   The conversation of the message in this archive. This member is
    #   absent when the message has no conversation.
    #   @return [Types::ArchiveMessageThread]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveMessageResponse AWS API Documentation
    #
    class GetArchiveMessageResponse < Struct.new(
      :message_download_link,
      :metadata,
      :envelope,
      :thread)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to retrieve details of an email archive.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveRequest AWS API Documentation
    #
    class GetArchiveRequest < Struct.new(
      :archive_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing details of the requested archive.
    #
    # @!attribute [rw] archive_id
    #   The unique identifier of the archive.
    #   @return [String]
    #
    # @!attribute [rw] archive_name
    #   The unique name assigned to the archive.
    #   @return [String]
    #
    # @!attribute [rw] archive_arn
    #   The Amazon Resource Name (ARN) of the archive.
    #   @return [String]
    #
    # @!attribute [rw] archive_state
    #   The current state of the archive:
    #
    #   * `ACTIVE` – The archive is ready and available for use.
    #
    #   * `PENDING_DELETION` – The archive has been marked for deletion and
    #     will be permanently deleted in 30 days. No further modifications
    #     can be made in this state.
    #   @return [String]
    #
    # @!attribute [rw] retention
    #   The retention period for emails in this archive.
    #   @return [Types::ArchiveRetention]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the archive was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The timestamp of when the archive was modified.
    #   @return [Time]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    #   archive.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveResponse AWS API Documentation
    #
    class GetArchiveResponse < Struct.new(
      :archive_id,
      :archive_name,
      :archive_arn,
      :archive_state,
      :retention,
      :created_timestamp,
      :last_updated_timestamp,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to retrieve details of a specific archive search job.
    #
    # @!attribute [rw] search_id
    #   The identifier of the search job to get details for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveSearchRequest AWS API Documentation
    #
    class GetArchiveSearchRequest < Struct.new(
      :search_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing details of the specified archive search job.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive the email search was performed in.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The criteria used to filter emails included in the search.
    #   @return [Types::ArchiveFilters]
    #
    # @!attribute [rw] from_timestamp
    #   The start timestamp of the range the searched emails cover.
    #   @return [Time]
    #
    # @!attribute [rw] to_timestamp
    #   The end timestamp of the range the searched emails cover.
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of search results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   The current status of the search job.
    #   @return [Types::SearchStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveSearchResponse AWS API Documentation
    #
    class GetArchiveSearchResponse < Struct.new(
      :archive_id,
      :filters,
      :from_timestamp,
      :to_timestamp,
      :max_results,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to retrieve results from a completed archive search job.
    #
    # @!attribute [rw] search_id
    #   The identifier of the completed search job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveSearchResultsRequest AWS API Documentation
    #
    class GetArchiveSearchResultsRequest < Struct.new(
      :search_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing search results from a completed archive
    # search.
    #
    # @!attribute [rw] rows
    #   The list of email result objects matching the search criteria.
    #   @return [Array<Types::Row>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetArchiveSearchResultsResponse AWS API Documentation
    #
    class GetArchiveSearchResultsResponse < Struct.new(
      :rows)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingress_point_id
    #   The identifier of an ingress endpoint.
    #   @return [String]
    #
    # @!attribute [rw] include_trust_store_contents
    #   Whether to include the trust store contents in the response. Use
    #   INCLUDE to retrieve trust store certificate and CRL contents.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetIngressPointRequest AWS API Documentation
    #
    class GetIngressPointRequest < Struct.new(
      :ingress_point_id,
      :include_trust_store_contents)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingress_point_id
    #   The identifier of an ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_name
    #   A user friendly name for the ingress endpoint.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_arn
    #   The Amazon Resource Name (ARN) of the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of ingress endpoint.
    #   @return [String]
    #
    # @!attribute [rw] a_record
    #   The DNS A Record that identifies your ingress endpoint. Configure
    #   your DNS Mail Exchange (MX) record with this value to route emails
    #   to Mail Manager.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_id
    #   The identifier of a rule set resource associated with the ingress
    #   endpoint.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy resource associated with the
    #   ingress endpoint.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_auth_configuration
    #   The authentication configuration of the ingress endpoint resource.
    #   @return [Types::IngressPointAuthConfiguration]
    #
    # @!attribute [rw] network_configuration
    #   The network configuration for the ingress point.
    #   @return [Types::NetworkConfiguration]
    #
    # @!attribute [rw] tls_policy
    #   The selected Transport Layer Security (TLS) policy of the ingress
    #   point.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the ingress endpoint was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The timestamp of when the ingress endpoint was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetIngressPointResponse AWS API Documentation
    #
    class GetIngressPointResponse < Struct.new(
      :ingress_point_id,
      :ingress_point_name,
      :ingress_point_arn,
      :status,
      :type,
      :a_record,
      :rule_set_id,
      :traffic_policy_id,
      :ingress_point_auth_configuration,
      :network_configuration,
      :tls_policy,
      :created_timestamp,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list to retrieve the address
    #   from.
    #   @return [String]
    #
    # @!attribute [rw] address
    #   The address to be retrieved from the address list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetMemberOfAddressListRequest AWS API Documentation
    #
    class GetMemberOfAddressListRequest < Struct.new(
      :address_list_id,
      :address)
      SENSITIVE = [:address]
      include Aws::Structure
    end

    # @!attribute [rw] address
    #   The address retrieved from the address list.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the address was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetMemberOfAddressListResponse AWS API Documentation
    #
    class GetMemberOfAddressListResponse < Struct.new(
      :address,
      :created_timestamp)
      SENSITIVE = [:address]
      include Aws::Structure
    end

    # @!attribute [rw] relay_id
    #   A unique relay identifier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetRelayRequest AWS API Documentation
    #
    class GetRelayRequest < Struct.new(
      :relay_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] relay_id
    #   The unique relay identifier.
    #   @return [String]
    #
    # @!attribute [rw] relay_arn
    #   The Amazon Resource Name (ARN) of the relay.
    #   @return [String]
    #
    # @!attribute [rw] relay_name
    #   The unique name of the relay.
    #   @return [String]
    #
    # @!attribute [rw] server_name
    #   The destination relay server address.
    #   @return [String]
    #
    # @!attribute [rw] server_port
    #   The destination relay server port.
    #   @return [Integer]
    #
    # @!attribute [rw] authentication
    #   The authentication attribute—contains the secret ARN where the
    #   customer relay server credentials are stored.
    #   @return [Types::RelayAuthentication]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the relay was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modified_timestamp
    #   The timestamp of when relay was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetRelayResponse AWS API Documentation
    #
    class GetRelayResponse < Struct.new(
      :relay_id,
      :relay_arn,
      :relay_name,
      :server_name,
      :server_port,
      :authentication,
      :created_timestamp,
      :last_modified_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_set_id
    #   The identifier of an existing rule set to be retrieved.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetRuleSetRequest AWS API Documentation
    #
    class GetRuleSetRequest < Struct.new(
      :rule_set_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_set_id
    #   The identifier of the rule set resource.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_arn
    #   The Amazon Resource Name (ARN) of the rule set resource.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_name
    #   A user-friendly name for the rule set resource.
    #   @return [String]
    #
    # @!attribute [rw] created_date
    #   The date of when then rule set was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modification_date
    #   The date of when the rule set was last modified.
    #   @return [Time]
    #
    # @!attribute [rw] rules
    #   The rules contained in the rule set.
    #   @return [Array<Types::Rule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetRuleSetResponse AWS API Documentation
    #
    class GetRuleSetResponse < Struct.new(
      :rule_set_id,
      :rule_set_arn,
      :rule_set_name,
      :created_date,
      :last_modification_date,
      :rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetTrafficPolicyRequest AWS API Documentation
    #
    class GetTrafficPolicyRequest < Struct.new(
      :traffic_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] traffic_policy_name
    #   A user-friendly name for the traffic policy resource.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy resource.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_arn
    #   The Amazon Resource Name (ARN) of the traffic policy resource.
    #   @return [String]
    #
    # @!attribute [rw] policy_statements
    #   The list of conditions which are in the traffic policy resource.
    #   @return [Array<Types::PolicyStatement>]
    #
    # @!attribute [rw] max_message_size_bytes
    #   The maximum message size in bytes of email which is allowed in by
    #   this traffic policy—anything larger will be blocked.
    #   @return [Integer]
    #
    # @!attribute [rw] default_action
    #   The default action of the traffic policy.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the traffic policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The timestamp of when the traffic policy was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/GetTrafficPolicyResponse AWS API Documentation
    #
    class GetTrafficPolicyResponse < Struct.new(
      :traffic_policy_name,
      :traffic_policy_id,
      :traffic_policy_arn,
      :policy_statements,
      :max_message_size_bytes,
      :default_action,
      :created_timestamp,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The import data format contains the specifications of the input file
    # that would be passed to the address list import job.
    #
    # @!attribute [rw] import_data_type
    #   The type of file that would be passed as an input for the address
    #   list import job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ImportDataFormat AWS API Documentation
    #
    class ImportDataFormat < Struct.new(
      :import_data_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about an import job.
    #
    # @!attribute [rw] job_id
    #   The identifier of the import job.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A user-friendly name for the import job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the import job.
    #   @return [String]
    #
    # @!attribute [rw] pre_signed_url
    #   The pre-signed URL target for uploading the input file.
    #   @return [String]
    #
    # @!attribute [rw] imported_items_count
    #   The number of addresses in the input that were successfully imported
    #   into the address list.
    #   @return [Integer]
    #
    # @!attribute [rw] failed_items_count
    #   The number of addresses in the input that failed to get imported
    #   into address list.
    #   @return [Integer]
    #
    # @!attribute [rw] import_data_format
    #   The format of the input for the import job.
    #   @return [Types::ImportDataFormat]
    #
    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list the import job was created
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the import job was created.
    #   @return [Time]
    #
    # @!attribute [rw] start_timestamp
    #   The timestamp of when the import job was started.
    #   @return [Time]
    #
    # @!attribute [rw] completed_timestamp
    #   The timestamp of when the import job was completed.
    #   @return [Time]
    #
    # @!attribute [rw] error
    #   The reason for failure of an import job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ImportJob AWS API Documentation
    #
    class ImportJob < Struct.new(
      :job_id,
      :name,
      :status,
      :pre_signed_url,
      :imported_items_count,
      :failed_items_count,
      :import_data_format,
      :address_list_id,
      :created_timestamp,
      :start_timestamp,
      :completed_timestamp,
      :error)
      SENSITIVE = [:pre_signed_url]
      include Aws::Structure
    end

    # The Add On ARN and its returned value that is evaluated in a policy
    # statement's conditional expression to either deny or block the
    # incoming email.
    #
    # @!attribute [rw] analyzer
    #   The Amazon Resource Name (ARN) of an Add On.
    #   @return [String]
    #
    # @!attribute [rw] result_field
    #   The returned value from an Add On.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressAnalysis AWS API Documentation
    #
    class IngressAnalysis < Struct.new(
      :analyzer,
      :result_field)
      SENSITIVE = []
      include Aws::Structure
    end

    # The structure for a boolean condition matching on the incoming mail.
    #
    # @!attribute [rw] evaluate
    #   The operand on which to perform a boolean condition operation.
    #   @return [Types::IngressBooleanToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for a boolean condition expression.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressBooleanExpression AWS API Documentation
    #
    class IngressBooleanExpression < Struct.new(
      :evaluate,
      :operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # The union type representing the allowed types of operands for a
    # boolean condition.
    #
    # @note IngressBooleanToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note IngressBooleanToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IngressBooleanToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] analysis
    #   The structure type for a boolean condition stating the Add On ARN
    #   and its returned value.
    #   @return [Types::IngressAnalysis]
    #
    # @!attribute [rw] is_in_address_list
    #   The structure type for a boolean condition that provides the address
    #   lists to evaluate incoming traffic on.
    #   @return [Types::IngressIsInAddressList]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressBooleanToEvaluate AWS API Documentation
    #
    class IngressBooleanToEvaluate < Struct.new(
      :analysis,
      :is_in_address_list,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Analysis < IngressBooleanToEvaluate; end
      class IsInAddressList < IngressBooleanToEvaluate; end
      class Unknown < IngressBooleanToEvaluate; end
    end

    # The structure for an IP based condition matching on the incoming mail.
    #
    # @note IngressIpToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note IngressIpToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IngressIpToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   An enum type representing the allowed attribute types for an IP
    #   condition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressIpToEvaluate AWS API Documentation
    #
    class IngressIpToEvaluate < Struct.new(
      :attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < IngressIpToEvaluate; end
      class Unknown < IngressIpToEvaluate; end
    end

    # The union type representing the allowed types for the left hand side
    # of an IP condition.
    #
    # @!attribute [rw] evaluate
    #   The left hand side argument of an IP condition expression.
    #   @return [Types::IngressIpToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for an IP condition expression.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The right hand side argument of an IP condition expression.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressIpv4Expression AWS API Documentation
    #
    class IngressIpv4Expression < Struct.new(
      :evaluate,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # The union type representing the allowed types for the left hand side
    # of an IPv6 condition.
    #
    # @!attribute [rw] evaluate
    #   The left hand side argument of an IPv6 condition expression.
    #   @return [Types::IngressIpv6ToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for an IPv6 condition expression.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The right hand side argument of an IPv6 condition expression.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressIpv6Expression AWS API Documentation
    #
    class IngressIpv6Expression < Struct.new(
      :evaluate,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # The structure for an IPv6 based condition matching on the incoming
    # mail.
    #
    # @note IngressIpv6ToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note IngressIpv6ToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IngressIpv6ToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   An enum type representing the allowed attribute types for an IPv6
    #   condition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressIpv6ToEvaluate AWS API Documentation
    #
    class IngressIpv6ToEvaluate < Struct.new(
      :attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < IngressIpv6ToEvaluate; end
      class Unknown < IngressIpv6ToEvaluate; end
    end

    # The address lists and the address list attribute value that is
    # evaluated in a policy statement's conditional expression to either
    # deny or block the incoming email.
    #
    # @!attribute [rw] attribute
    #   The email attribute that needs to be evaluated against the address
    #   list.
    #   @return [String]
    #
    # @!attribute [rw] address_lists
    #   The address lists that will be used for evaluation.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressIsInAddressList AWS API Documentation
    #
    class IngressIsInAddressList < Struct.new(
      :attribute,
      :address_lists)
      SENSITIVE = []
      include Aws::Structure
    end

    # The structure of an ingress endpoint resource.
    #
    # @!attribute [rw] ingress_point_name
    #   A user friendly name for the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_id
    #   The identifier of the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] a_record
    #   The DNS A Record that identifies your ingress endpoint. Configure
    #   your DNS Mail Exchange (MX) record with this value to route emails
    #   to Mail Manager.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_id
    #   The identifier of the rule set resource associated with the ingress
    #   endpoint.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy resource associated with the
    #   ingress endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressPoint AWS API Documentation
    #
    class IngressPoint < Struct.new(
      :ingress_point_name,
      :ingress_point_id,
      :status,
      :type,
      :a_record,
      :rule_set_id,
      :traffic_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The authentication configuration for the ingress endpoint resource.
    #
    # @!attribute [rw] ingress_point_password_configuration
    #   The ingress endpoint password configuration for the ingress endpoint
    #   resource.
    #   @return [Types::IngressPointPasswordConfiguration]
    #
    # @!attribute [rw] secret_arn
    #   The ingress endpoint SecretsManager::Secret ARN configuration for
    #   the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] tls_auth_configuration
    #   The mutual TLS authentication configuration for the ingress endpoint
    #   resource.
    #   @return [Types::TlsAuthConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressPointAuthConfiguration AWS API Documentation
    #
    class IngressPointAuthConfiguration < Struct.new(
      :ingress_point_password_configuration,
      :secret_arn,
      :tls_auth_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration of the ingress endpoint resource.
    #
    # @note IngressPointConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] smtp_password
    #   The password of the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] secret_arn
    #   The SecretsManager::Secret ARN of the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] tls_auth_configuration
    #   The mutual TLS authentication configuration of the ingress endpoint
    #   resource.
    #   @return [Types::TlsAuthConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressPointConfiguration AWS API Documentation
    #
    class IngressPointConfiguration < Struct.new(
      :smtp_password,
      :secret_arn,
      :tls_auth_configuration,
      :unknown)
      SENSITIVE = [:smtp_password]
      include Aws::Structure
      include Aws::Structure::Union

      class SmtpPassword < IngressPointConfiguration; end
      class SecretArn < IngressPointConfiguration; end
      class TlsAuthConfiguration < IngressPointConfiguration; end
      class Unknown < IngressPointConfiguration; end
    end

    # The password configuration of the ingress endpoint resource.
    #
    # @!attribute [rw] smtp_password_version
    #   The current password expiry timestamp of the ingress endpoint
    #   resource.
    #   @return [String]
    #
    # @!attribute [rw] previous_smtp_password_version
    #   The previous password version of the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] previous_smtp_password_expiry_timestamp
    #   The previous password expiry timestamp of the ingress endpoint
    #   resource.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressPointPasswordConfiguration AWS API Documentation
    #
    class IngressPointPasswordConfiguration < Struct.new(
      :smtp_password_version,
      :previous_smtp_password_version,
      :previous_smtp_password_expiry_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The structure for a string based condition matching on the incoming
    # mail.
    #
    # @!attribute [rw] evaluate
    #   The left hand side argument of a string condition expression.
    #   @return [Types::IngressStringToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for a string condition expression.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The right hand side argument of a string condition expression.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressStringExpression AWS API Documentation
    #
    class IngressStringExpression < Struct.new(
      :evaluate,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # The union type representing the allowed types for the left hand side
    # of a string condition.
    #
    # @note IngressStringToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note IngressStringToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IngressStringToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The enum type representing the allowed attribute types for a string
    #   condition.
    #   @return [String]
    #
    # @!attribute [rw] analysis
    #   The structure type for a string condition stating the Add On ARN and
    #   its returned value.
    #   @return [Types::IngressAnalysis]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressStringToEvaluate AWS API Documentation
    #
    class IngressStringToEvaluate < Struct.new(
      :attribute,
      :analysis,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < IngressStringToEvaluate; end
      class Analysis < IngressStringToEvaluate; end
      class Unknown < IngressStringToEvaluate; end
    end

    # The structure for a TLS related condition matching on the incoming
    # mail.
    #
    # @!attribute [rw] evaluate
    #   The left hand side argument of a TLS condition expression.
    #   @return [Types::IngressTlsProtocolToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for a TLS condition expression.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The right hand side argument of a TLS condition expression.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressTlsProtocolExpression AWS API Documentation
    #
    class IngressTlsProtocolExpression < Struct.new(
      :evaluate,
      :operator,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The union type representing the allowed types for the left hand side
    # of a TLS condition.
    #
    # @note IngressTlsProtocolToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note IngressTlsProtocolToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IngressTlsProtocolToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The enum type representing the allowed attribute types for the TLS
    #   condition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/IngressTlsProtocolToEvaluate AWS API Documentation
    #
    class IngressTlsProtocolToEvaluate < Struct.new(
      :attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < IngressTlsProtocolToEvaluate; end
      class Unknown < IngressTlsProtocolToEvaluate; end
    end

    # The action to invoke an Amazon Web Services Lambda function for
    # processing the email.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the Amazon
    #   Web Services Lambda function no longer exists.
    #   @return [String]
    #
    # @!attribute [rw] function_arn
    #   The Amazon Resource Name (ARN) of the Lambda function to invoke.
    #   @return [String]
    #
    # @!attribute [rw] invocation_type
    #   The invocation type of the Lambda function. Use EVENT for
    #   asynchronous invocation or REQUEST\_RESPONSE for synchronous
    #   invocation.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to use to invoke the
    #   Lambda function.
    #   @return [String]
    #
    # @!attribute [rw] retry_time_minutes
    #   The maximum time in minutes that the email processing can be retried
    #   if the Lambda invocation fails. The maximum value is 2160 minutes
    #   (36 hours).
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/InvokeLambdaAction AWS API Documentation
    #
    class InvokeLambdaAction < Struct.new(
      :action_failure_policy,
      :function_arn,
      :invocation_type,
      :role_arn,
      :retry_time_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon Web Services Lambda function that generates the reply.
    #
    # @!attribute [rw] function_arn
    #   The Amazon Resource Name (ARN) of the Lambda function to invoke.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/LambdaReplyEngine AWS API Documentation
    #
    class LambdaReplyEngine < Struct.new(
      :function_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of ingress endpoint resources that are returned
    #   per call. You can use NextToken to obtain further ingress endpoints.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddonInstancesRequest AWS API Documentation
    #
    class ListAddonInstancesRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_instances
    #   The list of ingress endpoints.
    #   @return [Array<Types::AddonInstance>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddonInstancesResponse AWS API Documentation
    #
    class ListAddonInstancesResponse < Struct.new(
      :addon_instances,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of ingress endpoint resources that are returned
    #   per call. You can use NextToken to obtain further ingress endpoints.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddonSubscriptionsRequest AWS API Documentation
    #
    class ListAddonSubscriptionsRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addon_subscriptions
    #   The list of ingress endpoints.
    #   @return [Array<Types::AddonSubscription>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddonSubscriptionsResponse AWS API Documentation
    #
    class ListAddonSubscriptionsResponse < Struct.new(
      :addon_subscriptions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list for listing import jobs.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of import jobs that are returned per call. You
    #   can use NextToken to retrieve the next page of jobs.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddressListImportJobsRequest AWS API Documentation
    #
    class ListAddressListImportJobsRequest < Struct.new(
      :address_list_id,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] import_jobs
    #   The list of import jobs.
    #   @return [Array<Types::ImportJob>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddressListImportJobsResponse AWS API Documentation
    #
    class ListAddressListImportJobsResponse < Struct.new(
      :import_jobs,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of address list resources that are returned per
    #   call. You can use NextToken to retrieve the next page of address
    #   lists.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddressListsRequest AWS API Documentation
    #
    class ListAddressListsRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_lists
    #   The list of address lists.
    #   @return [Array<Types::AddressList>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListAddressListsResponse AWS API Documentation
    #
    class ListAddressListsResponse < Struct.new(
      :address_lists,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to list archive export jobs in your account.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of archive export jobs that are returned per
    #   call. You can use NextToken to obtain further pages of archives.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListArchiveExportsRequest AWS API Documentation
    #
    class ListArchiveExportsRequest < Struct.new(
      :archive_id,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing a list of archive export jobs and their
    # statuses.
    #
    # @!attribute [rw] exports
    #   The list of export job identifiers and statuses.
    #   @return [Array<Types::ExportSummary>]
    #
    # @!attribute [rw] next_token
    #   If present, use to retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListArchiveExportsResponse AWS API Documentation
    #
    class ListArchiveExportsResponse < Struct.new(
      :exports,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to list archive search jobs in your account.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of archive search jobs that are returned per
    #   call. You can use NextToken to obtain further pages of archives.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListArchiveSearchesRequest AWS API Documentation
    #
    class ListArchiveSearchesRequest < Struct.new(
      :archive_id,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing a list of archive search jobs and their
    # statuses.
    #
    # @!attribute [rw] searches
    #   The list of search job identifiers and statuses.
    #   @return [Array<Types::SearchSummary>]
    #
    # @!attribute [rw] next_token
    #   If present, use to retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListArchiveSearchesResponse AWS API Documentation
    #
    class ListArchiveSearchesResponse < Struct.new(
      :searches,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to list email archives in your account.
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of archives that are returned per call. You can
    #   use NextToken to obtain further pages of archives.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListArchivesRequest AWS API Documentation
    #
    class ListArchivesRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing a list of your email archives.
    #
    # @!attribute [rw] archives
    #   The list of archive details.
    #   @return [Array<Types::Archive>]
    #
    # @!attribute [rw] next_token
    #   If present, use to retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListArchivesResponse AWS API Documentation
    #
    class ListArchivesResponse < Struct.new(
      :archives,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] page_size
    #   The maximum number of ingress endpoint resources that are returned
    #   per call. You can use NextToken to obtain further ingress endpoints.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListIngressPointsRequest AWS API Documentation
    #
    class ListIngressPointsRequest < Struct.new(
      :page_size,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ingress_points
    #   The list of ingress endpoints.
    #   @return [Array<Types::IngressPoint>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListIngressPointsResponse AWS API Documentation
    #
    class ListIngressPointsResponse < Struct.new(
      :ingress_points,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list to list the addresses
    #   from.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Filter to be used to limit the results.
    #   @return [Types::AddressFilter]
    #
    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of address list members that are returned per
    #   call. You can use NextToken to retrieve the next page of members.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListMembersOfAddressListRequest AWS API Documentation
    #
    class ListMembersOfAddressListRequest < Struct.new(
      :address_list_id,
      :filter,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] addresses
    #   The list of addresses.
    #   @return [Array<Types::SavedAddress>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListMembersOfAddressListResponse AWS API Documentation
    #
    class ListMembersOfAddressListResponse < Struct.new(
      :addresses,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] page_size
    #   The number of relays to be returned in one request.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListRelaysRequest AWS API Documentation
    #
    class ListRelaysRequest < Struct.new(
      :page_size,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] relays
    #   The list of returned relays.
    #   @return [Array<Types::Relay>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListRelaysResponse AWS API Documentation
    #
    class ListRelaysResponse < Struct.new(
      :relays,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filter
    #   The filters to apply to the list. Each key is a filter name and each
    #   value is a filter value. The only supported key is
    #   `CONTAINS_ACTION_TYPE`. For example, the key `CONTAINS_ACTION_TYPE`
    #   with the value `REPLY` returns only the rule sets that contain at
    #   least one Reply action.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of rule set resources that are returned per call.
    #   You can use NextToken to obtain further rule sets.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListRuleSetsRequest AWS API Documentation
    #
    class ListRuleSetsRequest < Struct.new(
      :filter,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_sets
    #   The list of rule sets.
    #   @return [Array<Types::RuleSet>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListRuleSetsResponse AWS API Documentation
    #
    class ListRuleSetsResponse < Struct.new(
      :rule_sets,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to retrieve tags
    #   from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] page_size
    #   The maximum number of traffic policy resources that are returned per
    #   call. You can use NextToken to obtain further traffic policies.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If you received a pagination token from a previous call to this API,
    #   you can provide it here to continue paginating through the next page
    #   of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListTrafficPoliciesRequest AWS API Documentation
    #
    class ListTrafficPoliciesRequest < Struct.new(
      :page_size,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] traffic_policies
    #   The list of traffic policies.
    #   @return [Array<Types::TrafficPolicy>]
    #
    # @!attribute [rw] next_token
    #   If NextToken is returned, there are more results available. The
    #   value of NextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ListTrafficPoliciesResponse AWS API Documentation
    #
    class ListTrafficPoliciesResponse < Struct.new(
      :traffic_policies,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The textual body content of an email message.
    #
    # @!attribute [rw] text
    #   The plain text body content of the message.
    #   @return [String]
    #
    # @!attribute [rw] html
    #   The HTML body content of the message.
    #   @return [String]
    #
    # @!attribute [rw] message_malformed
    #   A flag indicating if the email was malformed.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/MessageBody AWS API Documentation
    #
    class MessageBody < Struct.new(
      :text,
      :html,
      :message_malformed)
      SENSITIVE = []
      include Aws::Structure
    end

    # The metadata about the email.
    #
    # @!attribute [rw] timestamp
    #   The timestamp of when the email was received.
    #   @return [Time]
    #
    # @!attribute [rw] ingress_point_id
    #   The ID of the ingress endpoint through which the email was received.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_id
    #   The ID of the traffic policy that was in effect when the email was
    #   received.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_id
    #   The ID of the rule set that processed the email.
    #   @return [String]
    #
    # @!attribute [rw] sender_hostname
    #   The name of the host from which the email was received.
    #   @return [String]
    #
    # @!attribute [rw] sender_ip_address
    #   The IP address of the host from which the email was received.
    #   @return [String]
    #
    # @!attribute [rw] tls_cipher_suite
    #   The TLS cipher suite used to communicate with the host from which
    #   the email was received.
    #   @return [String]
    #
    # @!attribute [rw] tls_protocol
    #   The TLS protocol used to communicate with the host from which the
    #   email was received.
    #   @return [String]
    #
    # @!attribute [rw] sending_method
    #   The name of the API call used when sent through a configuration set
    #   with archiving enabled.
    #   @return [String]
    #
    # @!attribute [rw] source_identity
    #   The identity name used to authorize the sending action when sent
    #   through a configuration set with archiving enabled.
    #   @return [String]
    #
    # @!attribute [rw] sending_pool
    #   The name of the dedicated IP pool used when sent through a
    #   configuration set with archiving enabled.
    #   @return [String]
    #
    # @!attribute [rw] configuration_set
    #   The name of the configuration set used when sent through a
    #   configuration set with archiving enabled.
    #   @return [String]
    #
    # @!attribute [rw] source_arn
    #   Specifies the archived email source, identified by either a Rule
    #   Set's ARN with an Archive action, or a Configuration Set's Archive
    #   ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Metadata AWS API Documentation
    #
    class Metadata < Struct.new(
      :timestamp,
      :ingress_point_id,
      :traffic_policy_id,
      :rule_set_id,
      :sender_hostname,
      :sender_ip_address,
      :tls_cipher_suite,
      :tls_protocol,
      :sending_method,
      :source_identity,
      :sending_pool,
      :configuration_set,
      :source_arn)
      SENSITIVE = [:sender_ip_address]
      include Aws::Structure
    end

    # The network type (IPv4-only, Dual-Stack, PrivateLink) of the ingress
    # endpoint resource.
    #
    # @note NetworkConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note NetworkConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of NetworkConfiguration corresponding to the set member.
    #
    # @!attribute [rw] public_network_configuration
    #   Specifies the network configuration for the public ingress point.
    #   @return [Types::PublicNetworkConfiguration]
    #
    # @!attribute [rw] private_network_configuration
    #   Specifies the network configuration for the private ingress point.
    #   @return [Types::PrivateNetworkConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/NetworkConfiguration AWS API Documentation
    #
    class NetworkConfiguration < Struct.new(
      :public_network_configuration,
      :private_network_configuration,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PublicNetworkConfiguration < NetworkConfiguration; end
      class PrivateNetworkConfiguration < NetworkConfiguration; end
      class Unknown < NetworkConfiguration; end
    end

    # Explicitly indicate that the relay destination server does not require
    # SMTP credential authentication.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/NoAuthentication AWS API Documentation
    #
    class NoAuthentication < Aws::EmptyStructure; end

    # The email traffic filtering conditions which are contained in a
    # traffic policy resource.
    #
    # @note PolicyCondition is a union - when making an API calls you must set exactly one of the members.
    #
    # @note PolicyCondition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of PolicyCondition corresponding to the set member.
    #
    # @!attribute [rw] string_expression
    #   This represents a string based condition matching on the incoming
    #   mail. It performs the string operation configured in 'Operator'
    #   and evaluates the 'Protocol' object against the 'Value'.
    #   @return [Types::IngressStringExpression]
    #
    # @!attribute [rw] ip_expression
    #   This represents an IP based condition matching on the incoming mail.
    #   It performs the operation configured in 'Operator' and evaluates
    #   the 'Protocol' object against the 'Value'.
    #   @return [Types::IngressIpv4Expression]
    #
    # @!attribute [rw] ipv_6_expression
    #   This represents an IPv6 based condition matching on the incoming
    #   mail. It performs the operation configured in 'Operator' and
    #   evaluates the 'Protocol' object against the 'Value'.
    #   @return [Types::IngressIpv6Expression]
    #
    # @!attribute [rw] tls_expression
    #   This represents a TLS based condition matching on the incoming mail.
    #   It performs the operation configured in 'Operator' and evaluates
    #   the 'Protocol' object against the 'Value'.
    #   @return [Types::IngressTlsProtocolExpression]
    #
    # @!attribute [rw] boolean_expression
    #   This represents a boolean type condition matching on the incoming
    #   mail. It performs the boolean operation configured in 'Operator'
    #   and evaluates the 'Protocol' object against the 'Value'.
    #   @return [Types::IngressBooleanExpression]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/PolicyCondition AWS API Documentation
    #
    class PolicyCondition < Struct.new(
      :string_expression,
      :ip_expression,
      :ipv_6_expression,
      :tls_expression,
      :boolean_expression,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringExpression < PolicyCondition; end
      class IpExpression < PolicyCondition; end
      class Ipv6Expression < PolicyCondition; end
      class TlsExpression < PolicyCondition; end
      class BooleanExpression < PolicyCondition; end
      class Unknown < PolicyCondition; end
    end

    # The structure containing traffic policy conditions and actions.
    #
    # @!attribute [rw] conditions
    #   The list of conditions to apply to incoming messages for filtering
    #   email traffic.
    #   @return [Array<Types::PolicyCondition>]
    #
    # @!attribute [rw] action
    #   The action that informs a traffic policy resource to either allow or
    #   block the email if it matches a condition in the policy statement.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/PolicyStatement AWS API Documentation
    #
    class PolicyStatement < Struct.new(
      :conditions,
      :action)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the network configuration for the private ingress point.
    #
    # @!attribute [rw] vpc_endpoint_id
    #   The identifier of the VPC endpoint to associate with this private
    #   ingress point.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/PrivateNetworkConfiguration AWS API Documentation
    #
    class PrivateNetworkConfiguration < Struct.new(
      :vpc_endpoint_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the network configuration for the public ingress point.
    #
    # @!attribute [rw] ip_type
    #   The IP address type for the public ingress point. Valid values are
    #   IPV4 and DUAL\_STACK.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/PublicNetworkConfiguration AWS API Documentation
    #
    class PublicNetworkConfiguration < Struct.new(
      :ip_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address_list_id
    #   The unique identifier of the address list where the address should
    #   be added.
    #   @return [String]
    #
    # @!attribute [rw] address
    #   The address to be added to the address list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RegisterMemberToAddressListRequest AWS API Documentation
    #
    class RegisterMemberToAddressListRequest < Struct.new(
      :address_list_id,
      :address)
      SENSITIVE = [:address]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RegisterMemberToAddressListResponse AWS API Documentation
    #
    class RegisterMemberToAddressListResponse < Aws::EmptyStructure; end

    # The relay resource that can be used as a rule to relay receiving
    # emails to the destination relay server.
    #
    # @!attribute [rw] relay_id
    #   The unique relay identifier.
    #   @return [String]
    #
    # @!attribute [rw] relay_name
    #   The unique relay name.
    #   @return [String]
    #
    # @!attribute [rw] last_modified_timestamp
    #   The timestamp of when the relay was last modified.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Relay AWS API Documentation
    #
    class Relay < Struct.new(
      :relay_id,
      :relay_name,
      :last_modified_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action relays the email via SMTP to another specific SMTP server.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the
    #   specified relay has been deleted.
    #   @return [String]
    #
    # @!attribute [rw] relay
    #   The identifier of the relay resource to be used when relaying an
    #   email.
    #   @return [String]
    #
    # @!attribute [rw] mail_from
    #   This action specifies whether to preserve or replace original mail
    #   from address while relaying received emails to a destination server.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RelayAction AWS API Documentation
    #
    class RelayAction < Struct.new(
      :action_failure_policy,
      :relay,
      :mail_from)
      SENSITIVE = []
      include Aws::Structure
    end

    # Authentication for the relay destination server—specify the secretARN
    # where the SMTP credentials are stored, or specify an empty
    # NoAuthentication structure if the relay destination server does not
    # require SMTP credential authentication.
    #
    # @note RelayAuthentication is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RelayAuthentication is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RelayAuthentication corresponding to the set member.
    #
    # @!attribute [rw] secret_arn
    #   The ARN of the secret created in secrets manager where the relay
    #   server's SMTP credentials are stored.
    #   @return [String]
    #
    # @!attribute [rw] no_authentication
    #   Keep an empty structure if the relay destination server does not
    #   require SMTP credential authentication.
    #   @return [Types::NoAuthentication]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RelayAuthentication AWS API Documentation
    #
    class RelayAuthentication < Struct.new(
      :secret_arn,
      :no_authentication,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class SecretArn < RelayAuthentication; end
      class NoAuthentication < RelayAuthentication; end
      class Unknown < RelayAuthentication; end
    end

    # This action replaces the email envelope recipients with the given list
    # of recipients. If the condition of this action applies only to a
    # subset of recipients, only those recipients are replaced with the
    # recipients specified in the action. The message contents and headers
    # are unaffected by this action, only the envelope recipients are
    # updated.
    #
    # @!attribute [rw] replace_with
    #   This action specifies the replacement recipient email addresses to
    #   insert.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ReplaceRecipientAction AWS API Documentation
    #
    class ReplaceRecipientAction < Struct.new(
      :replace_with)
      SENSITIVE = [:replace_with]
      include Aws::Structure
    end

    # The action to reply to the sender of the email. When executed, this
    # action sends the email to the engine that you specify. The engine
    # generates the reply, or tells the action not to send a reply. The
    # action sends the reply with Amazon SES.
    #
    # The action does not send a reply if the sender of the email is not
    # authenticated, or if the email is an automatic message, such as a bulk
    # or auto-submitted email.
    #
    # A rule can have one Reply action. A rule set can have up to 10 Reply
    # actions.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the engine
    #   no longer exists.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to use to invoke the
    #   engine and to send the reply.
    #   @return [String]
    #
    # @!attribute [rw] engine
    #   The engine that generates the reply.
    #   @return [Types::ReplyEngine]
    #
    # @!attribute [rw] from_email_address
    #   The email address that the reply is sent from. You can include a
    #   display name. For example, `Example Support <support@example.com>`.
    #   The value can have a maximum of 998 characters and cannot contain
    #   carriage returns or line feeds.
    #   @return [String]
    #
    # @!attribute [rw] retry_time_minutes
    #   The maximum time in minutes that the email processing can be retried
    #   if the reply fails. The maximum value is 2160 minutes (36 hours).
    #   @return [Integer]
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the Amazon SES configuration set to use when sending the
    #   reply.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ReplyAction AWS API Documentation
    #
    class ReplyAction < Struct.new(
      :action_failure_policy,
      :role_arn,
      :engine,
      :from_email_address,
      :retry_time_minutes,
      :configuration_set_name)
      SENSITIVE = [:from_email_address]
      include Aws::Structure
    end

    # The engine that generates the reply. You must specify exactly one
    # member.
    #
    # @note ReplyEngine is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ReplyEngine is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ReplyEngine corresponding to the set member.
    #
    # @!attribute [rw] lambda
    #   An Amazon Web Services Lambda function that generates the reply.
    #   @return [Types::LambdaReplyEngine]
    #
    # @!attribute [rw] agent_core_runtime
    #   An Amazon Bedrock AgentCore Runtime that generates the reply.
    #   @return [Types::AgentCoreRuntimeReplyEngine]
    #
    # @!attribute [rw] agent_core_harness
    #   An Amazon Bedrock AgentCore harness that generates the reply.
    #   @return [Types::AgentCoreHarnessReplyEngine]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ReplyEngine AWS API Documentation
    #
    class ReplyEngine < Struct.new(
      :lambda,
      :agent_core_runtime,
      :agent_core_harness,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Lambda < ReplyEngine; end
      class AgentCoreRuntime < ReplyEngine; end
      class AgentCoreHarness < ReplyEngine; end
      class Unknown < ReplyEngine; end
    end

    # Occurs when a requested resource is not found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A result row containing metadata for an archived email message.
    #
    # @!attribute [rw] archived_message_id
    #   The unique identifier of the archived message.
    #   @return [String]
    #
    # @!attribute [rw] received_timestamp
    #   The timestamp of when the email was received.
    #   @return [Time]
    #
    # @!attribute [rw] date
    #   The date the email was sent.
    #   @return [String]
    #
    # @!attribute [rw] to
    #   The email addresses in the To header.
    #   @return [String]
    #
    # @!attribute [rw] from
    #   The email address of the sender.
    #   @return [String]
    #
    # @!attribute [rw] cc
    #   The email addresses in the CC header.
    #   @return [String]
    #
    # @!attribute [rw] subject
    #   The subject header value of the email.
    #   @return [String]
    #
    # @!attribute [rw] message_id
    #   The unique message ID of the email.
    #   @return [String]
    #
    # @!attribute [rw] has_attachments
    #   A flag indicating if the email has attachments.
    #   @return [Boolean]
    #
    # @!attribute [rw] received_headers
    #   The received headers from the email delivery path.
    #   @return [Array<String>]
    #
    # @!attribute [rw] in_reply_to
    #   The email message ID this is a reply to.
    #   @return [String]
    #
    # @!attribute [rw] reply_to
    #   The email addresses in the Reply-To header. The list has at most 100
    #   entries.
    #   @return [Array<String>]
    #
    # @!attribute [rw] references
    #   The message IDs in the References header. The list has at most 100
    #   entries.
    #   @return [Array<String>]
    #
    # @!attribute [rw] x_mailer
    #   The user agent that sent the email.
    #   @return [String]
    #
    # @!attribute [rw] x_original_mailer
    #   The original user agent that sent the email.
    #   @return [String]
    #
    # @!attribute [rw] x_priority
    #   The priority level of the email.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_id
    #   The ID of the ingress endpoint through which the email was received.
    #   @return [String]
    #
    # @!attribute [rw] sender_hostname
    #   The name of the host from which the email was received.
    #   @return [String]
    #
    # @!attribute [rw] sender_ip_address
    #   * Mail archived with Mail Manager: The IP address of the client that
    #     connects to the ingress endpoint.
    #
    #   * Mail sent through a configuration set with the archiving option
    #     enabled: The IP address of the client that makes the SendEmail API
    #     call.
    #   @return [String]
    #
    # @!attribute [rw] envelope
    #   The SMTP envelope information of the email.
    #   @return [Types::Envelope]
    #
    # @!attribute [rw] source_arn
    #   Specifies the archived email source, identified by either a Rule
    #   Set's ARN with an Archive action, or a Configuration Set's Archive
    #   ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Row AWS API Documentation
    #
    class Row < Struct.new(
      :archived_message_id,
      :received_timestamp,
      :date,
      :to,
      :from,
      :cc,
      :subject,
      :message_id,
      :has_attachments,
      :received_headers,
      :in_reply_to,
      :reply_to,
      :references,
      :x_mailer,
      :x_original_mailer,
      :x_priority,
      :ingress_point_id,
      :sender_hostname,
      :sender_ip_address,
      :envelope,
      :source_arn)
      SENSITIVE = [:sender_ip_address]
      include Aws::Structure
    end

    # A rule contains conditions, "unless conditions" and actions. For
    # each envelope recipient of an email, if all conditions match and none
    # of the "unless conditions" match, then all of the actions are
    # executed sequentially. Conditions on `TO` or `CC` check the message
    # headers, which are the same for every recipient; use `RECIPIENT` to
    # evaluate each recipient separately. If no conditions are provided, the
    # rule always applies and the actions are implicitly executed. If only
    # "unless conditions" are provided, the rule applies if the email does
    # not match the evaluation of the "unless conditions".
    #
    # @!attribute [rw] name
    #   The user-friendly name of the rule.
    #   @return [String]
    #
    # @!attribute [rw] conditions
    #   The conditions of this rule. All conditions must match the email for
    #   the actions to be executed. An empty list of conditions means that
    #   all emails match, but are still subject to any "unless conditions"
    #   @return [Array<Types::RuleCondition>]
    #
    # @!attribute [rw] unless
    #   The "unless conditions" of this rule. None of the conditions can
    #   match the email for the actions to be executed. If any of these
    #   conditions do match the email, then the actions are not executed.
    #   @return [Array<Types::RuleCondition>]
    #
    # @!attribute [rw] actions
    #   The list of actions to execute when the conditions match the
    #   incoming email, and none of the "unless conditions" match.
    #   @return [Array<Types::RuleAction>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Rule AWS API Documentation
    #
    class Rule < Struct.new(
      :name,
      :conditions,
      :unless,
      :actions)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action for a rule to take. Only one of the contained actions can
    # be set.
    #
    # @note RuleAction is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleAction is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleAction corresponding to the set member.
    #
    # @!attribute [rw] drop
    #   This action terminates the evaluation of rules in the rule set.
    #   @return [Types::DropAction]
    #
    # @!attribute [rw] relay
    #   This action relays the email to another SMTP server.
    #   @return [Types::RelayAction]
    #
    # @!attribute [rw] archive
    #   This action archives the email. This can be used to deliver an email
    #   to an archive.
    #   @return [Types::ArchiveAction]
    #
    # @!attribute [rw] write_to_s3
    #   This action writes the MIME content of the email to an S3 bucket.
    #   @return [Types::S3Action]
    #
    # @!attribute [rw] send
    #   This action sends the email to the internet.
    #   @return [Types::SendAction]
    #
    # @!attribute [rw] add_header
    #   This action adds a header. This can be used to add arbitrary email
    #   headers.
    #   @return [Types::AddHeaderAction]
    #
    # @!attribute [rw] replace_recipient
    #   The action replaces certain or all recipients with a different set
    #   of recipients.
    #   @return [Types::ReplaceRecipientAction]
    #
    # @!attribute [rw] deliver_to_mailbox
    #   This action delivers an email to a WorkMail mailbox.
    #   @return [Types::DeliverToMailboxAction]
    #
    # @!attribute [rw] deliver_to_q_business
    #   This action delivers an email to an Amazon Q Business application
    #   for ingestion into its knowledge base.
    #   @return [Types::DeliverToQBusinessAction]
    #
    # @!attribute [rw] publish_to_sns
    #   This action publishes the email content to an Amazon SNS topic.
    #   @return [Types::SnsAction]
    #
    # @!attribute [rw] bounce
    #   This action sends a bounce response for the email.
    #   @return [Types::BounceAction]
    #
    # @!attribute [rw] invoke_lambda
    #   This action invokes an Amazon Web Services Lambda function to
    #   process the email.
    #   @return [Types::InvokeLambdaAction]
    #
    # @!attribute [rw] reply
    #   This action sends a reply to the sender of the email. An engine that
    #   you specify generates the reply. The engine is an Amazon Web
    #   Services Lambda function or an Amazon Bedrock AgentCore Runtime.
    #   @return [Types::ReplyAction]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleAction AWS API Documentation
    #
    class RuleAction < Struct.new(
      :drop,
      :relay,
      :archive,
      :write_to_s3,
      :send,
      :add_header,
      :replace_recipient,
      :deliver_to_mailbox,
      :deliver_to_q_business,
      :publish_to_sns,
      :bounce,
      :invoke_lambda,
      :reply,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Drop < RuleAction; end
      class Relay < RuleAction; end
      class Archive < RuleAction; end
      class WriteToS3 < RuleAction; end
      class Send < RuleAction; end
      class AddHeader < RuleAction; end
      class ReplaceRecipient < RuleAction; end
      class DeliverToMailbox < RuleAction; end
      class DeliverToQBusiness < RuleAction; end
      class PublishToSns < RuleAction; end
      class Bounce < RuleAction; end
      class InvokeLambda < RuleAction; end
      class Reply < RuleAction; end
      class Unknown < RuleAction; end
    end

    # A boolean expression to be used in a rule condition.
    #
    # @!attribute [rw] evaluate
    #   The operand on which to perform a boolean condition operation.
    #   @return [Types::RuleBooleanToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for a boolean condition expression.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleBooleanExpression AWS API Documentation
    #
    class RuleBooleanExpression < Struct.new(
      :evaluate,
      :operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # The union type representing the allowed types of operands for a
    # boolean condition.
    #
    # @note RuleBooleanToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleBooleanToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleBooleanToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The boolean type representing the allowed attribute types for an
    #   email.
    #   @return [String]
    #
    # @!attribute [rw] analysis
    #   The Add On ARN and its returned value to evaluate in a boolean
    #   condition expression.
    #   @return [Types::Analysis]
    #
    # @!attribute [rw] is_in_address_list
    #   The structure representing the address lists and address list
    #   attribute that will be used in evaluation of boolean expression.
    #   @return [Types::RuleIsInAddressList]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleBooleanToEvaluate AWS API Documentation
    #
    class RuleBooleanToEvaluate < Struct.new(
      :attribute,
      :analysis,
      :is_in_address_list,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < RuleBooleanToEvaluate; end
      class Analysis < RuleBooleanToEvaluate; end
      class IsInAddressList < RuleBooleanToEvaluate; end
      class Unknown < RuleBooleanToEvaluate; end
    end

    # The conditional expression used to evaluate an email for determining
    # if a rule action should be taken.
    #
    # @note RuleCondition is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleCondition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleCondition corresponding to the set member.
    #
    # @!attribute [rw] boolean_expression
    #   The condition applies to a boolean expression passed in this field.
    #   @return [Types::RuleBooleanExpression]
    #
    # @!attribute [rw] string_expression
    #   The condition applies to a string expression passed in this field.
    #   @return [Types::RuleStringExpression]
    #
    # @!attribute [rw] number_expression
    #   The condition applies to a number expression passed in this field.
    #   @return [Types::RuleNumberExpression]
    #
    # @!attribute [rw] ip_expression
    #   The condition applies to an IP address expression passed in this
    #   field.
    #   @return [Types::RuleIpExpression]
    #
    # @!attribute [rw] verdict_expression
    #   The condition applies to a verdict expression passed in this field.
    #   @return [Types::RuleVerdictExpression]
    #
    # @!attribute [rw] dmarc_expression
    #   The condition applies to a DMARC policy expression passed in this
    #   field.
    #   @return [Types::RuleDmarcExpression]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleCondition AWS API Documentation
    #
    class RuleCondition < Struct.new(
      :boolean_expression,
      :string_expression,
      :number_expression,
      :ip_expression,
      :verdict_expression,
      :dmarc_expression,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class BooleanExpression < RuleCondition; end
      class StringExpression < RuleCondition; end
      class NumberExpression < RuleCondition; end
      class IpExpression < RuleCondition; end
      class VerdictExpression < RuleCondition; end
      class DmarcExpression < RuleCondition; end
      class Unknown < RuleCondition; end
    end

    # A DMARC policy expression. The condition matches if the given DMARC
    # policy matches that of the incoming email.
    #
    # @!attribute [rw] operator
    #   The operator to apply to the DMARC policy of the incoming email.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to use for the given DMARC policy operator. For the
    #   operator EQUALS, if multiple values are given, they are evaluated as
    #   an OR. That is, if any of the given values match, the condition is
    #   deemed to match. For the operator NOT\_EQUALS, if multiple values
    #   are given, they are evaluated as an AND. That is, only if the
    #   email's DMARC policy is not equal to any of the given values, then
    #   the condition is deemed to match.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleDmarcExpression AWS API Documentation
    #
    class RuleDmarcExpression < Struct.new(
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # An IP address expression matching certain IP addresses within a given
    # range of IP addresses.
    #
    # @!attribute [rw] evaluate
    #   The IP address to evaluate in this condition.
    #   @return [Types::RuleIpToEvaluate]
    #
    # @!attribute [rw] operator
    #   The operator to evaluate the IP address.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The IP CIDR blocks in format "x.y.z.w/n" (eg 10.0.0.0/8) to match
    #   with the email's IP address. For the operator CIDR\_MATCHES, if
    #   multiple values are given, they are evaluated as an OR. That is, if
    #   the IP address is contained within any of the given CIDR ranges, the
    #   condition is deemed to match. For NOT\_CIDR\_MATCHES, if multiple
    #   CIDR ranges are given, the condition is deemed to match if the IP
    #   address is not contained in any of the given CIDR ranges.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleIpExpression AWS API Documentation
    #
    class RuleIpExpression < Struct.new(
      :evaluate,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # The IP address to evaluate for this condition.
    #
    # @note RuleIpToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleIpToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleIpToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The attribute of the email to evaluate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleIpToEvaluate AWS API Documentation
    #
    class RuleIpToEvaluate < Struct.new(
      :attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < RuleIpToEvaluate; end
      class Unknown < RuleIpToEvaluate; end
    end

    # The structure type for a boolean condition that provides the address
    # lists and address list attribute to evaluate.
    #
    # @!attribute [rw] attribute
    #   The email attribute that needs to be evaluated against the address
    #   list. `RECIPIENT` checks each envelope recipient separately. `TO`
    #   and `CC` check the message headers, which are the same for every
    #   recipient, so the condition is true for all recipients if any header
    #   address is on the address list.
    #   @return [String]
    #
    # @!attribute [rw] address_lists
    #   The address lists that will be used for evaluation.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleIsInAddressList AWS API Documentation
    #
    class RuleIsInAddressList < Struct.new(
      :attribute,
      :address_lists)
      SENSITIVE = []
      include Aws::Structure
    end

    # A number expression to match numeric conditions with integers from the
    # incoming email.
    #
    # @!attribute [rw] evaluate
    #   The number to evaluate in a numeric condition expression.
    #   @return [Types::RuleNumberToEvaluate]
    #
    # @!attribute [rw] operator
    #   The operator for a numeric condition expression.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value to evaluate in a numeric condition expression.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleNumberExpression AWS API Documentation
    #
    class RuleNumberExpression < Struct.new(
      :evaluate,
      :operator,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The number to evaluate in a numeric condition expression.
    #
    # @note RuleNumberToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleNumberToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleNumberToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   An email attribute that is used as the number to evaluate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleNumberToEvaluate AWS API Documentation
    #
    class RuleNumberToEvaluate < Struct.new(
      :attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < RuleNumberToEvaluate; end
      class Unknown < RuleNumberToEvaluate; end
    end

    # A rule set contains a list of rules that are evaluated in order. Each
    # rule is evaluated sequentially for each email.
    #
    # @!attribute [rw] rule_set_id
    #   The identifier of the rule set.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_name
    #   A user-friendly name for the rule set.
    #   @return [String]
    #
    # @!attribute [rw] last_modification_date
    #   The last modification date of the rule set.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleSet AWS API Documentation
    #
    class RuleSet < Struct.new(
      :rule_set_id,
      :rule_set_name,
      :last_modification_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # A string expression is evaluated against strings or substrings of the
    # email.
    #
    # @!attribute [rw] evaluate
    #   The string to evaluate in a string condition expression.
    #   @return [Types::RuleStringToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for a string condition expression.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The string(s) to be evaluated in a string condition expression. For
    #   all operators, except for NOT\_EQUALS, if multiple values are given,
    #   the values are processed as an OR. That is, if any of the values
    #   match the email's string using the given operator, the condition is
    #   deemed to match. However, for NOT\_EQUALS, the condition is only
    #   deemed to match if none of the given strings match the email's
    #   string.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleStringExpression AWS API Documentation
    #
    class RuleStringExpression < Struct.new(
      :evaluate,
      :operator,
      :values)
      SENSITIVE = [:values]
      include Aws::Structure
    end

    # The string to evaluate in a string condition expression.
    #
    # @note RuleStringToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleStringToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleStringToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The email attribute to evaluate in a string condition expression.
    #   @return [String]
    #
    # @!attribute [rw] mime_header_attribute
    #   The email MIME X-Header attribute to evaluate in a string condition
    #   expression.
    #   @return [String]
    #
    # @!attribute [rw] analysis
    #   The Add On ARN and its returned value to evaluate in a string
    #   condition expression.
    #   @return [Types::Analysis]
    #
    # @!attribute [rw] client_certificate_attribute
    #   The client certificate attribute to evaluate in a string condition
    #   expression.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleStringToEvaluate AWS API Documentation
    #
    class RuleStringToEvaluate < Struct.new(
      :attribute,
      :mime_header_attribute,
      :analysis,
      :client_certificate_attribute,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < RuleStringToEvaluate; end
      class MimeHeaderAttribute < RuleStringToEvaluate; end
      class Analysis < RuleStringToEvaluate; end
      class ClientCertificateAttribute < RuleStringToEvaluate; end
      class Unknown < RuleStringToEvaluate; end
    end

    # A verdict expression is evaluated against verdicts of the email.
    #
    # @!attribute [rw] evaluate
    #   The verdict to evaluate in a verdict condition expression.
    #   @return [Types::RuleVerdictToEvaluate]
    #
    # @!attribute [rw] operator
    #   The matching operator for a verdict condition expression.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match with the email's verdict using the given
    #   operator. For the EQUALS operator, if multiple values are given, the
    #   condition is deemed to match if any of the given verdicts match that
    #   of the email. For the NOT\_EQUALS operator, if multiple values are
    #   given, the condition is deemed to match of none of the given
    #   verdicts match the verdict of the email.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleVerdictExpression AWS API Documentation
    #
    class RuleVerdictExpression < Struct.new(
      :evaluate,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # The verdict to evaluate in a verdict condition expression.
    #
    # @note RuleVerdictToEvaluate is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleVerdictToEvaluate is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleVerdictToEvaluate corresponding to the set member.
    #
    # @!attribute [rw] attribute
    #   The email verdict attribute to evaluate in a string verdict
    #   expression.
    #   @return [String]
    #
    # @!attribute [rw] analysis
    #   The Add On ARN and its returned value to evaluate in a verdict
    #   condition expression.
    #   @return [Types::Analysis]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/RuleVerdictToEvaluate AWS API Documentation
    #
    class RuleVerdictToEvaluate < Struct.new(
      :attribute,
      :analysis,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Attribute < RuleVerdictToEvaluate; end
      class Analysis < RuleVerdictToEvaluate; end
      class Unknown < RuleVerdictToEvaluate; end
    end

    # Writes the MIME content of the email to an S3 bucket.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the
    #   specified the bucket has been deleted.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM Role to use while writing
    #   to S3. This role must have access to the s3:PutObject, kms:Encrypt,
    #   and kms:GenerateDataKey APIs for the given bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket
    #   The bucket name of the S3 bucket to write to.
    #   @return [String]
    #
    # @!attribute [rw] s3_prefix
    #   The S3 prefix to use for the write to the s3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] s3_sse_kms_key_id
    #   The KMS Key ID to use to encrypt the message in S3.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/S3Action AWS API Documentation
    #
    class S3Action < Struct.new(
      :action_failure_policy,
      :role_arn,
      :s3_bucket,
      :s3_prefix,
      :s3_sse_kms_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for exporting email data to an Amazon S3 bucket.
    #
    # @!attribute [rw] s3_location
    #   The S3 location to deliver the exported email data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/S3ExportDestinationConfiguration AWS API Documentation
    #
    class S3ExportDestinationConfiguration < Struct.new(
      :s3_location)
      SENSITIVE = []
      include Aws::Structure
    end

    # An address that is a member of an address list.
    #
    # @!attribute [rw] address
    #   The email or domain that constitutes the address.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the address was added to the address list.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/SavedAddress AWS API Documentation
    #
    class SavedAddress < Struct.new(
      :address,
      :created_timestamp)
      SENSITIVE = [:address]
      include Aws::Structure
    end

    # The current status of an archive search job.
    #
    # @!attribute [rw] submission_timestamp
    #   The timestamp of when the search was submitted.
    #   @return [Time]
    #
    # @!attribute [rw] completion_timestamp
    #   The timestamp of when the search completed (if finished).
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The current state of the search job.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   An error message if the search failed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/SearchStatus AWS API Documentation
    #
    class SearchStatus < Struct.new(
      :submission_timestamp,
      :completion_timestamp,
      :state,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary details of an archive search job.
    #
    # @!attribute [rw] search_id
    #   The unique identifier of the search job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the search job.
    #   @return [Types::SearchStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/SearchSummary AWS API Documentation
    #
    class SearchSummary < Struct.new(
      :search_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Sends the email to the internet using the ses:SendRawEmail API.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, the caller
    #   does not have the permissions to call the sendRawEmail API.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the role to use for this action.
    #   This role must have access to the ses:SendRawEmail API.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/SendAction AWS API Documentation
    #
    class SendAction < Struct.new(
      :action_failure_policy,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Occurs when an operation exceeds a predefined service quota or limit.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action to publish the email content to an Amazon SNS topic. When
    # executed, this action will send the email as a notification to the
    # specified SNS topic.
    #
    # @!attribute [rw] action_failure_policy
    #   A policy that states what to do in the case of failure. The action
    #   will fail if there are configuration errors. For example, specified
    #   SNS topic has been deleted or the role lacks necessary permissions
    #   to call the `sns:Publish` API.
    #   @return [String]
    #
    # @!attribute [rw] topic_arn
    #   The Amazon Resource Name (ARN) of the Amazon SNS Topic to which
    #   notification for the email received will be published.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM Role to use while writing
    #   to Amazon SNS. This role must have access to the `sns:Publish` API
    #   for the given topic.
    #   @return [String]
    #
    # @!attribute [rw] encoding
    #   The encoding to use for the email within the Amazon SNS
    #   notification. The default value is `UTF-8`. Use `BASE64` if you need
    #   to preserve all special characters, especially when the original
    #   message uses a different encoding format.
    #   @return [String]
    #
    # @!attribute [rw] payload_type
    #   The expected payload type within the Amazon SNS notification.
    #   `CONTENT` attempts to publish the full email content with 20KB of
    #   headers content. `HEADERS` extracts up to 100KB of header content to
    #   include in the notification, email content will not be included to
    #   the notification. The default value is `CONTENT`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/SnsAction AWS API Documentation
    #
    class SnsAction < Struct.new(
      :action_failure_policy,
      :topic_arn,
      :role_arn,
      :encoding,
      :payload_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The identifier of the import job that needs to be started.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StartAddressListImportJobRequest AWS API Documentation
    #
    class StartAddressListImportJobRequest < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StartAddressListImportJobResponse AWS API Documentation
    #
    class StartAddressListImportJobResponse < Aws::EmptyStructure; end

    # The request to initiate an export of emails from an archive.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive to export emails from.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Criteria to filter which emails are included in the export.
    #   @return [Types::ArchiveFilters]
    #
    # @!attribute [rw] from_timestamp
    #   The start of the timestamp range to include emails from.
    #   @return [Time]
    #
    # @!attribute [rw] to_timestamp
    #   The end of the timestamp range to include emails from.
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of email items to include in the export.
    #   @return [Integer]
    #
    # @!attribute [rw] export_destination_configuration
    #   Details on where to deliver the exported email data.
    #   @return [Types::ExportDestinationConfiguration]
    #
    # @!attribute [rw] include_metadata
    #   Whether to include message metadata as JSON files in the export.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StartArchiveExportRequest AWS API Documentation
    #
    class StartArchiveExportRequest < Struct.new(
      :archive_id,
      :filters,
      :from_timestamp,
      :to_timestamp,
      :max_results,
      :export_destination_configuration,
      :include_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response from initiating an archive export.
    #
    # @!attribute [rw] export_id
    #   The unique identifier for the initiated export job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StartArchiveExportResponse AWS API Documentation
    #
    class StartArchiveExportResponse < Struct.new(
      :export_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request to initiate a search across emails in an archive.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive to search emails in.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   Criteria to filter which emails are included in the search results.
    #   @return [Types::ArchiveFilters]
    #
    # @!attribute [rw] from_timestamp
    #   The start timestamp of the range to search emails from.
    #   @return [Time]
    #
    # @!attribute [rw] to_timestamp
    #   The end timestamp of the range to search emails from.
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of search results to return.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StartArchiveSearchRequest AWS API Documentation
    #
    class StartArchiveSearchRequest < Struct.new(
      :archive_id,
      :filters,
      :from_timestamp,
      :to_timestamp,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response from initiating an archive search.
    #
    # @!attribute [rw] search_id
    #   The unique identifier for the initiated search job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StartArchiveSearchResponse AWS API Documentation
    #
    class StartArchiveSearchResponse < Struct.new(
      :search_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] job_id
    #   The identifier of the import job that needs to be stopped.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StopAddressListImportJobRequest AWS API Documentation
    #
    class StopAddressListImportJobRequest < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StopAddressListImportJobResponse AWS API Documentation
    #
    class StopAddressListImportJobResponse < Aws::EmptyStructure; end

    # The request to stop an in-progress archive export job.
    #
    # @!attribute [rw] export_id
    #   The identifier of the export job to stop.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StopArchiveExportRequest AWS API Documentation
    #
    class StopArchiveExportRequest < Struct.new(
      :export_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response indicating if the request to stop the export job
    # succeeded.
    #
    # On success, returns an HTTP 200 status code. On failure, returns an
    # error message.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StopArchiveExportResponse AWS API Documentation
    #
    class StopArchiveExportResponse < Aws::EmptyStructure; end

    # The request to stop an in-progress archive search job.
    #
    # @!attribute [rw] search_id
    #   The identifier of the search job to stop.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StopArchiveSearchRequest AWS API Documentation
    #
    class StopArchiveSearchRequest < Struct.new(
      :search_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response indicating if the request to stop the search job
    # succeeded.
    #
    # On success, returns an HTTP 200 status code. On failure, returns an
    # error message.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/StopArchiveSearchResponse AWS API Documentation
    #
    class StopArchiveSearchResponse < Aws::EmptyStructure; end

    # A key-value pair (the value is optional), that you can define and
    # assign to Amazon Web Services resources.
    #
    # @!attribute [rw] key
    #   The key of the key-value tag.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the key-value tag.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource that you want to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags used to organize, track, or control access for the
    #   resource. For example, \{ "tags": \{"key1":"value1",
    #   "key2":"value2"} }.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # Occurs when a service's request rate limit is exceeded, resulting in
    # throttling of further requests.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The mutual TLS authentication configuration for an ingress endpoint.
    #
    # @!attribute [rw] trust_store
    #   The trust store configuration for mutual TLS authentication.
    #   @return [Types::TrustStore]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/TlsAuthConfiguration AWS API Documentation
    #
    class TlsAuthConfiguration < Struct.new(
      :trust_store)
      SENSITIVE = []
      include Aws::Structure
    end

    # The structure of a traffic policy resource which is a container for
    # policy statements.
    #
    # @!attribute [rw] traffic_policy_name
    #   A user-friendly name of the traffic policy resource.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy resource.
    #   @return [String]
    #
    # @!attribute [rw] default_action
    #   Default action instructs the traﬃc policy to either Allow or Deny
    #   (block) messages that fall outside of (or not addressed by) the
    #   conditions of your policy statements
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/TrafficPolicy AWS API Documentation
    #
    class TrafficPolicy < Struct.new(
      :traffic_policy_name,
      :traffic_policy_id,
      :default_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # The trust store used for mutual TLS authentication. It contains the
    # certificate authority (CA) certificates and optional certificate
    # revocation list (CRL).
    #
    # @!attribute [rw] ca_content
    #   The PEM-encoded certificate authority (CA) certificates bundle for
    #   the trust store.
    #   @return [String]
    #
    # @!attribute [rw] crl_content
    #   The PEM-encoded certificate revocation lists (CRLs) for the trust
    #   store. There can be one CRL per certificate authority (CA) in the
    #   trust store.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    #   trust store contents.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/TrustStore AWS API Documentation
    #
    class TrustStore < Struct.new(
      :ca_content,
      :crl_content,
      :kms_key_arn)
      SENSITIVE = [:ca_content, :crl_content]
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource that you want to
    #   untag.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the key-value pairs for the tag or tags you want to
    #   remove from the specified resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # The request to update properties of an existing email archive.
    #
    # @!attribute [rw] archive_id
    #   The identifier of the archive to update.
    #   @return [String]
    #
    # @!attribute [rw] archive_name
    #   A new, unique name for the archive.
    #   @return [String]
    #
    # @!attribute [rw] retention
    #   A new retention period for emails in the archive.
    #   @return [Types::ArchiveRetention]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateArchiveRequest AWS API Documentation
    #
    class UpdateArchiveRequest < Struct.new(
      :archive_id,
      :archive_name,
      :retention)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response indicating if the archive update succeeded or failed.
    #
    # On success, returns an HTTP 200 status code. On failure, returns an
    # error message.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateArchiveResponse AWS API Documentation
    #
    class UpdateArchiveResponse < Aws::EmptyStructure; end

    # @!attribute [rw] ingress_point_id
    #   The identifier for the ingress endpoint you want to update.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_name
    #   A user friendly name for the ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] status_to_update
    #   The update status of an ingress endpoint.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_id
    #   The identifier of an existing rule set that you attach to an ingress
    #   endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_id
    #   The identifier of an existing traffic policy that you attach to an
    #   ingress endpoint resource.
    #   @return [String]
    #
    # @!attribute [rw] ingress_point_configuration
    #   If you choose an Authenticated ingress endpoint, you must configure
    #   either an SMTP password or a secret ARN.
    #   @return [Types::IngressPointConfiguration]
    #
    # @!attribute [rw] tls_policy
    #   The Transport Layer Security (TLS) policy for the ingress point.
    #   Valid values are REQUIRED, OPTIONAL. Only ingress endpoints using
    #   REQUIRED or OPTIONAL as TlsPolicy can be updated.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateIngressPointRequest AWS API Documentation
    #
    class UpdateIngressPointRequest < Struct.new(
      :ingress_point_id,
      :ingress_point_name,
      :status_to_update,
      :rule_set_id,
      :traffic_policy_id,
      :ingress_point_configuration,
      :tls_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateIngressPointResponse AWS API Documentation
    #
    class UpdateIngressPointResponse < Aws::EmptyStructure; end

    # @!attribute [rw] relay_id
    #   The unique relay identifier.
    #   @return [String]
    #
    # @!attribute [rw] relay_name
    #   The name of the relay resource.
    #   @return [String]
    #
    # @!attribute [rw] server_name
    #   The destination relay server address.
    #   @return [String]
    #
    # @!attribute [rw] server_port
    #   The destination relay server port.
    #   @return [Integer]
    #
    # @!attribute [rw] authentication
    #   Authentication for the relay destination server—specify the
    #   secretARN where the SMTP credentials are stored.
    #   @return [Types::RelayAuthentication]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateRelayRequest AWS API Documentation
    #
    class UpdateRelayRequest < Struct.new(
      :relay_id,
      :relay_name,
      :server_name,
      :server_port,
      :authentication)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateRelayResponse AWS API Documentation
    #
    class UpdateRelayResponse < Aws::EmptyStructure; end

    # @!attribute [rw] rule_set_id
    #   The identifier of a rule set you want to update.
    #   @return [String]
    #
    # @!attribute [rw] rule_set_name
    #   A user-friendly name for the rule set resource.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   A new set of rules to replace the current rules of the rule
    #   set—these rules will override all the rules of the rule set.
    #   @return [Array<Types::Rule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateRuleSetRequest AWS API Documentation
    #
    class UpdateRuleSetRequest < Struct.new(
      :rule_set_id,
      :rule_set_name,
      :rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateRuleSetResponse AWS API Documentation
    #
    class UpdateRuleSetResponse < Aws::EmptyStructure; end

    # @!attribute [rw] traffic_policy_id
    #   The identifier of the traffic policy that you want to update.
    #   @return [String]
    #
    # @!attribute [rw] traffic_policy_name
    #   A user-friendly name for the traffic policy resource.
    #   @return [String]
    #
    # @!attribute [rw] policy_statements
    #   The list of conditions to be updated for filtering email traffic.
    #   @return [Array<Types::PolicyStatement>]
    #
    # @!attribute [rw] default_action
    #   Default action instructs the traﬃc policy to either Allow or Deny
    #   (block) messages that fall outside of (or not addressed by) the
    #   conditions of your policy statements
    #   @return [String]
    #
    # @!attribute [rw] max_message_size_bytes
    #   The maximum message size in bytes of email which is allowed in by
    #   this traffic policy—anything larger will be blocked.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateTrafficPolicyRequest AWS API Documentation
    #
    class UpdateTrafficPolicyRequest < Struct.new(
      :traffic_policy_id,
      :traffic_policy_name,
      :policy_statements,
      :default_action,
      :max_message_size_bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/UpdateTrafficPolicyResponse AWS API Documentation
    #
    class UpdateTrafficPolicyResponse < Aws::EmptyStructure; end

    # The request validation has failed. For details, see the accompanying
    # error message.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason that the validation failed. This field is present only
    #   when the failure has a specific reason. Valid values:
    #
    #   * `SECRET_NOT_FOUND` – The secret with the specified Amazon Resource
    #     Name (ARN) does not exist, or it is in a different Region.
    #
    #   * `CANNOT_ACCESS_SECRET` – The resource policy of the secret does
    #     not allow access to the secret.
    #
    #   * `CANNOT_DECRYPT_SECRET` – The KMS key of the secret cannot decrypt
    #     the secret.
    #
    #   * `SECRET_HAS_INCORRECT_FORMAT` – The content of the secret is in a
    #     format that Amazon SES does not understand.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/mailmanager-2023-10-17/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

