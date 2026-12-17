# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::ConnectCases
  module Types

    # You do not have sufficient access to perform this action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the content of a particular audit event.
    #
    # @!attribute [rw] event_id
    #   Unique identifier of a case audit history event.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of audit history event.
    #
    #   Valid Values: `Case.Created` \| `Case.Updated` \|
    #   `RelatedItem.Created` \| `RelatedItem.Updated` \|
    #   `RelatedItem.Deleted` \| `Case.Merged`
    #
    #   `Case.Merged` summarizes a merge on each of the two cases that took
    #   part in it.
    #   @return [String]
    #
    # @!attribute [rw] related_item_type
    #   The Type of the related item.
    #   @return [String]
    #
    # @!attribute [rw] performed_time
    #   Time at which an Audit History event took place.
    #   @return [Time]
    #
    # @!attribute [rw] fields
    #   A list of Case Audit History event fields.
    #   @return [Array<Types::AuditEventField>]
    #
    # @!attribute [rw] performed_by
    #   Information of the user which performed the audit.
    #   @return [Types::AuditEventPerformedBy]
    #
    # @!attribute [rw] merge_metadata
    #   Information about the merge that produced this audit event. Present
    #   only on audit events produced by a merge. For more information, see
    #   [StartMergeCases][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html
    #   @return [Types::AuditMergeMetadata]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/AuditEvent AWS API Documentation
    #
    class AuditEvent < Struct.new(
      :event_id,
      :type,
      :related_item_type,
      :performed_time,
      :fields,
      :performed_by,
      :merge_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # Fields for audit event.
    #
    # @!attribute [rw] event_field_id
    #   Unique identifier of field in an Audit History entry.
    #   @return [String]
    #
    # @!attribute [rw] old_value
    #   Union of potential field value types.
    #   @return [Types::AuditEventFieldValueUnion]
    #
    # @!attribute [rw] new_value
    #   Union of potential field value types.
    #   @return [Types::AuditEventFieldValueUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/AuditEventField AWS API Documentation
    #
    class AuditEventField < Struct.new(
      :event_field_id,
      :old_value,
      :new_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object to store union of Field values.
    #
    # @note AuditEventFieldValueUnion is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AuditEventFieldValueUnion corresponding to the set member.
    #
    # @!attribute [rw] string_value
    #   Can be either null, or have a String value type. Only one value can
    #   be provided.
    #   @return [String]
    #
    # @!attribute [rw] double_value
    #   Can be either null, or have a Double value type. Only one value can
    #   be provided.
    #   @return [Float]
    #
    # @!attribute [rw] boolean_value
    #   Can be either null, or have a Boolean value type. Only one value can
    #   be provided.
    #   @return [Boolean]
    #
    # @!attribute [rw] empty_value
    #   An empty value. You cannot set `EmptyFieldValue` on a field that is
    #   required on a case template.
    #
    #   This structure will never have any data members. It signifies an
    #   empty value on a case field.
    #   @return [Types::EmptyFieldValue]
    #
    # @!attribute [rw] user_arn_value
    #   Can be either null, or have a String value type formatted as an ARN.
    #   Only one value can be provided.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/AuditEventFieldValueUnion AWS API Documentation
    #
    class AuditEventFieldValueUnion < Struct.new(
      :string_value,
      :double_value,
      :boolean_value,
      :empty_value,
      :user_arn_value,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringValue < AuditEventFieldValueUnion; end
      class DoubleValue < AuditEventFieldValueUnion; end
      class BooleanValue < AuditEventFieldValueUnion; end
      class EmptyValue < AuditEventFieldValueUnion; end
      class UserArnValue < AuditEventFieldValueUnion; end
      class Unknown < AuditEventFieldValueUnion; end
    end

    # Information of the user which performed the audit.
    #
    # @!attribute [rw] user
    #   Represents the entity that performed the action.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] iam_principal_arn
    #   Unique identifier of an IAM role.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/AuditEventPerformedBy AWS API Documentation
    #
    class AuditEventPerformedBy < Struct.new(
      :user,
      :iam_principal_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the merge that produced an audit event.
    #
    # @!attribute [rw] merge_event_id
    #   The unique identifier of the merge. All audit events produced by the
    #   same merge, on both cases, have the same value. Use it to group the
    #   changes that a merge made.
    #   @return [String]
    #
    # @!attribute [rw] primary_case_id
    #   The unique identifier of the primary case of the merge.
    #   @return [String]
    #
    # @!attribute [rw] secondary_case_id
    #   The unique identifier of the secondary case of the merge.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/AuditMergeMetadata AWS API Documentation
    #
    class AuditMergeMetadata < Struct.new(
      :merge_event_id,
      :primary_case_id,
      :secondary_case_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Content specific to `BasicLayout` type. It configures fields in the
    # top panel and More Info tab of agent application.
    #
    # @!attribute [rw] top_panel
    #   This represents sections in a panel of the page layout.
    #   @return [Types::LayoutSections]
    #
    # @!attribute [rw] more_info
    #   This represents sections in a tab of the page layout.
    #   @return [Types::LayoutSections]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BasicLayout AWS API Documentation
    #
    class BasicLayout < Struct.new(
      :top_panel,
      :more_info)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a related item that wasn't created.
    #
    # @!attribute [rw] case_identifier
    #   The identifiers of the case that the related item wasn't created
    #   for.
    #   @return [Types::CaseIdentifier]
    #
    # @!attribute [rw] error_code
    #   The error code. For possible values, see `failedItems`.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchCreateRelatedItemErrorEntry AWS API Documentation
    #
    class BatchCreateRelatedItemErrorEntry < Struct.new(
      :case_identifier,
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a case to associate the related item with in a
    # `BatchCreateRelatedItem` request.
    #
    # @!attribute [rw] case_identifier
    #   The identifier of the case to associate the related item with.
    #   Specify either the case ID or the reference ID.
    #   @return [Types::CaseIdentifierUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchCreateRelatedItemIdentifier AWS API Documentation
    #
    class BatchCreateRelatedItemIdentifier < Struct.new(
      :case_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The content of the related item to be created. The same content is
    #   applied to every case in the request. Only comment content is
    #   supported for batch creation.
    #   @return [Types::RelatedItemInputContent]
    #
    # @!attribute [rw] cases
    #   The list of cases to associate the related item with. All cases must
    #   belong to the same domain.
    #   @return [Array<Types::BatchCreateRelatedItemIdentifier>]
    #
    # @!attribute [rw] performed_by
    #   The entity that created the related item.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If not provided, the Amazon Web Services
    #   SDK populates this field. For more information about idempotency,
    #   see [Making retries safe with idempotent APIs][1].
    #
    #   If you retry a request with the same client token, the service
    #   returns the original response instead of processing the request
    #   again. If you reuse a client token with different request
    #   parameters, the request fails with a `ConflictException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #
    #
    #
    #   [1]: https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchCreateRelatedItemRequest AWS API Documentation
    #
    class BatchCreateRelatedItemRequest < Struct.new(
      :domain_id,
      :content,
      :cases,
      :performed_by,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] successful_items
    #   The list of related items that were successfully created and
    #   associated with their cases.
    #   @return [Array<Types::BatchCreateRelatedItemSuccessEntry>]
    #
    # @!attribute [rw] failed_items
    #   The list of related items that were not created. Each entry includes
    #   an error code and message. Possible error codes include:
    #
    #   * `CASE_NOT_FOUND` - No case exists with the specified case ID.
    #
    #   * `VALIDATION_ERROR` - The request contains invalid input.
    #
    #   * `CONFLICT` - Another operation is in progress on the case, such as
    #     a concurrent update or a merge of the case into another case.
    #
    #   * `THROTTLED` - The request rate exceeded the allowed limit.
    #
    #   * `ACCESS_DENIED` - The caller lacks permission to perform the
    #     operation.
    #
    #   * `SERVICE_QUOTA_EXCEEDED` - The request exceeded a service quota.
    #
    #   * `DOMAIN_NOT_FOUND` - The case domain was deleted while the request
    #     was being processed.
    #
    #   * `INTERNAL_ERROR` - An unexpected error occurred on the server.
    #   @return [Array<Types::BatchCreateRelatedItemErrorEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchCreateRelatedItemResponse AWS API Documentation
    #
    class BatchCreateRelatedItemResponse < Struct.new(
      :successful_items,
      :failed_items)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a related item that was created.
    #
    # @!attribute [rw] case_identifier
    #   The identifiers of the case that the related item is associated
    #   with.
    #   @return [Types::CaseIdentifier]
    #
    # @!attribute [rw] related_item_id
    #   The unique identifier of the related item.
    #   @return [String]
    #
    # @!attribute [rw] related_item_arn
    #   The Amazon Resource Name (ARN) of the related item.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchCreateRelatedItemSuccessEntry AWS API Documentation
    #
    class BatchCreateRelatedItemSuccessEntry < Struct.new(
      :case_identifier,
      :related_item_id,
      :related_item_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   Unique identifier of a Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_rules
    #   A list of case rule identifiers.
    #   @return [Array<Types::CaseRuleIdentifier>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchGetCaseRuleRequest AWS API Documentation
    #
    class BatchGetCaseRuleRequest < Struct.new(
      :domain_id,
      :case_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] case_rules
    #   A list of detailed case rule information.
    #   @return [Array<Types::GetCaseRuleResponse>]
    #
    # @!attribute [rw] errors
    #   A list of case rule errors.
    #   @return [Array<Types::CaseRuleError>]
    #
    # @!attribute [rw] unprocessed_case_rules
    #   A list of unprocessed case rule identifiers.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchGetCaseRuleResponse AWS API Documentation
    #
    class BatchGetCaseRuleResponse < Struct.new(
      :case_rules,
      :errors,
      :unprocessed_case_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   A list of unique field identifiers.
    #   @return [Array<Types::FieldIdentifier>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchGetFieldRequest AWS API Documentation
    #
    class BatchGetFieldRequest < Struct.new(
      :domain_id,
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fields
    #   A list of detailed field information.
    #   @return [Array<Types::GetFieldResponse>]
    #
    # @!attribute [rw] errors
    #   A list of field errors.
    #   @return [Array<Types::FieldError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchGetFieldResponse AWS API Documentation
    #
    class BatchGetFieldResponse < Struct.new(
      :fields,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] field_id
    #   The unique identifier of a field.
    #   @return [String]
    #
    # @!attribute [rw] options
    #   A list of `FieldOption` objects.
    #   @return [Array<Types::FieldOption>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchPutFieldOptionsRequest AWS API Documentation
    #
    class BatchPutFieldOptionsRequest < Struct.new(
      :domain_id,
      :field_id,
      :options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] errors
    #   A list of field errors.
    #   @return [Array<Types::FieldOptionError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchPutFieldOptionsResponse AWS API Documentation
    #
    class BatchPutFieldOptionsResponse < Struct.new(
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a case that wasn't updated.
    #
    # @!attribute [rw] case_identifier
    #   The identifiers of the case that wasn't updated.
    #   @return [Types::CaseIdentifier]
    #
    # @!attribute [rw] error_code
    #   The error code. For possible values, see `failedCases`.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchUpdateCaseErrorEntry AWS API Documentation
    #
    class BatchUpdateCaseErrorEntry < Struct.new(
      :case_identifier,
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a case to update in a `BatchUpdateCase` request.
    #
    # @!attribute [rw] case_identifier
    #   The identifier of the case to update. Specify either the case ID or
    #   the reference ID.
    #   @return [Types::CaseIdentifierUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchUpdateCaseIdentifier AWS API Documentation
    #
    class BatchUpdateCaseIdentifier < Struct.new(
      :case_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] cases
    #   The list of cases to update. All cases must belong to the same
    #   domain.
    #   @return [Array<Types::BatchUpdateCaseIdentifier>]
    #
    # @!attribute [rw] fields
    #   An array of objects, each with a `fieldIdentifier` and a `value`.
    #   You can identify each field by its ID or by its name. The same field
    #   values are applied to every case in the request. This field must be
    #   present, but can be an empty list when you provide the top-level
    #   `title`, `status`, or `customerId` parameters. Do not include
    #   `title`, `status`, or `customerId` in this list; set those values
    #   only through their top-level parameters. Duplicating them in
    #   `fields` results in a validation error.
    #   @return [Array<Types::FieldValueInput>]
    #
    # @!attribute [rw] performed_by
    #   The entity that performed the action.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] title
    #   The title to apply to all cases in the request.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status to apply to all cases in the request.
    #   @return [String]
    #
    # @!attribute [rw] customer_id
    #   The ARN of the customer profile to associate with all cases in the
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If not provided, the Amazon Web Services
    #   SDK populates this field. For more information about idempotency,
    #   see [Making retries safe with idempotent APIs][1].
    #
    #   If you retry a request with the same client token, the service
    #   returns the original response instead of processing the request
    #   again. If you reuse a client token with different request
    #   parameters, the request fails with a `ConflictException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #
    #
    #
    #   [1]: https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchUpdateCaseRequest AWS API Documentation
    #
    class BatchUpdateCaseRequest < Struct.new(
      :domain_id,
      :cases,
      :fields,
      :performed_by,
      :title,
      :status,
      :customer_id,
      :client_token)
      SENSITIVE = [:title]
      include Aws::Structure
    end

    # @!attribute [rw] successful_cases
    #   The list of cases that were successfully updated.
    #   @return [Array<Types::BatchUpdateCaseSuccessEntry>]
    #
    # @!attribute [rw] failed_cases
    #   The list of cases that were not updated. Each entry includes an
    #   error code and message. Possible error codes include:
    #
    #   * `CASE_NOT_FOUND` - No case exists with the specified case ID.
    #
    #   * `VALIDATION_ERROR` - The request contains invalid input.
    #
    #   * `CONFLICT` - Another operation is in progress on the case, such as
    #     a concurrent update or a merge of the case into another case.
    #
    #   * `THROTTLED` - The request rate exceeded the allowed limit.
    #
    #   * `ACCESS_DENIED` - The caller lacks permission to perform the
    #     operation.
    #
    #   * `SERVICE_QUOTA_EXCEEDED` - The request exceeded a service quota.
    #
    #   * `DOMAIN_NOT_FOUND` - The case domain was deleted while the request
    #     was being processed.
    #
    #   * `INTERNAL_ERROR` - An unexpected error occurred on the server.
    #   @return [Array<Types::BatchUpdateCaseErrorEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchUpdateCaseResponse AWS API Documentation
    #
    class BatchUpdateCaseResponse < Struct.new(
      :successful_cases,
      :failed_cases)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a case that was updated.
    #
    # @!attribute [rw] case_identifier
    #   The identifiers of the updated case.
    #   @return [Types::CaseIdentifier]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BatchUpdateCaseSuccessEntry AWS API Documentation
    #
    class BatchUpdateCaseSuccessEntry < Struct.new(
      :case_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # Boolean condition for a rule. In the Connect Customer admin website,
    # case rules are known as *case field conditions*. For more information
    # about case field conditions, see [Add case field conditions to a case
    # template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @note BooleanCondition is a union - when making an API calls you must set exactly one of the members.
    #
    # @note BooleanCondition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of BooleanCondition corresponding to the set member.
    #
    # @!attribute [rw] equal_to
    #   Tests that operandOne is equal to operandTwo.
    #   @return [Types::BooleanOperands]
    #
    # @!attribute [rw] not_equal_to
    #   Tests that operandOne is not equal to operandTwo.
    #   @return [Types::BooleanOperands]
    #
    # @!attribute [rw] and_all
    #   Combines multiple conditions with AND operator. All conditions must
    #   be true for the compound condition to be true.
    #   @return [Types::CompoundCondition]
    #
    # @!attribute [rw] or_all
    #   Combines multiple conditions with OR operator. At least one
    #   condition must be true for the compound condition to be true.
    #   @return [Types::CompoundCondition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BooleanCondition AWS API Documentation
    #
    class BooleanCondition < Struct.new(
      :equal_to,
      :not_equal_to,
      :and_all,
      :or_all,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class EqualTo < BooleanCondition; end
      class NotEqualTo < BooleanCondition; end
      class AndAll < BooleanCondition; end
      class OrAll < BooleanCondition; end
      class Unknown < BooleanCondition; end
    end

    # Boolean operands for a condition. In the Connect Customer admin
    # website, case rules are known as *case field conditions*. For more
    # information about case field conditions, see [Add case field
    # conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @!attribute [rw] operand_one
    #   Represents the left hand operand in the condition.
    #   @return [Types::OperandOne]
    #
    # @!attribute [rw] operand_two
    #   Represents the right hand operand in the condition.
    #   @return [Types::OperandTwo]
    #
    # @!attribute [rw] result
    #   The value of the outer rule if the condition evaluates to true.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/BooleanOperands AWS API Documentation
    #
    class BooleanOperands < Struct.new(
      :operand_one,
      :operand_two,
      :result)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of what case data is published through the case event stream.
    # Use `fields` to include a specific list of fields, and use
    # `autoIncludeFields` to automatically include a category of fields.
    # When both are set, the effective field set is the union of the two.
    #
    # @!attribute [rw] fields
    #   List of field identifiers to include in case event data.
    #   @return [Array<Types::FieldIdentifier>]
    #
    # @!attribute [rw] auto_include_fields
    #   Automatically include a category of fields in case event data,
    #   combined as a union with any fields specified in `fields`. Valid
    #   values are `All` (include all fields on the case), `System` (include
    #   all system fields), and `Custom` (include all custom fields). When
    #   this attribute is set, new fields added to the domain are picked up
    #   automatically without another call to PutCaseEventConfiguration. For
    #   the full behavior matrix and IAM requirements, see [Case event
    #   streams in Connect Customer Cases][1] in the *Connect Customer
    #   Administrator Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-event-streams.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseEventIncludedData AWS API Documentation
    #
    class CaseEventIncludedData < Struct.new(
      :fields,
      :auto_include_fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for cases. Only one value can be provided.
    #
    # @note CaseFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] field
    #   A list of fields to filter on.
    #   @return [Types::FieldFilter]
    #
    # @!attribute [rw] not
    #   A filter for cases. Only one value can be provided.
    #   @return [Types::CaseFilter]
    #
    # @!attribute [rw] tag
    #   A list of tags to filter on.
    #   @return [Types::TagFilter]
    #
    # @!attribute [rw] and_all
    #   Provides "and all" filtering.
    #   @return [Array<Types::CaseFilter>]
    #
    # @!attribute [rw] or_all
    #   Provides "or all" filtering.
    #   @return [Array<Types::CaseFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseFilter AWS API Documentation
    #
    class CaseFilter < Struct.new(
      :field,
      :not,
      :tag,
      :and_all,
      :or_all,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Field < CaseFilter; end
      class Not < CaseFilter; end
      class Tag < CaseFilter; end
      class AndAll < CaseFilter; end
      class OrAll < CaseFilter; end
      class Unknown < CaseFilter; end
    end

    # The identifiers of a case that a batch operation returns.
    #
    # @!attribute [rw] case_id
    #   The unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] reference_number
    #   The reference number of the case. Reference numbers aren't
    #   guaranteed to be unique. `BatchUpdateCase` and
    #   `BatchCreateRelatedItem` don't return this value.
    #   @return [String]
    #
    # @!attribute [rw] reference_id
    #   The reference ID of the case. Cases created before reference IDs
    #   were available don't have one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseIdentifier AWS API Documentation
    #
    class CaseIdentifier < Struct.new(
      :case_id,
      :reference_number,
      :reference_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a case by its case ID or its reference ID. Specify only one
    # member.
    #
    # @note CaseIdentifierUnion is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] case_id
    #   The unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] reference_id
    #   The reference ID of the case. Reference IDs are unique within a
    #   domain, and uniqueness isn't case sensitive.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseIdentifierUnion AWS API Documentation
    #
    class CaseIdentifierUnion < Struct.new(
      :case_id,
      :reference_id,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CaseId < CaseIdentifierUnion; end
      class ReferenceId < CaseIdentifierUnion; end
      class Unknown < CaseIdentifierUnion; end
    end

    # Represents what rule type should take place, under what conditions. In
    # the Connect Customer admin website, case rules are known as *case
    # field conditions*. For more information about case field conditions,
    # see [Add case field conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @note CaseRuleDetails is a union - when making an API calls you must set exactly one of the members.
    #
    # @note CaseRuleDetails is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CaseRuleDetails corresponding to the set member.
    #
    # @!attribute [rw] required
    #   Required rule type, used to indicate whether a field is required.
    #   @return [Types::RequiredCaseRule]
    #
    # @!attribute [rw] field_options
    #   Which options are available in a child field based on the selected
    #   value in a parent field.
    #   @return [Types::FieldOptionsCaseRule]
    #
    # @!attribute [rw] hidden
    #   Whether a field is visible, based on values in other fields.
    #   @return [Types::HiddenCaseRule]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseRuleDetails AWS API Documentation
    #
    class CaseRuleDetails < Struct.new(
      :required,
      :field_options,
      :hidden,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Required < CaseRuleDetails; end
      class FieldOptions < CaseRuleDetails; end
      class Hidden < CaseRuleDetails; end
      class Unknown < CaseRuleDetails; end
    end

    # Error for batch describe case rules API failure. In the Connect
    # Customer admin website, case rules are known as *case field
    # conditions*. For more information about case field conditions, see
    # [Add case field conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @!attribute [rw] id
    #   The case rule identifier that caused the error.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   Error code from getting a case rule.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   Error message from getting a case rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseRuleError AWS API Documentation
    #
    class CaseRuleError < Struct.new(
      :id,
      :error_code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object containing case rule identifier information. Identify the case
    # rule by `id` or `name`.
    #
    # @!attribute [rw] id
    #   Unique identifier of a case rule. Provide `id` or `name`, not both.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the case rule. You can provide `name` instead of `id`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseRuleIdentifier AWS API Documentation
    #
    class CaseRuleIdentifier < Struct.new(
      :id,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information of this case rule. In the Connect Customer admin
    # website, case rules are known as *case field conditions*. For more
    # information about case field conditions, see [Add case field
    # conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @!attribute [rw] case_rule_id
    #   Unique identifier of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name of the case rule.
    #   @return [String]
    #
    # @!attribute [rw] case_rule_arn
    #   The Amazon Resource Name (ARN) of the case rule.
    #   @return [String]
    #
    # @!attribute [rw] rule_type
    #   Possible types for a rule.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Description of a case rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseRuleSummary AWS API Documentation
    #
    class CaseRuleSummary < Struct.new(
      :case_rule_id,
      :name,
      :case_rule_arn,
      :rule_type,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # Case summary information.
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] template_id
    #   A unique identifier of a template.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CaseSummary AWS API Documentation
    #
    class CaseSummary < Struct.new(
      :case_id,
      :template_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the content of a `Comment` to be returned to agents.
    #
    # @!attribute [rw] body
    #   Text in the body of a `Comment` on a case.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   Type of the text in the box of a `Comment` on a case.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CommentContent AWS API Documentation
    #
    class CommentContent < Struct.new(
      :body,
      :content_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for related items of type `Comment`.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CommentFilter AWS API Documentation
    #
    class CommentFilter < Aws::EmptyStructure; end

    # Represents the updated content of a `Comment` related item.
    #
    # @!attribute [rw] body
    #   Updated text in the body of a `Comment` on a case.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   Type of the text in the box of a `Comment` on a case.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CommentUpdateContent AWS API Documentation
    #
    class CommentUpdateContent < Struct.new(
      :body,
      :content_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A compound condition that combines multiple boolean conditions using
    # logical operators. In the Connect Customer admin website, case rules
    # are known as *case field conditions*. For more information about case
    # field conditions, see [Add case field conditions to a case
    # template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @!attribute [rw] conditions
    #   The list of conditions to combine using the logical operator.
    #
    #   <note markdown="1"> For API users: A case rule can have a maximum of 5 conditions,
    #   spread across a maximum of 2 levels of nesting.
    #
    #    </note>
    #   @return [Array<Types::BooleanCondition>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CompoundCondition AWS API Documentation
    #
    class CompoundCondition < Struct.new(
      :conditions)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested operation would cause a conflict with the current state
    # of a service resource associated with the request. Resolve the
    # conflict before retrying this request. See the accompanying error
    # message for details.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the content of a `ConnectCase` type related item.
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ConnectCaseContent AWS API Documentation
    #
    class ConnectCaseContent < Struct.new(
      :case_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for related items of type `ConnectCase`.
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ConnectCaseFilter AWS API Documentation
    #
    class ConnectCaseFilter < Struct.new(
      :case_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the content of a `ConnectCase` related item.
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ConnectCaseInputContent AWS API Documentation
    #
    class ConnectCaseInputContent < Struct.new(
      :case_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents an Connect Customer contact object.
    #
    # @!attribute [rw] contact_arn
    #   A unique identifier of a contact in Connect Customer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/Contact AWS API Documentation
    #
    class Contact < Struct.new(
      :contact_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents a content of an Connect Customer contact
    # object.
    #
    # @!attribute [rw] contact_arn
    #   A unique identifier of a contact in Connect Customer.
    #   @return [String]
    #
    # @!attribute [rw] channel
    #   A list of channels to filter on for related items of type `Contact`.
    #   @return [String]
    #
    # @!attribute [rw] connected_to_system_time
    #   The difference between the `InitiationTimestamp` and the
    #   `DisconnectTimestamp` of the contact.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ContactContent AWS API Documentation
    #
    class ContactContent < Struct.new(
      :contact_arn,
      :channel,
      :connected_to_system_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for related items of type `Contact`.
    #
    # @!attribute [rw] channel
    #   A list of channels to filter on for related items of type `Contact`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] contact_arn
    #   A unique identifier of a contact in Connect Customer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ContactFilter AWS API Documentation
    #
    class ContactFilter < Struct.new(
      :channel,
      :contact_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] template_id
    #   A unique identifier of a template. Provide `templateId` or
    #   `templateName`, not both.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   An array of objects with field ID (matching
    #   ListFields/DescribeField) and value union data. You can identify a
    #   field by its name instead of its ID. You can omit this list when the
    #   top-level `title`, `status`, and `customerId` parameters provide all
    #   the values that you set.
    #   @return [Array<Types::FieldValue>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If not provided, the Amazon Web Services
    #   SDK populates this field. For more information about idempotency,
    #   see [Making retries safe with idempotent APIs][1].
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #
    #
    #
    #   [1]: https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/
    #   @return [String]
    #
    # @!attribute [rw] performed_by
    #   Represents the entity that performed the action.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] customer_id
    #   The ARN of the customer profile to associate with the case. You can
    #   set it here or as the `customer_id` field in `fields`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title of the case. You can set the title here or as the `title`
    #   field in `fields`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the case. You can set the status here or as the
    #   `status` field in `fields`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] template_name
    #   The name of the template. You can provide `templateName` instead of
    #   `templateId`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateCaseRequest AWS API Documentation
    #
    class CreateCaseRequest < Struct.new(
      :domain_id,
      :template_id,
      :fields,
      :client_token,
      :performed_by,
      :tags,
      :customer_id,
      :title,
      :status,
      :template_name)
      SENSITIVE = [:title]
      include Aws::Structure
    end

    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] case_arn
    #   The Amazon Resource Name (ARN) of the case.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateCaseResponse AWS API Documentation
    #
    class CreateCaseResponse < Struct.new(
      :case_id,
      :case_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   Unique identifier of a Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name of the case rule.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   Represents what rule type should take place, under what conditions.
    #   @return [Types::CaseRuleDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateCaseRuleRequest AWS API Documentation
    #
    class CreateCaseRuleRequest < Struct.new(
      :domain_id,
      :name,
      :description,
      :rule)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] case_rule_id
    #   Unique identifier of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] case_rule_arn
    #   The Amazon Resource Name (ARN) of a case rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateCaseRuleResponse AWS API Documentation
    #
    class CreateCaseRuleResponse < Struct.new(
      :case_rule_id,
      :case_rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name for your Cases domain. It must be unique for your Amazon
    #   Web Services account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateDomainRequest AWS API Documentation
    #
    class CreateDomainRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) for the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_status
    #   The status of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateDomainResponse AWS API Documentation
    #
    class CreateDomainResponse < Struct.new(
      :domain_id,
      :domain_arn,
      :domain_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the field.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Defines the data type, some system constraints, and default display
    #   of the field.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the field.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   Union of field attributes.
    #   @return [Types::FieldAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateFieldRequest AWS API Documentation
    #
    class CreateFieldRequest < Struct.new(
      :domain_id,
      :name,
      :type,
      :description,
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] field_id
    #   The unique identifier of a field.
    #   @return [String]
    #
    # @!attribute [rw] field_arn
    #   The Amazon Resource Name (ARN) of the field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateFieldResponse AWS API Documentation
    #
    class CreateFieldResponse < Struct.new(
      :field_id,
      :field_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the layout. It must be unique for the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   Information about which fields will be present in the layout, and
    #   information about the order of the fields.
    #   @return [Types::LayoutContent]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateLayoutRequest AWS API Documentation
    #
    class CreateLayoutRequest < Struct.new(
      :domain_id,
      :name,
      :content)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] layout_id
    #   The unique identifier of the layout.
    #   @return [String]
    #
    # @!attribute [rw] layout_arn
    #   The Amazon Resource Name (ARN) of the newly created layout.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateLayoutResponse AWS API Documentation
    #
    class CreateLayoutResponse < Struct.new(
      :layout_id,
      :layout_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of a related item.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The content of a related item to be created.
    #   @return [Types::RelatedItemInputContent]
    #
    # @!attribute [rw] performed_by
    #   Represents the creator of the related item.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseId`. To identify the case by its
    #   reference ID, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateRelatedItemRequest AWS API Documentation
    #
    class CreateRelatedItemRequest < Struct.new(
      :domain_id,
      :case_id,
      :type,
      :content,
      :performed_by,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] related_item_id
    #   The unique identifier of the related item.
    #   @return [String]
    #
    # @!attribute [rw] related_item_arn
    #   The Amazon Resource Name (ARN) of the related item.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateRelatedItemResponse AWS API Documentation
    #
    class CreateRelatedItemResponse < Struct.new(
      :related_item_id,
      :related_item_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name for the template. It must be unique per domain.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A brief description of the template.
    #   @return [String]
    #
    # @!attribute [rw] layout_configuration
    #   Configuration of layouts associated to the template.
    #   @return [Types::LayoutConfiguration]
    #
    # @!attribute [rw] required_fields
    #   A list of fields that must contain a value for a case to be
    #   successfully created with this template.
    #
    #   To require a Customer Profile when creating cases, include
    #   `customer_id` in this list. If `customer_id` is omitted, the
    #   Customer Profile field is optional and can be added, changed, or
    #   removed after case creation.
    #   @return [Array<Types::RequiredField>]
    #
    # @!attribute [rw] status
    #   The status of the template.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   A list of case rules (also known as [case field conditions][1]) on a
    #   template.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #   @return [Array<Types::TemplateRule>]
    #
    # @!attribute [rw] tag_propagation_configurations
    #   Defines tag propagation configuration for resources created within a
    #   domain. Tags specified here will be automatically applied to
    #   resources being created for the specified resource type.
    #   @return [Array<Types::TagPropagationConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateTemplateRequest AWS API Documentation
    #
    class CreateTemplateRequest < Struct.new(
      :domain_id,
      :name,
      :description,
      :layout_configuration,
      :required_fields,
      :status,
      :rules,
      :tag_propagation_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] template_id
    #   A unique identifier of a template.
    #   @return [String]
    #
    # @!attribute [rw] template_arn
    #   The Amazon Resource Name (ARN) of the newly created template.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CreateTemplateResponse AWS API Documentation
    #
    class CreateTemplateResponse < Struct.new(
      :template_id,
      :template_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the content of a `Custom` type related item.
    #
    # @!attribute [rw] fields
    #   List of field values for the `Custom` related item.
    #   @return [Array<Types::FieldValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CustomContent AWS API Documentation
    #
    class CustomContent < Struct.new(
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for fields in `Custom` type related items. Only one value can
    # be provided.
    #
    # @note CustomFieldsFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] field
    #   A filter for fields. Only one value can be provided.
    #   @return [Types::FieldFilter]
    #
    # @!attribute [rw] not
    #   Excludes items matching the filter.
    #   @return [Types::CustomFieldsFilter]
    #
    # @!attribute [rw] and_all
    #   Provides "and all" filtering.
    #   @return [Array<Types::CustomFieldsFilter>]
    #
    # @!attribute [rw] or_all
    #   Provides "or all" filtering.
    #   @return [Array<Types::CustomFieldsFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CustomFieldsFilter AWS API Documentation
    #
    class CustomFieldsFilter < Struct.new(
      :field,
      :not,
      :and_all,
      :or_all,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Field < CustomFieldsFilter; end
      class Not < CustomFieldsFilter; end
      class AndAll < CustomFieldsFilter; end
      class OrAll < CustomFieldsFilter; end
      class Unknown < CustomFieldsFilter; end
    end

    # A filter for related items of type `Custom`.
    #
    # @!attribute [rw] fields
    #   Filter conditions for custom fields.
    #   @return [Types::CustomFieldsFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CustomFilter AWS API Documentation
    #
    class CustomFilter < Struct.new(
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the content of a `Custom` related item.
    #
    # @!attribute [rw] fields
    #   List of field values for the `Custom` related item.
    #   @return [Array<Types::FieldValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CustomInputContent AWS API Documentation
    #
    class CustomInputContent < Struct.new(
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the updated content of a `Custom` related item.
    #
    # @!attribute [rw] fields
    #   List of updated field values for the `Custom` related item. All
    #   existing and new fields, and their associated values should be
    #   included. Fields not included as part of this request will be
    #   removed.
    #   @return [Array<Types::FieldValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/CustomUpdateContent AWS API Documentation
    #
    class CustomUpdateContent < Struct.new(
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   A unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseId`. To identify the case by its
    #   reference ID, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteCaseRequest AWS API Documentation
    #
    class DeleteCaseRequest < Struct.new(
      :domain_id,
      :case_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteCaseResponse AWS API Documentation
    #
    class DeleteCaseResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   Unique identifier of a Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_rule_id
    #   Unique identifier of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseRuleId`. To identify the case rule by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteCaseRuleRequest AWS API Documentation
    #
    class DeleteCaseRuleRequest < Struct.new(
      :domain_id,
      :case_rule_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteCaseRuleResponse AWS API Documentation
    #
    class DeleteCaseRuleResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteDomainRequest AWS API Documentation
    #
    class DeleteDomainRequest < Struct.new(
      :domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteDomainResponse AWS API Documentation
    #
    class DeleteDomainResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] field_id
    #   Unique identifier of the field.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `fieldId`. To identify the field by its name,
    #   set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteFieldRequest AWS API Documentation
    #
    class DeleteFieldRequest < Struct.new(
      :domain_id,
      :field_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteFieldResponse AWS API Documentation
    #
    class DeleteFieldResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] layout_id
    #   The unique identifier of the layout.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `layoutId`. To identify the layout by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteLayoutRequest AWS API Documentation
    #
    class DeleteLayoutRequest < Struct.new(
      :domain_id,
      :layout_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteLayoutResponse AWS API Documentation
    #
    class DeleteLayoutResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   A unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] related_item_id
    #   A unique identifier of a related item.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseId`. To identify the case by its
    #   reference ID, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteRelatedItemRequest AWS API Documentation
    #
    class DeleteRelatedItemRequest < Struct.new(
      :domain_id,
      :case_id,
      :related_item_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteRelatedItemResponse AWS API Documentation
    #
    class DeleteRelatedItemResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] template_id
    #   A unique identifier of a template.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `templateId`. To identify the template by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteTemplateRequest AWS API Documentation
    #
    class DeleteTemplateRequest < Struct.new(
      :domain_id,
      :template_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DeleteTemplateResponse AWS API Documentation
    #
    class DeleteTemplateResponse < Aws::EmptyStructure; end

    # Object for the summarized details of the domain.
    #
    # @!attribute [rw] domain_id
    #   The unique identifier of the domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/DomainSummary AWS API Documentation
    #
    class DomainSummary < Struct.new(
      :domain_id,
      :domain_arn,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An empty value. You cannot set `EmptyFieldValue` on a field that is
    # required on a case template.
    #
    # This structure will never have any data members. It signifies an empty
    # value on a case field.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/EmptyFieldValue AWS API Documentation
    #
    class EmptyFieldValue < Aws::EmptyStructure; end

    # Represents an empty operand value. In the Connect Customer admin
    # website, case rules are known as *case field conditions*. For more
    # information about case field conditions, see [Add case field
    # conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/EmptyOperandValue AWS API Documentation
    #
    class EmptyOperandValue < Aws::EmptyStructure; end

    # Configuration to enable EventBridge case event delivery and determine
    # what data is delivered.
    #
    # @!attribute [rw] enabled
    #   Indicates whether the to broadcast case event data to the customer.
    #   @return [Boolean]
    #
    # @!attribute [rw] included_data
    #   Details of what case and related item data is published through the
    #   case event stream.
    #   @return [Types::EventIncludedData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/EventBridgeConfiguration AWS API Documentation
    #
    class EventBridgeConfiguration < Struct.new(
      :enabled,
      :included_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of what case and related item data is published through the
    # case event stream.
    #
    # @!attribute [rw] case_data
    #   Details of what case data is published through the case event
    #   stream.
    #   @return [Types::CaseEventIncludedData]
    #
    # @!attribute [rw] related_item_data
    #   Details of what related item data is published through the case
    #   event stream.
    #   @return [Types::RelatedItemEventIncludedData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/EventIncludedData AWS API Documentation
    #
    class EventIncludedData < Struct.new(
      :case_data,
      :related_item_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Union of field attributes.
    #
    # @note FieldAttributes is a union - when making an API calls you must set exactly one of the members.
    #
    # @note FieldAttributes is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of FieldAttributes corresponding to the set member.
    #
    # @!attribute [rw] text
    #   Field attributes for Text field type.
    #   @return [Types::TextAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldAttributes AWS API Documentation
    #
    class FieldAttributes < Struct.new(
      :text,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Text < FieldAttributes; end
      class Unknown < FieldAttributes; end
    end

    # Object for errors on fields.
    #
    # @!attribute [rw] id
    #   The field identifier that caused the error.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code from getting a field.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The error message from getting a field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldError AWS API Documentation
    #
    class FieldError < Struct.new(
      :id,
      :error_code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for fields. Only one value can be provided.
    #
    # @note FieldFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] equal_to
    #   Object containing field identifier and value information.
    #   @return [Types::FieldValue]
    #
    # @!attribute [rw] contains
    #   Object containing field identifier and value information.
    #   @return [Types::FieldValue]
    #
    # @!attribute [rw] greater_than
    #   Object containing field identifier and value information.
    #   @return [Types::FieldValue]
    #
    # @!attribute [rw] greater_than_or_equal_to
    #   Object containing field identifier and value information.
    #   @return [Types::FieldValue]
    #
    # @!attribute [rw] less_than
    #   Object containing field identifier and value information.
    #   @return [Types::FieldValue]
    #
    # @!attribute [rw] less_than_or_equal_to
    #   Object containing field identifier and value information.
    #   @return [Types::FieldValue]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldFilter AWS API Documentation
    #
    class FieldFilter < Struct.new(
      :equal_to,
      :contains,
      :greater_than,
      :greater_than_or_equal_to,
      :less_than,
      :less_than_or_equal_to,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class EqualTo < FieldFilter; end
      class Contains < FieldFilter; end
      class GreaterThan < FieldFilter; end
      class GreaterThanOrEqualTo < FieldFilter; end
      class LessThan < FieldFilter; end
      class LessThanOrEqualTo < FieldFilter; end
      class Unknown < FieldFilter; end
    end

    # Object for a group of fields and associated properties.
    #
    # @!attribute [rw] name
    #   Name of the field group.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   Represents an ordered list containing field related information.
    #   @return [Array<Types::FieldItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldGroup AWS API Documentation
    #
    class FieldGroup < Struct.new(
      :name,
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object for unique identifier of a field. Identify the field by `id` or
    # `name`.
    #
    # @!attribute [rw] id
    #   Unique identifier of a field. Provide `id` or `name`, not both.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the field. You can provide `name` instead of `id`.
    #   `PutCaseEventConfiguration` and `StartMergeCases` don't support
    #   `name`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldIdentifier AWS API Documentation
    #
    class FieldIdentifier < Struct.new(
      :id,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a field by its ID or by its name. Specify only one member.
    #
    # @note FieldIdentifierUnion is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] id
    #   The unique identifier of the field.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldIdentifierUnion AWS API Documentation
    #
    class FieldIdentifierUnion < Struct.new(
      :id,
      :name,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Id < FieldIdentifierUnion; end
      class Name < FieldIdentifierUnion; end
      class Unknown < FieldIdentifierUnion; end
    end

    # Object for field related information. In a request, identify the field
    # by `id` or `name`.
    #
    # @!attribute [rw] id
    #   Unique identifier of a field. In a request, provide `id` or `name`,
    #   not both.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the field. In a request, you can provide `name` instead
    #   of `id`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldItem AWS API Documentation
    #
    class FieldItem < Struct.new(
      :id,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object for field Options information.
    #
    # @!attribute [rw] name
    #   `FieldOptionName` has max length 100 and disallows trailing spaces.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   `FieldOptionValue` has max length 100 and must be alphanumeric with
    #   hyphens and underscores.
    #   @return [String]
    #
    # @!attribute [rw] active
    #   Describes whether the `FieldOption` is active (displayed) or
    #   inactive.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldOption AWS API Documentation
    #
    class FieldOption < Struct.new(
      :name,
      :value,
      :active)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object for field Options errors.
    #
    # @!attribute [rw] message
    #   Error message from creating or updating field option.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   Error code from creating or updating field option.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The field option value that caused the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldOptionError AWS API Documentation
    #
    class FieldOptionError < Struct.new(
      :message,
      :error_code,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Rules that control which options are available in a child field based
    # on the selected value in a parent field.
    #
    # @!attribute [rw] parent_field_id
    #   The identifier of the parent field that controls options.
    #   @return [String]
    #
    # @!attribute [rw] child_field_id
    #   The identifier of the child field whose options are controlled.
    #   @return [String]
    #
    # @!attribute [rw] parent_child_field_options_mappings
    #   A mapping between a parent field option value and child field option
    #   values.
    #   @return [Array<Types::ParentChildFieldOptionsMapping>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldOptionsCaseRule AWS API Documentation
    #
    class FieldOptionsCaseRule < Struct.new(
      :parent_field_id,
      :child_field_id,
      :parent_child_field_options_mappings)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object for the summarized details of the field.
    #
    # @!attribute [rw] field_id
    #   The unique identifier of a field.
    #   @return [String]
    #
    # @!attribute [rw] field_arn
    #   The Amazon Resource Name (ARN) of the field.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name of the field.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of a field.
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   The namespace of a field.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   Union of field attributes.
    #   @return [Types::FieldAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldSummary AWS API Documentation
    #
    class FieldSummary < Struct.new(
      :field_id,
      :field_arn,
      :name,
      :type,
      :namespace,
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object for case field values. In a request, identify the field by `id`
    # or `name`.
    #
    # @!attribute [rw] id
    #   Unique identifier of a field. In a request, provide `id` or `name`,
    #   not both.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   Union of potential field value types.
    #   @return [Types::FieldValueUnion]
    #
    # @!attribute [rw] name
    #   The name of the field. In a request, you can provide `name` instead
    #   of `id`. In `GetCase` and `SearchCases` responses, this is the name
    #   of the field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldValue AWS API Documentation
    #
    class FieldValue < Struct.new(
      :id,
      :value,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # A field and the value to set for it.
    #
    # @!attribute [rw] field_identifier
    #   The field to update, identified by field ID or field name.
    #   @return [Types::FieldIdentifierUnion]
    #
    # @!attribute [rw] value
    #   The value to set for the field.
    #   @return [Types::FieldValueUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldValueInput AWS API Documentation
    #
    class FieldValueInput < Struct.new(
      :field_identifier,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object to store union of Field values.
    #
    # <note markdown="1"> The `Summary` system field accepts up to 3000 characters, while all
    # other fields accept up to 4100 characters. If you use multi-byte
    # characters, the effective character limit may be lower.
    #
    #  </note>
    #
    # @note FieldValueUnion is a union - when making an API calls you must set exactly one of the members.
    #
    # @note FieldValueUnion is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of FieldValueUnion corresponding to the set member.
    #
    # @!attribute [rw] string_value
    #   String value type.
    #   @return [String]
    #
    # @!attribute [rw] double_value
    #   Can be either null, or have a Double number value type. Only one
    #   value can be provided.
    #   @return [Float]
    #
    # @!attribute [rw] boolean_value
    #   Can be either null, or have a Boolean value type. Only one value can
    #   be provided.
    #   @return [Boolean]
    #
    # @!attribute [rw] empty_value
    #   An empty value.
    #   @return [Types::EmptyFieldValue]
    #
    # @!attribute [rw] user_arn_value
    #   Represents the user that performed the audit.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldValueUnion AWS API Documentation
    #
    class FieldValueUnion < Struct.new(
      :string_value,
      :double_value,
      :boolean_value,
      :empty_value,
      :user_arn_value,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringValue < FieldValueUnion; end
      class DoubleValue < FieldValueUnion; end
      class BooleanValue < FieldValueUnion; end
      class EmptyValue < FieldValueUnion; end
      class UserArnValue < FieldValueUnion; end
      class Unknown < FieldValueUnion; end
    end

    # Specifies the fields whose values to take from the secondary case when
    # you merge cases.
    #
    # @!attribute [rw] field_ids
    #   The fields whose values to take from the source case. Each field
    #   must exist on the source case and must be a field that can be
    #   merged. Don't list the same field more than once.
    #   @return [Array<Types::FieldIdentifier>]
    #
    # @!attribute [rw] source_case_id
    #   The unique identifier of the case to take the field values from.
    #   This must be the secondary case.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FieldsConfiguration AWS API Documentation
    #
    class FieldsConfiguration < Struct.new(
      :field_ids,
      :source_case_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents a content of an Connect Customer file
    # object.
    #
    # @!attribute [rw] file_arn
    #   The Amazon Resource Name (ARN) of a File in Connect Customer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FileContent AWS API Documentation
    #
    class FileContent < Struct.new(
      :file_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for related items of type `File`.
    #
    # @!attribute [rw] file_arn
    #   The Amazon Resource Name (ARN) of the file.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/FileFilter AWS API Documentation
    #
    class FileFilter < Struct.new(
      :file_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of audit events to return. When no value is
    #   provided, 25 is the default.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetCaseAuditEventsRequest AWS API Documentation
    #
    class GetCaseAuditEventsRequest < Struct.new(
      :case_id,
      :domain_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @!attribute [rw] audit_events
    #   A list of case audits where each represents a particular edit of the
    #   case.
    #   @return [Array<Types::AuditEvent>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetCaseAuditEventsResponse AWS API Documentation
    #
    class GetCaseAuditEventsResponse < Struct.new(
      :next_token,
      :audit_events)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetCaseEventConfigurationRequest AWS API Documentation
    #
    class GetCaseEventConfigurationRequest < Struct.new(
      :domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] event_bridge
    #   Configuration to enable EventBridge case event delivery and
    #   determine what data is delivered.
    #   @return [Types::EventBridgeConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetCaseEventConfigurationResponse AWS API Documentation
    #
    class GetCaseEventConfigurationResponse < Struct.new(
      :event_bridge)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   A list of unique field identifiers. To return all fields on the
    #   case, omit this list or provide an empty list. To return all fields,
    #   you must have permission to access every field on the case.
    #   @return [Array<Types::FieldIdentifier>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseId`. To identify the case by its
    #   reference ID, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetCaseRequest AWS API Documentation
    #
    class GetCaseRequest < Struct.new(
      :case_id,
      :domain_id,
      :fields,
      :next_token,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fields
    #   A list of detailed field information.
    #   @return [Array<Types::FieldValue>]
    #
    # @!attribute [rw] template_id
    #   A unique identifier of a template.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetCaseResponse AWS API Documentation
    #
    class GetCaseResponse < Struct.new(
      :fields,
      :template_id,
      :next_token,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Detailed case rule information. In the Connect Customer admin website,
    # case rules are known as *case field conditions*. For more information
    # about case field conditions, see [Add case field conditions to a case
    # template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @!attribute [rw] case_rule_id
    #   Unique identifier of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name of the case rule.
    #   @return [String]
    #
    # @!attribute [rw] case_rule_arn
    #   The Amazon Resource Name (ARN) of the case rule.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   Represents what rule type should take place, under what conditions.
    #   @return [Types::CaseRuleDetails]
    #
    # @!attribute [rw] description
    #   Description of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] deleted
    #   Indicates whether the resource has been deleted.
    #   @return [Boolean]
    #
    # @!attribute [rw] created_time
    #   Timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modified_time
    #   Timestamp when the resource was created or last modified.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetCaseRuleResponse AWS API Documentation
    #
    class GetCaseRuleResponse < Struct.new(
      :case_rule_id,
      :name,
      :case_rule_arn,
      :rule,
      :description,
      :deleted,
      :created_time,
      :last_modified_time,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetDomainRequest AWS API Documentation
    #
    class GetDomainRequest < Struct.new(
      :domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) for the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] created_time
    #   The timestamp when the Cases domain was created.
    #   @return [Time]
    #
    # @!attribute [rw] domain_status
    #   The status of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetDomainResponse AWS API Documentation
    #
    class GetDomainResponse < Struct.new(
      :domain_id,
      :domain_arn,
      :name,
      :created_time,
      :domain_status,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object to store detailed field information.
    #
    # @!attribute [rw] field_id
    #   Unique identifier of the field.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name of the field.
    #   @return [String]
    #
    # @!attribute [rw] field_arn
    #   The Amazon Resource Name (ARN) of the field.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Description of the field.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Type of the field.
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   Namespace of the field.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] deleted
    #   Denotes whether or not the resource has been deleted.
    #   @return [Boolean]
    #
    # @!attribute [rw] created_time
    #   Timestamp at which the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modified_time
    #   Timestamp at which the resource was created or last modified.
    #   @return [Time]
    #
    # @!attribute [rw] attributes
    #   Union of field attributes.
    #   @return [Types::FieldAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetFieldResponse AWS API Documentation
    #
    class GetFieldResponse < Struct.new(
      :field_id,
      :name,
      :field_arn,
      :description,
      :type,
      :namespace,
      :tags,
      :deleted,
      :created_time,
      :last_modified_time,
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] layout_id
    #   The unique identifier of the layout.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `layoutId`. To identify the layout by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetLayoutRequest AWS API Documentation
    #
    class GetLayoutRequest < Struct.new(
      :domain_id,
      :layout_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] layout_id
    #   The unique identifier of the layout.
    #   @return [String]
    #
    # @!attribute [rw] layout_arn
    #   The Amazon Resource Name (ARN) of the newly created layout.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the layout. It must be unique.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   Information about which fields will be present in the layout, the
    #   order of the fields, and read-only attribute of the field.
    #   @return [Types::LayoutContent]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] deleted
    #   Denotes whether or not the resource has been deleted.
    #   @return [Boolean]
    #
    # @!attribute [rw] created_time
    #   Timestamp at which the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modified_time
    #   Timestamp at which the resource was created or last modified.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetLayoutResponse AWS API Documentation
    #
    class GetLayoutResponse < Struct.new(
      :layout_id,
      :layout_arn,
      :name,
      :content,
      :tags,
      :deleted,
      :created_time,
      :last_modified_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   The unique identifier of the case. This can be the primary case or
    #   the secondary case of a merge.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetMergeCasesStatusRequest AWS API Documentation
    #
    class GetMergeCasesStatusRequest < Struct.new(
      :domain_id,
      :case_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The merge status of the case.
    #   @return [String]
    #
    # @!attribute [rw] primary_case_id
    #   The unique identifier of the primary case of the merge.
    #   @return [String]
    #
    # @!attribute [rw] secondary_case_ids
    #   The unique identifiers of the secondary cases of the merge.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetMergeCasesStatusResponse AWS API Documentation
    #
    class GetMergeCasesStatusResponse < Struct.new(
      :status,
      :primary_case_id,
      :secondary_case_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] template_id
    #   A unique identifier of a template.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `templateId`. To identify the template by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetTemplateRequest AWS API Documentation
    #
    class GetTemplateRequest < Struct.new(
      :domain_id,
      :template_id,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] template_id
    #   A unique identifier of a template.
    #   @return [String]
    #
    # @!attribute [rw] template_arn
    #   The Amazon Resource Name (ARN) of the template.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the template.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A brief description of the template.
    #   @return [String]
    #
    # @!attribute [rw] layout_configuration
    #   Configuration of layouts associated to the template.
    #   @return [Types::LayoutConfiguration]
    #
    # @!attribute [rw] required_fields
    #   A list of fields that must contain a value for a case to be
    #   successfully created with this template.
    #   @return [Array<Types::RequiredField>]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] status
    #   The status of the template.
    #   @return [String]
    #
    # @!attribute [rw] deleted
    #   Denotes whether or not the resource has been deleted.
    #   @return [Boolean]
    #
    # @!attribute [rw] created_time
    #   Timestamp at which the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modified_time
    #   Timestamp at which the resource was created or last modified.
    #   @return [Time]
    #
    # @!attribute [rw] rules
    #   A list of case rules (also known as [case field conditions][1]) on a
    #   template.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #   @return [Array<Types::TemplateRule>]
    #
    # @!attribute [rw] tag_propagation_configurations
    #   Defines tag propagation configuration for resources created within a
    #   domain. Tags specified here will be automatically applied to
    #   resources being created for the specified resource type.
    #   @return [Array<Types::TagPropagationConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/GetTemplateResponse AWS API Documentation
    #
    class GetTemplateResponse < Struct.new(
      :template_id,
      :template_arn,
      :name,
      :description,
      :layout_configuration,
      :required_fields,
      :tags,
      :status,
      :deleted,
      :created_time,
      :last_modified_time,
      :rules,
      :tag_propagation_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # A rule that controls field visibility based on conditions. Fields can
    # be shown or hidden dynamically based on values in other fields.
    #
    # @!attribute [rw] default_value
    #   Whether the field is hidden when no conditions match.
    #   @return [Boolean]
    #
    # @!attribute [rw] conditions
    #   A list of conditions that determine field visibility.
    #   @return [Array<Types::BooleanCondition>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/HiddenCaseRule AWS API Documentation
    #
    class HiddenCaseRule < Struct.new(
      :default_value,
      :conditions)
      SENSITIVE = []
      include Aws::Structure
    end

    # We couldn't process your request because of an issue with the server.
    # Try again later.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Advice to clients on when the call can be safely retried.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object to store configuration of layouts associated to the template.
    #
    # @!attribute [rw] default_layout
    #   Unique identifier of a layout. In a request, provide `defaultLayout`
    #   or `defaultLayoutName`, not both.
    #   @return [String]
    #
    # @!attribute [rw] default_layout_name
    #   The name of the default layout. In a request, you can provide
    #   `defaultLayoutName` instead of `defaultLayout`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/LayoutConfiguration AWS API Documentation
    #
    class LayoutConfiguration < Struct.new(
      :default_layout,
      :default_layout_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object to store union of different versions of layout content.
    #
    # @note LayoutContent is a union - when making an API calls you must set exactly one of the members.
    #
    # @note LayoutContent is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of LayoutContent corresponding to the set member.
    #
    # @!attribute [rw] basic
    #   Content specific to `BasicLayout` type. It configures fields in the
    #   top panel and More Info tab of Cases user interface.
    #   @return [Types::BasicLayout]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/LayoutContent AWS API Documentation
    #
    class LayoutContent < Struct.new(
      :basic,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Basic < LayoutContent; end
      class Unknown < LayoutContent; end
    end

    # Ordered list containing different kinds of sections that can be added.
    # A LayoutSections object can only contain one section.
    #
    # @!attribute [rw] sections
    #   Ordered list containing different kinds of sections that can be
    #   added.
    #   @return [Array<Types::Section>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/LayoutSections AWS API Documentation
    #
    class LayoutSections < Struct.new(
      :sections)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object for the summarized details of the layout.
    #
    # @!attribute [rw] layout_id
    #   The unique identifier for of the layout.
    #   @return [String]
    #
    # @!attribute [rw] layout_arn
    #   The Amazon Resource Name (ARN) of the layout.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the layout.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/LayoutSummary AWS API Documentation
    #
    class LayoutSummary < Struct.new(
      :layout_id,
      :layout_arn,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   Unique identifier of a Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListCaseRulesRequest AWS API Documentation
    #
    class ListCaseRulesRequest < Struct.new(
      :domain_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] case_rules
    #   A list of field summary objects.
    #   @return [Array<Types::CaseRuleSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListCaseRulesResponse AWS API Documentation
    #
    class ListCaseRulesResponse < Struct.new(
      :case_rules,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] contact_arn
    #   A unique identifier of a contact in Connect Customer.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListCasesForContactRequest AWS API Documentation
    #
    class ListCasesForContactRequest < Struct.new(
      :domain_id,
      :contact_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cases
    #   A list of Case summary information.
    #   @return [Array<Types::CaseSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListCasesForContactResponse AWS API Documentation
    #
    class ListCasesForContactResponse < Struct.new(
      :cases,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListDomainsRequest AWS API Documentation
    #
    class ListDomainsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domains
    #   The Cases domain.
    #   @return [Array<Types::DomainSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListDomainsResponse AWS API Documentation
    #
    class ListDomainsResponse < Struct.new(
      :domains,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] field_id
    #   The unique identifier of a field.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   A list of `FieldOption` values to filter on for `ListFieldOptions`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListFieldOptionsRequest AWS API Documentation
    #
    class ListFieldOptionsRequest < Struct.new(
      :domain_id,
      :field_id,
      :max_results,
      :next_token,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] options
    #   A list of `FieldOption` objects.
    #   @return [Array<Types::FieldOption>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListFieldOptionsResponse AWS API Documentation
    #
    class ListFieldOptionsResponse < Struct.new(
      :options,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListFieldsRequest AWS API Documentation
    #
    class ListFieldsRequest < Struct.new(
      :domain_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fields
    #   List of detailed field information.
    #   @return [Array<Types::FieldSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListFieldsResponse AWS API Documentation
    #
    class ListFieldsResponse < Struct.new(
      :fields,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListLayoutsRequest AWS API Documentation
    #
    class ListLayoutsRequest < Struct.new(
      :domain_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] layouts
    #   The layouts for the domain.
    #   @return [Array<Types::LayoutSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListLayoutsResponse AWS API Documentation
    #
    class ListLayoutsResponse < Struct.new(
      :layouts,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN)
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   A list of status values to filter on.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListTemplatesRequest AWS API Documentation
    #
    class ListTemplatesRequest < Struct.new(
      :domain_id,
      :max_results,
      :next_token,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] templates
    #   List of template summary objects.
    #   @return [Array<Types::TemplateSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ListTemplatesResponse AWS API Documentation
    #
    class ListTemplatesResponse < Struct.new(
      :templates,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the left hand operand in the condition. In the Connect
    # Customer admin website, case rules are known as *case field
    # conditions*. For more information about case field conditions, see
    # [Add case field conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @note OperandOne is a union - when making an API calls you must set exactly one of the members.
    #
    # @note OperandOne is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of OperandOne corresponding to the set member.
    #
    # @!attribute [rw] field_id
    #   The field ID that this operand should take the value of.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/OperandOne AWS API Documentation
    #
    class OperandOne < Struct.new(
      :field_id,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class FieldId < OperandOne; end
      class Unknown < OperandOne; end
    end

    # Represents the right hand operand in the condition. In the Connect
    # Customer admin website, case rules are known as *case field
    # conditions*. For more information about case field conditions, see
    # [Add case field conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @note OperandTwo is a union - when making an API calls you must set exactly one of the members.
    #
    # @note OperandTwo is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of OperandTwo corresponding to the set member.
    #
    # @!attribute [rw] string_value
    #   String value type.
    #   @return [String]
    #
    # @!attribute [rw] boolean_value
    #   Boolean value type.
    #   @return [Boolean]
    #
    # @!attribute [rw] double_value
    #   Double value type.
    #   @return [Float]
    #
    # @!attribute [rw] empty_value
    #   Empty value type.
    #   @return [Types::EmptyOperandValue]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/OperandTwo AWS API Documentation
    #
    class OperandTwo < Struct.new(
      :string_value,
      :boolean_value,
      :double_value,
      :empty_value,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringValue < OperandTwo; end
      class BooleanValue < OperandTwo; end
      class DoubleValue < OperandTwo; end
      class EmptyValue < OperandTwo; end
      class Unknown < OperandTwo; end
    end

    # A mapping between a parent field option value and child field option
    # values.
    #
    # @!attribute [rw] parent_field_option_value
    #   The value in the parent field.
    #   @return [String]
    #
    # @!attribute [rw] child_field_option_values
    #   A list of allowed values in the child field.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ParentChildFieldOptionsMapping AWS API Documentation
    #
    class ParentChildFieldOptionsMapping < Struct.new(
      :parent_field_option_value,
      :child_field_option_values)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] event_bridge
    #   Configuration to enable EventBridge case event delivery and
    #   determine what data is delivered.
    #   @return [Types::EventBridgeConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/PutCaseEventConfigurationRequest AWS API Documentation
    #
    class PutCaseEventConfigurationRequest < Struct.new(
      :domain_id,
      :event_bridge)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/PutCaseEventConfigurationResponse AWS API Documentation
    #
    class PutCaseEventConfigurationResponse < Aws::EmptyStructure; end

    # Represents the content of a particular type of related item.
    #
    # @note RelatedItemContent is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RelatedItemContent corresponding to the set member.
    #
    # @!attribute [rw] contact
    #   Represents the content of a contact to be returned to agents.
    #   @return [Types::ContactContent]
    #
    # @!attribute [rw] comment
    #   Represents the content of a comment to be returned to agents.
    #   @return [Types::CommentContent]
    #
    # @!attribute [rw] file
    #   Represents the content of a File to be returned to agents.
    #   @return [Types::FileContent]
    #
    # @!attribute [rw] sla
    #   Represents the content of an SLA to be returned to agents.
    #   @return [Types::SlaContent]
    #
    # @!attribute [rw] connect_case
    #   Represents the Connect Customer case to be created as a related
    #   item.
    #   @return [Types::ConnectCaseContent]
    #
    # @!attribute [rw] custom
    #   Represents the content of a `Custom` type related item.
    #   @return [Types::CustomContent]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RelatedItemContent AWS API Documentation
    #
    class RelatedItemContent < Struct.new(
      :contact,
      :comment,
      :file,
      :sla,
      :connect_case,
      :custom,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Contact < RelatedItemContent; end
      class Comment < RelatedItemContent; end
      class File < RelatedItemContent; end
      class Sla < RelatedItemContent; end
      class ConnectCase < RelatedItemContent; end
      class Custom < RelatedItemContent; end
      class Unknown < RelatedItemContent; end
    end

    # Details of what related item data is published through the case event
    # stream.
    #
    # @!attribute [rw] include_content
    #   Details of what related item data is published through the case
    #   event stream.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RelatedItemEventIncludedData AWS API Documentation
    #
    class RelatedItemEventIncludedData < Struct.new(
      :include_content)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the content of a related item to be created.
    #
    # @note RelatedItemInputContent is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] contact
    #   Object representing a contact in Connect Customer as an API request
    #   field.
    #   @return [Types::Contact]
    #
    # @!attribute [rw] comment
    #   Represents the content of a comment to be returned to agents.
    #   @return [Types::CommentContent]
    #
    # @!attribute [rw] file
    #   A file of related items.
    #   @return [Types::FileContent]
    #
    # @!attribute [rw] sla
    #   Represents the content of an SLA to be created.
    #   @return [Types::SlaInputContent]
    #
    # @!attribute [rw] connect_case
    #   Represents the Connect Customer case to be created as a related
    #   item.
    #   @return [Types::ConnectCaseInputContent]
    #
    # @!attribute [rw] custom
    #   Represents the content of a `Custom` type related item.
    #   @return [Types::CustomInputContent]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RelatedItemInputContent AWS API Documentation
    #
    class RelatedItemInputContent < Struct.new(
      :contact,
      :comment,
      :file,
      :sla,
      :connect_case,
      :custom,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Contact < RelatedItemInputContent; end
      class Comment < RelatedItemInputContent; end
      class File < RelatedItemInputContent; end
      class Sla < RelatedItemInputContent; end
      class ConnectCase < RelatedItemInputContent; end
      class Custom < RelatedItemInputContent; end
      class Unknown < RelatedItemInputContent; end
    end

    # The list of types of related items and their parameters to use for
    # filtering.
    #
    # @note RelatedItemTypeFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] contact
    #   A filter for related items of type `Contact`.
    #   @return [Types::ContactFilter]
    #
    # @!attribute [rw] comment
    #   A filter for related items of type `Comment`.
    #   @return [Types::CommentFilter]
    #
    # @!attribute [rw] file
    #   A filter for related items of this type of `File`.
    #   @return [Types::FileFilter]
    #
    # @!attribute [rw] sla
    #   Filter for related items of type `SLA`.
    #   @return [Types::SlaFilter]
    #
    # @!attribute [rw] connect_case
    #   Represents the Connect Customer case to be created as a related
    #   item.
    #   @return [Types::ConnectCaseFilter]
    #
    # @!attribute [rw] custom
    #   Represents the content of a `Custom` type related item.
    #   @return [Types::CustomFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RelatedItemTypeFilter AWS API Documentation
    #
    class RelatedItemTypeFilter < Struct.new(
      :contact,
      :comment,
      :file,
      :sla,
      :connect_case,
      :custom,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Contact < RelatedItemTypeFilter; end
      class Comment < RelatedItemTypeFilter; end
      class File < RelatedItemTypeFilter; end
      class Sla < RelatedItemTypeFilter; end
      class ConnectCase < RelatedItemTypeFilter; end
      class Custom < RelatedItemTypeFilter; end
      class Unknown < RelatedItemTypeFilter; end
    end

    # Represents the content of a related item to be updated. This is a
    # union type that can contain comment content, custom content, or SLA
    # content.
    #
    # @note RelatedItemUpdateContent is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] comment
    #   Represents the updated content of a `Comment` related item.
    #   @return [Types::CommentUpdateContent]
    #
    # @!attribute [rw] custom
    #   Represents the updated content of a `Custom` related item.
    #   @return [Types::CustomUpdateContent]
    #
    # @!attribute [rw] sla
    #   Represents the content of an SLA to be updated.
    #   @return [Types::SlaUpdateContent]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RelatedItemUpdateContent AWS API Documentation
    #
    class RelatedItemUpdateContent < Struct.new(
      :comment,
      :custom,
      :sla,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Comment < RelatedItemUpdateContent; end
      class Custom < RelatedItemUpdateContent; end
      class Sla < RelatedItemUpdateContent; end
      class Unknown < RelatedItemUpdateContent; end
    end

    # Specifies which types of related items to move from the secondary case
    # to the primary case when you merge cases. Moved related items keep
    # their related item ID, creator, association time, and tags.
    #
    # @!attribute [rw] comment
    #   Whether to move Comment related items to the primary case.
    #   @return [Boolean]
    #
    # @!attribute [rw] connect_case
    #   Whether to move Case related items to the primary case. If the
    #   primary case already links to the same case, the secondary case's
    #   link is removed instead of moved.
    #   @return [Boolean]
    #
    # @!attribute [rw] contact
    #   Whether to move Contact related items to the primary case. If the
    #   same contact is related to both cases, the primary case keeps its
    #   related item and gets any tag keys that only the secondary case's
    #   related item has.
    #   @return [Boolean]
    #
    # @!attribute [rw] custom
    #   Whether to move Custom related items to the primary case.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RelatedItemsConfiguration AWS API Documentation
    #
    class RelatedItemsConfiguration < Struct.new(
      :comment,
      :connect_case,
      :contact,
      :custom)
      SENSITIVE = []
      include Aws::Structure
    end

    # Required rule type, used to indicate whether a field is required. In
    # the Connect Customer admin website, case rules are known as *case
    # field conditions*. For more information about case field conditions,
    # see [Add case field conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @!attribute [rw] default_value
    #   The value of the rule (that is, whether the field is required)
    #   should none of the conditions evaluate to true.
    #   @return [Boolean]
    #
    # @!attribute [rw] conditions
    #   List of conditions for the required rule; the first condition to
    #   evaluate to true dictates the value of the rule.
    #   @return [Array<Types::BooleanCondition>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RequiredCaseRule AWS API Documentation
    #
    class RequiredCaseRule < Struct.new(
      :default_value,
      :conditions)
      SENSITIVE = []
      include Aws::Structure
    end

    # List of fields that must have a value provided to create a case. In a
    # request, identify the field by `fieldId` or `name`.
    #
    # @!attribute [rw] field_id
    #   Unique identifier of a field. In a request, provide `fieldId` or
    #   `name`, not both.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the field. In a request, you can provide `name` instead
    #   of `fieldId`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/RequiredField AWS API Documentation
    #
    class RequiredField < Struct.new(
      :field_id,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # We couldn't find the requested resource. Check that your resources
    # exists and were created in the same Amazon Web Services Region as your
    # request, and try your request again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Unique identifier of the resource affected.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Type of the resource affected.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The list of types of related items and their parameters to use for
    #   filtering. The filters work as an OR condition: caller gets back
    #   related items that match any of the specified filter types.
    #   @return [Array<Types::RelatedItemTypeFilter>]
    #
    # @!attribute [rw] sorts
    #   A structured set of sort terms to specify the order in which related
    #   items should be returned. Supports sorting by association time or
    #   case ID. The sorts work in the order specified: first sort term
    #   takes precedence over subsequent terms.
    #   @return [Array<Types::SearchAllRelatedItemsSort>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchAllRelatedItemsRequest AWS API Documentation
    #
    class SearchAllRelatedItemsRequest < Struct.new(
      :domain_id,
      :max_results,
      :next_token,
      :filters,
      :sorts)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @!attribute [rw] related_items
    #   A list of items related to a case.
    #   @return [Array<Types::SearchAllRelatedItemsResponseItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchAllRelatedItemsResponse AWS API Documentation
    #
    class SearchAllRelatedItemsResponse < Struct.new(
      :next_token,
      :related_items)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of items that represent RelatedItems. This data type is similar
    # to [SearchRelatedItemsResponseItem][1] except
    # Search**All**RelatedItemsResponseItem has a caseId field.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_SearchRelatedItemsResponseItem.html
    #
    # @!attribute [rw] related_item_id
    #   Unique identifier of a related item.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Type of a related item.
    #   @return [String]
    #
    # @!attribute [rw] association_time
    #   Time at which a related item was associated with a case.
    #   @return [Time]
    #
    # @!attribute [rw] content
    #   Represents the content of a particular type of related item.
    #   @return [Types::RelatedItemContent]
    #
    # @!attribute [rw] performed_by
    #   Represents the entity that performed the action.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchAllRelatedItemsResponseItem AWS API Documentation
    #
    class SearchAllRelatedItemsResponseItem < Struct.new(
      :related_item_id,
      :case_id,
      :type,
      :association_time,
      :content,
      :performed_by,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # The order in which all returned related items should be sorted.
    #
    # @!attribute [rw] sort_property
    #   Whether related items should be sorted in ascending or descending
    #   order.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   Whether related items should be sorted by association time or case
    #   ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchAllRelatedItemsSort AWS API Documentation
    #
    class SearchAllRelatedItemsSort < Struct.new(
      :sort_property,
      :sort_order)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of cases to return. When no value is provided, 25
    #   is the default.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] search_term
    #   A word or phrase used to perform a quick search.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   A list of filter objects.
    #   @return [Types::CaseFilter]
    #
    # @!attribute [rw] sorts
    #   A list of sorts where each sort specifies a field and their sort
    #   order to be applied to the results.
    #   @return [Array<Types::Sort>]
    #
    # @!attribute [rw] fields
    #   The list of field identifiers to be returned as part of the
    #   response.
    #   @return [Array<Types::FieldIdentifier>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchCasesRequest AWS API Documentation
    #
    class SearchCasesRequest < Struct.new(
      :domain_id,
      :max_results,
      :next_token,
      :search_term,
      :filter,
      :sorts,
      :fields)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @!attribute [rw] cases
    #   A list of case documents where each case contains the properties
    #   `CaseId` and `Fields` where each field is a complex union structure.
    #   @return [Array<Types::SearchCasesResponseItem>]
    #
    # @!attribute [rw] total_count
    #   The total number of cases that matched the search criteria.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchCasesResponse AWS API Documentation
    #
    class SearchCasesResponse < Struct.new(
      :next_token,
      :cases,
      :total_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of items that represent cases.
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] template_id
    #   A unique identifier of a template.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   List of case field values.
    #   @return [Array<Types::FieldValue>]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchCasesResponseItem AWS API Documentation
    #
    class SearchCasesResponseItem < Struct.new(
      :case_id,
      :template_id,
      :fields,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. Use the value returned in the
    #   previous response in the next request to retrieve the next set of
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The list of types of related items and their parameters to use for
    #   filtering.
    #   @return [Array<Types::RelatedItemTypeFilter>]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseId`. To identify the case by its
    #   reference ID, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchRelatedItemsRequest AWS API Documentation
    #
    class SearchRelatedItemsRequest < Struct.new(
      :domain_id,
      :case_id,
      :max_results,
      :next_token,
      :filters,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token for the next set of results. This is null if there are no
    #   more results to return.
    #   @return [String]
    #
    # @!attribute [rw] related_items
    #   A list of items related to a case.
    #   @return [Array<Types::SearchRelatedItemsResponseItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchRelatedItemsResponse AWS API Documentation
    #
    class SearchRelatedItemsResponse < Struct.new(
      :next_token,
      :related_items)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of items that represent RelatedItems.
    #
    # @!attribute [rw] related_item_id
    #   Unique identifier of a related item.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Type of a related item.
    #   @return [String]
    #
    # @!attribute [rw] association_time
    #   Time at which a related item was associated with a case.
    #   @return [Time]
    #
    # @!attribute [rw] content
    #   Represents the content of a particular type of related item.
    #   @return [Types::RelatedItemContent]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] performed_by
    #   Represents the creator of the related item.
    #   @return [Types::UserUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SearchRelatedItemsResponseItem AWS API Documentation
    #
    class SearchRelatedItemsResponseItem < Struct.new(
      :related_item_id,
      :type,
      :association_time,
      :content,
      :tags,
      :performed_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # This represents a sections within a panel or tab of the page layout.
    #
    # @note Section is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Section is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Section corresponding to the set member.
    #
    # @!attribute [rw] field_group
    #   Consists of a group of fields and associated properties.
    #   @return [Types::FieldGroup]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/Section AWS API Documentation
    #
    class Section < Struct.new(
      :field_group,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class FieldGroup < Section; end
      class Unknown < Section; end
    end

    # The service quota has been exceeded. For a list of service quotas, see
    # [Connect Customer Service Quotas][1] in the *Connect Customer
    # Administrator Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents an SLA configuration.
    #
    # @!attribute [rw] name
    #   Name of an SLA.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Type of SLA.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Status of an SLA.
    #   @return [String]
    #
    # @!attribute [rw] field_id
    #   Unique identifier of a field.
    #   @return [String]
    #
    # @!attribute [rw] target_field_values
    #   The target field values of the SLA, in the order they were provided.
    #   The SLA is met when the field reaches any one of these values.
    #   @return [Array<Types::FieldValueUnion>]
    #
    # @!attribute [rw] target_time
    #   Target time by which an SLA should be completed.
    #   @return [Time]
    #
    # @!attribute [rw] completion_time
    #   Time at which an SLA was completed.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SlaConfiguration AWS API Documentation
    #
    class SlaConfiguration < Struct.new(
      :name,
      :type,
      :status,
      :field_id,
      :target_field_values,
      :target_time,
      :completion_time)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # Represents the content of an SLA to be returned to agents.
    #
    # @!attribute [rw] sla_configuration
    #   Represents an SLA configuration.
    #   @return [Types::SlaConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SlaContent AWS API Documentation
    #
    class SlaContent < Struct.new(
      :sla_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for related items of type `SLA`.
    #
    # @!attribute [rw] name
    #   Name of an SLA.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Status of an SLA.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SlaFilter AWS API Documentation
    #
    class SlaFilter < Struct.new(
      :name,
      :status)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # Represents the input configuration of an SLA being created.
    #
    # @!attribute [rw] name
    #   Name of an SLA.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Type of SLA.
    #   @return [String]
    #
    # @!attribute [rw] field_id
    #   Unique identifier of the case field that the SLA tracks. The field
    #   must be a single-select field, such as the system `status` field or
    #   a custom single-select field.
    #   @return [String]
    #
    # @!attribute [rw] field_name
    #   The name of the field that the SLA tracks. You can provide
    #   `fieldName` instead of `fieldId`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] target_field_values
    #   Represents a list of target field values for the fieldId specified
    #   in SlaInputConfiguration. The SLA is considered met if any one of
    #   these target field values matches the actual field value. You can
    #   specify up to 50 values. Each value must be an option of the field.
    #   @return [Array<Types::FieldValueUnion>]
    #
    # @!attribute [rw] target_sla_minutes
    #   Target duration in minutes within which an SLA should be completed.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SlaInputConfiguration AWS API Documentation
    #
    class SlaInputConfiguration < Struct.new(
      :name,
      :type,
      :field_id,
      :field_name,
      :target_field_values,
      :target_sla_minutes)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # Represents the content of an SLA.
    #
    # @note SlaInputContent is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] sla_input_configuration
    #   Represents an input SLA configuration.
    #   @return [Types::SlaInputConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SlaInputContent AWS API Documentation
    #
    class SlaInputContent < Struct.new(
      :sla_input_configuration,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class SlaInputConfiguration < SlaInputContent; end
      class Unknown < SlaInputContent; end
    end

    # Represents the SLA configuration to update.
    #
    # @!attribute [rw] target_sla_minutes
    #   New target duration in minutes within which an SLA should be
    #   completed. The new deadline is counted from when the SLA was
    #   created.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SlaUpdateConfiguration AWS API Documentation
    #
    class SlaUpdateConfiguration < Struct.new(
      :target_sla_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the updated configuration, such as the new target duration,
    # for an SLA related item on a case.
    #
    # @note SlaUpdateContent is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] sla_update_configuration
    #   Represents the SLA configuration to update.
    #   @return [Types::SlaUpdateConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/SlaUpdateContent AWS API Documentation
    #
    class SlaUpdateContent < Struct.new(
      :sla_update_configuration,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class SlaUpdateConfiguration < SlaUpdateContent; end
      class Unknown < SlaUpdateContent; end
    end

    # A structured set of sort terms.
    #
    # @!attribute [rw] field_id
    #   Unique identifier of a field.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   Whether results should be sorted in ascending or descending order.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/Sort AWS API Documentation
    #
    class Sort < Struct.new(
      :field_id,
      :sort_order)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   The unique identifier of the primary case. The primary case remains
    #   active and receives the merged field values and related items. The
    #   cases can use different templates, and the primary case keeps its
    #   template.
    #   @return [String]
    #
    # @!attribute [rw] secondary_case_ids
    #   The unique identifier of the secondary case to merge into the
    #   primary case. The secondary case is closed when the merge finishes.
    #   Specify exactly one case ID.
    #   @return [Array<String>]
    #
    # @!attribute [rw] fields_configuration
    #   The fields whose values to take from the secondary case. You can
    #   only merge custom fields and the following system fields:
    #   `assigned_queue`, `assigned_user`, `summary`, and `case_reason`. If
    #   you select any other system field, the request fails with a
    #   `ValidationException`.
    #
    #   For each field that can be merged, the merge works as follows:
    #
    #   * If you select the field, the primary case gets the secondary
    #     case's value. If the secondary case's value is empty, the
    #     primary case's value is cleared.
    #
    #   * If you don't select the field and the primary case has a value
    #     for it, the primary case keeps its value.
    #
    #   * If you don't select the field and the primary case doesn't have
    #     the field, or its value is empty, the primary case gets the
    #     secondary case's value. This applies even when the field isn't
    #     on the primary case's template.
    #
    #   Field values are read from both cases when the merge runs, so
    #   changes that you make to the primary case after you start the merge
    #   are taken into account.
    #
    #   Specify at most one entry, and set its `sourceCaseId` to the
    #   secondary case ID.
    #   @return [Array<Types::FieldsConfiguration>]
    #
    # @!attribute [rw] related_items_configuration
    #   The types of related items to move from the secondary case to the
    #   primary case. Related items of a type that you don't select, or set
    #   to `false`, stay on the closed secondary case. If you omit this
    #   parameter, no related items are moved.
    #
    #   File, SLA, and work plan related items are never moved. They stay on
    #   the secondary case.
    #   @return [Types::RelatedItemsConfiguration]
    #
    # @!attribute [rw] performed_by
    #   The user who performed the merge. If you provide `userArn`, you must
    #   also have [DescribeUser][1] permission on the ARN of that user.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html
    #   @return [Types::UserUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/StartMergeCasesRequest AWS API Documentation
    #
    class StartMergeCasesRequest < Struct.new(
      :domain_id,
      :case_id,
      :secondary_case_ids,
      :fields_configuration,
      :related_items_configuration,
      :performed_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/StartMergeCasesResponse AWS API Documentation
    #
    class StartMergeCasesResponse < Aws::EmptyStructure; end

    # A filter for tags. Only one value can be provided.
    #
    # @note TagFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] equal_to
    #   Object containing tag key and value information.
    #   @return [Types::TagValue]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/TagFilter AWS API Documentation
    #
    class TagFilter < Struct.new(
      :equal_to,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class EqualTo < TagFilter; end
      class Unknown < TagFilter; end
    end

    # Defines tag propagation configuration for resources created within a
    # domain. Tags specified here will be automatically applied to resources
    # being created for the specified resource type.
    #
    # @!attribute [rw] resource_type
    #   Supported resource types for tag propagation. Determines which
    #   resources will receive automatically propagated tags.
    #   @return [String]
    #
    # @!attribute [rw] tag_map
    #   The tags that will be applied to the created resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/TagPropagationConfiguration AWS API Documentation
    #
    class TagPropagationConfiguration < Struct.new(
      :resource_type,
      :tag_map)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN)
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object for case tag filter values.
    #
    # @!attribute [rw] key
    #   The tag key in the tag filter value.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The tag value in the tag filter value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/TagValue AWS API Documentation
    #
    class TagValue < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # An association representing a case rule acting upon a field. In the
    # Connect Customer admin website, case rules are known as *case field
    # conditions*. For more information about case field conditions, see
    # [Add case field conditions to a case template][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #
    # @!attribute [rw] case_rule_id
    #   Unique identifier of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] field_id
    #   Unique identifier of a field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/TemplateRule AWS API Documentation
    #
    class TemplateRule < Struct.new(
      :case_rule_id,
      :field_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Template summary information.
    #
    # @!attribute [rw] template_id
    #   The unique identifier for the template.
    #   @return [String]
    #
    # @!attribute [rw] template_arn
    #   The Amazon Resource Name (ARN) of the template.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The template name.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the template.
    #   @return [String]
    #
    # @!attribute [rw] tag_propagation_configurations
    #   Defines tag propagation configuration for resources created within a
    #   domain. Tags specified here will be automatically applied to
    #   resources being created for the specified resource type.
    #   @return [Array<Types::TagPropagationConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/TemplateSummary AWS API Documentation
    #
    class TemplateSummary < Struct.new(
      :template_id,
      :template_arn,
      :name,
      :status,
      :tag_propagation_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # Field attributes for Text field type.
    #
    # @!attribute [rw] is_multiline
    #   Attribute that defines rendering component and validation.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/TextAttributes AWS API Documentation
    #
    class TextAttributes < Struct.new(
      :is_multiline)
      SENSITIVE = []
      include Aws::Structure
    end

    # The rate has been exceeded for this API. Please try again after a few
    # minutes.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN)
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   List of tag keys.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   An array of objects with `fieldId` (matching
    #   ListFields/DescribeField) and value union data, structured identical
    #   to `CreateCase`. You can omit this list when you update only the
    #   top-level `title`, `status`, or `customerId` parameters.
    #   @return [Array<Types::FieldValue>]
    #
    # @!attribute [rw] performed_by
    #   Represents the entity that performed the action.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] customer_id
    #   The ARN of the customer profile to associate with the case. You can
    #   set it here or as the `customer_id` field in `fields`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The new title of the case. You can set the title here or as the
    #   `title` field in `fields`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The new status of the case. You can set the status here or as the
    #   `status` field in `fields`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseId`. To identify the case by its
    #   reference ID, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateCaseRequest AWS API Documentation
    #
    class UpdateCaseRequest < Struct.new(
      :domain_id,
      :case_id,
      :fields,
      :performed_by,
      :customer_id,
      :title,
      :status,
      :identifier_type)
      SENSITIVE = [:title]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateCaseResponse AWS API Documentation
    #
    class UpdateCaseResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   Unique identifier of a Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_rule_id
    #   Unique identifier of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name of the case rule.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Description of a case rule.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   Represents what rule type should take place, under what conditions.
    #   @return [Types::CaseRuleDetails]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseRuleId`. To identify the case rule by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateCaseRuleRequest AWS API Documentation
    #
    class UpdateCaseRuleRequest < Struct.new(
      :domain_id,
      :case_rule_id,
      :name,
      :description,
      :rule,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateCaseRuleResponse AWS API Documentation
    #
    class UpdateCaseRuleResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] field_id
    #   The unique identifier of a field.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the field.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of a field.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   Union of field attributes.
    #   @return [Types::FieldAttributes]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `fieldId`. To identify the field by its name,
    #   set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateFieldRequest AWS API Documentation
    #
    class UpdateFieldRequest < Struct.new(
      :domain_id,
      :field_id,
      :name,
      :description,
      :attributes,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateFieldResponse AWS API Documentation
    #
    class UpdateFieldResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] layout_id
    #   The unique identifier of the layout.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the layout. It must be unique per domain.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   Information about which fields will be present in the layout, the
    #   order of the fields.
    #   @return [Types::LayoutContent]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `layoutId`. To identify the layout by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateLayoutRequest AWS API Documentation
    #
    class UpdateLayoutRequest < Struct.new(
      :domain_id,
      :layout_id,
      :name,
      :content,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateLayoutResponse AWS API Documentation
    #
    class UpdateLayoutResponse < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   A unique identifier of the case.
    #   @return [String]
    #
    # @!attribute [rw] related_item_id
    #   Unique identifier of a related item.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The content of a related item to be updated.
    #   @return [Types::RelatedItemUpdateContent]
    #
    # @!attribute [rw] performed_by
    #   Represents the user who performed the update of the related item.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `caseId`. To identify the case by its
    #   reference ID, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateRelatedItemRequest AWS API Documentation
    #
    class UpdateRelatedItemRequest < Struct.new(
      :domain_id,
      :case_id,
      :related_item_id,
      :content,
      :performed_by,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] related_item_id
    #   The unique identifier of the updated related item.
    #   @return [String]
    #
    # @!attribute [rw] related_item_arn
    #   The Amazon Resource Name (ARN) of the updated related item.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Type of the updated related item.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   Represents the content of the updated related item.
    #   @return [Types::RelatedItemContent]
    #
    # @!attribute [rw] association_time
    #   Time at which the related item was associated with the case.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   A map of key-value pairs that represent tags on a resource. Tags are
    #   used to organize, track, or control access for this resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] last_updated_user
    #   Represents the last user that updated the related item.
    #   @return [Types::UserUnion]
    #
    # @!attribute [rw] created_by
    #   Represents the creator of the related item.
    #   @return [Types::UserUnion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateRelatedItemResponse AWS API Documentation
    #
    class UpdateRelatedItemResponse < Struct.new(
      :related_item_id,
      :related_item_arn,
      :type,
      :content,
      :association_time,
      :tags,
      :last_updated_user,
      :created_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique identifier of the Cases domain.
    #   @return [String]
    #
    # @!attribute [rw] template_id
    #   A unique identifier for the template.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the template. It must be unique per domain.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A brief description of the template.
    #   @return [String]
    #
    # @!attribute [rw] layout_configuration
    #   Configuration of layouts associated to the template.
    #   @return [Types::LayoutConfiguration]
    #
    # @!attribute [rw] required_fields
    #   A list of fields that must contain a value for a case to be
    #   successfully created with this template.
    #
    #   To require a Customer Profile when creating cases, include
    #   `customer_id` in this list. If `customer_id` is omitted, the
    #   Customer Profile field is optional and can be added, changed, or
    #   removed after case creation.
    #   @return [Array<Types::RequiredField>]
    #
    # @!attribute [rw] status
    #   The status of the template.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   A list of case rules (also known as [case field conditions][1]) on a
    #   template.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html
    #   @return [Array<Types::TemplateRule>]
    #
    # @!attribute [rw] tag_propagation_configurations
    #   Defines tag propagation configuration for resources created within a
    #   domain. Tags specified here will be automatically applied to
    #   resources being created for the specified resource type.
    #   @return [Array<Types::TagPropagationConfiguration>]
    #
    # @!attribute [rw] identifier_type
    #   Specifies how to read `templateId`. To identify the template by its
    #   name, set this to `NAME`. The default is `ID`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateTemplateRequest AWS API Documentation
    #
    class UpdateTemplateRequest < Struct.new(
      :domain_id,
      :template_id,
      :name,
      :description,
      :layout_configuration,
      :required_fields,
      :status,
      :rules,
      :tag_propagation_configurations,
      :identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UpdateTemplateResponse AWS API Documentation
    #
    class UpdateTemplateResponse < Aws::EmptyStructure; end

    # Represents the entity that performed the action.
    #
    # @note UserUnion is a union - when making an API calls you must set exactly one of the members.
    #
    # @note UserUnion is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of UserUnion corresponding to the set member.
    #
    # @!attribute [rw] user_arn
    #   Represents the Connect Customer ARN of the user.
    #   @return [String]
    #
    # @!attribute [rw] custom_entity
    #   Any provided entity.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/UserUnion AWS API Documentation
    #
    class UserUnion < Struct.new(
      :user_arn,
      :custom_entity,
      :unknown)
      SENSITIVE = [:custom_entity]
      include Aws::Structure
      include Aws::Structure::Union

      class UserArn < UserUnion; end
      class CustomEntity < UserUnion; end
      class Unknown < UserUnion; end
    end

    # The request isn't valid. Check the syntax and try again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/connectcases-2022-10-03/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

